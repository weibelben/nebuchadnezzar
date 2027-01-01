# Tailscale

Runs a Tailscale subnet router in Docker on Nebuchadnezzar. Personal devices on the tailnet can use it to reach the
server and its VLAN, or as an exit node.

## Setup

1. Create a `.env` file in this folder containing `TS_AUTHKEY=<auth key>`.
1. Start the container from this folder:

   ```shell
   docker compose up -d
   ```

1. In the Tailscale admin console, approve the subnet route and exit node, and tag the device `tag:server`.

The device's identity is stored in `tailscale-state/`, which git also ignores. Never commit either one.

## Access Policy

The tailnet policy decides which Tailscale devices can reach each other. The router's VLAN rules don't apply to this
traffic. [policy.hujson](./policy.hujson) is a copy of the live policy, which is edited in the Tailscale admin console
under **Access controls**. Update the copy whenever the live policy changes, and leave real logins out of it.

| Device                       | Tag          | Can open connections to                                                                     |
| ---------------------------- | ------------ | ------------------------------------------------------------------------------------------- |
| Personal devices             | None         | The same user's devices, Home Assistant, Nebuchadnezzar, the Server subnet and the exit node |
| homeassistant                | `tag:ha`     | Nothing on the tailnet                                                                      |
| nebuchadnezzar-subnet-router | `tag:server` | Nothing on the tailnet                                                                      |

- Home Assistant and Nebuchadnezzar can still reply to connections that personal devices open.
- Only `tag:ha` can use Funnel, which Home Assistant needs for the Rachio webhook.
- Tags are assigned on the **Machines** page. If either tagged device is re-registered (for example, after deleting
  `tailscale-state`), check that its tag is still there. Without it, the device gets the same access as a personal device.
- To let a tagged device reach something new, add a narrow grant for that port and update the policy's `tests`.
