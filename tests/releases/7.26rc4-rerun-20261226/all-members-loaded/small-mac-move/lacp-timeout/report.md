# ERROR — lacp-timeout

Suppress only the LACPDUs from host1 to switch1 while the cable keeps carrier.

- Step LACPDUs resumed is error.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| LACPDUs blocked | host1:bond0 → mac-move-host:bond0 | 4 s | 60 at one ping every 100 ms | 3.11999 to 3.32801 s | pass |
| LACPDUs blocked | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host1:bond0 | 4 s | 61 at one ping every 100 ms | 3.224 to 3.432 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | host1:bond0 → host2:bond0 | 4 s | 61 at one ping every 100 ms | 3.224 to 3.43201 s | pass |
| LACPDUs blocked | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | host1:bond0 → mac-move-host:bond0 | 3 s | 29 at one ping every 100 ms | 2.91201 to 3.12012 s | error |
| LACPDUs resumed | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | mac-move-host:bond0 → host1:bond0 | 3 s | 29 at one ping every 100 ms | 2.91202 to 3.11999 s | error |
| LACPDUs resumed | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | host1:bond0 → host2:bond0 | 3 s | 29 at one ping every 100 ms | 2.91202 to 3.12 s | error |
| LACPDUs resumed | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACP recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACP recovery | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACP recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACP recovery | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACP recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACP recovery | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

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
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:via-switch2 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 120 frames (60 from 52:54:00:eb:01:01, 60 from 52:54:00:f0:f5:01), most in 10 s: 50, from 7.71486 s (LACPDUs blocked), most in 1 s: 11 · pass.
- switch2:eth1 · 120 frames (60 from 52:54:00:eb:01:01, 60 from 52:54:00:f0:f5:01), most in 10 s: 50, from 7.71486 s (LACPDUs blocked), most in 1 s: 11 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.399834 to 25.8024 s | must\_not ether3 link down | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.951 | test | lacp-timeout started in lab small-mlag-mac-move |
| -0.436 | state | lab state before the test, try 1: pass |
| -0.400 | switch1 log | script,info networka lacp-timeout start |
| -0.368 | switch2 log | script,info networka lacp-timeout start |
| -0.366 | switch log | marker 'networka lacp-timeout start' written on switch1, switch2 |
| -0.126 | state | check before the steps: pass |
| -0.126 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.126 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.071 | capture | started at host1:bond0 |
| -0.070 | capture | started at host1:via-switch2 |
| -0.070 | capture | started at host2:bond0 |
| -0.070 | capture | started at mac-move-host:bond0 |
| -0.070 | capture | started at switch1:eth1 |
| -0.070 | capture | started at switch2:eth1 |
| -0.016 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.013 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.009 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.007 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.067 | quiet window | clean |
| 4.067 | step | LACPDUs blocked |
| 4.139 | fault | applying the rule for host1:eth1 on host1:eth1 |
| 4.188 | fault | read back the rule for host1:eth1 |
| 6.755 | mac-move-host-to-host1 | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.432 s, request absent at destination |
| 6.755 | host1-to-host2 | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.432 s, request absent at destination |
| 6.851 | host1-to-mac-move-host | 31 pings lost at one ping every 100 ms, traffic stopped for 3.12 to 3.328 s, request absent at destination |
| 10.179 | host1-to-mac-move-host | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, reply absent at source |
| 10.187 | mac-move-host-to-host1 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, request absent at destination |
| 10.187 | host1-to-host2 | 29 pings lost at one ping every 100 ms, traffic stopped for 2.912 to 3.12 s, reply absent at source |
| 12.277 | state | LACPDUs blocked pass |
| 12.277 | step | LACPDUs resumed |
| 12.290 | fault | removed the rule for host1:eth1, 12 packets dropped |
| 13.323 | recovery | the host bond member is eligible again |
| 21.368 | state | LACPDUs resumed pass |
| 21.368 | step | LACP recovery |
| 24.369 | steps | last step ended |
| 25.252 | state | check after the steps: pass |
| 25.252 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 25.252 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 25.252 | streams | measurement ended; captures wait for final replies |
| 25.766 | stopped | captures and streams stopped |
| 25.802 | switch1 log | script,info networka lacp-timeout end |
| 25.846 | switch2 log | script,info networka lacp-timeout end |
| 25.852 | switch log | marker 'networka lacp-timeout end' written on switch1, switch2 |
