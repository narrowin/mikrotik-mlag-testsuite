# FAIL — peer-member-one-way-loss

Drop every frame that switch1 sends on peer bond member ether6 while carrier stays up, as a failing SFP does, for 120 s. Measure how long ether6 stays in the bond, whether MLAG stays connected and the traffic outage.

- Log rule must\_not 'peer link down' on every is fail: switch1, switch2 logged it.
- Log rule must\_not 'heartbeat timeout' on every is fail: switch2 logged it.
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
| ether6 loses every frame, 0 to 10 s | host1:bond0 → mac-move-host:bond0 | 4 s | 758 at one ping every 100 ms | 82.304 to 82.512 s | fail |
| ether6 loses every frame, 0 to 10 s | mac-move-host:bond0 → host1:bond0 | 4 s | 462 at one ping every 100 ms | 82.2 to 82.408 s | fail |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → mac-move-host:bond0 | 4 s | 758 at one ping every 100 ms | 82.304 to 82.512 s | fail |
| ether6 loses every frame, 10 to 20 s | mac-move-host:bond0 → host1:bond0 | 4 s | 462 at one ping every 100 ms | 82.2 to 82.408 s | fail |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 758 pings recorded lost, 62 sent in this step (configured interval 100 ms) | 82.304 to 82.512 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 20 to 30 s | mac-move-host:bond0 → host1:bond0 | 4 s | 462 at one ping every 100 ms | 82.2 to 82.408 s | fail |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → mac-move-host:bond0 | 4 s | 758 at one ping every 100 ms | 82.304 to 82.512 s | fail |
| ether6 loses every frame, 30 to 40 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 462 pings recorded lost, 70 sent in this step (configured interval 100 ms) | 82.2 to 82.408 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → mac-move-host:bond0 | 4 s | 758 at one ping every 100 ms | 82.304 to 82.512 s | fail |
| ether6 loses every frame, 40 to 50 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 462 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 82.2 to 82.408 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → mac-move-host:bond0 | 4 s | 758 at one ping every 100 ms | 82.304 to 82.512 s | fail |
| ether6 loses every frame, 50 to 60 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 462 pings recorded lost, 76 sent in this step (configured interval 100 ms) | 82.2 to 82.408 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → mac-move-host:bond0 | 4 s | 758 at one ping every 100 ms | 82.304 to 82.512 s | fail |
| ether6 loses every frame, 60 to 70 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 462 pings recorded lost, 8 sent in this step (configured interval 100 ms) | 82.2 to 82.408 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → mac-move-host:bond0 | 4 s | 758 at one ping every 100 ms | 82.304 to 82.512 s | fail |
| ether6 loses every frame, 70 to 80 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 462 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 82.2 to 82.408 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → mac-move-host:bond0 | 4 s | 760 at one ping every 100 ms | 82.304 to 82.512 s | fail |
| ether6 loses every frame, 80 to 90 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 465 pings recorded lost, 93 sent in this step (configured interval 100 ms) | 82.2 to 82.408 s (diagnostic) | error. Sender cadence was invalid in this step. |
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

- switch1 · 160 samples, 0 unreachable, longest interval 1.00219 s.
- switch2 · 160 samples, 0 unreachable, longest interval 1.00241 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.165 | 3.835 | 213 | 149 |
| switch1 | ether2 | -0.165 | 3.835 | 7 | 5 |
| switch1 | ether3 | -0.165 | 3.835 | 50 | 121 |
| switch1 | ether4 | -0.165 | 3.835 | 52 | 45 |
| switch1 | ether5 | -0.165 | 3.835 | 10 | 0 |
| switch1 | ether6 | -0.165 | 3.835 | 97 | 22 |
| switch1 | host1 | -0.165 | 3.835 | 50 | 121 |
| switch1 | host2 | -0.165 | 3.835 | 52 | 45 |
| switch1 | lo | -0.165 | 3.835 | 1 | 1 |
| switch1 | mgmt | -0.165 | 3.835 | 215 | 149 |
| switch1 | peer-bond | -0.165 | 3.835 | 104 | 27 |
| switch2 | ether1 | -0.165 | 3.835 | 222 | 150 |
| switch2 | ether2 | -0.165 | 3.835 | 5 | 7 |
| switch2 | ether3 | -0.165 | 3.835 | 89 | 6 |
| switch2 | ether4 | -0.165 | 3.835 | 13 | 7 |
| switch2 | ether5 | -0.165 | 3.835 | 83 | 76 |
| switch2 | ether6 | -0.165 | 3.835 | 20 | 95 |
| switch2 | host1 | -0.165 | 3.835 | 89 | 6 |
| switch2 | host2 | -0.165 | 3.835 | 13 | 7 |
| switch2 | lo | -0.165 | 3.835 | 1 | 1 |
| switch2 | mgmt | -0.165 | 3.835 | 224 | 150 |
| switch2 | peer-bond | -0.165 | 3.835 | 25 | 102 |

**Both peer bond members forwarding**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.835 | 7.836 | 36 | 27 |
| switch1 | ether2 | 3.835 | 7.836 | 1 | 1 |
| switch1 | ether3 | 3.835 | 7.836 | 43 | 121 |
| switch1 | ether4 | 3.835 | 7.836 | 42 | 44 |
| switch1 | ether5 | 3.835 | 7.836 | 2 | 0 |
| switch1 | ether6 | 3.835 | 7.836 | 88 | 10 |
| switch1 | host1 | 3.835 | 7.836 | 43 | 121 |
| switch1 | host2 | 3.835 | 7.836 | 42 | 44 |
| switch1 | mgmt | 3.835 | 7.836 | 36 | 26 |
| switch1 | peer-bond | 3.835 | 7.836 | 89 | 11 |
| switch2 | ether1 | 3.835 | 7.836 | 35 | 24 |
| switch2 | ether2 | 3.835 | 7.836 | 1 | 1 |
| switch2 | ether3 | 3.835 | 7.836 | 84 | 6 |
| switch2 | ether4 | 3.835 | 7.836 | 5 | 5 |
| switch2 | ether5 | 3.835 | 7.836 | 80 | 80 |
| switch2 | ether6 | 3.835 | 7.836 | 10 | 88 |
| switch2 | host1 | 3.835 | 7.836 | 84 | 6 |
| switch2 | host2 | 3.835 | 7.836 | 5 | 5 |
| switch2 | mgmt | 3.835 | 7.836 | 35 | 24 |
| switch2 | peer-bond | 3.835 | 7.836 | 11 | 89 |

**ether6 loses every frame, 0 to 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.836 | 17.836 | 89 | 66 |
| switch1 | ether3 | 7.836 | 17.836 | 105 | 299 |
| switch1 | ether4 | 7.836 | 17.836 | 106 | 106 |
| switch1 | ether5 | 7.836 | 17.836 | 1 | 0 |
| switch1 | ether6 | 7.836 | 17.836 | 237 | 21 |
| switch1 | host1 | 7.836 | 17.836 | 105 | 299 |
| switch1 | host2 | 7.836 | 17.836 | 106 | 106 |
| switch1 | mgmt | 7.836 | 17.836 | 89 | 66 |
| switch1 | peer-bond | 7.836 | 17.836 | 237 | 21 |
| switch2 | ether1 | 7.836 | 17.837 | 94 | 66 |
| switch2 | ether3 | 7.836 | 17.837 | 106 | 10 |
| switch2 | ether4 | 7.836 | 17.837 | 9 | 10 |
| switch2 | ether5 | 7.836 | 17.837 | 2 | 97 |
| switch2 | ether6 | 7.836 | 17.837 | 21 | 2 |
| switch2 | host1 | 7.836 | 17.837 | 106 | 10 |
| switch2 | host2 | 7.836 | 17.837 | 9 | 10 |
| switch2 | mgmt | 7.836 | 17.837 | 94 | 65 |
| switch2 | peer-bond | 7.836 | 17.837 | 21 | 2 |

**ether6 loses every frame, 10 to 20 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.836 | 27.837 | 108 | 77 |
| switch1 | ether2 | 17.836 | 27.837 | 2 | 2 |
| switch1 | ether3 | 17.836 | 27.837 | 109 | 232 |
| switch1 | ether4 | 17.836 | 27.837 | 185 | 107 |
| switch1 | ether5 | 17.836 | 27.837 | 79 | 0 |
| switch1 | ether6 | 17.836 | 27.837 | 158 | 16 |
| switch1 | bridge | 17.836 | 27.837 | 4 | 0 |
| switch1 | host1 | 17.836 | 27.837 | 109 | 232 |
| switch1 | host2 | 17.836 | 27.837 | 185 | 107 |
| switch1 | mgmt | 17.836 | 27.837 | 107 | 76 |
| switch1 | peer-bond | 17.836 | 27.837 | 160 | 18 |
| switch2 | ether1 | 17.837 | 27.838 | 107 | 76 |
| switch2 | ether2 | 17.837 | 27.838 | 2 | 2 |
| switch2 | ether3 | 17.837 | 27.838 | 36 | 10 |
| switch2 | ether4 | 17.837 | 27.838 | 10 | 10 |
| switch2 | ether5 | 17.837 | 27.838 | 1 | 97 |
| switch2 | ether6 | 17.837 | 27.838 | 16 | 0 |
| switch2 | bridge | 17.837 | 27.838 | 4 | 0 |
| switch2 | host1 | 17.837 | 27.838 | 36 | 10 |
| switch2 | host2 | 17.837 | 27.838 | 10 | 10 |
| switch2 | mgmt | 17.837 | 27.838 | 106 | 75 |
| switch2 | peer-bond | 17.837 | 27.838 | 18 | 2 |

**ether6 loses every frame, 20 to 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 27.837 | 37.838 | 97 | 64 |
| switch1 | ether2 | 27.837 | 37.838 | 5 | 0 |
| switch1 | ether3 | 27.837 | 37.838 | 162 | 224 |
| switch1 | ether4 | 27.837 | 37.838 | 207 | 107 |
| switch1 | ether5 | 27.837 | 37.838 | 101 | 0 |
| switch1 | ether6 | 27.837 | 37.838 | 141 | 61 |
| switch1 | bridge | 27.837 | 37.838 | 2 | 0 |
| switch1 | host1 | 27.837 | 37.838 | 162 | 224 |
| switch1 | host2 | 27.837 | 37.838 | 207 | 107 |
| switch1 | lo | 27.837 | 37.838 | 1 | 1 |
| switch1 | mgmt | 27.837 | 37.838 | 99 | 66 |
| switch1 | peer-bond | 27.837 | 37.838 | 146 | 61 |
| switch2 | ether1 | 27.838 | 37.839 | 95 | 67 |
| switch2 | ether2 | 27.838 | 37.839 | 0 | 5 |
| switch2 | ether3 | 27.838 | 37.839 | 10 | 10 |
| switch2 | ether4 | 27.838 | 37.839 | 10 | 10 |
| switch2 | ether5 | 27.838 | 37.839 | 10 | 101 |
| switch2 | ether6 | 27.838 | 37.839 | 61 | 0 |
| switch2 | bridge | 27.838 | 37.839 | 2 | 0 |
| switch2 | host1 | 27.838 | 37.839 | 10 | 10 |
| switch2 | host2 | 27.838 | 37.839 | 10 | 10 |
| switch2 | lo | 27.838 | 37.839 | 1 | 1 |
| switch2 | mgmt | 27.838 | 37.839 | 97 | 69 |
| switch2 | peer-bond | 27.838 | 37.839 | 61 | 5 |

**ether6 loses every frame, 30 to 40 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.838 | 47.839 | 98 | 65 |
| switch1 | ether3 | 37.838 | 47.839 | 184 | 281 |
| switch1 | ether4 | 37.838 | 47.839 | 245 | 106 |
| switch1 | ether5 | 37.838 | 47.839 | 140 | 0 |
| switch1 | ether6 | 37.838 | 47.839 | 203 | 89 |
| switch1 | bridge | 37.838 | 47.839 | 4 | 0 |
| switch1 | host1 | 37.838 | 47.839 | 184 | 281 |
| switch1 | host2 | 37.838 | 47.839 | 245 | 106 |
| switch1 | mgmt | 37.838 | 47.839 | 98 | 65 |
| switch1 | peer-bond | 37.838 | 47.839 | 203 | 89 |
| switch2 | ether1 | 37.839 | 47.839 | 99 | 67 |
| switch2 | ether3 | 37.839 | 47.839 | 9 | 10 |
| switch2 | ether4 | 37.839 | 47.839 | 9 | 10 |
| switch2 | ether5 | 37.839 | 47.839 | 0 | 79 |
| switch2 | ether6 | 37.839 | 47.839 | 89 | 0 |
| switch2 | bridge | 37.839 | 47.839 | 4 | 0 |
| switch2 | host1 | 37.839 | 47.839 | 9 | 10 |
| switch2 | host2 | 37.839 | 47.839 | 9 | 10 |
| switch2 | mgmt | 37.839 | 47.839 | 99 | 67 |
| switch2 | peer-bond | 37.839 | 47.839 | 89 | 0 |

**ether6 loses every frame, 40 to 50 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.839 | 57.840 | 95 | 63 |
| switch1 | ether2 | 47.839 | 57.840 | 2 | 2 |
| switch1 | ether3 | 47.839 | 57.840 | 121 | 215 |
| switch1 | ether4 | 47.839 | 57.840 | 211 | 109 |
| switch1 | ether5 | 47.839 | 57.840 | 103 | 0 |
| switch1 | ether6 | 47.839 | 57.840 | 137 | 21 |
| switch1 | bridge | 47.839 | 57.840 | 4 | 0 |
| switch1 | host1 | 47.839 | 57.840 | 121 | 215 |
| switch1 | host2 | 47.839 | 57.840 | 211 | 109 |
| switch1 | mgmt | 47.839 | 57.840 | 94 | 62 |
| switch1 | peer-bond | 47.839 | 57.840 | 139 | 23 |
| switch2 | ether1 | 47.839 | 57.840 | 92 | 64 |
| switch2 | ether2 | 47.839 | 57.840 | 2 | 2 |
| switch2 | ether3 | 47.839 | 57.840 | 9 | 9 |
| switch2 | ether4 | 47.839 | 57.840 | 9 | 9 |
| switch2 | ether5 | 47.839 | 57.840 | 1 | 11 |
| switch2 | ether6 | 47.839 | 57.840 | 21 | 0 |
| switch2 | bridge | 47.839 | 57.840 | 4 | 0 |
| switch2 | host1 | 47.839 | 57.840 | 9 | 9 |
| switch2 | host2 | 47.839 | 57.840 | 9 | 9 |
| switch2 | mgmt | 47.839 | 57.840 | 91 | 63 |
| switch2 | peer-bond | 47.839 | 57.840 | 23 | 2 |

**ether6 loses every frame, 50 to 60 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 57.840 | 67.841 | 97 | 66 |
| switch1 | ether2 | 57.840 | 67.841 | 1 | 0 |
| switch1 | ether3 | 57.840 | 67.841 | 188 | 283 |
| switch1 | ether4 | 57.840 | 67.841 | 270 | 106 |
| switch1 | ether5 | 57.840 | 67.841 | 165 | 0 |
| switch1 | ether6 | 57.840 | 67.841 | 205 | 88 |
| switch1 | bridge | 57.840 | 67.841 | 2 | 0 |
| switch1 | host1 | 57.840 | 67.841 | 188 | 283 |
| switch1 | host2 | 57.840 | 67.841 | 270 | 106 |
| switch1 | lo | 57.840 | 67.841 | 1 | 1 |
| switch1 | mgmt | 57.840 | 67.841 | 99 | 67 |
| switch1 | peer-bond | 57.840 | 67.841 | 206 | 88 |
| switch2 | ether1 | 57.840 | 67.841 | 95 | 65 |
| switch2 | ether2 | 57.840 | 67.841 | 0 | 1 |
| switch2 | ether3 | 57.840 | 67.841 | 9 | 10 |
| switch2 | ether4 | 57.840 | 67.841 | 9 | 10 |
| switch2 | ether5 | 57.840 | 67.841 | 6 | 78 |
| switch2 | ether6 | 57.840 | 67.841 | 88 | 0 |
| switch2 | bridge | 57.840 | 67.841 | 2 | 0 |
| switch2 | host1 | 57.840 | 67.841 | 9 | 10 |
| switch2 | host2 | 57.840 | 67.841 | 9 | 10 |
| switch2 | lo | 57.840 | 67.841 | 1 | 1 |
| switch2 | mgmt | 57.840 | 67.841 | 97 | 67 |
| switch2 | peer-bond | 57.840 | 67.841 | 88 | 1 |

**ether6 loses every frame, 60 to 70 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 67.841 | 77.842 | 92 | 59 |
| switch1 | ether3 | 67.841 | 77.842 | 127 | 225 |
| switch1 | ether4 | 67.841 | 77.842 | 215 | 107 |
| switch1 | ether5 | 67.841 | 77.842 | 109 | 0 |
| switch1 | ether6 | 67.841 | 77.842 | 146 | 29 |
| switch1 | bridge | 67.841 | 77.842 | 4 | 0 |
| switch1 | host1 | 67.841 | 77.842 | 127 | 225 |
| switch1 | host2 | 67.841 | 77.842 | 215 | 107 |
| switch1 | mgmt | 67.841 | 77.842 | 92 | 59 |
| switch1 | peer-bond | 67.841 | 77.842 | 146 | 29 |
| switch2 | ether1 | 67.841 | 77.842 | 93 | 65 |
| switch2 | ether3 | 67.841 | 77.842 | 9 | 10 |
| switch2 | ether4 | 67.841 | 77.842 | 9 | 10 |
| switch2 | ether5 | 67.841 | 77.842 | 0 | 21 |
| switch2 | ether6 | 67.841 | 77.842 | 29 | 0 |
| switch2 | bridge | 67.841 | 77.842 | 4 | 0 |
| switch2 | host1 | 67.841 | 77.842 | 9 | 10 |
| switch2 | host2 | 67.841 | 77.842 | 9 | 10 |
| switch2 | mgmt | 67.841 | 77.842 | 93 | 65 |
| switch2 | peer-bond | 67.841 | 77.842 | 29 | 0 |

**ether6 loses every frame, 70 to 80 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 77.842 | 87.843 | 99 | 66 |
| switch1 | ether2 | 77.842 | 87.843 | 1 | 3 |
| switch1 | ether3 | 77.842 | 87.843 | 116 | 214 |
| switch1 | ether4 | 77.842 | 87.843 | 210 | 106 |
| switch1 | ether5 | 77.842 | 87.843 | 104 | 0 |
| switch1 | ether6 | 77.842 | 87.843 | 138 | 20 |
| switch1 | bridge | 77.842 | 87.843 | 4 | 0 |
| switch1 | host1 | 77.842 | 87.843 | 116 | 214 |
| switch1 | host2 | 77.842 | 87.843 | 210 | 106 |
| switch1 | mgmt | 77.842 | 87.843 | 98 | 65 |
| switch1 | peer-bond | 77.842 | 87.843 | 139 | 23 |
| switch2 | ether1 | 77.842 | 87.843 | 99 | 66 |
| switch2 | ether2 | 77.842 | 87.843 | 3 | 1 |
| switch2 | ether3 | 77.842 | 87.843 | 9 | 9 |
| switch2 | ether4 | 77.842 | 87.843 | 9 | 9 |
| switch2 | ether5 | 77.842 | 87.843 | 0 | 10 |
| switch2 | ether6 | 77.842 | 87.843 | 20 | 0 |
| switch2 | bridge | 77.842 | 87.843 | 4 | 0 |
| switch2 | host1 | 77.842 | 87.843 | 9 | 9 |
| switch2 | host2 | 77.842 | 87.843 | 9 | 9 |
| switch2 | mgmt | 77.842 | 87.843 | 98 | 64 |
| switch2 | peer-bond | 77.842 | 87.843 | 23 | 1 |

**ether6 loses every frame, 80 to 90 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 87.843 | 97.844 | 97 | 67 |
| switch1 | ether2 | 87.843 | 97.844 | 176 | 56 |
| switch1 | ether3 | 87.843 | 97.844 | 133 | 293 |
| switch1 | ether4 | 87.843 | 97.844 | 159 | 106 |
| switch1 | ether5 | 87.843 | 97.844 | 53 | 0 |
| switch1 | ether6 | 87.843 | 97.844 | 53 | 3 |
| switch1 | bridge | 87.843 | 97.844 | 2 | 0 |
| switch1 | host1 | 87.843 | 97.844 | 133 | 293 |
| switch1 | host2 | 87.843 | 97.844 | 159 | 106 |
| switch1 | lo | 87.843 | 97.844 | 1 | 1 |
| switch1 | mgmt | 87.843 | 97.844 | 99 | 69 |
| switch1 | peer-bond | 87.843 | 97.844 | 229 | 59 |
| switch2 | ether1 | 87.843 | 97.844 | 98 | 63 |
| switch2 | ether2 | 87.843 | 97.844 | 56 | 176 |
| switch2 | ether3 | 87.843 | 97.844 | 154 | 12 |
| switch2 | ether4 | 87.843 | 97.844 | 15 | 11 |
| switch2 | ether5 | 87.843 | 97.844 | 149 | 166 |
| switch2 | ether6 | 87.843 | 97.844 | 3 | 0 |
| switch2 | bridge | 87.843 | 97.844 | 2 | 0 |
| switch2 | host1 | 87.843 | 97.844 | 154 | 12 |
| switch2 | host2 | 87.843 | 97.844 | 15 | 11 |
| switch2 | lo | 87.843 | 97.844 | 1 | 1 |
| switch2 | mgmt | 87.843 | 97.844 | 100 | 65 |
| switch2 | peer-bond | 87.843 | 97.844 | 59 | 176 |

**ether6 loses every frame, 90 to 100 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 97.844 | 107.845 | 95 | 62 |
| switch1 | ether2 | 97.844 | 107.845 | 216 | 24 |
| switch1 | ether3 | 97.844 | 107.845 | 105 | 297 |
| switch1 | ether4 | 97.844 | 107.845 | 105 | 105 |
| switch1 | host1 | 97.844 | 107.845 | 105 | 297 |
| switch1 | host2 | 97.844 | 107.845 | 105 | 105 |
| switch1 | mgmt | 97.844 | 107.845 | 95 | 62 |
| switch1 | peer-bond | 97.844 | 107.845 | 216 | 24 |
| switch2 | ether1 | 97.844 | 107.845 | 95 | 66 |
| switch2 | ether2 | 97.844 | 107.845 | 24 | 216 |
| switch2 | ether3 | 97.844 | 107.845 | 202 | 10 |
| switch2 | ether4 | 97.844 | 107.845 | 10 | 10 |
| switch2 | ether5 | 97.844 | 107.845 | 192 | 192 |
| switch2 | host1 | 97.844 | 107.845 | 202 | 10 |
| switch2 | host2 | 97.844 | 107.845 | 10 | 10 |
| switch2 | mgmt | 97.844 | 107.845 | 95 | 66 |
| switch2 | peer-bond | 97.844 | 107.845 | 24 | 216 |

**ether6 loses every frame, 100 to 110 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 107.845 | 117.846 | 88 | 66 |
| switch1 | ether2 | 107.845 | 117.846 | 218 | 26 |
| switch1 | ether3 | 107.845 | 117.846 | 107 | 299 |
| switch1 | ether4 | 107.845 | 117.846 | 106 | 108 |
| switch1 | ether5 | 107.845 | 117.846 | 2 | 0 |
| switch1 | ether6 | 107.845 | 117.846 | 1 | 0 |
| switch1 | host1 | 107.845 | 117.846 | 107 | 299 |
| switch1 | host2 | 107.845 | 117.846 | 106 | 108 |
| switch1 | mgmt | 107.845 | 117.846 | 88 | 66 |
| switch1 | peer-bond | 107.845 | 117.846 | 219 | 26 |
| switch2 | ether1 | 107.845 | 117.846 | 90 | 64 |
| switch2 | ether2 | 107.845 | 117.846 | 26 | 218 |
| switch2 | ether3 | 107.845 | 117.846 | 204 | 12 |
| switch2 | ether4 | 107.845 | 117.846 | 11 | 11 |
| switch2 | ether5 | 107.845 | 117.846 | 194 | 194 |
| switch2 | host1 | 107.845 | 117.846 | 204 | 12 |
| switch2 | host2 | 107.845 | 117.846 | 11 | 11 |
| switch2 | mgmt | 107.845 | 117.846 | 90 | 64 |
| switch2 | peer-bond | 107.845 | 117.846 | 26 | 218 |

**ether6 loses every frame, 110 to 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 117.846 | 127.847 | 94 | 65 |
| switch1 | ether2 | 117.846 | 127.847 | 221 | 29 |
| switch1 | ether3 | 117.846 | 127.847 | 110 | 298 |
| switch1 | ether4 | 117.846 | 127.847 | 110 | 106 |
| switch1 | ether5 | 117.846 | 127.847 | 5 | 0 |
| switch1 | ether6 | 117.846 | 127.847 | 1 | 1 |
| switch1 | host1 | 117.846 | 127.847 | 110 | 298 |
| switch1 | host2 | 117.846 | 127.847 | 110 | 106 |
| switch1 | lo | 117.846 | 127.847 | 1 | 1 |
| switch1 | mgmt | 117.846 | 127.847 | 96 | 67 |
| switch1 | peer-bond | 117.846 | 127.847 | 222 | 30 |
| switch2 | ether1 | 117.846 | 127.847 | 94 | 64 |
| switch2 | ether2 | 117.846 | 127.847 | 29 | 221 |
| switch2 | ether3 | 117.846 | 127.847 | 207 | 11 |
| switch2 | ether4 | 117.846 | 127.847 | 15 | 11 |
| switch2 | ether5 | 117.846 | 127.847 | 197 | 192 |
| switch2 | ether6 | 117.846 | 127.847 | 1 | 0 |
| switch2 | host1 | 117.846 | 127.847 | 207 | 11 |
| switch2 | host2 | 117.846 | 127.847 | 15 | 11 |
| switch2 | lo | 117.846 | 127.847 | 1 | 1 |
| switch2 | mgmt | 117.846 | 127.847 | 96 | 66 |
| switch2 | peer-bond | 117.846 | 127.847 | 30 | 221 |

**ether6 loss cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 127.847 | 155.852 | 2156 | 1674 |
| switch1 | ether2 | 127.847 | 155.852 | 503 | 62 |
| switch1 | ether3 | 127.847 | 155.852 | 300 | 837 |
| switch1 | ether4 | 127.847 | 155.852 | 301 | 296 |
| switch1 | ether5 | 127.847 | 155.852 | 6 | 0 |
| switch1 | ether6 | 127.847 | 155.852 | 118 | 21 |
| switch1 | host1 | 127.847 | 155.852 | 300 | 837 |
| switch1 | host2 | 127.847 | 155.852 | 301 | 296 |
| switch1 | lo | 127.847 | 155.852 | 1 | 1 |
| switch1 | mgmt | 127.847 | 155.852 | 2158 | 1676 |
| switch1 | peer-bond | 127.847 | 155.852 | 621 | 83 |
| switch2 | ether1 | 127.847 | 155.852 | 2154 | 1661 |
| switch2 | ether2 | 127.847 | 155.852 | 62 | 503 |
| switch2 | ether3 | 127.847 | 155.852 | 575 | 31 |
| switch2 | ether4 | 127.847 | 155.852 | 33 | 29 |
| switch2 | ether5 | 127.847 | 155.852 | 548 | 542 |
| switch2 | ether6 | 127.847 | 155.852 | 21 | 118 |
| switch2 | host1 | 127.847 | 155.852 | 575 | 31 |
| switch2 | host2 | 127.847 | 155.852 | 33 | 29 |
| switch2 | lo | 127.847 | 155.852 | 1 | 1 |
| switch2 | mgmt | 127.847 | 155.852 | 2156 | 1663 |
| switch2 | peer-bond | 127.847 | 155.852 | 83 | 621 |

**Peer bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 155.852 | 158.852 | 30 | 20 |
| switch1 | ether3 | 155.852 | 158.852 | 32 | 87 |
| switch1 | ether4 | 155.852 | 158.852 | 32 | 31 |
| switch1 | ether6 | 155.852 | 158.852 | 62 | 7 |
| switch1 | host1 | 155.852 | 158.852 | 32 | 87 |
| switch1 | host2 | 155.852 | 158.852 | 32 | 31 |
| switch1 | mgmt | 155.852 | 158.852 | 30 | 20 |
| switch1 | peer-bond | 155.852 | 158.852 | 62 | 7 |
| switch2 | ether1 | 155.852 | 158.852 | 27 | 21 |
| switch2 | ether3 | 155.852 | 158.852 | 58 | 2 |
| switch2 | ether4 | 155.852 | 158.852 | 2 | 2 |
| switch2 | ether5 | 155.852 | 158.852 | 56 | 56 |
| switch2 | ether6 | 155.852 | 158.852 | 7 | 62 |
| switch2 | host1 | 155.852 | 158.852 | 58 | 2 |
| switch2 | host2 | 155.852 | 158.852 | 2 | 2 |
| switch2 | mgmt | 155.852 | 158.852 | 27 | 21 |
| switch2 | peer-bond | 155.852 | 158.852 | 7 | 62 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -0.639988 to 160.701 s, switch2 -0.601724 to 160.728 s | must\_not peer link down | fail | switch1, switch2 logged it<br>2026-12-25T04:31:20.465658+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:31:26.473586+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:31:32.484323+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:31:38.484681+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:31:44.485511+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:31:50.485839+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:31:56.486383+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:32:02.486682+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:32:08.486823+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:32:14.487936+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:32:20.488415+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:32:26.489060+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-25T04:31:20.463236+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:31:26.463382+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:31:32.464072+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:31:38.464476+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:31:44.465280+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:31:50.475909+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:31:56.486279+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:32:02.496600+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:32:08.517176+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:32:14.527970+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:32:20.528852+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-25T04:32:26.529050+00:00 switch2 bridge,warning "bridge" peer link down |
| Whole test | switch1 -0.639988 to 160.701 s, switch2 -0.601724 to 160.728 s | must\_not heartbeat timeout | fail | switch2 logged it<br>2026-12-25T04:31:20.462381+00:00 switch2 bridge,warning MLAG: remote heartbeat timeout |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.458 | test | peer-member-one-way-loss started in lab small-bonded-peer-link-production |
| -0.667 | state | lab state before the test, try 1: pass |
| -0.640 | switch1 log | script,info networka peer-member-one-way-loss start |
| -0.602 | switch2 log | script,info networka peer-member-one-way-loss start |
| -0.601 | switch log | marker 'networka peer-member-one-way-loss start' written on switch1, switch2 |
| -0.166 | state | check before the steps: pass |
| -0.166 | state | Both peers run RouterOS 7.26rc4. pass |
| -0.166 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.166 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.166 | state | Both peers use the LACP bond as their peer port. pass |
| -0.166 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| -0.166 | state | Both peer bond members forward on both peers. pass |
| -0.166 | state | watching MLAG state on switch1, switch2 |
| -0.165 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.165 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.061 | capture | started at host1:bond0 |
| -0.061 | capture | started at host2:bond0 |
| -0.061 | capture | started at mac-move-host:bond0 |
| -0.007 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.004 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.927 | quiet window | clean |
| 3.927 | step | Both peer bond members forwarding |
| 7.927 | step | ether6 loses every frame, 0 to 10 s |
| 7.968 | fault | applying the rule for switch1:eth5 on switch1:eth5 |
| 7.976 | fault | read back the rule for switch1:eth5 |
| 8.001 | host1-to-mac-move-host | Diagnostic only: 758 pings recorded lost (configured interval 100 ms), observed outage bounds 82.304 to 82.512 s, request absent at destination |
| 8.009 | mac-move-host-to-host1 | Diagnostic only: 462 pings recorded lost (configured interval 100 ms), observed outage bounds 82.2 to 82.408 s, reply absent at source, request absent at destination |
| 18.066 | state | ether6 loses every frame, 0 to 10 s pass |
| 18.066 | step | ether6 loses every frame, 10 to 20 s |
| 20.381 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 20.382 | switch2 log | bridge,warning "bridge" peer link down |
| 20.383 | switch1 log | bridge,warning "bridge" peer disconnected |
| 20.384 | switch1 log | bridge,warning "bridge" peer link down |
| 20.837 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 20.837 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 21.381 | switch2 log | bridge,info "bridge" peer link up |
| 21.391 | switch1 log | bridge,info "bridge" peer link up |
| 26.382 | switch2 log | bridge,warning "bridge" peer link down |
| 26.392 | switch1 log | bridge,warning "bridge" peer link down |
| 27.381 | switch2 log | bridge,info "bridge" peer link up |
| 27.401 | switch1 log | bridge,info "bridge" peer link up |
| 28.067 | step | ether6 loses every frame, 20 to 30 s |
| 32.383 | switch2 log | bridge,warning "bridge" peer link down |
| 32.403 | switch1 log | bridge,warning "bridge" peer link down |
| 33.382 | switch2 log | bridge,info "bridge" peer link up |
| 33.402 | switch1 log | bridge,info "bridge" peer link up |
| 38.067 | step | ether6 loses every frame, 30 to 40 s |
| 38.383 | switch2 log | bridge,warning "bridge" peer link down |
| 38.403 | switch1 log | bridge,warning "bridge" peer link down |
| 39.383 | switch2 log | bridge,info "bridge" peer link up |
| 39.403 | switch1 log | bridge,info "bridge" peer link up |
| 44.384 | switch2 log | bridge,warning "bridge" peer link down |
| 44.404 | switch1 log | bridge,warning "bridge" peer link down |
| 45.393 | switch2 log | bridge,info "bridge" peer link up |
| 45.403 | switch1 log | bridge,info "bridge" peer link up |
| 48.067 | step | ether6 loses every frame, 40 to 50 s |
| 50.394 | switch2 log | bridge,warning "bridge" peer link down |
| 50.404 | switch1 log | bridge,warning "bridge" peer link down |
| 51.404 | switch2 log | bridge,info "bridge" peer link up |
| 51.404 | switch1 log | bridge,info "bridge" peer link up |
| 56.405 | switch2 log | bridge,warning "bridge" peer link down |
| 56.405 | switch1 log | bridge,warning "bridge" peer link down |
| 57.404 | switch1 log | bridge,info "bridge" peer link up |
| 57.414 | switch2 log | bridge,info "bridge" peer link up |
| 58.067 | step | ether6 loses every frame, 50 to 60 s |
| 62.405 | switch1 log | bridge,warning "bridge" peer link down |
| 62.415 | switch2 log | bridge,warning "bridge" peer link down |
| 63.405 | switch1 log | bridge,info "bridge" peer link up |
| 63.425 | switch2 log | bridge,info "bridge" peer link up |
| 68.068 | step | ether6 loses every frame, 60 to 70 s |
| 68.405 | switch1 log | bridge,warning "bridge" peer link down |
| 68.436 | switch2 log | bridge,warning "bridge" peer link down |
| 69.406 | switch1 log | bridge,info "bridge" peer link up |
| 69.445 | switch2 log | bridge,info "bridge" peer link up |
| 74.406 | switch1 log | bridge,warning "bridge" peer link down |
| 74.446 | switch2 log | bridge,warning "bridge" peer link down |
| 75.410 | switch1 log | bridge,info "bridge" peer link up |
| 75.446 | switch2 log | bridge,info "bridge" peer link up |
| 78.068 | step | ether6 loses every frame, 70 to 80 s |
| 80.407 | switch1 log | bridge,warning "bridge" peer link down |
| 80.447 | switch2 log | bridge,warning "bridge" peer link down |
| 81.410 | switch1 log | bridge,info "bridge" peer link up |
| 81.447 | switch2 log | bridge,info "bridge" peer link up |
| 86.407 | switch1 log | bridge,warning "bridge" peer link down |
| 86.447 | switch2 log | bridge,warning "bridge" peer link down |
| 87.407 | switch1 log | bridge,info "bridge" peer link up |
| 87.448 | switch2 log | bridge,info "bridge" peer link up |
| 88.068 | step | ether6 loses every frame, 80 to 90 s |
| 90.408 | switch1 log | bridge,info "bridge" peer connected |
| 90.408 | switch1 log | bridge,info "bridge" peer becomes primary 02:00:00:11:01:01 |
| 90.408 | switch2 log | bridge,info "bridge" peer connected |
| 90.408 | switch2 log | bridge,info "bridge" peer becomes secondary 02:00:00:11:01:01 |
| 90.417 | mac-move-host-to-host1 | Diagnostic only: 3 pings recorded lost (configured interval 100 ms), observed outage bounds 0.208012 to 0.415984 s, request absent at destination |
| 90.513 | host1-to-mac-move-host | 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, reply absent at source |
| 90.843 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 90.844 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 98.068 | step | ether6 loses every frame, 90 to 100 s |
| 108.069 | step | ether6 loses every frame, 100 to 110 s |
| 118.069 | step | ether6 loses every frame, 110 to 120 s |
| 128.245 | state | ether6 loses every frame, 110 to 120 s pass |
| 128.245 | step | ether6 loss cleared |
| 128.257 | fault | removed the rule for switch1:eth5, 1418 packets dropped |
| 128.673 | recovery | full lab state after clearing the rule is fail |
| 129.299 | recovery | full lab state after clearing the rule is fail |
| 129.909 | recovery | full lab state after clearing the rule is fail |
| 130.544 | recovery | full lab state after clearing the rule is fail |
| 131.173 | recovery | full lab state after clearing the rule is fail |
| 131.788 | recovery | full lab state after clearing the rule is fail |
| 132.413 | recovery | full lab state after clearing the rule is fail |
| 133.044 | recovery | full lab state after clearing the rule is fail |
| 133.680 | recovery | full lab state after clearing the rule is fail |
| 134.300 | recovery | full lab state after clearing the rule is fail |
| 134.919 | recovery | full lab state after clearing the rule is fail |
| 135.545 | recovery | full lab state after clearing the rule is fail |
| 136.167 | recovery | full lab state after clearing the rule is fail |
| 136.776 | recovery | full lab state after clearing the rule is fail |
| 137.402 | recovery | full lab state after clearing the rule is fail |
| 138.021 | recovery | full lab state after clearing the rule is fail |
| 138.647 | recovery | full lab state after clearing the rule is fail |
| 139.290 | recovery | full lab state after clearing the rule is fail |
| 139.919 | recovery | full lab state after clearing the rule is fail |
| 140.524 | recovery | full lab state after clearing the rule is fail |
| 141.139 | recovery | full lab state after clearing the rule is fail |
| 141.780 | recovery | full lab state after clearing the rule is fail |
| 142.390 | recovery | full lab state after clearing the rule is fail |
| 143.021 | recovery | full lab state after clearing the rule is fail |
| 143.647 | recovery | full lab state after clearing the rule is fail |
| 144.286 | recovery | full lab state after clearing the rule is fail |
| 144.918 | recovery | full lab state after clearing the rule is fail |
| 145.533 | recovery | full lab state after clearing the rule is fail |
| 146.143 | recovery | full lab state after clearing the rule is fail |
| 146.768 | recovery | full lab state after clearing the rule is fail |
| 147.403 | recovery | full lab state after clearing the rule is fail |
| 148.023 | recovery | full lab state after clearing the rule is fail |
| 148.647 | recovery | full lab state after clearing the rule is fail |
| 149.279 | recovery | full lab state after clearing the rule is fail |
| 149.875 | recovery | full lab state after clearing the rule is fail |
| 150.495 | recovery | full lab state after clearing the rule is fail |
| 151.135 | recovery | full lab state after clearing the rule is pass |
| 156.136 | step | Peer bond recovery |
| 159.136 | state | MLAG-state sampling stopped |
| 159.136 | steps | last step ended |
| 160.162 | state | check after the steps: pass |
| 160.162 | state | Both peers run RouterOS 7.26rc4. pass |
| 160.162 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 160.162 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 160.162 | state | Both peers use the LACP bond as their peer port. pass |
| 160.162 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| 160.162 | state | Both peer bond members forward on both peers. pass |
| 160.162 | streams | measurement ended; captures wait for final replies |
| 160.677 | stopped | captures and streams stopped |
| 160.701 | switch1 log | script,info networka peer-member-one-way-loss end |
| 160.728 | switch2 log | script,info networka peer-member-one-way-loss end |
| 160.730 | switch log | marker 'networka peer-member-one-way-loss end' written on switch1, switch2 |
