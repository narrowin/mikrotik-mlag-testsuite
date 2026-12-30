# Does an MLAG session reset stop a sync storm?

Interrupting the peer link for five seconds did not reliably stop the sync storm. With the default five-second heartbeat, sync traffic returned to baseline in all eight interrupted runs where we observed an MLAG session reset. In the one interrupted run with no observed reset, the storm continued.

## Five-second heartbeat

All 18 runs had a storm immediately before the comparison. The table counts sync frames in the second ten-second observation window after the five-second comparison. This window started after both peers had reconnected in every interrupted run that logged a timeout.

| Peer traffic | Observed reset before this window | Runs | Sync frames in 10 s |
| --- | --- | --- | --- |
| Unchanged | No | 9 | 5,612–13,226 |
| Interrupted | Yes | 8 | 44–48 |
| Interrupted | No | 1 | 7,423 |

The clearest comparison is [52690937972](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690937972). The queues dropped frames in both directions for 5.045 s. Both peers stayed connected at every sample and neither reported a timeout. The storm resumed and the last 30 seconds contained 16,807 sync frames. The 8 runs with a reset recorded 142–144 in the same interval.

In two runs the first timeout occurred during the interruption. In six it occurred after we restored traffic. The first ten seconds of recovery can include the storm, the disconnect and the reconnect. The counts cannot establish the exact instant the storm stopped. Five controls timed out later without intervention.

We controlled the interruption but could not independently control the reset. These results support a link between reset and recovery. They cannot establish that the reset alone stopped the storm.

## One-second heartbeat

With the shorter heartbeat, 16 of 18 runs logged a timeout before the comparison, including all nine interruption runs. Only [52690941218](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690941218) still showed a storm immediately before the interruption. The secondary had received only 1,297 of the intended 1,400 datagrams on the selected port. These runs cannot establish the effect of forcing the first reset during an active storm.

In [52689921119](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52689921119), an earlier timeout and reconnect left 16 frames in the two seconds before interruption, the baseline rate. Both peers timed out again during the interruption. After reconnection there were 46,808 sync frames in the second ten-second window and 139,940 in the final 30 seconds. No frame from the shared source MAC appeared after the burst. A connected session alone is insufficient evidence of recovery.

## What the tests measured

The [Small lab with two independent hosts](../../tests/small-shared-mac-bystanders/README.md#compare-heartbeat-timeouts) used fresh GitHub-hosted CHR deployments with spanning tree off and `mlag-lacp-fallback=yes`. Both hosts using the same MAC stopped sending after the burst through the secondary. We compared [uninterrupted traffic](../../tests/small-shared-mac-bystanders/experiments/heartbeat-control.yaml) with [five seconds of bidirectional packet drops](../../tests/small-shared-mac-bystanders/experiments/heartbeat-interruption.yaml). The peer ports had carrier when checked before, during and after the comparison.

Networka counted EtherType `0x88b5` on both ends of the peer link. The tables use only `switch1:eth1` to avoid counting the exchange twice. Both ends agreed on the before, second and final counts. We checked the shared MAC at all 12 data ports. Both peers reported the requested heartbeat interval. We used the switch log and both peers’ state changes to identify resets. A short change can fall between 500 ms samples, and some reads were unavailable.

All 36 workflows completed and all live verdicts matched replay. The lab tests returned FAIL because the sync rate exceeded the lab limit during the run, including cases that later recovered. The [first revision](https://github.com/narrowin/mikrotik-mlag-testsuite/commit/2c4de0e77cf1d556077e05213ad50b6378eb7feb) had zero-duration transition steps. In 23 of its 24 runs, at least one transition lacked ping samples. Its sync counts and session logs remained usable. The [revised tests](https://github.com/narrowin/mikrotik-mlag-testsuite/commit/a94c796c7865704d5930209b72a8ba6da8b88969) allow 0.5 s per transition and retain the five-second comparison. All 12 revised runs had ping samples in both transitions.

The revised tests start the recovery windows about half a second later. In both revisions, every five-second heartbeat run that reset before the second window showed baseline traffic in that window. We combined the sync counts and session observations across revisions. We used only the revised tests to compare pings.

With the five-second heartbeat, the three revised interruption runs lost 1–3 pings each between the independent hosts during the comparison and follow-up. Two controls also lost pings around later spontaneous resets. We do not recommend interrupting the peer link as a remedy.

## Run evidence

Each link opens the GitHub run with the lab artifact containing `report.md` and `result.json`. The first six rows of each group used the first revision. The last three used the revised tests. All runs used [Networka e0a84822](https://github.com/narrowin/networka/commit/e0a848222eb0a085a00a7c0ea967e029d6834e5a) and `mikrotik/chr:7.26rc4@sha256:22a9e62ca5c48de917b4a04aea64877d5c46ad245ecd692c5dc3aebcf34b1436`.

“Before” counts the last two seconds before the comparison. “Early” marks a heartbeat timeout before it started. “Back” gives the first time in seconds from comparison start when both peers had been observed connected again following a timeout during or after the comparison. A dash means no such reset was observed. “Burst” checks that the original traffic used the intended member and arrived as specified.

### 5 s heartbeat, control

| Run | Burst | Before | Early | Back (s) | First 10 s | Next 10 s | Final 30 s |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [52689914997](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52689914997) | Pass | 1967 | No | — | 9840 | 9632 | 29478 |
| [52689972450](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52689972450) | Pass | 1972 | No | — | 9834 | 9874 | 28429 |
| [52689984897](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52689984897) | Pass | 2306 | No | 124.20 | 11670 | 11723 | 27723 |
| [52690947546](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690947546) | Pass | 2089 | No | 99.27 | 10360 | 10346 | 2221 |
| [52690961224](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690961224) | Pass | 3278 | No | 44.42 | 12260 | 9984 | 136 |
| [52690972836](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690972836) | Pass | 1120 | No | — | 5603 | 5612 | 16815 |
| [52691063352](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52691063352) | Pass | 1890 | No | — | 9465 | 8146 | 16798 |
| [52691080865](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52691080865) | Pass | 1878 | No | 124.69 | 9468 | 9495 | 23276 |
| [52691096714](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52691096714) | Pass | 3382 | No | 49.73 | 13785 | 13226 | 144 |

### 5 s heartbeat, interrupted

| Run | Burst | Before | Early | Back (s) | First 10 s | Next 10 s | Final 30 s |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [52689917989](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52689917989) | Pass | 1522 | No | 14.25 | 5687 | 44 | 142 |
| [52689969148](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52689969148) | Pass | 1120 | No | 10.25 | 2823 | 46 | 144 |
| [52689981778](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52689981778) | Pass | 1877 | No | 8.16 | 1496 | 48 | 144 |
| [52690937972](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690937972) | Pass | 1603 | No | — | 8682 | 7423 | 16807 |
| [52690951076](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690951076) | Pass | 2922 | No | 8.08 | 1581 | 46 | 144 |
| [52690964223](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690964223) | Pass | 3325 | No | 8.72 | 3780 | 48 | 144 |
| [52691067583](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52691067583) | Pass | 2069 | No | 7.17 | 67 | 46 | 142 |
| [52691084545](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52691084545) | Pass | 2510 | No | 8.77 | 2842 | 48 | 144 |
| [52691101017](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52691101017) | Pass | 1976 | No | 7.08 | 63 | 48 | 144 |

### 1 s heartbeat, interrupted

| Run | Burst | Before | Early | Back (s) | First 10 s | Next 10 s | Final 30 s |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [52689921119](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52689921119) | Pass | 16 | Yes | 6.49 | 47844 | 46808 | 139940 |
| [52689965303](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52689965303) | Fail | 16 | Yes | 5.80 | 96 | 80 | 240 |
| [52689978664](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52689978664) | Fail | 16 | Yes | 6.16 | 93 | 80 | 230 |
| [52690941218](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690941218) | Fail | 1114 | Yes | 6.03 | 99 | 80 | 230 |
| [52690954110](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690954110) | Fail | 16 | Yes | 6.14 | 96 | 80 | 240 |
| [52690967108](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690967108) | Fail | 16 | Yes | 6.13 | 98 | 80 | 240 |
| [52691071661](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52691071661) | Pass | 16 | Yes | 6.52 | 98 | 80 | 238 |
| [52691088333](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52691088333) | Fail | 16 | Yes | 5.66 | 78 | 78 | 240 |
| [52691104926](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52691104926) | Pass | 16 | Yes | 5.82 | 76 | 80 | 238 |

### 1 s heartbeat, control

| Run | Burst | Before | Early | Back (s) | First 10 s | Next 10 s | Final 30 s |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [52689924472](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52689924472) | Pass | 9328 | Yes | 61.04 | 46647 | 46813 | 240 |
| [52689961918](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52689961918) | Fail | 12 | Yes | — | 80 | 80 | 240 |
| [52689975440](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52689975440) | Pass | 1120 | No | — | 5600 | 5630 | 16812 |
| [52690944366](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690944366) | Fail | 16 | Yes | — | 80 | 80 | 240 |
| [52690957504](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690957504) | Pass | 16 | No | — | 80 | 84 | 240 |
| [52690969909](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52690969909) | Fail | 16 | Yes | — | 80 | 80 | 238 |
| [52691076406](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52691076406) | Fail | 16 | Yes | — | 80 | 88 | 246 |
| [52691092600](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52691092600) | Fail | 16 | Yes | — | 80 | 80 | 240 |
| [52691108914](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52691108914) | Pass | 16 | Yes | — | 80 | 80 | 240 |
