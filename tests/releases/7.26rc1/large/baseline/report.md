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
| -8.739 | test | baseline started in lab large-mlag |
| -7.964 | state | lab state before the test, try 1: fail |
| -2.719 | state | lab state before the test, try 2: pass |
| -2.692 | dc1-core1 log | script,info networka baseline start |
| -2.662 | dc1-core2 log | script,info networka baseline start |
| -2.631 | dc1-dist1 log | script,info networka baseline start |
| -2.587 | dc1-dist2 log | script,info networka baseline start |
| -2.561 | dc1-firewall log | script,info networka baseline start |
| -2.529 | dc2-core1 log | script,info networka baseline start |
| -2.488 | dc2-core2 log | script,info networka baseline start |
| -2.453 | dc2-dist1 log | script,info networka baseline start |
| -2.429 | dc2-dist2 log | script,info networka baseline start |
| -2.397 | dc2-firewall log | script,info networka baseline start |
| -2.392 | switch log | marker 'networka baseline start' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
| -0.227 | state | check before the steps: pass |
| -0.227 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| -0.227 | state | Every switch runs with spanning tree off. pass |
| -0.227 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| -0.227 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| -0.227 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| -0.227 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.072 | capture | started at dc1-service:bond0 |
| -0.072 | capture | started at dc1-traffic:bond0 |
| -0.071 | capture | started at dc1-traffic:vlan390 |
| -0.071 | capture | started at dc2-service:bond0 |
| -0.071 | capture | started at dc2-traffic:bond0 |
| -0.071 | capture | started at dc2-traffic:vlan390 |
| -0.017 | dc1-traffic-to-dc1-service | started from dc1-traffic:bond0 to dc1-service:bond0 at 10.110.0.17 |
| -0.013 | dc2-traffic-to-dc2-service | started from dc2-traffic:bond0 to dc2-service:bond0 at 10.120.0.27 |
| -0.010 | dc1-to-dc2-over-dci | started from dc1-traffic:vlan390 to dc2-traffic:vlan390 at 198.18.40.26 |
| -0.007 | dc2-to-dc1-over-dci | started from dc2-traffic:vlan390 to dc1-traffic:vlan390 at 198.18.40.16 |
| -0.006 | dc1-traffic-to-vrrp | started from dc1-traffic:vlan390 to 198.18.40.1 |
| -0.006 | dc2-traffic-to-vrrp | started from dc2-traffic:vlan390 to 198.18.40.1 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.397 | quiet window | clean |
| 4.397 | step | Steady traffic |
| 8.397 | steps | last step ended |
| 11.149 | state | check after the steps: pass |
| 11.149 | state | All four MLAG pairs are connected with peer 1 as MLAG primary. pass |
| 11.149 | state | Every switch runs with spanning tree off. pass |
| 11.149 | state | Both members of the DCI and of each distribution-to-core trunk are in use. pass |
| 11.149 | state | Both cables of each firewall are in use in its LACP bond to the local cores. pass |
| 11.149 | state | The dc1 firewall owns the VRRP address and the dc2 firewall is backup. pass |
| 11.149 | state | Both cables of every host are eligible in its LACP bond. pass |
| 11.149 | streams | measurement ended; captures wait for final replies |
| 11.664 | stopped | captures and streams stopped |
| 11.684 | dc1-core1 log | script,info networka baseline end |
| 11.708 | dc1-core2 log | script,info networka baseline end |
| 11.730 | dc1-dist1 log | script,info networka baseline end |
| 11.756 | dc1-dist2 log | script,info networka baseline end |
| 11.787 | dc1-firewall log | script,info networka baseline end |
| 11.812 | dc2-core1 log | script,info networka baseline end |
| 11.838 | dc2-core2 log | script,info networka baseline end |
| 11.879 | dc2-dist1 log | script,info networka baseline end |
| 11.921 | dc2-dist2 log | script,info networka baseline end |
| 11.964 | dc2-firewall log | script,info networka baseline end |
| 11.970 | switch log | marker 'networka baseline end' written on dc1-core1, dc1-core2, dc1-dist1, dc1-dist2, dc1-firewall, dc2-core1, dc2-core2, dc2-dist1, dc2-dist2, dc2-firewall |
