# Two-pair RSTP lab with lacp-strict and min-links=1

This lab reuses the [two-pair RSTP wiring and startup config](../two-pair-rstp/README.md). Pair A is the spanning-tree root. The four switches run the [campaign version](../shared/chr-image) with `lacp-strict=yes min-links=1` on the inter-pair bond. The [lab file](lab/lab.yaml) checks those settings, the root placement, forwarding on all bridge ports, and eligibility of both inter-pair and host bond members.

The [comparison procedure](../two-pair-strict/README.md#compare-min-links) selects and verifies each forwarding path. Use host1 at `10.110.0.11` for the MLAG primary reboots and power loss tests and for the inter-pair member flap. Redeploy with host1 at `10.110.0.10` for the MLAG secondary reboots and power loss tests.

```sh
LAB=tests/two-pair-rstp-strict-min-links-1
NAME=two-pair-rstp-strict-min-links-1
CONFIG=tests/two-pair/lab/devices.yml
```

Start, run, replay and remove the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab). The tests and their limits are the [two-pair lab's](../two-pair/README.md#tests-and-their-limits). The [power loss and RSTP comparison](../two-pair-strict/power-loss-rstp-comparison.md) gives the measured outages of this lab.
