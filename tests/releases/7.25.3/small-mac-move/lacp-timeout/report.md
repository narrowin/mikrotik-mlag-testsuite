# PASS — lacp-timeout

Suppress only the LACPDUs from host1 to switch1 while the cable keeps carrier.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| LACPDUs blocked | host1:bond0 → mac-move-host:bond0 | 4 s | 32 at one ping every 100 ms | 3.22302 to 3.43196 s | pass |
| LACPDUs blocked | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host1:bond0 | 4 s | 32 at one ping every 100 ms | 3.224 to 3.43198 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | host1:bond0 → host2:bond0 | 4 s | 32 at one ping every 100 ms | 3.224 to 3.43197 s | pass |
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

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.912404 to 25.4202 s | must\_not ether3 link down | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.484 | test | lacp-timeout started in lab small-mlag-mac-move |
| -0.941 | state | lab state before the test, try 1: pass |
| -0.912 | switch1 log | script,info networka lacp-timeout start |
| -0.872 | switch2 log | script,info networka lacp-timeout start |
| -0.865 | switch log | marker 'networka lacp-timeout start' written on switch1, switch2 |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.125 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.072 | capture | started at host1:bond0 |
| -0.072 | capture | started at host2:bond0 |
| -0.072 | capture | started at mac-move-host:bond0 |
| -0.017 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.013 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.005 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.049 | quiet window | clean |
| 4.049 | step | LACPDUs blocked |
| 4.111 | fault | applying the rule for host1:eth1 on host1:eth1 |
| 4.217 | fault | read back the rule for host1:eth1 |
| 7.262 | host1-to-mac-move-host | 32 pings lost at one ping every 100 ms, traffic stopped for 3.223 to 3.432 s, request absent at destination |
| 7.277 | mac-move-host-to-host1 | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.432 s, request absent at destination |
| 7.277 | host1-to-host2 | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.432 s, request absent at destination |
| 12.284 | state | LACPDUs blocked pass |
| 12.284 | step | LACPDUs resumed |
| 12.302 | fault | removed the rule for host1:eth1, 10 packets dropped |
| 12.515 | recovery | the host bond member is eligible again |
| 20.539 | state | LACPDUs resumed pass |
| 20.539 | step | LACP recovery |
| 23.539 | steps | last step ended |
| 24.870 | state | check after the steps: pass |
| 24.870 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 24.870 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 24.870 | streams | measurement ended; captures wait for final replies |
| 25.385 | stopped | captures and streams stopped |
| 25.420 | switch1 log | script,info networka lacp-timeout end |
| 25.464 | switch2 log | script,info networka lacp-timeout end |
| 25.471 | switch log | marker 'networka lacp-timeout end' written on switch1, switch2 |
