# Small lab with a bonded peer link, production settings

This is the [Small lab with a bonded peer link](../small-bonded-peer-link/README.md) with the peer bond settings of a production CRS326 pair whose peer link has two members: `lacp-rate=30secs`, `lacp-strict=no` and `min-links=0`.
The host bonds, the MAC-move host on switch2 and spanning tree off are unchanged.
The lab has its own name, `small-bonded-peer-link-production`, and management subnet, `172.30.122.0/24`, so it can run next to the other labs.

The folder holds only what differs: [topology.clab.yml](lab/topology.clab.yml), which sets `PEER_BOND_LACP_RATE`, `PEER_BOND_LACP_STRICT` and `PEER_BOND_MIN_LINKS` for the shared startup config, and [lab.yaml](lab/lab.yaml), which checks those three settings and both peer bond members forwarding on both peers before and after every test.
The startup config, host setup and inventory are the files of the [Small lab with a MAC-move host](../small-mac-move/lab); without the three values the startup config keeps the bonded peer link lab's `lacp-rate=1sec lacp-strict=yes min-links=1`.

## Tests

Both tests impair containerlab `switch1:eth5`, RouterOS `ether6`, one of the two peer bond members, with 100% packet loss for 120 s while carrier stays up, as a failing SFP does. The other member, `ether2`, keeps working.

- [peer-member-one-way-loss](tests/peer-member-one-way-loss.yaml) drops only the frames switch1 sends on `ether6`.
- [peer-member-two-way-loss](tests/peer-member-two-way-loss.yaml) drops the frames in both directions.

With a 30 s LACP rate the partner times out after about 90 s, as MikroTik staff wrote in [forum topic 274744, post #67](https://forum.mikrotik.com/t/ros-mlag-use-cases-known-issues-and-fixes/274744/67).
The fault runs in twelve 10 s steps, so the `watch_mlag_state` packet counters of `ether6` per step show when the member stopped carrying traffic, and the MLAG state samples show whether MLAG stayed connected.

| Limit | Value | Reason |
| --- | --- | --- |
| host1 and MAC-move host streams during the fault and its removal | 4 s | Availability need, the same as the Small cable-packet-loss test. A 90 s LACP timeout is expected to exceed it, so FAIL is the known behaviour. |
| host1-to-host2 during the fault | 0 s | Its traffic stays on each peer and never crosses the peer link while MLAG stays connected. |
| Switch log | `peer link down` and `heartbeat timeout` must not appear | MLAG must keep its peer link while one member fails and the other works. |
| End of the fault | `ether6` keeps carrier and is not distributing on either peer; `ether2` forwards; MLAG connected | A failed member must be out of the bond after 120 s. |
| Removal of the fault | 120 s recovery deadline | The lab state needs `ether6` forwarding again: three 30 s LACP intervals plus 30 s for the state reads. |

The host1 streams cross the peer link on `ether6` from switch1, as the [bonded peer link lab's wire-path evidence](../small-bonded-peer-link/runs/live-20261206-networka-main/peer-bond-member-loss-and-primary-reboot/path-proof.txt) showed with the same fixed MAC addresses.

## Run the test

Run both tests on a GitHub-hosted runner as [Lab calibration](../../docs/tests/README.md#lab-calibration) describes, with `lab=small-bonded-peer-link-production`.
In the VM, use the procedure in [Run a lab](../../docs/tests/README.md#run-a-lab) with these values.

```sh
LAB=tests/small-bonded-peer-link-production
NAME=small-bonded-peer-link-production
CONFIG=tests/small-bonded-peer-link-production/lab/devices.yml
TEST=peer-member-one-way-loss
```

## Live result

On 9 December 2026 both tests ran once on RouterOS 7.26rc1 (`mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`) and Networka commit `4cf2c51`, on one deploy on a GitHub-hosted runner, [lab calibration run 48235963828](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48235963828), artifact `lab-small-bonded-peer-link-production`. Both are FAIL, and both replays gave the saved verdict. Times below are the reports' times from the start of the quiet window.

| Test | Verdict | Fault applied | MLAG lost | Longest outage, host1 and MAC-move host | MLAG connected again | ether6 stopped carrying traffic | Lab state after removal |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [peer-member-one-way-loss](runs/calibration-20261209-7.26rc1/peer-member-one-way-loss/report.md) | FAIL | 8.002 s | switch2 `MLAG: remote heartbeat timeout` at 22.356 s, both peers `connecting` at 22.810 s | host1 → MAC-move host 70.095 to 70.304 s | 78.815 s | step 70 to 80 s | pass at 141.344 s, removal at 128.518 s |
| [peer-member-two-way-loss](runs/calibration-20261209-7.26rc1/peer-member-two-way-loss/report.md) | FAIL | 7.999 s | switch1 heartbeat timeout at 16.444 s, switch2 at 21.434 s | MAC-move host → host1 77.735 to 77.943 s | 86.885 s | step 80 to 90 s | pass at 152.701 s, removal at 128.536 s |

- MLAG did not stay connected. With one peer bond member losing every frame, the heartbeat timed out after a few seconds; both peers kept logging `"bridge" peer link down` and stayed `connecting` until the member left the bond.
- ether6 stayed in the peer bond until the step named in the table: in the step before it switch1 still sent 138 (one way) or 9 (both ways) packets on ether6, and from that step on 2 packets or fewer per 10 s, as few as slow LACP alone sends. Traffic and MLAG came back in the same step. The member left well before the end of the fault, as the state check at 120 s confirms: ether6 kept carrier and was not distributing on either peer.
- host1-to-host2, which stays on each peer, lost no ping in either test.
- After the loss was removed, ether6 rejoined and no stream lost a ping.
- The switch log shows no LACP message for ether6, because the startup config sends only the interface, script, warning, error and critical topics to the collector; the member timing comes from the per-step packet counters, at 10 s resolution.

The second outage stream of each test is marked diagnostic only in its report, with the reply absences its report lists: 53.0401 to 70.7674 s (MAC-move host → host1, one way) and 77.7428 to 77.951 s (host1 → MAC-move host, both ways).
