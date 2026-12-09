# PASS — lacp-timeout

Suppress only the LACPDUs from host1 to switch1 while the cable keeps carrier.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| LACPDUs blocked | host1:bond0 → mac-move-host:bond0 | 4 s | 57 at one ping every 100 ms | 3.22401 to 3.43104 s | pass |
| LACPDUs blocked | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host1:bond0 | 4 s | 57 at one ping every 100 ms | 3.22402 to 3.43104 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | host1:bond0 → host2:bond0 | 4 s | 57 at one ping every 100 ms | 3.22401 to 3.432 s | pass |
| LACPDUs resumed | host1:bond0 → mac-move-host:bond0 | 3 s | 25 at one ping every 100 ms | 2.49602 to 2.70399 s | pass |
| LACPDUs resumed | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | mac-move-host:bond0 → host1:bond0 | 3 s | 25 at one ping every 100 ms | 2.49541 to 2.70398 s | pass |
| LACPDUs resumed | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | host1:bond0 → host2:bond0 | 3 s | 25 at one ping every 100 ms | 2.496 to 2.70399 s | pass |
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
| Whole test | switch1 -0.884187 to 26.0555 s | must\_not ether3 link down | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.423 | test | lacp-timeout started in lab small-mlag-mac-move |
| -0.908 | state | lab state before the test, try 1: pass |
| -0.884 | switch1 log | script,info networka lacp-timeout start |
| -0.854 | switch2 log | script,info networka lacp-timeout start |
| -0.850 | switch log | marker 'networka lacp-timeout start' written on switch1, switch2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.117 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at mac-move-host:bond0 |
| -0.011 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.006 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.939 | quiet window | clean |
| 3.940 | step | LACPDUs blocked |
| 3.987 | fault | applying the rule for host1:eth1 on host1:eth1 |
| 4.056 | fault | read back the rule for host1:eth1 |
| 6.857 | host1-to-mac-move-host | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.431 s, request absent at destination |
| 6.857 | mac-move-host-to-host1 | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.431 s, request absent at destination |
| 6.865 | host1-to-host2 | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.432 s, request absent at destination |
| 10.393 | host1-to-mac-move-host | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 10.394 | mac-move-host-to-host1 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.495 to 2.704 s, request absent at destination |
| 10.401 | host1-to-host2 | 25 pings lost at one ping every 100 ms, traffic stopped for 2.496 to 2.704 s, reply absent at source |
| 12.124 | state | LACPDUs blocked pass |
| 12.124 | step | LACPDUs resumed |
| 12.136 | fault | removed the rule for host1:eth1, 12 packets dropped |
| 13.164 | recovery | the host bond member is eligible again |
| 21.188 | state | LACPDUs resumed pass |
| 21.188 | step | LACP recovery |
| 24.189 | steps | last step ended |
| 25.506 | state | check after the steps: pass |
| 25.506 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 25.506 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 25.506 | streams | measurement ended; captures wait for final replies |
| 26.021 | stopped | captures and streams stopped |
| 26.055 | switch1 log | script,info networka lacp-timeout end |
| 26.097 | switch2 log | script,info networka lacp-timeout end |
| 26.107 | switch log | marker 'networka lacp-timeout end' written on switch1, switch2 |
