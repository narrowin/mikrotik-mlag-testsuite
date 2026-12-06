# RouterOS 7.25.2 two-pair primary rejoin

All 16 runs recovered the original shared LACP system ID on both measured bonds and passed the final state check.
The peers briefly advertised different IDs in 14 runs.
All 16 exceeded the 5 s traffic outage limit.

On 6 December 2026, the two-pair lab used RouterOS 7.25.2 CHR on arm64 and Networka `a10e1dbe9276`.
All runs used the existing primary reboot and power-loss tests, fast LACP, and the same startup config as the 7.24.7 comparison.
The startup config creates the bonds before enabling MLAG and omits `lacp-strict`.
`min-links` was set on the inter-pair bonds.
Pair A was the configured RSTP root.
The official CHR base image digest was `sha256:56b24c2b5fd0195c57966e40587d28f05af6c2c0ad0aa406f4e785a68e8bf778`.
The lab added the same startup hook and tc overlay as 7.24.7. [MikroTik CHR image](https://hub.docker.com/r/mikrotik/chr)
There was one qualified CHR run per test and setting. CRS switch hardware requires a separate test.
Two initial attempts stopped at capture preflight and two at Networka's quiet-window check.
All four stopped before dispatch and were retried.

MikroTik lists an LACP system ID synchronization fix for bonds created before MLAG. [7.25.2 changelog](https://forum.mikrotik.com/t/7-25-2-stable-is-released/274638)
For comparison, see the persistent split during 7.24.7 pair A power return. [7.24.7 wire evidence](../live-20261206-lts/primary-power-return-lacp.md)

## Traffic outages

Each result shows the longest bounded outage across both directions.
Power-loss results give power loss / power return.
The limit is 5 s and the checked state must return within 60 s for reboot or 180 s for power return.

| STP mode | Peer | Fault | min-links=0 | min-links=1 |
| --- | --- | --- | --- | --- |
| Spanning tree off | switch-a1 | Reboot | 15.87–16.08 s · [FAIL](stable-off-m0/measurement/reboot-a-primary/report.md) | 18.11–18.32 s · [FAIL](stable-off-m1/measurement/reboot-a-primary/report.md) |
| Spanning tree off | switch-b1 | Reboot | 16.83–17.03 s · [FAIL](stable-off-m0/measurement/reboot-b-primary/report.md) | 17.29–17.49 s · [FAIL](stable-off-m1/measurement/reboot-b-primary/report.md) |
| Spanning tree off | switch-a1 | Power loss / return | 0.21–0.42 s / 22.49–22.70 s · [FAIL](stable-off-m0/measurement/power-loss-a-primary/report.md) | 0.00–0.21 s / 21.97–22.18 s · [FAIL](stable-off-m1/measurement/power-loss-a-primary/report.md) |
| Spanning tree off | switch-b1 | Power loss / return | 0.31–0.52 s / 19.17–19.38 s · [FAIL](stable-off-m0/measurement/power-loss-b-primary/report.md) | 0.00–0.21 s / 20.63–20.84 s · [FAIL](stable-off-m1/measurement/power-loss-b-primary/report.md) |
| RSTP | switch-a1 | Reboot | 25.63–25.83 s · [FAIL](stable-rstp-m0/measurement/reboot-a-primary/report.md) | 26.92–27.13 s · [FAIL](stable-rstp-m1/measurement/reboot-a-primary/report.md) |
| RSTP | switch-b1 | Reboot | 21.04–21.24 s · [FAIL](stable-rstp-m0/measurement/reboot-b-primary/report.md) | 21.04–21.25 s · [FAIL](stable-rstp-m1/measurement/reboot-b-primary/report.md) |
| RSTP | switch-a1 | Power loss / return | 9.16–9.36 s / 23.02–23.22 s · [FAIL](stable-rstp-m0/measurement/power-loss-a-primary/report.md) | 10.41–10.62 s / 22.26–22.47 s · [FAIL](stable-rstp-m1/measurement/power-loss-a-primary/report.md) |
| RSTP | switch-b1 | Power loss / return | 0.11–0.31 s / 23.65–23.86 s · [FAIL](stable-rstp-m0/measurement/power-loss-b-primary/report.md) | 0.11–0.31 s / 23.03–23.23 s · [FAIL](stable-rstp-m1/measurement/power-loss-b-primary/report.md) |

## Traffic-path proof

The preflight matched requests and replies for each stream at both ends of the selected member
`switch-a1:eth2` to `switch-b1:eth2`. The in-test proof used the final three seconds before dispatch.
For power loss it used the end opposite the peer being powered off.
Before power return, the proof checked both ends of the surviving member, `switch-a2:eth2` to `switch-b2:eth2`.
Each run's `inter-pair-path` directory also holds the preflight proof and the LACP summary. The raw captures stay local.

| STP mode | min-links | Peer and fault | Before fault, host1→host2 / host2→host1 | Before power return, host1→host2 / host2→host1 |
| --- | --- | --- | --- | --- |
| Spanning tree off | 0 | switch-a1 Reboot | [29 / 29](stable-off-m0/measurement/reboot-a-primary/inter-pair-path/path-proof.txt) | — |
| Spanning tree off | 0 | switch-b1 Reboot | [30 / 30](stable-off-m0/measurement/reboot-b-primary/inter-pair-path/path-proof.txt) | — |
| Spanning tree off | 0 | switch-a1 Power loss / return | [29 / 30](stable-off-m0/measurement/power-loss-a-primary/inter-pair-path/path-proof.txt) | [29 / 29](stable-off-m0/measurement/power-loss-a-primary/inter-pair-path/power-return-path-proof.txt) |
| Spanning tree off | 0 | switch-b1 Power loss / return | [29 / 30](stable-off-m0/measurement/power-loss-b-primary/inter-pair-path/path-proof.txt) | [29 / 30](stable-off-m0/measurement/power-loss-b-primary/inter-pair-path/power-return-path-proof.txt) |
| Spanning tree off | 1 | switch-a1 Reboot | [30 / 29](stable-off-m1/measurement/reboot-a-primary/inter-pair-path/path-proof.txt) | — |
| Spanning tree off | 1 | switch-b1 Reboot | [30 / 29](stable-off-m1/measurement/reboot-b-primary/inter-pair-path/path-proof.txt) | — |
| Spanning tree off | 1 | switch-a1 Power loss / return | [30 / 29](stable-off-m1/measurement/power-loss-a-primary/inter-pair-path/path-proof.txt) | [30 / 30](stable-off-m1/measurement/power-loss-a-primary/inter-pair-path/power-return-path-proof.txt) |
| Spanning tree off | 1 | switch-b1 Power loss / return | [29 / 29](stable-off-m1/measurement/power-loss-b-primary/inter-pair-path/path-proof.txt) | [30 / 30](stable-off-m1/measurement/power-loss-b-primary/inter-pair-path/power-return-path-proof.txt) |
| RSTP | 0 | switch-a1 Reboot | [30 / 29](stable-rstp-m0/measurement/reboot-a-primary/inter-pair-path/path-proof.txt) | — |
| RSTP | 0 | switch-b1 Reboot | [30 / 29](stable-rstp-m0/measurement/reboot-b-primary/inter-pair-path/path-proof.txt) | — |
| RSTP | 0 | switch-a1 Power loss / return | [29 / 30](stable-rstp-m0/measurement/power-loss-a-primary/inter-pair-path/path-proof.txt) | [29 / 30](stable-rstp-m0/measurement/power-loss-a-primary/inter-pair-path/power-return-path-proof.txt) |
| RSTP | 0 | switch-b1 Power loss / return | [28 / 29](stable-rstp-m0/measurement/power-loss-b-primary/inter-pair-path/path-proof.txt) | [29 / 30](stable-rstp-m0/measurement/power-loss-b-primary/inter-pair-path/power-return-path-proof.txt) |
| RSTP | 1 | switch-a1 Reboot | [30 / 29](stable-rstp-m1/measurement/reboot-a-primary/inter-pair-path/path-proof.txt) | — |
| RSTP | 1 | switch-b1 Reboot | [29 / 29](stable-rstp-m1/measurement/reboot-b-primary/inter-pair-path/path-proof.txt) | — |
| RSTP | 1 | switch-a1 Power loss / return | [29 / 28](stable-rstp-m1/measurement/power-loss-a-primary/inter-pair-path/path-proof.txt) | [30 / 30](stable-rstp-m1/measurement/power-loss-a-primary/inter-pair-path/power-return-path-proof.txt) |
| RSTP | 1 | switch-b1 Power loss / return | [29 / 29](stable-rstp-m1/measurement/power-loss-b-primary/inter-pair-path/path-proof.txt) | [29 / 30](stable-rstp-m1/measurement/power-loss-b-primary/inter-pair-path/power-return-path-proof.txt) |

## LACP system IDs on the wire

Direction-filtered captures record the advertised actor system priority and MAC from each peer.
Time is relative to reboot dispatch or power-on dispatch.
At each PDU, the latest advertised ID from each peer is compared if both PDUs are at most 2 s old.
Synchronization, collecting and distributing must all be set to count a member as forwarding.
An ID may change while the primary is down. See the per-run timelines for each peer.

| STP mode | min-links | Peer and fault | Inter-pair bond | Host bond |
| --- | --- | --- | --- | --- |
| Spanning tree off | 0 | [switch-a1 Reboot](stable-off-m0/measurement/reboot-a-primary/inter-pair-path/lacp-summary.json) | Same ID, matching and forwarding +18.60 s | Same ID, matching and forwarding +18.58 s |
| Spanning tree off | 0 | [switch-b1 Reboot](stable-off-m0/measurement/reboot-b-primary/inter-pair-path/lacp-summary.json) | Last split +17.45 s, matched and forwarding +19.43 s | Same ID, matching and forwarding +19.50 s |
| Spanning tree off | 0 | [switch-a1 Power loss / return](stable-off-m0/measurement/power-loss-a-primary/inter-pair-path/lacp-summary.json) | Last split +20.95 s, matched and forwarding +23.27 s | Last split +21.25 s, matched and forwarding +23.23 s |
| Spanning tree off | 0 | [switch-b1 Power loss / return](stable-off-m0/measurement/power-loss-b-primary/inter-pair-path/lacp-summary.json) | Last split +20.38 s, matched and forwarding +22.36 s | Last split +20.54 s, matched and forwarding +22.53 s |
| Spanning tree off | 1 | [switch-a1 Reboot](stable-off-m1/measurement/reboot-a-primary/inter-pair-path/lacp-summary.json) | Same ID, matching and forwarding +18.43 s | Last split +16.51 s, matched and forwarding +18.49 s |
| Spanning tree off | 1 | [switch-b1 Reboot](stable-off-m1/measurement/reboot-b-primary/inter-pair-path/lacp-summary.json) | Last split +18.36 s, matched and forwarding +20.34 s | Last split +18.78 s, matched and forwarding +20.44 s |
| Spanning tree off | 1 | [switch-a1 Power loss / return](stable-off-m1/measurement/power-loss-a-primary/inter-pair-path/lacp-summary.json) | Last split +20.52 s, matched and forwarding +22.78 s | Last split +20.86 s, matched and forwarding +22.84 s |
| Spanning tree off | 1 | [switch-b1 Power loss / return](stable-off-m1/measurement/power-loss-b-primary/inter-pair-path/lacp-summary.json) | Last split +19.00 s, matched and forwarding +21.24 s | Last split +19.31 s, matched and forwarding +21.29 s |
| RSTP | 0 | [switch-a1 Reboot](stable-rstp-m0/measurement/reboot-a-primary/inter-pair-path/lacp-summary.json) | Last split +20.96 s, matched and forwarding +22.63 s | Last split +21.04 s, matched and forwarding +22.70 s |
| RSTP | 0 | [switch-b1 Reboot](stable-rstp-m0/measurement/reboot-b-primary/inter-pair-path/lacp-summary.json) | Same ID, matching and forwarding +19.79 s | Last split +17.87 s, matched and forwarding +19.87 s |
| RSTP | 0 | [switch-a1 Power loss / return](stable-rstp-m0/measurement/power-loss-a-primary/inter-pair-path/lacp-summary.json) | Last split +20.44 s, matched and forwarding +22.75 s | Last split +20.73 s, matched and forwarding +22.71 s |
| RSTP | 0 | [switch-b1 Power loss / return](stable-rstp-m0/measurement/power-loss-b-primary/inter-pair-path/lacp-summary.json) | Last split +19.52 s, matched and forwarding +21.80 s | Last split +19.88 s, matched and forwarding +21.88 s |
| RSTP | 1 | [switch-a1 Reboot](stable-rstp-m1/measurement/reboot-a-primary/inter-pair-path/lacp-summary.json) | Same ID, matching and forwarding +22.25 s | Same ID, matching and forwarding +22.24 s |
| RSTP | 1 | [switch-b1 Reboot](stable-rstp-m1/measurement/reboot-b-primary/inter-pair-path/lacp-summary.json) | Last split +16.42 s, matched and forwarding +18.43 s | Last split +16.48 s, matched and forwarding +18.47 s |
| RSTP | 1 | [switch-a1 Power loss / return](stable-rstp-m1/measurement/power-loss-a-primary/inter-pair-path/lacp-summary.json) | Last split +20.38 s, matched and forwarding +22.71 s | Last split +20.76 s, matched and forwarding +22.74 s |
| RSTP | 1 | [switch-b1 Power loss / return](stable-rstp-m1/measurement/power-loss-b-primary/inter-pair-path/lacp-summary.json) | Last split +19.50 s, matched and forwarding +21.80 s | Last split +19.89 s, matched and forwarding +21.87 s |

## First and last comparable system IDs

Each pair of IDs is listed in primary / secondary order.

| STP mode | min-links | Peer and fault | Bond | Baseline ID(s) | Secondary advertised while primary away | First return ID / secondary ID | Last observed primary / secondary ID |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Spanning tree off | 0 | switch-a1 Reboot | inter | `65535/52:54:00:ab:07:02` | `65535/52:54:00:ab:07:02` | `65535/52:54:00:ab:07:02` / `65535/52:54:00:ab:07:02` | `65535/52:54:00:ab:07:02` / `65535/52:54:00:ab:07:02` |
| Spanning tree off | 0 | switch-a1 Reboot | host | `65535/52:54:00:ab:07:03` | `65535/52:54:00:ab:07:03` | `65535/52:54:00:ab:07:03` / `65535/52:54:00:ab:07:03` | `65535/52:54:00:ab:07:03` / `65535/52:54:00:ab:07:03` |
| Spanning tree off | 0 | switch-b1 Reboot | inter | `65535/52:54:00:ab:06:02` | `65535/52:54:00:ab:06:02`, `65535/52:54:00:ab:07:02` | `65535/52:54:00:ab:06:02` / `65535/52:54:00:ab:07:02` | `65535/52:54:00:ab:06:02` / `65535/52:54:00:ab:06:02` |
| Spanning tree off | 0 | switch-b1 Reboot | host | `65535/52:54:00:ab:06:03` | `65535/52:54:00:ab:06:03` | `65535/52:54:00:ab:06:03` / `65535/52:54:00:ab:06:03` | `65535/52:54:00:ab:06:03` / `65535/52:54:00:ab:06:03` |
| Spanning tree off | 0 | switch-a1 Power loss / return | inter | `65535/52:54:00:ab:02:02` | `65535/52:54:00:ab:03:02` | `65535/52:54:00:ab:02:02` / `65535/52:54:00:ab:03:02` | `65535/52:54:00:ab:02:02` / `65535/52:54:00:ab:02:02` |
| Spanning tree off | 0 | switch-a1 Power loss / return | host | `65535/52:54:00:ab:02:03` | `65535/52:54:00:ab:03:03` | `65535/52:54:00:ab:02:03` / `65535/52:54:00:ab:03:03` | `65535/52:54:00:ab:02:03` / `65535/52:54:00:ab:02:03` |
| Spanning tree off | 0 | switch-b1 Power loss / return | inter | `65535/52:54:00:ab:05:02` | `65535/52:54:00:ab:05:02`, `65535/52:54:00:ab:06:02` | `65535/52:54:00:ab:05:02` / `65535/52:54:00:ab:06:02` | `65535/52:54:00:ab:05:02` / `65535/52:54:00:ab:05:02` |
| Spanning tree off | 0 | switch-b1 Power loss / return | host | `65535/52:54:00:ab:05:03` | `65535/0e:31:b7:68:10:d5`, `65535/52:54:00:ab:06:03` | `65535/0e:31:b7:68:10:d5` / `65535/0e:31:b7:68:10:d5` | `65535/52:54:00:ab:05:03` / `65535/52:54:00:ab:05:03` |
| Spanning tree off | 1 | switch-a1 Reboot | inter | `65535/52:54:00:ac:03:02` | `65535/52:54:00:ac:03:02` | `65535/52:54:00:ac:03:02` / `65535/52:54:00:ac:03:02` | `65535/52:54:00:ac:03:02` / `65535/52:54:00:ac:03:02` |
| Spanning tree off | 1 | switch-a1 Reboot | host | `65535/52:54:00:ac:03:03` | `65535/52:54:00:ac:03:03`, `65535/52:54:00:ac:04:03` | `65535/52:54:00:ac:03:03` / `65535/52:54:00:ac:04:03` | `65535/52:54:00:ac:03:03` / `65535/52:54:00:ac:03:03` |
| Spanning tree off | 1 | switch-b1 Reboot | inter | `65535/52:54:00:ac:05:02` | `65535/52:54:00:ac:05:02` | `65535/52:54:00:ac:05:02` / `65535/52:54:00:ac:05:02` | `65535/52:54:00:ac:05:02` / `65535/52:54:00:ac:05:02` |
| Spanning tree off | 1 | switch-b1 Reboot | host | `65535/52:54:00:ac:05:03` | `65535/52:54:00:ac:05:03` | `65535/52:54:00:ac:05:03` / `65535/52:54:00:ac:05:03` | `65535/52:54:00:ac:05:03` / `65535/52:54:00:ac:05:03` |
| Spanning tree off | 1 | switch-a1 Power loss / return | inter | `65535/52:54:00:ac:06:02` | `65535/52:54:00:ac:07:02` | `65535/52:54:00:ac:06:02` / `65535/52:54:00:ac:07:02` | `65535/52:54:00:ac:06:02` / `65535/52:54:00:ac:06:02` |
| Spanning tree off | 1 | switch-a1 Power loss / return | host | `65535/52:54:00:ac:06:03` | `65535/52:54:00:ac:07:03` | `65535/52:54:00:ac:06:03` / `65535/52:54:00:ac:07:03` | `65535/52:54:00:ac:06:03` / `65535/52:54:00:ac:06:03` |
| Spanning tree off | 1 | switch-b1 Power loss / return | inter | `65535/52:54:00:ac:06:02` | `65535/52:54:00:ac:06:02`, `65535/52:54:00:ac:07:02` | `65535/52:54:00:ac:06:02` / `65535/52:54:00:ac:07:02` | `65535/52:54:00:ac:06:02` / `65535/52:54:00:ac:06:02` |
| Spanning tree off | 1 | switch-b1 Power loss / return | host | `65535/52:54:00:ac:06:03` | `65535/52:54:00:ac:06:03`, `65535/52:54:00:ac:07:03` | `65535/52:54:00:ac:06:03` / `65535/52:54:00:ac:07:03` | `65535/52:54:00:ac:06:03` / `65535/52:54:00:ac:06:03` |
| RSTP | 0 | switch-a1 Reboot | inter | `65535/52:54:00:ad:04:02` | `65535/52:54:00:ad:04:02` | `65535/52:54:00:ad:04:02` / `65535/52:54:00:ad:04:02` | `65535/52:54:00:ad:04:02` / `65535/52:54:00:ad:04:02` |
| RSTP | 0 | switch-a1 Reboot | host | `65535/52:54:00:ad:04:03` | `65535/52:54:00:ad:04:03` | `65535/52:54:00:ad:04:03` / `65535/52:54:00:ad:04:03` | `65535/52:54:00:ad:04:03` / `65535/52:54:00:ad:04:03` |
| RSTP | 0 | switch-b1 Reboot | inter | `65535/52:54:00:ad:06:02` | `65535/52:54:00:ad:06:02` | `65535/52:54:00:ad:06:02` / `65535/52:54:00:ad:06:02` | `65535/52:54:00:ad:06:02` / `65535/52:54:00:ad:06:02` |
| RSTP | 0 | switch-b1 Reboot | host | `65535/52:54:00:ad:06:03` | `65535/52:54:00:ad:06:03` | `65535/52:54:00:ad:06:03` / `65535/52:54:00:ad:06:03` | `65535/52:54:00:ad:06:03` / `65535/52:54:00:ad:06:03` |
| RSTP | 0 | switch-a1 Power loss / return | inter | `65535/52:54:00:ad:04:02` | `65535/52:54:00:ad:04:02`, `65535/52:54:00:ad:05:02` | `65535/52:54:00:ad:04:02` / `65535/52:54:00:ad:05:02` | `65535/52:54:00:ad:04:02` / `65535/52:54:00:ad:04:02` |
| RSTP | 0 | switch-a1 Power loss / return | host | `65535/52:54:00:ad:04:03` | `65535/52:54:00:ad:05:03` | `65535/52:54:00:ad:04:03` / `65535/52:54:00:ad:05:03` | `65535/52:54:00:ad:04:03` / `65535/52:54:00:ad:04:03` |
| RSTP | 0 | switch-b1 Power loss / return | inter | `65535/52:54:00:ad:05:02` | `65535/52:54:00:ad:06:02` | `65535/52:54:00:ad:05:02` / `65535/52:54:00:ad:06:02` | `65535/52:54:00:ad:05:02` / `65535/52:54:00:ad:05:02` |
| RSTP | 0 | switch-b1 Power loss / return | host | `65535/52:54:00:ad:05:03` | `65535/52:54:00:ad:06:03` | `65535/52:54:00:ad:05:03` / `65535/52:54:00:ad:06:03` | `65535/52:54:00:ad:05:03` / `65535/52:54:00:ad:05:03` |
| RSTP | 1 | switch-a1 Reboot | inter | `65535/52:54:00:ae:02:02` | `65535/52:54:00:ae:02:02` | `65535/52:54:00:ae:02:02` / `65535/52:54:00:ae:02:02` | `65535/52:54:00:ae:02:02` / `65535/52:54:00:ae:02:02` |
| RSTP | 1 | switch-a1 Reboot | host | `65535/52:54:00:ae:02:03` | `65535/52:54:00:ae:02:03` | `65535/52:54:00:ae:02:03` / `65535/52:54:00:ae:02:03` | `65535/52:54:00:ae:02:03` / `65535/52:54:00:ae:02:03` |
| RSTP | 1 | switch-b1 Reboot | inter | `65535/52:54:00:ae:04:02` | `65535/52:54:00:ae:04:02` | `65535/52:54:00:ae:04:02` / `65535/52:54:00:ae:04:02` | `65535/52:54:00:ae:04:02` / `65535/52:54:00:ae:04:02` |
| RSTP | 1 | switch-b1 Reboot | host | `65535/52:54:00:ae:04:03` | `65535/52:54:00:ae:04:03`, `65535/52:54:00:ae:05:03` | `65535/52:54:00:ae:04:03` / `65535/52:54:00:ae:05:03` | `65535/52:54:00:ae:04:03` / `65535/52:54:00:ae:04:03` |
| RSTP | 1 | switch-a1 Power loss / return | inter | `65535/52:54:00:ae:07:02` | `65535/52:54:00:ae:02:02` | `65535/52:54:00:ae:07:02` / `65535/52:54:00:ae:02:02` | `65535/52:54:00:ae:07:02` / `65535/52:54:00:ae:07:02` |
| RSTP | 1 | switch-a1 Power loss / return | host | `65535/52:54:00:ae:07:03` | `65535/52:54:00:ae:02:03` | `65535/52:54:00:ae:07:03` / `65535/52:54:00:ae:02:03` | `65535/52:54:00:ae:07:03` / `65535/52:54:00:ae:07:03` |
| RSTP | 1 | switch-b1 Power loss / return | inter | `65535/52:54:00:ae:06:02` | `65535/52:54:00:ae:06:02`, `65535/52:54:00:ae:07:02` | `65535/52:54:00:ae:06:02` / `65535/52:54:00:ae:07:02` | `65535/52:54:00:ae:06:02` / `65535/52:54:00:ae:06:02` |
| RSTP | 1 | switch-b1 Power loss / return | host | `65535/52:54:00:ae:06:03` | `65535/52:54:00:ae:06:03`, `65535/52:54:00:ae:07:03`, `65535/72:7a:18:45:49:32` | `65535/72:7a:18:45:49:32` / `65535/72:7a:18:45:49:32` | `65535/52:54:00:ae:06:03` / `65535/52:54:00:ae:06:03` |
