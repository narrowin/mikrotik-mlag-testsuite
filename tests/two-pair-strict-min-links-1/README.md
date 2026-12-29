# Two-pair strict lab with min-links=1

This is the [two-pair strict lab](../two-pair-strict/README.md) with `min-links=1` on the inter-pair bond of all four switches. Both labs use the [campaign version](../shared/chr-image), spanning tree off, and `lacp-strict=yes`. The [lab file](lab/lab.yaml) checks the RouterOS version and both bond settings before each test, after reboot, and at the end.

The five reboot tests and the four power loss tests are shared with the [two-pair lab](../two-pair/README.md#tests-and-their-limits). For the reboot with cables down, compare [strict LACP on all MLAG bonds](../two-pair-all-strict-min-links-1/README.md) to isolate the effect of changing the host bonds. Use the [comparison procedure](../two-pair-strict/README.md#compare-min-links) to select and verify the traffic path.

The [6 December comparison](../two-pair-strict/min-links-comparison.md#results) gives the measured outage and path evidence for every reboot.

The [6 December Networka main power-loss check](runs/live-20261206-networka-main/power-loss-a-primary/report.md) passed with Networka `25f9a188`. The saved events confirm that containerlab stopped and started switch-a1, with the stopped node's PID at zero and a fresh process on return. The generated report still says the guest was paused. This run verified the lifecycle and endpoint streams. The earlier comparison has the separate wire-path evidence for both `min-links` values.

Compare [a paused primary](tests/freeze-a-primary.yaml) with [one silent inter-pair member](tests/inter-pair-member-two-way-loss.yaml). Both faults keep carrier up. Use [the same strict LACP setting with min-links=0](../two-pair-strict/README.md) to isolate the minimum and [the other strict LACP setting with min-links=1](../two-pair-min-links-1/README.md) to isolate strict LACP.

## GitHub measurements on 29 December 2026

The [comparison](../../docs/tests/2026-12-29-mlag-vrrp-freeze.md#two-pair) used RouterOS 7.26rc4 and [Networka 1832e2ce](https://github.com/narrowin/networka/commit/1832e2ceacf651051434c65613dd28d752c0ea56). The affected streams allow up to 5 s for the pause and 4 s for a silent member, with the same limits on return. The independent stream allows zero loss. Each verdict links to the report from a fresh deployment.

| Test | Runs | Verdicts and reports |
| --- | --- | --- |
| [freeze-a-primary](tests/freeze-a-primary.yaml) | 3 | [PASS 52522708362](runs/gh-52522708362-726rc4/freeze-a-primary/report.md) · [PASS 52522728912](runs/gh-52522728912-726rc4/freeze-a-primary/report.md) · [PASS 52522750908](runs/gh-52522750908-726rc4/freeze-a-primary/report.md) |
| [inter-pair-member-two-way-loss](tests/inter-pair-member-two-way-loss.yaml) | 3 | [PASS 52522708362](runs/gh-52522708362-726rc4/inter-pair-member-two-way-loss/report.md) · [PASS 52522728912](runs/gh-52522728912-726rc4/inter-pair-member-two-way-loss/report.md) · [PASS 52522750908](runs/gh-52522750908-726rc4/inter-pair-member-two-way-loss/report.md) |

## Run the lab

```sh
LAB=tests/two-pair-strict-min-links-1
NAME=two-pair-strict-min-links-1
CONFIG=tests/two-pair/lab/devices.yml
```

Start, run, replay and remove the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab).
