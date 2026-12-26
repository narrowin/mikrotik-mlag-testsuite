# Small lab with a bonded peer link, production settings

This is the [Small lab with a bonded peer link](../small-bonded-peer-link/README.md) with the peer bond settings of a production CRS326 pair whose peer link has two members: `lacp-rate=30secs`, `lacp-strict=no` and `min-links=0`.
The host bonds, the MAC-move host on switch2 and spanning tree off are unchanged.
The lab has its own name, `small-bonded-peer-link-production`, and management subnet, `172.30.122.0/24`, so it can run next to the other labs.

The folder holds only what differs: [topology.clab.yml](lab/topology.clab.yml), which sets `PEER_BOND_LACP_RATE`, `PEER_BOND_LACP_STRICT` and `PEER_BOND_MIN_LINKS` for the shared startup config and `COLLECTOR_EXTRA_TOPICS=info` so the switches also send info messages to the collector, and [lab.yaml](lab/lab.yaml), which checks those three settings and both peer bond members forwarding on both peers before and after every test.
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
| host1-to-host2 during the fault | 0 s | Its traffic stays on each peer and does not cross the peer link, so the fault does not touch it. |
| host1-via-switch2-to-host2 and host2-to-mac-move-host during the fault | 0 s | They do not cross `ether6`: the first stays on the cables to switch2, the second crosses the peer bond on `ether2`. MLAG must keep both delivering. |
| Switch log | `peer link down` and `heartbeat timeout` must not appear | MLAG must keep its peer link while one member fails and the other works, and its heartbeats must keep reaching the other peer over ether2; RouterOS warns after three missed heartbeat intervals ([ADR 0003](../../docs/adr/0003-a-test-is-a-yaml-file-and-every-limit-carries-its-reason-next-to-it.md)). |
| End of the fault | `ether6` keeps carrier and is not distributing on either peer; `ether2` forwards; MLAG connected | A failed member must be out of the bond after 120 s. |
| Removal of the fault | 120 s recovery deadline | The lab state needs `ether6` forwarding again: three 30 s LACP intervals plus 30 s for the state reads. |

The path check in the first step proves the bond members of every stream; the [bonded peer link lab](../small-bonded-peer-link/README.md#run-the-test) lists them.
The runs below had neither this check nor the two streams that stay off `ether6`. For them the host1 streams are inferred to cross the peer link on `ether6` from switch1. This lab's own `watch_mlag_state` counters in the quiet window of [peer-member-one-way-loss](runs/calibration-20261209-7.26rc1/peer-member-one-way-loss/report.md) in run 48235963828 support it: host1 sent into switch1 (switch1 `ether3` rx 124, switch2 `ether3` rx 11), the MAC-move host sits on switch2 `ether5`, and switch1 sent 98 packets on `ether6` and 2 on `ether2`. The counters do not tell streams apart, and the run has no capture on the peer bond.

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

Both tests ran twice on RouterOS 7.26rc1 (`mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`), each time on one deploy on a GitHub-hosted runner. All four are FAIL, and every replay gave the saved verdict. Times are the reports' times from the start of the quiet window.

- On 9 December 2026, [lab calibration run 48235963828](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48235963828), Networka `4cf2c51`, artifact `lab-small-bonded-peer-link-production`, folder [calibration-20261209-7.26rc1](runs/calibration-20261209-7.26rc1). The switches sent the interface, script, warning, error and critical topics.
- On 9 December 2026, [lab calibration run 48241251832](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48241251832), Networka `79619cb`, artifact `lab-small-bonded-peer-link-production`, folder [calibration-20261209-7.26rc1-info-log](runs/calibration-20261209-7.26rc1-info-log). The switches also sent the info topic (`COLLECTOR_EXTRA_TOPICS=info`).

The column _Judged outage_ gives each stream's longest outage and the fault steps that judged it FAIL; the report marks that stream's other steps up to the end of the outage diagnostic only.
The column _First step with no ether6 traffic_ names the first 10 s step whose `watch_mlag_state` counters show switch1 sending 2 packets or fewer on `ether6`, as few as slow LACP alone sends.

| Run | Test | Verdict | Fault applied | MLAG lost | Judged outage, host1 and MAC-move host | MLAG connected again | First step with no ether6 traffic | Lab state after removal |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 48235963828 | [peer-member-one-way-loss](runs/calibration-20261209-7.26rc1/peer-member-one-way-loss/report.md) | FAIL | 8.002 s | switch2 `MLAG: remote heartbeat timeout` at 22.356 s, both peers `connecting` at 22.810 s | host1 → MAC-move host 70.095 to 70.304 s, FAIL in steps 0 to 80 s; MAC-move host → host1 53.0401 to 70.7674 s, FAIL in steps 0 to 30 s | 78.815 s | 70 to 80 s; 138 packets in the step before | pass at 141.344 s, removal at 128.518 s |
| 48235963828 | [peer-member-two-way-loss](runs/calibration-20261209-7.26rc1/peer-member-two-way-loss/report.md) | FAIL | 7.999 s | switch1 heartbeat timeout at 16.444 s, switch2 at 21.434 s | host1 → MAC-move host 77.7428 to 77.951 s, FAIL in steps 0 to 20 s; MAC-move host → host1 77.735 to 77.943 s, FAIL in steps 0 to 80 s | 86.885 s | 80 to 90 s; 56 packets in the step before | pass at 152.701 s, removal at 128.536 s |
| 48241251832 | [peer-member-one-way-loss](runs/calibration-20261209-7.26rc1-info-log/peer-member-one-way-loss/report.md) | FAIL | 8.045 s | switch2 heartbeat timeout at 22.682 s, both peers `connecting` at 22.708 s | host1 → MAC-move host 79.664 to 79.872 s, FAIL in steps 0 to 80 s; MAC-move host → host1 70.408 to 79.8942 s, FAIL in steps 0 to 20 s | 89.714 s | 80 to 90 s; 146 packets in the step before | pass at 148.791 s, removal at 128.550 s |
| 48241251832 | [peer-member-two-way-loss](runs/calibration-20261209-7.26rc1-info-log/peer-member-two-way-loss/report.md) | FAIL | 7.995 s | switch2 heartbeat timeout at 15.113 s, switch1 at 20.112 s | host1 → MAC-move host 80.536 to 80.744 s, FAIL in steps 0 to 30 s and 80 to 90 s; MAC-move host → host1 75.8559 to 81.1681 s, FAIL in steps 0 to 70 s | 88.884 s | 90 to 100 s; 18 packets in the step before | pass at 153.213 s, removal at 128.528 s |

- MLAG did not stay connected. With one peer bond member losing every frame, the heartbeat timed out in the first or second fault step, and both peers stayed `connecting` until about the time ether6 left the bond.
- With the info topic, both peers logged `"bridge" peer link down` and, about 1 s later, `"bridge" peer link up`, every 6 s while MLAG was `connecting`, and then `"bridge" peer connected` with the primary and secondary roles.
- The switch log shows no message for ether6 leaving or rejoining the peer bond, in either run. RouterOS documents no bonding or LACP logging topic, and with the info topic added RouterOS 7.26rc1 still logged none, so the member timing comes only from the per-step packet counters, at 10 s resolution.
- In the one-way tests MLAG connected again in the first step with no ether6 traffic. In the two-way tests it connected one step earlier, while switch1 still sent 56 and 18 packets on ether6 in that step.
- The member left well before the end of the fault in all four tests: the state check at 120 s passed, with ether6 keeping carrier and not distributing on either peer.
- The state check at the end of the first fault step failed in both two-way tests, because MLAG was already `connecting`; it passed in both one-way tests.
- host1-to-host2, which stays on each peer, lost no ping in any test.
- After the loss was removed, ether6 rejoined and no stream lost a ping.

Run 48241251832 also measured, after MLAG connected again in the one-way test, 0.416 to 0.624 s for both host streams in step 80 to 90 s, within the 4 s limit. In its two-way test step 70 to 80 s is ERROR, because neither stream had a valid sender cadence in that step.

Each report marks the stream steps with an invalid sender cadence or no sender pings diagnostic only and lists their reply absences without judging them. For example, in the one-way test of run 48235963828 the outage 53.0401 to 70.7674 s (MAC-move host → host1) is FAIL in steps 0 to 30 s and diagnostic only in steps 30 to 60 s.
