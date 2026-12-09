# FAIL — peer-member-two-way-loss

Drop every frame in both directions on peer bond member ether6 while carrier stays up, as a failing SFP does, for 120 s. Measure how long ether6 stays in the bond, whether MLAG stays connected and the traffic outage.

- Log rule must\_not 'peer link down' on every is fail: switch1, switch2 logged it.
- Log rule must\_not 'heartbeat timeout' on every is fail: switch1, switch2 logged it.
- Step ether6 loses every frame, 0 to 10 s is fail.
- Step ether6 loses every frame, 10 to 20 s is fail.
- Step ether6 loses every frame, 20 to 30 s is fail.
- Step ether6 loses every frame, 30 to 40 s is error.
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
| ether6 loses every frame, 0 to 10 s | host1:bond0 → mac-move-host:bond0 | 4 s | 381 at one ping every 100 ms | 81.808 to 82.016 s | fail |
| ether6 loses every frame, 0 to 10 s | mac-move-host:bond0 → host1:bond0 | 4 s | 662 at one ping every 100 ms | 81.8958 to 82.104 s | fail |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → mac-move-host:bond0 | 4 s | 381 at one ping every 100 ms | 81.808 to 82.016 s | fail |
| ether6 loses every frame, 10 to 20 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 662 pings recorded lost, 93 sent in this step (configured interval 100 ms) | 81.8958 to 82.104 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → mac-move-host:bond0 | 4 s | 381 at one ping every 100 ms | 81.808 to 82.016 s | fail |
| ether6 loses every frame, 20 to 30 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 662 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 81.8958 to 82.104 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 381 pings recorded lost, 28 sent in this step (configured interval 100 ms) | 81.808 to 82.016 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 30 to 40 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 662 pings recorded lost, 73 sent in this step (configured interval 100 ms) | 81.8958 to 82.104 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 381 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 81.808 to 82.016 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 40 to 50 s | mac-move-host:bond0 → host1:bond0 | 4 s | 662 at one ping every 100 ms | 81.8958 to 82.104 s | fail |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 381 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 81.808 to 82.016 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 50 to 60 s | mac-move-host:bond0 → host1:bond0 | 4 s | 662 at one ping every 100 ms | 81.8958 to 82.104 s | fail |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 381 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 81.808 to 82.016 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 60 to 70 s | mac-move-host:bond0 → host1:bond0 | 4 s | 662 at one ping every 100 ms | 81.8958 to 82.104 s | fail |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 381 pings recorded lost, 46 sent in this step (configured interval 100 ms) | 81.808 to 82.016 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 70 to 80 s | mac-move-host:bond0 → host1:bond0 | 4 s | 662 at one ping every 100 ms | 81.8958 to 82.104 s | fail |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → mac-move-host:bond0 | 4 s | 381 at one ping every 100 ms | 81.808 to 82.016 s | fail |
| ether6 loses every frame, 80 to 90 s | mac-move-host:bond0 → host1:bond0 | 4 s | 662 at one ping every 100 ms | 81.8958 to 82.104 s | fail |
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

- switch1 · 163 samples, 0 unreachable, longest interval 1.00029 s.
- switch2 · 163 samples, 0 unreachable, longest interval 1.0004 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.113 | 3.888 | 40 | 31 |
| switch1 | ether3 | -0.113 | 3.888 | 38 | 109 |
| switch1 | ether4 | -0.113 | 3.888 | 38 | 39 |
| switch1 | ether6 | -0.113 | 3.888 | 79 | 9 |
| switch1 | host1 | -0.113 | 3.888 | 38 | 109 |
| switch1 | host2 | -0.113 | 3.888 | 38 | 39 |
| switch1 | mgmt | -0.113 | 3.888 | 39 | 30 |
| switch1 | peer-bond | -0.113 | 3.888 | 79 | 9 |
| switch2 | ether1 | -0.113 | 3.888 | 37 | 29 |
| switch2 | ether3 | -0.113 | 3.888 | 73 | 4 |
| switch2 | ether4 | -0.113 | 3.888 | 3 | 4 |
| switch2 | ether5 | -0.113 | 3.888 | 70 | 70 |
| switch2 | ether6 | -0.113 | 3.888 | 9 | 79 |
| switch2 | host1 | -0.113 | 3.888 | 73 | 4 |
| switch2 | host2 | -0.113 | 3.888 | 3 | 4 |
| switch2 | mgmt | -0.113 | 3.888 | 36 | 28 |
| switch2 | peer-bond | -0.113 | 3.888 | 9 | 79 |

**Both peer bond members forwarding**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.888 | 7.888 | 37 | 27 |
| switch1 | ether3 | 3.888 | 7.888 | 42 | 118 |
| switch1 | ether4 | 3.888 | 7.888 | 42 | 42 |
| switch1 | ether6 | 3.888 | 7.888 | 85 | 9 |
| switch1 | host1 | 3.888 | 7.888 | 42 | 118 |
| switch1 | host2 | 3.888 | 7.888 | 42 | 42 |
| switch1 | mgmt | 3.888 | 7.888 | 37 | 27 |
| switch1 | peer-bond | 3.888 | 7.888 | 85 | 9 |
| switch2 | ether1 | 3.888 | 7.888 | 39 | 28 |
| switch2 | ether3 | 3.888 | 7.888 | 80 | 4 |
| switch2 | ether4 | 3.888 | 7.888 | 4 | 4 |
| switch2 | ether5 | 3.888 | 7.888 | 76 | 76 |
| switch2 | ether6 | 3.888 | 7.888 | 9 | 85 |
| switch2 | host1 | 3.888 | 7.888 | 80 | 4 |
| switch2 | host2 | 3.888 | 7.888 | 4 | 4 |
| switch2 | mgmt | 3.888 | 7.888 | 39 | 28 |
| switch2 | peer-bond | 3.888 | 7.888 | 9 | 85 |

**ether6 loses every frame, 0 to 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.888 | 17.889 | 94 | 69 |
| switch1 | ether2 | 7.888 | 17.889 | 6 | 5 |
| switch1 | ether3 | 7.888 | 17.889 | 110 | 298 |
| switch1 | ether4 | 7.888 | 17.889 | 110 | 106 |
| switch1 | ether5 | 7.888 | 17.889 | 5 | 0 |
| switch1 | ether6 | 7.888 | 17.889 | 219 | 0 |
| switch1 | host1 | 7.888 | 17.889 | 110 | 298 |
| switch1 | host2 | 7.888 | 17.889 | 110 | 106 |
| switch1 | lo | 7.888 | 17.889 | 1 | 1 |
| switch1 | mgmt | 7.888 | 17.889 | 96 | 71 |
| switch1 | peer-bond | 7.888 | 17.889 | 225 | 5 |
| switch2 | ether1 | 7.888 | 17.889 | 90 | 66 |
| switch2 | ether2 | 7.888 | 17.889 | 5 | 6 |
| switch2 | ether3 | 7.888 | 17.889 | 115 | 11 |
| switch2 | ether4 | 7.888 | 17.889 | 15 | 11 |
| switch2 | ether5 | 7.888 | 17.889 | 12 | 100 |
| switch2 | ether6 | 7.888 | 17.889 | 28 | 7 |
| switch2 | host1 | 7.888 | 17.889 | 115 | 11 |
| switch2 | host2 | 7.888 | 17.889 | 15 | 11 |
| switch2 | lo | 7.888 | 17.889 | 1 | 1 |
| switch2 | mgmt | 7.888 | 17.889 | 92 | 68 |
| switch2 | peer-bond | 7.888 | 17.889 | 33 | 13 |

**ether6 loses every frame, 10 to 20 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.889 | 27.890 | 108 | 81 |
| switch1 | ether2 | 17.889 | 27.890 | 0 | 1 |
| switch1 | ether3 | 17.889 | 27.890 | 106 | 231 |
| switch1 | ether4 | 17.889 | 27.890 | 176 | 105 |
| switch1 | ether5 | 17.889 | 27.890 | 70 | 0 |
| switch1 | ether6 | 17.889 | 27.890 | 141 | 0 |
| switch1 | bridge | 17.889 | 27.890 | 4 | 0 |
| switch1 | host1 | 17.889 | 27.890 | 106 | 231 |
| switch1 | host2 | 17.889 | 27.890 | 176 | 105 |
| switch1 | mgmt | 17.889 | 27.890 | 108 | 81 |
| switch1 | peer-bond | 17.889 | 27.890 | 141 | 1 |
| switch2 | ether1 | 17.889 | 27.890 | 106 | 81 |
| switch2 | ether2 | 17.889 | 27.890 | 1 | 0 |
| switch2 | ether3 | 17.889 | 27.890 | 40 | 10 |
| switch2 | ether4 | 17.889 | 27.890 | 11 | 10 |
| switch2 | ether5 | 17.889 | 27.890 | 0 | 99 |
| switch2 | ether6 | 17.889 | 27.890 | 16 | 0 |
| switch2 | bridge | 17.889 | 27.890 | 4 | 0 |
| switch2 | host1 | 17.889 | 27.890 | 40 | 10 |
| switch2 | host2 | 17.889 | 27.890 | 11 | 10 |
| switch2 | mgmt | 17.889 | 27.890 | 106 | 81 |
| switch2 | peer-bond | 17.889 | 27.890 | 17 | 0 |

**ether6 loses every frame, 20 to 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 27.890 | 37.891 | 96 | 69 |
| switch1 | ether3 | 27.890 | 37.891 | 107 | 204 |
| switch1 | ether4 | 27.890 | 37.891 | 203 | 108 |
| switch1 | ether5 | 27.890 | 37.891 | 96 | 0 |
| switch1 | ether6 | 27.890 | 37.891 | 106 | 0 |
| switch1 | bridge | 27.890 | 37.891 | 2 | 0 |
| switch1 | host1 | 27.890 | 37.891 | 107 | 204 |
| switch1 | host2 | 27.890 | 37.891 | 203 | 108 |
| switch1 | mgmt | 27.890 | 37.891 | 95 | 68 |
| switch1 | peer-bond | 27.890 | 37.891 | 106 | 0 |
| switch2 | ether1 | 27.890 | 37.891 | 95 | 68 |
| switch2 | ether3 | 27.890 | 37.891 | 9 | 10 |
| switch2 | ether4 | 27.890 | 37.891 | 9 | 10 |
| switch2 | ether5 | 27.890 | 37.891 | 0 | 12 |
| switch2 | ether6 | 27.890 | 37.891 | 20 | 0 |
| switch2 | bridge | 27.890 | 37.891 | 2 | 0 |
| switch2 | host1 | 27.890 | 37.891 | 9 | 10 |
| switch2 | host2 | 27.890 | 37.891 | 9 | 10 |
| switch2 | mgmt | 27.890 | 37.891 | 95 | 67 |
| switch2 | peer-bond | 27.890 | 37.891 | 20 | 0 |

**ether6 loses every frame, 30 to 40 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.891 | 47.892 | 95 | 65 |
| switch1 | ether2 | 37.891 | 47.892 | 7 | 0 |
| switch1 | ether3 | 37.891 | 47.892 | 111 | 148 |
| switch1 | ether4 | 37.891 | 47.892 | 154 | 105 |
| switch1 | ether5 | 37.891 | 47.892 | 48 | 0 |
| switch1 | ether6 | 37.891 | 47.892 | 45 | 0 |
| switch1 | bridge | 37.891 | 47.892 | 4 | 0 |
| switch1 | host1 | 37.891 | 47.892 | 111 | 148 |
| switch1 | host2 | 37.891 | 47.892 | 154 | 105 |
| switch1 | lo | 37.891 | 47.892 | 1 | 1 |
| switch1 | mgmt | 37.891 | 47.892 | 97 | 67 |
| switch1 | peer-bond | 37.891 | 47.892 | 52 | 0 |
| switch2 | ether1 | 37.891 | 47.892 | 96 | 66 |
| switch2 | ether2 | 37.891 | 47.892 | 0 | 7 |
| switch2 | ether3 | 37.891 | 47.892 | 10 | 9 |
| switch2 | ether4 | 37.891 | 47.892 | 10 | 9 |
| switch2 | ether5 | 37.891 | 47.892 | 12 | 80 |
| switch2 | ether6 | 37.891 | 47.892 | 41 | 0 |
| switch2 | bridge | 37.891 | 47.892 | 4 | 0 |
| switch2 | host1 | 37.891 | 47.892 | 10 | 9 |
| switch2 | host2 | 37.891 | 47.892 | 10 | 9 |
| switch2 | lo | 37.891 | 47.892 | 1 | 1 |
| switch2 | mgmt | 37.891 | 47.892 | 98 | 68 |
| switch2 | peer-bond | 37.891 | 47.892 | 41 | 7 |

**ether6 loses every frame, 40 to 50 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.892 | 57.893 | 97 | 68 |
| switch1 | ether2 | 47.892 | 57.893 | 10 | 1 |
| switch1 | ether3 | 47.892 | 57.893 | 105 | 115 |
| switch1 | ether4 | 47.892 | 57.893 | 114 | 106 |
| switch1 | ether5 | 47.892 | 57.893 | 9 | 0 |
| switch1 | ether6 | 47.892 | 57.893 | 10 | 0 |
| switch1 | bridge | 47.892 | 57.893 | 4 | 0 |
| switch1 | host1 | 47.892 | 57.893 | 105 | 115 |
| switch1 | host2 | 47.892 | 57.893 | 114 | 106 |
| switch1 | mgmt | 47.892 | 57.893 | 97 | 68 |
| switch1 | peer-bond | 47.892 | 57.893 | 20 | 1 |
| switch2 | ether1 | 47.892 | 57.893 | 99 | 70 |
| switch2 | ether2 | 47.892 | 57.893 | 1 | 10 |
| switch2 | ether3 | 47.892 | 57.893 | 9 | 10 |
| switch2 | ether4 | 47.892 | 57.893 | 9 | 10 |
| switch2 | ether5 | 47.892 | 57.893 | 9 | 110 |
| switch2 | ether6 | 47.892 | 57.893 | 121 | 0 |
| switch2 | bridge | 47.892 | 57.893 | 4 | 0 |
| switch2 | host1 | 47.892 | 57.893 | 9 | 10 |
| switch2 | host2 | 47.892 | 57.893 | 9 | 10 |
| switch2 | mgmt | 47.892 | 57.893 | 98 | 69 |
| switch2 | peer-bond | 47.892 | 57.893 | 122 | 10 |

**ether6 loses every frame, 50 to 60 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 57.893 | 67.894 | 95 | 68 |
| switch1 | ether2 | 57.893 | 67.894 | 11 | 0 |
| switch1 | ether3 | 57.893 | 67.894 | 107 | 117 |
| switch1 | ether4 | 57.893 | 67.894 | 116 | 108 |
| switch1 | ether5 | 57.893 | 67.894 | 11 | 0 |
| switch1 | ether6 | 57.893 | 67.894 | 10 | 0 |
| switch1 | bridge | 57.893 | 67.894 | 2 | 0 |
| switch1 | host1 | 57.893 | 67.894 | 107 | 117 |
| switch1 | host2 | 57.893 | 67.894 | 116 | 108 |
| switch1 | mgmt | 57.893 | 67.894 | 94 | 67 |
| switch1 | peer-bond | 57.893 | 67.894 | 21 | 0 |
| switch2 | ether1 | 57.893 | 67.894 | 93 | 69 |
| switch2 | ether2 | 57.893 | 67.894 | 0 | 11 |
| switch2 | ether3 | 57.893 | 67.894 | 9 | 10 |
| switch2 | ether4 | 57.893 | 67.894 | 9 | 10 |
| switch2 | ether5 | 57.893 | 67.894 | 11 | 107 |
| switch2 | ether6 | 57.893 | 67.894 | 117 | 0 |
| switch2 | bridge | 57.893 | 67.894 | 2 | 0 |
| switch2 | host1 | 57.893 | 67.894 | 9 | 10 |
| switch2 | host2 | 57.893 | 67.894 | 9 | 10 |
| switch2 | mgmt | 57.893 | 67.894 | 93 | 69 |
| switch2 | peer-bond | 57.893 | 67.894 | 117 | 11 |

**ether6 loses every frame, 60 to 70 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 67.894 | 77.895 | 93 | 69 |
| switch1 | ether2 | 67.894 | 77.895 | 10 | 1 |
| switch1 | ether3 | 67.894 | 77.895 | 111 | 115 |
| switch1 | ether4 | 67.894 | 77.895 | 121 | 105 |
| switch1 | ether5 | 67.894 | 77.895 | 16 | 0 |
| switch1 | ether6 | 67.894 | 77.895 | 10 | 0 |
| switch1 | bridge | 67.894 | 77.895 | 4 | 0 |
| switch1 | host1 | 67.894 | 77.895 | 111 | 115 |
| switch1 | host2 | 67.894 | 77.895 | 121 | 105 |
| switch1 | lo | 67.894 | 77.895 | 1 | 1 |
| switch1 | mgmt | 67.894 | 77.895 | 95 | 70 |
| switch1 | peer-bond | 67.894 | 77.895 | 20 | 1 |
| switch2 | ether1 | 67.894 | 77.895 | 94 | 68 |
| switch2 | ether2 | 67.894 | 77.895 | 1 | 10 |
| switch2 | ether3 | 67.894 | 77.895 | 9 | 9 |
| switch2 | ether4 | 67.894 | 77.895 | 9 | 9 |
| switch2 | ether5 | 67.894 | 77.895 | 15 | 110 |
| switch2 | ether6 | 67.894 | 77.895 | 119 | 0 |
| switch2 | bridge | 67.894 | 77.895 | 4 | 0 |
| switch2 | host1 | 67.894 | 77.895 | 9 | 9 |
| switch2 | host2 | 67.894 | 77.895 | 9 | 9 |
| switch2 | lo | 67.894 | 77.895 | 1 | 1 |
| switch2 | mgmt | 67.894 | 77.895 | 96 | 70 |
| switch2 | peer-bond | 67.894 | 77.895 | 120 | 10 |

**ether6 loses every frame, 70 to 80 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 77.895 | 87.896 | 98 | 69 |
| switch1 | ether2 | 77.895 | 87.896 | 7 | 45 |
| switch1 | ether3 | 77.895 | 87.896 | 146 | 193 |
| switch1 | ether4 | 77.895 | 87.896 | 174 | 107 |
| switch1 | ether5 | 77.895 | 87.896 | 68 | 0 |
| switch1 | ether6 | 77.895 | 87.896 | 98 | 0 |
| switch1 | bridge | 77.895 | 87.896 | 4 | 0 |
| switch1 | host1 | 77.895 | 87.896 | 146 | 193 |
| switch1 | host2 | 77.895 | 87.896 | 174 | 107 |
| switch1 | mgmt | 77.895 | 87.896 | 98 | 69 |
| switch1 | peer-bond | 77.895 | 87.896 | 105 | 45 |
| switch2 | ether1 | 77.895 | 87.897 | 99 | 67 |
| switch2 | ether2 | 77.895 | 87.897 | 45 | 7 |
| switch2 | ether3 | 77.895 | 87.897 | 9 | 10 |
| switch2 | ether4 | 77.895 | 87.897 | 9 | 10 |
| switch2 | ether5 | 77.895 | 87.897 | 6 | 106 |
| switch2 | ether6 | 77.895 | 87.897 | 76 | 0 |
| switch2 | bridge | 77.895 | 87.897 | 4 | 0 |
| switch2 | host1 | 77.895 | 87.897 | 9 | 10 |
| switch2 | host2 | 77.895 | 87.897 | 9 | 10 |
| switch2 | mgmt | 77.895 | 87.897 | 99 | 67 |
| switch2 | peer-bond | 77.895 | 87.897 | 121 | 7 |

**ether6 loses every frame, 80 to 90 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 87.896 | 97.897 | 97 | 70 |
| switch1 | ether2 | 87.896 | 97.897 | 182 | 50 |
| switch1 | ether3 | 87.896 | 97.897 | 125 | 294 |
| switch1 | ether4 | 87.896 | 97.897 | 143 | 105 |
| switch1 | ether5 | 87.896 | 97.897 | 37 | 0 |
| switch1 | ether6 | 87.896 | 97.897 | 45 | 0 |
| switch1 | bridge | 87.896 | 97.897 | 2 | 0 |
| switch1 | host1 | 87.896 | 97.897 | 125 | 294 |
| switch1 | host2 | 87.896 | 97.897 | 143 | 105 |
| switch1 | mgmt | 87.896 | 97.897 | 96 | 69 |
| switch1 | peer-bond | 87.896 | 97.897 | 227 | 50 |
| switch2 | ether1 | 87.897 | 97.897 | 96 | 68 |
| switch2 | ether2 | 87.897 | 97.897 | 50 | 182 |
| switch2 | ether3 | 87.897 | 97.897 | 160 | 11 |
| switch2 | ether4 | 87.897 | 97.897 | 11 | 10 |
| switch2 | ether5 | 87.897 | 97.897 | 153 | 176 |
| switch2 | bridge | 87.897 | 97.897 | 2 | 0 |
| switch2 | host1 | 87.897 | 97.897 | 160 | 11 |
| switch2 | host2 | 87.897 | 97.897 | 11 | 10 |
| switch2 | mgmt | 87.897 | 97.897 | 95 | 67 |
| switch2 | peer-bond | 87.897 | 97.897 | 50 | 182 |

**ether6 loses every frame, 90 to 100 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 97.897 | 107.898 | 94 | 69 |
| switch1 | ether2 | 97.897 | 107.898 | 222 | 29 |
| switch1 | ether3 | 97.897 | 107.898 | 111 | 300 |
| switch1 | ether4 | 97.897 | 107.898 | 112 | 107 |
| switch1 | ether5 | 97.897 | 107.898 | 6 | 0 |
| switch1 | host1 | 97.897 | 107.898 | 111 | 300 |
| switch1 | host2 | 97.897 | 107.898 | 112 | 107 |
| switch1 | lo | 97.897 | 107.898 | 1 | 1 |
| switch1 | mgmt | 97.897 | 107.898 | 96 | 71 |
| switch1 | peer-bond | 97.897 | 107.898 | 222 | 29 |
| switch2 | ether1 | 97.897 | 107.898 | 94 | 69 |
| switch2 | ether2 | 97.897 | 107.898 | 29 | 222 |
| switch2 | ether3 | 97.897 | 107.898 | 206 | 10 |
| switch2 | ether4 | 97.897 | 107.898 | 14 | 10 |
| switch2 | ether5 | 97.897 | 107.898 | 198 | 192 |
| switch2 | host1 | 97.897 | 107.898 | 206 | 10 |
| switch2 | host2 | 97.897 | 107.898 | 14 | 10 |
| switch2 | lo | 97.897 | 107.898 | 1 | 1 |
| switch2 | mgmt | 97.897 | 107.898 | 96 | 71 |
| switch2 | peer-bond | 97.897 | 107.898 | 29 | 222 |

**ether6 loses every frame, 100 to 110 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 107.898 | 117.899 | 91 | 70 |
| switch1 | ether2 | 107.898 | 117.899 | 217 | 25 |
| switch1 | ether3 | 107.898 | 117.899 | 105 | 298 |
| switch1 | ether4 | 107.898 | 117.899 | 105 | 106 |
| switch1 | host1 | 107.898 | 117.899 | 105 | 298 |
| switch1 | host2 | 107.898 | 117.899 | 105 | 106 |
| switch1 | mgmt | 107.898 | 117.899 | 91 | 70 |
| switch1 | peer-bond | 107.898 | 117.899 | 217 | 25 |
| switch2 | ether1 | 107.898 | 117.899 | 89 | 66 |
| switch2 | ether2 | 107.898 | 117.899 | 25 | 217 |
| switch2 | ether3 | 107.898 | 117.899 | 202 | 11 |
| switch2 | ether4 | 107.898 | 117.899 | 10 | 11 |
| switch2 | ether5 | 107.898 | 117.899 | 192 | 192 |
| switch2 | host1 | 107.898 | 117.899 | 202 | 11 |
| switch2 | host2 | 107.898 | 117.899 | 10 | 11 |
| switch2 | mgmt | 107.898 | 117.899 | 89 | 66 |
| switch2 | peer-bond | 107.898 | 117.899 | 25 | 217 |

**ether6 loses every frame, 110 to 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 117.899 | 127.900 | 91 | 68 |
| switch1 | ether2 | 117.899 | 127.900 | 221 | 28 |
| switch1 | ether3 | 117.899 | 127.900 | 105 | 298 |
| switch1 | ether4 | 117.899 | 127.900 | 105 | 105 |
| switch1 | ether6 | 117.899 | 127.900 | 1 | 0 |
| switch1 | host1 | 117.899 | 127.900 | 105 | 298 |
| switch1 | host2 | 117.899 | 127.900 | 105 | 105 |
| switch1 | mgmt | 117.899 | 127.900 | 91 | 68 |
| switch1 | peer-bond | 117.899 | 127.900 | 222 | 28 |
| switch2 | ether1 | 117.899 | 127.901 | 94 | 68 |
| switch2 | ether2 | 117.899 | 127.901 | 28 | 221 |
| switch2 | ether3 | 117.899 | 127.901 | 203 | 10 |
| switch2 | ether4 | 117.899 | 127.901 | 9 | 9 |
| switch2 | ether5 | 117.899 | 127.901 | 194 | 194 |
| switch2 | ether6 | 117.899 | 127.901 | 1 | 0 |
| switch2 | host1 | 117.899 | 127.901 | 203 | 10 |
| switch2 | host2 | 117.899 | 127.901 | 9 | 9 |
| switch2 | mgmt | 117.899 | 127.901 | 94 | 68 |
| switch2 | peer-bond | 117.899 | 127.901 | 29 | 221 |

**ether6 loss cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 127.900 | 158.904 | 2434 | 1882 |
| switch1 | ether2 | 127.900 | 158.904 | 569 | 68 |
| switch1 | ether3 | 127.900 | 158.904 | 331 | 924 |
| switch1 | ether4 | 127.900 | 158.904 | 331 | 328 |
| switch1 | ether5 | 127.900 | 158.904 | 5 | 0 |
| switch1 | ether6 | 127.900 | 158.904 | 109 | 14 |
| switch1 | host1 | 127.900 | 158.904 | 331 | 924 |
| switch1 | host2 | 127.900 | 158.904 | 331 | 328 |
| switch1 | lo | 127.900 | 158.904 | 1 | 1 |
| switch1 | mgmt | 127.900 | 158.904 | 2436 | 1884 |
| switch1 | peer-bond | 127.900 | 158.904 | 678 | 82 |
| switch2 | ether1 | 127.901 | 158.904 | 2429 | 1884 |
| switch2 | ether2 | 127.901 | 158.904 | 68 | 569 |
| switch2 | ether3 | 127.901 | 158.904 | 634 | 34 |
| switch2 | ether4 | 127.901 | 158.904 | 35 | 32 |
| switch2 | ether5 | 127.901 | 158.904 | 604 | 599 |
| switch2 | ether6 | 127.901 | 158.904 | 14 | 110 |
| switch2 | host1 | 127.901 | 158.904 | 634 | 34 |
| switch2 | host2 | 127.901 | 158.904 | 35 | 32 |
| switch2 | lo | 127.901 | 158.904 | 1 | 1 |
| switch2 | mgmt | 127.901 | 158.904 | 2431 | 1886 |
| switch2 | peer-bond | 127.901 | 158.904 | 82 | 679 |

**Peer bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 158.904 | 161.904 | 30 | 19 |
| switch1 | ether3 | 158.904 | 161.904 | 32 | 89 |
| switch1 | ether4 | 158.904 | 161.904 | 32 | 32 |
| switch1 | ether6 | 158.904 | 161.904 | 65 | 7 |
| switch1 | host1 | 158.904 | 161.904 | 32 | 89 |
| switch1 | host2 | 158.904 | 161.904 | 32 | 32 |
| switch1 | mgmt | 158.904 | 161.904 | 30 | 19 |
| switch1 | peer-bond | 158.904 | 161.904 | 65 | 7 |
| switch2 | ether1 | 158.904 | 161.904 | 29 | 21 |
| switch2 | ether3 | 158.904 | 161.904 | 59 | 3 |
| switch2 | ether4 | 158.904 | 161.904 | 3 | 3 |
| switch2 | ether5 | 158.904 | 161.904 | 56 | 56 |
| switch2 | ether6 | 158.904 | 161.904 | 7 | 64 |
| switch2 | host1 | 158.904 | 161.904 | 59 | 3 |
| switch2 | host2 | 158.904 | 161.904 | 3 | 3 |
| switch2 | mgmt | 158.904 | 161.904 | 29 | 21 |
| switch2 | peer-bond | 158.904 | 161.904 | 7 | 64 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -1.48153 to 164.569 s, switch2 -1.44955 to 164.612 s | must\_not peer link down | fail | switch1, switch2 logged it<br>2026-12-09T17:42:30.592419+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:42:36.601865+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:42:42.602360+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:42:48.623109+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:42:54.644039+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:00.654901+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:06.655584+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:12.655392+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:18.656069+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:24.657038+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:30.657817+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:36.659290+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:42:30.591744+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:42:36.592544+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:42:42.593468+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:42:48.593644+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:42:54.593880+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:00.594691+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:06.595601+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:12.595616+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:18.606354+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:24.607560+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:30.607661+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:43:36.608925+00:00 switch2 bridge,warning "bridge" peer link down |
| Whole test | switch1 -1.48153 to 164.569 s, switch2 -1.44955 to 164.612 s | must\_not heartbeat timeout | fail | switch1, switch2 logged it<br>2026-12-09T17:42:30.590844+00:00 switch1 bridge,warning MLAG: remote heartbeat timeout<br>2026-12-09T17:42:30.591180+00:00 switch2 bridge,warning MLAG: remote heartbeat timeout |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.134 | test | peer-member-two-way-loss started in lab small-bonded-peer-link-production |
| -1.518 | state | lab state before the test, try 1: pass |
| -1.482 | switch1 log | script,info networka peer-member-two-way-loss start |
| -1.450 | switch2 log | script,info networka peer-member-two-way-loss start |
| -1.442 | switch log | marker 'networka peer-member-two-way-loss start' written on switch1, switch2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | Both peers run RouterOS 7.26rc2. pass |
| -0.113 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.113 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.113 | state | Both peers use the LACP bond as their peer port. pass |
| -0.113 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| -0.113 | state | Both peer bond members forward on both peers. pass |
| -0.113 | state | watching MLAG state on switch1, switch2 |
| -0.113 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.113 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at mac-move-host:bond0 |
| -0.006 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.003 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.894 | quiet window | clean |
| 3.894 | step | Both peer bond members forwarding |
| 7.894 | step | ether6 loses every frame, 0 to 10 s |
| 7.898 | fault | applying the rule for switch1:eth5 on switch1:eth5, switch2:eth5 |
| 7.905 | mac-move-host-to-host1 | Diagnostic only: 662 pings recorded lost (configured interval 100 ms), observed outage bounds 81.8958 to 82.104 s, reply absent at source, request absent at destination |
| 7.905 | fault | read back the rule for switch1:eth5 |
| 8.001 | host1-to-mac-move-host | Diagnostic only: 381 pings recorded lost (configured interval 100 ms), observed outage bounds 81.808 to 82.016 s, reply absent at source, request absent at destination |
| 18.067 | state | ether6 loses every frame, 0 to 10 s pass |
| 18.067 | step | ether6 loses every frame, 10 to 20 s |
| 20.413 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 20.414 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 20.414 | switch2 log | bridge,warning "bridge" peer link down |
| 20.415 | switch1 log | bridge,warning "bridge" peer link down |
| 20.889 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 20.890 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 21.414 | switch2 log | bridge,info "bridge" peer link up |
| 21.423 | switch1 log | bridge,info "bridge" peer link up |
| 26.415 | switch2 log | bridge,warning "bridge" peer link down |
| 26.424 | switch1 log | bridge,warning "bridge" peer link down |
| 27.414 | switch2 log | bridge,info "bridge" peer link up |
| 27.424 | switch1 log | bridge,info "bridge" peer link up |
| 28.067 | step | ether6 loses every frame, 20 to 30 s |
| 32.416 | switch2 log | bridge,warning "bridge" peer link down |
| 32.425 | switch1 log | bridge,warning "bridge" peer link down |
| 33.414 | switch2 log | bridge,info "bridge" peer link up |
| 33.436 | switch1 log | bridge,info "bridge" peer link up |
| 38.068 | step | ether6 loses every frame, 30 to 40 s |
| 38.416 | switch2 log | bridge,warning "bridge" peer link down |
| 38.445 | switch1 log | bridge,warning "bridge" peer link down |
| 39.416 | switch2 log | bridge,info "bridge" peer link up |
| 39.456 | switch1 log | bridge,info "bridge" peer link up |
| 44.416 | switch2 log | bridge,warning "bridge" peer link down |
| 44.466 | switch1 log | bridge,warning "bridge" peer link down |
| 45.418 | switch2 log | bridge,info "bridge" peer link up |
| 45.476 | switch1 log | bridge,info "bridge" peer link up |
| 48.068 | step | ether6 loses every frame, 40 to 50 s |
| 50.417 | switch2 log | bridge,warning "bridge" peer link down |
| 50.477 | switch1 log | bridge,warning "bridge" peer link down |
| 51.417 | switch2 log | bridge,info "bridge" peer link up |
| 51.480 | switch1 log | bridge,info "bridge" peer link up |
| 56.418 | switch2 log | bridge,warning "bridge" peer link down |
| 56.478 | switch1 log | bridge,warning "bridge" peer link down |
| 57.417 | switch2 log | bridge,info "bridge" peer link up |
| 57.477 | switch1 log | bridge,info "bridge" peer link up |
| 58.068 | step | ether6 loses every frame, 50 to 60 s |
| 62.418 | switch2 log | bridge,warning "bridge" peer link down |
| 62.478 | switch1 log | bridge,warning "bridge" peer link down |
| 63.422 | switch2 log | bridge,info "bridge" peer link up |
| 63.478 | switch1 log | bridge,info "bridge" peer link up |
| 68.068 | step | ether6 loses every frame, 60 to 70 s |
| 68.429 | switch2 log | bridge,warning "bridge" peer link down |
| 68.478 | switch1 log | bridge,warning "bridge" peer link down |
| 69.428 | switch2 log | bridge,info "bridge" peer link up |
| 69.478 | switch1 log | bridge,info "bridge" peer link up |
| 74.430 | switch2 log | bridge,warning "bridge" peer link down |
| 74.479 | switch1 log | bridge,warning "bridge" peer link down |
| 75.423 | switch2 log | bridge,info "bridge" peer link up |
| 75.479 | switch1 log | bridge,info "bridge" peer link up |
| 78.069 | step | ether6 loses every frame, 70 to 80 s |
| 80.430 | switch2 log | bridge,warning "bridge" peer link down |
| 80.480 | switch1 log | bridge,warning "bridge" peer link down |
| 81.430 | switch2 log | bridge,info "bridge" peer link up |
| 81.480 | switch1 log | bridge,info "bridge" peer link up |
| 86.431 | switch2 log | bridge,warning "bridge" peer link down |
| 86.482 | switch1 log | bridge,warning "bridge" peer link down |
| 87.440 | switch2 log | bridge,info "bridge" peer link up |
| 87.480 | switch1 log | bridge,info "bridge" peer link up |
| 88.069 | step | ether6 loses every frame, 80 to 90 s |
| 89.482 | switch1 log | bridge,info "bridge" peer connected |
| 89.482 | switch2 log | bridge,info "bridge" peer connected |
| 89.482 | switch2 log | bridge,info "bridge" peer becomes secondary 02:00:00:11:01:01 |
| 89.482 | switch1 log | bridge,info "bridge" peer becomes primary 02:00:00:11:01:01 |
| 89.896 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 89.897 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 98.069 | step | ether6 loses every frame, 90 to 100 s |
| 108.069 | step | ether6 loses every frame, 100 to 110 s |
| 118.070 | step | ether6 loses every frame, 110 to 120 s |
| 128.400 | state | ether6 loses every frame, 110 to 120 s pass |
| 128.400 | step | ether6 loss cleared |
| 128.414 | fault | removed the rule for switch1:eth5, 1217 packets dropped |
| 128.830 | recovery | full lab state after clearing the rule is fail |
| 129.457 | recovery | full lab state after clearing the rule is fail |
| 130.077 | recovery | full lab state after clearing the rule is fail |
| 130.704 | recovery | full lab state after clearing the rule is fail |
| 131.323 | recovery | full lab state after clearing the rule is fail |
| 131.939 | recovery | full lab state after clearing the rule is fail |
| 132.534 | recovery | full lab state after clearing the rule is fail |
| 133.155 | recovery | full lab state after clearing the rule is fail |
| 133.741 | recovery | full lab state after clearing the rule is fail |
| 134.367 | recovery | full lab state after clearing the rule is fail |
| 134.997 | recovery | full lab state after clearing the rule is fail |
| 135.583 | recovery | full lab state after clearing the rule is fail |
| 136.214 | recovery | full lab state after clearing the rule is fail |
| 136.840 | recovery | full lab state after clearing the rule is fail |
| 137.456 | recovery | full lab state after clearing the rule is fail |
| 138.088 | recovery | full lab state after clearing the rule is fail |
| 138.694 | recovery | full lab state after clearing the rule is fail |
| 139.316 | recovery | full lab state after clearing the rule is fail |
| 139.934 | recovery | full lab state after clearing the rule is fail |
| 140.549 | recovery | full lab state after clearing the rule is fail |
| 141.180 | recovery | full lab state after clearing the rule is fail |
| 141.798 | recovery | full lab state after clearing the rule is fail |
| 142.393 | recovery | full lab state after clearing the rule is fail |
| 143.002 | recovery | full lab state after clearing the rule is fail |
| 143.617 | recovery | full lab state after clearing the rule is fail |
| 144.252 | recovery | full lab state after clearing the rule is fail |
| 144.867 | recovery | full lab state after clearing the rule is fail |
| 145.503 | recovery | full lab state after clearing the rule is fail |
| 146.126 | recovery | full lab state after clearing the rule is fail |
| 146.753 | recovery | full lab state after clearing the rule is fail |
| 147.369 | recovery | full lab state after clearing the rule is fail |
| 147.998 | recovery | full lab state after clearing the rule is fail |
| 148.598 | recovery | full lab state after clearing the rule is fail |
| 149.222 | recovery | full lab state after clearing the rule is fail |
| 149.848 | recovery | full lab state after clearing the rule is fail |
| 150.463 | recovery | full lab state after clearing the rule is fail |
| 151.086 | recovery | full lab state after clearing the rule is fail |
| 151.702 | recovery | full lab state after clearing the rule is fail |
| 152.323 | recovery | full lab state after clearing the rule is fail |
| 152.928 | recovery | full lab state after clearing the rule is fail |
| 153.533 | recovery | full lab state after clearing the rule is fail |
| 154.162 | recovery | full lab state after clearing the rule is pass |
| 159.162 | step | Peer bond recovery |
| 162.163 | state | MLAG-state sampling stopped |
| 162.163 | steps | last step ended |
| 164.019 | state | check after the steps: pass |
| 164.019 | state | Both peers run RouterOS 7.26rc2. pass |
| 164.019 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 164.019 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 164.019 | state | Both peers use the LACP bond as their peer port. pass |
| 164.019 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| 164.019 | state | Both peer bond members forward on both peers. pass |
| 164.019 | streams | measurement ended; captures wait for final replies |
| 164.536 | stopped | captures and streams stopped |
| 164.569 | switch1 log | script,info networka peer-member-two-way-loss end |
| 164.612 | switch2 log | script,info networka peer-member-two-way-loss end |
| 164.623 | switch log | marker 'networka peer-member-two-way-loss end' written on switch1, switch2 |
