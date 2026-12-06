# Two-pair power loss and RSTP comparison

Tested on 6 December 2026 in the OrbStack CHR lab. Every peer used RouterOS 7.26beta7, the same image digest `sha256:dbd8a548b23d2009372ff20dcd8f345cc3eaf31b39422b0e659c1f72e2656f10`, and fast LACP. All inter-pair bonds used `lacp-strict=yes`. Networka was pinned at `e46b60b712aa`. The RSTP labs retain pair A as root and check forwarding on all bridge ports. Each comparison changes only `min-links` on the inter-pair bonds and uses separate management subnets. [Spanning-tree-off labs](min-links-comparison.md) · [RSTP min-links=0](../two-pair-rstp-strict/README.md) · [RSTP min-links=1](../two-pair-rstp-strict-min-links-1/README.md)

## Method

- The primary-path deployments gave host1 address `10.110.0.11`, and both streams used the member joining switch-a1 and switch-b1. The secondary-path deployments used `10.110.0.10` and the member joining switch-a2 and switch-b2. Host2 stayed at `10.110.0.12`. The two-pair wiring, MAC addresses, Linux bond settings and RouterOS campaign version were held fixed.
- Each test had its own preflight pings in both directions. The saved in-test captures match echo requests and replies at both ends of the chosen inter-pair member in the three seconds immediately before the fault. The path column gives the two matched packet counts. The other member carried none of those sequences. For the member flap this check applies to the initial cut.
- Power loss takes all of the target's data cables down and pauses the CHR guest for 20 s. Power return resets the guest and Networka checks a fresh boot and recovered lab state. The tables report the power-loss and power-return steps separately. Reboot uses RouterOS's reboot command.
- Each cell uses the worst measured direction in that step. The linked report gives both directions, state checks, and any log rule. Reboot and power-loss steps use the existing 5 s limit per stream. The member-flap steps use their existing 3 s limit.

## What changed

- With spanning tree off, every power-loss step met the 5 s limit under both settings. All four `min-links=0` tests breached it on power return, and all four `min-links=1` tests passed. On switch-a1's power return with `min-links=0`, the first lost request in the longest host1 → host2 outage was visible on the member to the returning peer without a matching reply. That same member had been withdrawn during power loss.
- With RSTP, the captures recorded pair B's bridge ID advertised as root while switch-a1 rebooted, under both settings. During switch-a1 power loss the advertised root also changed. `min-links=1` brought switch-a1's power-return traffic within 5 s while leaving the initial power-loss outage over the limit.
- With RSTP and `min-links=1`, switch-b1's reboot met the limit. Both peer reboots in root pair A exceeded it. During switch-a2's reboot, the RSTP frames captured on the two inter-pair members continued to advertise the original root ID, so the switch-a1 root-change observation does not explain both failures.
- The RSTP inter-pair member flap stayed within the 3 s traffic limit under both settings. The `min-links=0` run failed because switch-a2 lost the watched host1 entry `02:00:00:11:00:11` from its host table. The `min-links=1` run passed the host-table and traffic checks.

## Power loss with spanning tree off

| Peer | min-links=0 | min-links=1 |
| --- | --- | --- |
| switch-a1 | Power loss 0.00–0.21 s, Power return 16.46–16.66 s · [FAIL](runs/live-20261206-power-rstp/power-loss-a-primary/report.md) · [path 30 / 29](runs/live-20261206-power-rstp/power-loss-a-primary/path-proof.txt) | Power loss 0.00–0.21 s, Power return 0.30–0.52 s · [PASS](../two-pair-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-a-primary/report.md) · [path 30 / 29](../two-pair-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-a-primary/path-proof.txt) |
| switch-b1 | Power loss 0.00–0.21 s, Power return 19.14–19.35 s · [FAIL](runs/live-20261206-power-rstp/power-loss-b-primary/report.md) · [path 30 / 30](runs/live-20261206-power-rstp/power-loss-b-primary/path-proof.txt) | Power loss 0.00–0.21 s, Power return 0.31–0.52 s · [PASS](../two-pair-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-b-primary/report.md) · [path 29 / 30](../two-pair-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-b-primary/path-proof.txt) |
| switch-a2 | Power loss 0.00–0.22 s, Power return 18.87–19.08 s · [FAIL](runs/live-20261206-power-rstp/power-loss-a-secondary/report.md) · [path 29 / 29](runs/live-20261206-power-rstp/power-loss-a-secondary/path-proof.txt) | Power loss 0.00–0.21 s, Power return 0 s · [PASS](../two-pair-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-a-secondary/report.md) · [path 30 / 30](../two-pair-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-a-secondary/path-proof.txt) |
| switch-b2 | Power loss 0.00–0.21 s, Power return 16.76–16.97 s · [FAIL](runs/live-20261206-power-rstp/power-loss-b-secondary/report.md) · [path 29 / 29](runs/live-20261206-power-rstp/power-loss-b-secondary/path-proof.txt) | Power loss 0.00–0.21 s, Power return 0.00–0.21 s · [PASS](../two-pair-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-b-secondary/report.md) · [path 30 / 29](../two-pair-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-b-secondary/path-proof.txt) |

## Reboot with RSTP

| Peer | min-links=0 | min-links=1 |
| --- | --- | --- |
| switch-a1 | 24.21–24.41 s · [FAIL](../two-pair-rstp-strict/runs/live-20261206-power-rstp/reboot-a-primary/report.md) · [path 29 / 29](../two-pair-rstp-strict/runs/live-20261206-power-rstp/reboot-a-primary/path-proof.txt) | 21.04–21.24 s · [FAIL](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/reboot-a-primary/report.md) · [path 30 / 29](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/reboot-a-primary/path-proof.txt) |
| switch-b1 | 22.20–22.42 s · [FAIL](../two-pair-rstp-strict/runs/live-20261206-power-rstp/reboot-b-primary/report.md) · [path 30 / 29](../two-pair-rstp-strict/runs/live-20261206-power-rstp/reboot-b-primary/path-proof.txt) | 3.02–3.22 s · [PASS](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/reboot-b-primary/report.md) · [path 29 / 30](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/reboot-b-primary/path-proof.txt) |
| switch-a2 | 20.00–20.21 s · [FAIL](../two-pair-rstp-strict/runs/live-20261206-power-rstp/reboot-a-secondary/report.md) · [path 29 / 29](../two-pair-rstp-strict/runs/live-20261206-power-rstp/reboot-a-secondary/path-proof.txt) | 15.85–16.05 s · [FAIL](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/reboot-a-secondary/report.md) · [path 29 / 30](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/reboot-a-secondary/path-proof.txt) |
| switch-b2 | 19.06–19.27 s · [FAIL](../two-pair-rstp-strict/runs/live-20261206-power-rstp/reboot-b-secondary/report.md) · [path 29 / 29](../two-pair-rstp-strict/runs/live-20261206-power-rstp/reboot-b-secondary/path-proof.txt) | 3.12–3.33 s · [PASS](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/reboot-b-secondary/report.md) · [path 29 / 29](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/reboot-b-secondary/path-proof.txt) |

## Power loss with RSTP

| Peer | min-links=0 | min-links=1 |
| --- | --- | --- |
| switch-a1 | Power loss 10.02–10.23 s, Power return 23.45–23.66 s · [FAIL](../two-pair-rstp-strict/runs/live-20261206-power-rstp/power-loss-a-primary/report.md) · [path 29 / 30](../two-pair-rstp-strict/runs/live-20261206-power-rstp/power-loss-a-primary/path-proof.txt) | Power loss 10.44–10.65 s, Power return 1.04–1.25 s · [FAIL](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-a-primary/report.md) · [path 30 / 30](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-a-primary/path-proof.txt) |
| switch-b1 | Power loss 0.00–0.21 s, Power return 20.10–20.31 s · [FAIL](../two-pair-rstp-strict/runs/live-20261206-power-rstp/power-loss-b-primary/report.md) · [path 29 / 30](../two-pair-rstp-strict/runs/live-20261206-power-rstp/power-loss-b-primary/path-proof.txt) | Power loss 0.10–0.31 s, Power return 0.32–0.52 s · [PASS](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-b-primary/report.md) · [path 30 / 29](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-b-primary/path-proof.txt) |
| switch-a2 | Power loss 0.11–0.31 s, Power return 16.65–16.85 s · [FAIL](../two-pair-rstp-strict/runs/live-20261206-power-rstp/power-loss-a-secondary/report.md) · [path 30 / 29](../two-pair-rstp-strict/runs/live-20261206-power-rstp/power-loss-a-secondary/path-proof.txt) | Power loss 0.11–0.31 s, Power return 0.73–0.94 s · [PASS](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-a-secondary/report.md) · [path 30 / 30](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-a-secondary/path-proof.txt) |
| switch-b2 | Power loss 0.00–0.21 s, Power return 18.36–18.57 s · [FAIL](../two-pair-rstp-strict/runs/live-20261206-power-rstp/power-loss-b-secondary/report.md) · [path 29 / 29](../two-pair-rstp-strict/runs/live-20261206-power-rstp/power-loss-b-secondary/path-proof.txt) | Power loss 0.00–0.21 s, Power return 0.83–1.04 s · [PASS](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-b-secondary/report.md) · [path 29 / 29](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/power-loss-b-secondary/path-proof.txt) |

## Inter-pair member flap with RSTP

| Peer | min-links=0 | min-links=1 |
| --- | --- | --- |
| switch-a1 ↔ switch-b1 | Member down 0.11–0.31 s, Member back 1.99–2.19 s · [FAIL](../two-pair-rstp-strict/runs/live-20261206-power-rstp/inter-pair-member-flap/report.md) · [path 29 / 29](../two-pair-rstp-strict/runs/live-20261206-power-rstp/inter-pair-member-flap/path-proof.txt) | Member down 0.00–0.21 s, Member back 1.57–1.78 s · [PASS](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/inter-pair-member-flap/report.md) · [path 30 / 29](../two-pair-rstp-strict-min-links-1/runs/live-20261206-power-rstp/inter-pair-member-flap/path-proof.txt) |

## Recommendation

Use `lacp-strict=yes min-links=1` on the inter-pair bonds as the reference for this straight-connected two-pair design with spanning tree off. It passed the four path-verified reboots and all four power-loss tests. In the RSTP topology, keep `min-links=1` as the comparison setting and keep pair A's reboot and primary power-loss tests open against the existing limit. Investigate root placement and BPDU and port-state recovery on those paths before qualifying that topology.

The comparison reuses one shared RouterOS startup config, the existing reboot and member-flap YAML, and Networka's existing power actions. The two settings use the same data wiring, pings and judge. Changing host1's address selects the other bond member without reconfiguring a switch during a test. Each run proves the resulting path from packets at both ends.

All 26 runs had a valid pre-fault path check. Every saved `report.md` and `result.json` reproduced byte for byte on replay. Full captures, state evidence and replays stay under `test-results/two-pair-power-rstp-20261206/`. This is one run per test and setting on CHR with the current straight inter-pair wiring, and one root placement under RSTP.
