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

- The gratuitous ARP reached access2:tap3 at 14.021 s from the start of the quiet window. access1:tap3 saw 0 further unicast frames addressed to the host.

**Select the original host cable to access1** · pass

- The gratuitous ARP reached access1:tap3 at 48.040 s from the start of the quiet window. access2:tap3 saw 0 further unicast frames addressed to the host.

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
- host2-to-mac-move-host requests at access2:eth3 · 288 of 288 delivered pings.
- host2-to-mac-move-host replies at access2:eth3 · 288 of 288 delivered pings.
- mac-move-host-to-host1 requests at access2:eth3 · 289 of 289 delivered pings.
- mac-move-host-to-host1 replies at access2:eth3 · 289 of 289 delivered pings.
- mac-move-host-to-host2 requests at access2:eth3 · 288 of 288 delivered pings.
- mac-move-host-to-host2 replies at access2:eth3 · 288 of 288 delivered pings.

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
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 387 | 4.045929 | 13.933864 | 13.933864 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 1 | 8.614408 | 8.614408 | 8.614408 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 44 | 4.668602 | 13.669606 | 13.669606 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 44 | 4.668597 | 13.669604 | 13.669604 | pass |

## Frame counts · Keep the host on access2

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 1 | 26.022375 | 26.022375 | 26.022375 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 1157 | 18.077884 | 48.029919 | 48.029919 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 144 | 18.669606 | 47.669605 | 47.669605 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 144 | 18.669602 | 47.669605 | 47.669605 | pass |

## Frame counts · Check for a persistent sync storm after the return

Seconds from the start of the quiet window. The last match before the end can be in an earlier step.

| Point | Match | Frames | First (s) | Last (s) | Last before end (s) | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| access1:eth3 | eth.src == 02:00:00:11:00:50 | 4629 | 52.085869 | 172.013868 | 172.013868 | pass |
| access2:eth3 | eth.src == 02:00:00:11:00:50 | 2 | 59.814814 | 125.350419 | 125.350419 | pass |
| switch1:eth1 | eth.type == 0x88b5 | 572 | 52.669759 | 171.669846 | 171.669846 | pass |
| switch2:eth1 | eth.type == 0x88b5 | 572 | 52.669763 | 171.669848 | 171.669848 | pass |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 824 frames (412 from 52:54:00:7f:0b:01, 412 from 52:54:00:97:ca:01), most in 10 s: 56, from 62.6702 s (Check for a persistent sync storm after the return), most in 1 s: 12 · pass.
- switch2:eth1 · 824 frames (412 from 52:54:00:7f:0b:01, 412 from 52:54:00:97:ca:01), most in 10 s: 56, from 62.6702 s (Check for a persistent sync storm after the return), most in 1 s: 12 · pass.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 345 samples, 0 unreachable, longest interval 0.500129 s.
- switch2 · 345 samples, 0 unreachable, longest interval 0.500361 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.224 | 3.776 | 197 | 138 |
| switch1 | ether2 | -0.224 | 3.776 | 27 | 22 |
| switch1 | ether3 | -0.224 | 3.776 | 53 | 120 |
| switch1 | ether4 | -0.224 | 3.776 | 131 | 117 |
| switch1 | ether5 | -0.224 | 3.776 | 162 | 85 |
| switch1 | ether6 | -0.224 | 3.776 | 18 | 5 |
| switch1 | access1 | -0.224 | 3.776 | 162 | 85 |
| switch1 | access2 | -0.224 | 3.776 | 18 | 5 |
| switch1 | bridge | -0.224 | 3.776 | 0 | 3 |
| switch1 | host1 | -0.224 | 3.776 | 53 | 120 |
| switch1 | host2 | -0.224 | 3.776 | 131 | 117 |
| switch1 | lo | -0.224 | 3.776 | 1 | 1 |
| switch1 | mgmt | -0.224 | 3.776 | 199 | 138 |
| switch2 | ether1 | -0.224 | 3.776 | 191 | 132 |
| switch2 | ether2 | -0.224 | 3.776 | 22 | 27 |
| switch2 | ether3 | -0.224 | 3.776 | 127 | 43 |
| switch2 | ether4 | -0.224 | 3.776 | 50 | 45 |
| switch2 | ether5 | -0.224 | 3.776 | 14 | 83 |
| switch2 | ether6 | -0.224 | 3.776 | 17 | 5 |
| switch2 | access1 | -0.224 | 3.776 | 14 | 83 |
| switch2 | access2 | -0.224 | 3.776 | 17 | 5 |
| switch2 | bridge | -0.224 | 3.776 | 0 | 3 |
| switch2 | host1 | -0.224 | 3.776 | 127 | 43 |
| switch2 | host2 | -0.224 | 3.776 | 50 | 45 |
| switch2 | lo | -0.224 | 3.776 | 1 | 1 |
| switch2 | mgmt | -0.224 | 3.776 | 193 | 132 |

**Confirm the starting path through access1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.776 | 13.776 | 174 | 128 |
| switch1 | ether2 | 3.776 | 13.776 | 26 | 22 |
| switch1 | ether3 | 3.776 | 13.776 | 107 | 300 |
| switch1 | ether4 | 3.776 | 13.776 | 301 | 300 |
| switch1 | ether5 | 3.776 | 13.776 | 397 | 204 |
| switch1 | ether6 | 3.776 | 13.776 | 13 | 9 |
| switch1 | access1 | 3.776 | 13.776 | 397 | 204 |
| switch1 | access2 | 3.776 | 13.776 | 13 | 9 |
| switch1 | host1 | 3.776 | 13.776 | 107 | 300 |
| switch1 | host2 | 3.776 | 13.776 | 301 | 300 |
| switch1 | mgmt | 3.776 | 13.776 | 174 | 127 |
| switch2 | ether1 | 3.776 | 13.776 | 171 | 125 |
| switch2 | ether2 | 3.776 | 13.776 | 22 | 26 |
| switch2 | ether3 | 3.776 | 13.776 | 299 | 107 |
| switch2 | ether4 | 3.776 | 13.776 | 106 | 106 |
| switch2 | ether5 | 3.776 | 13.776 | 11 | 203 |
| switch2 | ether6 | 3.776 | 13.776 | 9 | 9 |
| switch2 | access1 | 3.776 | 13.776 | 11 | 203 |
| switch2 | access2 | 3.776 | 13.776 | 9 | 9 |
| switch2 | host1 | 3.776 | 13.776 | 299 | 107 |
| switch2 | host2 | 3.776 | 13.776 | 106 | 106 |
| switch2 | mgmt | 3.776 | 13.776 | 170 | 124 |

**Select the host cable to access2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 13.776 | 17.776 | 78 | 56 |
| switch1 | ether2 | 13.776 | 17.776 | 13 | 12 |
| switch1 | ether3 | 13.776 | 17.776 | 44 | 120 |
| switch1 | ether4 | 13.776 | 17.776 | 121 | 119 |
| switch1 | ether5 | 13.776 | 17.776 | 15 | 7 |
| switch1 | ether6 | 13.776 | 17.776 | 151 | 79 |
| switch1 | access1 | 13.776 | 17.776 | 15 | 7 |
| switch1 | access2 | 13.776 | 17.776 | 151 | 79 |
| switch1 | host1 | 13.776 | 17.776 | 44 | 120 |
| switch1 | host2 | 13.776 | 17.776 | 121 | 119 |
| switch1 | mgmt | 13.776 | 17.776 | 78 | 56 |
| switch2 | ether1 | 13.776 | 17.776 | 79 | 59 |
| switch2 | ether2 | 13.776 | 17.776 | 12 | 13 |
| switch2 | ether3 | 13.776 | 17.776 | 121 | 42 |
| switch2 | ether4 | 13.776 | 17.776 | 43 | 42 |
| switch2 | ether5 | 13.776 | 17.776 | 6 | 7 |
| switch2 | ether6 | 13.776 | 17.776 | 4 | 79 |
| switch2 | access1 | 13.776 | 17.776 | 6 | 7 |
| switch2 | access2 | 13.776 | 17.776 | 4 | 79 |
| switch2 | host1 | 13.776 | 17.776 | 121 | 42 |
| switch2 | host2 | 13.776 | 17.776 | 43 | 42 |
| switch2 | mgmt | 13.776 | 17.776 | 79 | 58 |

**Keep the host on access2**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.776 | 47.776 | 524 | 383 |
| switch1 | ether2 | 17.776 | 47.776 | 86 | 82 |
| switch1 | ether3 | 17.776 | 47.776 | 329 | 896 |
| switch1 | ether4 | 17.776 | 47.776 | 909 | 898 |
| switch1 | ether5 | 17.776 | 47.776 | 38 | 32 |
| switch1 | ether6 | 17.776 | 47.776 | 1192 | 612 |
| switch1 | access1 | 17.776 | 47.776 | 38 | 32 |
| switch1 | access2 | 17.776 | 47.776 | 1192 | 612 |
| switch1 | bridge | 17.776 | 47.776 | 0 | 3 |
| switch1 | host1 | 17.776 | 47.776 | 329 | 896 |
| switch1 | host2 | 17.776 | 47.776 | 909 | 898 |
| switch1 | lo | 17.776 | 47.776 | 1 | 1 |
| switch1 | mgmt | 17.776 | 47.776 | 526 | 385 |
| switch2 | ether1 | 17.776 | 47.776 | 534 | 383 |
| switch2 | ether2 | 17.776 | 47.776 | 82 | 86 |
| switch2 | ether3 | 17.776 | 47.776 | 905 | 320 |
| switch2 | ether4 | 17.776 | 47.776 | 328 | 319 |
| switch2 | ether5 | 17.776 | 47.776 | 35 | 32 |
| switch2 | ether6 | 17.776 | 47.776 | 36 | 609 |
| switch2 | access1 | 17.776 | 47.776 | 35 | 32 |
| switch2 | access2 | 17.776 | 47.776 | 36 | 609 |
| switch2 | bridge | 17.776 | 47.776 | 0 | 3 |
| switch2 | host1 | 17.776 | 47.776 | 905 | 320 |
| switch2 | host2 | 17.776 | 47.776 | 328 | 319 |
| switch2 | lo | 17.776 | 47.776 | 1 | 1 |
| switch2 | mgmt | 17.776 | 47.776 | 536 | 385 |

**Select the original host cable to access1**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.776 | 51.776 | 75 | 57 |
| switch1 | ether2 | 47.776 | 51.776 | 11 | 10 |
| switch1 | ether3 | 47.776 | 51.776 | 45 | 119 |
| switch1 | ether4 | 47.776 | 51.776 | 121 | 118 |
| switch1 | ether5 | 47.776 | 51.776 | 145 | 77 |
| switch1 | ether6 | 47.776 | 51.776 | 17 | 9 |
| switch1 | access1 | 47.776 | 51.776 | 145 | 77 |
| switch1 | access2 | 47.776 | 51.776 | 17 | 9 |
| switch1 | host1 | 47.776 | 51.776 | 45 | 119 |
| switch1 | host2 | 47.776 | 51.776 | 121 | 118 |
| switch1 | mgmt | 47.776 | 51.776 | 75 | 57 |
| switch2 | ether1 | 47.776 | 51.776 | 72 | 55 |
| switch2 | ether2 | 47.776 | 51.776 | 10 | 11 |
| switch2 | ether3 | 47.776 | 51.776 | 123 | 44 |
| switch2 | ether4 | 47.776 | 51.776 | 45 | 43 |
| switch2 | ether5 | 47.776 | 51.776 | 5 | 77 |
| switch2 | ether6 | 47.776 | 51.776 | 6 | 10 |
| switch2 | access1 | 47.776 | 51.776 | 5 | 77 |
| switch2 | access2 | 47.776 | 51.776 | 6 | 10 |
| switch2 | host1 | 47.776 | 51.776 | 123 | 44 |
| switch2 | host2 | 47.776 | 51.776 | 45 | 43 |
| switch2 | mgmt | 47.776 | 51.776 | 72 | 55 |

**Check for a persistent sync storm after the return**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 51.776 | 171.776 | 2066 | 1478 |
| switch1 | ether2 | 51.776 | 171.776 | 340 | 332 |
| switch1 | ether3 | 51.776 | 171.776 | 1315 | 3580 |
| switch1 | ether4 | 51.776 | 171.776 | 3631 | 3585 |
| switch1 | ether5 | 51.776 | 171.776 | 4769 | 2443 |
| switch1 | ether6 | 51.776 | 171.776 | 150 | 126 |
| switch1 | access1 | 51.776 | 171.776 | 4769 | 2443 |
| switch1 | access2 | 51.776 | 171.776 | 150 | 126 |
| switch1 | bridge | 51.776 | 171.776 | 0 | 12 |
| switch1 | host1 | 51.776 | 171.776 | 1315 | 3580 |
| switch1 | host2 | 51.776 | 171.776 | 3631 | 3585 |
| switch1 | lo | 51.776 | 171.776 | 4 | 4 |
| switch1 | mgmt | 51.776 | 171.776 | 2074 | 1485 |
| switch2 | ether1 | 51.776 | 171.776 | 2079 | 1501 |
| switch2 | ether2 | 51.776 | 171.776 | 332 | 340 |
| switch2 | ether3 | 51.776 | 171.776 | 3628 | 1279 |
| switch2 | ether4 | 51.776 | 171.776 | 1316 | 1274 |
| switch2 | ether5 | 51.776 | 171.776 | 148 | 2439 |
| switch2 | ether6 | 51.776 | 171.776 | 143 | 127 |
| switch2 | access1 | 51.776 | 171.776 | 148 | 2439 |
| switch2 | access2 | 51.776 | 171.776 | 143 | 127 |
| switch2 | bridge | 51.776 | 171.776 | 0 | 12 |
| switch2 | host1 | 51.776 | 171.776 | 3628 | 1279 |
| switch2 | host2 | 51.776 | 171.776 | 1316 | 1274 |
| switch2 | lo | 51.776 | 171.776 | 4 | 4 |
| switch2 | mgmt | 51.776 | 171.776 | 2087 | 1508 |

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.189 | test | access-move started in lab medium-mlag-mac-move |
| -0.631 | state | lab state before the test, try 1: pass |
| -0.606 | access1 log | script,info networka access-move start |
| -0.567 | access2 log | script,info networka access-move start |
| -0.531 | switch1 log | script,info networka access-move start |
| -0.499 | switch2 log | script,info networka access-move start |
| -0.495 | switch log | marker 'networka access-move start' written on access1, access2, switch1, switch2 |
| -0.243 | state | check before the steps: pass |
| -0.243 | state | The two MLAG peers and both access switches run the selected version with spanning tree off. pass |
| -0.243 | state | Both peers are connected with switch1 as primary. pass |
| -0.243 | state | All four access uplinks collect and distribute. pass |
| -0.243 | state | The two directly connected hosts have both bond members available. pass |
| -0.225 | state | watching MLAG state on switch1, switch2 |
| -0.224 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.224 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.066 | capture | started at access1:eth3 |
| -0.066 | capture | started at access1:tap3 |
| -0.066 | capture | started at access2:eth3 |
| -0.066 | capture | started at access2:tap3 |
| -0.066 | capture | started at host1:bond0 |
| -0.066 | capture | started at host1:via-switch2 |
| -0.066 | capture | started at host2:bond0 |
| -0.066 | capture | started at mac-move-host:bond0 |
| -0.066 | capture | started at switch1:eth1 |
| -0.066 | capture | started at switch2:eth1 |
| -0.013 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.011 | host2-to-mac-move-host | started from host2:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.008 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.006 | mac-move-host-to-host2 | started from mac-move-host:bond0 to host2:bond0 at 10.110.0.12 |
| -0.003 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| -0.001 | host1-via-switch2-to-host2 | started from host1:via-switch2 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 4.011 | quiet window | clean |
| 4.011 | step | Confirm the starting path through access1 |
| 14.017 | state | Confirm the starting path through access1 pass |
| 14.017 | step | Select the host cable to access2 |
| 14.019 | mobile host | mac-move-host:bond0 moves to eth2 |
| 18.029 | state | Select the host cable to access2 pass |
| 18.029 | step | Keep the host on access2 |
| 48.036 | state | Keep the host on access2 pass |
| 48.036 | step | Select the original host cable to access1 |
| 48.038 | mobile host | mac-move-host:bond0 moves to eth1 |
| 52.048 | state | Select the original host cable to access1 pass |
| 52.048 | step | Check for a persistent sync storm after the return |
| 172.054 | state | Check for a persistent sync storm after the return pass |
| 172.054 | state | MLAG-state sampling stopped |
| 172.055 | steps | last step ended |
| 172.939 | state | check after the steps: pass |
| 172.939 | state | The two MLAG peers and both access switches run the selected version with spanning tree off. pass |
| 172.939 | state | Both peers are connected with switch1 as primary. pass |
| 172.939 | state | All four access uplinks collect and distribute. pass |
| 172.939 | state | The two directly connected hosts have both bond members available. pass |
| 172.939 | streams | measurement ended; captures wait for final replies |
| 173.455 | stopped | captures and streams stopped |
| 173.491 | access1 log | script,info networka access-move end |
| 173.537 | access2 log | script,info networka access-move end |
| 173.565 | switch1 log | script,info networka access-move end |
| 173.602 | switch2 log | script,info networka access-move end |
| 173.612 | switch log | marker 'networka access-move end' written on access1, access2, switch1, switch2 |
