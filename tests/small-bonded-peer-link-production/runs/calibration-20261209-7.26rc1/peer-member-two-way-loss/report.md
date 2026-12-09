# FAIL — peer-member-two-way-loss

Drop every frame in both directions on peer bond member ether6 while carrier stays up, as a failing SFP does, for 120 s. Measure how long ether6 stays in the bond, whether MLAG stays connected and the traffic outage.

- Log rule must\_not 'peer link down' on every is fail: switch1, switch2 logged it.
- Log rule must\_not 'heartbeat timeout' on every is fail: switch1, switch2 logged it.
- Step ether6 loses every frame, 0 to 10 s is fail.
- Step ether6 loses every frame, 10 to 20 s is fail.
- Step ether6 loses every frame, 20 to 30 s is fail.
- Step ether6 loses every frame, 30 to 40 s is fail.
- Step ether6 loses every frame, 40 to 50 s is fail.
- Step ether6 loses every frame, 50 to 60 s is fail.
- Step ether6 loses every frame, 60 to 70 s is fail.
- Step ether6 loses every frame, 70 to 80 s is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Both peer bond members forwarding | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → mac-move-host:bond0 | 4 s | 244 at one ping every 100 ms | 77.7428 to 77.951 s | fail |
| ether6 loses every frame, 0 to 10 s | mac-move-host:bond0 → host1:bond0 | 4 s | 743 at one ping every 100 ms | 77.735 to 77.943 s | fail |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → mac-move-host:bond0 | 4 s | 244 at one ping every 100 ms | 77.7428 to 77.951 s | fail |
| ether6 loses every frame, 10 to 20 s | mac-move-host:bond0 → host1:bond0 | 4 s | 743 at one ping every 100 ms | 77.735 to 77.943 s | fail |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 244 pings recorded lost, 30 sent in this step (configured interval 100 ms) | 77.7428 to 77.951 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 20 to 30 s | mac-move-host:bond0 → host1:bond0 | 4 s | 743 at one ping every 100 ms | 77.735 to 77.943 s | fail |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 244 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 77.7428 to 77.951 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 30 to 40 s | mac-move-host:bond0 → host1:bond0 | 4 s | 743 at one ping every 100 ms | 77.735 to 77.943 s | fail |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 244 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 77.7428 to 77.951 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 40 to 50 s | mac-move-host:bond0 → host1:bond0 | 4 s | 743 at one ping every 100 ms | 77.735 to 77.943 s | fail |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 244 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 77.7428 to 77.951 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 50 to 60 s | mac-move-host:bond0 → host1:bond0 | 4 s | 743 at one ping every 100 ms | 77.735 to 77.943 s | fail |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 244 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 77.7428 to 77.951 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 60 to 70 s | mac-move-host:bond0 → host1:bond0 | 4 s | 743 at one ping every 100 ms | 77.735 to 77.943 s | fail |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 246 pings recorded lost, 43 sent in this step (configured interval 100 ms) | 77.7428 to 77.951 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 70 to 80 s | mac-move-host:bond0 → host1:bond0 | 4 s | 744 at one ping every 100 ms | 77.735 to 77.943 s | fail |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 90 to 100 s | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 90 to 100 s | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 90 to 100 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 100 to 110 s | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 100 to 110 s | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 100 to 110 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 110 to 120 s | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 110 to 120 s | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 110 to 120 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loss cleared | host1:bond0 → mac-move-host:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loss cleared | mac-move-host:bond0 → host1:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loss cleared | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Peer bond recovery | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**ether6 loses every frame, 0 to 10 s state** · fail
- ether6 keeps carrier and MLAG stays connected on both peers. · fail
  - switch1 mlag · expected {'connected': True}, observed {'connected': False}

**ether6 loses every frame, 110 to 120 s state** · pass
- ether6 keeps carrier, is out of the peer bond on both peers, ether2 forwards and MLAG stays connected. · pass

**quiet window** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → mac-move-host:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- mac-move-host:bond0 → host1:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## MLAG state

Diagnostic only, sampled every 1 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 161 samples, 0 unreachable, longest interval 1.0003 s.
- switch2 · 161 samples, 0 unreachable, longest interval 1.0007 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.123 | 3.877 | 39 | 29 |
| switch1 | ether3 | -0.123 | 3.877 | 42 | 117 |
| switch1 | ether4 | -0.123 | 3.877 | 41 | 41 |
| switch1 | ether6 | -0.123 | 3.877 | 86 | 10 |
| switch1 | host1 | -0.123 | 3.877 | 42 | 117 |
| switch1 | host2 | -0.123 | 3.877 | 41 | 41 |
| switch1 | mgmt | -0.123 | 3.877 | 39 | 29 |
| switch1 | peer-bond | -0.123 | 3.877 | 86 | 10 |
| switch2 | ether1 | -0.124 | 3.877 | 29 | 20 |
| switch2 | ether3 | -0.124 | 3.877 | 59 | 3 |
| switch2 | ether4 | -0.124 | 3.877 | 3 | 3 |
| switch2 | ether5 | -0.124 | 3.877 | 56 | 56 |
| switch2 | ether6 | -0.124 | 3.877 | 8 | 64 |
| switch2 | host1 | -0.124 | 3.877 | 80 | 3 |
| switch2 | host2 | -0.124 | 3.877 | 4 | 3 |
| switch2 | mgmt | -0.124 | 3.877 | 39 | 26 |
| switch2 | peer-bond | -0.124 | 3.877 | 10 | 86 |

**Both peer bond members forwarding**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.877 | 7.878 | 38 | 26 |
| switch1 | ether3 | 3.877 | 7.878 | 42 | 118 |
| switch1 | ether4 | 3.877 | 7.878 | 42 | 42 |
| switch1 | ether6 | 3.877 | 7.878 | 85 | 9 |
| switch1 | host1 | 3.877 | 7.878 | 42 | 118 |
| switch1 | host2 | 3.877 | 7.878 | 42 | 42 |
| switch1 | mgmt | 3.877 | 7.878 | 38 | 26 |
| switch1 | peer-bond | 3.877 | 7.878 | 85 | 9 |
| switch2 | ether1 | 3.877 | 7.877 | 39 | 28 |
| switch2 | ether3 | 3.877 | 7.877 | 83 | 4 |
| switch2 | ether4 | 3.877 | 7.877 | 4 | 3 |
| switch2 | ether5 | 3.877 | 7.877 | 79 | 79 |
| switch2 | ether6 | 3.877 | 7.877 | 9 | 87 |
| switch2 | host1 | 3.877 | 7.877 | 81 | 5 |
| switch2 | host2 | 3.877 | 7.877 | 4 | 4 |
| switch2 | mgmt | 3.877 | 7.877 | 37 | 27 |
| switch2 | peer-bond | 3.877 | 7.877 | 9 | 85 |

**ether6 loses every frame, 0 to 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.878 | 17.878 | 94 | 66 |
| switch1 | ether2 | 7.878 | 17.878 | 6 | 6 |
| switch1 | ether3 | 7.878 | 17.878 | 110 | 298 |
| switch1 | ether4 | 7.878 | 17.878 | 137 | 106 |
| switch1 | ether5 | 7.878 | 17.878 | 31 | 0 |
| switch1 | ether6 | 7.878 | 17.878 | 214 | 0 |
| switch1 | bridge | 7.878 | 17.878 | 2 | 0 |
| switch1 | host1 | 7.878 | 17.878 | 110 | 298 |
| switch1 | host2 | 7.878 | 17.878 | 137 | 106 |
| switch1 | lo | 7.878 | 17.878 | 1 | 1 |
| switch1 | mgmt | 7.878 | 17.878 | 96 | 68 |
| switch1 | peer-bond | 7.878 | 17.878 | 220 | 6 |
| switch2 | ether1 | 7.877 | 17.878 | 102 | 71 |
| switch2 | ether2 | 7.877 | 17.878 | 6 | 6 |
| switch2 | ether3 | 7.877 | 17.878 | 131 | 12 |
| switch2 | ether4 | 7.877 | 17.878 | 16 | 12 |
| switch2 | ether5 | 7.877 | 17.878 | 25 | 115 |
| switch2 | ether6 | 7.877 | 17.878 | 26 | 22 |
| switch2 | host1 | 7.877 | 17.878 | 112 | 11 |
| switch2 | host2 | 7.877 | 17.878 | 15 | 11 |
| switch2 | lo | 7.877 | 17.878 | 1 | 1 |
| switch2 | mgmt | 7.877 | 17.878 | 95 | 67 |
| switch2 | peer-bond | 7.877 | 17.878 | 30 | 8 |

**ether6 loses every frame, 10 to 20 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.878 | 27.879 | 108 | 80 |
| switch1 | ether3 | 17.878 | 27.879 | 105 | 239 |
| switch1 | ether4 | 17.878 | 27.879 | 238 | 106 |
| switch1 | ether5 | 17.878 | 27.879 | 133 | 0 |
| switch1 | ether6 | 17.878 | 27.879 | 143 | 0 |
| switch1 | bridge | 17.878 | 27.879 | 2 | 0 |
| switch1 | host1 | 17.878 | 27.879 | 105 | 239 |
| switch1 | host2 | 17.878 | 27.879 | 238 | 106 |
| switch1 | mgmt | 17.878 | 27.879 | 108 | 80 |
| switch1 | peer-bond | 17.878 | 27.879 | 143 | 0 |
| switch2 | ether1 | 17.878 | 27.879 | 110 | 80 |
| switch2 | ether3 | 17.878 | 27.879 | 47 | 11 |
| switch2 | ether4 | 17.878 | 27.879 | 11 | 11 |
| switch2 | ether5 | 17.878 | 27.879 | 0 | 97 |
| switch2 | ether6 | 17.878 | 27.879 | 18 | 0 |
| switch2 | bridge | 17.878 | 27.879 | 3 | 0 |
| switch2 | host1 | 17.878 | 27.879 | 47 | 11 |
| switch2 | host2 | 17.878 | 27.879 | 11 | 11 |
| switch2 | mgmt | 17.878 | 27.879 | 109 | 79 |
| switch2 | peer-bond | 17.878 | 27.879 | 18 | 0 |

**ether6 loses every frame, 20 to 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 27.879 | 37.881 | 96 | 67 |
| switch1 | ether2 | 27.879 | 37.881 | 7 | 0 |
| switch1 | ether3 | 27.879 | 37.881 | 106 | 149 |
| switch1 | ether4 | 27.879 | 37.881 | 149 | 106 |
| switch1 | ether5 | 27.879 | 37.881 | 43 | 0 |
| switch1 | ether6 | 27.879 | 37.881 | 46 | 0 |
| switch1 | bridge | 27.879 | 37.881 | 4 | 0 |
| switch1 | host1 | 27.879 | 37.881 | 106 | 149 |
| switch1 | host2 | 27.879 | 37.881 | 149 | 106 |
| switch1 | mgmt | 27.879 | 37.881 | 96 | 67 |
| switch1 | peer-bond | 27.879 | 37.881 | 53 | 0 |
| switch2 | ether1 | 27.879 | 37.880 | 94 | 67 |
| switch2 | ether2 | 27.879 | 37.880 | 0 | 7 |
| switch2 | ether3 | 27.879 | 37.880 | 9 | 9 |
| switch2 | ether4 | 27.879 | 37.880 | 9 | 9 |
| switch2 | ether5 | 27.879 | 37.880 | 7 | 103 |
| switch2 | ether6 | 27.879 | 37.880 | 48 | 0 |
| switch2 | bridge | 27.879 | 37.880 | 3 | 0 |
| switch2 | host1 | 27.879 | 37.880 | 9 | 9 |
| switch2 | host2 | 27.879 | 37.880 | 9 | 9 |
| switch2 | mgmt | 27.879 | 37.880 | 94 | 67 |
| switch2 | peer-bond | 27.879 | 37.880 | 48 | 7 |

**ether6 loses every frame, 30 to 40 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.881 | 47.882 | 99 | 68 |
| switch1 | ether2 | 37.881 | 47.882 | 10 | 1 |
| switch1 | ether3 | 37.881 | 47.882 | 111 | 116 |
| switch1 | ether4 | 37.881 | 47.882 | 121 | 106 |
| switch1 | ether5 | 37.881 | 47.882 | 16 | 0 |
| switch1 | ether6 | 37.881 | 47.882 | 10 | 0 |
| switch1 | bridge | 37.881 | 47.882 | 4 | 0 |
| switch1 | host1 | 37.881 | 47.882 | 111 | 116 |
| switch1 | host2 | 37.881 | 47.882 | 121 | 106 |
| switch1 | lo | 37.881 | 47.882 | 1 | 1 |
| switch1 | mgmt | 37.881 | 47.882 | 100 | 69 |
| switch1 | peer-bond | 37.881 | 47.882 | 20 | 1 |
| switch2 | ether1 | 37.880 | 47.881 | 96 | 64 |
| switch2 | ether2 | 37.880 | 47.881 | 1 | 10 |
| switch2 | ether3 | 37.880 | 47.881 | 9 | 10 |
| switch2 | ether4 | 37.880 | 47.881 | 9 | 10 |
| switch2 | ether5 | 37.880 | 47.881 | 15 | 107 |
| switch2 | ether6 | 37.880 | 47.881 | 116 | 0 |
| switch2 | bridge | 37.880 | 47.881 | 4 | 0 |
| switch2 | host1 | 37.880 | 47.881 | 9 | 10 |
| switch2 | host2 | 37.880 | 47.881 | 9 | 10 |
| switch2 | lo | 37.880 | 47.881 | 1 | 1 |
| switch2 | mgmt | 37.880 | 47.881 | 98 | 66 |
| switch2 | peer-bond | 37.880 | 47.881 | 117 | 10 |

**ether6 loses every frame, 40 to 50 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.882 | 57.883 | 97 | 69 |
| switch1 | ether2 | 47.882 | 57.883 | 11 | 1 |
| switch1 | ether3 | 47.882 | 57.883 | 107 | 115 |
| switch1 | ether4 | 47.882 | 57.883 | 115 | 107 |
| switch1 | ether5 | 47.882 | 57.883 | 10 | 0 |
| switch1 | ether6 | 47.882 | 57.883 | 11 | 0 |
| switch1 | bridge | 47.882 | 57.883 | 2 | 0 |
| switch1 | host1 | 47.882 | 57.883 | 107 | 115 |
| switch1 | host2 | 47.882 | 57.883 | 115 | 107 |
| switch1 | mgmt | 47.882 | 57.883 | 97 | 69 |
| switch1 | peer-bond | 47.882 | 57.883 | 22 | 1 |
| switch2 | ether1 | 47.881 | 57.882 | 95 | 67 |
| switch2 | ether2 | 47.881 | 57.882 | 1 | 11 |
| switch2 | ether3 | 47.881 | 57.882 | 9 | 9 |
| switch2 | ether4 | 47.881 | 57.882 | 9 | 9 |
| switch2 | ether5 | 47.881 | 57.882 | 10 | 110 |
| switch2 | ether6 | 47.881 | 57.882 | 121 | 0 |
| switch2 | bridge | 47.881 | 57.882 | 3 | 0 |
| switch2 | host1 | 47.881 | 57.882 | 9 | 9 |
| switch2 | host2 | 47.881 | 57.882 | 9 | 9 |
| switch2 | mgmt | 47.881 | 57.882 | 94 | 66 |
| switch2 | peer-bond | 47.881 | 57.882 | 122 | 11 |

**ether6 loses every frame, 50 to 60 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 57.883 | 67.884 | 97 | 68 |
| switch1 | ether2 | 57.883 | 67.884 | 10 | 0 |
| switch1 | ether3 | 57.883 | 67.884 | 106 | 117 |
| switch1 | ether4 | 57.883 | 67.884 | 116 | 107 |
| switch1 | ether5 | 57.883 | 67.884 | 10 | 0 |
| switch1 | ether6 | 57.883 | 67.884 | 10 | 0 |
| switch1 | bridge | 57.883 | 67.884 | 4 | 0 |
| switch1 | host1 | 57.883 | 67.884 | 106 | 117 |
| switch1 | host2 | 57.883 | 67.884 | 116 | 107 |
| switch1 | mgmt | 57.883 | 67.884 | 97 | 68 |
| switch1 | peer-bond | 57.883 | 67.884 | 20 | 0 |
| switch2 | ether1 | 57.882 | 67.883 | 100 | 71 |
| switch2 | ether2 | 57.882 | 67.883 | 0 | 10 |
| switch2 | ether3 | 57.882 | 67.883 | 9 | 10 |
| switch2 | ether4 | 57.882 | 67.883 | 9 | 10 |
| switch2 | ether5 | 57.882 | 67.883 | 10 | 110 |
| switch2 | ether6 | 57.882 | 67.883 | 120 | 0 |
| switch2 | bridge | 57.882 | 67.883 | 3 | 0 |
| switch2 | host1 | 57.882 | 67.883 | 9 | 10 |
| switch2 | host2 | 57.882 | 67.883 | 9 | 10 |
| switch2 | mgmt | 57.882 | 67.883 | 100 | 71 |
| switch2 | peer-bond | 57.882 | 67.883 | 120 | 10 |

**ether6 loses every frame, 60 to 70 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 67.884 | 77.884 | 92 | 67 |
| switch1 | ether2 | 67.884 | 77.884 | 10 | 0 |
| switch1 | ether3 | 67.884 | 77.884 | 110 | 116 |
| switch1 | ether4 | 67.884 | 77.884 | 120 | 106 |
| switch1 | ether5 | 67.884 | 77.884 | 15 | 0 |
| switch1 | ether6 | 67.884 | 77.884 | 9 | 0 |
| switch1 | bridge | 67.884 | 77.884 | 4 | 0 |
| switch1 | host1 | 67.884 | 77.884 | 110 | 116 |
| switch1 | host2 | 67.884 | 77.884 | 120 | 106 |
| switch1 | lo | 67.884 | 77.884 | 1 | 1 |
| switch1 | mgmt | 67.884 | 77.884 | 94 | 69 |
| switch1 | peer-bond | 67.884 | 77.884 | 19 | 0 |
| switch2 | ether1 | 67.883 | 77.884 | 91 | 65 |
| switch2 | ether2 | 67.883 | 77.884 | 0 | 10 |
| switch2 | ether3 | 67.883 | 77.884 | 9 | 10 |
| switch2 | ether4 | 67.883 | 77.884 | 9 | 10 |
| switch2 | ether5 | 67.883 | 77.884 | 15 | 109 |
| switch2 | ether6 | 67.883 | 77.884 | 119 | 0 |
| switch2 | bridge | 67.883 | 77.884 | 4 | 0 |
| switch2 | host1 | 67.883 | 77.884 | 9 | 10 |
| switch2 | host2 | 67.883 | 77.884 | 9 | 10 |
| switch2 | lo | 67.883 | 77.884 | 1 | 1 |
| switch2 | mgmt | 67.883 | 77.884 | 92 | 66 |
| switch2 | peer-bond | 67.883 | 77.884 | 119 | 10 |

**ether6 loses every frame, 70 to 80 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 77.884 | 87.886 | 96 | 68 |
| switch1 | ether2 | 77.884 | 87.886 | 63 | 64 |
| switch1 | ether3 | 77.884 | 87.886 | 152 | 193 |
| switch1 | ether4 | 77.884 | 87.886 | 170 | 106 |
| switch1 | ether5 | 77.884 | 87.886 | 62 | 0 |
| switch1 | ether6 | 77.884 | 87.886 | 56 | 0 |
| switch1 | bridge | 77.884 | 87.886 | 4 | 0 |
| switch1 | host1 | 77.884 | 87.886 | 152 | 193 |
| switch1 | host2 | 77.884 | 87.886 | 170 | 106 |
| switch1 | mgmt | 77.884 | 87.886 | 96 | 68 |
| switch1 | peer-bond | 77.884 | 87.886 | 119 | 64 |
| switch2 | ether1 | 77.884 | 87.885 | 91 | 60 |
| switch2 | ether2 | 77.884 | 87.885 | 64 | 63 |
| switch2 | ether3 | 77.884 | 87.885 | 35 | 10 |
| switch2 | ether4 | 77.884 | 87.885 | 11 | 10 |
| switch2 | ether5 | 77.884 | 87.885 | 46 | 123 |
| switch2 | ether6 | 77.884 | 87.885 | 61 | 0 |
| switch2 | bridge | 77.884 | 87.885 | 4 | 0 |
| switch2 | host1 | 77.884 | 87.885 | 35 | 10 |
| switch2 | host2 | 77.884 | 87.885 | 11 | 10 |
| switch2 | mgmt | 77.884 | 87.885 | 91 | 60 |
| switch2 | peer-bond | 77.884 | 87.885 | 125 | 63 |

**ether6 loses every frame, 80 to 90 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 87.886 | 97.886 | 95 | 65 |
| switch1 | ether2 | 87.886 | 97.886 | 219 | 27 |
| switch1 | ether3 | 87.886 | 97.886 | 106 | 299 |
| switch1 | ether4 | 87.886 | 97.886 | 106 | 107 |
| switch1 | ether6 | 87.886 | 97.886 | 2 | 0 |
| switch1 | host1 | 87.886 | 97.886 | 106 | 299 |
| switch1 | host2 | 87.886 | 97.886 | 106 | 107 |
| switch1 | mgmt | 87.886 | 97.886 | 95 | 65 |
| switch1 | peer-bond | 87.886 | 97.886 | 221 | 27 |
| switch2 | ether1 | 87.885 | 97.887 | 96 | 67 |
| switch2 | ether2 | 87.885 | 97.887 | 27 | 219 |
| switch2 | ether3 | 87.885 | 97.887 | 201 | 10 |
| switch2 | ether4 | 87.885 | 97.887 | 9 | 10 |
| switch2 | ether5 | 87.885 | 97.887 | 192 | 192 |
| switch2 | host1 | 87.885 | 97.887 | 201 | 10 |
| switch2 | host2 | 87.885 | 97.887 | 9 | 10 |
| switch2 | mgmt | 87.885 | 97.887 | 96 | 67 |
| switch2 | peer-bond | 87.885 | 97.887 | 27 | 219 |

**ether6 loses every frame, 90 to 100 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 97.886 | 107.887 | 96 | 66 |
| switch1 | ether2 | 97.886 | 107.887 | 221 | 29 |
| switch1 | ether3 | 97.886 | 107.887 | 110 | 297 |
| switch1 | ether4 | 97.886 | 107.887 | 110 | 105 |
| switch1 | ether5 | 97.886 | 107.887 | 5 | 0 |
| switch1 | host1 | 97.886 | 107.887 | 110 | 297 |
| switch1 | host2 | 97.886 | 107.887 | 110 | 105 |
| switch1 | lo | 97.886 | 107.887 | 1 | 1 |
| switch1 | mgmt | 97.886 | 107.887 | 98 | 68 |
| switch1 | peer-bond | 97.886 | 107.887 | 221 | 29 |
| switch2 | ether1 | 97.887 | 107.888 | 96 | 67 |
| switch2 | ether2 | 97.887 | 107.888 | 29 | 221 |
| switch2 | ether3 | 97.887 | 107.888 | 206 | 9 |
| switch2 | ether4 | 97.887 | 107.888 | 14 | 9 |
| switch2 | ether5 | 97.887 | 107.888 | 197 | 192 |
| switch2 | host1 | 97.887 | 107.888 | 206 | 9 |
| switch2 | host2 | 97.887 | 107.888 | 14 | 9 |
| switch2 | lo | 97.887 | 107.888 | 1 | 1 |
| switch2 | mgmt | 97.887 | 107.888 | 98 | 69 |
| switch2 | peer-bond | 97.887 | 107.888 | 29 | 221 |

**ether6 loses every frame, 100 to 110 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 107.887 | 117.888 | 89 | 68 |
| switch1 | ether2 | 107.887 | 117.888 | 217 | 25 |
| switch1 | ether3 | 107.887 | 117.888 | 105 | 298 |
| switch1 | ether4 | 107.887 | 117.888 | 105 | 106 |
| switch1 | host1 | 107.887 | 117.888 | 105 | 298 |
| switch1 | host2 | 107.887 | 117.888 | 105 | 106 |
| switch1 | mgmt | 107.887 | 117.888 | 89 | 68 |
| switch1 | peer-bond | 107.887 | 117.888 | 217 | 25 |
| switch2 | ether1 | 107.888 | 117.889 | 91 | 68 |
| switch2 | ether2 | 107.888 | 117.889 | 25 | 219 |
| switch2 | ether3 | 107.888 | 117.889 | 204 | 11 |
| switch2 | ether4 | 107.888 | 117.889 | 10 | 11 |
| switch2 | ether5 | 107.888 | 117.889 | 194 | 194 |
| switch2 | host1 | 107.888 | 117.889 | 204 | 11 |
| switch2 | host2 | 107.888 | 117.889 | 10 | 11 |
| switch2 | mgmt | 107.888 | 117.889 | 91 | 68 |
| switch2 | peer-bond | 107.888 | 117.889 | 25 | 219 |

**ether6 loses every frame, 110 to 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 117.888 | 127.889 | 94 | 65 |
| switch1 | ether2 | 117.888 | 127.889 | 218 | 24 |
| switch1 | ether3 | 117.888 | 127.889 | 105 | 300 |
| switch1 | ether4 | 117.888 | 127.889 | 105 | 106 |
| switch1 | ether6 | 117.888 | 127.889 | 1 | 0 |
| switch1 | host1 | 117.888 | 127.889 | 105 | 300 |
| switch1 | host2 | 117.888 | 127.889 | 105 | 106 |
| switch1 | mgmt | 117.888 | 127.889 | 94 | 65 |
| switch1 | peer-bond | 117.888 | 127.889 | 219 | 24 |
| switch2 | ether1 | 117.889 | 127.890 | 95 | 66 |
| switch2 | ether2 | 117.889 | 127.890 | 24 | 216 |
| switch2 | ether3 | 117.889 | 127.890 | 204 | 13 |
| switch2 | ether4 | 117.889 | 127.890 | 10 | 11 |
| switch2 | ether5 | 117.889 | 127.890 | 194 | 194 |
| switch2 | ether6 | 117.889 | 127.890 | 1 | 0 |
| switch2 | host1 | 117.889 | 127.890 | 204 | 13 |
| switch2 | host2 | 117.889 | 127.890 | 10 | 11 |
| switch2 | mgmt | 117.889 | 127.890 | 95 | 66 |
| switch2 | peer-bond | 117.889 | 127.890 | 25 | 216 |

**ether6 loss cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 127.889 | 156.892 | 2265 | 1760 |
| switch1 | ether2 | 127.889 | 156.892 | 539 | 64 |
| switch1 | ether3 | 127.889 | 156.892 | 310 | 864 |
| switch1 | ether4 | 127.889 | 156.892 | 310 | 307 |
| switch1 | ether5 | 127.889 | 156.892 | 5 | 0 |
| switch1 | ether6 | 127.889 | 156.892 | 96 | 14 |
| switch1 | host1 | 127.889 | 156.892 | 310 | 864 |
| switch1 | host2 | 127.889 | 156.892 | 310 | 307 |
| switch1 | lo | 127.889 | 156.892 | 1 | 1 |
| switch1 | mgmt | 127.889 | 156.892 | 2267 | 1762 |
| switch1 | peer-bond | 127.889 | 156.892 | 635 | 78 |
| switch2 | ether1 | 127.890 | 156.893 | 2266 | 1763 |
| switch2 | ether2 | 127.890 | 156.893 | 64 | 539 |
| switch2 | ether3 | 127.890 | 156.893 | 591 | 30 |
| switch2 | ether4 | 127.890 | 156.893 | 33 | 30 |
| switch2 | ether5 | 127.890 | 156.893 | 563 | 558 |
| switch2 | ether6 | 127.890 | 156.893 | 14 | 97 |
| switch2 | host1 | 127.890 | 156.893 | 591 | 30 |
| switch2 | host2 | 127.890 | 156.893 | 33 | 30 |
| switch2 | lo | 127.890 | 156.893 | 1 | 1 |
| switch2 | mgmt | 127.890 | 156.893 | 2268 | 1765 |
| switch2 | peer-bond | 127.890 | 156.893 | 78 | 636 |

**Peer bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 156.892 | 159.893 | 28 | 21 |
| switch1 | ether3 | 156.892 | 159.893 | 32 | 88 |
| switch1 | ether4 | 156.892 | 159.893 | 32 | 31 |
| switch1 | ether6 | 156.892 | 159.893 | 63 | 6 |
| switch1 | host1 | 156.892 | 159.893 | 32 | 88 |
| switch1 | host2 | 156.892 | 159.893 | 32 | 31 |
| switch1 | mgmt | 156.892 | 159.893 | 28 | 21 |
| switch1 | peer-bond | 156.892 | 159.893 | 63 | 6 |
| switch2 | ether1 | 156.893 | 159.893 | 29 | 21 |
| switch2 | ether3 | 156.893 | 159.893 | 59 | 2 |
| switch2 | ether4 | 156.893 | 159.893 | 3 | 2 |
| switch2 | ether5 | 156.893 | 159.893 | 56 | 56 |
| switch2 | ether6 | 156.893 | 159.893 | 6 | 62 |
| switch2 | host1 | 156.893 | 159.893 | 59 | 2 |
| switch2 | host2 | 156.893 | 159.893 | 3 | 2 |
| switch2 | mgmt | 156.893 | 159.893 | 29 | 21 |
| switch2 | peer-bond | 156.893 | 159.893 | 6 | 62 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -1.43544 to 163.098 s, switch2 -1.40924 to 163.135 s | must\_not peer link down | fail | switch1, switch2 logged it<br>2026-12-09T05:32:46.680053+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:32:52.678564+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:32:58.679741+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:04.680075+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:10.680364+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:16.680449+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:22.681516+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:28.681642+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:34.682223+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:40.683507+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:46.694520+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:52.704720+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:32:51.671065+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:32:57.669209+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:03.670179+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:09.670354+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:15.670424+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:21.672652+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:27.671950+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:33.672952+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:39.673033+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:45.673786+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:33:51.684592+00:00 switch2 bridge,warning "bridge" peer link down |
| Whole test | switch1 -1.43544 to 163.098 s, switch2 -1.40924 to 163.135 s | must\_not heartbeat timeout | fail | switch1, switch2 logged it<br>2026-12-09T05:32:46.678211+00:00 switch1 bridge,warning MLAG: remote heartbeat timeout<br>2026-12-09T05:32:51.668069+00:00 switch2 bridge,warning MLAG: remote heartbeat timeout |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.138 | test | peer-member-two-way-loss started in lab small-bonded-peer-link-production |
| -1.461 | state | lab state before the test, try 1: pass |
| -1.435 | switch1 log | script,info networka peer-member-two-way-loss start |
| -1.409 | switch2 log | script,info networka peer-member-two-way-loss start |
| -1.408 | switch log | marker 'networka peer-member-two-way-loss start' written on switch1, switch2 |
| -0.124 | state | check before the steps: pass |
| -0.124 | state | Both peers run RouterOS 7.26rc1. pass |
| -0.124 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.124 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.124 | state | Both peers use the LACP bond as their peer port. pass |
| -0.124 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| -0.124 | state | Both peer bond members forward on both peers. pass |
| -0.124 | state | watching MLAG state on switch1, switch2 |
| -0.124 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.123 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host2:bond0 |
| -0.062 | capture | started at mac-move-host:bond0 |
| -0.009 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.005 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.993 | quiet window | clean |
| 3.994 | step | Both peer bond members forwarding |
| 7.994 | step | ether6 loses every frame, 0 to 10 s |
| 7.999 | fault | applying the rule for switch1:eth5 on switch1:eth5, switch2:eth5 |
| 8.004 | mac-move-host-to-host1 | 743 pings lost at one ping every 100 ms, traffic stopped for 77.735 to 77.943 s, reply absent at destination, reply absent at source, request absent at destination |
| 8.004 | host1-to-mac-move-host | Diagnostic only: 244 pings recorded lost (configured interval 100 ms), observed outage bounds 77.7428 to 77.951 s, request absent at destination |
| 8.008 | fault | read back the rule for switch1:eth5 |
| 16.444 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 16.446 | switch1 log | bridge,warning "bridge" peer link down |
| 16.878 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 18.174 | state | ether6 loses every frame, 0 to 10 s fail |
| 18.174 | step | ether6 loses every frame, 10 to 20 s |
| 21.434 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 21.437 | switch2 log | bridge,warning "bridge" peer link down |
| 21.879 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 22.445 | switch1 log | bridge,warning "bridge" peer link down |
| 27.435 | switch2 log | bridge,warning "bridge" peer link down |
| 28.174 | step | ether6 loses every frame, 20 to 30 s |
| 28.446 | switch1 log | bridge,warning "bridge" peer link down |
| 33.436 | switch2 log | bridge,warning "bridge" peer link down |
| 34.446 | switch1 log | bridge,warning "bridge" peer link down |
| 38.174 | step | ether6 loses every frame, 30 to 40 s |
| 39.437 | switch2 log | bridge,warning "bridge" peer link down |
| 40.447 | switch1 log | bridge,warning "bridge" peer link down |
| 45.437 | switch2 log | bridge,warning "bridge" peer link down |
| 46.447 | switch1 log | bridge,warning "bridge" peer link down |
| 48.174 | step | ether6 loses every frame, 40 to 50 s |
| 51.439 | switch2 log | bridge,warning "bridge" peer link down |
| 52.448 | switch1 log | bridge,warning "bridge" peer link down |
| 57.438 | switch2 log | bridge,warning "bridge" peer link down |
| 58.175 | step | ether6 loses every frame, 50 to 60 s |
| 58.448 | switch1 log | bridge,warning "bridge" peer link down |
| 63.439 | switch2 log | bridge,warning "bridge" peer link down |
| 64.448 | switch1 log | bridge,warning "bridge" peer link down |
| 68.175 | step | ether6 loses every frame, 60 to 70 s |
| 69.439 | switch2 log | bridge,warning "bridge" peer link down |
| 70.450 | switch1 log | bridge,warning "bridge" peer link down |
| 75.440 | switch2 log | bridge,warning "bridge" peer link down |
| 76.461 | switch1 log | bridge,warning "bridge" peer link down |
| 78.175 | step | ether6 loses every frame, 70 to 80 s |
| 81.451 | switch2 log | bridge,warning "bridge" peer link down |
| 82.471 | switch1 log | bridge,warning "bridge" peer link down |
| 86.475 | host1-to-mac-move-host | Diagnostic only: 2 pings recorded lost (configured interval 100 ms), observed outage bounds 0.104012 to 0.312019 s, reply absent at source |
| 86.571 | mac-move-host-to-host1 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 86.885 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 86.885 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 88.175 | step | ether6 loses every frame, 80 to 90 s |
| 98.176 | step | ether6 loses every frame, 90 to 100 s |
| 108.176 | step | ether6 loses every frame, 100 to 110 s |
| 118.176 | step | ether6 loses every frame, 110 to 120 s |
| 128.520 | state | ether6 loses every frame, 110 to 120 s pass |
| 128.520 | step | ether6 loss cleared |
| 128.536 | fault | removed the rule for switch1:eth5, 1128 packets dropped |
| 128.960 | recovery | full lab state after clearing the rule is fail |
| 129.601 | recovery | full lab state after clearing the rule is fail |
| 130.249 | recovery | full lab state after clearing the rule is fail |
| 130.859 | recovery | full lab state after clearing the rule is fail |
| 131.483 | recovery | full lab state after clearing the rule is fail |
| 132.110 | recovery | full lab state after clearing the rule is fail |
| 132.739 | recovery | full lab state after clearing the rule is fail |
| 133.347 | recovery | full lab state after clearing the rule is fail |
| 133.962 | recovery | full lab state after clearing the rule is fail |
| 134.583 | recovery | full lab state after clearing the rule is fail |
| 135.202 | recovery | full lab state after clearing the rule is fail |
| 135.833 | recovery | full lab state after clearing the rule is fail |
| 136.456 | recovery | full lab state after clearing the rule is fail |
| 137.098 | recovery | full lab state after clearing the rule is fail |
| 137.729 | recovery | full lab state after clearing the rule is fail |
| 138.328 | recovery | full lab state after clearing the rule is fail |
| 138.965 | recovery | full lab state after clearing the rule is fail |
| 139.577 | recovery | full lab state after clearing the rule is fail |
| 140.213 | recovery | full lab state after clearing the rule is fail |
| 140.844 | recovery | full lab state after clearing the rule is fail |
| 141.454 | recovery | full lab state after clearing the rule is fail |
| 142.080 | recovery | full lab state after clearing the rule is fail |
| 142.676 | recovery | full lab state after clearing the rule is fail |
| 143.307 | recovery | full lab state after clearing the rule is fail |
| 143.919 | recovery | full lab state after clearing the rule is fail |
| 144.546 | recovery | full lab state after clearing the rule is fail |
| 145.175 | recovery | full lab state after clearing the rule is fail |
| 145.795 | recovery | full lab state after clearing the rule is fail |
| 146.417 | recovery | full lab state after clearing the rule is fail |
| 147.062 | recovery | full lab state after clearing the rule is fail |
| 147.678 | recovery | full lab state after clearing the rule is fail |
| 148.314 | recovery | full lab state after clearing the rule is fail |
| 148.949 | recovery | full lab state after clearing the rule is fail |
| 149.569 | recovery | full lab state after clearing the rule is fail |
| 150.199 | recovery | full lab state after clearing the rule is fail |
| 150.819 | recovery | full lab state after clearing the rule is fail |
| 151.440 | recovery | full lab state after clearing the rule is fail |
| 152.060 | recovery | full lab state after clearing the rule is fail |
| 152.701 | recovery | full lab state after clearing the rule is pass |
| 157.701 | step | Peer bond recovery |
| 160.702 | state | MLAG-state sampling stopped |
| 160.702 | steps | last step ended |
| 162.552 | state | check after the steps: pass |
| 162.552 | state | Both peers run RouterOS 7.26rc1. pass |
| 162.552 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 162.552 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 162.552 | state | Both peers use the LACP bond as their peer port. pass |
| 162.552 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| 162.552 | state | Both peer bond members forward on both peers. pass |
| 162.552 | streams | measurement ended; captures wait for final replies |
| 163.072 | stopped | captures and streams stopped |
| 163.098 | switch1 log | script,info networka peer-member-two-way-loss end |
| 163.135 | switch2 log | script,info networka peer-member-two-way-loss end |
| 163.143 | switch log | marker 'networka peer-member-two-way-loss end' written on switch1, switch2 |
