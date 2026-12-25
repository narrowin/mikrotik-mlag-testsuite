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
- Step ether6 loses every frame, 80 to 90 s is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Both peer bond members forwarding | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → mac-move-host:bond0 | 4 s | 244 at one ping every 100 ms | 82.48 to 82.689 s | fail |
| ether6 loses every frame, 0 to 10 s | mac-move-host:bond0 → host1:bond0 | 4 s | 784 at one ping every 100 ms | 82.456 to 82.664 s | fail |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 244 pings recorded lost, 93 sent in this step (configured interval 100 ms) | 82.48 to 82.689 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 10 to 20 s | mac-move-host:bond0 → host1:bond0 | 4 s | 784 at one ping every 100 ms | 82.456 to 82.664 s | fail |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 244 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 82.48 to 82.689 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 20 to 30 s | mac-move-host:bond0 → host1:bond0 | 4 s | 784 at one ping every 100 ms | 82.456 to 82.664 s | fail |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 244 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 82.48 to 82.689 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 30 to 40 s | mac-move-host:bond0 → host1:bond0 | 4 s | 784 at one ping every 100 ms | 82.456 to 82.664 s | fail |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 244 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 82.48 to 82.689 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 40 to 50 s | mac-move-host:bond0 → host1:bond0 | 4 s | 784 at one ping every 100 ms | 82.456 to 82.664 s | fail |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 244 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 82.48 to 82.689 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 50 to 60 s | mac-move-host:bond0 → host1:bond0 | 4 s | 784 at one ping every 100 ms | 82.456 to 82.664 s | fail |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 244 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 82.48 to 82.689 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 60 to 70 s | mac-move-host:bond0 → host1:bond0 | 4 s | 784 at one ping every 100 ms | 82.456 to 82.664 s | fail |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 244 pings recorded lost, 30 sent in this step (configured interval 100 ms) | 82.48 to 82.689 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 70 to 80 s | mac-move-host:bond0 → host1:bond0 | 4 s | 784 at one ping every 100 ms | 82.456 to 82.664 s | fail |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → mac-move-host:bond0 | 4 s | 246 at one ping every 100 ms | 82.48 to 82.689 s | fail |
| ether6 loses every frame, 80 to 90 s | mac-move-host:bond0 → host1:bond0 | 4 s | 786 at one ping every 100 ms | 82.456 to 82.664 s | fail |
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

**ether6 loses every frame, 0 to 10 s state** · pass
- ether6 keeps carrier and MLAG stays connected on both peers. · pass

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

- switch1 · 164 samples, 0 unreachable, longest interval 1.00024 s.
- switch2 · 164 samples, 0 unreachable, longest interval 1.00041 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.117 | 3.884 | 118 | 85 |
| switch1 | ether3 | -0.117 | 3.884 | 35 | 97 |
| switch1 | ether4 | -0.117 | 3.884 | 35 | 35 |
| switch1 | ether6 | -0.117 | 3.884 | 72 | 10 |
| switch1 | host1 | -0.117 | 3.884 | 35 | 97 |
| switch1 | host2 | -0.117 | 3.884 | 35 | 35 |
| switch1 | mgmt | -0.117 | 3.884 | 117 | 84 |
| switch1 | peer-bond | -0.117 | 3.884 | 72 | 10 |
| switch2 | ether1 | -0.116 | 3.884 | 119 | 86 |
| switch2 | ether3 | -0.116 | 3.884 | 67 | 5 |
| switch2 | ether4 | -0.116 | 3.884 | 4 | 4 |
| switch2 | ether5 | -0.116 | 3.884 | 63 | 63 |
| switch2 | ether6 | -0.116 | 3.884 | 10 | 72 |
| switch2 | host1 | -0.116 | 3.884 | 67 | 5 |
| switch2 | host2 | -0.116 | 3.884 | 4 | 4 |
| switch2 | mgmt | -0.116 | 3.884 | 118 | 85 |
| switch2 | peer-bond | -0.116 | 3.884 | 10 | 72 |

**Both peer bond members forwarding**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.884 | 7.884 | 38 | 25 |
| switch1 | ether3 | 3.884 | 7.884 | 42 | 121 |
| switch1 | ether4 | 3.884 | 7.884 | 42 | 43 |
| switch1 | ether6 | 3.884 | 7.884 | 88 | 10 |
| switch1 | host1 | 3.884 | 7.884 | 42 | 121 |
| switch1 | host2 | 3.884 | 7.884 | 42 | 43 |
| switch1 | mgmt | 3.884 | 7.884 | 38 | 25 |
| switch1 | peer-bond | 3.884 | 7.884 | 88 | 10 |
| switch2 | ether1 | 3.884 | 7.884 | 39 | 26 |
| switch2 | ether3 | 3.884 | 7.884 | 82 | 5 |
| switch2 | ether4 | 3.884 | 7.884 | 3 | 4 |
| switch2 | ether5 | 3.884 | 7.884 | 79 | 79 |
| switch2 | ether6 | 3.884 | 7.884 | 10 | 88 |
| switch2 | host1 | 3.884 | 7.884 | 82 | 5 |
| switch2 | host2 | 3.884 | 7.884 | 3 | 4 |
| switch2 | mgmt | 3.884 | 7.884 | 39 | 26 |
| switch2 | peer-bond | 3.884 | 7.884 | 10 | 88 |

**ether6 loses every frame, 0 to 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.884 | 17.885 | 93 | 65 |
| switch1 | ether2 | 7.884 | 17.885 | 5 | 5 |
| switch1 | ether3 | 7.884 | 17.885 | 110 | 298 |
| switch1 | ether4 | 7.884 | 17.885 | 110 | 106 |
| switch1 | ether5 | 7.884 | 17.885 | 5 | 0 |
| switch1 | ether6 | 7.884 | 17.885 | 217 | 2 |
| switch1 | host1 | 7.884 | 17.885 | 110 | 298 |
| switch1 | host2 | 7.884 | 17.885 | 110 | 106 |
| switch1 | lo | 7.884 | 17.885 | 1 | 1 |
| switch1 | mgmt | 7.884 | 17.885 | 95 | 67 |
| switch1 | peer-bond | 7.884 | 17.885 | 222 | 7 |
| switch2 | ether1 | 7.884 | 17.885 | 94 | 65 |
| switch2 | ether2 | 7.884 | 17.885 | 5 | 5 |
| switch2 | ether3 | 7.884 | 17.885 | 118 | 11 |
| switch2 | ether4 | 7.884 | 17.885 | 15 | 11 |
| switch2 | ether5 | 7.884 | 17.885 | 19 | 103 |
| switch2 | ether6 | 7.884 | 17.885 | 25 | 16 |
| switch2 | host1 | 7.884 | 17.885 | 118 | 11 |
| switch2 | host2 | 7.884 | 17.885 | 15 | 11 |
| switch2 | lo | 7.884 | 17.885 | 1 | 1 |
| switch2 | mgmt | 7.884 | 17.885 | 96 | 67 |
| switch2 | peer-bond | 7.884 | 17.885 | 30 | 21 |

**ether6 loses every frame, 10 to 20 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.885 | 27.886 | 106 | 80 |
| switch1 | ether2 | 17.885 | 27.886 | 1 | 1 |
| switch1 | ether3 | 17.885 | 27.886 | 107 | 240 |
| switch1 | ether4 | 17.885 | 27.886 | 174 | 105 |
| switch1 | ether5 | 17.885 | 27.886 | 67 | 0 |
| switch1 | ether6 | 17.885 | 27.886 | 152 | 0 |
| switch1 | bridge | 17.885 | 27.886 | 3 | 0 |
| switch1 | host1 | 17.885 | 27.886 | 107 | 240 |
| switch1 | host2 | 17.885 | 27.886 | 174 | 105 |
| switch1 | mgmt | 17.885 | 27.886 | 106 | 79 |
| switch1 | peer-bond | 17.885 | 27.886 | 153 | 1 |
| switch2 | ether1 | 17.885 | 27.886 | 106 | 77 |
| switch2 | ether2 | 17.885 | 27.886 | 1 | 1 |
| switch2 | ether3 | 17.885 | 27.886 | 49 | 11 |
| switch2 | ether4 | 17.885 | 27.886 | 12 | 11 |
| switch2 | ether5 | 17.885 | 27.886 | 0 | 96 |
| switch2 | ether6 | 17.885 | 27.886 | 18 | 0 |
| switch2 | bridge | 17.885 | 27.886 | 3 | 0 |
| switch2 | host1 | 17.885 | 27.886 | 49 | 11 |
| switch2 | host2 | 17.885 | 27.886 | 12 | 11 |
| switch2 | mgmt | 17.885 | 27.886 | 106 | 77 |
| switch2 | peer-bond | 17.885 | 27.886 | 19 | 1 |

**ether6 loses every frame, 20 to 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 27.886 | 37.887 | 98 | 67 |
| switch1 | ether2 | 27.886 | 37.887 | 10 | 0 |
| switch1 | ether3 | 27.886 | 37.887 | 106 | 122 |
| switch1 | ether4 | 27.886 | 37.887 | 121 | 107 |
| switch1 | ether5 | 27.886 | 37.887 | 15 | 0 |
| switch1 | ether6 | 27.886 | 37.887 | 14 | 0 |
| switch1 | bridge | 27.886 | 37.887 | 3 | 0 |
| switch1 | host1 | 27.886 | 37.887 | 106 | 122 |
| switch1 | host2 | 27.886 | 37.887 | 121 | 107 |
| switch1 | mgmt | 27.886 | 37.887 | 97 | 66 |
| switch1 | peer-bond | 27.886 | 37.887 | 24 | 0 |
| switch2 | ether1 | 27.886 | 37.887 | 97 | 66 |
| switch2 | ether2 | 27.886 | 37.887 | 0 | 10 |
| switch2 | ether3 | 27.886 | 37.887 | 10 | 10 |
| switch2 | ether4 | 27.886 | 37.887 | 10 | 10 |
| switch2 | ether5 | 27.886 | 37.887 | 10 | 106 |
| switch2 | ether6 | 27.886 | 37.887 | 111 | 0 |
| switch2 | bridge | 27.886 | 37.887 | 3 | 0 |
| switch2 | host1 | 27.886 | 37.887 | 10 | 10 |
| switch2 | host2 | 27.886 | 37.887 | 10 | 10 |
| switch2 | mgmt | 27.886 | 37.887 | 96 | 65 |
| switch2 | peer-bond | 27.886 | 37.887 | 111 | 10 |

**ether6 loses every frame, 30 to 40 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.887 | 47.888 | 99 | 65 |
| switch1 | ether2 | 37.887 | 47.888 | 9 | 0 |
| switch1 | ether3 | 37.887 | 47.888 | 111 | 115 |
| switch1 | ether4 | 37.887 | 47.888 | 120 | 106 |
| switch1 | ether5 | 37.887 | 47.888 | 14 | 0 |
| switch1 | ether6 | 37.887 | 47.888 | 8 | 0 |
| switch1 | bridge | 37.887 | 47.888 | 4 | 0 |
| switch1 | host1 | 37.887 | 47.888 | 111 | 115 |
| switch1 | host2 | 37.887 | 47.888 | 120 | 106 |
| switch1 | lo | 37.887 | 47.888 | 1 | 1 |
| switch1 | mgmt | 37.887 | 47.888 | 101 | 67 |
| switch1 | peer-bond | 37.887 | 47.888 | 17 | 0 |
| switch2 | ether1 | 37.887 | 47.888 | 98 | 67 |
| switch2 | ether2 | 37.887 | 47.888 | 0 | 9 |
| switch2 | ether3 | 37.887 | 47.888 | 9 | 9 |
| switch2 | ether4 | 37.887 | 47.888 | 9 | 9 |
| switch2 | ether5 | 37.887 | 47.888 | 14 | 109 |
| switch2 | ether6 | 37.887 | 47.888 | 118 | 0 |
| switch2 | bridge | 37.887 | 47.888 | 4 | 0 |
| switch2 | host1 | 37.887 | 47.888 | 9 | 9 |
| switch2 | host2 | 37.887 | 47.888 | 9 | 9 |
| switch2 | lo | 37.887 | 47.888 | 1 | 1 |
| switch2 | mgmt | 37.887 | 47.888 | 100 | 68 |
| switch2 | peer-bond | 37.887 | 47.888 | 118 | 9 |

**ether6 loses every frame, 40 to 50 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.888 | 57.889 | 95 | 65 |
| switch1 | ether2 | 47.888 | 57.889 | 11 | 1 |
| switch1 | ether3 | 47.888 | 57.889 | 106 | 117 |
| switch1 | ether4 | 47.888 | 57.889 | 116 | 107 |
| switch1 | ether5 | 47.888 | 57.889 | 10 | 0 |
| switch1 | ether6 | 47.888 | 57.889 | 11 | 0 |
| switch1 | bridge | 47.888 | 57.889 | 3 | 0 |
| switch1 | host1 | 47.888 | 57.889 | 106 | 117 |
| switch1 | host2 | 47.888 | 57.889 | 116 | 107 |
| switch1 | mgmt | 47.888 | 57.889 | 95 | 65 |
| switch1 | peer-bond | 47.888 | 57.889 | 22 | 1 |
| switch2 | ether1 | 47.888 | 57.889 | 96 | 68 |
| switch2 | ether2 | 47.888 | 57.889 | 1 | 11 |
| switch2 | ether3 | 47.888 | 57.889 | 9 | 10 |
| switch2 | ether4 | 47.888 | 57.889 | 9 | 10 |
| switch2 | ether5 | 47.888 | 57.889 | 10 | 109 |
| switch2 | ether6 | 47.888 | 57.889 | 119 | 0 |
| switch2 | bridge | 47.888 | 57.889 | 3 | 0 |
| switch2 | host1 | 47.888 | 57.889 | 9 | 10 |
| switch2 | host2 | 47.888 | 57.889 | 9 | 10 |
| switch2 | mgmt | 47.888 | 57.889 | 96 | 68 |
| switch2 | peer-bond | 47.888 | 57.889 | 120 | 11 |

**ether6 loses every frame, 50 to 60 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 57.889 | 67.890 | 96 | 67 |
| switch1 | ether2 | 57.889 | 67.890 | 10 | 1 |
| switch1 | ether3 | 57.889 | 67.890 | 107 | 117 |
| switch1 | ether4 | 57.889 | 67.890 | 117 | 107 |
| switch1 | ether5 | 57.889 | 67.890 | 11 | 0 |
| switch1 | ether6 | 57.889 | 67.890 | 10 | 0 |
| switch1 | bridge | 57.889 | 67.890 | 3 | 0 |
| switch1 | host1 | 57.889 | 67.890 | 107 | 117 |
| switch1 | host2 | 57.889 | 67.890 | 117 | 107 |
| switch1 | mgmt | 57.889 | 67.890 | 95 | 66 |
| switch1 | peer-bond | 57.889 | 67.890 | 20 | 1 |
| switch2 | ether1 | 57.889 | 67.890 | 98 | 67 |
| switch2 | ether2 | 57.889 | 67.890 | 1 | 10 |
| switch2 | ether3 | 57.889 | 67.890 | 9 | 10 |
| switch2 | ether4 | 57.889 | 67.890 | 9 | 10 |
| switch2 | ether5 | 57.889 | 67.890 | 10 | 109 |
| switch2 | ether6 | 57.889 | 67.890 | 119 | 0 |
| switch2 | bridge | 57.889 | 67.890 | 3 | 0 |
| switch2 | host1 | 57.889 | 67.890 | 9 | 10 |
| switch2 | host2 | 57.889 | 67.890 | 9 | 10 |
| switch2 | mgmt | 57.889 | 67.890 | 97 | 66 |
| switch2 | peer-bond | 57.889 | 67.890 | 120 | 10 |

**ether6 loses every frame, 60 to 70 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 67.890 | 77.891 | 94 | 64 |
| switch1 | ether2 | 67.890 | 77.891 | 9 | 0 |
| switch1 | ether3 | 67.890 | 77.891 | 111 | 115 |
| switch1 | ether4 | 67.890 | 77.891 | 120 | 106 |
| switch1 | ether5 | 67.890 | 77.891 | 14 | 0 |
| switch1 | ether6 | 67.890 | 77.891 | 10 | 0 |
| switch1 | bridge | 67.890 | 77.891 | 4 | 0 |
| switch1 | host1 | 67.890 | 77.891 | 111 | 115 |
| switch1 | host2 | 67.890 | 77.891 | 120 | 106 |
| switch1 | lo | 67.890 | 77.891 | 1 | 1 |
| switch1 | mgmt | 67.890 | 77.891 | 96 | 66 |
| switch1 | peer-bond | 67.890 | 77.891 | 19 | 0 |
| switch2 | ether1 | 67.890 | 77.891 | 94 | 67 |
| switch2 | ether2 | 67.890 | 77.891 | 0 | 9 |
| switch2 | ether3 | 67.890 | 77.891 | 9 | 9 |
| switch2 | ether4 | 67.890 | 77.891 | 9 | 9 |
| switch2 | ether5 | 67.890 | 77.891 | 14 | 107 |
| switch2 | ether6 | 67.890 | 77.891 | 116 | 0 |
| switch2 | bridge | 67.890 | 77.891 | 4 | 0 |
| switch2 | host1 | 67.890 | 77.891 | 9 | 9 |
| switch2 | host2 | 67.890 | 77.891 | 9 | 9 |
| switch2 | lo | 67.890 | 77.891 | 1 | 1 |
| switch2 | mgmt | 67.890 | 77.891 | 96 | 69 |
| switch2 | peer-bond | 67.890 | 77.891 | 116 | 9 |

**ether6 loses every frame, 70 to 80 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 77.891 | 87.892 | 97 | 62 |
| switch1 | ether2 | 77.891 | 87.892 | 11 | 22 |
| switch1 | ether3 | 77.891 | 87.892 | 127 | 157 |
| switch1 | ether4 | 77.891 | 87.892 | 150 | 108 |
| switch1 | ether5 | 77.891 | 87.892 | 45 | 0 |
| switch1 | ether6 | 77.891 | 87.892 | 55 | 0 |
| switch1 | bridge | 77.891 | 87.892 | 3 | 0 |
| switch1 | host1 | 77.891 | 87.892 | 127 | 157 |
| switch1 | host2 | 77.891 | 87.892 | 150 | 108 |
| switch1 | mgmt | 77.891 | 87.892 | 97 | 62 |
| switch1 | peer-bond | 77.891 | 87.892 | 66 | 22 |
| switch2 | ether1 | 77.891 | 87.892 | 97 | 63 |
| switch2 | ether2 | 77.891 | 87.892 | 22 | 11 |
| switch2 | ether3 | 77.891 | 87.892 | 9 | 10 |
| switch2 | ether4 | 77.891 | 87.892 | 9 | 10 |
| switch2 | ether5 | 77.891 | 87.892 | 10 | 105 |
| switch2 | ether6 | 77.891 | 87.892 | 94 | 0 |
| switch2 | bridge | 77.891 | 87.892 | 3 | 0 |
| switch2 | host1 | 77.891 | 87.892 | 9 | 10 |
| switch2 | host2 | 77.891 | 87.892 | 9 | 10 |
| switch2 | mgmt | 77.891 | 87.892 | 97 | 63 |
| switch2 | peer-bond | 77.891 | 87.892 | 116 | 11 |

**ether6 loses every frame, 80 to 90 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 87.892 | 97.893 | 97 | 64 |
| switch1 | ether2 | 87.892 | 97.893 | 154 | 71 |
| switch1 | ether3 | 87.892 | 97.893 | 147 | 299 |
| switch1 | ether4 | 87.892 | 97.893 | 167 | 105 |
| switch1 | ether5 | 87.892 | 97.893 | 62 | 0 |
| switch1 | ether6 | 87.892 | 97.893 | 79 | 0 |
| switch1 | bridge | 87.892 | 97.893 | 3 | 0 |
| switch1 | host1 | 87.892 | 97.893 | 147 | 299 |
| switch1 | host2 | 87.892 | 97.893 | 167 | 105 |
| switch1 | mgmt | 87.892 | 97.893 | 96 | 63 |
| switch1 | peer-bond | 87.892 | 97.893 | 233 | 71 |
| switch2 | ether1 | 87.892 | 97.893 | 100 | 64 |
| switch2 | ether2 | 87.892 | 97.893 | 71 | 154 |
| switch2 | ether3 | 87.892 | 97.893 | 129 | 10 |
| switch2 | ether4 | 87.892 | 97.893 | 11 | 10 |
| switch2 | ether5 | 87.892 | 97.893 | 127 | 164 |
| switch2 | ether6 | 87.892 | 97.893 | 2 | 0 |
| switch2 | bridge | 87.892 | 97.893 | 3 | 0 |
| switch2 | host1 | 87.892 | 97.893 | 129 | 10 |
| switch2 | host2 | 87.892 | 97.893 | 11 | 10 |
| switch2 | mgmt | 87.892 | 97.893 | 99 | 63 |
| switch2 | peer-bond | 87.892 | 97.893 | 73 | 154 |

**ether6 loses every frame, 90 to 100 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 97.893 | 107.893 | 91 | 63 |
| switch1 | ether2 | 97.893 | 107.893 | 221 | 29 |
| switch1 | ether3 | 97.893 | 107.893 | 110 | 298 |
| switch1 | ether4 | 97.893 | 107.893 | 110 | 106 |
| switch1 | ether5 | 97.893 | 107.893 | 5 | 0 |
| switch1 | host1 | 97.893 | 107.893 | 110 | 298 |
| switch1 | host2 | 97.893 | 107.893 | 110 | 106 |
| switch1 | lo | 97.893 | 107.893 | 1 | 1 |
| switch1 | mgmt | 97.893 | 107.893 | 93 | 65 |
| switch1 | peer-bond | 97.893 | 107.893 | 221 | 29 |
| switch2 | ether1 | 97.893 | 107.894 | 95 | 66 |
| switch2 | ether2 | 97.893 | 107.894 | 29 | 222 |
| switch2 | ether3 | 97.893 | 107.894 | 207 | 10 |
| switch2 | ether4 | 97.893 | 107.894 | 14 | 10 |
| switch2 | ether5 | 97.893 | 107.894 | 198 | 193 |
| switch2 | host1 | 97.893 | 107.894 | 207 | 10 |
| switch2 | host2 | 97.893 | 107.894 | 14 | 10 |
| switch2 | lo | 97.893 | 107.894 | 1 | 1 |
| switch2 | mgmt | 97.893 | 107.894 | 97 | 68 |
| switch2 | peer-bond | 97.893 | 107.894 | 29 | 222 |

**ether6 loses every frame, 100 to 110 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 107.893 | 117.895 | 90 | 63 |
| switch1 | ether2 | 107.893 | 117.895 | 218 | 24 |
| switch1 | ether3 | 107.893 | 117.895 | 106 | 301 |
| switch1 | ether4 | 107.893 | 117.895 | 107 | 107 |
| switch1 | ether5 | 107.893 | 117.895 | 1 | 0 |
| switch1 | host1 | 107.893 | 117.895 | 106 | 301 |
| switch1 | host2 | 107.893 | 117.895 | 107 | 107 |
| switch1 | mgmt | 107.893 | 117.895 | 90 | 63 |
| switch1 | peer-bond | 107.893 | 117.895 | 218 | 24 |
| switch2 | ether1 | 107.894 | 117.895 | 90 | 64 |
| switch2 | ether2 | 107.894 | 117.895 | 24 | 217 |
| switch2 | ether3 | 107.894 | 117.895 | 203 | 12 |
| switch2 | ether4 | 107.894 | 117.895 | 10 | 11 |
| switch2 | ether5 | 107.894 | 117.895 | 194 | 193 |
| switch2 | host1 | 107.894 | 117.895 | 203 | 12 |
| switch2 | host2 | 107.894 | 117.895 | 10 | 11 |
| switch2 | mgmt | 107.894 | 117.895 | 90 | 64 |
| switch2 | peer-bond | 107.894 | 117.895 | 24 | 217 |

**ether6 loses every frame, 110 to 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 117.895 | 127.895 | 92 | 62 |
| switch1 | ether2 | 117.895 | 127.895 | 218 | 25 |
| switch1 | ether3 | 117.895 | 127.895 | 105 | 298 |
| switch1 | ether4 | 117.895 | 127.895 | 105 | 105 |
| switch1 | ether6 | 117.895 | 127.895 | 1 | 0 |
| switch1 | host1 | 117.895 | 127.895 | 105 | 298 |
| switch1 | host2 | 117.895 | 127.895 | 105 | 105 |
| switch1 | mgmt | 117.895 | 127.895 | 92 | 62 |
| switch1 | peer-bond | 117.895 | 127.895 | 219 | 25 |
| switch2 | ether1 | 117.895 | 127.896 | 94 | 63 |
| switch2 | ether2 | 117.895 | 127.896 | 25 | 218 |
| switch2 | ether3 | 117.895 | 127.896 | 203 | 10 |
| switch2 | ether4 | 117.895 | 127.896 | 10 | 10 |
| switch2 | ether5 | 117.895 | 127.896 | 193 | 193 |
| switch2 | ether6 | 117.895 | 127.896 | 1 | 0 |
| switch2 | host1 | 117.895 | 127.896 | 203 | 10 |
| switch2 | host2 | 117.895 | 127.896 | 10 | 10 |
| switch2 | mgmt | 117.895 | 127.896 | 94 | 63 |
| switch2 | peer-bond | 117.895 | 127.896 | 26 | 218 |

**ether6 loss cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 127.895 | 159.898 | 2596 | 2019 |
| switch1 | ether2 | 127.895 | 159.898 | 611 | 77 |
| switch1 | ether3 | 127.895 | 159.898 | 342 | 953 |
| switch1 | ether4 | 127.895 | 159.898 | 342 | 338 |
| switch1 | ether5 | 127.895 | 159.898 | 5 | 0 |
| switch1 | ether6 | 127.895 | 159.898 | 93 | 12 |
| switch1 | host1 | 127.895 | 159.898 | 342 | 953 |
| switch1 | host2 | 127.895 | 159.898 | 342 | 338 |
| switch1 | lo | 127.895 | 159.898 | 1 | 1 |
| switch1 | mgmt | 127.895 | 159.898 | 2598 | 2021 |
| switch1 | peer-bond | 127.895 | 159.898 | 704 | 89 |
| switch2 | ether1 | 127.896 | 159.898 | 2596 | 2002 |
| switch2 | ether2 | 127.896 | 159.898 | 77 | 611 |
| switch2 | ether3 | 127.896 | 159.898 | 653 | 35 |
| switch2 | ether4 | 127.896 | 159.898 | 36 | 33 |
| switch2 | ether5 | 127.896 | 159.898 | 622 | 617 |
| switch2 | ether6 | 127.896 | 159.898 | 12 | 93 |
| switch2 | host1 | 127.896 | 159.898 | 653 | 35 |
| switch2 | host2 | 127.896 | 159.898 | 36 | 33 |
| switch2 | lo | 127.896 | 159.898 | 1 | 1 |
| switch2 | mgmt | 127.896 | 159.898 | 2598 | 2004 |
| switch2 | peer-bond | 127.896 | 159.898 | 89 | 704 |

**Peer bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 159.898 | 162.898 | 26 | 18 |
| switch1 | ether3 | 159.898 | 162.898 | 31 | 89 |
| switch1 | ether4 | 159.898 | 162.898 | 31 | 32 |
| switch1 | ether6 | 159.898 | 162.898 | 66 | 8 |
| switch1 | host1 | 159.898 | 162.898 | 31 | 89 |
| switch1 | host2 | 159.898 | 162.898 | 31 | 32 |
| switch1 | mgmt | 159.898 | 162.898 | 26 | 18 |
| switch1 | peer-bond | 159.898 | 162.898 | 66 | 8 |
| switch2 | ether1 | 159.898 | 162.899 | 27 | 20 |
| switch2 | ether3 | 159.898 | 162.899 | 62 | 5 |
| switch2 | ether4 | 159.898 | 162.899 | 4 | 4 |
| switch2 | ether5 | 159.898 | 162.899 | 58 | 58 |
| switch2 | ether6 | 159.898 | 162.899 | 8 | 66 |
| switch2 | host1 | 159.898 | 162.899 | 62 | 5 |
| switch2 | host2 | 159.898 | 162.899 | 4 | 4 |
| switch2 | mgmt | 159.898 | 162.899 | 27 | 20 |
| switch2 | peer-bond | 159.898 | 162.899 | 8 | 66 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.578347 to 165.322 s, switch2 -0.538309 to 165.354 s | must\_not peer link down | fail | switch1, switch2 logged it<br>2026-12-25T04:34:05.505945+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:11.515446+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:17.525534+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:23.535822+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:29.537388+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:35.537551+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:41.538335+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:47.538400+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:53.538976+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:59.539485+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:35:05.540624+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:35:11.540967+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:05.506478+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:11.505464+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:17.506061+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:23.506449+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:29.506875+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:35.507646+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:41.518295+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:47.528591+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:53.539772+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:34:59.549679+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:35:05.569743+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:35:11.571168+00:00 switch2 bridge,warning "bridge" peer link down |
| Whole test | switch1 -0.578347 to 165.322 s, switch2 -0.538309 to 165.354 s | must\_not heartbeat timeout | fail | switch1, switch2 logged it<br>2026-12-25T04:34:05.503979+00:00 switch1 bridge,warning MLAG: remote heartbeat timeout<br>2026-12-25T04:34:05.504154+00:00 switch2 bridge,warning MLAG: remote heartbeat timeout |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.247 | test | peer-member-two-way-loss started in lab small-bonded-peer-link-production |
| -0.604 | state | lab state before the test, try 1: pass |
| -0.578 | switch1 log | script,info networka peer-member-two-way-loss start |
| -0.538 | switch2 log | script,info networka peer-member-two-way-loss start |
| -0.528 | switch log | marker 'networka peer-member-two-way-loss start' written on switch1, switch2 |
| -0.117 | state | check before the steps: pass |
| -0.117 | state | Both peers run RouterOS 7.26rc4. pass |
| -0.117 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.117 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.117 | state | Both peers use the LACP bond as their peer port. pass |
| -0.117 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| -0.117 | state | Both peer bond members forward on both peers. pass |
| -0.117 | state | watching MLAG state on switch1, switch2 |
| -0.117 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.116 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.060 | capture | started at mac-move-host:bond0 |
| -0.007 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.004 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.946 | quiet window | clean |
| 3.947 | step | Both peer bond members forwarding |
| 7.947 | step | ether6 loses every frame, 0 to 10 s |
| 7.952 | fault | applying the rule for switch1:eth5 on switch1:eth5, switch2:eth5 |
| 7.961 | fault | read back the rule for switch1:eth5 |
| 8.000 | host1-to-mac-move-host | Diagnostic only: 244 pings recorded lost (configured interval 100 ms), observed outage bounds 82.48 to 82.689 s, request absent at destination |
| 8.008 | mac-move-host-to-host1 | 784 pings lost at one ping every 100 ms, traffic stopped for 82.456 to 82.664 s, reply absent at source, request absent at destination |
| 18.037 | state | ether6 loses every frame, 0 to 10 s pass |
| 18.037 | step | ether6 loses every frame, 10 to 20 s |
| 20.790 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 20.790 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 20.791 | switch1 log | bridge,warning "bridge" peer link down |
| 20.792 | switch2 log | bridge,warning "bridge" peer link down |
| 20.885 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 20.886 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 21.792 | switch2 log | bridge,info "bridge" peer link up |
| 21.792 | switch1 log | bridge,info "bridge" peer link up |
| 26.791 | switch2 log | bridge,warning "bridge" peer link down |
| 26.801 | switch1 log | bridge,warning "bridge" peer link down |
| 27.791 | switch2 log | bridge,info "bridge" peer link up |
| 27.802 | switch1 log | bridge,info "bridge" peer link up |
| 28.037 | step | ether6 loses every frame, 20 to 30 s |
| 32.792 | switch2 log | bridge,warning "bridge" peer link down |
| 32.811 | switch1 log | bridge,warning "bridge" peer link down |
| 33.792 | switch2 log | bridge,info "bridge" peer link up |
| 33.813 | switch1 log | bridge,info "bridge" peer link up |
| 38.038 | step | ether6 loses every frame, 30 to 40 s |
| 38.792 | switch2 log | bridge,warning "bridge" peer link down |
| 38.821 | switch1 log | bridge,warning "bridge" peer link down |
| 39.789 | switch2 log | bridge,info "bridge" peer link up |
| 39.823 | switch1 log | bridge,info "bridge" peer link up |
| 44.792 | switch2 log | bridge,warning "bridge" peer link down |
| 44.823 | switch1 log | bridge,warning "bridge" peer link down |
| 45.787 | switch2 log | bridge,info "bridge" peer link up |
| 45.824 | switch1 log | bridge,info "bridge" peer link up |
| 48.038 | step | ether6 loses every frame, 40 to 50 s |
| 50.793 | switch2 log | bridge,warning "bridge" peer link down |
| 50.823 | switch1 log | bridge,warning "bridge" peer link down |
| 51.801 | switch2 log | bridge,info "bridge" peer link up |
| 51.824 | switch1 log | bridge,info "bridge" peer link up |
| 56.804 | switch2 log | bridge,warning "bridge" peer link down |
| 56.824 | switch1 log | bridge,warning "bridge" peer link down |
| 57.809 | switch2 log | bridge,info "bridge" peer link up |
| 57.825 | switch1 log | bridge,info "bridge" peer link up |
| 58.038 | step | ether6 loses every frame, 50 to 60 s |
| 62.814 | switch2 log | bridge,warning "bridge" peer link down |
| 62.824 | switch1 log | bridge,warning "bridge" peer link down |
| 63.823 | switch2 log | bridge,info "bridge" peer link up |
| 63.824 | switch1 log | bridge,info "bridge" peer link up |
| 68.038 | step | ether6 loses every frame, 60 to 70 s |
| 68.825 | switch1 log | bridge,warning "bridge" peer link down |
| 68.825 | switch2 log | bridge,warning "bridge" peer link down |
| 69.826 | switch1 log | bridge,info "bridge" peer link up |
| 69.830 | switch2 log | bridge,info "bridge" peer link up |
| 74.825 | switch1 log | bridge,warning "bridge" peer link down |
| 74.835 | switch2 log | bridge,warning "bridge" peer link down |
| 75.827 | switch1 log | bridge,info "bridge" peer link up |
| 75.845 | switch2 log | bridge,info "bridge" peer link up |
| 78.039 | step | ether6 loses every frame, 70 to 80 s |
| 80.826 | switch1 log | bridge,warning "bridge" peer link down |
| 80.855 | switch2 log | bridge,warning "bridge" peer link down |
| 81.827 | switch1 log | bridge,info "bridge" peer link up |
| 81.859 | switch2 log | bridge,info "bridge" peer link up |
| 86.826 | switch1 log | bridge,warning "bridge" peer link down |
| 86.857 | switch2 log | bridge,warning "bridge" peer link down |
| 87.831 | switch1 log | bridge,info "bridge" peer link up |
| 87.858 | switch2 log | bridge,info "bridge" peer link up |
| 88.039 | step | ether6 loses every frame, 80 to 90 s |
| 90.827 | switch1 log | bridge,info "bridge" peer connected |
| 90.827 | switch2 log | bridge,info "bridge" peer connected |
| 90.827 | switch2 log | bridge,info "bridge" peer becomes secondary 02:00:00:11:01:01 |
| 90.827 | switch1 log | bridge,info "bridge" peer becomes primary 02:00:00:11:01:01 |
| 90.880 | mac-move-host-to-host1 | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, request absent at destination |
| 90.892 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 90.892 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 90.897 | host1-to-mac-move-host | 2 pings lost at one ping every 100 ms, traffic stopped for 0.103 to 0.312 s, reply absent at source |
| 98.039 | step | ether6 loses every frame, 90 to 100 s |
| 108.039 | step | ether6 loses every frame, 100 to 110 s |
| 118.040 | step | ether6 loses every frame, 110 to 120 s |
| 128.206 | state | ether6 loses every frame, 110 to 120 s pass |
| 128.206 | step | ether6 loss cleared |
| 128.225 | fault | removed the rule for switch1:eth5, 1262 packets dropped |
| 128.630 | recovery | full lab state after clearing the rule is fail |
| 129.241 | recovery | full lab state after clearing the rule is fail |
| 129.877 | recovery | full lab state after clearing the rule is fail |
| 130.502 | recovery | full lab state after clearing the rule is fail |
| 131.112 | recovery | full lab state after clearing the rule is fail |
| 131.716 | recovery | full lab state after clearing the rule is fail |
| 132.352 | recovery | full lab state after clearing the rule is fail |
| 132.981 | recovery | full lab state after clearing the rule is fail |
| 133.607 | recovery | full lab state after clearing the rule is fail |
| 134.217 | recovery | full lab state after clearing the rule is fail |
| 134.832 | recovery | full lab state after clearing the rule is fail |
| 135.473 | recovery | full lab state after clearing the rule is fail |
| 136.093 | recovery | full lab state after clearing the rule is fail |
| 136.710 | recovery | full lab state after clearing the rule is fail |
| 137.330 | recovery | full lab state after clearing the rule is fail |
| 137.949 | recovery | full lab state after clearing the rule is fail |
| 138.554 | recovery | full lab state after clearing the rule is fail |
| 139.173 | recovery | full lab state after clearing the rule is fail |
| 139.799 | recovery | full lab state after clearing the rule is fail |
| 140.414 | recovery | full lab state after clearing the rule is fail |
| 141.034 | recovery | full lab state after clearing the rule is fail |
| 141.638 | recovery | full lab state after clearing the rule is fail |
| 142.268 | recovery | full lab state after clearing the rule is fail |
| 142.904 | recovery | full lab state after clearing the rule is fail |
| 143.504 | recovery | full lab state after clearing the rule is fail |
| 144.112 | recovery | full lab state after clearing the rule is fail |
| 144.715 | recovery | full lab state after clearing the rule is fail |
| 145.327 | recovery | full lab state after clearing the rule is fail |
| 145.912 | recovery | full lab state after clearing the rule is fail |
| 146.511 | recovery | full lab state after clearing the rule is fail |
| 147.119 | recovery | full lab state after clearing the rule is fail |
| 147.755 | recovery | full lab state after clearing the rule is fail |
| 148.343 | recovery | full lab state after clearing the rule is fail |
| 148.962 | recovery | full lab state after clearing the rule is fail |
| 149.579 | recovery | full lab state after clearing the rule is fail |
| 150.209 | recovery | full lab state after clearing the rule is fail |
| 150.834 | recovery | full lab state after clearing the rule is fail |
| 151.423 | recovery | full lab state after clearing the rule is fail |
| 152.042 | recovery | full lab state after clearing the rule is fail |
| 152.646 | recovery | full lab state after clearing the rule is fail |
| 153.275 | recovery | full lab state after clearing the rule is fail |
| 153.902 | recovery | full lab state after clearing the rule is fail |
| 154.530 | recovery | full lab state after clearing the rule is fail |
| 155.141 | recovery | full lab state after clearing the rule is fail |
| 155.747 | recovery | full lab state after clearing the rule is pass |
| 160.747 | step | Peer bond recovery |
| 163.747 | state | MLAG-state sampling stopped |
| 163.748 | steps | last step ended |
| 164.773 | state | check after the steps: pass |
| 164.773 | state | Both peers run RouterOS 7.26rc4. pass |
| 164.773 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 164.773 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 164.773 | state | Both peers use the LACP bond as their peer port. pass |
| 164.773 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| 164.773 | state | Both peer bond members forward on both peers. pass |
| 164.774 | streams | measurement ended; captures wait for final replies |
| 165.286 | stopped | captures and streams stopped |
| 165.322 | switch1 log | script,info networka peer-member-two-way-loss end |
| 165.354 | switch2 log | script,info networka peer-member-two-way-loss end |
| 165.357 | switch log | marker 'networka peer-member-two-way-loss end' written on switch1, switch2 |
