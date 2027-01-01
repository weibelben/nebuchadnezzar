# Firewall

Generated from [firewall.json](./firewall.json) and [descriptions.md](./descriptions.md) by [firewall.jq](./firewall.jq). Do not edit by hand.

## Rules

Evaluated top to bottom; the first match wins.

| # | Name | Description | Enabled | Action | IP Version | Protocol | In | Source IP | Out | Destination IP | Destination Port | Chain |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | System Rule | Auto-created by SRM: allows VPN Plus services to reach the router from any source | true | allow | both_v4_v6 | both_tcp_udp | All | All | All | All | vpn_plus_webportal, vpn_plus_pptp, vpn_plus_remotedesktop, vpn_plus_sslvpn, vpn_plus_sstp, vpn_plus_openvpn, vpn_plus_ipsec, vpn_plus_l2tp | input |
| 2 | System Rule | Auto-created by SRM: allows VPN Plus services to reach the router from any source | true | allow | both_v4_v6 | both_tcp_udp | All | All | All | All | vpn_plus_webportal, vpn_plus_pptp, vpn_plus_remotedesktop, vpn_plus_sslvpn, vpn_plus_sstp, vpn_plus_openvpn, vpn_plus_ipsec, vpn_plus_l2tp | input |
| 3 | compatibility IPv4 | DISABLED -- Troubleshooting only: allows all IPv4 traffic between local networks, bypassing isolation | false | allow | v4 | all | LAN | All | LAN | All | All | both_input_forward |
| 4 | compatibility IPv6 | DISABLED -- Troubleshooting only: allows all IPv6 traffic between local networks, bypassing isolation | false | allow | v6 | all | LAN | All | LAN | All | All | both_input_forward |
| 5 | Deny Primary Inbound | Blocks other networks from starting connections to Primary, which is used only to manage the router | true | deny | both_v4_v6 | both_tcp_udp | All | All | Primary | All | All | both_input_forward |
| 6 | Guest to HA Tailscale | Allows direct Tailscale connections from Guest to Home Assistant; avoids slower relays | true | allow | v4 | udp | Guest | All | IoT | 192.168.0.236 | 41641 | forward |
| 7 | Guest to SLZB | Lets Guest devices open the SLZB Zigbee coordinator's web page, which isn't on Tailscale | true | allow | v4 | tcp | Guest | All | IoT | 192.168.0.40 | 80 | forward |
| 8 | Guest to Nebchdnzr Tailscale | Allows direct Tailscale connections from Guest to Nebuchadnezzar; avoids slower relays | true | allow | v4 | udp | Guest | All | Server | 192.168.3.243 | 41641 | forward |
| 9 | Deny Nebuchadnezzar Inbound | Blocks all other TCP/UDP to the Server network; must stay below the Nebuchadnezzar allow | true | deny | both_v4_v6 | both_tcp_udp | All | All | Server | All | All | both_input_forward |
| 10 | Deny Guest Inbound | Blocks other networks from starting TCP/UDP connections to Guest devices | true | deny | both_v4_v6 | both_tcp_udp | All | All | Guest | All | All | both_input_forward |
| 11 | Deny IoT Inbound | Blocks all other TCP/UDP to IoT; must stay below the HA and SLZB allows | true | deny | both_v4_v6 | both_tcp_udp | All | All | IoT | All | All | both_input_forward |

## Default policy

Applies to traffic from the internet that no rule matches.

| Direction | Action |
| --- | --- |
| ipv4_wan_to_lan | deny |
| ipv4_wan_to_srm | deny |
| ipv6_wan_to_lan | deny |
| ipv6_wan_to_srm | deny |

## Port forwards

Ports open from the internet to a device. `upnp` means a device opened the port itself.

| IP Version | Protocol | Source IP | Source Port | Destination IP | Destination Port | Created By |
| --- | --- | --- | --- | --- | --- | --- |
| v4 | udp | All | All | 192.168.1.213 | 41641 | upnp |
| v4 | udp | All | All | 192.168.1.95 | 41641 | upnp |
