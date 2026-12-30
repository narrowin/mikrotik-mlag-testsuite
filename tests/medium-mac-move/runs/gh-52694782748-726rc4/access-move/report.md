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

- The gratuitous ARP reached access2:tap3 at 14.149 s from the start of the quiet window. access1:tap3 saw 0 further unicast frames addressed to the host.

**Select the original host cable to access1** · pass

- The gratuitous ARP reached access1:tap3 at 48.171 s from the start of the quiet window. access2:tap3 saw 0 further unicast frames addressed to the host.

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
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 391 | 4.141777 | 14.133253 | 14.133253 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 1 | 8.782036 | 8.782036 | 8.782036 | fail above the maximum of 0 |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.2925 | 14.093077 | 14.093077 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.292509 | 14.093083 | 14.093083 | pass |

## Frame counts · Keep the host on access2

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 1 | 26.701899 | 26.701899 | 26.701899 | fail above the maximum of 0 |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 1161 | 18.16567 | 48.141268 | 48.141268 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 142 | 19.092264 | 48.09318 | 48.09318 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 142 | 19.092275 | 48.093183 | 48.093183 | pass |

## Frame counts · Check for a persistent sync storm after the return

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 4632 | 52.182723 | 172.165603 | 172.165603 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 2 | 65.613713 | 139.3418 | 139.3418 | fail above the maximum of 0 |
| switch1:eth1 | eth.type == 0x88b5 | 564 | 53.084336 | 172.092991 | 172.092991 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 564 | 53.084348 | 172.092992 | 172.092992 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 822 frames (411 from 52:54:00:38:bd:01, 411 from 52:54:00:e7:93:01), most in 10 s: 55, from 2.0928 s (quiet window), most in 1 s: 16 · pass.
- switch2:eth1 · 822 frames (411 from 52:54:00:38:bd:01, 411 from 52:54:00:e7:93:01), most in 10 s: 55, from 2.0928 s (quiet window), most in 1 s: 16 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 345 samples, 0 unreachable, longest interval 0.503051 s.
- switch2 · 345 samples, 0 unreachable, longest interval 0.501764 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.183 | 3.817 | 189 | 135 |
| switch1 | ether2 | -0.183 | 3.817 | 34 | 29 |
| switch1 | ether3 | -0.183 | 3.817 | 55 | 121 |
| switch1 | ether4 | -0.183 | 3.817 | 133 | 118 |
| switch1 | ether5 | -0.183 | 3.817 | 167 | 86 |
| switch1 | ether6 | -0.183 | 3.817 | 20 | 9 |
| switch1 | access1 | -0.183 | 3.817 | 167 | 86 |
| switch1 | access2 | -0.183 | 3.817 | 20 | 9 |
| switch1 | bridge | -0.183 | 3.817 | 0 | 3 |
| switch1 | host1 | -0.183 | 3.817 | 55 | 121 |
| switch1 | host2 | -0.183 | 3.817 | 133 | 118 |
| switch1 | lo | -0.183 | 3.817 | 1 | 1 |
| switch1 | mgmt | -0.183 | 3.817 | 191 | 135 |
| switch2 | ether1 | -0.182 | 3.818 | 179 | 124 |
| switch2 | ether2 | -0.182 | 3.818 | 29 | 34 |
| switch2 | ether3 | -0.182 | 3.818 | 131 | 42 |
| switch2 | ether4 | -0.182 | 3.818 | 54 | 44 |
| switch2 | ether5 | -0.182 | 3.818 | 13 | 84 |
| switch2 | ether6 | -0.182 | 3.818 | 13 | 9 |
| switch2 | access1 | -0.182 | 3.818 | 13 | 84 |
| switch2 | access2 | -0.182 | 3.818 | 13 | 9 |
| switch2 | bridge | -0.182 | 3.818 | 0 | 3 |
| switch2 | host1 | -0.182 | 3.818 | 131 | 42 |
| switch2 | host2 | -0.182 | 3.818 | 54 | 44 |
| switch2 | lo | -0.182 | 3.818 | 1 | 1 |
| switch2 | mgmt | -0.182 | 3.818 | 181 | 124 |

**Confirm the starting path through access1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.817 | 13.817 | 178 | 124 |
| switch1 | ether2 | 3.817 | 13.817 | 26 | 22 |
| switch1 | ether3 | 3.817 | 13.817 | 107 | 302 |
| switch1 | ether4 | 3.817 | 13.817 | 302 | 301 |
| switch1 | ether5 | 3.817 | 13.817 | 400 | 204 |
| switch1 | ether6 | 3.817 | 13.817 | 13 | 9 |
| switch1 | access1 | 3.817 | 13.817 | 400 | 204 |
| switch1 | access2 | 3.817 | 13.817 | 13 | 9 |
| switch1 | host1 | 3.817 | 13.817 | 107 | 302 |
| switch1 | host2 | 3.817 | 13.817 | 302 | 301 |
| switch1 | mgmt | 3.817 | 13.817 | 178 | 123 |
| switch2 | ether1 | 3.818 | 13.818 | 172 | 125 |
| switch2 | ether2 | 3.818 | 13.818 | 22 | 26 |
| switch2 | ether3 | 3.818 | 13.818 | 301 | 108 |
| switch2 | ether4 | 3.818 | 13.818 | 106 | 107 |
| switch2 | ether5 | 3.818 | 13.818 | 11 | 204 |
| switch2 | ether6 | 3.818 | 13.818 | 10 | 9 |
| switch2 | access1 | 3.818 | 13.818 | 11 | 204 |
| switch2 | access2 | 3.818 | 13.818 | 10 | 9 |
| switch2 | host1 | 3.818 | 13.818 | 301 | 108 |
| switch2 | host2 | 3.818 | 13.818 | 106 | 107 |
| switch2 | mgmt | 3.818 | 13.818 | 172 | 125 |

**Select the host cable to access2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.817 | 17.817 | 78 | 52 |
| switch1 | ether2 | 13.817 | 17.817 | 13 | 12 |
| switch1 | ether3 | 13.817 | 17.817 | 46 | 119 |
| switch1 | ether4 | 13.817 | 17.817 | 123 | 120 |
| switch1 | ether5 | 13.817 | 17.817 | 19 | 11 |
| switch1 | ether6 | 13.817 | 17.817 | 143 | 77 |
| switch1 | access1 | 13.817 | 17.817 | 19 | 11 |
| switch1 | access2 | 13.817 | 17.817 | 143 | 77 |
| switch1 | host1 | 13.817 | 17.817 | 46 | 119 |
| switch1 | host2 | 13.817 | 17.817 | 123 | 120 |
| switch1 | mgmt | 13.817 | 17.817 | 78 | 52 |
| switch2 | ether1 | 13.818 | 17.818 | 79 | 54 |
| switch2 | ether2 | 13.818 | 17.818 | 12 | 13 |
| switch2 | ether3 | 13.818 | 17.818 | 120 | 43 |
| switch2 | ether4 | 13.818 | 17.818 | 44 | 43 |
| switch2 | ether5 | 13.818 | 17.818 | 5 | 10 |
| switch2 | ether6 | 13.818 | 17.818 | 3 | 76 |
| switch2 | access1 | 13.818 | 17.818 | 5 | 10 |
| switch2 | access2 | 13.818 | 17.818 | 3 | 76 |
| switch2 | host1 | 13.818 | 17.818 | 120 | 43 |
| switch2 | host2 | 13.818 | 17.818 | 44 | 43 |
| switch2 | mgmt | 13.818 | 17.818 | 79 | 53 |

**Keep the host on access2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.817 | 47.817 | 541 | 383 |
| switch1 | ether2 | 17.817 | 47.817 | 85 | 81 |
| switch1 | ether3 | 17.817 | 47.817 | 328 | 897 |
| switch1 | ether4 | 17.817 | 47.817 | 907 | 896 |
| switch1 | ether5 | 17.817 | 47.817 | 40 | 31 |
| switch1 | ether6 | 17.817 | 47.817 | 1195 | 610 |
| switch1 | access1 | 17.817 | 47.817 | 40 | 31 |
| switch1 | access2 | 17.817 | 47.817 | 1195 | 610 |
| switch1 | bridge | 17.817 | 47.817 | 0 | 3 |
| switch1 | host1 | 17.817 | 47.817 | 328 | 897 |
| switch1 | host2 | 17.817 | 47.817 | 907 | 896 |
| switch1 | lo | 17.817 | 47.817 | 1 | 1 |
| switch1 | mgmt | 17.817 | 47.817 | 543 | 385 |
| switch2 | ether1 | 17.818 | 47.818 | 553 | 387 |
| switch2 | ether2 | 17.818 | 47.818 | 81 | 85 |
| switch2 | ether3 | 17.818 | 47.818 | 908 | 321 |
| switch2 | ether4 | 17.818 | 47.818 | 328 | 319 |
| switch2 | ether5 | 17.818 | 47.818 | 35 | 31 |
| switch2 | ether6 | 17.818 | 47.818 | 37 | 611 |
| switch2 | access1 | 17.818 | 47.818 | 35 | 31 |
| switch2 | access2 | 17.818 | 47.818 | 37 | 611 |
| switch2 | bridge | 17.818 | 47.818 | 0 | 3 |
| switch2 | host1 | 17.818 | 47.818 | 908 | 321 |
| switch2 | host2 | 17.818 | 47.818 | 328 | 319 |
| switch2 | lo | 17.818 | 47.818 | 1 | 1 |
| switch2 | mgmt | 17.818 | 47.818 | 555 | 389 |

**Select the original host cable to access1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.817 | 51.817 | 73 | 53 |
| switch1 | ether2 | 47.817 | 51.817 | 13 | 12 |
| switch1 | ether3 | 47.817 | 51.817 | 46 | 118 |
| switch1 | ether4 | 47.817 | 51.817 | 124 | 120 |
| switch1 | ether5 | 47.817 | 51.817 | 143 | 77 |
| switch1 | ether6 | 47.817 | 51.817 | 20 | 12 |
| switch1 | access1 | 47.817 | 51.817 | 143 | 77 |
| switch1 | access2 | 47.817 | 51.817 | 20 | 12 |
| switch1 | host1 | 47.817 | 51.817 | 46 | 118 |
| switch1 | host2 | 47.817 | 51.817 | 124 | 120 |
| switch1 | mgmt | 47.817 | 51.817 | 74 | 53 |
| switch2 | ether1 | 47.818 | 51.818 | 73 | 52 |
| switch2 | ether2 | 47.818 | 51.818 | 12 | 13 |
| switch2 | ether3 | 47.818 | 51.818 | 121 | 42 |
| switch2 | ether4 | 47.818 | 51.818 | 45 | 42 |
| switch2 | ether5 | 47.818 | 51.818 | 3 | 76 |
| switch2 | ether6 | 47.818 | 51.818 | 5 | 10 |
| switch2 | access1 | 47.818 | 51.818 | 3 | 76 |
| switch2 | access2 | 47.818 | 51.818 | 5 | 10 |
| switch2 | host1 | 47.818 | 51.818 | 121 | 42 |
| switch2 | host2 | 47.818 | 51.818 | 45 | 42 |
| switch2 | mgmt | 47.818 | 51.818 | 73 | 52 |

**Check for a persistent sync storm after the return**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 51.817 | 171.817 | 2152 | 1506 |
| switch1 | ether2 | 51.817 | 171.817 | 332 | 324 |
| switch1 | ether3 | 51.817 | 171.817 | 1315 | 3582 |
| switch1 | ether4 | 51.817 | 171.817 | 3632 | 3587 |
| switch1 | ether5 | 51.817 | 171.817 | 4772 | 2444 |
| switch1 | ether6 | 51.817 | 171.817 | 151 | 127 |
| switch1 | access1 | 51.817 | 171.817 | 4772 | 2444 |
| switch1 | access2 | 51.817 | 171.817 | 151 | 127 |
| switch1 | bridge | 51.817 | 171.817 | 0 | 12 |
| switch1 | host1 | 51.817 | 171.817 | 1315 | 3582 |
| switch1 | host2 | 51.817 | 171.817 | 3632 | 3587 |
| switch1 | lo | 51.817 | 171.817 | 4 | 4 |
| switch1 | mgmt | 51.817 | 171.817 | 2159 | 1513 |
| switch2 | ether1 | 51.818 | 171.818 | 2149 | 1496 |
| switch2 | ether2 | 51.818 | 171.818 | 324 | 332 |
| switch2 | ether3 | 51.818 | 171.818 | 3632 | 1283 |
| switch2 | ether4 | 51.818 | 171.818 | 1317 | 1276 |
| switch2 | ether5 | 51.818 | 171.818 | 148 | 2442 |
| switch2 | ether6 | 51.818 | 171.818 | 141 | 127 |
| switch2 | access1 | 51.818 | 171.818 | 148 | 2442 |
| switch2 | access2 | 51.818 | 171.818 | 141 | 127 |
| switch2 | bridge | 51.818 | 171.818 | 0 | 12 |
| switch2 | host1 | 51.818 | 171.818 | 3632 | 1283 |
| switch2 | host2 | 51.818 | 171.818 | 1317 | 1276 |
| switch2 | lo | 51.818 | 171.818 | 4 | 4 |
| switch2 | mgmt | 51.818 | 171.818 | 2157 | 1503 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.235 | test | access-move started in lab medium-mlag-mac-move |
| -0.586 | state | lab state before the test, try 1: pass |
| -0.549 | access1 log | script,info networka access-move start |
| -0.520 | access2 log | script,info networka access-move start |
| -0.483 | switch1 log | script,info networka access-move start |
| -0.450 | switch2 log | script,info networka access-move start |
| -0.448 | switch log | marker 'networka access-move start' written on access1, access2, switch1, switch2 |
| -0.204 | state | check before the steps: pass |
| -0.204 | state | The two MLAG peers and both access switches run the selected version with spanning tree off. pass |
| -0.204 | state | Both peers are connected with switch1 as primary. pass |
| -0.204 | state | All four access uplinks collect and distribute. pass |
| -0.204 | state | The two directly connected hosts have both bond members available. pass |
| -0.183 | state | watching MLAG state on switch1, switch2 |
| -0.183 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.182 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.121 | capture | started at access1:eth3 |
| -0.121 | capture | started at access1:tap3 |
| -0.121 | capture | started at access2:eth3 |
| -0.121 | capture | started at access2:tap3 |
| -0.121 | capture | started at host1:bond0 |
| -0.121 | capture | started at host1:via-switch2 |
| -0.121 | capture | started at host2:bond0 |
| -0.121 | capture | started at mac-move-host:bond0 |
| -0.070 | capture | started at switch1:eth1 |
| -0.070 | capture | started at switch2:eth1 |
| -0.017 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.013 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.010 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.007 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.137 | quiet window | clean |
| 4.137 | step | Confirm the starting path through access1 |
| 14.145 | state | Confirm the starting path through access1 pass |
| 14.145 | step | Select the host cable to access2 |
| 14.148 | mobile host | mac-move-host:bond0 moves to eth2 |
| 18.160 | state | Select the host cable to access2 pass |
| 18.160 | step | Keep the host on access2 |
| 48.167 | state | Keep the host on access2 pass |
| 48.167 | step | Select the original host cable to access1 |
| 48.169 | mobile host | mac-move-host:bond0 moves to eth1 |
| 52.183 | state | Select the original host cable to access1 pass |
| 52.183 | step | Check for a persistent sync storm after the return |
| 172.190 | state | Check for a persistent sync storm after the return pass |
| 172.190 | state | MLAG-state sampling stopped |
| 172.190 | steps | last step ended |
| 173.069 | state | check after the steps: pass |
| 173.069 | state | The two MLAG peers and both access switches run the selected version with spanning tree off. pass |
| 173.069 | state | Both peers are connected with switch1 as primary. pass |
| 173.069 | state | All four access uplinks collect and distribute. pass |
| 173.069 | state | The two directly connected hosts have both bond members available. pass |
| 173.069 | streams | measurement ended; captures wait for final replies |
| 173.584 | stopped | captures and streams stopped |
| 173.614 | access1 log | script,info networka access-move end |
| 173.657 | access2 log | script,info networka access-move end |
| 173.689 | switch1 log | script,info networka access-move end |
| 173.724 | switch2 log | script,info networka access-move end |
| 173.725 | switch log | marker 'networka access-move end' written on access1, access2, switch1, switch2 |
