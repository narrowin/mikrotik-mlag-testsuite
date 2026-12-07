# RouterOS 7.26rc1 release run

The [release run](../../../docs/tests/README.md#release-runs) of RouterOS 7.26rc1 from the testing channel.
These results are kept apart from the main results table, which runs the campaign version.

<!-- results:start -->
![Worst outage per lab and spanning tree configuration on RouterOS 7.26rc1, against its limit](results-worst-outage.svg)

Release run of RouterOS 7.26rc1 from the testing channel, image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, on 2026-12-07 with Networka 0.5.2 (commit ecc1b9d3d3d0), one lab per GitHub-hosted runner, [workflow run](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/47877571821). Each test ran once. Spanning tree off means `protocol-mode=none`. Root placement columns use RSTP, one ping every 100&nbsp;ms per stream.

| Lab | Topology | Spanning tree off | MLAG pair root | Access switch root | Worst outage, Spanning tree off | Worst outage, MLAG pair root | Worst outage, Access switch root |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [Small](../../small/README.md) | One MLAG pair | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 3&nbsp;of&nbsp;4 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 3&nbsp;of&nbsp;4 | not run | 2.50–2.70&nbsp;s of&nbsp;4&nbsp;s, Cable host1 to switch2 back, host1&nbsp;→&nbsp;host2 | 28.08–39.75&nbsp;s of&nbsp;4&nbsp;s, One-way cable loss, host1&nbsp;→&nbsp;host2 | — |
| [Small strict](../../small-strict/README.md) | One MLAG pair + `lacp-strict` | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 2&nbsp;of&nbsp;4, 1&nbsp;error | not run | not run | 5.49–5.70&nbsp;s of&nbsp;4&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host2 | — | — |
| [Small with MAC-move host](../../small-mac-move/README.md) | One MLAG pair + MAC-move host | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 9&nbsp;of&nbsp;11 | not run | not run | 13.85–14.06&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host2 | — | — |
| [Small bonded peer link](../../small-bonded-peer-link/README.md) | One MLAG pair, two peer link members | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;1 | not run | not run | 5.51–5.72&nbsp;s of&nbsp;5&nbsp;s, Reboot the primary with one peer bond member down, mac-move-host&nbsp;→&nbsp;host1 | — | — |
| [Medium](../../medium/README.md) | One MLAG pair + access switch | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 4&nbsp;of&nbsp;6 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 3&nbsp;of&nbsp;6 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;6 | 6.45–6.66&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host2 | 10.19–10.40&nbsp;s of&nbsp;5&nbsp;s, switch1 power lost, host1&nbsp;→&nbsp;host2 | — |
| [Two-pair](../../two-pair/README.md) | Two MLAG pairs | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 6&nbsp;of&nbsp;10 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 3&nbsp;of&nbsp;6 | not run | 19.86–20.07&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-a1, host1&nbsp;→&nbsp;host2 | 19.01–19.22&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-b1, host1&nbsp;→&nbsp;host2 | — |
| [Two-pair strict](../../two-pair-strict/README.md) | Two MLAG pairs + `lacp-strict` | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 6&nbsp;of&nbsp;10 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 4&nbsp;of&nbsp;10 | not run | 14.77–14.98&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-a1, host1&nbsp;→&nbsp;host2 | 20.68–20.89&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-b1, host1&nbsp;→&nbsp;host2 | — |
| [Two-pair strict, min-links=1](../../two-pair-strict-min-links-1/README.md) | Two MLAG pairs, `lacp-strict=yes min-links=1` | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 6&nbsp;of&nbsp;8 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 4&nbsp;of&nbsp;10 | not run | 6.24–6.45&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-a1, host1&nbsp;→&nbsp;host2 | 26.24–26.44&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-a1, host2&nbsp;→&nbsp;host1 | — |
| [Large](../../large/README.md) | Two sites, four MLAG pairs | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 4&nbsp;of&nbsp;6 | not run | not run | 10.19–10.40&nbsp;s of&nbsp;5&nbsp;s, Reboot dc1-dist1, dc1-traffic&nbsp;→&nbsp;198.18.40.1 | — | — |

The values are generated with `nw test summary results.yaml` from the runs that [results.yaml](results.yaml) lists. Outages exceeding their limits are highlighted first; among those, the longest upper bound is shown. With no limit breach, the longest valid outage is shown. Intentional host interruptions within their combined limits are shown separately in each run report and excluded from this comparison; breaches remain eligible and are labelled.
<!-- results:end -->
