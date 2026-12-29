# Two-pair lab with strict LACP on host-facing MLAG bonds

On RouterOS 7.26rc4, the [baseline passed](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52617608351). The [secondary reboots failed](../../docs/tests/2026-12-29-mlag-rejoin.md#github-evidence) because ping traffic stopped again after the cables returned and flooded frames came back to the sender.

Run the [baseline](tests/baseline.yaml) to verify both paths. Run [reboot-a-secondary-cables-down](tests/reboot-a-secondary-cables-down.yaml) to measure the outage through the MLAG secondaries and check whether any flooded frame returns to its sender.

The [lab file](lab/lab.yaml) checks `lacp-strict=yes min-links=1` on the host-facing MLAG bonds and `lacp-strict=no min-links=0` on the inter-pair bond on all four switches. Spanning tree is off, `mlag-lacp-fallback=no`, and the peer links use the two-pair wiring and startup config.

Use the same RouterOS image and `mlag-lacp-fallback=no` to compare with the [default lab](../two-pair/README.md), [strict LACP and a minimum of one on the inter-pair bond](../two-pair-strict-min-links-1/README.md) and [the same settings on all MLAG bonds](../two-pair-all-strict-min-links-1/README.md).

```sh
LAB=tests/two-pair-host-strict-min-links-1
NAME=two-pair-host-strict-min-links-1
CONFIG=tests/two-pair/lab/devices.yml
```

See [Lab calibration](../../docs/tests/README.md#lab-calibration) for a fresh deployment.
