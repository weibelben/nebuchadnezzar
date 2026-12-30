| # | Name | Description | Enabled | Action | IP Version | Protocol | In | Source IP | Out | Destination IP | Destination Port | Chain |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | System Rule | Auto-created by SRM: allows VPN Plus services to reach the router from any source | true | allow | both_v4_v6 | both_tcp_udp | All | All | All | All | vpn_plus_webportal, vpn_plus_pptp, vpn_plus_remotedesktop, vpn_plus_sslvpn, vpn_plus_sstp, vpn_plus_openvpn, vpn_plus_ipsec, vpn_plus_l2tp | input |
| 2 | System Rule | Auto-created by SRM: allows VPN Plus services to reach the router from any source | true | allow | both_v4_v6 | both_tcp_udp | All | All | All | All | vpn_plus_webportal, vpn_plus_pptp, vpn_plus_remotedesktop, vpn_plus_sslvpn, vpn_plus_sstp, vpn_plus_openvpn, vpn_plus_ipsec, vpn_plus_l2tp | input |
| 3 | compatibility IPv4 | Troubleshooting only: allows all IPv4 traffic between local networks, bypassing isolation | false | allow | v4 | all | LAN | All | LAN | All | All | both_input_forward |
| 4 | compatibility IPv6 | Troubleshooting only: allows all IPv6 traffic between local networks, bypassing isolation | false | allow | v6 | all | LAN | All | LAN | All | All | both_input_forward |
| 5 | Deny Primary Inbound | Blocks other networks from starting connections to Primary devices | true | deny | both_v4_v6 | both_tcp_udp | All | All | Primary | All | All | both_input_forward |
| 6 | Guest to HA | Lets Guest devices reach Home Assistant on the IoT network | true | allow | v4 | both_tcp_udp | Guest | All | IoT | 192.168.0.236 | All | forward |
| 7 | HA to Guest | Lets Home Assistant reach devices on the Guest network | true | allow | v4 | both_tcp_udp | IoT | 192.168.0.236 | Guest | All | All | both_input_forward |
| 8 | Guest to SLZB | Lets Guest devices reach the SLZB Zigbee coordinator on the IoT network | true | allow | v4 | both_tcp_udp | Guest | All | IoT | 192.168.0.40 | All | forward |
| 9 | SLZB to Guest | Lets the SLZB Zigbee coordinator reach devices on the Guest network | true | allow | v4 | both_tcp_udp | IoT | 192.168.0.40 | Guest | All | All | both_input_forward |
| 10 | Guest to Nebuchadnezzar | Lets Guest devices reach the Nebuchadnezzar home server | true | allow | v4 | both_tcp_udp | Guest | All | Server | 192.168.3.243 | All | forward |
| 11 | Nebuchadnezzar to Guest | Lets Nebuchadnezzar reach devices on the Guest network | true | allow | v4 | both_tcp_udp | Server | 192.168.3.243 | Guest | All | All | both_input_forward |
| 12 | Deny Nebuchadnezzar Inbound | Blocks all other inbound connections to the Server network; must stay below the Nebuchadnezzar allow | true | deny | both_v4_v6 | both_tcp_udp | All | All | Server | All | All | both_input_forward |
| 13 | Deny Guest Inbound | Blocks all other inbound connections to Guest; must stay below the allows to Guest | true | deny | both_v4_v6 | both_tcp_udp | All | All | Guest | All | All | both_input_forward |
| 14 | Deny IoT Inbound | Blocks all other inbound connections to IoT; must stay below the HA and SLZB allows | true | deny | both_v4_v6 | both_tcp_udp | All | All | IoT | All | All | both_input_forward |
