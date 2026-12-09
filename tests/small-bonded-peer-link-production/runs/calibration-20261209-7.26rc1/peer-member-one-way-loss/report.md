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

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Both peer bond members forwarding | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → mac-move-host:bond0 | 4 s | 675 at one ping every 100 ms | 70.095 to 70.304 s | fail |
| ether6 loses every frame, 0 to 10 s | mac-move-host:bond0 → host1:bond0 | 4 s | 437 at one ping every 100 ms | 53.0401 to 70.7674 s | fail |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → mac-move-host:bond0 | 4 s | 675 at one ping every 100 ms | 70.095 to 70.304 s | fail |
| ether6 loses every frame, 10 to 20 s | mac-move-host:bond0 → host1:bond0 | 4 s | 437 at one ping every 100 ms | 53.0401 to 70.7674 s | fail |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → mac-move-host:bond0 | 4 s | 675 at one ping every 100 ms | 70.095 to 70.304 s | fail |
| ether6 loses every frame, 20 to 30 s | mac-move-host:bond0 → host1:bond0 | 4 s | 437 at one ping every 100 ms | 53.0401 to 70.7674 s | fail |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → mac-move-host:bond0 | 4 s | 675 at one ping every 100 ms | 70.095 to 70.304 s | fail |
| ether6 loses every frame, 30 to 40 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 437 pings recorded lost, 63 sent in this step (configured interval 100 ms) | 53.0401 to 70.7674 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → mac-move-host:bond0 | 4 s | 675 at one ping every 100 ms | 70.095 to 70.304 s | fail |
| ether6 loses every frame, 40 to 50 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 437 pings recorded lost, 55 sent in this step (configured interval 100 ms) | 53.0401 to 70.7674 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → mac-move-host:bond0 | 4 s | 675 at one ping every 100 ms | 70.095 to 70.304 s | fail |
| ether6 loses every frame, 50 to 60 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 437 pings recorded lost, 29 sent in this step (configured interval 100 ms) | 53.0401 to 70.7674 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → mac-move-host:bond0 | 4 s | 675 at one ping every 100 ms | 70.095 to 70.304 s | fail |
| ether6 loses every frame, 60 to 70 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 0 pings recorded lost, 0 sent in this step (configured interval 100 ms) | error | error. No sender pings were captured in this step. |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → mac-move-host:bond0 | 4 s | 675 at one ping every 100 ms | 70.095 to 70.304 s | fail |
| ether6 loses every frame, 70 to 80 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 0 pings recorded lost, 97 sent in this step (configured interval 100 ms) | error | error. Sender cadence was invalid in this step. |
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

- switch1 · 150 samples, 0 unreachable, longest interval 1.00017 s.
- switch2 · 150 samples, 0 unreachable, longest interval 1.00021 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.193 | 3.808 | 146 | 114 |
| switch1 | ether2 | -0.193 | 3.808 | 2 | 0 |
| switch1 | ether3 | -0.193 | 3.808 | 46 | 124 |
| switch1 | ether4 | -0.193 | 3.808 | 48 | 48 |
| switch1 | ether5 | -0.193 | 3.808 | 3 | 0 |
| switch1 | ether6 | -0.193 | 3.808 | 98 | 25 |
| switch1 | host1 | -0.193 | 3.808 | 46 | 124 |
| switch1 | host2 | -0.193 | 3.808 | 48 | 48 |
| switch1 | mgmt | -0.193 | 3.808 | 145 | 113 |
| switch1 | peer-bond | -0.193 | 3.808 | 100 | 25 |
| switch2 | ether1 | -0.192 | 3.808 | 151 | 120 |
| switch2 | ether2 | -0.192 | 3.808 | 0 | 2 |
| switch2 | ether3 | -0.192 | 3.808 | 67 | 11 |
| switch2 | ether4 | -0.192 | 3.808 | 9 | 11 |
| switch2 | ether5 | -0.192 | 3.808 | 59 | 58 |
| switch2 | ether6 | -0.192 | 3.808 | 23 | 78 |
| switch2 | host1 | -0.192 | 3.808 | 67 | 11 |
| switch2 | host2 | -0.192 | 3.808 | 9 | 11 |
| switch2 | mgmt | -0.192 | 3.808 | 151 | 120 |
| switch2 | peer-bond | -0.192 | 3.808 | 23 | 80 |

**Both peer bond members forwarding**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.808 | 7.808 | 33 | 22 |
| switch1 | ether3 | 3.808 | 7.808 | 43 | 120 |
| switch1 | ether4 | 3.808 | 7.808 | 43 | 42 |
| switch1 | ether6 | 3.808 | 7.808 | 88 | 10 |
| switch1 | host1 | 3.808 | 7.808 | 43 | 120 |
| switch1 | host2 | 3.808 | 7.808 | 43 | 42 |
| switch1 | mgmt | 3.808 | 7.808 | 33 | 22 |
| switch1 | peer-bond | 3.808 | 7.808 | 88 | 10 |
| switch2 | ether1 | 3.808 | 7.809 | 37 | 28 |
| switch2 | ether3 | 3.808 | 7.809 | 81 | 4 |
| switch2 | ether4 | 3.808 | 7.809 | 5 | 4 |
| switch2 | ether5 | 3.808 | 7.809 | 76 | 76 |
| switch2 | ether6 | 3.808 | 7.809 | 8 | 84 |
| switch2 | host1 | 3.808 | 7.809 | 81 | 4 |
| switch2 | host2 | 3.808 | 7.809 | 5 | 4 |
| switch2 | mgmt | 3.808 | 7.809 | 36 | 27 |
| switch2 | peer-bond | 3.808 | 7.809 | 8 | 84 |

**ether6 loses every frame, 0 to 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.808 | 17.809 | 95 | 68 |
| switch1 | ether2 | 7.808 | 17.809 | 2 | 2 |
| switch1 | ether3 | 7.808 | 17.809 | 106 | 299 |
| switch1 | ether4 | 7.808 | 17.809 | 106 | 107 |
| switch1 | ether5 | 7.808 | 17.809 | 3 | 0 |
| switch1 | ether6 | 7.808 | 17.809 | 230 | 19 |
| switch1 | host1 | 7.808 | 17.809 | 106 | 299 |
| switch1 | host2 | 7.808 | 17.809 | 106 | 107 |
| switch1 | mgmt | 7.808 | 17.809 | 95 | 68 |
| switch1 | peer-bond | 7.808 | 17.809 | 232 | 21 |
| switch2 | ether1 | 7.809 | 17.810 | 92 | 64 |
| switch2 | ether2 | 7.809 | 17.810 | 2 | 2 |
| switch2 | ether3 | 7.809 | 17.810 | 118 | 10 |
| switch2 | ether4 | 7.809 | 17.810 | 10 | 10 |
| switch2 | ether5 | 7.809 | 17.810 | 25 | 109 |
| switch2 | ether6 | 7.809 | 17.810 | 19 | 28 |
| switch2 | host1 | 7.809 | 17.810 | 129 | 11 |
| switch2 | host2 | 7.809 | 17.810 | 11 | 11 |
| switch2 | mgmt | 7.809 | 17.810 | 101 | 71 |
| switch2 | peer-bond | 7.809 | 17.810 | 25 | 30 |

**ether6 loses every frame, 10 to 20 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.809 | 27.810 | 107 | 78 |
| switch1 | ether2 | 17.809 | 27.810 | 4 | 4 |
| switch1 | ether3 | 17.809 | 27.810 | 110 | 247 |
| switch1 | ether4 | 17.809 | 27.810 | 163 | 106 |
| switch1 | ether5 | 17.809 | 27.810 | 58 | 0 |
| switch1 | ether6 | 17.809 | 27.810 | 185 | 23 |
| switch1 | bridge | 17.809 | 27.810 | 2 | 0 |
| switch1 | host1 | 17.809 | 27.810 | 110 | 247 |
| switch1 | host2 | 17.809 | 27.810 | 163 | 106 |
| switch1 | lo | 17.809 | 27.810 | 1 | 1 |
| switch1 | mgmt | 17.809 | 27.810 | 109 | 79 |
| switch1 | peer-bond | 17.809 | 27.810 | 189 | 27 |
| switch2 | ether1 | 17.810 | 27.811 | 121 | 88 |
| switch2 | ether2 | 17.810 | 27.811 | 4 | 4 |
| switch2 | ether3 | 17.810 | 27.811 | 70 | 12 |
| switch2 | ether4 | 17.810 | 27.811 | 15 | 12 |
| switch2 | ether5 | 17.810 | 27.811 | 5 | 106 |
| switch2 | ether6 | 17.810 | 27.811 | 27 | 0 |
| switch2 | bridge | 17.810 | 27.811 | 2 | 0 |
| switch2 | host1 | 17.810 | 27.811 | 59 | 11 |
| switch2 | host2 | 17.810 | 27.811 | 14 | 11 |
| switch2 | lo | 17.810 | 27.811 | 1 | 1 |
| switch2 | mgmt | 17.810 | 27.811 | 113 | 82 |
| switch2 | peer-bond | 17.810 | 27.811 | 27 | 4 |

**ether6 loses every frame, 20 to 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 27.810 | 37.811 | 96 | 64 |
| switch1 | ether3 | 27.810 | 37.811 | 105 | 201 |
| switch1 | ether4 | 27.810 | 37.811 | 201 | 105 |
| switch1 | ether5 | 27.810 | 37.811 | 96 | 0 |
| switch1 | ether6 | 27.810 | 37.811 | 124 | 10 |
| switch1 | bridge | 27.810 | 37.811 | 4 | 0 |
| switch1 | host1 | 27.810 | 37.811 | 105 | 201 |
| switch1 | host2 | 27.810 | 37.811 | 201 | 105 |
| switch1 | mgmt | 27.810 | 37.811 | 96 | 64 |
| switch1 | peer-bond | 27.810 | 37.811 | 124 | 10 |
| switch2 | ether1 | 27.811 | 37.812 | 92 | 63 |
| switch2 | ether3 | 27.811 | 37.812 | 9 | 9 |
| switch2 | ether4 | 27.811 | 37.812 | 9 | 9 |
| switch2 | ether5 | 27.811 | 37.812 | 0 | 96 |
| switch2 | ether6 | 27.811 | 37.812 | 10 | 0 |
| switch2 | bridge | 27.811 | 37.812 | 4 | 0 |
| switch2 | host1 | 27.811 | 37.812 | 9 | 9 |
| switch2 | host2 | 27.811 | 37.812 | 9 | 9 |
| switch2 | mgmt | 27.811 | 37.812 | 92 | 62 |
| switch2 | peer-bond | 27.811 | 37.812 | 10 | 0 |

**ether6 loses every frame, 30 to 40 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.811 | 47.812 | 95 | 67 |
| switch1 | ether2 | 37.811 | 47.812 | 1 | 1 |
| switch1 | ether3 | 37.811 | 47.812 | 110 | 210 |
| switch1 | ether4 | 37.811 | 47.812 | 208 | 108 |
| switch1 | ether5 | 37.811 | 47.812 | 100 | 0 |
| switch1 | ether6 | 37.811 | 47.812 | 128 | 14 |
| switch1 | bridge | 37.811 | 47.812 | 4 | 0 |
| switch1 | host1 | 37.811 | 47.812 | 110 | 210 |
| switch1 | host2 | 37.811 | 47.812 | 208 | 108 |
| switch1 | mgmt | 37.811 | 47.812 | 95 | 67 |
| switch1 | peer-bond | 37.811 | 47.812 | 129 | 15 |
| switch2 | ether1 | 37.812 | 47.813 | 92 | 62 |
| switch2 | ether2 | 37.812 | 47.813 | 1 | 1 |
| switch2 | ether3 | 37.812 | 47.813 | 9 | 10 |
| switch2 | ether4 | 37.812 | 47.813 | 9 | 10 |
| switch2 | ether5 | 37.812 | 47.813 | 0 | 73 |
| switch2 | ether6 | 37.812 | 47.813 | 14 | 0 |
| switch2 | bridge | 37.812 | 47.813 | 4 | 0 |
| switch2 | host1 | 37.812 | 47.813 | 9 | 10 |
| switch2 | host2 | 37.812 | 47.813 | 9 | 10 |
| switch2 | mgmt | 37.812 | 47.813 | 92 | 62 |
| switch2 | peer-bond | 37.812 | 47.813 | 15 | 1 |

**ether6 loses every frame, 40 to 50 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.812 | 57.813 | 91 | 67 |
| switch1 | ether2 | 47.812 | 57.813 | 1 | 0 |
| switch1 | ether3 | 47.812 | 57.813 | 167 | 261 |
| switch1 | ether4 | 47.812 | 57.813 | 258 | 105 |
| switch1 | ether5 | 47.812 | 57.813 | 153 | 0 |
| switch1 | ether6 | 47.812 | 57.813 | 184 | 67 |
| switch1 | bridge | 47.812 | 57.813 | 2 | 0 |
| switch1 | host1 | 47.812 | 57.813 | 167 | 261 |
| switch1 | host2 | 47.812 | 57.813 | 258 | 105 |
| switch1 | lo | 47.812 | 57.813 | 1 | 1 |
| switch1 | mgmt | 47.812 | 57.813 | 92 | 68 |
| switch1 | peer-bond | 47.812 | 57.813 | 185 | 67 |
| switch2 | ether1 | 47.813 | 57.814 | 95 | 68 |
| switch2 | ether2 | 47.813 | 57.814 | 0 | 1 |
| switch2 | ether3 | 47.813 | 57.814 | 9 | 9 |
| switch2 | ether4 | 47.813 | 57.814 | 9 | 9 |
| switch2 | ether5 | 47.813 | 57.814 | 6 | 57 |
| switch2 | ether6 | 47.813 | 57.814 | 67 | 0 |
| switch2 | bridge | 47.813 | 57.814 | 2 | 0 |
| switch2 | host1 | 47.813 | 57.814 | 9 | 9 |
| switch2 | host2 | 47.813 | 57.814 | 9 | 9 |
| switch2 | lo | 47.813 | 57.814 | 1 | 1 |
| switch2 | mgmt | 47.813 | 57.814 | 96 | 69 |
| switch2 | peer-bond | 47.813 | 57.814 | 67 | 1 |

**ether6 loses every frame, 50 to 60 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 57.813 | 67.814 | 98 | 68 |
| switch1 | ether3 | 57.813 | 67.814 | 149 | 247 |
| switch1 | ether4 | 57.813 | 67.814 | 235 | 107 |
| switch1 | ether5 | 57.813 | 67.814 | 129 | 0 |
| switch1 | ether6 | 57.813 | 67.814 | 168 | 53 |
| switch1 | bridge | 57.813 | 67.814 | 4 | 0 |
| switch1 | host1 | 57.813 | 67.814 | 149 | 247 |
| switch1 | host2 | 57.813 | 67.814 | 235 | 107 |
| switch1 | mgmt | 57.813 | 67.814 | 98 | 68 |
| switch1 | peer-bond | 57.813 | 67.814 | 168 | 53 |
| switch2 | ether1 | 57.814 | 67.815 | 92 | 65 |
| switch2 | ether3 | 57.814 | 67.815 | 9 | 10 |
| switch2 | ether4 | 57.814 | 67.815 | 9 | 10 |
| switch2 | ether5 | 57.814 | 67.815 | 0 | 43 |
| switch2 | ether6 | 57.814 | 67.815 | 53 | 0 |
| switch2 | bridge | 57.814 | 67.815 | 4 | 0 |
| switch2 | host1 | 57.814 | 67.815 | 9 | 10 |
| switch2 | host2 | 57.814 | 67.815 | 9 | 10 |
| switch2 | mgmt | 57.814 | 67.815 | 92 | 65 |
| switch2 | peer-bond | 57.814 | 67.815 | 53 | 0 |

**ether6 loses every frame, 60 to 70 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 67.814 | 77.815 | 94 | 66 |
| switch1 | ether2 | 67.814 | 77.815 | 1 | 9 |
| switch1 | ether3 | 67.814 | 77.815 | 118 | 214 |
| switch1 | ether4 | 67.814 | 77.815 | 207 | 107 |
| switch1 | ether5 | 67.814 | 77.815 | 101 | 0 |
| switch1 | ether6 | 67.814 | 77.815 | 138 | 17 |
| switch1 | bridge | 67.814 | 77.815 | 4 | 0 |
| switch1 | host1 | 67.814 | 77.815 | 118 | 214 |
| switch1 | host2 | 67.814 | 77.815 | 207 | 107 |
| switch1 | mgmt | 67.814 | 77.815 | 94 | 66 |
| switch1 | peer-bond | 67.814 | 77.815 | 139 | 26 |
| switch2 | ether1 | 67.815 | 77.816 | 98 | 68 |
| switch2 | ether2 | 67.815 | 77.816 | 9 | 1 |
| switch2 | ether3 | 67.815 | 77.816 | 10 | 10 |
| switch2 | ether4 | 67.815 | 77.816 | 10 | 10 |
| switch2 | ether5 | 67.815 | 77.816 | 0 | 11 |
| switch2 | ether6 | 67.815 | 77.816 | 17 | 0 |
| switch2 | bridge | 67.815 | 77.816 | 4 | 0 |
| switch2 | host1 | 67.815 | 77.816 | 10 | 10 |
| switch2 | host2 | 67.815 | 77.816 | 10 | 10 |
| switch2 | mgmt | 67.815 | 77.816 | 97 | 67 |
| switch2 | peer-bond | 67.815 | 77.816 | 26 | 1 |

**ether6 loses every frame, 70 to 80 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 77.815 | 87.816 | 96 | 68 |
| switch1 | ether2 | 77.815 | 87.816 | 219 | 31 |
| switch1 | ether3 | 77.815 | 87.816 | 112 | 294 |
| switch1 | ether4 | 77.815 | 87.816 | 116 | 106 |
| switch1 | ether5 | 77.815 | 87.816 | 12 | 0 |
| switch1 | ether6 | 77.815 | 87.816 | 1 | 0 |
| switch1 | bridge | 77.815 | 87.816 | 2 | 0 |
| switch1 | host1 | 77.815 | 87.816 | 112 | 294 |
| switch1 | host2 | 77.815 | 87.816 | 116 | 106 |
| switch1 | lo | 77.815 | 87.816 | 1 | 1 |
| switch1 | mgmt | 77.815 | 87.816 | 98 | 70 |
| switch1 | peer-bond | 77.815 | 87.816 | 220 | 31 |
| switch2 | ether1 | 77.816 | 87.817 | 86 | 63 |
| switch2 | ether2 | 77.816 | 87.817 | 31 | 219 |
| switch2 | ether3 | 77.816 | 87.817 | 201 | 12 |
| switch2 | ether4 | 77.816 | 87.817 | 12 | 11 |
| switch2 | ether5 | 77.816 | 87.817 | 196 | 190 |
| switch2 | bridge | 77.816 | 87.817 | 2 | 0 |
| switch2 | host1 | 77.816 | 87.817 | 201 | 12 |
| switch2 | host2 | 77.816 | 87.817 | 12 | 11 |
| switch2 | lo | 77.816 | 87.817 | 1 | 1 |
| switch2 | mgmt | 77.816 | 87.817 | 88 | 65 |
| switch2 | peer-bond | 77.816 | 87.817 | 31 | 219 |

**ether6 loses every frame, 80 to 90 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 87.816 | 97.817 | 91 | 69 |
| switch1 | ether2 | 87.816 | 97.817 | 216 | 24 |
| switch1 | ether3 | 87.816 | 97.817 | 105 | 298 |
| switch1 | ether4 | 87.816 | 97.817 | 105 | 106 |
| switch1 | host1 | 87.816 | 97.817 | 105 | 298 |
| switch1 | host2 | 87.816 | 97.817 | 105 | 106 |
| switch1 | mgmt | 87.816 | 97.817 | 91 | 69 |
| switch1 | peer-bond | 87.816 | 97.817 | 216 | 24 |
| switch2 | ether1 | 87.817 | 97.818 | 98 | 68 |
| switch2 | ether2 | 87.817 | 97.818 | 24 | 216 |
| switch2 | ether3 | 87.817 | 97.818 | 202 | 11 |
| switch2 | ether4 | 87.817 | 97.818 | 9 | 10 |
| switch2 | ether5 | 87.817 | 97.818 | 193 | 193 |
| switch2 | host1 | 87.817 | 97.818 | 202 | 11 |
| switch2 | host2 | 87.817 | 97.818 | 9 | 10 |
| switch2 | mgmt | 87.817 | 97.818 | 98 | 68 |
| switch2 | peer-bond | 87.817 | 97.818 | 24 | 216 |

**ether6 loses every frame, 90 to 100 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 97.817 | 107.818 | 94 | 68 |
| switch1 | ether2 | 97.817 | 107.818 | 217 | 25 |
| switch1 | ether3 | 97.817 | 107.818 | 105 | 298 |
| switch1 | ether4 | 97.817 | 107.818 | 105 | 106 |
| switch1 | ether6 | 97.817 | 107.818 | 1 | 0 |
| switch1 | host1 | 97.817 | 107.818 | 105 | 298 |
| switch1 | host2 | 97.817 | 107.818 | 105 | 106 |
| switch1 | mgmt | 97.817 | 107.818 | 94 | 68 |
| switch1 | peer-bond | 97.817 | 107.818 | 218 | 25 |
| switch2 | ether1 | 97.818 | 107.819 | 90 | 59 |
| switch2 | ether2 | 97.818 | 107.819 | 25 | 217 |
| switch2 | ether3 | 97.818 | 107.819 | 202 | 11 |
| switch2 | ether4 | 97.818 | 107.819 | 10 | 11 |
| switch2 | ether5 | 97.818 | 107.819 | 192 | 192 |
| switch2 | host1 | 97.818 | 107.819 | 202 | 11 |
| switch2 | host2 | 97.818 | 107.819 | 10 | 11 |
| switch2 | mgmt | 97.818 | 107.819 | 90 | 59 |
| switch2 | peer-bond | 97.818 | 107.819 | 25 | 217 |

**ether6 loses every frame, 100 to 110 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 107.818 | 117.819 | 93 | 67 |
| switch1 | ether2 | 107.818 | 117.819 | 219 | 26 |
| switch1 | ether3 | 107.818 | 117.819 | 110 | 298 |
| switch1 | ether4 | 107.818 | 117.819 | 110 | 105 |
| switch1 | ether5 | 107.818 | 117.819 | 5 | 0 |
| switch1 | ether6 | 107.818 | 117.819 | 1 | 1 |
| switch1 | host1 | 107.818 | 117.819 | 110 | 298 |
| switch1 | host2 | 107.818 | 117.819 | 110 | 105 |
| switch1 | lo | 107.818 | 117.819 | 1 | 1 |
| switch1 | mgmt | 107.818 | 117.819 | 95 | 69 |
| switch1 | peer-bond | 107.818 | 117.819 | 220 | 27 |
| switch2 | ether1 | 107.819 | 117.820 | 95 | 66 |
| switch2 | ether2 | 107.819 | 117.820 | 26 | 219 |
| switch2 | ether3 | 107.819 | 117.820 | 207 | 9 |
| switch2 | ether4 | 107.819 | 117.820 | 14 | 9 |
| switch2 | ether5 | 107.819 | 117.820 | 198 | 193 |
| switch2 | ether6 | 107.819 | 117.820 | 1 | 0 |
| switch2 | host1 | 107.819 | 117.820 | 207 | 9 |
| switch2 | host2 | 107.819 | 117.820 | 14 | 9 |
| switch2 | lo | 107.819 | 117.820 | 1 | 1 |
| switch2 | mgmt | 107.819 | 117.820 | 97 | 68 |
| switch2 | peer-bond | 107.819 | 117.820 | 27 | 219 |

**ether6 loses every frame, 110 to 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 117.819 | 127.820 | 94 | 64 |
| switch1 | ether2 | 117.819 | 127.820 | 216 | 24 |
| switch1 | ether3 | 117.819 | 127.820 | 105 | 298 |
| switch1 | ether4 | 117.819 | 127.820 | 105 | 106 |
| switch1 | host1 | 117.819 | 127.820 | 105 | 298 |
| switch1 | host2 | 117.819 | 127.820 | 105 | 106 |
| switch1 | mgmt | 117.819 | 127.820 | 94 | 64 |
| switch1 | peer-bond | 117.819 | 127.820 | 216 | 24 |
| switch2 | ether1 | 117.820 | 127.821 | 90 | 67 |
| switch2 | ether2 | 117.820 | 127.821 | 24 | 217 |
| switch2 | ether3 | 117.820 | 127.821 | 203 | 11 |
| switch2 | ether4 | 117.820 | 127.821 | 9 | 10 |
| switch2 | ether5 | 117.820 | 127.821 | 194 | 194 |
| switch2 | host1 | 117.820 | 127.821 | 203 | 11 |
| switch2 | host2 | 117.820 | 127.821 | 9 | 10 |
| switch2 | mgmt | 117.820 | 127.821 | 90 | 67 |
| switch2 | peer-bond | 117.820 | 127.821 | 24 | 217 |

**ether6 loss cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 127.820 | 145.822 | 1251 | 969 |
| switch1 | ether2 | 127.820 | 145.822 | 289 | 38 |
| switch1 | ether3 | 127.820 | 145.822 | 196 | 538 |
| switch1 | ether4 | 127.820 | 145.822 | 196 | 191 |
| switch1 | ether5 | 127.820 | 145.822 | 5 | 0 |
| switch1 | ether6 | 127.820 | 145.822 | 109 | 13 |
| switch1 | host1 | 127.820 | 145.822 | 196 | 538 |
| switch1 | host2 | 127.820 | 145.822 | 196 | 191 |
| switch1 | lo | 127.820 | 145.822 | 1 | 1 |
| switch1 | mgmt | 127.820 | 145.822 | 1253 | 970 |
| switch1 | peer-bond | 127.820 | 145.822 | 398 | 51 |
| switch2 | ether1 | 127.821 | 145.822 | 1247 | 963 |
| switch2 | ether2 | 127.821 | 145.822 | 38 | 288 |
| switch2 | ether3 | 127.821 | 145.822 | 371 | 20 |
| switch2 | ether4 | 127.821 | 145.822 | 24 | 19 |
| switch2 | ether5 | 127.821 | 145.822 | 352 | 347 |
| switch2 | ether6 | 127.821 | 145.822 | 13 | 109 |
| switch2 | host1 | 127.821 | 145.822 | 371 | 20 |
| switch2 | host2 | 127.821 | 145.822 | 24 | 19 |
| switch2 | lo | 127.821 | 145.822 | 1 | 1 |
| switch2 | mgmt | 127.821 | 145.822 | 1249 | 965 |
| switch2 | peer-bond | 127.821 | 145.822 | 51 | 397 |

**Peer bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 145.822 | 148.822 | 31 | 20 |
| switch1 | ether3 | 145.822 | 148.822 | 30 | 88 |
| switch1 | ether4 | 145.822 | 148.822 | 30 | 31 |
| switch1 | ether6 | 145.822 | 148.822 | 65 | 8 |
| switch1 | host1 | 145.822 | 148.822 | 30 | 88 |
| switch1 | host2 | 145.822 | 148.822 | 30 | 31 |
| switch1 | mgmt | 145.822 | 148.822 | 31 | 20 |
| switch1 | peer-bond | 145.822 | 148.822 | 65 | 8 |
| switch2 | ether1 | 145.822 | 148.823 | 26 | 20 |
| switch2 | ether3 | 145.822 | 148.823 | 59 | 3 |
| switch2 | ether4 | 145.822 | 148.823 | 2 | 3 |
| switch2 | ether5 | 145.822 | 148.823 | 57 | 57 |
| switch2 | ether6 | 145.822 | 148.823 | 8 | 65 |
| switch2 | host1 | 145.822 | 148.823 | 59 | 3 |
| switch2 | host2 | 145.822 | 148.823 | 2 | 3 |
| switch2 | mgmt | 145.822 | 148.823 | 26 | 20 |
| switch2 | peer-bond | 145.822 | 148.823 | 8 | 65 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -1.52077 to 151.752 s, switch2 -1.48435 to 151.792 s | must\_not peer link down | fail | switch1, switch2 logged it<br>2026-12-09T05:30:15.662817+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:21.659212+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:27.659191+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:33.659817+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:39.660801+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:45.671976+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:51.672502+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:57.672969+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:31:03.674520+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:31:09.684535+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:15.659500+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:21.659212+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:27.660108+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:33.659686+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:39.660801+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:45.661476+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:51.662133+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:30:57.662833+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:31:03.663782+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T05:31:09.664247+00:00 switch2 bridge,warning "bridge" peer link down |
| Whole test | switch1 -1.52077 to 151.752 s, switch2 -1.48435 to 151.792 s | must\_not heartbeat timeout | fail | switch2 logged it<br>2026-12-09T05:30:15.658165+00:00 switch2 bridge,warning MLAG: remote heartbeat timeout |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -48.318 | test | peer-member-one-way-loss started in lab small-bonded-peer-link-production |
| -12.661 | state | lab state before the test, try 1: fail |
| -6.973 | state | lab state before the test, try 2: error |
| -1.559 | state | lab state before the test, try 3: pass |
| -1.521 | switch1 log | script,info networka peer-member-one-way-loss start |
| -1.484 | switch2 log | script,info networka peer-member-one-way-loss start |
| -1.483 | switch log | marker 'networka peer-member-one-way-loss start' written on switch1, switch2 |
| -0.193 | state | check before the steps: pass |
| -0.193 | state | Both peers run RouterOS 7.26rc1. pass |
| -0.193 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.193 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.193 | state | Both peers use the LACP bond as their peer port. pass |
| -0.193 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| -0.193 | state | Both peer bond members forward on both peers. pass |
| -0.193 | state | watching MLAG state on switch1, switch2 |
| -0.193 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.192 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.089 | capture | started at host1:bond0 |
| -0.089 | capture | started at host2:bond0 |
| -0.088 | capture | started at mac-move-host:bond0 |
| -0.034 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.031 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.028 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.976 | quiet window | clean |
| 3.976 | step | Both peer bond members forwarding |
| 7.976 | step | ether6 loses every frame, 0 to 10 s |
| 8.002 | fault | applying the rule for switch1:eth5 on switch1:eth5 |
| 8.012 | fault | read back the rule for switch1:eth5 |
| 8.110 | mac-move-host-to-host1 | Diagnostic only: 437 pings recorded lost (configured interval 100 ms), observed outage bounds 53.0401 to 70.7674 s, reply absent at source, request absent at destination |
| 8.111 | host1-to-mac-move-host | 675 pings lost at one ping every 100 ms, traffic stopped for 70.095 to 70.304 s, late reply, request absent at destination |
| 18.167 | state | ether6 loses every frame, 0 to 10 s pass |
| 18.167 | step | ether6 loses every frame, 10 to 20 s |
| 22.356 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 22.357 | switch2 log | bridge,warning "bridge" peer link down |
| 22.359 | switch1 log | bridge,warning "bridge" peer disconnected |
| 22.361 | switch1 log | bridge,warning "bridge" peer link down |
| 22.810 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 22.810 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 28.167 | step | ether6 loses every frame, 20 to 30 s |
| 28.357 | switch2 log | bridge,warning "bridge" peer link down |
| 28.357 | switch1 log | bridge,warning "bridge" peer link down |
| 34.357 | switch1 log | bridge,warning "bridge" peer link down |
| 34.358 | switch2 log | bridge,warning "bridge" peer link down |
| 38.168 | step | ether6 loses every frame, 30 to 40 s |
| 40.357 | switch2 log | bridge,warning "bridge" peer link down |
| 40.358 | switch1 log | bridge,warning "bridge" peer link down |
| 46.359 | switch2 log | bridge,warning "bridge" peer link down |
| 46.359 | switch1 log | bridge,warning "bridge" peer link down |
| 48.168 | step | ether6 loses every frame, 40 to 50 s |
| 52.359 | switch2 log | bridge,warning "bridge" peer link down |
| 52.370 | switch1 log | bridge,warning "bridge" peer link down |
| 58.168 | step | ether6 loses every frame, 50 to 60 s |
| 58.360 | switch2 log | bridge,warning "bridge" peer link down |
| 58.370 | switch1 log | bridge,warning "bridge" peer link down |
| 64.361 | switch2 log | bridge,warning "bridge" peer link down |
| 64.371 | switch1 log | bridge,warning "bridge" peer link down |
| 68.169 | step | ether6 loses every frame, 60 to 70 s |
| 70.361 | switch2 log | bridge,warning "bridge" peer link down |
| 70.372 | switch1 log | bridge,warning "bridge" peer link down |
| 76.362 | switch2 log | bridge,warning "bridge" peer link down |
| 76.382 | switch1 log | bridge,warning "bridge" peer link down |
| 78.169 | step | ether6 loses every frame, 70 to 80 s |
| 78.815 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 78.816 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 88.169 | step | ether6 loses every frame, 80 to 90 s |
| 98.169 | step | ether6 loses every frame, 90 to 100 s |
| 108.170 | step | ether6 loses every frame, 100 to 110 s |
| 118.170 | step | ether6 loses every frame, 110 to 120 s |
| 128.509 | state | ether6 loses every frame, 110 to 120 s pass |
| 128.509 | step | ether6 loss cleared |
| 128.518 | fault | removed the rule for switch1:eth5, 1156 packets dropped |
| 128.936 | recovery | full lab state after clearing the rule is fail |
| 129.558 | recovery | full lab state after clearing the rule is fail |
| 130.185 | recovery | full lab state after clearing the rule is fail |
| 130.816 | recovery | full lab state after clearing the rule is fail |
| 131.448 | recovery | full lab state after clearing the rule is fail |
| 132.057 | recovery | full lab state after clearing the rule is fail |
| 132.664 | recovery | full lab state after clearing the rule is fail |
| 133.297 | recovery | full lab state after clearing the rule is fail |
| 133.927 | recovery | full lab state after clearing the rule is fail |
| 134.559 | recovery | full lab state after clearing the rule is fail |
| 135.177 | recovery | full lab state after clearing the rule is fail |
| 135.805 | recovery | full lab state after clearing the rule is fail |
| 136.405 | recovery | full lab state after clearing the rule is fail |
| 137.020 | recovery | full lab state after clearing the rule is fail |
| 137.641 | recovery | full lab state after clearing the rule is fail |
| 138.262 | recovery | full lab state after clearing the rule is fail |
| 138.897 | recovery | full lab state after clearing the rule is fail |
| 139.521 | recovery | full lab state after clearing the rule is fail |
| 140.142 | recovery | full lab state after clearing the rule is fail |
| 140.741 | recovery | full lab state after clearing the rule is fail |
| 141.344 | recovery | full lab state after clearing the rule is pass |
| 146.344 | step | Peer bond recovery |
| 149.345 | state | MLAG-state sampling stopped |
| 149.345 | steps | last step ended |
| 151.203 | state | check after the steps: pass |
| 151.203 | state | Both peers run RouterOS 7.26rc1. pass |
| 151.203 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 151.203 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 151.203 | state | Both peers use the LACP bond as their peer port. pass |
| 151.203 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| 151.203 | state | Both peer bond members forward on both peers. pass |
| 151.203 | streams | measurement ended; captures wait for final replies |
| 151.719 | stopped | captures and streams stopped |
| 151.752 | switch1 log | script,info networka peer-member-one-way-loss end |
| 151.792 | switch2 log | script,info networka peer-member-one-way-loss end |
| 151.795 | switch log | marker 'networka peer-member-one-way-loss end' written on switch1, switch2 |
