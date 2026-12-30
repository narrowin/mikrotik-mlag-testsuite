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

- The gratuitous ARP reached access2:tap3 at 14.074 s from the start of the quiet window. access1:tap3 saw 0 further unicast frames addressed to the host.

**Select the original host cable to access1** · pass

- The gratuitous ARP reached access1:tap3 at 48.094 s from the start of the quiet window. access2:tap3 saw 0 further unicast frames addressed to the host.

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
- host1-to-mac-move-host requests at access2:eth3 · 288 of 288 delivered pings.
- host1-to-mac-move-host replies at access2:eth3 · 288 of 288 delivered pings.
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
- host2-to-mac-move-host requests at access1:eth3 · 1153 of 1153 delivered pings.
- host2-to-mac-move-host replies at access1:eth3 · 1153 of 1153 delivered pings.
- mac-move-host-to-host1 requests at access1:eth3 · 1153 of 1153 delivered pings.
- mac-move-host-to-host1 replies at access1:eth3 · 1153 of 1153 delivered pings.
- mac-move-host-to-host2 requests at access1:eth3 · 1153 of 1153 delivered pings.
- mac-move-host-to-host2 replies at access1:eth3 · 1153 of 1153 delivered pings.

## Frame counts · Confirm the starting path through access1

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 387 | 4.140596 | 14.036368 | 14.036368 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 1 | 6.284939 | 6.284939 | 6.284939 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 48 | 4.184709 | 13.275097 | 13.275097 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 48 | 4.184719 | 13.275096 | 13.275096 | pass |

## Frame counts · Keep the host on access2

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 1 | 21.132899 | 21.132899 | 21.132899 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 1159 | 18.084603 | 48.044371 | 48.044371 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 18.271305 | 47.285567 | 47.285567 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 18.271295 | 47.285564 | 47.285564 | pass |

## Frame counts · Check for a persistent sync storm after the return

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 4630 | 52.188731 | 172.100668 | 172.100668 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 1 | 111.24486 | 111.24486 | 111.24486 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 560 | 52.271453 | 171.274885 | 171.274885 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 560 | 52.271442 | 171.27488 | 171.27488 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 820 frames (410 from 52:54:00:15:10:01, 410 from 52:54:00:22:99:01), most in 10 s: 52, from 0.182571 s (quiet window), most in 1 s: 12 · pass.
- switch2:eth1 · 820 frames (410 from 52:54:00:15:10:01, 410 from 52:54:00:22:99:01), most in 10 s: 52, from 0.18257 s (quiet window), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 345 samples, 0 unreachable, longest interval 0.500096 s.
- switch2 · 345 samples, 0 unreachable, longest interval 0.500133 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.129 | 3.871 | 186 | 133 |
| switch1 | ether2 | -0.129 | 3.871 | 59 | 37 |
| switch1 | ether3 | -0.129 | 3.871 | 68 | 136 |
| switch1 | ether4 | -0.129 | 3.871 | 151 | 130 |
| switch1 | ether5 | -0.129 | 3.871 | 189 | 95 |
| switch1 | ether6 | -0.129 | 3.871 | 43 | 13 |
| switch1 | access1 | -0.129 | 3.871 | 189 | 95 |
| switch1 | access2 | -0.129 | 3.871 | 43 | 13 |
| switch1 | bridge | -0.129 | 3.871 | 0 | 3 |
| switch1 | host1 | -0.129 | 3.871 | 68 | 136 |
| switch1 | host2 | -0.129 | 3.871 | 151 | 130 |
| switch1 | lo | -0.129 | 3.871 | 1 | 1 |
| switch1 | mgmt | -0.129 | 3.871 | 188 | 127 |
| switch2 | ether1 | -0.129 | 3.871 | 184 | 135 |
| switch2 | ether2 | -0.129 | 3.871 | 37 | 52 |
| switch2 | ether3 | -0.129 | 3.871 | 136 | 47 |
| switch2 | ether4 | -0.129 | 3.871 | 57 | 49 |
| switch2 | ether5 | -0.129 | 3.871 | 16 | 89 |
| switch2 | ether6 | -0.129 | 3.871 | 16 | 12 |
| switch2 | access1 | -0.129 | 3.871 | 16 | 89 |
| switch2 | access2 | -0.129 | 3.871 | 16 | 12 |
| switch2 | bridge | -0.129 | 3.871 | 0 | 3 |
| switch2 | host1 | -0.129 | 3.871 | 136 | 47 |
| switch2 | host2 | -0.129 | 3.871 | 57 | 49 |
| switch2 | lo | -0.129 | 3.871 | 1 | 1 |
| switch2 | mgmt | -0.129 | 3.871 | 186 | 131 |

**Confirm the starting path through access1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.871 | 13.871 | 175 | 126 |
| switch1 | ether2 | 3.871 | 13.871 | 28 | 24 |
| switch1 | ether3 | 3.871 | 13.871 | 107 | 300 |
| switch1 | ether4 | 3.871 | 13.871 | 301 | 300 |
| switch1 | ether5 | 3.871 | 13.871 | 398 | 203 |
| switch1 | ether6 | 3.871 | 13.871 | 13 | 9 |
| switch1 | access1 | 3.871 | 13.871 | 398 | 203 |
| switch1 | access2 | 3.871 | 13.871 | 13 | 9 |
| switch1 | host1 | 3.871 | 13.871 | 107 | 300 |
| switch1 | host2 | 3.871 | 13.871 | 301 | 300 |
| switch1 | mgmt | 3.871 | 13.871 | 174 | 124 |
| switch2 | ether1 | 3.871 | 13.871 | 172 | 119 |
| switch2 | ether2 | 3.871 | 13.871 | 24 | 28 |
| switch2 | ether3 | 3.871 | 13.871 | 299 | 108 |
| switch2 | ether4 | 3.871 | 13.871 | 106 | 107 |
| switch2 | ether5 | 3.871 | 13.871 | 10 | 202 |
| switch2 | ether6 | 3.871 | 13.871 | 9 | 9 |
| switch2 | access1 | 3.871 | 13.871 | 10 | 202 |
| switch2 | access2 | 3.871 | 13.871 | 9 | 9 |
| switch2 | host1 | 3.871 | 13.871 | 299 | 108 |
| switch2 | host2 | 3.871 | 13.871 | 106 | 107 |
| switch2 | mgmt | 3.871 | 13.871 | 171 | 118 |

**Select the host cable to access2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.871 | 17.871 | 79 | 54 |
| switch1 | ether2 | 13.871 | 17.871 | 13 | 12 |
| switch1 | ether3 | 13.871 | 17.871 | 45 | 119 |
| switch1 | ether4 | 13.871 | 17.871 | 121 | 118 |
| switch1 | ether5 | 13.871 | 17.871 | 15 | 8 |
| switch1 | ether6 | 13.871 | 17.871 | 149 | 79 |
| switch1 | access1 | 13.871 | 17.871 | 15 | 8 |
| switch1 | access2 | 13.871 | 17.871 | 149 | 79 |
| switch1 | host1 | 13.871 | 17.871 | 45 | 119 |
| switch1 | host2 | 13.871 | 17.871 | 121 | 118 |
| switch1 | mgmt | 13.871 | 17.871 | 79 | 54 |
| switch2 | ether1 | 13.871 | 17.871 | 80 | 56 |
| switch2 | ether2 | 13.871 | 17.871 | 12 | 13 |
| switch2 | ether3 | 13.871 | 17.871 | 121 | 42 |
| switch2 | ether4 | 13.871 | 17.871 | 44 | 42 |
| switch2 | ether5 | 13.871 | 17.871 | 6 | 8 |
| switch2 | ether6 | 13.871 | 17.871 | 4 | 79 |
| switch2 | access1 | 13.871 | 17.871 | 6 | 8 |
| switch2 | access2 | 13.871 | 17.871 | 4 | 79 |
| switch2 | host1 | 13.871 | 17.871 | 121 | 42 |
| switch2 | host2 | 13.871 | 17.871 | 44 | 42 |
| switch2 | mgmt | 13.871 | 17.871 | 80 | 56 |

**Keep the host on access2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.871 | 47.871 | 531 | 364 |
| switch1 | ether2 | 17.871 | 47.871 | 86 | 82 |
| switch1 | ether3 | 17.871 | 47.871 | 329 | 896 |
| switch1 | ether4 | 17.871 | 47.871 | 909 | 897 |
| switch1 | ether5 | 17.871 | 47.871 | 39 | 31 |
| switch1 | ether6 | 17.871 | 47.871 | 1194 | 611 |
| switch1 | access1 | 17.871 | 47.871 | 39 | 31 |
| switch1 | access2 | 17.871 | 47.871 | 1194 | 611 |
| switch1 | bridge | 17.871 | 47.871 | 0 | 3 |
| switch1 | host1 | 17.871 | 47.871 | 329 | 896 |
| switch1 | host2 | 17.871 | 47.871 | 909 | 897 |
| switch1 | lo | 17.871 | 47.871 | 1 | 1 |
| switch1 | mgmt | 17.871 | 47.871 | 533 | 366 |
| switch2 | ether1 | 17.871 | 47.871 | 530 | 362 |
| switch2 | ether2 | 17.871 | 47.871 | 82 | 86 |
| switch2 | ether3 | 17.871 | 47.871 | 909 | 322 |
| switch2 | ether4 | 17.871 | 47.871 | 330 | 320 |
| switch2 | ether5 | 17.871 | 47.871 | 34 | 31 |
| switch2 | ether6 | 17.871 | 47.871 | 36 | 610 |
| switch2 | access1 | 17.871 | 47.871 | 34 | 31 |
| switch2 | access2 | 17.871 | 47.871 | 36 | 610 |
| switch2 | bridge | 17.871 | 47.871 | 0 | 3 |
| switch2 | host1 | 17.871 | 47.871 | 909 | 322 |
| switch2 | host2 | 17.871 | 47.871 | 330 | 320 |
| switch2 | lo | 17.871 | 47.871 | 1 | 1 |
| switch2 | mgmt | 17.871 | 47.871 | 532 | 364 |

**Select the original host cable to access1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.871 | 51.871 | 77 | 59 |
| switch1 | ether2 | 47.871 | 51.871 | 15 | 12 |
| switch1 | ether3 | 47.871 | 51.871 | 47 | 118 |
| switch1 | ether4 | 47.871 | 51.871 | 122 | 119 |
| switch1 | ether5 | 47.871 | 51.871 | 149 | 80 |
| switch1 | ether6 | 47.871 | 51.871 | 17 | 8 |
| switch1 | access1 | 47.871 | 51.871 | 149 | 80 |
| switch1 | access2 | 47.871 | 51.871 | 17 | 8 |
| switch1 | host1 | 47.871 | 51.871 | 47 | 118 |
| switch1 | host2 | 47.871 | 51.871 | 122 | 119 |
| switch1 | mgmt | 47.871 | 51.871 | 77 | 59 |
| switch2 | ether1 | 47.871 | 51.871 | 72 | 50 |
| switch2 | ether2 | 47.871 | 51.871 | 12 | 15 |
| switch2 | ether3 | 47.871 | 51.871 | 120 | 42 |
| switch2 | ether4 | 47.871 | 51.871 | 44 | 42 |
| switch2 | ether5 | 47.871 | 51.871 | 4 | 78 |
| switch2 | ether6 | 47.871 | 51.871 | 6 | 8 |
| switch2 | access1 | 47.871 | 51.871 | 4 | 78 |
| switch2 | access2 | 47.871 | 51.871 | 6 | 8 |
| switch2 | host1 | 47.871 | 51.871 | 120 | 42 |
| switch2 | host2 | 47.871 | 51.871 | 44 | 42 |
| switch2 | mgmt | 47.871 | 51.871 | 72 | 50 |

**Check for a persistent sync storm after the return**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 51.871 | 171.871 | 2144 | 1467 |
| switch1 | ether2 | 51.871 | 171.871 | 330 | 324 |
| switch1 | ether3 | 51.871 | 171.871 | 1313 | 3582 |
| switch1 | ether4 | 51.871 | 171.871 | 3632 | 3587 |
| switch1 | ether5 | 51.871 | 171.871 | 4772 | 2444 |
| switch1 | ether6 | 51.871 | 171.871 | 149 | 126 |
| switch1 | access1 | 51.871 | 171.871 | 4772 | 2444 |
| switch1 | access2 | 51.871 | 171.871 | 149 | 126 |
| switch1 | bridge | 51.871 | 171.871 | 0 | 12 |
| switch1 | host1 | 51.871 | 171.871 | 1313 | 3582 |
| switch1 | host2 | 51.871 | 171.871 | 3632 | 3587 |
| switch1 | lo | 51.871 | 171.871 | 4 | 4 |
| switch1 | mgmt | 51.871 | 171.871 | 2152 | 1474 |
| switch2 | ether1 | 51.871 | 171.871 | 2125 | 1455 |
| switch2 | ether2 | 51.871 | 171.871 | 324 | 330 |
| switch2 | ether3 | 51.871 | 171.871 | 3637 | 1288 |
| switch2 | ether4 | 51.871 | 171.871 | 1321 | 1280 |
| switch2 | ether5 | 51.871 | 171.871 | 149 | 2443 |
| switch2 | ether6 | 51.871 | 171.871 | 141 | 126 |
| switch2 | access1 | 51.871 | 171.871 | 149 | 2443 |
| switch2 | access2 | 51.871 | 171.871 | 141 | 126 |
| switch2 | bridge | 51.871 | 171.871 | 0 | 12 |
| switch2 | host1 | 51.871 | 171.871 | 3637 | 1288 |
| switch2 | host2 | 51.871 | 171.871 | 1321 | 1280 |
| switch2 | lo | 51.871 | 171.871 | 4 | 4 |
| switch2 | mgmt | 51.871 | 171.871 | 2133 | 1462 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.114 | test | access-move started in lab medium-mlag-mac-move |
| -0.537 | state | lab state before the test, try 1: pass |
| -0.502 | access1 log | script,info networka access-move start |
| -0.472 | access2 log | script,info networka access-move start |
| -0.445 | switch1 log | script,info networka access-move start |
| -0.405 | switch2 log | script,info networka access-move start |
| -0.401 | switch log | marker 'networka access-move start' written on access1, access2, switch1, switch2 |
| -0.150 | state | check before the steps: pass |
| -0.150 | state | The two MLAG peers and both access switches run the selected version with spanning tree off. pass |
| -0.150 | state | Both peers are connected with switch1 as primary. pass |
| -0.150 | state | All four access uplinks collect and distribute. pass |
| -0.150 | state | The two directly connected hosts have both bond members available. pass |
| -0.130 | state | watching MLAG state on switch1, switch2 |
| -0.129 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.129 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.070 | capture | started at access1:eth3 |
| -0.070 | capture | started at access1:tap3 |
| -0.070 | capture | started at access2:eth3 |
| -0.070 | capture | started at access2:tap3 |
| -0.069 | capture | started at host1:bond0 |
| -0.069 | capture | started at host1:via-switch2 |
| -0.069 | capture | started at host2:bond0 |
| -0.069 | capture | started at mac-move-host:bond0 |
| -0.069 | capture | started at switch1:eth1 |
| -0.069 | capture | started at switch2:eth1 |
| -0.016 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.013 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.010 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.007 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.063 | quiet window | clean |
| 4.064 | step | Confirm the starting path through access1 |
| 14.069 | state | Confirm the starting path through access1 pass |
| 14.069 | step | Select the host cable to access2 |
| 14.072 | mobile host | mac-move-host:bond0 moves to eth2 |
| 18.083 | state | Select the host cable to access2 pass |
| 18.083 | step | Keep the host on access2 |
| 48.089 | state | Keep the host on access2 pass |
| 48.089 | step | Select the original host cable to access1 |
| 48.092 | mobile host | mac-move-host:bond0 moves to eth1 |
| 52.103 | state | Select the original host cable to access1 pass |
| 52.103 | step | Check for a persistent sync storm after the return |
| 172.109 | state | Check for a persistent sync storm after the return pass |
| 172.109 | state | MLAG-state sampling stopped |
| 172.109 | steps | last step ended |
| 172.993 | state | check after the steps: pass |
| 172.993 | state | The two MLAG peers and both access switches run the selected version with spanning tree off. pass |
| 172.993 | state | Both peers are connected with switch1 as primary. pass |
| 172.993 | state | All four access uplinks collect and distribute. pass |
| 172.993 | state | The two directly connected hosts have both bond members available. pass |
| 172.993 | streams | measurement ended; captures wait for final replies |
| 173.505 | stopped | captures and streams stopped |
| 173.540 | access1 log | script,info networka access-move end |
| 173.575 | access2 log | script,info networka access-move end |
| 173.608 | switch1 log | script,info networka access-move end |
| 173.655 | switch2 log | script,info networka access-move end |
| 173.661 | switch log | marker 'networka access-move end' written on access1, access2, switch1, switch2 |
