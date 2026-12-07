# RouterOS 7.26rc1 release run

The [release run](../../../docs/tests/README.md#release-runs) of RouterOS 7.26rc1 from the testing channel.
These results are kept apart from the main results table, which runs the campaign version.

<!-- results:start -->
![Worst outage per lab and spanning tree configuration on RouterOS 7.26rc1, against its limit](results-worst-outage.svg)

Release run of RouterOS 7.26rc1 from the testing channel, image `mikrotik/chr:7.26rc1@sha256:da10427ef8035dca706278edf92b9b19402a99d0b7c7e8c4a0633b892b2700bb`, on 2026-12-07 with Networka 0.5.2 (commit ecc1b9d3d3d0), one lab per GitHub-hosted runner, [workflow run](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/47918152609). Each test ran once. Spanning tree off means `protocol-mode=none`. Root placement columns use RSTP, one ping every 100&nbsp;ms per stream.

| Lab | Topology | Spanning tree off | MLAG pair root | Access switch root | Worst outage, Spanning tree off | Worst outage, MLAG pair root | Worst outage, Access switch root |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [Small](../../small/README.md) | One MLAG pair | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 2&nbsp;of&nbsp;4 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 2&nbsp;of&nbsp;4 | not run | 13.74–13.94&nbsp;s of&nbsp;4&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host2 | 13.96–14.17&nbsp;s of&nbsp;4&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host2 | — |
| [Small strict](../../small-strict/README.md) | One MLAG pair + `lacp-strict` | ![PASS](../../../docs/diagrams/result-pass.svg "PASS") 4&nbsp;of&nbsp;4 | not run | not run | 2.81–3.02&nbsp;s of&nbsp;4&nbsp;s, One-way cable loss, host1&nbsp;→&nbsp;host2 | — | — |
| [Small with MAC-move host](../../small-mac-move/README.md) | One MLAG pair + MAC-move host | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 9&nbsp;of&nbsp;11 | not run | not run | 5.91–6.12&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host2 | — | — |
| [Small bonded peer link](../../small-bonded-peer-link/README.md) | One MLAG pair, two peer link members | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;1 | not run | not run | 15.17–15.38&nbsp;s of&nbsp;5&nbsp;s, Reboot the primary with one peer bond member down, host1&nbsp;→&nbsp;host2 | — | — |
| [Medium](../../medium/README.md) | One MLAG pair + access switch | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 4&nbsp;of&nbsp;6 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 3&nbsp;of&nbsp;6 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;6 | 6.55–6.76&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host2 | 9.67–9.88&nbsp;s of&nbsp;5&nbsp;s, switch1 power lost, host2&nbsp;→&nbsp;host1 | — |
| [Two-pair](../../two-pair/README.md) | Two MLAG pairs | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 6&nbsp;of&nbsp;10 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 2&nbsp;of&nbsp;6 | not run | 13.96–14.17&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-a1, host2&nbsp;→&nbsp;host1 | 18.30–18.51&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-b1, host2&nbsp;→&nbsp;host1 | — |
| [Two-pair strict](../../two-pair-strict/README.md) | Two MLAG pairs + `lacp-strict` | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 6&nbsp;of&nbsp;10 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 5&nbsp;of&nbsp;10 | not run | 18.30–18.51&nbsp;s of&nbsp;5&nbsp;s, switch-b1 power restored, host2&nbsp;→&nbsp;host1 | 20.38–20.59&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-a1, host1&nbsp;→&nbsp;host2 | — |
| [Two-pair strict, min-links=1](../../two-pair-strict-min-links-1/README.md) | Two MLAG pairs, `lacp-strict=yes min-links=1` | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 6&nbsp;of&nbsp;8 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 5&nbsp;of&nbsp;10, 1&nbsp;error | not run | 6.24–6.45&nbsp;s of&nbsp;5&nbsp;s, Reboot switch-a1, host1&nbsp;→&nbsp;host2 | 17.26–17.47&nbsp;s of&nbsp;5&nbsp;s, switch-a1 power restored, host1&nbsp;→&nbsp;host2 | — |
| [Large](../../large/README.md) | Two sites, four MLAG pairs | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 4&nbsp;of&nbsp;6 | not run | not run | 14.36–14.56&nbsp;s of&nbsp;5&nbsp;s, Reboot dc1-dist1, dc2-traffic&nbsp;→&nbsp;dc1-traffic | — | — |

The values are generated with `nw test summary results.yaml` from the runs that [results.yaml](results.yaml) lists. Outages exceeding their limits are highlighted first; among those, the longest upper bound is shown. With no limit breach, the longest valid outage is shown. Intentional host interruptions within their combined limits are shown separately in each run report and excluded from this comparison; breaches remain eligible and are labelled.
<!-- results:end -->
