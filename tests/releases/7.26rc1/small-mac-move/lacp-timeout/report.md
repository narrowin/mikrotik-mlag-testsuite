# PASS — lacp-timeout

Suppress only the LACPDUs from host1 to switch1 while the cable keeps carrier.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| LACPDUs blocked | host1:bond0 → mac-move-host:bond0 | 4 s | 32 at one ping every 100 ms | 3.22396 to 3.43647 s | pass |
| LACPDUs blocked | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host1:bond0 | 4 s | 32 at one ping every 100 ms | 3.22398 to 3.43201 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | host1:bond0 → host2:bond0 | 4 s | 32 at one ping every 100 ms | 3.224 to 3.43205 s | pass |
| LACPDUs resumed | host1:bond0 → mac-move-host:bond0 | 3 s | 3 at one ping every 100 ms | 0.208103 to 0.415983 s | pass |
| LACPDUs resumed | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | mac-move-host:bond0 → host1:bond0 | 3 s | 3 at one ping every 100 ms | 0.207997 to 0.416162 s | pass |
| LACPDUs resumed | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | host1:bond0 → host2:bond0 | 3 s | 3 at one ping every 100 ms | 0.208104 to 0.415947 s | pass |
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
| Whole test | switch1 -0.875309 to 26.0051 s | must\_not ether3 link down | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.462 | test | lacp-timeout started in lab small-mlag-mac-move |
| -0.911 | state | lab state before the test, try 1: pass |
| -0.875 | switch1 log | script,info networka lacp-timeout start |
| -0.845 | switch2 log | script,info networka lacp-timeout start |
| -0.843 | switch log | marker 'networka lacp-timeout start' written on switch1, switch2 |
| -0.123 | state | check before the steps: pass |
| -0.123 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.123 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.070 | capture | started at host1:bond0 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at mac-move-host:bond0 |
| -0.016 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.012 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.009 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.005 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.032 | quiet window | clean |
| 4.032 | step | LACPDUs blocked |
| 4.120 | fault | applying the rule for host1:eth1 on host1:eth1 |
| 4.205 | fault | read back the rule for host1:eth1 |
| 7.163 | host1-to-mac-move-host | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.436 s, request absent at destination |
| 7.171 | host1-to-host2 | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.432 s, request absent at destination |
| 7.171 | mac-move-host-to-host1 | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.432 s, request absent at destination |
| 12.274 | state | LACPDUs blocked pass |
| 12.274 | step | LACPDUs resumed |
| 12.290 | fault | removed the rule for host1:eth1, 12 packets dropped |
| 12.883 | mac-move-host-to-host1 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, request absent at destination |
| 12.883 | host1-to-mac-move-host | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 12.883 | host1-to-host2 | 3 pings lost at one ping every 100 ms, traffic stopped for 0.208 to 0.416 s, reply absent at source |
| 13.121 | recovery | the host bond member is eligible again |
| 21.145 | state | LACPDUs resumed pass |
| 21.145 | step | LACP recovery |
| 24.145 | steps | last step ended |
| 25.455 | state | check after the steps: pass |
| 25.455 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 25.455 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 25.455 | streams | measurement ended; captures wait for final replies |
| 25.970 | stopped | captures and streams stopped |
| 26.005 | switch1 log | script,info networka lacp-timeout end |
| 26.049 | switch2 log | script,info networka lacp-timeout end |
| 26.056 | switch log | marker 'networka lacp-timeout end' written on switch1, switch2 |
