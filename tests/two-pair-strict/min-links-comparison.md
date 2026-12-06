# Inter-pair min-links during a peer reboot

The two two-pair strict labs ran in OrbStack on 6 December 2026. All four switches in each lab reported RouterOS 7.26beta7. Both labs used spanning tree off, `lacp-strict=yes` on the inter-pair bonds, fast LACP, the same CHR image digest `sha256:dbd8a548b23d2009372ff20dcd8f345cc3eaf31b39422b0e659c1f72e2656f10`, and Networka 0.5.2 at `e46b60b712aa`. The comparison changes `min-links` on the inter-pair bonds and uses independent management subnets. For each peer, the two settings use the same wiring, host addresses and reboot test. [min-links=0 lab](lab/lab.yaml) · [min-links=1 lab](../two-pair-strict-min-links-1/lab/lab.yaml)

## Method

- With host1 at `10.110.0.11`, both directions use the inter-pair member joining switch-a1 and switch-b1. With host1 at `10.110.0.10`, both directions use the member joining switch-a2 and switch-b2. The labs were redeployed with the new address between the primary and secondary tests. Host2 stayed at `10.110.0.12`.
- Before each reboot, a separate ping preflight verified six requests and six replies per direction on both ends of the target member. The captures also verified the two actual Networka streams in the three seconds before the reboot. The path proof column gives the number of matched request/reply pairs per direction in that final window. The other inter-pair member carried none of those sequences.
- Networka read back min-links and the campaign version on all four switches before and after the reboot, and used uptime to prove a fresh boot. The outage limit was the existing 5 s per stream. Each cell gives the longest outage bounds from its generated Networka report. Each test ran once per setting.

## Results

| Rebooted peer | min-links | host1 → host2 | host2 → host1 | Verdict against 5 s | Path proof |
| --- | ---: | ---: | ---: | --- | --- |
| switch-a1 (MLAG primary) | 0 | 15.93–16.14 s | 17.06–17.27 s | [FAIL](runs/live-20261206-min-links/reboot-a-primary/report.md) | [29 / 29](runs/live-20261206-min-links/reboot-a-primary/path-proof.txt) |
| switch-a1 (MLAG primary) | 1 | 2.40–2.61 s | 2.40–2.62 s | [PASS](../two-pair-strict-min-links-1/runs/live-20261206-min-links/reboot-a-primary/report.md) | [30 / 29](../two-pair-strict-min-links-1/runs/live-20261206-min-links/reboot-a-primary/path-proof.txt) |
| switch-b1 (MLAG primary) | 0 | 16.26–16.46 s | 17.21–17.41 s | [FAIL](runs/live-20261206-min-links/reboot-b-primary/report.md) | [30 / 29](runs/live-20261206-min-links/reboot-b-primary/path-proof.txt) |
| switch-b1 (MLAG primary) | 1 | 2.53–2.74 s | 2.52–2.73 s | [PASS](../two-pair-strict-min-links-1/runs/live-20261206-min-links/reboot-b-primary/report.md) | [29 / 29](../two-pair-strict-min-links-1/runs/live-20261206-min-links/reboot-b-primary/path-proof.txt) |
| switch-a2 (MLAG secondary) | 0 | 18.17–18.38 s | 18.27–18.47 s | [FAIL](runs/live-20261206-min-links/reboot-a-secondary/report.md) | [30 / 29](runs/live-20261206-min-links/reboot-a-secondary/path-proof.txt) |
| switch-a2 (MLAG secondary) | 1 | 2.94–3.14 s | 2.92–3.12 s | [PASS](../two-pair-strict-min-links-1/runs/live-20261206-min-links/reboot-a-secondary/report.md) | [29 / 29](../two-pair-strict-min-links-1/runs/live-20261206-min-links/reboot-a-secondary/path-proof.txt) |
| switch-b2 (MLAG secondary) | 0 | 18.44–18.64 s | 16.26–16.46 s | [FAIL](runs/live-20261206-min-links/reboot-b-secondary/report.md) | [29 / 29](runs/live-20261206-min-links/reboot-b-secondary/path-proof.txt) |
| switch-b2 (MLAG secondary) | 1 | 2.94–3.15 s | 3.02–3.23 s | [PASS](../two-pair-strict-min-links-1/runs/live-20261206-min-links/reboot-b-secondary/report.md) | [29 / 29](../two-pair-strict-min-links-1/runs/live-20261206-min-links/reboot-b-secondary/path-proof.txt) |

On 7.26beta7, every verified reboot exceeded 5 s with `min-links=0` and every reboot passed with `min-links=1`. The setting improved both MLAG roles in both pairs. The older secondary reboot results used the primary forwarding path. This comparison measures the secondary path as well and shows the outage when traffic actually crosses that peer.

The observed difference is between `min-links` values with `lacp-strict=yes` in the straight-connected, spanning-tree-off CHR lab. The tests measured a single reboot of each peer per setting. They did not compare power loss, RSTP or CRS switch hardware.

All eight runs reproduced their `report.md` and `result.json` byte for byte under replay. Full endpoint captures, inter-pair captures, preflight checks and state evidence are under `test-results/two-pair-min-links-20261206/`. The pinned Networka build needed a temporary inventory with the SSH keys for each fresh lab deployment.
