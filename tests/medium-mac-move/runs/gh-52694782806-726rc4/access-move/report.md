# FAIL — access-move

Move one active-backup host between two access switches with separate MLAG bonds. Keep its MAC, IP and bidirectional traffic unchanged.

- Step Confirm the starting path through access1 is fail.
- Step Keep the host on access2 is fail.
- Step Check for a persistent sync storm after the return is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Confirm the starting path through access1 | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Confirm the starting path through access1 | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Confirm the starting path through access1 | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Confirm the starting path through access1 | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Confirm the starting path through access1 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Confirm the starting path through access1 | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Select the host cable to access2 | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Select the host cable to access2 | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Select the host cable to access2 | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Select the host cable to access2 | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Select the host cable to access2 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Select the host cable to access2 | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Keep the host on access2 | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Keep the host on access2 | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Keep the host on access2 | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Keep the host on access2 | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Keep the host on access2 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Keep the host on access2 | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Select the original host cable to access1 | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Select the original host cable to access1 | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Select the original host cable to access1 | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Select the original host cable to access1 | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Select the original host cable to access1 | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Select the original host cable to access1 | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Check for a persistent sync storm after the return | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Check for a persistent sync storm after the return | host2:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Check for a persistent sync storm after the return | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Check for a persistent sync storm after the return | mac-move-host:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Check for a persistent sync storm after the return | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Check for a persistent sync storm after the return | host1:via-switch2 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**Confirm the starting path through access1 state** · pass
- Both switches learned the host on the first access bond. · pass

**Select the host cable to access2 state** · pass
- Both switches learned the host on the second access bond. · pass

**Keep the host on access2 state** · pass
- Both switches learned the host on the second access bond. · pass

**Select the original host cable to access1 state** · pass
- Both switches learned the host on the first access bond. · pass

**Check for a persistent sync storm after the return state** · pass
- Both switches learned the host on the first access bond. · pass

**Select the host cable to access2** · pass

- The gratuitous ARP reached access2:tap3 at 14.168 s from the start of the quiet window. access1:tap3 saw 0 further unicast frames addressed to the host.

**Select the original host cable to access1** · pass

- The gratuitous ARP reached access1:tap3 at 48.193 s from the start of the quiet window. access2:tap3 saw 0 further unicast frames addressed to the host.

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

## Frame counts · Confirm the starting path through access1

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 387 | 4.241214 | 14.136878 | 14.136878 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 1 | 5.753389 | 5.753389 | 5.753389 | fail above the maximum of 0 |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.547254 | 13.557816 | 13.557816 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.547263 | 13.557825 | 13.557825 | pass |

## Frame counts · Keep the host on access2

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 1 | 22.137792 | 22.137792 | 22.137792 | fail above the maximum of 0 |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 1158 | 18.185148 | 48.145871 | 48.145871 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 18.547113 | 47.558588 | 47.558588 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 18.54712 | 47.558594 | 47.558594 | pass |

## Frame counts · Check for a persistent sync storm after the return

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 4631 | 52.289302 | 172.209002 | 172.209002 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 2 | 55.417272 | 120.953342 | 120.953342 | fail above the maximum of 0 |
| switch1:eth1 | eth.type == 0x88b5 | 570 | 52.547447 | 171.568001 | 171.568001 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 570 | 52.547455 | 171.567992 | 171.567992 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 826 frames (413 from 52:54:00:81:f1:01, 413 from 52:54:00:be:53:01), most in 10 s: 56, from 119.557 s (Check for a persistent sync storm after the return), most in 1 s: 12 · pass.
- switch2:eth1 · 826 frames (413 from 52:54:00:81:f1:01, 413 from 52:54:00:be:53:01), most in 10 s: 56, from 119.557 s (Check for a persistent sync storm after the return), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 345 samples, 0 unreachable, longest interval 0.501713 s.
- switch2 · 345 samples, 0 unreachable, longest interval 0.50011 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.187 | 3.813 | 134 | 98 |
| switch1 | ether2 | -0.187 | 3.813 | 40 | 35 |
| switch1 | ether3 | -0.187 | 3.813 | 58 | 124 |
| switch1 | ether4 | -0.187 | 3.813 | 136 | 121 |
| switch1 | ether5 | -0.187 | 3.813 | 168 | 89 |
| switch1 | ether6 | -0.187 | 3.813 | 21 | 12 |
| switch1 | access1 | -0.187 | 3.813 | 168 | 89 |
| switch1 | access2 | -0.187 | 3.813 | 21 | 12 |
| switch1 | bridge | -0.187 | 3.813 | 0 | 3 |
| switch1 | host1 | -0.187 | 3.813 | 58 | 124 |
| switch1 | host2 | -0.187 | 3.813 | 136 | 121 |
| switch1 | lo | -0.187 | 3.813 | 1 | 1 |
| switch1 | mgmt | -0.187 | 3.813 | 136 | 100 |
| switch2 | ether1 | -0.188 | 3.812 | 132 | 102 |
| switch2 | ether2 | -0.188 | 3.812 | 35 | 40 |
| switch2 | ether3 | -0.188 | 3.812 | 133 | 45 |
| switch2 | ether4 | -0.188 | 3.812 | 56 | 47 |
| switch2 | ether5 | -0.188 | 3.812 | 21 | 87 |
| switch2 | ether6 | -0.188 | 3.812 | 21 | 12 |
| switch2 | access1 | -0.188 | 3.812 | 21 | 87 |
| switch2 | access2 | -0.188 | 3.812 | 21 | 12 |
| switch2 | bridge | -0.188 | 3.812 | 0 | 3 |
| switch2 | host1 | -0.188 | 3.812 | 133 | 45 |
| switch2 | host2 | -0.188 | 3.812 | 56 | 47 |
| switch2 | lo | -0.188 | 3.812 | 1 | 1 |
| switch2 | mgmt | -0.188 | 3.812 | 135 | 104 |

**Confirm the starting path through access1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.813 | 13.813 | 182 | 132 |
| switch1 | ether2 | 3.813 | 13.813 | 28 | 24 |
| switch1 | ether3 | 3.813 | 13.813 | 107 | 301 |
| switch1 | ether4 | 3.813 | 13.813 | 301 | 300 |
| switch1 | ether5 | 3.813 | 13.813 | 398 | 203 |
| switch1 | ether6 | 3.813 | 13.813 | 13 | 9 |
| switch1 | access1 | 3.813 | 13.813 | 398 | 203 |
| switch1 | access2 | 3.813 | 13.813 | 13 | 9 |
| switch1 | host1 | 3.813 | 13.813 | 107 | 301 |
| switch1 | host2 | 3.813 | 13.813 | 301 | 300 |
| switch1 | mgmt | 3.813 | 13.813 | 182 | 131 |
| switch2 | ether1 | 3.812 | 13.812 | 180 | 133 |
| switch2 | ether2 | 3.812 | 13.812 | 24 | 28 |
| switch2 | ether3 | 3.812 | 13.812 | 300 | 108 |
| switch2 | ether4 | 3.812 | 13.812 | 106 | 107 |
| switch2 | ether5 | 3.812 | 13.812 | 10 | 203 |
| switch2 | ether6 | 3.812 | 13.812 | 9 | 9 |
| switch2 | access1 | 3.812 | 13.812 | 10 | 203 |
| switch2 | access2 | 3.812 | 13.812 | 9 | 9 |
| switch2 | host1 | 3.812 | 13.812 | 300 | 108 |
| switch2 | host2 | 3.812 | 13.812 | 106 | 107 |
| switch2 | mgmt | 3.812 | 13.812 | 179 | 132 |

**Select the host cable to access2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.813 | 17.813 | 81 | 59 |
| switch1 | ether2 | 13.813 | 17.813 | 13 | 12 |
| switch1 | ether3 | 13.813 | 17.813 | 46 | 119 |
| switch1 | ether4 | 13.813 | 17.813 | 124 | 120 |
| switch1 | ether5 | 13.813 | 17.813 | 22 | 11 |
| switch1 | ether6 | 13.813 | 17.813 | 144 | 77 |
| switch1 | access1 | 13.813 | 17.813 | 22 | 11 |
| switch1 | access2 | 13.813 | 17.813 | 144 | 77 |
| switch1 | host1 | 13.813 | 17.813 | 46 | 119 |
| switch1 | host2 | 13.813 | 17.813 | 124 | 120 |
| switch1 | mgmt | 13.813 | 17.813 | 81 | 59 |
| switch2 | ether1 | 13.812 | 17.812 | 81 | 55 |
| switch2 | ether2 | 13.812 | 17.812 | 12 | 13 |
| switch2 | ether3 | 13.812 | 17.812 | 122 | 42 |
| switch2 | ether4 | 13.812 | 17.812 | 45 | 42 |
| switch2 | ether5 | 13.812 | 17.812 | 6 | 10 |
| switch2 | ether6 | 13.812 | 17.812 | 4 | 76 |
| switch2 | access1 | 13.812 | 17.812 | 6 | 10 |
| switch2 | access2 | 13.812 | 17.812 | 4 | 76 |
| switch2 | host1 | 13.812 | 17.812 | 122 | 42 |
| switch2 | host2 | 13.812 | 17.812 | 45 | 42 |
| switch2 | mgmt | 13.812 | 17.812 | 81 | 55 |

**Keep the host on access2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.813 | 47.813 | 547 | 406 |
| switch1 | ether2 | 17.813 | 47.813 | 86 | 82 |
| switch1 | ether3 | 17.813 | 47.813 | 328 | 895 |
| switch1 | ether4 | 17.813 | 47.813 | 906 | 895 |
| switch1 | ether5 | 17.813 | 47.813 | 38 | 31 |
| switch1 | ether6 | 17.813 | 47.813 | 1190 | 609 |
| switch1 | access1 | 17.813 | 47.813 | 38 | 31 |
| switch1 | access2 | 17.813 | 47.813 | 1190 | 609 |
| switch1 | bridge | 17.813 | 47.813 | 0 | 3 |
| switch1 | host1 | 17.813 | 47.813 | 328 | 895 |
| switch1 | host2 | 17.813 | 47.813 | 906 | 895 |
| switch1 | lo | 17.813 | 47.813 | 1 | 1 |
| switch1 | mgmt | 17.813 | 47.813 | 549 | 408 |
| switch2 | ether1 | 17.812 | 47.812 | 549 | 385 |
| switch2 | ether2 | 17.812 | 47.812 | 82 | 86 |
| switch2 | ether3 | 17.812 | 47.812 | 905 | 320 |
| switch2 | ether4 | 17.812 | 47.812 | 328 | 319 |
| switch2 | ether5 | 17.812 | 47.812 | 35 | 31 |
| switch2 | ether6 | 17.812 | 47.812 | 36 | 608 |
| switch2 | access1 | 17.812 | 47.812 | 35 | 31 |
| switch2 | access2 | 17.812 | 47.812 | 36 | 608 |
| switch2 | bridge | 17.812 | 47.812 | 0 | 3 |
| switch2 | host1 | 17.812 | 47.812 | 905 | 320 |
| switch2 | host2 | 17.812 | 47.812 | 328 | 319 |
| switch2 | lo | 17.812 | 47.812 | 1 | 1 |
| switch2 | mgmt | 17.812 | 47.812 | 551 | 387 |

**Select the original host cable to access1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.813 | 51.813 | 79 | 58 |
| switch1 | ether2 | 47.813 | 51.813 | 14 | 12 |
| switch1 | ether3 | 47.813 | 51.813 | 47 | 121 |
| switch1 | ether4 | 47.813 | 51.813 | 124 | 122 |
| switch1 | ether5 | 47.813 | 51.813 | 145 | 77 |
| switch1 | ether6 | 47.813 | 51.813 | 24 | 12 |
| switch1 | access1 | 47.813 | 51.813 | 145 | 77 |
| switch1 | access2 | 47.813 | 51.813 | 24 | 12 |
| switch1 | host1 | 47.813 | 51.813 | 47 | 121 |
| switch1 | host2 | 47.813 | 51.813 | 124 | 122 |
| switch1 | mgmt | 47.813 | 51.813 | 79 | 58 |
| switch2 | ether1 | 47.812 | 51.812 | 79 | 58 |
| switch2 | ether2 | 47.812 | 51.812 | 12 | 14 |
| switch2 | ether3 | 47.812 | 51.812 | 123 | 43 |
| switch2 | ether4 | 47.812 | 51.812 | 45 | 43 |
| switch2 | ether5 | 47.812 | 51.812 | 4 | 76 |
| switch2 | ether6 | 47.812 | 51.812 | 6 | 12 |
| switch2 | access1 | 47.812 | 51.812 | 4 | 76 |
| switch2 | access2 | 47.812 | 51.812 | 6 | 12 |
| switch2 | host1 | 47.812 | 51.812 | 123 | 43 |
| switch2 | host2 | 47.812 | 51.812 | 45 | 43 |
| switch2 | mgmt | 47.812 | 51.812 | 79 | 58 |

**Check for a persistent sync storm after the return**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 51.813 | 171.813 | 2147 | 1552 |
| switch1 | ether2 | 51.813 | 171.813 | 334 | 327 |
| switch1 | ether3 | 51.813 | 171.813 | 1303 | 3551 |
| switch1 | ether4 | 51.813 | 171.813 | 3600 | 3554 |
| switch1 | ether5 | 51.813 | 171.813 | 4727 | 2422 |
| switch1 | ether6 | 51.813 | 171.813 | 147 | 126 |
| switch1 | access1 | 51.813 | 171.813 | 4727 | 2422 |
| switch1 | access2 | 51.813 | 171.813 | 147 | 126 |
| switch1 | bridge | 51.813 | 171.813 | 0 | 12 |
| switch1 | host1 | 51.813 | 171.813 | 1303 | 3551 |
| switch1 | host2 | 51.813 | 171.813 | 3600 | 3554 |
| switch1 | lo | 51.813 | 171.813 | 4 | 4 |
| switch1 | mgmt | 51.813 | 171.813 | 2155 | 1559 |
| switch2 | ether1 | 51.812 | 171.812 | 2178 | 1558 |
| switch2 | ether2 | 51.812 | 171.812 | 329 | 336 |
| switch2 | ether3 | 51.812 | 171.812 | 3633 | 1283 |
| switch2 | ether4 | 51.812 | 171.812 | 1318 | 1276 |
| switch2 | ether5 | 51.812 | 171.812 | 150 | 2442 |
| switch2 | ether6 | 51.812 | 171.812 | 143 | 127 |
| switch2 | access1 | 51.812 | 171.812 | 150 | 2442 |
| switch2 | access2 | 51.812 | 171.812 | 143 | 127 |
| switch2 | bridge | 51.812 | 171.812 | 0 | 12 |
| switch2 | host1 | 51.812 | 171.812 | 3633 | 1283 |
| switch2 | host2 | 51.812 | 171.812 | 1318 | 1276 |
| switch2 | lo | 51.812 | 171.812 | 4 | 4 |
| switch2 | mgmt | 51.812 | 171.812 | 2186 | 1565 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -6.486 | test | access-move started in lab medium-mlag-mac-move |
| -5.846 | state | lab state before the test, try 1: fail |
| -0.569 | state | lab state before the test, try 2: pass |
| -0.543 | access1 log | script,info networka access-move start |
| -0.513 | access2 log | script,info networka access-move start |
| -0.484 | switch1 log | script,info networka access-move start |
| -0.460 | switch2 log | script,info networka access-move start |
| -0.457 | switch log | marker 'networka access-move start' written on access1, access2, switch1, switch2 |
| -0.214 | state | check before the steps: pass |
| -0.214 | state | The two MLAG peers and both access switches run the selected version with spanning tree off. pass |
| -0.214 | state | Both peers are connected with switch1 as primary. pass |
| -0.214 | state | All four access uplinks collect and distribute. pass |
| -0.214 | state | The two directly connected hosts have both bond members available. pass |
| -0.188 | state | watching MLAG state on switch1, switch2 |
| -0.188 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.187 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.075 | capture | started at access1:eth3 |
| -0.075 | capture | started at access1:tap3 |
| -0.075 | capture | started at access2:eth3 |
| -0.075 | capture | started at access2:tap3 |
| -0.075 | capture | started at host1:bond0 |
| -0.075 | capture | started at host1:via-switch2 |
| -0.075 | capture | started at host2:bond0 |
| -0.075 | capture | started at mac-move-host:bond0 |
| -0.075 | capture | started at switch1:eth1 |
| -0.075 | capture | started at switch2:eth1 |
| -0.020 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.016 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.013 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.009 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.006 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.002 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.155 | quiet window | clean |
| 4.155 | step | Confirm the starting path through access1 |
| 14.162 | state | Confirm the starting path through access1 pass |
| 14.163 | step | Select the host cable to access2 |
| 14.166 | mobile host | mac-move-host:bond0 moves to eth2 |
| 18.180 | state | Select the host cable to access2 pass |
| 18.180 | step | Keep the host on access2 |
| 48.187 | state | Keep the host on access2 pass |
| 48.187 | step | Select the original host cable to access1 |
| 48.191 | mobile host | mac-move-host:bond0 moves to eth1 |
| 52.205 | state | Select the original host cable to access1 pass |
| 52.205 | step | Check for a persistent sync storm after the return |
| 172.213 | state | Check for a persistent sync storm after the return pass |
| 172.213 | state | MLAG-state sampling stopped |
| 172.213 | steps | last step ended |
| 173.101 | state | check after the steps: pass |
| 173.101 | state | The two MLAG peers and both access switches run the selected version with spanning tree off. pass |
| 173.101 | state | Both peers are connected with switch1 as primary. pass |
| 173.101 | state | All four access uplinks collect and distribute. pass |
| 173.101 | state | The two directly connected hosts have both bond members available. pass |
| 173.101 | streams | measurement ended; captures wait for final replies |
| 173.616 | stopped | captures and streams stopped |
| 173.643 | access1 log | script,info networka access-move end |
| 173.672 | access2 log | script,info networka access-move end |
| 173.701 | switch1 log | script,info networka access-move end |
| 173.742 | switch2 log | script,info networka access-move end |
| 173.744 | switch log | marker 'networka access-move end' written on access1, access2, switch1, switch2 |
