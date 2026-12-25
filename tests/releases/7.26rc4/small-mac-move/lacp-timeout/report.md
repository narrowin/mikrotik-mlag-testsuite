# FAIL — lacp-timeout

Suppress only the LACPDUs from host1 to switch1 while the cable keeps carrier.

- Step LACPDUs blocked is fail.
- Step LACPDUs resumed is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| LACPDUs blocked | host1:bond0 → mac-move-host:bond0 | 4 s | 61 at one ping every 100 ms | 6.23977 to 6.44802 s | fail |
| LACPDUs blocked | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host1:bond0 | 4 s | 61 at one ping every 100 ms | 6.23999 to 6.44801 s | fail |
| LACPDUs blocked | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | host1:bond0 → host2:bond0 | 4 s | 61 at one ping every 100 ms | 6.23999 to 6.44801 s | fail |
| LACPDUs resumed | host1:bond0 → mac-move-host:bond0 | 3 s | 61 at one ping every 100 ms | 6.23977 to 6.44802 s | fail |
| LACPDUs resumed | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | mac-move-host:bond0 → host1:bond0 | 3 s | 61 at one ping every 100 ms | 6.23999 to 6.44801 s | fail |
| LACPDUs resumed | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | host1:bond0 → host2:bond0 | 3 s | 61 at one ping every 100 ms | 6.23999 to 6.44801 s | fail |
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
| Whole test | switch1 -0.409345 to 25.342 s | must\_not ether3 link down | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.960 | test | lacp-timeout started in lab small-mlag-mac-move |
| -0.438 | state | lab state before the test, try 1: pass |
| -0.409 | switch1 log | script,info networka lacp-timeout start |
| -0.364 | switch2 log | script,info networka lacp-timeout start |
| -0.362 | switch log | marker 'networka lacp-timeout start' written on switch1, switch2 |
| -0.116 | state | check before the steps: pass |
| -0.116 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.116 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.064 | capture | started at host1:bond0 |
| -0.064 | capture | started at host2:bond0 |
| -0.064 | capture | started at mac-move-host:bond0 |
| -0.010 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.006 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.003 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.932 | quiet window | clean |
| 3.932 | step | LACPDUs blocked |
| 3.942 | fault | applying the rule for host1:eth1 on host1:eth1 |
| 3.956 | fault | read back the rule for host1:eth1 |
| 6.438 | host1-to-mac-move-host | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.448 s, reply absent at source, request absent at destination |
| 6.446 | mac-move-host-to-host1 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.448 s, request absent at destination |
| 6.446 | host1-to-host2 | 61 pings lost at one ping every 100 ms, traffic stopped for 6.24 to 6.448 s, reply absent at source, request absent at destination |
| 12.046 | state | LACPDUs blocked pass |
| 12.046 | step | LACPDUs resumed |
| 12.057 | fault | removed the rule for host1:eth1, 12 packets dropped |
| 12.880 | recovery | the host bond member is eligible again |
| 20.932 | state | LACPDUs resumed pass |
| 20.932 | step | LACP recovery |
| 23.932 | steps | last step ended |
| 24.795 | state | check after the steps: pass |
| 24.795 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 24.795 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 24.795 | streams | measurement ended; captures wait for final replies |
| 25.312 | stopped | captures and streams stopped |
| 25.342 | switch1 log | script,info networka lacp-timeout end |
| 25.383 | switch2 log | script,info networka lacp-timeout end |
| 25.388 | switch log | marker 'networka lacp-timeout end' written on switch1, switch2 |
