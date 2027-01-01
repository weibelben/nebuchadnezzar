def networks: {lbr0: "Primary", gbr0: "Guest", lbr2: "IoT", lbr3: "Server", lan: "LAN"};
def iface($type; $value): if $type == "all" then "All" else $value | map(networks[.] // .) | join(", ") end;
def field($type; $value): if $type == "all" then "All" else $value | gsub(","; ", ") end;
def row: "| " + (map(tostring | gsub("\\|"; "\\|")) | join(" | ")) + " |";
def table($header; $rows): ($header, ($header | map("---")), $rows[]) | row;

["#", "Name", "Description", "Enabled", "Action", "IP Version", "Protocol", "In", "Source IP", "Out", "Destination IP", "Destination Port", "Chain"] as $header
| [
    .data.result[]
    | select(.api == "SYNO.Core.Security.Firewall.Rules")
    | .data.rules
    | to_entries[]
    | .key as $i
    | .value
    | [
        $i + 1,
        .name,
        ($descriptions[0][.name] // ""),
        .enabled,
        .action,
        .ip_version,
        .protocol,
        iface(.in_interface_type; .in_interface_value),
        field(.src_ip_type; .src_ip_value),
        iface(.out_interface_type; .out_interface_value),
        field(.dst_ip_type; .dst_ip_value),
        field(.dst_port_type; .dst_port_value),
        .chain
      ]
  ] as $rules
| ["IP Version", "Protocol", "Source IP", "Source Port", "Destination IP", "Destination Port", "Created By"] as $forward_header
| [
    .data.result[]
    | select(.api == "SYNO.Core.Security.Firewall.Forward.Rules")
    | .data.rules[]
    | [
        .ip_version,
        .protocol,
        field(.src_ip_type; .src_ip_value),
        field(.src_port_type; .src_port_value),
        field(.dst_ip_type; .dst_ip_value),
        field(.dst_port_type; .dst_port_value),
        .type
      ]
  ] as $forwards
| [
    .data.result[]
    | select(.api == "SYNO.Core.Security.Firewall.Rules")
    | .data.default_policy
    | to_entries[]
    | [.key, .value]
  ] as $defaults
| if $format == "csv"
  then ($header, $rules[]) | @csv
  else
    "# Firewall",
    "",
    "Generated from [firewall.json](./firewall.json) and [descriptions.md](./descriptions.md) by [firewall.jq](./firewall.jq). Do not edit by hand.",
    "",
    "## Rules",
    "",
    "Evaluated top to bottom; the first match wins.",
    "",
    table($header; $rules),
    "",
    "## Default policy",
    "",
    "Applies to traffic from the internet that no rule matches.",
    "",
    table(["Direction", "Action"]; $defaults),
    "",
    "## Port forwards",
    "",
    "Ports open from the internet to a device. `upnp` means a device opened the port itself.",
    "",
    (if ($forwards | length) == 0 then "None." else table($forward_header; $forwards) end)
  end
