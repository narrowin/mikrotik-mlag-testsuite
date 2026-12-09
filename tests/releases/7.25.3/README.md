# RouterOS 7.25.3 release run

The [release run](../../../docs/tests/README.md#release-runs) of RouterOS 7.25.3 from the stable channel.
These results are kept apart from the main results table, which runs the campaign version.

<!-- results:start -->
![Worst outage per lab and spanning tree configuration on RouterOS 7.25.3, against its limit](results-worst-outage.svg)

Release run of RouterOS 7.25.3 from the stable channel, image `mikrotik/chr:7.25.3@sha256:323d433d275d07993accc319e3fd66eda1143218d761c481cd5d8585d9e31082`, on 2026-12-09 with Networka 0.7.0 (commit 74c1bb90d809), one lab per GitHub-hosted runner, [workflow run](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/48377121104). Each test ran once. Spanning tree off means `protocol-mode=none`. Root placement columns use RSTP, one ping every 100&nbsp;ms per stream.

| Lab | Topology | Spanning tree off | MLAG pair root | Access switch root | Worst outage, Spanning tree off | Worst outage, MLAG pair root | Worst outage, Access switch root |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [Small](../../small/README.md) | One MLAG pair | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 4&nbsp;of&nbsp;5 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 3&nbsp;of&nbsp;4 | not run | 2.50–2.70&nbsp;s of&nbsp;4&nbsp;s, Cable host1 to switch2 back, host1&nbsp;→&nbsp;host2 | 2.81–3.02&nbsp;s of&nbsp;4&nbsp;s, Reboot switch1, host1&nbsp;→&nbsp;host3 | — |
| [Small with MAC-move host](../../small-mac-move/README.md) | One MLAG pair + MAC-move host | ![PASS](../../../docs/diagrams/result-pass.svg "PASS") 11&nbsp;of&nbsp;11 | not run | not run | 3.22–3.43&nbsp;s of&nbsp;4&nbsp;s, LACPDUs blocked, mac-move-host&nbsp;→&nbsp;host1 | — | — |
| [Medium](../../medium/README.md) | One MLAG pair + access switch | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 6&nbsp;of&nbsp;7 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 4&nbsp;of&nbsp;7 | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 0&nbsp;of&nbsp;6 | 0.21–0.42&nbsp;s of&nbsp;0&nbsp;s, switch1 power lost, host1&nbsp;→&nbsp;host2 | 10.92–11.13&nbsp;s of&nbsp;5&nbsp;s, Reboot switch1 with its cables down, host2&nbsp;→&nbsp;host1 | — |
| [Large](../../large/README.md) | Two sites, four MLAG pairs | ![FAIL](../../../docs/diagrams/result-fail.svg "FAIL") 4&nbsp;of&nbsp;6 | not run | not run | 9.78–9.99&nbsp;s of&nbsp;5&nbsp;s, Reboot dc1-dist2, dc1-traffic&nbsp;→&nbsp;198.18.40.1 | — | — |

The values are generated with `nw test summary results.yaml` from the runs that [results.yaml](results.yaml) lists. Outages exceeding their limits are highlighted first; among those, the longest upper bound is shown. With no limit breach, the longest valid outage is shown. Intentional host interruptions within their combined limits are shown separately in each run report and excluded from this comparison; breaches remain eligible and are labelled.
<!-- results:end -->
