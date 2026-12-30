# Two-pair lab with strict LACP on all MLAG bonds

Use [reboot-a-secondary-cables-down](tests/reboot-a-secondary-cables-down.yaml) to check whether extending `lacp-strict=yes min-links=1` to the host bonds changes the interruption when switch-a2 reboots. Spanning tree stays off and the peer links stay unchanged.

Compare the [default lab](../two-pair/README.md), [a minimum of one alone](../two-pair-min-links-1/README.md), [strict LACP alone](../two-pair-strict/README.md), [strict LACP with a minimum of one on the inter-pair bond](../two-pair-strict-min-links-1/README.md) and this lab. The [lab file](lab/lab.yaml) checks both settings on all four switches. The same test checks traffic through both pairs in both directions before the reboot.

Read the outage through the MLAG secondaries and the flood check separately. A short outage can meet the five-second limit while a frame still returns to the sender.

```sh
LAB=tests/two-pair-all-strict-min-links-1
NAME=two-pair-all-strict-min-links-1
CONFIG=tests/two-pair/lab/devices.yml
```

See [Lab calibration](../../docs/tests/README.md#lab-calibration) for a fresh deployment.
