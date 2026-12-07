# PASS — lacp-timeout

Suppress only the LACPDUs from host1 to switch1 while the cable keeps carrier.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| LACPDUs blocked | host1:bond0 → mac-move-host:bond0 | 4 s | 32 at one ping every 100 ms | 3.22401 to 3.43104 s | pass |
| LACPDUs blocked | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host1:bond0 | 4 s | 32 at one ping every 100 ms | 3.22401 to 3.43101 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | host1:bond0 → host2:bond0 | 4 s | 32 at one ping every 100 ms | 3.22399 to 3.431 s | pass |
| LACPDUs resumed | host1:bond0 → mac-move-host:bond0 | 3 s | 2 at one ping every 100 ms | 0.103994 to 0.31201 s | pass |
| LACPDUs resumed | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | mac-move-host:bond0 → host1:bond0 | 3 s | 2 at one ping every 100 ms | 0.103999 to 0.312003 s | pass |
| LACPDUs resumed | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | host1:bond0 → host2:bond0 | 3 s | 2 at one ping every 100 ms | 0.103997 to 0.312009 s | pass |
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
| Whole test | switch1 -0.880203 to 25.6473 s | must\_not ether3 link down | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.427 | test | lacp-timeout started in lab small-mlag-mac-move |
| -0.916 | state | lab state before the test, try 1: pass |
| -0.880 | switch1 log | script,info networka lacp-timeout start |
| -0.848 | switch2 log | script,info networka lacp-timeout start |
| -0.845 | switch log | marker 'networka lacp-timeout start' written on switch1, switch2 |
| -0.118 | state | check before the steps: pass |
| -0.118 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.118 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at mac-move-host:bond0 |
| -0.012 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.009 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.007 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.004 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.934 | quiet window | clean |
| 3.934 | step | LACPDUs blocked |
| 3.981 | fault | applying the rule for host1:eth1 on host1:eth1 |
| 4.035 | fault | read back the rule for host1:eth1 |
| 6.753 | mac-move-host-to-host1 | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.431 s, request absent at destination |
| 6.753 | host1-to-mac-move-host | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.431 s, request absent at destination |
| 6.761 | host1-to-host2 | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.431 s, request absent at destination |
| 12.102 | state | LACPDUs blocked pass |
| 12.102 | step | LACPDUs resumed |
| 12.116 | fault | removed the rule for host1:eth1, 12 packets dropped |
| 12.473 | mac-move-host-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 12.473 | host1-to-mac-move-host | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source |
| 12.481 | host1-to-host2 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source |
| 12.737 | recovery | the host bond member is eligible again |
| 20.775 | state | LACPDUs resumed pass |
| 20.775 | step | LACP recovery |
| 23.776 | steps | last step ended |
| 25.106 | state | check after the steps: pass |
| 25.106 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 25.106 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 25.106 | streams | measurement ended; captures wait for final replies |
| 25.621 | stopped | captures and streams stopped |
| 25.647 | switch1 log | script,info networka lacp-timeout end |
| 25.688 | switch2 log | script,info networka lacp-timeout end |
| 25.692 | switch log | marker 'networka lacp-timeout end' written on switch1, switch2 |
