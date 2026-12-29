# Two-pair lab with min-links=1 on the inter-pair bond

This lab reuses the [secondary reboot with cables down](tests/reboot-a-secondary-cables-down.yaml) and sets `min-links=1` on the inter-pair bond with `lacp-strict=no`. The [lab file](lab/lab.yaml) checks both values on all four switches and checks that the host bonds keep their defaults.

Compare the [default lab](../two-pair/README.md) to isolate the minimum. Compare [strict LACP with the same minimum](../two-pair-strict-min-links-1/README.md) to isolate strict LACP.

Compare [a paused primary](tests/freeze-a-primary.yaml) with [one silent inter-pair member](tests/inter-pair-member-two-way-loss.yaml). Both faults keep carrier up. Use [the same strict LACP setting with min-links=0](../two-pair/README.md) to isolate the minimum and [the other strict LACP setting with min-links=1](../two-pair-strict-min-links-1/README.md) to isolate strict LACP.

```sh
LAB=tests/two-pair-min-links-1
NAME=two-pair-min-links-1
CONFIG=tests/two-pair/lab/devices.yml
```

See [Lab calibration](../../docs/tests/README.md#lab-calibration) for a fresh deployment.
