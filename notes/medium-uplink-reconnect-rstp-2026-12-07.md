# RSTP on the Medium access uplink after reconnect

Disabling point-to-point operation could contribute to the roughly 18 s reconnect outage. The rapid Proposal/Agreement transition on a designated port requires point-to-point operation. RouterOS applies the setting to the access switch's logical uplink bond. The access switch was the RSTP root and kept forwarding on the surviving cable while the bridge port toward it on the MLAG primary recovered. A newly selected root port has separate rapid transition rules, including on shared media, so the setting on the access switch does not by itself predict the wait on the MLAG primary. [Forum posts #57 and #59][forum] · [RouterOS bridge-port reference][routeros] · [Cisco RSTP][rstp] · [IEEE working-group draft, clauses 13.16.2–3][ieee]

## What the saved runs show

Both Medium `access-uplink-member-loss` runs used `edge=no point-to-point=no` on the access switch's uplink and `mlag-lacp-fallback=no` on the MLAG peers. The 7.25.2 startup config omitted `lacp-strict` and the 7.26beta8 run set `lacp-strict=yes`. Event times are relative to reconnect dispatch. The outage is the worst upper bound across the two streams in each Networka report. [7.25.2 run][stable] · [7.26beta8 run][beta] · [Packet timing comparison][comparison]

| Measurement | 7.25.2 CHR | 7.26beta8 CHR |
| --- | ---: | ---: |
| Reconnect outage | 18.12 s | 17.59 s |
| LACP synchronized, collecting and distributing at both ends | +2.73 s | +2.65 s |
| MLAG primary first selects the restored bond as its RSTP root port, from switch logs | +2.10 s | +3.87 s |
| MLAG primary logs forwarding on that port | +18.14 s | +19.92 s |
| First ICMP on the restored cable, from packet captures | +18.13 s | +19.97 s |

The restored cable carried RSTP Proposal BPDUs from the MLAG primary, with no Agreement flag observed before its first forwarding BPDU in either run. I checked both ends of that cable in `access-switch-eth1.pcap` and `switch1-eth2.pcap` under each run's local `measurements/wire/` directory. In both switch logs, the MLAG primary waited about 16 s after selecting the restored bond as its root port, then entered learning and forwarding within milliseconds of each other. The logs leave the enabling timer or RSTP state condition unresolved. Both runs share `point-to-point=no`, and the outage measures the duration of lost traffic. [7.25.2 run][stable] · [7.26beta8 run][beta]

The surviving cable stayed LACP-ready and carried forwarding BPDUs from the access switch throughout. The comparison also records packets reaching the primary's host-facing bond member during the outage without corresponding packets leaving toward the access switch. The question for MikroTik is why traffic stopped using the viable path while the returning port still discarded traffic. [Packet timing comparison][comparison]

## Follow-up

On a disposable Medium lab, keep the RouterOS build, root placement, `edge=no`, LACP settings and cable fixed. Compare `point-to-point=no` with `auto` on the access switch's bridge port, check the operational `point-to-point-port` value, and run `access-uplink-member-loss` only after both paths pass the baseline. Capture BPDUs and traffic on both cables and log RSTP role and forwarding transitions on the MLAG peers. A faster transition accompanied by Proposal/Agreement would support the hypothesis. [RouterOS bridge port monitor][monitor] · [Cisco RSTP link type and Proposal/Agreement][rstp]

The 7.26beta7 investigation changed only this setting on the access switch. The baseline passed with `point-to-point=no` and failed again when the rapid setting was restored. In the 7.26beta8 access-root sweep, the default rapid profile stayed non-forwarding through the 120 s baseline deadline, so that run has no reconnect timing. Forcing `edge=yes` also blocked the baseline. If `auto` still fails the baseline, share the two named reconnect runs and the baseline evidence with MikroTik. The saved checks cover CHR. [7.26beta7 baseline controls][controls] · [7.26beta8 root-placement matrix][sweep] · [Default RSTP access-root report][baseline]

## Fresh 7.25.2 comparison

I ran the existing Medium `access-uplink-member-loss` test with two fresh deployments on 7.25.2 CHR and Networka `25c51c767902`. The startup configs differed only in `point-to-point` on the access switch's uplink. Both runs replayed with identical reports and verdicts. The run folders and captures are under `test-results/medium-7252-uplink-reconnect-20261207/`.

| Run | Baseline | Reconnect |
| --- | --- | --- |
| `medium-7252-auto.oRiBX2` | Uplink stayed blocked through the 120 s deadline. Both cables advertised LACP synchronization, collecting and distributing. The access switch's RSTP proposals reached the MLAG secondary, with no Agreement visible on either access cable. | Unmeasured. Networka stopped before the cable fault. |
| `medium-7252-p2p-no-20261207` | Passed. | The longest outage was 16.3741–16.5816 s. LACP was ready at both ends of the restored cable at +2.66 s. The MLAG primary advertised RSTP forwarding at +16.46 s, and the first ICMP on the restored cable followed at +16.53 s. |

The fresh control again had about 16 s between the MLAG primary selecting the restored bond as its root port and logging forwarding. The comparison reproduced the delay with `no` and the baseline block with `auto`. It leaves the reconnect counterfactual and the exact timer or RSTP state condition unresolved.

[forum]: https://forum.mikrotik.com/t/ros-mlag-use-cases-known-issues-and-fixes/274744?page=3
[routeros]: https://manual.mikrotik.com/docs/cli-reference/interface/bridge/port/
[rstp]: https://www.cisco.com/c/en/us/support/docs/lan-switching/spanning-tree-protocol/24062-146.html
[ieee]: https://grouper.ieee.org/groups/802/1/files/public/docs2009/aq-seaman-merged-spanning-tree-protocols-0509.pdf#page=31
[monitor]: https://manual.mikrotik.com/docs/cli-reference/interface/bridge/port/monitor/
[comparison]: https://github.com/narrowin/mikrotik-mlag-testsuite/blob/bb8f46c3406f673f229d3d1fecd638267bc2586a/tests/medium/runs/live-20261207-7252-uplink-reconnect/README.md
[stable]: https://github.com/narrowin/mikrotik-mlag-testsuite/blob/bb8f46c3406f673f229d3d1fecd638267bc2586a/tests/medium/runs/live-20261207-7252-uplink-reconnect/access-uplink-member-loss/report.md
[beta]: https://github.com/narrowin/mikrotik-mlag-testsuite/blob/bb8f46c3406f673f229d3d1fecd638267bc2586a/tests/medium/runs/live-20261207-726beta8-uplink-reconnect/access-uplink-member-loss/report.md
[controls]: https://github.com/narrowin/mikrotik-mlag-testsuite/blob/bb8f46c3406f673f229d3d1fecd638267bc2586a/tests/medium-rstp-access-root/README.md#rstp-agreement-investigation-27-november-2026
[sweep]: https://github.com/narrowin/mikrotik-mlag-testsuite/blob/6d96256d5cee9e957c71504b99750964f8abe99e/tests/medium/runs/live-20261206-726beta8/README.md
[baseline]: https://github.com/narrowin/mikrotik-mlag-testsuite/blob/6d96256d5cee9e957c71504b99750964f8abe99e/tests/medium/runs/live-20261206-726beta8/rstp-access/primary-reboot/report.md
