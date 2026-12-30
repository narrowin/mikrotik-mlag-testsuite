# MLAG recovery and duplicate MAC measurements on 29 December 2026

The two-pair lab lost traffic again when the rebooting switch's cables came back. A separate test kept carrier up and lost traffic for almost the entire time that one inter-pair bond member dropped frames. In Small, sending from one MAC on two MLAG bonds could keep the peer link busy long after the second sender stopped.

The 22 GitHub runs linked below produced 36 test results. The generated verdicts were 14 PASS and 22 FAIL, including the continuous duplicate MAC control. Two initial Small results include a step with invalid sender cadence. They had already proved loss over the limit. The final measurements with permanent neighbour entries resolve the timing gap.

The [GitHub calibrations](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/workflows/lab-calibration.yml) used RouterOS 7.26rc4 on CHR, [the pinned image](https://github.com/narrowin/mikrotik-mlag-testsuite/blob/7a02ed5d/tests/shared/chr-image), Networka 0.10.1 and `mlag-lacp-fallback=no`. The two-pair and Small labs ran with spanning tree off. Each test link opens its generated report. The saved inputs, switch log and `result.json` are beside it. Each replay reproduced its report and result. A test can fail on the measured behaviour even when the calibration job succeeds.

The first reboot and Medium runs used [261bae51](https://github.com/narrowin/mikrotik-mlag-testsuite/commit/261bae51). The first silent member runs used [a563bf9b](https://github.com/narrowin/mikrotik-mlag-testsuite/commit/a563bf9b). The burst tests, both cable-down repeats and the first isolated Small repeat used [741bb59a](https://github.com/narrowin/mikrotik-mlag-testsuite/commit/741bb59a). The final Small runs used [7a02ed5d](https://github.com/narrowin/mikrotik-mlag-testsuite/commit/7a02ed5d).

## Pair A reboots

The first interruption was short when the data cables went down at guest reset. A second interruption started just after the ports returned. In [the secondary reboot](../../tests/two-pair/runs/gh-52499267201-726rc4/reboot-a-secondary-cables-down/report.md), the first interruption lasted 0.109–0.312 s. All three cables were up by +7.936 s. At +8.046 s the secondary path lost traffic again for 9.464–9.676 s. The returning switch answered a new uptime query by +12.981 s. The surviving peer first reported connected at +15.339 s. Both streams through the primaries kept delivering.

Times here are relative to the reboot command in the report timeline. The state watch samples once a second. The first connected sample, the uptime reply and the cable transitions each measure different events. None identifies an exact RouterOS timer. The outage columns give the longest interruption on each path. The last column counts broadcast and unknown unicast probes seen back at the sender. It cannot establish duplicate delivery at the receiver.

| GitHub run | Two-pair test | Verdict | Cables up by | Survivor connected | Host1 to host2 | Host2 to host1 | Via secondaries | Returns B / U |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| [52499251169](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499251169) | [reboot-a-primary](../../tests/two-pair/runs/gh-52499251169-726rc4/reboot-a-primary/report.md) | FAIL | Held up | +17.051 s | 19.240–19.448 s | 19.239–19.448 s | 2.911–3.119 s | 1 / 1 |
| [52499256502](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499256502) | [reboot-a-secondary](../../tests/two-pair/runs/gh-52499256502-726rc4/reboot-a-secondary/report.md) | FAIL | Held up | +15.339 s | 0 s | 0 s | 8.321–8.528 s | 16 / 16 |
| [52499261980](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499261980) | [reboot-a-primary-cables-down](../../tests/two-pair/runs/gh-52499261980-726rc4/reboot-a-primary-cables-down/report.md) | FAIL | +6.367 s | +15.373 s | 10.921–11.128 s | 10.920–11.128 s | 0 s | 1 / 1 |
| [52499267201](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499267201) | [reboot-a-secondary-cables-down](../../tests/two-pair/runs/gh-52499267201-726rc4/reboot-a-secondary-cables-down/report.md) | FAIL | +7.936 s | +15.339 s | 0 s | 0 s | 9.464–9.676 s | 2 / 2 |
| [52500195201](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52500195201) | [reboot-a-primary-cables-down](../../tests/two-pair/runs/gh-52500195201-726rc4/reboot-a-primary-cables-down/report.md) | FAIL | +4.755 s | +15.487 s | 12.688–12.897 s | 12.688–12.895 s | 0 s | 1 / 1 |
| [52500200429](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52500200429) | [reboot-a-secondary-cables-down](../../tests/two-pair/runs/gh-52500200429-726rc4/reboot-a-secondary-cables-down/report.md) | FAIL | +7.262 s | +16.035 s | 0 s | 0 s | 9.984–10.191 s | 1 / 1 |

## Medium reboots

The MLAG summary agreed with the two peers' final samples in each report. All ended connected. The access switch still contributed to the lab state, path and log checks. Its missing MLAG state no longer changes the answer.

In Medium with spanning tree off, the primary reboot with carrier held caused a 6.032–6.241 s interruption on the path through switch1. With cables down, the same path lost 0.105–0.311 s and all three cables came back by +5.478 s. This lab kept forwarding during most of the reboot. Its secondary reboot failed the flood check even though the outages met their limits.

| GitHub run | Spanning tree | Medium test | Verdict | Longest outage | Final peer states |
| --- | --- | --- | --- | --- | --- |
| [52499271974](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499271974) | Off | [access-switch-reboot](../../tests/medium/runs/gh-52499271974-726rc4/access-switch-reboot/report.md) | PASS | 13.936–14.145 s | Both connected |
| [52499271974](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499271974) | Off | [primary-reboot](../../tests/medium/runs/gh-52499271974-726rc4/primary-reboot/report.md) | FAIL | 6.032–6.241 s | Both connected |
| [52499271974](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499271974) | Off | [primary-reboot-cables-down](../../tests/medium/runs/gh-52499271974-726rc4/primary-reboot-cables-down/report.md) | PASS | 0.104–0.312 s | Both connected |
| [52499271974](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499271974) | Off | [secondary-reboot](../../tests/medium/runs/gh-52499271974-726rc4/secondary-reboot/report.md) | FAIL | 2.705–2.913 s | Both connected |
| [52499277118](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499277118) | MLAG pair root | [access-switch-reboot](../../tests/medium-rstp/runs/gh-52499277118-726rc4/access-switch-reboot/report.md) | PASS | 16.332–16.536 s | Both connected |
| [52499277118](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499277118) | MLAG pair root | [primary-reboot](../../tests/medium-rstp/runs/gh-52499277118-726rc4/primary-reboot/report.md) | FAIL | 5.408–5.616 s | Both connected |
| [52499277118](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499277118) | MLAG pair root | [primary-reboot-cables-down](../../tests/medium-rstp/runs/gh-52499277118-726rc4/primary-reboot-cables-down/report.md) | PASS | 0.728–0.936 s | Both connected |
| [52499277118](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499277118) | MLAG pair root | [secondary-reboot](../../tests/medium-rstp/runs/gh-52499277118-726rc4/secondary-reboot/report.md) | PASS | 2.912–3.121 s | Both connected |
| [52499281684](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499281684) | Access switch root | [access-switch-reboot](../../tests/medium-rstp-access-root/runs/gh-52499281684-726rc4/access-switch-reboot/report.md) | PASS | 14.664–14.872 s | Both connected |
| [52499281684](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499281684) | Access switch root | [primary-reboot](../../tests/medium-rstp-access-root/runs/gh-52499281684-726rc4/primary-reboot/report.md) | FAIL | 8.736–8.944 s | Both connected |
| [52499281684](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499281684) | Access switch root | [secondary-reboot](../../tests/medium-rstp-access-root/runs/gh-52499281684-726rc4/secondary-reboot/report.md) | PASS | 3.016–3.225 s | Both connected |

## Silent bond members

The two-pair tests kept carrier up at both ends and verified the surviving member and both MLAG pairs. With frames suppressed from switch-a1 to switch-b1, the host1 to host2 stream stopped for 25.064–25.271 s against a 4 s limit. Dropping frames in both directions gave 25.064–25.273 s. The stream through the secondaries lost no ping. The impairment counters recorded drops at the intended ends. After clearing, the original paths recovered and the lab state passed.

In Small the first switch-to-host run established at least 20.384 s of loss before the ping sender paused. Its clearing step has no valid outage estimate. The isolated repeat also lost sender cadence. Both final path checks passed.

In the final loss measurements, runs 52501255089 and 52501259420, host1 and host2 used permanent neighbour entries so they could send without waiting for ARP. Both directions then had a continuous measurement. The 25 s impairment towards host1 produced 37.336–37.544 s of loss. The reverse impairment produced 38.896–39.104 s. The three other streams kept delivering. In each direction a single interruption crossed the step boundary, so the same outage appears in both columns. Do not add them.

| GitHub run | Lab | Test | Verdict | Host1 to host2 during loss | During clearing |
| --- | --- | --- | --- | --- | --- |
| [52499344421](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499344421) | Small | [cable-packet-loss](../../tests/small/runs/gh-52499344421-726rc4/cable-packet-loss/report.md) | FAIL | 36.088–40.311 s | ≥36.088 s |
| [52499344421](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499344421) | Small | [cable-packet-loss-towards-host](../../tests/small/runs/gh-52499344421-726rc4/cable-packet-loss-towards-host/report.md) | FAIL | ≥20.384 s | Unverified |
| [52499348958](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499348958) | Two-pair | [inter-pair-member-one-way-loss](../../tests/two-pair/runs/gh-52499348958-726rc4/inter-pair-member-one-way-loss/report.md) | FAIL | 25.064–25.271 s | 0 s |
| [52499348958](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499348958) | Two-pair | [inter-pair-member-two-way-loss](../../tests/two-pair/runs/gh-52499348958-726rc4/inter-pair-member-two-way-loss/report.md) | FAIL | 25.064–25.273 s | 0 s |
| [52500265580](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52500265580) | Small | [cable-packet-loss-towards-host](../../tests/small/runs/gh-52500265580-726rc4/cable-packet-loss-towards-host/report.md) | FAIL | ≥17.366 s | Unverified |
| [52501255089](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52501255089) | Small | [cable-packet-loss-towards-host](../../tests/small/runs/gh-52501255089-726rc4/cable-packet-loss-towards-host/report.md) | FAIL | 37.336–37.544 s | 37.336–37.544 s |
| [52501259420](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52501259420) | Small | [cable-packet-loss](../../tests/small/runs/gh-52501259420-726rc4/cable-packet-loss/report.md) | FAIL | 38.896–39.104 s | 38.896–39.104 s |

The other Small tests passed with the same permanent neighbour entries in [run 52501264822](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52501264822). See the reports for [bond-member-loss](../../tests/small/runs/gh-52501264822-726rc4/bond-member-loss/report.md), [cable-delay](../../tests/small/runs/gh-52501264822-726rc4/cable-delay/report.md), [switch-reboot](../../tests/small/runs/gh-52501264822-726rc4/switch-reboot/report.md), and [switch-reboot-cables-down](../../tests/small/runs/gh-52501264822-726rc4/switch-reboot-cables-down/report.md).

## Duplicate MAC bursts

Each [burst test](../../tests/small-shared-mac/README.md#burst-duration-and-ingress) ran once on a fresh deployment. Host1's baseline path matched the intended peer. The expected switch port received every numbered datagram from host2 and host3 received each once. The short and long bursts lasted about 1 s and 14 s. The peak is the highest count of sync frames at either peer port in any 10 s against a limit of 300. The last column counts all packets transmitted on `ether2` by switch1 and switch2 during the final 30 s.

| GitHub run | Small with one MAC on two bonds | Verdict | Host2 ingress | Datagrams | Peak sync frames | Late packets |
| --- | --- | --- | --- | --- | --- | --- |
| [52499568039](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499568039) | [duplicate-burst-primary-short](../../tests/small-shared-mac/runs/gh-52499568039-726rc4/duplicate-burst-primary-short/report.md) | FAIL | switch1:eth3 | 96 | 19,181 | 75 / 75 |
| [52499573010](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499573010) | [duplicate-burst-primary-long](../../tests/small-shared-mac/runs/gh-52499573010-726rc4/duplicate-burst-primary-long/report.md) | FAIL | switch1:eth3 | 1,400 | 18,709 | 74 / 74 |
| [52499577538](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499577538) | [duplicate-burst-secondary-short](../../tests/small-shared-mac/runs/gh-52499577538-726rc4/duplicate-burst-secondary-short/report.md) | PASS | switch2:eth3 | 96 | 128 | 72 / 72 |
| [52499582187](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499582187) | [duplicate-burst-secondary-long](../../tests/small-shared-mac/runs/gh-52499582187-726rc4/duplicate-burst-secondary-long/report.md) | FAIL | switch2:eth3 | 1,400 | 15,324 | 12,815 / 12,810 |
| [52499586471](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499586471) | [duplicate-burst-split-short](../../tests/small-shared-mac/runs/gh-52499586471-726rc4/duplicate-burst-split-short/report.md) | PASS | switch2:eth3 | 96 | 120 | 70 / 70 |
| [52499590511](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499590511) | [duplicate-burst-split-long](../../tests/small-shared-mac/runs/gh-52499590511-726rc4/duplicate-burst-split-long/report.md) | FAIL | switch2:eth3 | 1,400 | 792 | 71 / 71 |

The long burst on the secondary had a high peak and heavy traffic still crossed the peer link 130–160 s after the burst. Host1 lost 141 pings in that last step. Both primary runs logged a remote heartbeat timeout and peer link down before their quiet final windows. The logs do not establish why activity fell.

The split long burst exceeded the frame limit, yet host1 lost no ping and the final counters were low. A peak during repeated MAC moves alone cannot establish a lasting storm. A single run per placement cannot estimate how often a storm starts or predict switch hardware behaviour.

The two original controls ran on separate deployments in [run 52499594800](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52499594800). [duplicate-burst](../../tests/small-shared-mac/runs/gh-52499594800-726rc4/duplicate-burst/report.md) passed with a peak of 118. [shared-mac](../../tests/small-shared-mac/runs/gh-52499594800-726rc4/shared-mac/report.md) failed in the quiet window with a peak of 10,401.
