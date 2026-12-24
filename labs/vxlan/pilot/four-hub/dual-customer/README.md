# Acme and Northstar across two hub pairs

This is the direct WireGuard and eBGP four-hub lab with Acme and Northstar
on both sites. The containerlab deployment is `vpn-two-customer-four-hub`.
It has its own management network and WireGuard keys.
[Networka failover report and replay](REPORT.md)

| Site | Preferred hub | Standby | Acme Smart Meter | Northstar Smart Meter |
| --- | --- | --- | --- | --- |
| Site 1 | A | B | `192.168.50.10` | `192.168.50.10` |
| Site 2 | C | D | `192.168.51.10` | `192.168.51.10` |

Each central client uses `10.10.1.10/24` in its own VRF. The access switch
tags Acme on VLAN 110 and Northstar on VLAN 120. The four hub links carry
both tags. Each tag maps to its customer VRF at both ends of the link.
Each site keeps the customer service interfaces local. Acme Heating
continues to use `10.20.60.10` at Site 2.

The customer VRFs carry the decrypted traffic and the eBGP peers. Each
customer has its own WireGuard interface and keys on each hub-to-site path.
The outer sockets and provider WAN use the main routing table.
[RouterOS WireGuard VRF behavior](https://manual.mikrotik.com/docs/virtual-private-networks/wireguard/#the-vrf-parameter-in-the-wireguard-context)

## Deploy with protected resources

Run from this directory on a Linux host with containerlab, Docker, and
WireGuard tools. Generate the keys on the checkout that supplies the
startup files. Re-running the key preparation uses the existing local keys.

```sh
sh prepare.sh
sudo containerlab deploy --topo topology.clab.yml
sudo sh protect-host.sh
```

The topology assigns a different CPU set to every CHR. The defaults use
the lab VM's 14 online CPUs. To use different CPU sets, override
`FOUR_HUB_INGRESS_CPUS`, `FOUR_HUB_HUB_A_CPUS`, `FOUR_HUB_HUB_B_CPUS`,
`FOUR_HUB_HUB_C_CPUS`, `FOUR_HUB_HUB_D_CPUS`, `FOUR_HUB_SITE_1_CPUS` and
`FOUR_HUB_SITE_2_CPUS` when deploying. The resource script raises the CPU
share weight, reserves 512 MiB of memory and disables swap for the seven
CHR containers. These settings protect routing and BFD processing while
a standby CHR comes back under load. Set `FOUR_HUB_CPU_SHARES` when running
the resource script to override the default of 8192 shares.

## Run Networka fault tests

New runs need Networka from its `main` branch at `245c0a6` or later. The
pinned wheel of the [replay instructions](REPORT.md#replay-from-a-clean-checkout)
replays the saved runs and cannot load these lab and test files. Save live
captures and worker records to a Linux-native filesystem on the lab machine.

Run the four cases in [tests/](tests/). The two standby restart cases
require zero ICMP and UDP loss from either site throughout the restart.
The active-loss cases require the affected site to use its standby hub
while the other site continues to use its preferred hub with zero loss.
Each step gives every transport stream one limit under `max_outage_s`. When
an active hub loses or regains power, the affected site may have an outage
of 0.99 s for ping and UDP and 1.5 s for TCP. Every other limit is 0. The
1.5 s is provisional. Give each run a fresh `METER_PORT` and output directory.

The tests open a TCP connection from each meter to its own central client.
The original socket must survive and deliver every numbered record in
order. UDP flows continuously in both directions. The two tenants use
identical TCP and UDP tuples per site, with distinct application identities
in the saved evidence. Path checks use the four captured ingress links.

For example, with that Networka build installed at `$nw_env`, run the
standby Hub B case from this directory on the Linux lab machine.

```sh
out=$(mktemp -d /var/tmp/four-hub-networka.XXXXXX)
uv_bin=$(command -v uv)
sudo env "PATH=$PATH:/usr/sbin:/sbin" METER_PORT=43080 \
  nice -n -8 "$uv_bin" run --no-project --python "$nw_env/bin/python" nw \
  --inventory-prefer config test run \
  tests/hub-b-standby-restart.yaml --config devices.yml \
  --lab clab-vpn-two-customer-four-hub --save "$out"
```
