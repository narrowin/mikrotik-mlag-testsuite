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

- The gratuitous ARP reached access2:tap3 at 14.039 s from the start of the quiet window. access1:tap3 saw 0 further unicast frames addressed to the host.

**Select the original host cable to access1** · pass

- The gratuitous ARP reached access1:tap3 at 48.059 s from the start of the quiet window. access2:tap3 saw 0 further unicast frames addressed to the host.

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
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 390 | 4.046877 | 14.031839 | 14.031839 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 1 | 8.159283 | 8.159283 | 8.159283 | fail above the maximum of 0 |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.198612 | 13.207998 | 13.207998 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.198607 | 13.207995 | 13.207995 | pass |

## Frame counts · Keep the host on access2

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 1 | 25.567317 | 25.567317 | 25.567317 | fail above the maximum of 0 |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 1160 | 18.086878 | 48.046865 | 48.046865 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 18.195707 | 47.208062 | 47.208062 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 18.195703 | 47.208061 | 47.208061 | pass |

## Frame counts · Check for a persistent sync storm after the return

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 4637 | 52.094902 | 172.054894 | 172.054894 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 2 | 60.383385 | 130.015321 | 130.015321 | fail above the maximum of 0 |
| switch1:eth1 | eth.type == 0x88b5 | 576 | 52.195757 | 171.208039 | 171.208039 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 576 | 52.195749 | 171.208038 | 171.208038 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 840 frames (420 from 52:54:00:8b:25:01, 420 from 52:54:00:a1:c4:01), most in 10 s: 56, from 0.317168 s (quiet window), most in 1 s: 16 · pass.
- switch2:eth1 · 840 frames (420 from 52:54:00:8b:25:01, 420 from 52:54:00:a1:c4:01), most in 10 s: 56, from 0.317173 s (quiet window), most in 1 s: 16 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 345 samples, 0 unreachable, longest interval 0.500444 s.
- switch2 · 345 samples, 0 unreachable, longest interval 0.500792 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.226 | 3.774 | 187 | 132 |
| switch1 | ether2 | -0.226 | 3.774 | 38 | 33 |
| switch1 | ether3 | -0.226 | 3.774 | 56 | 122 |
| switch1 | ether4 | -0.226 | 3.774 | 134 | 119 |
| switch1 | ether5 | -0.226 | 3.774 | 166 | 86 |
| switch1 | ether6 | -0.226 | 3.774 | 19 | 11 |
| switch1 | access1 | -0.226 | 3.774 | 166 | 86 |
| switch1 | access2 | -0.226 | 3.774 | 19 | 11 |
| switch1 | bridge | -0.226 | 3.774 | 0 | 3 |
| switch1 | host1 | -0.226 | 3.774 | 56 | 122 |
| switch1 | host2 | -0.226 | 3.774 | 134 | 119 |
| switch1 | lo | -0.226 | 3.774 | 1 | 1 |
| switch1 | mgmt | -0.226 | 3.774 | 189 | 132 |
| switch2 | ether1 | -0.227 | 3.773 | 192 | 131 |
| switch2 | ether2 | -0.227 | 3.773 | 33 | 38 |
| switch2 | ether3 | -0.227 | 3.773 | 131 | 44 |
| switch2 | ether4 | -0.227 | 3.773 | 54 | 46 |
| switch2 | ether5 | -0.227 | 3.773 | 18 | 86 |
| switch2 | ether6 | -0.227 | 3.773 | 18 | 11 |
| switch2 | access1 | -0.227 | 3.773 | 18 | 86 |
| switch2 | access2 | -0.227 | 3.773 | 18 | 11 |
| switch2 | bridge | -0.227 | 3.773 | 0 | 3 |
| switch2 | host1 | -0.227 | 3.773 | 131 | 44 |
| switch2 | host2 | -0.227 | 3.773 | 54 | 46 |
| switch2 | lo | -0.227 | 3.773 | 1 | 1 |
| switch2 | mgmt | -0.227 | 3.773 | 194 | 130 |

**Confirm the starting path through access1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.774 | 13.774 | 168 | 124 |
| switch1 | ether2 | 3.774 | 13.774 | 28 | 24 |
| switch1 | ether3 | 3.774 | 13.774 | 107 | 300 |
| switch1 | ether4 | 3.774 | 13.774 | 301 | 300 |
| switch1 | ether5 | 3.774 | 13.774 | 397 | 203 |
| switch1 | ether6 | 3.774 | 13.774 | 13 | 9 |
| switch1 | access1 | 3.774 | 13.774 | 397 | 203 |
| switch1 | access2 | 3.774 | 13.774 | 13 | 9 |
| switch1 | host1 | 3.774 | 13.774 | 107 | 300 |
| switch1 | host2 | 3.774 | 13.774 | 301 | 300 |
| switch1 | mgmt | 3.774 | 13.774 | 168 | 123 |
| switch2 | ether1 | 3.773 | 13.773 | 168 | 120 |
| switch2 | ether2 | 3.773 | 13.773 | 24 | 28 |
| switch2 | ether3 | 3.773 | 13.773 | 299 | 108 |
| switch2 | ether4 | 3.773 | 13.773 | 106 | 107 |
| switch2 | ether5 | 3.773 | 13.773 | 11 | 202 |
| switch2 | ether6 | 3.773 | 13.773 | 11 | 9 |
| switch2 | access1 | 3.773 | 13.773 | 11 | 202 |
| switch2 | access2 | 3.773 | 13.773 | 11 | 9 |
| switch2 | host1 | 3.773 | 13.773 | 299 | 108 |
| switch2 | host2 | 3.773 | 13.773 | 106 | 107 |
| switch2 | mgmt | 3.773 | 13.773 | 168 | 120 |

**Select the host cable to access2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.774 | 17.774 | 77 | 53 |
| switch1 | ether2 | 13.774 | 17.774 | 13 | 12 |
| switch1 | ether3 | 13.774 | 17.774 | 45 | 120 |
| switch1 | ether4 | 13.774 | 17.774 | 122 | 119 |
| switch1 | ether5 | 13.774 | 17.774 | 18 | 9 |
| switch1 | ether6 | 13.774 | 17.774 | 148 | 78 |
| switch1 | access1 | 13.774 | 17.774 | 18 | 9 |
| switch1 | access2 | 13.774 | 17.774 | 148 | 78 |
| switch1 | host1 | 13.774 | 17.774 | 45 | 120 |
| switch1 | host2 | 13.774 | 17.774 | 122 | 119 |
| switch1 | mgmt | 13.774 | 17.774 | 77 | 53 |
| switch2 | ether1 | 13.773 | 17.773 | 77 | 54 |
| switch2 | ether2 | 13.773 | 17.773 | 12 | 13 |
| switch2 | ether3 | 13.773 | 17.773 | 122 | 42 |
| switch2 | ether4 | 13.773 | 17.773 | 44 | 42 |
| switch2 | ether5 | 13.773 | 17.773 | 5 | 10 |
| switch2 | ether6 | 13.773 | 17.773 | 3 | 77 |
| switch2 | access1 | 13.773 | 17.773 | 5 | 10 |
| switch2 | access2 | 13.773 | 17.773 | 3 | 77 |
| switch2 | host1 | 13.773 | 17.773 | 122 | 42 |
| switch2 | host2 | 13.773 | 17.773 | 44 | 42 |
| switch2 | mgmt | 13.773 | 17.773 | 77 | 54 |

**Keep the host on access2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.774 | 47.774 | 518 | 373 |
| switch1 | ether2 | 17.774 | 47.774 | 86 | 82 |
| switch1 | ether3 | 17.774 | 47.774 | 329 | 895 |
| switch1 | ether4 | 17.774 | 47.774 | 908 | 896 |
| switch1 | ether5 | 17.774 | 47.774 | 38 | 31 |
| switch1 | ether6 | 17.774 | 47.774 | 1191 | 610 |
| switch1 | access1 | 17.774 | 47.774 | 38 | 31 |
| switch1 | access2 | 17.774 | 47.774 | 1191 | 610 |
| switch1 | bridge | 17.774 | 47.774 | 0 | 3 |
| switch1 | host1 | 17.774 | 47.774 | 329 | 895 |
| switch1 | host2 | 17.774 | 47.774 | 908 | 896 |
| switch1 | lo | 17.774 | 47.774 | 1 | 1 |
| switch1 | mgmt | 17.774 | 47.774 | 520 | 375 |
| switch2 | ether1 | 17.773 | 47.773 | 525 | 370 |
| switch2 | ether2 | 17.773 | 47.773 | 82 | 86 |
| switch2 | ether3 | 17.773 | 47.773 | 906 | 320 |
| switch2 | ether4 | 17.773 | 47.773 | 328 | 318 |
| switch2 | ether5 | 17.773 | 47.773 | 35 | 31 |
| switch2 | ether6 | 17.773 | 47.773 | 37 | 609 |
| switch2 | access1 | 17.773 | 47.773 | 35 | 31 |
| switch2 | access2 | 17.773 | 47.773 | 37 | 609 |
| switch2 | bridge | 17.773 | 47.773 | 0 | 3 |
| switch2 | host1 | 17.773 | 47.773 | 906 | 320 |
| switch2 | host2 | 17.773 | 47.773 | 328 | 318 |
| switch2 | lo | 17.773 | 47.773 | 1 | 1 |
| switch2 | mgmt | 17.773 | 47.773 | 527 | 372 |

**Select the original host cable to access1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.774 | 51.774 | 74 | 56 |
| switch1 | ether2 | 47.774 | 51.774 | 13 | 12 |
| switch1 | ether3 | 47.774 | 51.774 | 45 | 118 |
| switch1 | ether4 | 47.774 | 51.774 | 122 | 119 |
| switch1 | ether5 | 47.774 | 51.774 | 145 | 78 |
| switch1 | ether6 | 47.774 | 51.774 | 19 | 10 |
| switch1 | access1 | 47.774 | 51.774 | 145 | 78 |
| switch1 | access2 | 47.774 | 51.774 | 19 | 10 |
| switch1 | host1 | 47.774 | 51.774 | 45 | 118 |
| switch1 | host2 | 47.774 | 51.774 | 122 | 119 |
| switch1 | mgmt | 47.774 | 51.774 | 74 | 56 |
| switch2 | ether1 | 47.773 | 51.773 | 72 | 55 |
| switch2 | ether2 | 47.773 | 51.773 | 12 | 13 |
| switch2 | ether3 | 47.773 | 51.773 | 123 | 45 |
| switch2 | ether4 | 47.773 | 51.773 | 45 | 43 |
| switch2 | ether5 | 47.773 | 51.773 | 6 | 78 |
| switch2 | ether6 | 47.773 | 51.773 | 6 | 10 |
| switch2 | access1 | 47.773 | 51.773 | 6 | 78 |
| switch2 | access2 | 47.773 | 51.773 | 6 | 10 |
| switch2 | host1 | 47.773 | 51.773 | 123 | 45 |
| switch2 | host2 | 47.773 | 51.773 | 45 | 43 |
| switch2 | mgmt | 47.773 | 51.773 | 72 | 55 |

**Check for a persistent sync storm after the return**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 51.774 | 171.774 | 2071 | 1472 |
| switch1 | ether2 | 51.774 | 171.774 | 340 | 332 |
| switch1 | ether3 | 51.774 | 171.774 | 1315 | 3584 |
| switch1 | ether4 | 51.774 | 171.774 | 3633 | 3588 |
| switch1 | ether5 | 51.774 | 171.774 | 4773 | 2445 |
| switch1 | ether6 | 51.774 | 171.774 | 149 | 127 |
| switch1 | access1 | 51.774 | 171.774 | 4773 | 2445 |
| switch1 | access2 | 51.774 | 171.774 | 149 | 127 |
| switch1 | bridge | 51.774 | 171.774 | 0 | 12 |
| switch1 | host1 | 51.774 | 171.774 | 1315 | 3584 |
| switch1 | host2 | 51.774 | 171.774 | 3633 | 3588 |
| switch1 | lo | 51.774 | 171.774 | 4 | 4 |
| switch1 | mgmt | 51.774 | 171.774 | 2079 | 1479 |
| switch2 | ether1 | 51.773 | 171.773 | 2065 | 1461 |
| switch2 | ether2 | 51.773 | 171.773 | 332 | 340 |
| switch2 | ether3 | 51.773 | 171.773 | 3636 | 1286 |
| switch2 | ether4 | 51.773 | 171.773 | 1318 | 1277 |
| switch2 | ether5 | 51.773 | 171.773 | 152 | 2446 |
| switch2 | ether6 | 51.773 | 171.773 | 143 | 127 |
| switch2 | access1 | 51.773 | 171.773 | 152 | 2446 |
| switch2 | access2 | 51.773 | 171.773 | 143 | 127 |
| switch2 | bridge | 51.773 | 171.773 | 0 | 12 |
| switch2 | host1 | 51.773 | 171.773 | 3636 | 1286 |
| switch2 | host2 | 51.773 | 171.773 | 1318 | 1277 |
| switch2 | lo | 51.773 | 171.773 | 4 | 4 |
| switch2 | mgmt | 51.773 | 171.773 | 2073 | 1468 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.214 | test | access-move started in lab medium-mlag-mac-move |
| -0.635 | state | lab state before the test, try 1: pass |
| -0.596 | access1 log | script,info networka access-move start |
| -0.557 | access2 log | script,info networka access-move start |
| -0.525 | switch1 log | script,info networka access-move start |
| -0.481 | switch2 log | script,info networka access-move start |
| -0.479 | switch log | marker 'networka access-move start' written on access1, access2, switch1, switch2 |
| -0.245 | state | check before the steps: pass |
| -0.245 | state | The two MLAG peers and both access switches run the selected version with spanning tree off. pass |
| -0.245 | state | Both peers are connected with switch1 as primary. pass |
| -0.245 | state | All four access uplinks collect and distribute. pass |
| -0.245 | state | The two directly connected hosts have both bond members available. pass |
| -0.227 | state | watching MLAG state on switch1, switch2 |
| -0.227 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.226 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.118 | capture | started at access1:eth3 |
| -0.118 | capture | started at access1:tap3 |
| -0.118 | capture | started at access2:eth3 |
| -0.117 | capture | started at access2:tap3 |
| -0.117 | capture | started at host1:bond0 |
| -0.117 | capture | started at host1:via-switch2 |
| -0.117 | capture | started at host2:bond0 |
| -0.117 | capture | started at mac-move-host:bond0 |
| -0.067 | capture | started at switch1:eth1 |
| -0.067 | capture | started at switch2:eth1 |
| -0.014 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.011 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.006 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.028 | quiet window | clean |
| 4.028 | step | Confirm the starting path through access1 |
| 14.035 | state | Confirm the starting path through access1 pass |
| 14.035 | step | Select the host cable to access2 |
| 14.037 | mobile host | mac-move-host:bond0 moves to eth2 |
| 18.048 | state | Select the host cable to access2 pass |
| 18.048 | step | Keep the host on access2 |
| 48.054 | state | Keep the host on access2 pass |
| 48.054 | step | Select the original host cable to access1 |
| 48.057 | mobile host | mac-move-host:bond0 moves to eth1 |
| 52.068 | state | Select the original host cable to access1 pass |
| 52.068 | step | Check for a persistent sync storm after the return |
| 172.073 | state | Check for a persistent sync storm after the return pass |
| 172.073 | state | MLAG-state sampling stopped |
| 172.074 | steps | last step ended |
| 172.959 | state | check after the steps: pass |
| 172.959 | state | The two MLAG peers and both access switches run the selected version with spanning tree off. pass |
| 172.959 | state | Both peers are connected with switch1 as primary. pass |
| 172.959 | state | All four access uplinks collect and distribute. pass |
| 172.959 | state | The two directly connected hosts have both bond members available. pass |
| 172.959 | streams | measurement ended; captures wait for final replies |
| 173.479 | stopped | captures and streams stopped |
| 173.501 | access1 log | script,info networka access-move end |
| 173.531 | access2 log | script,info networka access-move end |
| 173.578 | switch1 log | script,info networka access-move end |
| 173.608 | switch2 log | script,info networka access-move end |
| 173.612 | switch log | marker 'networka access-move end' written on access1, access2, switch1, switch2 |
