# Small MLAG lab with the layer 3+4 hash

This is the [Small lab](../small/README.md) with bonds that hash on addresses and ports: `transmit-hash-policy=layer-3-and-4` on the host bonds of both switches and `xmit_hash_policy layer3+4` on the Linux hosts. Each switch has one member of a host bond, so the hash of the hosts places the streams; the switch setting matches production.
The Small lab hashes on MAC addresses, so all traffic between two hosts uses one cable of a bond, and a fault on the other cable moves none of it.
Here every host cable carries pings, UDP and TCP in both directions, so every fault meets traffic, and the streams beside the fault show whether anything else stops.

The lab has its own name, `small-l34`, and management subnet, `172.30.123.0/24`, so it can run next to the Small lab. It differs from the Small lab in two more settings:

- `mlag-priority` 10 on switch1 and 20 on switch2 make switch1 the MLAG primary in every deploy, so a test can name the role it reboots.
- `mlag-lacp-fallback` is always written, because RouterOS 7.26rc4 changed its default from `yes` to `no`. A deploy without `MLAG_LACP_FALLBACK` gets `yes`. The lab therefore needs RouterOS 7.25 or newer; 7.24.8 rejects the setting.

The inventory is the Small lab's [devices.yml](../small/lab/devices.yml).

## Streams

[lab.yaml](lab/lab.yaml) has 6 ping streams and 12 transport streams. Each host pair has a ping stream, a UDP and a TCP transport stream on the cables of each switch. The hash places them, and the stream names say where:

| Host pair | Cables | ICMP identifier | Ports of UDP and TCP |
| --- | --- | --- | --- |
| host1 and host2 | `eth1` to switch1 | 3 | 41004, 42010 |
| host1 and host2 | `eth2` to switch2 | 1 | 41005, 42020 |
| host2 and host3 | `eth1` to switch1 | 4 | 41006, 42030 |
| host2 and host3 | `eth2` to switch2 | 2 | 41007, 42040 |
| host1 and host3 | `eth1` to switch1 | 6 | 41008, 42050 |
| host1 and host3 | `eth2` to switch2 | 5 | 41009, 42060 |

Networka numbers the ping streams in the order of the file, so a new ping stream goes to the end. During Baseline, every test checks the ping paths and uses `transport_path` to verify the UDP datagrams and TCP payload bytes on both host cables of each path in both directions. Check the per-cable counts in the report before interpreting an outage. [Cover every member of an LACP bond](https://narrowin.github.io/networka/bond-member-coverage/) shows how to choose ports and how to count UDP and TCP on each cable.

## Tests

| Test | Fault | Streams on the faulted cables | Limit of ping and UDP | Limit of TCP |
| --- | --- | --- | --- | --- |
| [baseline](tests/baseline.yaml) | None | None | 0 s | 0 s |
| [bond-member-loss](tests/bond-member-loss.yaml) | Each cable of host1 down and back | host1's streams on that cable | 1 s down, 4 s back | 1.9 s down, 7.3 s back |
| [primary-reboot](tests/primary-reboot.yaml) | Reboot of switch1, cables up | The streams of switch1 | 4 s | 7.3 s |
| [primary-reboot-cables-down](tests/primary-reboot-cables-down.yaml) | Reboot of switch1, its cables following it as ports on hardware do | The streams of switch1 | 4 s | 7.3 s |
| [secondary-reboot](tests/secondary-reboot.yaml) | Reboot of switch2, cables up | The streams of switch2 | 4 s | 7.3 s |
| [primary-power-loss](tests/primary-power-loss.yaml) | Power of switch1 off and on | The streams of switch1 | 5 s | 7.3 s |
| [cable-packet-loss](tests/cable-packet-loss.yaml) | Every frame from host1 to switch2 lost, carrier kept, then cleared | host1's streams on that cable | 4 s | 7.3 s |

Every other stream has a limit of 0 s in every step. TCP has a longer limit because it delivers again only at its next retransmission after the path returns; the test files give the reason beside each limit.

The Small lab fails cable-packet-loss on every [tested release](../releases/README.md): without `lacp-strict` its outage outlasts the LACP timeout. This lab keeps `lacp-strict` off too, so expect the same finding.

## Commands

Start, run, replay and remove the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab), with these values.

```sh
LAB=tests/small-l34 NAME=small-l34 CONFIG=tests/small/lab/devices.yml
```

For a run with `mlag-lacp-fallback=no`, run `export MLAG_LACP_FALLBACK=no` first and start the lab with `sudo env MLAG_LACP_FALLBACK=no tests/shared/start.sh "$LAB"`. `lab_nw` passes the value on, and the state checks prove it.
