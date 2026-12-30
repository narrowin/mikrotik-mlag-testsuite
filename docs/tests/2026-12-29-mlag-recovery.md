# MLAG measurements on RouterOS 7.26rc4 with Networka 0.10.2 and 0.10.3

The sync storm continued after both senders stopped. Reconnecting the entire access uplink restored forwarding on the first cable, but adding the second cable interrupted traffic again. In all five Two-pair reboots the receiver saw a duplicate before the guest reset.

Every test used a fresh GitHub-hosted deployment on 29 December 2026. The first batch ran [suite revision 47c9c05e](https://github.com/narrowin/mikrotik-mlag-testsuite/tree/47c9c05e39a6d85ff66544bdf5cb063721ea312c) with [Networka 0.10.2](https://github.com/narrowin/networka/releases/tag/v0.10.2). The new sender comparison and the extra whole-uplink run used [the updated pin](https://github.com/narrowin/mikrotik-mlag-testsuite/tree/7b8bdf0aec2f5899365d931c3c17b7446088f92d) for [Networka 0.10.3](https://github.com/narrowin/networka/releases/tag/v0.10.3). The testing channel and both CHR tags matched `mikrotik/chr:7.26rc4@sha256:22a9e62ca5c48de917b4a04aea64877d5c46ad245ecd692c5dc3aebcf34b1436`. The shared MAC comparison used `mlag-lacp-fallback=yes`. All other tests used `no`.

The 25 workflows produced 30 test results. Networka reported 13 PASS, 16 FAIL and 1 ERROR. All live and replay exit codes matched. A successful workflow can include a measured failure. Three earlier sender runs exceeded the rate limit but lacked complete evidence for the window counts. We retained them separately. Only the six sender runs on 0.10.3 enter the comparison. The observations apply to these CHR deployments. They do not establish failure rates or hardware behaviour.

## Whole access uplink

The [whole uplink test](../../tests/medium-rstp/tests/access-uplink-loss.yaml) disconnects the cable to switch1, then the cable to switch2. It restores switch2 first. The four-second recovery limit starts at confirmed carrier return. The disconnected column gives the interval without a physical path. The first recovery column shows the slowest of the four streams. The last outage column measures the separate interruption when switch1 rejoins. The single-member control keeps one cable connected throughout. Each row gives the worst outage bounds in seconds across the streams for that cable return.

In the original three deployments per root, no stream delivered while both cables were down. All four streams recovered within 1.89 s of switch2 returning. Bringing switch1 back caused a second interruption. With the MLAG pair as root, [run 52515695594](../../tests/medium-rstp/runs/gh-52515695594-726rc4/access-uplink-loss/result.json) bounded it at 3.848–4.055 s on two streams. The 100 ms pings cannot establish which side of four seconds it fell on. Networka returned ERROR and replay agreed. Both paths, the final root and port roles, forwarding and LACP eligibility passed. An extra deployment passed at 3.016–3.224 s on the second return. The earlier borderline result remains inconclusive.

| RSTP root | Test | Evidence | Disconnected (s) | First cable recovery (s) | Outage when switch1 returns (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| MLAG pair | Both cables | [run 52514386156](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514386156) · [report](../../tests/medium-rstp/runs/gh-52514386156-726rc4/access-uplink-loss/report.md) | 6.013 | 1.393–1.497 | 3.744–3.952 | PASS |
| MLAG pair | Both cables | [run 52515687338](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52515687338) · [report](../../tests/medium-rstp/runs/gh-52515687338-726rc4/access-uplink-loss/report.md) | 6.018 | 1.478–1.582 | 3.120–3.328 | PASS |
| MLAG pair | Both cables | [run 52515695594](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52515695594) · [report](../../tests/medium-rstp/runs/gh-52515695594-726rc4/access-uplink-loss/report.md) | 6.014 | 1.785–1.888 | 3.848–4.055 | ERROR |
| MLAG pair | Extra run | [run 52517436935](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52517436935) · [report](../../tests/medium-rstp/runs/gh-52517436935-726rc4/access-uplink-loss/report.md) | 6.013 | 1.663–1.767 | 3.016–3.224 | PASS |
| MLAG pair | Single member | [run 52514386156](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514386156) · [report](../../tests/medium-rstp/runs/gh-52514386156-726rc4/access-uplink-member-loss/report.md) | — | — | 3.016–3.224 | PASS |
| Access switch | Both cables | [run 52514390923](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514390923) · [report](../../tests/medium-rstp-access-root/runs/gh-52514390923-726rc4/access-uplink-loss/report.md) | 6.014 | 1.490–1.594 | 2.288–2.496 | PASS |
| Access switch | Both cables | [run 52515691061](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52515691061) · [report](../../tests/medium-rstp-access-root/runs/gh-52515691061-726rc4/access-uplink-loss/report.md) | 6.013 | 1.287–1.392 | 2.396–2.600 | PASS |
| Access switch | Both cables | [run 52515699324](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52515699324) · [report](../../tests/medium-rstp-access-root/runs/gh-52515699324-726rc4/access-uplink-loss/report.md) | 6.017 | 1.382–1.486 | 2.501–2.704 | PASS |
| Access switch | Single member | [run 52514390923](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514390923) · [report](../../tests/medium-rstp-access-root/runs/gh-52514390923-726rc4/access-uplink-member-loss/report.md) | — | — | 2.496–2.704 | PASS |

## Traffic after the shared MAC burst

In [Small with two independent hosts](../../tests/small-shared-mac-bystanders/README.md#compare-what-happens-when-both-senders-stop), host2 sent 1,400 UDP datagrams through switch2 while host1 sent pings using the same source MAC. Host4 and host5 used their own bonds. Their two ping streams crossed different MLAG peers in both directions before the burst.

With both senders stopped, all 12 capture points showed zero frames from the shared MAC in each of the three observation windows. The first ten seconds still contained 5,590–13,729 sync frames, compared with 48 in the ten-second baseline of each silent run. In [run 52516724878](../../tests/small-shared-mac-bystanders/runs/gh-52516724878-726rc4/duplicate-burst-secondary-long-silent/result.json), 16,804 sync frames crossed the peer link in the last 30 seconds. In the control, host1 kept sending in every window and host2 sent no more frames from the shared address. Continuing traffic from a sender was unnecessary for the storm to persist.

The three columns count EtherType `0x88b5` frames at switch1 on the peer link in consecutive windows after the burst. The same link is captured at switch2, so adding both counts would count traffic twice. The test fails above 300 frames in any ten-second window, including during the burst. Timeouts are collector times from the start of the quiet window. A dash means no timeout appeared in the log. The ping column covers both independent streams for the whole test.

| After burst | Evidence | First 10 s | Next 120 s | Last 30 s | Heartbeat timeout (s) | Pings lost | Verdict |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Both stop | [run 52516724878](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52516724878) · [report](../../tests/small-shared-mac-bystanders/runs/gh-52516724878-726rc4/duplicate-burst-secondary-long-silent/report.md) | 5590 | 67212 | 16804 | — | 0 | FAIL |
| Both stop | [run 52516777222](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52516777222) · [report](../../tests/small-shared-mac-bystanders/runs/gh-52516777222-726rc4/duplicate-burst-secondary-long-silent/report.md) | 13729 | 42845 | 144 | 71.527 | 4 | FAIL |
| Both stop | [run 52516786989](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52516786989) · [report](../../tests/small-shared-mac-bystanders/runs/gh-52516786989-726rc4/duplicate-burst-secondary-long-silent/report.md) | 12670 | 112643 | 144 | 131.179 | 2 | FAIL |
| Host1 continues | [run 52516728813](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52516728813) · [report](../../tests/small-shared-mac-bystanders/runs/gh-52516728813-726rc4/duplicate-burst-secondary-long-continuing/report.md) | 14768 | 62413 | 144 | 92.305 | 1 | FAIL |
| Host1 continues | [run 52516781962](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52516781962) · [report](../../tests/small-shared-mac-bystanders/runs/gh-52516781962-726rc4/duplicate-burst-secondary-long-continuing/report.md) | 5598 | 67222 | 16808 | — | 0 | FAIL |
| Host1 continues | [run 52516791827](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52516791827) · [report](../../tests/small-shared-mac-bystanders/runs/gh-52516791827-726rc4/duplicate-burst-secondary-long-continuing/report.md) | 11955 | 106982 | 144 | 136.705 | 4 | FAIL |

In two of three deployments of each condition, switch2 logged a heartbeat timeout, both peers reconnected and host4 and host5 briefly saw a different LACP partner system ID on eth2. The independent stream originally using switch2 lost pings in those four runs. Its longest interruption was 0.208–0.416 s in [run 52516777222](../../tests/small-shared-mac-bystanders/runs/gh-52516777222-726rc4/duplicate-burst-secondary-long-silent/report.md). In the other deployment of each condition the sync rate stayed high through the last window and no ping was lost. Some MLAG reads failed in the silent runs. A brief state change could fall between samples. These observations cannot establish what caused a reconnect.

### Earlier sender runs

Networka 0.10.2 rejected incomplete captures at the peer link in the initial comparison. The recorded frames could still prove that the rate exceeded the limit. They could not prove an exact count or silence. The new release requests 64 MiB per frame-rate point. It keeps the same traffic and requires zero capture drops. The following attempts are outside the matched comparison.

- Both stop · [run 52514395936](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514395936) · [report](../../tests/small-shared-mac-bystanders/runs/gh-52514395936-726rc4/duplicate-burst-secondary-long-silent/report.md) · Both captures on the peer link were incomplete. Four independent pings were lost while the run also recorded both peers reconnecting.
- Host1 continues · [run 52514400203](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514400203) · [report](../../tests/small-shared-mac-bystanders/runs/gh-52514400203-726rc4/duplicate-burst-secondary-long-continuing/report.md) · Both captures on the peer link were incomplete.
- Host1 continues · [run 52515716264](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52515716264) · [report](../../tests/small-shared-mac-bystanders/runs/gh-52515716264-726rc4/duplicate-burst-secondary-long-continuing/report.md) · The repeat had one incomplete capture at switch2. The independent stream through switch2 lost four pings and both peers reconnected.

## Delivery during pair A reboots

In [Two-pair](../../tests/two-pair/README.md), host2 sent numbered broadcast and unknown-unicast frames to host1. Each cell gives the number of distinct sequences for broadcast / unknown unicast during the reboot step. Missing means that host1 saw no copy of that sequence. A complete capture can show failed forwarding.

Host1 received extra copies in every reboot. The first extra copy arrived after the peer logged the announcement and before the CHR reset. In these GitHub runs, the returned and duplicated sequence sets matched for each destination. With carrier held up during the primary reboot, host1 also missed 61 distinct sequences for each destination. That is a separate failure from duplicate delivery.

| Reboot | Carrier | Evidence | Returned to host2 | Duplicated at host1 | Duplicated without return | Missing at host1 | Verdict |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Secondary | Down at reset | [run 52514404840](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514404840) · [report](../../tests/two-pair/runs/gh-52514404840-726rc4/reboot-a-secondary-cables-down/report.md) | 1 / 1 | 1 / 1 | 0 / 0 | 0 / 0 | FAIL |
| Primary | Down at reset | [run 52514409185](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514409185) · [report](../../tests/two-pair/runs/gh-52514409185-726rc4/reboot-a-primary-cables-down/report.md) | 1 / 1 | 1 / 1 | 0 / 0 | 3 / 3 | FAIL |
| Secondary | Held up | [run 52514413675](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514413675) · [report](../../tests/two-pair/runs/gh-52514413675-726rc4/reboot-a-secondary/report.md) | 16 / 16 | 16 / 16 | 0 / 0 | 0 / 0 | FAIL |
| Primary | Held up | [run 52514418385](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514418385) · [report](../../tests/two-pair/runs/gh-52514418385-726rc4/reboot-a-primary/report.md) | 23 / 23 | 23 / 23 | 0 / 0 | 61 / 61 | FAIL |
| Secondary with strict LACP and minimum 1 | Down at reset | [run 52514422981](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514422981) · [report](../../tests/two-pair-strict-min-links-1/runs/gh-52514422981-726rc4/reboot-a-secondary-cables-down/report.md) | 1 / 1 | 1 / 1 | 0 / 0 | 0 / 0 | FAIL |

### When the duplicate arrived

All times are seconds after the reboot command. The first and last duplicate times are the earliest and latest extra copies at host1 across both destinations. They do not imply continuous duplication. The MLAG interval brackets the surviving peer’s first observation of reconnection. With carrier held up there is no cable return to time.

| Run | Announcement | First duplicate | Guest reset | Last cable up | Last duplicate | MLAG rejoin |
| --- | --- | --- | --- | --- | --- | --- |
| 52514404840 | 0.054 | 0.152 | 0.324 | 5.649 | 0.153 | 15.028–16.036 |
| 52514409185 | 0.035 | 0.129 | 0.285 | 5.224 | 0.129 | 14.419–15.426 |
| 52514413675 | 0.080 | 0.160 | 0.351 | — | 9.521 | 14.081–15.094 |
| 52514418385 | 0.082 | 0.183 | 0.338 | — | 10.271 | 14.152–15.163 |
| 52514422981 | 0.039 | 0.138 | 0.300 | 7.206 | 0.138 | 14.952–15.961 |

In [the secondary reboot with the default inter-pair settings](../../tests/two-pair/runs/gh-52514404840-726rc4/reboot-a-secondary-cables-down/result.json), the first outage ended while the CHR was rebooting. All three cables were back at +5.649 s. The next missing ping on the secondary path was at +5.767 s. That interruption lasted 11.648–11.859 s. The two primary streams kept delivering. In [the same test with strict LACP and a minimum of one link](../../tests/two-pair-strict-min-links-1/runs/gh-52514422981-726rc4/reboot-a-secondary-cables-down/result.json), the longest interruption was 0.208–0.417 s. The improvement in ping delivery did not prevent the early duplicate. See the [earlier repeated settings comparison](2026-12-29-mlag-follow-up.md#secondary-reboot-with-cables-down) for variation between deployments.

## TCP and UDP on each bond member

In all seven [Small layer 3+4 tests](../../tests/small-l34/README.md#streams), the Baseline proved all six ping paths and all twelve TCP and UDP paths. Each transport direction carried matching payload on both named host cables. This verifies which members carried traffic at low rates. It does not measure capacity. With carrier held up, the primary reboot exceeded the TCP limit of 7.3 s. One-way cable loss also interrupted pings and transport traffic through switch2. The same paths passed before both faults.

| Small layer 3+4 test | Evidence | Ping paths | TCP and UDP paths | Test verdict |
| --- | --- | --- | --- | --- |
| baseline | [run 52514428166](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514428166) · [report](../../tests/small-l34/runs/gh-52514428166-726rc4/baseline/report.md) | PASS | PASS | PASS |
| bond-member-loss | [run 52514428166](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514428166) · [report](../../tests/small-l34/runs/gh-52514428166-726rc4/bond-member-loss/report.md) | PASS | PASS | PASS |
| primary-reboot-cables-down | [run 52514432526](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514432526) · [report](../../tests/small-l34/runs/gh-52514432526-726rc4/primary-reboot-cables-down/report.md) | PASS | PASS | PASS |
| primary-reboot | [run 52514432526](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514432526) · [report](../../tests/small-l34/runs/gh-52514432526-726rc4/primary-reboot/report.md) | PASS | PASS | FAIL |
| primary-power-loss | [run 52514436990](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514436990) · [report](../../tests/small-l34/runs/gh-52514436990-726rc4/primary-power-loss/report.md) | PASS | PASS | PASS |
| secondary-reboot | [run 52514436990](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514436990) · [report](../../tests/small-l34/runs/gh-52514436990-726rc4/secondary-reboot/report.md) | PASS | PASS | PASS |
| cable-packet-loss | [run 52514441889](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52514441889) · [report](../../tests/small-l34/runs/gh-52514441889-726rc4/cable-packet-loss/report.md) | PASS | PASS | FAIL |
