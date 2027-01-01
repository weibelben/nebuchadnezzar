# Synology Router Config

Current model: Synology RT2600ac

## VLAN Setup

| Network | SSID           | Description                                                              |
| ------- | -------------- | ------------------------------------------------------------------------ |  
| Primary | Fangorn        | Only used for Router/Network maintenance                                 |
| Guest   | Fangorn Guest  | Used by all user devices (phones, laptops, desktops, watches, etc)       |
| IoT     | Fangorn IOT    | Reserved for all smart devices and Home Assistant. Least trusted network |
| Server  | Nebuchadnezzar | Hosts home servers and networking equipment (other than Home Assistant)  |

## Internet-Facing Surface

What can be reached from the internet, and how it gets in. Update this table whenever something is exposed or removed.

| Entry point            | Network | Reaches                             | How                                                                    |
| ---------------------- | ------- | ----------------------------------- | ---------------------------------------------------------------------- |
| Home Assistant         | IoT     | Home Assistant web server           | Tailscale Funnel. Needed for the Rachio integration's webhook          |
| public websites        | Server  | `web` container                     | Cloudflare Tunnel (outbound connection, no open port)                  |
| Router port forwards   | Any     | See [firewall.md](./firewall.md#port-forwards) | Opened manually or by a device through UPnP                 |
| Router VPN services    | Router  | VPN Plus, if installed              | Allowed by SRM's auto-created System Rules                             |

Not internet-facing: Immich (port 2283), SSH, and the website databases (bound to `127.0.0.1` on the server).

### Paths the VLAN rules don't control

- **Tailscale.** Traffic between tailnet devices is encrypted, so the router only sees UDP 41641 or relay traffic.
  Access between them is decided by the [tailnet policy](../tailscale/README.md#access-policy), not by
  [firewall.md](./firewall.md). Home Assistant (IoT) and Nebuchadnezzar (Server) are both on the tailnet, but the policy
  doesn't let either one open connections to other tailnet devices.
- **Outbound connections.** The rules only restrict connections *into* each VLAN. Every network can reach the internet,
  and both Funnel and Cloudflare Tunnel depend on that.
- **Traffic within one VLAN.** Devices on the same network don't pass through these rules to reach each other.
- **Protocols other than TCP and UDP.** The deny rules don't cover them, so ping works across VLANs.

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

`firewall.md` includes the rules, the default policy, and any port forwards. Check the port forwards after each export:
an entry you don't recognize means something opened a port to the internet.
