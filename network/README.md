# Synology Router Config

Current model: Synology RT2600ac

## VLAN Setup

| Network | SSID           | Description                                                              |
| ------- | -------------- | ------------------------------------------------------------------------ |  
| Primary | Fangorn        | Only used for Router/Network maintenance                                 |
| Guest   | Fangorn Guest  | Used by all user devices (phones, laptops, desktops, watches, etc)       |
| IoT     | Fangorn IOT    | Reserved for all smart devices and Home Assistant. Least trusted network |
| Server  | Nebuchadnezzar | Hosts home servers and networking equipment (other than Home Assistant)  |

## Firewall Rules

Synology UI provides no native support for exporting firewall rules, so it must be done manually.
Descriptions of each rule are only maintained in this repo in a separate JSON file. Update them as necessary.

1. Open the Firewall page (Network Center --> Security --> Firewall) with developer tools open in your browser.
1. Filter by `entry.cgi`
1. Search for `SYNO.Core.Security.Firewall`
1. Open the Response tab and click through the results until you find the request that returned all the firewall rules.
1. Copy the results into [firewall.json](./firewall.json)
1. Run the following jq command to reformat the results in .md format

```shell
jq -r --arg format md --slurpfile descriptions descriptions.json -f firewall.jq firewall.json > firewall.md
```
