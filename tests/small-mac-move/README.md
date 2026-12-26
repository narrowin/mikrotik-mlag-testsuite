# Small MLAG with a MAC-move host

This lab shows whether an MLAG pair keeps delivering when a host's MAC address moves from one switch to the other, and how it handles cable, peer link, reboot and power faults. Both switches run with spanning tree off. Switch1 is configured as MLAG primary and switch2 as MLAG secondary. `host1` and `host2` each have an LACP bond with one bond member on each switch. The MAC-move host, `mac-move-host`, uses an active-backup bond with the same MAC address on either bond member.

## Live runs

Run on 28 November 2026 with RouterOS 7.26beta7 in our CHR image `ghcr.io/narrowin/vrnetlab_mikrotik_routeros@sha256:dbd8a548b23d2009372ff20dcd8f345cc3eaf31b39422b0e659c1f72e2656f10` and Networka 0.5.2+chr.5. Each listed test ran once. `mac-age-relearn` ran with the ageing profile. Every replay produced byte-identical `result.json` and `report.md`. The links open the generated reports, and [image-proof.json](runs/live-20261128-image-dbd8a548/image-proof.json) and [image-proof-age.json](runs/live-20261128-image-dbd8a548/image-proof-age.json) record the image of every node; full evidence stays in `test-results/live-20261128-image-dbd8a548/small-mac-move/` and `test-results/live-20261128-image-dbd8a548/small-mac-move-age/`.

- [PASS — baseline](runs/live-20261128-image-dbd8a548/baseline/report.md)
- [PASS — bond-member-loss](runs/live-20261128-image-dbd8a548/bond-member-loss/report.md)
- [ERROR — lacp-timeout](runs/live-20261128-image-dbd8a548/lacp-timeout/report.md)
- [PASS — mac-age-relearn](runs/live-20261128-image-dbd8a548/mac-age-relearn/report.md)
- [PASS — mac-move](runs/live-20261128-image-dbd8a548/mac-move/report.md)
- [PASS — member-flap-repeat](runs/live-20261128-image-dbd8a548/member-flap-repeat/report.md)
- [PASS — peer-link-loss](runs/live-20261128-image-dbd8a548/peer-link-loss/report.md)
- [PASS — primary-power-loss](runs/live-20261128-image-dbd8a548/primary-power-loss/report.md)
- [PASS — primary-reboot](runs/live-20261128-image-dbd8a548/primary-reboot/report.md)
- [PASS — secondary-power-loss](runs/live-20261128-image-dbd8a548/secondary-power-loss/report.md)
- [FAIL — secondary-reboot](runs/live-20261128-image-dbd8a548/secondary-reboot/report.md)

lacp-timeout is ERROR. On 27 November 2026 with the official `mikrotik/chr` image and Networka 0.5.2 it failed.

## Run a test

Run the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab), with these values. The MAC-move lab has its own inventory, because its third host is `mac-move-host`.

```sh
LAB=tests/small-mac-move NAME=small-mlag-mac-move CONFIG=tests/small-mac-move/lab/devices.yml
```

Use the default profile for every test except MAC ageing. For `TEST=mac-age-relearn`, start the lab with the `age` argument, which starts both switches at ten seconds of ageing and pins the necessary host neighbours:

```sh
sudo tests/shared/start.sh "$LAB" age
```

Run and replay the test as in [Run a lab](../../docs/tests/README.md#run-a-lab). The test itself clears both egress filters. Then remove the lab with the ageing value it was started with, which discards the profile:

```sh
sudo env SMALL_MAC_MOVE_AGE=10s containerlab destroy -t "$LAB/lab/topology.clab.yml" --cleanup
```

## Tests

| Test | Traffic and evidence |
| --- | --- |
| [Baseline](tests/baseline.yaml) | Switch forwarding, peer carrier, both host bonds and both directions between host1 and host2. |
| [Single member](tests/bond-member-loss.yaml), [repeated member flaps](tests/member-flap-repeat.yaml) | Host1 cable to switch1, once for eight seconds or five times for one second each. The repeated test samples unrelated bridge host entries on both switches. |
| [Peer link](tests/peer-link-loss.yaml) | Fifteen-second cut at both switches, with MLAG and RouterOS carrier checks. |
| [LACP timeout](tests/lacp-timeout.yaml) | Eight seconds without host1 LACPDUs to switch1, with carrier, local timeout flags and restored partner flags checked. |
| [Primary reboot](tests/primary-reboot.yaml), [secondary reboot](tests/secondary-reboot.yaml) | Checked role and native uptime reset. The secondary reboot test also checks for returned broadcast and unknown-unicast probes on both sender members. |
| [Primary power loss](tests/primary-power-loss.yaml), [secondary power loss](tests/secondary-power-loss.yaml) | Twenty seconds off, neighbour carrier withdrawal and a new boot. |
| [MAC move](tests/mac-move.yaml), [MAC age and relearn](tests/mac-age-relearn.yaml) | Host table state, switch TAP packet evidence and delivery on all six streams. |

## Streams

[direct-lab.yaml](lab/direct-lab.yaml) has the streams between host1 and host2, and [link-lab.yaml](lab/link-lab.yaml) also has those to and from the MAC-move host.
Both lab files end with `host1-via-switch2-to-host2`, which leaves host1 from `via-switch2`, a second interface on its bond (MAC `02:00:00:11:00:21`, 10.110.0.22) set up by [host-setup.sh](lab/host-setup.sh).
The hash of both hosts puts this stream on their cables to switch2 and the other streams they send on their cables to switch1, so every bond member of host1 and host2 carries stream traffic in both directions.
The path check in the Baseline step proves it in the baseline, MAC age and relearn, reboot and power-loss tests.
The MAC-move host uses one bond member at a time, as its active-backup bond intends; only the MAC move test loads both, one after the other.

The stream on switch2's cables has a 0 s limit where the fault is at switch1 or its cables, and the limit of the other streams where switch2 is rebooted or powered off or the peer link is cut.

## Observation limits

MAC ageing deliberately silences the MAC-move host for 25 s. The retained 26 s combined interruption limit includes that silence; it is not a 26 s relearning allowance. The typed action separately requires delivery and the end of unknown-unicast flooding within the existing 1 s `relearn_s`, measured from the first returning host frame at a switch TAP. The two unaffected host1-to-host2 streams and the subsequent recovery step retain their 0 s limits.

Reports show those deliberate interruptions separately from ordinary traffic outages. The results summary excludes them while they remain within their combined limits, and still highlights a confirmed limit breach.

The cable tests record switch log events and state samples. Precise guest carrier deadlines, withdrawn member TAP observations and per-port LACP frame histories remain open. The secondary reboot checks baseline flood copies at host2. The historical receiver checks also watched the MAC-move host.
