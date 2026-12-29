# Two-pair lab with host2 accepting frames from inactive bond members

On RouterOS 7.26rc4, the [baseline passed](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52617612956). The [secondary reboots failed](../../docs/tests/2026-12-29-mlag-rejoin.md#github-evidence). During rejoin, neither physical port on host2 saw the unanswered requests. Flooded frames still returned to the sender.

This diagnostic compares ping delivery when Linux accepts frames arriving on an inactive bond member of host2. It uses the [two-pair lab](../two-pair/README.md) with spanning tree off, `mlag-lacp-fallback=no` and default bonding settings apart from host2's `all_slaves_active=1`.

The host script reads the kernel value before bringing either bond up. It requires `all_slaves_active=1` on host2 and the default `all_slaves_active=0` on host1. Networka checks `mlag-lacp-fallback=no` on all four switches.

Compare unanswered requests seen on `host2:eth2` with those seen on `host2:bond0`. The [Linux bonding driver](https://docs.kernel.org/networking/bonding.html) can deliver duplicate frames with this option enabled. Use it to isolate receive behavior and check duplicates separately.

Run [baseline](tests/baseline.yaml) and [reboot-a-secondary-cables-down](tests/reboot-a-secondary-cables-down.yaml) through [Lab calibration](../../docs/tests/README.md#lab-calibration) with `lab=two-pair-host-rx-all` and `mlag-lacp-fallback=no`. Use the same RouterOS image and tests on `lab=two-pair` with `mlag-lacp-fallback=no` for comparison. For a local run, use `LAB=tests/two-pair-host-rx-all`, `NAME=two-pair-host-rx-all` and `CONFIG=tests/two-pair/lab/devices.yml`.
