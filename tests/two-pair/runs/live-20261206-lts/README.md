# RouterOS 7.24.7 two-pair comparison

On 6 December 2026 both settings used RouterOS 7.24.7 CHR, Networka `25f9a188`, the same cables and fast LACP. The release has no `lacp-strict` setting.
The arm64 guest disk came from MikroTik’s official CHR image at SHA-256 `97d7122575a7c5174f8f4bf80ba87da69776e6b6351ba18e5da5c1c1f8547cd8`.
The local image adds the suite’s containerlab startup hook support and tc tools.
RSTP uses pair A as root. Each entry shows the longest bounded outage from the generated report across the available directions.
The existing tests require at most 5 s of outage and a return to the checked state.
For every fault, preflight captures match echo requests and replies at both ends of the selected inter-pair member.
In-test captures repeat the check immediately before the fault. Power loss uses the surviving end for the in-test proof.
A diagnostic range comes from a generated report whose step did not complete.
A step with unmeasured traffic has no valid numeric bound under the test's rules.
For the first power loss of switch-a1, an extra observation step prevented the runner from tabulating traffic after the recovery deadline.
Subsequent power-loss runs combined that observation with the return hold and retained the final state check.
See [the returning peer’s LACP system ID](primary-power-return-lacp.md) for the first two primary power-return cases.
Both traffic directions were verified before all 32 faults and every report reproduced on replay. The full captures and replay inputs stay in the local campaign directory `test-results/two-pair-lts-20261206/`.

## Spanning tree off / reboot

| Peer | min-links=0 | min-links=1 |
| --- | --- | --- |
| switch-a1 | unmeasured · [ERROR](lts-off-m0-s1/measurement/reboot-a-primary/report.md) · [path](lts-off-m0-s1/measurement/reboot-a-primary/inter-pair-path/path-proof.txt) | unmeasured · [ERROR](lts-off-m1-s1/measurement/reboot-a-primary/report.md) · [path](lts-off-m1-s1/measurement/reboot-a-primary/inter-pair-path/path-proof.txt) |
| switch-a2 | 17.08–17.29 s · [FAIL](lts-off-m0-s2/measurement/reboot-a-secondary/report.md) · [path](lts-off-m0-s2/measurement/reboot-a-secondary/inter-pair-path/path-proof.txt) | 17.36–17.57 s · [FAIL](lts-off-m1-s2/measurement/reboot-a-secondary/report.md) · [path](lts-off-m1-s2/measurement/reboot-a-secondary/inter-pair-path/path-proof.txt) |
| switch-b1 | unmeasured · [ERROR](lts-off-m0-s1/measurement/reboot-b-primary/report.md) · [path](lts-off-m0-s1/measurement/reboot-b-primary/inter-pair-path/path-proof.txt) | unmeasured · [ERROR](lts-off-m1-s1/measurement/reboot-b-primary/report.md) · [path](lts-off-m1-s1/measurement/reboot-b-primary/inter-pair-path/path-proof.txt) |
| switch-b2 | 25.24–25.44 s · [FAIL](lts-off-m0-s2/measurement/reboot-b-secondary/report.md) · [path](lts-off-m0-s2/measurement/reboot-b-secondary/inter-pair-path/path-proof.txt) | 24.36–24.56 s · [FAIL](lts-off-m1-s2/measurement/reboot-b-secondary/report.md) · [path](lts-off-m1-s2/measurement/reboot-b-secondary/inter-pair-path/path-proof.txt) |

## Spanning tree off / power-loss

| Peer | min-links=0 | min-links=1 |
| --- | --- | --- |
| switch-a1 | unmeasured · [ERROR](lts-off-m0-s1/measurement/power-loss-a-primary/report.md) · [path](lts-off-m0-s1/measurement/power-loss-a-primary/inter-pair-path/path-proof.txt) | unmeasured · [ERROR](lts-off-m1-s1/measurement/power-loss-a-primary/report.md) · [path](lts-off-m1-s1/measurement/power-loss-a-primary/inter-pair-path/path-proof.txt) |
| switch-a2 | Loss 0.10–0.31 s, return 22.55–22.75 s · [FAIL](lts-off-m0-s2/measurement/power-loss-a-secondary/report.md) · [path](lts-off-m0-s2/measurement/power-loss-a-secondary/inter-pair-path/path-proof.txt) | Loss 0.11–0.31 s, return 28.01–28.21 s · [FAIL](lts-off-m1-s2/measurement/power-loss-a-secondary/report.md) · [path](lts-off-m1-s2/measurement/power-loss-a-secondary/inter-pair-path/path-proof.txt) |
| switch-b1 | Loss 0.21–0.42 s, return 27.46–27.66 s (diagnostic) · [ERROR](lts-off-m0-s1/measurement/power-loss-b-primary/report.md) · [path](lts-off-m0-s1/measurement/power-loss-b-primary/inter-pair-path/path-proof.txt) | Loss 0.31–0.52 s, return 28.12–28.32 s (diagnostic) · [ERROR](lts-off-m1-s1/measurement/power-loss-b-primary/report.md) · [path](lts-off-m1-s1/measurement/power-loss-b-primary/inter-pair-path/path-proof.txt) |
| switch-b2 | Loss 0.10–0.31 s, return 28.11–28.32 s · [FAIL](lts-off-m0-s2/measurement/power-loss-b-secondary/report.md) · [path](lts-off-m0-s2/measurement/power-loss-b-secondary/inter-pair-path/path-proof.txt) | Loss 0.00–0.21 s, return 29.11–29.31 s · [FAIL](lts-off-m1-s2/measurement/power-loss-b-secondary/report.md) · [path](lts-off-m1-s2/measurement/power-loss-b-secondary/inter-pair-path/path-proof.txt) |

## RSTP on / reboot

| Peer | min-links=0 | min-links=1 |
| --- | --- | --- |
| switch-a1 | unmeasured · [ERROR](lts-rstp-m0-s1/measurement/reboot-a-primary/report.md) · [path](lts-rstp-m0-s1/measurement/reboot-a-primary/inter-pair-path/path-proof.txt) | unmeasured · [ERROR](lts-rstp-m1-s1/measurement/reboot-a-primary/report.md) · [path](lts-rstp-m1-s1/measurement/reboot-a-primary/inter-pair-path/path-proof.txt) |
| switch-a2 | 24.39–24.60 s · [FAIL](lts-rstp-m0-s2/measurement/reboot-a-secondary/report.md) · [path](lts-rstp-m0-s2/measurement/reboot-a-secondary/inter-pair-path/path-proof.txt) | 24.59–24.80 s · [FAIL](lts-rstp-m1-s2/measurement/reboot-a-secondary/report.md) · [path](lts-rstp-m1-s2/measurement/reboot-a-secondary/inter-pair-path/path-proof.txt) |
| switch-b1 | unmeasured · [ERROR](lts-rstp-m0-s1/measurement/reboot-b-primary/report.md) · [path](lts-rstp-m0-s1/measurement/reboot-b-primary/inter-pair-path/path-proof.txt) | unmeasured · [ERROR](lts-rstp-m1-s1/measurement/reboot-b-primary/report.md) · [path](lts-rstp-m1-s1/measurement/reboot-b-primary/inter-pair-path/path-proof.txt) |
| switch-b2 | 25.09–25.29 s · [FAIL](lts-rstp-m0-s2/measurement/reboot-b-secondary/report.md) · [path](lts-rstp-m0-s2/measurement/reboot-b-secondary/inter-pair-path/path-proof.txt) | 25.26–25.46 s · [FAIL](lts-rstp-m1-s2/measurement/reboot-b-secondary/report.md) · [path](lts-rstp-m1-s2/measurement/reboot-b-secondary/inter-pair-path/path-proof.txt) |

## RSTP on / power-loss

| Peer | min-links=0 | min-links=1 |
| --- | --- | --- |
| switch-a1 | unmeasured · [ERROR](lts-rstp-m0-s1/measurement/power-loss-a-primary/report.md) · [path](lts-rstp-m0-s1/measurement/power-loss-a-primary/inter-pair-path/path-proof.txt) | Loss 11.06–11.26 s, return 31.05–31.25 s (diagnostic) · [ERROR](lts-rstp-m1-s1/measurement/power-loss-a-primary/report.md) · [path](lts-rstp-m1-s1/measurement/power-loss-a-primary/inter-pair-path/path-proof.txt) |
| switch-a2 | Loss 0.10–0.31 s, return 28.51–28.72 s · [FAIL](lts-rstp-m0-s2/measurement/power-loss-a-secondary/report.md) · [path](lts-rstp-m0-s2/measurement/power-loss-a-secondary/inter-pair-path/path-proof.txt) | Loss 0.11–0.31 s, return 29.23–29.44 s · [FAIL](lts-rstp-m1-s2/measurement/power-loss-a-secondary/report.md) · [path](lts-rstp-m1-s2/measurement/power-loss-a-secondary/inter-pair-path/path-proof.txt) |
| switch-b1 | Loss 0.00–0.21 s, return 31.55–31.75 s (diagnostic) · [ERROR](lts-rstp-m0-s1/measurement/power-loss-b-primary/report.md) · [path](lts-rstp-m0-s1/measurement/power-loss-b-primary/inter-pair-path/path-proof.txt) | Loss 0.00–0.21 s, return 29.07–29.28 s (diagnostic) · [ERROR](lts-rstp-m1-s1/measurement/power-loss-b-primary/report.md) · [path](lts-rstp-m1-s1/measurement/power-loss-b-primary/inter-pair-path/path-proof.txt) |
| switch-b2 | Loss 0.10–0.32 s, return 30.03–30.24 s · [FAIL](lts-rstp-m0-s2/measurement/power-loss-b-secondary/report.md) · [path](lts-rstp-m0-s2/measurement/power-loss-b-secondary/inter-pair-path/path-proof.txt) | Loss 0.00–0.21 s, return 28.95–29.16 s · [FAIL](lts-rstp-m1-s2/measurement/power-loss-b-secondary/report.md) · [path](lts-rstp-m1-s2/measurement/power-loss-b-secondary/inter-pair-path/path-proof.txt) |
