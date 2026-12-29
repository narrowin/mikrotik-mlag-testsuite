# Two-pair lab with min-links=1 on the inter-pair bond

This lab reuses the [secondary reboot with cables down](tests/reboot-a-secondary-cables-down.yaml) and sets `min-links=1` on the inter-pair bond with `lacp-strict=no`. The [lab file](lab/lab.yaml) checks both values on all four switches and checks that the host bonds keep their defaults.

Compare the [default lab](../two-pair/README.md) to isolate the minimum. Compare [strict LACP with the same minimum](../two-pair-strict-min-links-1/README.md) to isolate strict LACP.

Compare [a paused primary](tests/freeze-a-primary.yaml) with [one silent inter-pair member](tests/inter-pair-member-two-way-loss.yaml). Both faults keep carrier up. Use [the same strict LACP setting with min-links=0](../two-pair/README.md) to isolate the minimum and [the other strict LACP setting with min-links=1](../two-pair-strict-min-links-1/README.md) to isolate strict LACP.

## GitHub measurements on 29 December 2026

The [comparison](../../docs/tests/2026-12-29-mlag-vrrp-freeze.md#two-pair) used RouterOS 7.26rc4 and [Networka 1832e2ce](https://github.com/narrowin/networka/commit/1832e2ceacf651051434c65613dd28d752c0ea56). The affected streams allow up to 5 s for the pause and 4 s for a silent member, with the same limits on return. The independent stream allows zero loss. Each verdict links to the report from a fresh deployment.

| Test | Runs | Verdicts and reports |
| --- | --- | --- |
| [freeze-a-primary](tests/freeze-a-primary.yaml) | 3 | [FAIL 52522703494](runs/gh-52522703494-726rc4/freeze-a-primary/report.md) · [FAIL 52522723876](runs/gh-52522723876-726rc4/freeze-a-primary/report.md) · [FAIL 52522745884](runs/gh-52522745884-726rc4/freeze-a-primary/report.md) |
| [inter-pair-member-two-way-loss](tests/inter-pair-member-two-way-loss.yaml) | 3 | [FAIL 52522703494](runs/gh-52522703494-726rc4/inter-pair-member-two-way-loss/report.md) · [FAIL 52522723876](runs/gh-52522723876-726rc4/inter-pair-member-two-way-loss/report.md) · [FAIL 52522745884](runs/gh-52522745884-726rc4/inter-pair-member-two-way-loss/report.md) |

## Run the lab

```sh
LAB=tests/two-pair-min-links-1
NAME=two-pair-min-links-1
CONFIG=tests/two-pair/lab/devices.yml
```

See [Lab calibration](../../docs/tests/README.md#lab-calibration) for a fresh deployment.
