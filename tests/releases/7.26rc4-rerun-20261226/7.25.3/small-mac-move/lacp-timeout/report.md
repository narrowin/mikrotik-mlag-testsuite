# ERROR — lacp-timeout

Suppress only the LACPDUs from host1 to switch1 while the cable keeps carrier.

- Step LACPDUs resumed is error.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| LACPDUs blocked | host1:bond0 → mac-move-host:bond0 | 4 s | 60 at one ping every 100 ms | 3.22399 to 3.43199 s | pass |
| LACPDUs blocked | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host1:bond0 | 4 s | 60 at one ping every 100 ms | 3.22401 to 3.432 s | pass |
| LACPDUs blocked | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs blocked | host1:bond0 → host2:bond0 | 4 s | 60 at one ping every 100 ms | 3.224 to 3.432 s | pass |
| LACPDUs resumed | host1:bond0 → mac-move-host:bond0 | 3 s | 28 at one ping every 100 ms | 2.80803 to 3.016 s | error |
| LACPDUs resumed | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | mac-move-host:bond0 → host1:bond0 | 3 s | 28 at one ping every 100 ms | 2.80801 to 3.016 s | error |
| LACPDUs resumed | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| LACPDUs resumed | host1:bond0 → host2:bond0 | 3 s | 28 at one ping every 100 ms | 2.80801 to 3.01599 s | error |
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
- switch1:eth1 · 118 frames (59 from 52:54:00:7b:74:01, 59 from 52:54:00:97:7e:01), most in 10 s: 50, from 2.57465 s (quiet window), most in 1 s: 8 · pass.
- switch2:eth1 · 118 frames (59 from 52:54:00:7b:74:01, 59 from 52:54:00:97:7e:01), most in 10 s: 50, from 2.57465 s (quiet window), most in 1 s: 8 · pass.

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.420718 to 25.9036 s | must\_not ether3 link down | pass | not logged |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -0.967 | test | lacp-timeout started in lab small-mlag-mac-move |
| -0.449 | state | lab state before the test, try 1: pass |
| -0.421 | switch1 log | script,info networka lacp-timeout start |
| -0.380 | switch2 log | script,info networka lacp-timeout start |
| -0.373 | switch log | marker 'networka lacp-timeout start' written on switch1, switch2 |
| -0.121 | state | check before the steps: pass |
| -0.121 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.121 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at mac-move-host:bond0 |
| -0.065 | capture | started at switch1:eth1 |
| -0.065 | capture | started at switch2:eth1 |
| -0.012 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.009 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.007 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.004 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.959 | quiet window | clean |
| 3.959 | step | LACPDUs blocked |
| 4.029 | fault | applying the rule for host1:eth1 on host1:eth1 |
| 4.087 | fault | read back the rule for host1:eth1 |
| 6.958 | host1-to-mac-move-host | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.432 s, request absent at destination |
| 6.966 | mac-move-host-to-host1 | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.432 s, request absent at destination |
| 6.966 | host1-to-host2 | 32 pings lost at one ping every 100 ms, traffic stopped for 3.224 to 3.432 s, request absent at destination |
| 10.390 | host1-to-mac-move-host | 28 pings lost at one ping every 100 ms, traffic stopped for 2.808 to 3.016 s, reply absent at source |
| 10.398 | mac-move-host-to-host1 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.808 to 3.016 s, request absent at destination |
| 10.398 | host1-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.808 to 3.016 s, reply absent at source |
| 12.176 | state | LACPDUs blocked pass |
| 12.176 | step | LACPDUs resumed |
| 12.189 | fault | removed the rule for host1:eth1, 12 packets dropped |
| 13.427 | recovery | the host bond member is eligible again |
| 21.472 | state | LACPDUs resumed pass |
| 21.472 | step | LACP recovery |
| 24.473 | steps | last step ended |
| 25.355 | state | check after the steps: pass |
| 25.355 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 25.355 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 25.355 | streams | measurement ended; captures wait for final replies |
| 25.868 | stopped | captures and streams stopped |
| 25.904 | switch1 log | script,info networka lacp-timeout end |
| 25.940 | switch2 log | script,info networka lacp-timeout end |
| 25.944 | switch log | marker 'networka lacp-timeout end' written on switch1, switch2 |
