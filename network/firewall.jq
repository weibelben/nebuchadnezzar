def networks: {lbr0: "Primary", gbr0: "Guest", lbr2: "IoT", lbr3: "Server", lan: "LAN"};
def iface($type; $value): if $type == "all" then "All" else $value | map(networks[.] // .) | join(", ") end;
def field($type; $value): if $type == "all" then "All" else $value | gsub(","; ", ") end;
def row: "| " + (map(tostring | gsub("\\|"; "\\|")) | join(" | ")) + " |";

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
| if $format == "csv"
  then ($header, $rules[]) | @csv
  else ($header, ($header | map("---")), $rules[]) | row
  end
