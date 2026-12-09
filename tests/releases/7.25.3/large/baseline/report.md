# PASS — baseline

Check forwarding inside each site, and across the DCI in both directions, with all four MLAG pairs connected and the dc1 firewall owning the VRRP address.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | dc1-traffic:bond0 → dc1-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:bond0 → dc2-service:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc1-traffic:vlan390 → dc2-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:vlan390 → dc1-traffic:vlan390 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc1-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Steady traffic | dc2-traffic:vlan390 → 198.18.40.1 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- dc1-traffic:bond0 → dc1-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:bond0 → dc2-service:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → dc2-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → dc1-traffic:vlan390 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc1-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- dc2-traffic:vlan390 → 198.18.40.1 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -3.591 | test | baseline started in lab large-mlag |
| -2.792 | state | lab state before the test, try 1: pass |
| -2.759 | dc1-core1 log | script,info networka baseline start |
| -2.724 | dc1-core2 log | script,info networka baseline start |
| -2.694 | dc1-dist1 log | script,info networka baseline start |
| -2.664 | dc1-dist2 log | script,info networka baseline start |
| -2.635 | dc1-firewall log | script,info networka baseline start |
| -2.588 | dc2-core1 log | script,info networka baseline start |
| -2.550 | dc2-core2 log | script,info networka baseline start |
| -2.503 | dc2-dist1 log | script,info networka baseline start |
| -2.476 | dc2-dist2 log | script,info networka baseline start |
| -2.437 | dc2-firewall log | script,info networka baseline start |
| -2.436 | switch log | marker 'networka baseline start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.275 | state | check before the steps: pass |
| -0.275 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.275 | state | Every switch runs with spanning tree off. pass |
| -0.275 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.275 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.275 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.275 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.070 | capture | started at dc1-service:bond0 |
| -0.070 | capture | started at dc1-traffic:bond0 |
| -0.070 | capture | started at dc1-traffic:vlan390 |
| -0.070 | capture | started at dc2-service:bond0 |
| -0.070 | capture | started at dc2-traffic:bond0 |
| -0.070 | capture | started at dc2-traffic:vlan390 |
| -0.016 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.013 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.009 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.006 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.006 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.005 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.331 | quiet window | clean |
| 4.331 | step | Steady traffic |
| 8.331 | steps | last step ended |
| 11.079 | state | check after the steps: pass |
| 11.079 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 11.079 | state | Every switch runs with spanning tree off. pass |
| 11.079 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 11.079 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 11.079 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 11.079 | state | Both cables of every host are eligible in its LACP bond. pass |
| 11.079 | streams | measurement ended; captures wait for final replies |
| 11.591 | stopped | captures and streams stopped |
| 11.618 | dc1-core1 log | script,info networka baseline end |
| 11.662 | dc1-core2 log | script,info networka baseline end |
| 11.687 | dc1-dist1 log | script,info networka baseline end |
| 11.727 | dc1-dist2 log | script,info networka baseline end |
| 11.767 | dc1-firewall log | script,info networka baseline end |
| 11.794 | dc2-core1 log | script,info networka baseline end |
| 11.819 | dc2-core2 log | script,info networka baseline end |
| 11.857 | dc2-dist1 log | script,info networka baseline end |
| 11.884 | dc2-dist2 log | script,info networka baseline end |
| 11.909 | dc2-firewall log | script,info networka baseline end |
| 11.912 | switch log | marker 'networka baseline end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
