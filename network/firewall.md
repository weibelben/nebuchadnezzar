| # | Name | Enabled | Action | IP Version | Protocol | In | Source IP | Out | Destination IP | Destination Port | Chain |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | System Rule | false | allow | both_v4_v6 | both_tcp_udp | All | All | All | All | vpn_plus_webportal, vpn_plus_pptp, vpn_plus_remotedesktop, vpn_plus_sslvpn, vpn_plus_sstp, vpn_plus_openvpn, vpn_plus_ipsec, vpn_plus_l2tp | input |
| 2 | System Rule | false | allow | both_v4_v6 | both_tcp_udp | All | All | All | All | vpn_plus_webportal, vpn_plus_pptp, vpn_plus_remotedesktop, vpn_plus_sslvpn, vpn_plus_sstp, vpn_plus_openvpn, vpn_plus_ipsec, vpn_plus_l2tp | input |
| 3 | compatibility IPv4 | false | allow | v4 | all | LAN | All | LAN | All | All | both_input_forward |
| 4 | compatibility IPv6 | false | allow | v6 | all | LAN | All | LAN | All | All | both_input_forward |
| 5 | Deny Guest Inbound | false | deny | both_v4_v6 | both_tcp_udp | All | All | Guest | All | All | both_input_forward |
| 6 | Deny Primary Inbound | false | deny | both_v4_v6 | both_tcp_udp | All | All | Primary | All | All | both_input_forward |
| 7 | Deny IoT Inbound | false | deny | both_v4_v6 | both_tcp_udp | All | All | IoT | All | All | both_input_forward |
| 8 | Guest to HA | false | allow | v4 | both_tcp_udp | Guest | All | IoT | 192.168.0.236 | All | forward |
| 9 | HA to Guest | false | allow | v4 | both_tcp_udp | IoT | 192.168.0.236 | Guest | All | All | both_input_forward |
| 10 | Guest to SLZB | false | allow | v4 | both_tcp_udp | Guest | All | IoT | 192.168.0.40 | All | forward |
| 11 | SLZB to Guest | false | allow | v4 | both_tcp_udp | IoT | 192.168.0.40 | Guest | All | All | both_input_forward |
| 12 | Guest to Nebuchadnezzar | false | allow | v4 | both_tcp_udp | Guest | All | Server | 192.168.3.243 | All | forward |
| 13 | Nebuchadnezzar to Guest | false | allow | v4 | both_tcp_udp | Server | 192.168.3.243 | Guest | All | All | both_input_forward |
| 14 | Deny Nebuchadnezzar Inbound | false | deny | both_v4_v6 | both_tcp_udp | All | All | Server | All | All | both_input_forward |
