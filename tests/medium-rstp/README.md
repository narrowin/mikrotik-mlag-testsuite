# Medium MLAG lab with RSTP

This is the [Medium lab](../medium/README.md) with RSTP on every bridge and the MLAG pair as root bridge. [Medium RSTP with the access switch as root](../medium-rstp-access-root/README.md) is the same lab with a switch outside the pair as root. Switch1 and switch2 have priority `0x1000` and the access switch `0x8000`; host ports are edge ports, and the peer link and the uplinks are not.
Both MLAG peers carry the same bridge priority and the same port STP settings, as the MikroTik MLAG manual requires. The switches also send the `stp` log topic to the collector.
The lab has its own name, `medium-mlag-rstp`, and management subnet, `172.30.113.0/24`, so it can run next to the base lab.

The folder holds only what differs: [topology.clab.yml](lab/topology.clab.yml), which sets `STP_MODE: rstp` and the collector address for the shared startup config, and [lab.yaml](lab/lab.yaml), which checks before and after every test RSTP on all three bridges, both peers as root bridge with root ID `0x1000.02:00:00:21:01:01` (switch1), the access switch on the same root through `uplink`, and every bridge port forwarding with the host ports as edge ports.
Each test in `tests/` is a symbolic link to the base test of the same name, and Networka resolves its `lab: ../lab/lab.yaml` from the link's folder, so it runs with this lab's `lab.yaml`.
The startup config, host setup and inventory are the base lab's files in [tests/medium/lab](../medium/lab).

## Live runs

Run on 28 November 2026 with RouterOS 7.26beta7 in our CHR image `ghcr.io/narrowin/vrnetlab_mikrotik_routeros@sha256:dbd8a548b23d2009372ff20dcd8f345cc3eaf31b39422b0e659c1f72e2656f10` and Networka 0.5.2+chr.5. Each listed test ran once. Every replay produced byte-identical `result.json` and `report.md`. The links open the generated reports, and [image-proof.json](runs/live-20261128-image-dbd8a548/image-proof.json) records the image of every node; full evidence stays in `test-results/live-20261128-image-dbd8a548/medium-rstp/`.

- [PASS — baseline](runs/live-20261128-image-dbd8a548/baseline/report.md)
- [FAIL — primary-power-loss](runs/live-20261128-image-dbd8a548/primary-power-loss/report.md)
- [FAIL — primary-reboot](runs/live-20261128-image-dbd8a548/primary-reboot/report.md)
- [PASS — secondary-power-loss](runs/live-20261128-image-dbd8a548/secondary-power-loss/report.md)
- [FAIL — secondary-reboot](runs/live-20261128-image-dbd8a548/secondary-reboot/report.md)

The [27 November RSTP agreement investigation](../medium-rstp-access-root/README.md#rstp-agreement-investigation-27-november-2026) also started a fresh Medium RSTP lab as a control. Its unchanged [baseline passed](runs/rstp-agreement-control-20261127/baseline/report.md), using RouterOS 7.26beta7 and pinned Networka `03f61c3`; the saved result and report replayed byte for byte. The other tests listed above were not repeated as part of this control.

## RouterOS 7.26beta8 and 7.26rc1 reboots

On 8 December 2026 the two reboot tests ran three times on each of RouterOS 7.26beta8 and 7.26rc1, with the default bridge setting `mlag-lacp-fallback=yes`. The runs check whether the outages at a reboot of an MLAG peer, measured on 7.26beta7 above, are still there. Each run started a fresh lab from the official `mikrotik/chr` image on a GitHub-hosted runner, at commit `d8acb63` of this repository, and rebooted the MLAG primary (switch1) and the MLAG secondary (switch2) once each, while one ping every 100 ms ran in each direction between host1 and host2. The limit is 5 s of outage per reboot.

| RouterOS | Reboots of each MLAG peer | MLAG primary reboot: longest outage | MLAG primary reboot: lost pings | MLAG secondary reboot: longest outage | MLAG secondary reboot: lost pings |
| --- | --- | --- | --- | --- | --- |
| 7.26beta8 | 3 | 8.01 to 11.34 s | 96 to 128 | 2.29 to 3.12 s | 22 to 29 |
| 7.26rc1 | 3 | 7.28 to 14.90 s | 84 to 147 | 5.92 to 6.45 s at the reboot; one run then had a second outage of at least 22.36 s | 58, 63 and at least 277 |

All six MLAG primary reboots stopped traffic for longer than the 5 s limit. The MLAG secondary reboots stayed under the limit on 7.26beta8 and went over it in all three runs on 7.26rc1. In run 48104640848 traffic stopped for 6.45 s at the MLAG secondary reboot and came back. It stopped again when switch2 rejoined the MLAG pair, at the moment both MLAG peers logged their peer port `ether2` as forwarding, and stayed down for at least 22.36 s, until the test ended, although the checks of the MLAG, RSTP and bond state after the reboot all passed.

A report gives an outage as a range about 0.2 s wide; the numbers here are the upper end of that range, for the direction with the longer outage. Ranges run from the smallest to the largest reboot. Lost pings are the sum of the lost pings the report lists for the test, for the direction that lost more; a reboot can stop traffic more than once. The run pages of the two runs marked second attempt show two attempts; the first stopped while the runner was being prepared, before any test.

- 7.26beta8, [run 48104383510](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104383510): [primary-reboot](runs/gh-48104383510-726beta8/primary-reboot/report.md) 8.01 s, [secondary-reboot](runs/gh-48104383510-726beta8/secondary-reboot/report.md) 2.29 s
- 7.26beta8, [run 48104578344](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104578344): [primary-reboot](runs/gh-48104578344-726beta8/primary-reboot/report.md) 9.46 s, [secondary-reboot](runs/gh-48104578344-726beta8/secondary-reboot/report.md) 3.12 s
- 7.26beta8, [run 48104766736](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104766736) (second attempt): [primary-reboot](runs/gh-48104766736-726beta8/primary-reboot/report.md) 11.34 s, [secondary-reboot](runs/gh-48104766736-726beta8/secondary-reboot/report.md) 2.70 s
- 7.26rc1, [run 48104446778](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104446778): [primary-reboot](runs/gh-48104446778-726rc1/primary-reboot/report.md) 7.28 s, [secondary-reboot](runs/gh-48104446778-726rc1/secondary-reboot/report.md) 6.35 s
- 7.26rc1, [run 48104640848](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104640848): [primary-reboot](runs/gh-48104640848-726rc1/primary-reboot/report.md) 7.59 s, [secondary-reboot](runs/gh-48104640848-726rc1/secondary-reboot/report.md) 6.45 s, then at least 22.36 s
- 7.26rc1, [run 48104823580](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48104823580) (second attempt): [primary-reboot](runs/gh-48104823580-726rc1/primary-reboot/report.md) 14.90 s, [secondary-reboot](runs/gh-48104823580-726rc1/secondary-reboot/report.md) 5.92 s

## Commands

Start, run, replay and remove the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab), with these values.

```sh
LAB=tests/medium-rstp NAME=medium-mlag-rstp CONFIG=tests/medium/lab/devices.yml
```

The tests and their limits are the base lab's, unchanged: see [the Medium README](../medium/README.md).
