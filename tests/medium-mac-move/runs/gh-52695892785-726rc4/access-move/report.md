# PASS — access-move

Move one active-backup host between two access switches with separate MLAG bonds. Keep its MAC, IP and bidirectional traffic unchanged.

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

- The gratuitous ARP reached access2:tap3 at 14.134 s from the start of the quiet window. access1:tap3 saw 0 further unicast frames addressed to the host.

**Select the original host cable to access1** · pass

- The gratuitous ARP reached access1:tap3 at 48.155 s from the start of the quiet window. access2:tap3 saw 0 further unicast frames addressed to the host.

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

## Path check · Confirm the starting path through access1

**pass**
- host1-to-mac-move-host requests at access1:eth3 · 96 of 96 delivered pings.
- host1-to-mac-move-host replies at access1:eth3 · 96 of 96 delivered pings.
- host2-to-mac-move-host requests at access1:eth3 · 96 of 96 delivered pings.
- host2-to-mac-move-host replies at access1:eth3 · 96 of 96 delivered pings.
- mac-move-host-to-host1 requests at access1:eth3 · 96 of 96 delivered pings.
- mac-move-host-to-host1 replies at access1:eth3 · 96 of 96 delivered pings.
- mac-move-host-to-host2 requests at access1:eth3 · 96 of 96 delivered pings.
- mac-move-host-to-host2 replies at access1:eth3 · 96 of 96 delivered pings.

## Path check · Keep the host on access2

**pass**
- host1-to-mac-move-host requests at access2:eth3 · 289 of 289 delivered pings.
- host1-to-mac-move-host replies at access2:eth3 · 289 of 289 delivered pings.
- host2-to-mac-move-host requests at access2:eth3 · 289 of 289 delivered pings.
- host2-to-mac-move-host replies at access2:eth3 · 289 of 289 delivered pings.
- mac-move-host-to-host1 requests at access2:eth3 · 289 of 289 delivered pings.
- mac-move-host-to-host1 replies at access2:eth3 · 289 of 289 delivered pings.
- mac-move-host-to-host2 requests at access2:eth3 · 289 of 289 delivered pings.
- mac-move-host-to-host2 replies at access2:eth3 · 289 of 289 delivered pings.

## Path check · Check for a persistent sync storm after the return

**pass**
- host1-to-mac-move-host requests at access1:eth3 · 1154 of 1154 delivered pings.
- host1-to-mac-move-host replies at access1:eth3 · 1154 of 1154 delivered pings.
- host2-to-mac-move-host requests at access1:eth3 · 1154 of 1154 delivered pings.
- host2-to-mac-move-host replies at access1:eth3 · 1154 of 1154 delivered pings.
- mac-move-host-to-host1 requests at access1:eth3 · 1154 of 1154 delivered pings.
- mac-move-host-to-host1 replies at access1:eth3 · 1154 of 1154 delivered pings.
- mac-move-host-to-host2 requests at access1:eth3 · 1154 of 1154 delivered pings.
- mac-move-host-to-host2 replies at access1:eth3 · 1154 of 1154 delivered pings.

## Frame counts · Confirm the starting path through access1

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 387 | 4.147957 | 14.035931 | 14.035931 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 1 | 8.541122 | 8.541122 | 8.541122 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.542734 | 13.552629 | 13.552629 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.542722 | 13.552623 | 13.552623 | pass |

## Frame counts · Keep the host on access2

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 1 | 25.43636 | 25.43636 | 25.43636 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 1161 | 18.187946 | 48.147946 | 48.147946 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 18.540837 | 47.55266 | 47.55266 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 18.540827 | 47.552657 | 47.552657 | pass |

## Frame counts · Check for a persistent sync storm after the return

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 4631 | 52.195949 | 172.109104 | 172.109104 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 2 | 57.692412 | 119.645434 | 119.645434 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 574 | 52.54177 | 171.553315 | 171.553315 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 574 | 52.541761 | 171.553312 | 171.553312 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 838 frames (419 from 52:54:00:44:0a:01, 419 from 52:54:00:95:62:01), most in 10 s: 56, from -0.006957 s (before the quiet window), most in 1 s: 16 · pass.
- switch2:eth1 · 838 frames (419 from 52:54:00:44:0a:01, 419 from 52:54:00:95:62:01), most in 10 s: 56, from -0.006967 s (before the quiet window), most in 1 s: 16 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 346 samples, 0 unreachable, longest interval 0.500955 s.
- switch2 · 346 samples, 0 unreachable, longest interval 0.50096 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.442 | 4.058 | 186 | 132 |
| switch1 | ether2 | -0.442 | 4.058 | 31 | 26 |
| switch1 | ether3 | -0.442 | 4.058 | 50 | 114 |
| switch1 | ether4 | -0.442 | 4.058 | 123 | 112 |
| switch1 | ether5 | -0.442 | 4.058 | 162 | 76 |
| switch1 | ether6 | -0.442 | 4.058 | 18 | 9 |
| switch1 | access1 | -0.442 | 4.058 | 162 | 76 |
| switch1 | access2 | -0.442 | 4.058 | 18 | 9 |
| switch1 | bridge | -0.442 | 4.058 | 0 | 3 |
| switch1 | host1 | -0.442 | 4.058 | 50 | 114 |
| switch1 | host2 | -0.442 | 4.058 | 123 | 112 |
| switch1 | lo | -0.442 | 4.058 | 1 | 1 |
| switch1 | mgmt | -0.442 | 4.058 | 188 | 132 |
| switch2 | ether1 | -0.441 | 4.059 | 179 | 130 |
| switch2 | ether2 | -0.441 | 4.059 | 24 | 29 |
| switch2 | ether3 | -0.441 | 4.059 | 121 | 40 |
| switch2 | ether4 | -0.441 | 4.059 | 49 | 41 |
| switch2 | ether5 | -0.441 | 4.059 | 16 | 77 |
| switch2 | ether6 | -0.441 | 4.059 | 13 | 9 |
| switch2 | access1 | -0.441 | 4.059 | 16 | 77 |
| switch2 | access2 | -0.441 | 4.059 | 13 | 9 |
| switch2 | bridge | -0.441 | 4.059 | 0 | 3 |
| switch2 | host1 | -0.441 | 4.059 | 121 | 40 |
| switch2 | host2 | -0.441 | 4.059 | 49 | 41 |
| switch2 | lo | -0.441 | 4.059 | 1 | 1 |
| switch2 | mgmt | -0.441 | 4.059 | 181 | 129 |

**Confirm the starting path through access1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 4.058 | 14.058 | 172 | 123 |
| switch1 | ether2 | 4.058 | 14.058 | 28 | 24 |
| switch1 | ether3 | 4.058 | 14.058 | 107 | 300 |
| switch1 | ether4 | 4.058 | 14.058 | 301 | 300 |
| switch1 | ether5 | 4.058 | 14.058 | 397 | 203 |
| switch1 | ether6 | 4.058 | 14.058 | 14 | 9 |
| switch1 | access1 | 4.058 | 14.058 | 397 | 203 |
| switch1 | access2 | 4.058 | 14.058 | 14 | 9 |
| switch1 | host1 | 4.058 | 14.058 | 107 | 300 |
| switch1 | host2 | 4.058 | 14.058 | 301 | 300 |
| switch1 | mgmt | 4.058 | 14.058 | 172 | 122 |
| switch2 | ether1 | 4.059 | 14.059 | 173 | 120 |
| switch2 | ether2 | 4.059 | 14.059 | 24 | 28 |
| switch2 | ether3 | 4.059 | 14.059 | 299 | 108 |
| switch2 | ether4 | 4.059 | 14.059 | 106 | 107 |
| switch2 | ether5 | 4.059 | 14.059 | 10 | 202 |
| switch2 | ether6 | 4.059 | 14.059 | 10 | 9 |
| switch2 | access1 | 4.059 | 14.059 | 10 | 202 |
| switch2 | access2 | 4.059 | 14.059 | 10 | 9 |
| switch2 | host1 | 4.059 | 14.059 | 299 | 108 |
| switch2 | host2 | 4.059 | 14.059 | 106 | 107 |
| switch2 | mgmt | 4.059 | 14.059 | 173 | 120 |

**Select the host cable to access2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 14.058 | 18.058 | 76 | 47 |
| switch1 | ether2 | 14.058 | 18.058 | 13 | 12 |
| switch1 | ether3 | 14.058 | 18.058 | 45 | 117 |
| switch1 | ether4 | 14.058 | 18.058 | 121 | 117 |
| switch1 | ether5 | 14.058 | 18.058 | 29 | 15 |
| switch1 | ether6 | 14.058 | 18.058 | 132 | 71 |
| switch1 | access1 | 14.058 | 18.058 | 29 | 15 |
| switch1 | access2 | 14.058 | 18.058 | 132 | 71 |
| switch1 | host1 | 14.058 | 18.058 | 45 | 117 |
| switch1 | host2 | 14.058 | 18.058 | 121 | 117 |
| switch1 | mgmt | 14.058 | 18.058 | 76 | 47 |
| switch2 | ether1 | 14.059 | 18.059 | 77 | 50 |
| switch2 | ether2 | 14.059 | 18.059 | 12 | 13 |
| switch2 | ether3 | 14.059 | 18.059 | 120 | 41 |
| switch2 | ether4 | 14.059 | 18.059 | 44 | 41 |
| switch2 | ether5 | 14.059 | 18.059 | 6 | 14 |
| switch2 | ether6 | 14.059 | 18.059 | 4 | 71 |
| switch2 | access1 | 14.059 | 18.059 | 6 | 14 |
| switch2 | access2 | 14.059 | 18.059 | 4 | 71 |
| switch2 | host1 | 14.059 | 18.059 | 120 | 41 |
| switch2 | host2 | 14.059 | 18.059 | 44 | 41 |
| switch2 | mgmt | 14.059 | 18.059 | 77 | 50 |

**Keep the host on access2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 18.058 | 48.058 | 532 | 360 |
| switch1 | ether2 | 18.058 | 48.058 | 86 | 82 |
| switch1 | ether3 | 18.058 | 48.058 | 329 | 898 |
| switch1 | ether4 | 18.058 | 48.058 | 911 | 900 |
| switch1 | ether5 | 18.058 | 48.058 | 40 | 32 |
| switch1 | ether6 | 18.058 | 48.058 | 1198 | 613 |
| switch1 | access1 | 18.058 | 48.058 | 40 | 32 |
| switch1 | access2 | 18.058 | 48.058 | 1198 | 613 |
| switch1 | bridge | 18.058 | 48.058 | 0 | 3 |
| switch1 | host1 | 18.058 | 48.058 | 329 | 898 |
| switch1 | host2 | 18.058 | 48.058 | 911 | 900 |
| switch1 | lo | 18.058 | 48.058 | 1 | 1 |
| switch1 | mgmt | 18.058 | 48.058 | 534 | 362 |
| switch2 | ether1 | 18.059 | 48.059 | 533 | 364 |
| switch2 | ether2 | 18.059 | 48.059 | 82 | 86 |
| switch2 | ether3 | 18.059 | 48.059 | 909 | 322 |
| switch2 | ether4 | 18.059 | 48.059 | 330 | 321 |
| switch2 | ether5 | 18.059 | 48.059 | 35 | 32 |
| switch2 | ether6 | 18.059 | 48.059 | 36 | 610 |
| switch2 | access1 | 18.059 | 48.059 | 35 | 32 |
| switch2 | access2 | 18.059 | 48.059 | 36 | 610 |
| switch2 | bridge | 18.059 | 48.059 | 0 | 3 |
| switch2 | host1 | 18.059 | 48.059 | 909 | 322 |
| switch2 | host2 | 18.059 | 48.059 | 330 | 321 |
| switch2 | lo | 18.059 | 48.059 | 1 | 1 |
| switch2 | mgmt | 18.059 | 48.059 | 535 | 366 |

**Select the original host cable to access1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 48.058 | 52.058 | 75 | 53 |
| switch1 | ether2 | 48.058 | 52.058 | 14 | 12 |
| switch1 | ether3 | 48.058 | 52.058 | 45 | 119 |
| switch1 | ether4 | 48.058 | 52.058 | 122 | 118 |
| switch1 | ether5 | 48.058 | 52.058 | 132 | 70 |
| switch1 | ether6 | 48.058 | 52.058 | 31 | 16 |
| switch1 | access1 | 48.058 | 52.058 | 132 | 70 |
| switch1 | access2 | 48.058 | 52.058 | 31 | 16 |
| switch1 | host1 | 48.058 | 52.058 | 45 | 119 |
| switch1 | host2 | 48.058 | 52.058 | 122 | 118 |
| switch1 | mgmt | 48.058 | 52.058 | 75 | 53 |
| switch2 | ether1 | 48.059 | 52.059 | 75 | 57 |
| switch2 | ether2 | 48.059 | 52.059 | 12 | 14 |
| switch2 | ether3 | 48.059 | 52.059 | 121 | 43 |
| switch2 | ether4 | 48.059 | 52.059 | 44 | 42 |
| switch2 | ether5 | 48.059 | 52.059 | 4 | 70 |
| switch2 | ether6 | 48.059 | 52.059 | 5 | 16 |
| switch2 | access1 | 48.059 | 52.059 | 4 | 70 |
| switch2 | access2 | 48.059 | 52.059 | 5 | 16 |
| switch2 | host1 | 48.059 | 52.059 | 121 | 43 |
| switch2 | host2 | 48.059 | 52.059 | 44 | 42 |
| switch2 | mgmt | 48.059 | 52.059 | 75 | 57 |

**Check for a persistent sync storm after the return**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 52.058 | 172.058 | 2103 | 1415 |
| switch1 | ether2 | 52.058 | 172.058 | 338 | 331 |
| switch1 | ether3 | 52.058 | 172.058 | 1315 | 3580 |
| switch1 | ether4 | 52.058 | 172.058 | 3632 | 3587 |
| switch1 | ether5 | 52.058 | 172.058 | 4773 | 2446 |
| switch1 | ether6 | 52.058 | 172.058 | 151 | 127 |
| switch1 | access1 | 52.058 | 172.058 | 4773 | 2446 |
| switch1 | access2 | 52.058 | 172.058 | 151 | 127 |
| switch1 | bridge | 52.058 | 172.058 | 0 | 12 |
| switch1 | host1 | 52.058 | 172.058 | 1315 | 3580 |
| switch1 | host2 | 52.058 | 172.058 | 3632 | 3587 |
| switch1 | lo | 52.058 | 172.058 | 4 | 4 |
| switch1 | mgmt | 52.058 | 172.058 | 2111 | 1422 |
| switch2 | ether1 | 52.059 | 172.059 | 2117 | 1471 |
| switch2 | ether2 | 52.059 | 172.059 | 331 | 338 |
| switch2 | ether3 | 52.059 | 172.059 | 3633 | 1283 |
| switch2 | ether4 | 52.059 | 172.059 | 1320 | 1278 |
| switch2 | ether5 | 52.059 | 172.059 | 149 | 2440 |
| switch2 | ether6 | 52.059 | 172.059 | 144 | 127 |
| switch2 | access1 | 52.059 | 172.059 | 149 | 2440 |
| switch2 | access2 | 52.059 | 172.059 | 144 | 127 |
| switch2 | bridge | 52.059 | 172.059 | 0 | 12 |
| switch2 | host1 | 52.059 | 172.059 | 3633 | 1283 |
| switch2 | host2 | 52.059 | 172.059 | 1320 | 1278 |
| switch2 | lo | 52.059 | 172.059 | 4 | 4 |
| switch2 | mgmt | 52.059 | 172.059 | 2125 | 1478 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.441 | test | access-move started in lab medium-mlag-mac-move |
| -0.863 | state | lab state before the test, try 1: pass |
| -0.838 | access1 log | script,info networka access-move start |
| -0.811 | access2 log | script,info networka access-move start |
| -0.786 | switch1 log | script,info networka access-move start |
| -0.757 | switch2 log | script,info networka access-move start |
| -0.751 | switch log | marker 'networka access-move start' written on access1, access2, switch1, switch2 |
| -0.490 | state | check before the steps: pass |
| -0.490 | state | The two MLAG peers and both access switches run the selected version with spanning tree off. pass |
| -0.490 | state | Both peers are connected with switch1 as primary. pass |
| -0.490 | state | All four access uplinks collect and distribute. pass |
| -0.490 | state | The two directly connected hosts have both bond members available. pass |
| -0.442 | state | watching MLAG state on switch1, switch2 |
| -0.442 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.441 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.182 | capture | started at access1:eth3 |
| -0.182 | capture | started at access1:tap3 |
| -0.181 | capture | started at access2:eth3 |
| -0.181 | capture | started at access2:tap3 |
| -0.181 | capture | started at host1:bond0 |
| -0.181 | capture | started at host1:via-switch2 |
| -0.181 | capture | started at host2:bond0 |
| -0.181 | capture | started at mac-move-host:bond0 |
| -0.181 | capture | started at switch1:eth1 |
| -0.181 | capture | started at switch2:eth1 |
| -0.128 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.125 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.122 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.120 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.117 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.114 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.123 | quiet window | clean |
| 4.123 | step | Confirm the starting path through access1 |
| 14.129 | state | Confirm the starting path through access1 pass |
| 14.129 | step | Select the host cable to access2 |
| 14.131 | mobile host | mac-move-host:bond0 moves to eth2 |
| 18.143 | state | Select the host cable to access2 pass |
| 18.143 | step | Keep the host on access2 |
| 48.150 | state | Keep the host on access2 pass |
| 48.150 | step | Select the original host cable to access1 |
| 48.153 | mobile host | mac-move-host:bond0 moves to eth1 |
| 52.163 | state | Select the original host cable to access1 pass |
| 52.163 | step | Check for a persistent sync storm after the return |
| 172.169 | state | Check for a persistent sync storm after the return pass |
| 172.169 | state | MLAG-state sampling stopped |
| 172.169 | steps | last step ended |
| 173.033 | state | check after the steps: pass |
| 173.033 | state | The two MLAG peers and both access switches run the selected version with spanning tree off. pass |
| 173.033 | state | Both peers are connected with switch1 as primary. pass |
| 173.033 | state | All four access uplinks collect and distribute. pass |
| 173.033 | state | The two directly connected hosts have both bond members available. pass |
| 173.033 | streams | measurement ended; captures wait for final replies |
| 173.545 | stopped | captures and streams stopped |
| 173.575 | access1 log | script,info networka access-move end |
| 173.616 | access2 log | script,info networka access-move end |
| 173.654 | switch1 log | script,info networka access-move end |
| 173.697 | switch2 log | script,info networka access-move end |
| 173.706 | switch log | marker 'networka access-move end' written on access1, access2, switch1, switch2 |
