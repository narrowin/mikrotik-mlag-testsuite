# Medium MLAG lab with RSTP

This is the [Medium lab](../medium/README.md) with RSTP on every bridge and the MLAG pair as root bridge. [Medium RSTP with the access switch as root](../medium-rstp-access-root/README.md) is the same lab with a switch outside the pair as root. Switch1 and switch2 have priority `0x1000` and the access switch `0x8000`; host ports are edge ports, and the peer link and the uplinks are not.
Both MLAG peers carry the same bridge priority and the same port STP settings, as the MikroTik MLAG manual requires. The switches also send the `stp` log topic to the collector.
The lab has its own name, `medium-mlag-rstp`, and management subnet, `172.30.113.0/24`, so it can run next to the base lab.
To run a test, go to [Commands](#commands). The sections before it record the measured runs.

The topology sets RSTP and the collector address for the shared startup config. The lab checks RSTP on all three bridges and root ID `0x1000.02:00:00:21:01:01` on both MLAG peers. The access switch reaches the same root through `uplink`. Both peers' access bonds are designated ports. Every bridge port forwards, and the host ports are edge ports. [Topology](lab/topology.clab.yml) · [Lab state checks](lab/lab.yaml)

Shared tests are symbolic links. Networka resolves each test's lab file from the link's folder. The startup config, host setup and inventory come from the base lab. [Shared lab files](../medium/lab)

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

## RouterOS 7.26rc1 primary reboot with the ports dropped as on hardware

On hardware (MikroTik forum topic 274744, post #78: two CRS318-16P-2S+ as RSTP root bridge, a hEX access switch with an LACP uplink, `mlag-lacp-fallback=no`, 7.26rc1) a `/system reboot` of the MLAG primary lost 0.5 to 1.4 s at the reboot and 8.0 to 9.6 s when the primary rejoined, in three of three runs. These runs check whether this lab shows the same outage at the rejoin.

Three runs on 9 December 2026 on GitHub-hosted x86_64 runners, Lab calibration, artifact `lab-medium-rstp`, with only [primary-reboot-cables-down](tests/primary-reboot-cables-down.yaml) and `mlag-lacp-fallback=no`: workflow runs [48330903426](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48330903426), [48330918290](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48330918290) and [48330931691](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48330931691). Image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, Networka `74c1bb9` and lab commit `7be1fdc`. The test keeps switch1's cables up while RouterOS shuts down, takes them down when QEMU reports the reset and brings each back when the booted RouterOS starts that port. All three runs FAIL, each with run and replay exit code 1, and switch1 was MLAG primary in all three.

Each table gives, per stream, the outage at the reboot and the outage at the rejoin: lost pings, longest outage, and where the rejoin outage begins on the report timeline.

[Run 48330903426](runs/gh-48330903426-726rc1-ports-down-fallback-no/primary-reboot-cables-down/report.md): FAIL. Command 8.201 s, switch1 started its ports at +5.62423 to +5.63464 s, the peer link `ether2` forwarding on both MLAG peers at 23.242 s, switch2 connected sample 23.751 s.

| Stream | At the reboot | At the rejoin |
| --- | --- | --- |
| host1 to host2 | 2 lost, 0.103016 to 0.309825 s | 43 lost from 23.276 s, 4.368007 to 6.663523 s; this range straddles the 5 s limit, so this stream's verdict is error; the sender paused 2.192505 s from 27.644 s, which widens the range |
| host2 to host1 | 2 lost, 0.105936 to 0.310131 s | 59 lost from 23.277 s, 6.03101 to 6.239011 s |
| `via-switch1` | 2 lost, 0.103993 to 0.311004 s | 54 lost from 23.284 s, 5.512011 to 5.720012 s |
| `via-switch2` | none | 54 lost from 23.277 s, 5.511026 to 5.720024 s |

[Run 48330918290](runs/gh-48330918290-726rc1-ports-down-fallback-no/primary-reboot-cables-down/report.md): FAIL. Command 8.345 s, switch1 started its ports at +7.21507 to +7.22647 s, the peer link `ether2` forwarding on both MLAG peers at 23.403 to 23.404 s, switch2 connected sample 23.766 s.

| Stream | At the reboot | At the rejoin |
| --- | --- | --- |
| host1 to host2 | 2 lost, 0.105999 to 0.312012 s | 69 lost from 23.473 s, 7.072988 to 7.280015 s |
| host2 to host1 | 2 lost, 0.103037 to 0.312015 s | 69 lost from 23.449 s, 7.07201 to 7.279798 s |
| `via-switch1` | 3 lost, 0.207045 to 0.417028 s | 69 lost from 23.481 s, 7.072022 to 7.280008 s |
| `via-switch2` | none | 69 lost from 23.433 s, 7.073008 to 7.280009 s |

[Run 48330931691](runs/gh-48330931691-726rc1-ports-down-fallback-no/primary-reboot-cables-down/report.md): FAIL. Command 8.303 s, switch1 started its ports at +7.26615 to +7.27483 s, the peer link `ether2` forwarding on both MLAG peers at 23.352 to 23.353 s, switch2 connected sample 23.795 s.

| Stream | At the reboot | At the rejoin |
| --- | --- | --- |
| host1 to host2 | 2 lost, 0.104031 to 0.31203 s | 70 lost from 23.381 s, 7.175045 to 7.384047 s |
| host2 to host1 | 2 lost, 0.105008 to 0.313048 s | 69 lost from 23.452 s, 7.072023 to 7.28002 s |
| `via-switch1` | 2 lost, 0.104034 to 0.311987 s | 70 lost from 23.396 s, 7.176023 to 7.384032 s |
| `via-switch2` | none | 70 lost from 23.356 s, 7.176002 to 7.384015 s |

The switch logs at the rejoin show the same order in all three runs:

1. When the peer link forwards, switch2 logs `TCHANGE start` and `fdb flush` on `access-switch`, and the access switch logs `rcv info InferiorDesignated` and `ROOT_DISCARD` on `uplink`, and `uplink` discarding. From here the access switch judges the BPDUs of switch2, and those of switch1 once it sends them, `InferiorDesignated` until step 3. The outage of every stream begins here.
2. The access switch logs `uplink becomes Designated` and sends BPDUs with its own bridge ID `0x8000:020000210103` as root (one BPDU in runs 48330903426 and 48330931691, two in run 48330918290). `uplink` stays designated from 27.856 to 28.859 s, 28.963 to 30.588 s and 27.323 to 28.592 s. Both MLAG peers log `rcv info InferiorDesignated` on `access-switch`.
3. The access switch logs `uplink becomes Root` with the pair's root ID `0x1000:020000210101` again; both MLAG peers log `rcv info InferiorRootAlternate`. switch2 logs a second `TCHANGE start` and `fdb flush` on `access-switch`, and switch1 flushes on `ether2`. The uplink forwards again at 28.860, 30.591 and 30.595 s; in run 48330931691 it was root port but not forwarding from 28.592 s until then. The streams' outages end at 27.644 to 29.308 s, 30.506 to 30.553 s and 30.524 to 30.572 s.

During the reboot itself the access switch kept the pair's root ID; no watch samples its root bridge ID, so the root change is read from its BPDU log lines.

Matches hardware:

- **Outage at the rejoin.** Three of three runs lost every stream at the rejoin, including `via-switch2`, which does not cross switch1.
- **Survivor's STP log.** switch2 logged `TCHANGE start` and `fdb flush`, `rcv info InferiorDesignated`, `rcv info InferiorRootAlternate` and a second `TCHANGE start` and `fdb flush` on `access-switch`, as on hardware.
- **Access switch as root bridge.** The access switch made itself root bridge with `uplink` designated for 1.0 to 1.6 s during the outage, then took the pair's root again. In run 48330931691 traffic came back about 2 s after that.
- **The reboot itself.** Streams that cross switch1 lost 2 or 3 pings, at most 0.417028 s, and `via-switch2` none; the pair stayed root bridge.

Does not match:

- **Outage length.** The longest outages at the rejoin lie between 4.368007 and 7.384047 s, against 8.0 to 9.6 s on hardware; the low end is the wide range of run 48330903426's host1 to host2, whose sender paused.
- **Time of the rejoin.** The outage began at 23.276 to 23.481 s on timelines with the command at 8.201 to 8.345 s, against +60 to +66 s on hardware; post #78 does not say from which moment its times count. The test copies the order of hardware, not its durations: a CHR resets and boots sooner.

So the rejoin outage of hardware appears on CHR with the same STP log order, shorter, and earlier after the command. The earlier carrier-kept runs above, with `mlag-lacp-fallback=yes`, had the long outage at the reboot, 7.28 to 14.90 s with the access switch's `uplink` designated, and only 0.415994 to 1.976 s at the rejoin; these runs differ from those in both the cable handling and `mlag-lacp-fallback`.

## RouterOS 7.25.3 primary reboot with the ports dropped as on hardware

RouterOS 7.25.3 (stable) lists spanning tree fixes, so the 7.26rc1 runs above were repeated on it with the same test, values and Networka `74c1bb9`.

Three runs on 9 December 2026 on GitHub-hosted x86_64 runners, Lab calibration, artifact `lab-medium-rstp`, image `mikrotik/chr:7.25.3@sha256:323d433d275d07993accc319e3fd66eda1143218d761c481cd5d8585d9e31082`, lab commit `ae699ab`, with only [primary-reboot-cables-down](tests/primary-reboot-cables-down.yaml) and `mlag-lacp-fallback=no`: workflow runs [48381340001](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48381340001), [48381355942](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48381355942) and [48381372610](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48381372610). Run and replay exited 1 in each, as for a FAIL.

Each table gives, per stream, the outage before switch1's reset, the outage that begins after the reset and the outage at the rejoin: lost pings, longest outage and where it begins on the report timeline.

[Run 48381340001](runs/gh-48381340001-7253-ports-down-fallback-no/primary-reboot-cables-down/report.md): FAIL. Command 8.248 s, reset 8.533 s, switch1 started its ports at 13.540 to 13.547 s, the peer link `ether2` forwarding on switch2 at 14.541 s. One outage covers the reset and the rejoin; the access switch's `uplink` discarded from 9.485 s and forwarded again at 21.572 s.

| Stream | Before the reset | From the reset through the rejoin |
| --- | --- | --- |
| host1 to host2 | 2 lost, 0.105 to 0.313 s | 114 lost from 9.554 s, 11.975 to 12.183 s |
| host2 to host1 | 2 lost, 0.104 to 0.313 s | 114 lost from 9.553 s, 11.976 to 12.183 s |
| `via-switch1` | 2 lost, 0.103 to 0.313 s | 114 lost from 9.560 s, 11.968 to 12.175 s |
| `via-switch2` | none | 114 lost from 9.553 s, 11.975 to 12.183 s |

[Run 48381355942](runs/gh-48381355942-7253-ports-down-fallback-no/primary-reboot-cables-down/report.md): FAIL. Command 8.245 s, reset 8.534 s, switch1 started its ports at 24.743 to 24.750 s, the peer link `ether2` forwarding on both MLAG peers at 25.753 and 25.756 s. The access switch's `uplink` discarded from 9.291 s, became designated at 14.628 s and root again at 15.100 s, and forwarded at 19.107 s; it discarded again from 25.754 s and forwarded at 32.919 s.

| Stream | Before the reset | After the reset | At the rejoin |
| --- | --- | --- | --- |
| host1 to host2 | 3 lost, 0.209 to 0.42 s | 94 lost from 9.343 s, 9.671 to 9.879 s | 69 lost from 25.775 s, 7.071 to 7.28 s |
| host2 to host1 | 3 lost, 0.209 to 0.416 s | 94 lost from 9.335 s, 9.671 to 9.88 s | 69 lost from 25.767 s, 7.071 to 7.28 s |
| `via-switch1` | 3 lost, 0.207 to 0.416 s | 94 lost from 9.358 s, 9.672 to 9.879 s | 69 lost from 25.790 s, 7.072 to 7.28 s |
| `via-switch2` | none | 94 lost from 9.343 s, 9.671 to 9.879 s | 63 lost from 25.775 s, 6.447 to 7.697 s |

[Run 48381372610](runs/gh-48381372610-7253-ports-down-fallback-no/primary-reboot-cables-down/report.md): FAIL. Command 8.337 s, reset 8.653 s, switch1 started its ports at 15.340 to 15.355 s, the peer link `ether2` forwarding on switch2 at 16.343 s. The access switch's `uplink` discarded from 16.343 s and forwarded at 23.375 s.

| Stream | Before the reset | At the rejoin |
| --- | --- | --- |
| host1 to host2 | 2 lost, 0.108 to 0.312 s | 67 lost from 16.419 s, 6.864 to 7.072 s |
| host2 to host1 | 3 lost, 0.209 to 0.416 s | 67 lost from 16.411 s, 6.865 to 7.072 s |
| `via-switch1` | 3 lost, 0.21 to 0.416 s | 67 lost from 16.419 s, 6.864 to 7.071 s |
| `via-switch2` | none | 67 lost from 16.428 s, 6.863 to 7.072 s |

Against the 7.26rc1 runs above:

- **The rejoin.** Every stream still stops when the peer link forwards again: 6.447 to 7.697 s in runs 48381355942 and 48381372610, against 4.368007 to 7.384047 s on 7.26rc1. In each run the access switch logs `rcv info InferiorDesignated` on `uplink` there, as on 7.26rc1.
- **After the reset.** In two of three runs, 48381340001 and 48381355942, the access switch logged `rcv info InferiorDesignated` and `uplink` discarding 0.757 to 0.952 s after switch1's reset, and every stream, `via-switch2` included, stopped for 9.671 to 12.183 s. The 7.26rc1 runs lost at most 3 pings at the reboot, and the access switch kept the pair's root ID.

So on this CHR lab 7.25.3 does not remove the rejoin outage, and in two of three runs it adds an outage of every stream after the primary's reset that 7.26rc1 did not show. Three runs per release; CHR lab only, not hardware.

## Restore the whole access uplink

Disconnect the cable to the MLAG primary, then the cable to the MLAG secondary. Restore the secondary cable first and verify that all four streams cross it in both directions. Restore the primary cable and continue measuring for delayed interruptions. The final state checks verify the root bridge, the roles and forwarding of the uplink bridge ports, and the LACP eligibility of both bond members. [Whole-uplink test](tests/access-uplink-loss.yaml)

The report's **Cable restoration** section gives the confirmed interval without a physical path. It also shows when each stream delivered its first ping after carrier returned on the secondary cable. The **Traffic** table judges outages against the return limits. Compare the primary cable's return with the control, which disconnects and reconnects only that cable. [Single-member control](tests/access-uplink-member-loss.yaml)

Select `access-uplink-member-loss access-uplink-loss` in Lab calibration for `medium-rstp` and `medium-rstp-access-root`. Use the same CHR image and `mlag-lacp-fallback` setting. [Lab calibration](../../docs/tests/README.md#lab-calibration)

## Commands

Start, run, replay and remove the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab), with these values.

```sh
LAB=tests/medium-rstp NAME=medium-mlag-rstp CONFIG=tests/medium/lab/devices.yml
```

The shared tests and their limits are documented in the [Medium README](../medium/README.md).
