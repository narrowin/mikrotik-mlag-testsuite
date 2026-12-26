# PASS — lacp-timeout

Suppress only the LACPDUs from host1 to switch1 while the cable keeps carrier.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| LACPDUs blocked | host1:bond0 → mac-move-host:bond0 | 4 s | 31 at one ping every 100 ms | 3.11995 to 3.32808 s | pass |
| LACPDUs blocked | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host1:bond0 | 4 s | 31 at one ping every 100 ms | 3.12001 to 3.32801 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | host1:bond0 → host2:bond0 | 4 s | 31 at one ping every 100 ms | 3.11902 to 3.32802 s | pass |
| LACPDUs resumed | host1:bond0 → mac-move-host:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | mac-move-host:bond0 → host1:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | host1:bond0 → host2:bond0 | 3 s | 0 at one ping every 100 ms | 0 s | pass |
| LACP recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACP recovery | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACP recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACP recovery | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACP recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**LACPDUs blocked state** · pass
- The switch carrier stays up while the member stops collecting and distributing. · pass

**LACPDUs resumed state** · pass
- The switch member is synchronized, collecting and distributing again. · pass

**quiet window** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 112 frames (56 from 52:54:00:94:99:01, 56 from 52:54:00:a3:ea:01), most in 10 s: 52, from 13.5162 s (LACPDUs resumed), most in 1 s: 12 · pass.
- switch2:eth1 · 112 frames (56 from 52:54:00:94:99:01, 56 from 52:54:00:a3:ea:01), most in 10 s: 52, from 13.5162 s (LACPDUs resumed), most in 1 s: 12 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.395953 to 25.0811 s | must\_not ether3 link down | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.982 | test | lacp-timeout started in lab small-mlag-mac-move |
| -0.421 | state | lab state before the test, try 1: pass |
| -0.396 | switch1 log | script,info networka lacp-timeout start |
| -0.364 | switch2 log | script,info networka lacp-timeout start |
| -0.360 | switch log | marker 'networka lacp-timeout start' written on switch1, switch2 |
| -0.124 | state | check before the steps: pass |
| -0.124 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.124 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.069 | capture | started at host1:bond0 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at mac-move-host:bond0 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch2:eth1 |
| -0.015 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.011 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.005 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.011 | quiet window | clean |
| 4.012 | step | LACPDUs blocked |
| 4.040 | fault | applying the rule for host1:eth1 on host1:eth1 |
| 4.093 | fault | read back the rule for host1:eth1 |
| 7.271 | mac-move-host-to-host1 | 31 pings lost at one ping every 100 ms, traffic stopped for 3.12 to 3.328 s, request absent at destination |
| 7.271 | host1-to-mac-move-host | 31 pings lost at one ping every 100 ms, traffic stopped for 3.12 to 3.328 s, request absent at destination |
| 7.280 | host1-to-host2 | 31 pings lost at one ping every 100 ms, traffic stopped for 3.119 to 3.328 s, request absent at destination |
| 12.183 | state | LACPDUs blocked pass |
| 12.183 | step | LACPDUs resumed |
| 12.200 | fault | removed the rule for host1:eth1, 11 packets dropped |
| 12.619 | recovery | the host bond member is eligible again |
| 20.665 | state | LACPDUs resumed pass |
| 20.665 | step | LACP recovery |
| 23.665 | steps | last step ended |
| 24.539 | state | check after the steps: pass |
| 24.539 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 24.539 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 24.539 | streams | measurement ended; captures wait for final replies |
| 25.052 | stopped | captures and streams stopped |
| 25.081 | switch1 log | script,info networka lacp-timeout end |
| 25.114 | switch2 log | script,info networka lacp-timeout end |
| 25.118 | switch log | marker 'networka lacp-timeout end' written on switch1, switch2 |
