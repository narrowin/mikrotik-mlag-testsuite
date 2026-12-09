# RouterOS 7.24.8 release run

The [release run](../../../docs/tests/README.md#release-runs) of RouterOS 7.24.8 from the long-term channel.
These results are kept apart from the main results table, which runs the campaign version.

<!-- results:start -->
![Worst outage per lab and spanning tree configuration on RouterOS 7.24.8, against its limit](results-worst-outage.svg)

Release run of RouterOS 7.24.8 from the long-term channel, image `mikrotik/chr:7.24.8@sha256:9f69d5f79b2eed6002987432b5360270d6a74299aba3e541b2865c83febb6b26`, on 2026-12-09 with Networka 0.7.0 (commit 74c1bb90d809), one lab per GitHub-hosted runner, [workflow run](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48377127637). Each test ran once. Spanning tree off means `protocol-mode=none`. Root placement columns use RSTP, one ping every 100&nbsp;ms per stream.

| Lab | Topology | Spanning tree off | MLAG pair root | Access switch root | Worst outage, Spanning tree off | Worst outage, MLAG pair root | Worst outage, Access switch root |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [Small](../../small/README.md) | One MLAG pair | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 2&nbsp;of&nbsp;5 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 2&nbsp;of&nbsp;4 | not run | 4.47–6.77&nbsp;s of&nbsp;4&nbsp;s, Reboot switch1 with its cables down, host1&nbsp;→&nbsp;host3 | 31.72–39.14&nbsp;s of&nbsp;4&nbsp;s, One-way cable loss, host1&nbsp;→&nbsp;host2 | — |
| [Medium](../../medium/README.md) | One MLAG pair + access switch | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 2&nbsp;of&nbsp;7, 1&nbsp;error | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 1&nbsp;of&nbsp;7, 1&nbsp;error | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;6 | 2.39–2.60&nbsp;s of&nbsp;4&nbsp;s, Primary access uplink cable reconnected, host2&nbsp;→&nbsp;host1 | 13.73–16.92&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1 with its cables down, host1&nbsp;→&nbsp;host2 | — |
| [Large](../../large/README.md) | Two sites, four MLAG pairs | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 1&nbsp;of&nbsp;6, 1&nbsp;error | not run | not run | 0.00–0.00&nbsp;s of&nbsp;0&nbsp;s, Steady traffic, dc1-traffic&nbsp;→&nbsp;dc1-service | — | — |

The values are generated with `nw test summary results.yaml` from the runs that [results.yaml](results.yaml) lists. Outages exceeding their limits are highlighted first; among those, the longest upper bound is shown. With no limit breach, the longest valid outage is shown. Intentional host interruptions within their combined limits are shown separately in each run report and excluded from this comparison; breaches remain eligible and are labelled.
<!-- results:end -->
