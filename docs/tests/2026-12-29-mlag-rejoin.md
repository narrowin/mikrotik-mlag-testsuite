# Secondary reboot on RouterOS 7.26rc4 on 29 December 2026

Only the configurations with `lacp-strict=yes min-links=1` on the inter-pair bond avoided a multi-second interruption after the cables returned. Adding the same settings on the host-facing switch bonds showed no further benefit. Keep the inter-pair change as the first candidate for a hardware check.

All 15 reboots still failed the flood check. Broadcast and unknown-unicast frames returned to the sender and arrived more than once at the receiver in every run. The two ping streams through the MLAG primaries lost no pings.

## Where traffic stopped

Each row shows three fresh GitHub deployments of [reboot-a-secondary-cables-down](../../tests/two-pair/tests/reboot-a-secondary-cables-down.yaml). The stream through the secondaries went from host1 through switch-b2 and switch-a2 to host2 before switch-a2 rebooted. Failover starts at reboot dispatch. Rejoin starts when both ends of all three data cables on switch-a2 are confirmed up. This tells us when carrier returned. LACP may still be negotiating.

The time range spans the smallest lower bound and largest upper bound of the longest rejoin outage in each run. Counts follow the run order in the evidence table. A zero means no missed ping at the 100 ms cadence.

| Configuration | Rejoin outage (s) | Missed pings per rejoin | Unanswered requests seen on host2 eth2 |
| --- | --- | --- | --- |
| [Default](../../tests/two-pair/README.md) | 3.432–11.856 | 110, 113, 34 | 22, 24, 14 |
| [Host-facing only](../../tests/two-pair-host-strict-min-links-1/README.md) | 7.694–9.567 | 76, 76, 94 | 0, 0, 2 |
| [Linux receive](../../tests/two-pair-host-rx-all/README.md) | 7.800–9.597 | 93, 77, 80 | 0, 0, 0 |
| [Inter-pair only](../../tests/two-pair-strict-min-links-1/README.md) | 0.000–0.208 | 0, 0, 1 | 0, 0, 0 |
| [Inter-pair and host-facing](../../tests/two-pair-all-strict-min-links-1/README.md) | 0.000–0.208 | 0, 1, 0 | 0, 0, 0 |

Default and Linux receive both use `lacp-strict=no min-links=0` on all MLAG bonds. Linux receive changes only host2 to `all_slaves_active=1`. The other rows apply `lacp-strict=yes min-links=1` to the named switch bonds. Every run used spanning tree off, `mlag-lacp-fallback=no` and unchanged peer links.

With default settings, 14–24 unanswered requests per rejoin reached the physical port `host2:eth2` and were absent at `host2:bond0`. Allowing host2 to receive on inactive members removed this symptom. All 250 remaining unanswered requests in the three Linux runs were visible at `switch-b2:eth2` on the inter-pair cable. Neither physical port on host2 saw any of them. The captures narrow down where forwarding stopped but cannot identify which switch or internal decision dropped a packet. Keep this Linux setting for diagnosis only.

## What the extra check caught

The 5 s whole-step ping limit passed in [52618423076](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618423076). The longest interruption during failover was 0.208–0.416 s. After the last cable came back, 34 pings went unanswered over 3.432–3.640 s. The separate zero-loss check flagged this second interruption.

The same check flagged one missed ping each in [52618437261](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618437261) and [52618418081](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618418081). In the first run, the capture on switch-b2 showed request 250 on the inter-pair cable and neither host2 port saw it. In the second, request 254 reached host2 and its reply was visible at switch-b2 but absent at host1. Both interruptions were shorter than 0.209 s.

## GitHub evidence

The standalone baseline passed on the host-facing lab in [52617608351](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52617608351) and the Linux lab in [52617612956](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52617612956). Every reboot verified the three paths again before the fault. The runners used the [same test revision](https://github.com/narrowin/mikrotik-mlag-testsuite/commit/bcef794e5ec30eb85e689a58bd1fafb41b3f7fc0) for all reboots with [Networka 40de641](https://github.com/narrowin/networka/commit/40de641ca84596026960a6f9c0f73a65ac15952c) and the testing image `mikrotik/chr:7.26rc4@sha256:22a9e62ca5c48de917b4a04aea64877d5c46ad245ecd692c5dc3aebcf34b1436`.

The table gives the longest outage bounds in seconds for the stream through the secondaries. Cable return is in seconds from reboot dispatch. The last two columns judge ping delivery separately. Each GitHub job completed successfully and reproduced its live verdict on replay. The lab artifact contains `report.md` and `result.json`. All results apply to CHR on GitHub runners. Hardware behavior remains unverified.

| Lab | Run | Cable return | Failover | Rejoin | Whole step, 5 s | Rejoin, 0 s |
| --- | --- | --- | --- | --- | --- | --- |
| Default | [52618221392](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618221392) | 5.970 | 0.209–0.416 | 11.336–11.543 | FAIL | FAIL |
| Default | [52618399359](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618399359) | 5.839 | 0.313–0.520 | 11.648–11.856 | FAIL | FAIL |
| Default | [52618423076](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618423076) | 15.385 | 0.208–0.416 | 3.432–3.640 | PASS | FAIL |
| Host-facing only | [52618226017](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618226017) | 7.210 | 0.103–0.312 | 7.694–7.885 | FAIL | FAIL |
| Host-facing only | [52618403969](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618403969) | 7.247 | 0.208–0.416 | 7.695–7.888 | FAIL | FAIL |
| Host-facing only | [52618427600](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618427600) | 5.471 | 0.104–0.312 | 9.360–9.567 | FAIL | FAIL |
| Linux receive | [52618230570](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618230570) | 5.519 | 0.109–0.312 | 9.467–9.597 | FAIL | FAIL |
| Linux receive | [52618408423](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618408423) | 7.200 | 0.208–0.416 | 7.800–7.942 | FAIL | FAIL |
| Linux receive | [52618432570](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618432570) | 6.821 | 0.103–0.312 | 8.115–8.274 | FAIL | FAIL |
| Inter-pair only | [52618235456](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618235456) | 4.958 | 0.104–0.313 | 0 | PASS | PASS |
| Inter-pair only | [52618413217](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618413217) | 7.868 | 0.208–0.416 | 0 | PASS | PASS |
| Inter-pair only | [52618437261](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618437261) | 5.223 | 0.103–0.312 | 0.000–0.208 | PASS | FAIL |
| Inter-pair and host-facing | [52618239952](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618239952) | 5.826 | 0.104–0.312 | 0 | PASS | PASS |
| Inter-pair and host-facing | [52618418081](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618418081) | 6.662 | 0.208–0.416 | 0.000–0.208 | PASS | FAIL |
| Inter-pair and host-facing | [52618442344](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52618442344) | 6.292 | 0.104–0.312 | 0 | PASS | PASS |
