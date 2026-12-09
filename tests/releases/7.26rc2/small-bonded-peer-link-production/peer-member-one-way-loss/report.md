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
| ether6 loses every frame, 0 to 10 s | host1:bond0 → mac-move-host:bond0 | 4 s | 783 at one ping every 100 ms | 81.824 to 82.0321 s | fail |
| ether6 loses every frame, 0 to 10 s | mac-move-host:bond0 → host1:bond0 | 4 s | 357 at one ping every 100 ms | 54.912 to 82.0324 s | fail |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → mac-move-host:bond0 | 4 s | 783 at one ping every 100 ms | 81.824 to 82.0321 s | fail |
| ether6 loses every frame, 10 to 20 s | mac-move-host:bond0 → host1:bond0 | 4 s | 357 at one ping every 100 ms | 54.912 to 82.0324 s | fail |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → mac-move-host:bond0 | 4 s | 783 at one ping every 100 ms | 81.824 to 82.0321 s | fail |
| ether6 loses every frame, 20 to 30 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 357 pings recorded lost, 79 sent in this step (configured interval 100 ms) | 54.912 to 82.0324 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → mac-move-host:bond0 | 4 s | 783 at one ping every 100 ms | 81.824 to 82.0321 s | fail |
| ether6 loses every frame, 30 to 40 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 357 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 54.912 to 82.0324 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → mac-move-host:bond0 | 4 s | 783 at one ping every 100 ms | 81.824 to 82.0321 s | fail |
| ether6 loses every frame, 40 to 50 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 357 pings recorded lost, 37 sent in this step (configured interval 100 ms) | 54.912 to 82.0324 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → mac-move-host:bond0 | 4 s | 783 at one ping every 100 ms | 81.824 to 82.0321 s | fail |
| ether6 loses every frame, 50 to 60 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 357 pings recorded lost, 47 sent in this step (configured interval 100 ms) | 54.912 to 82.0324 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → mac-move-host:bond0 | 4 s | 783 at one ping every 100 ms | 81.824 to 82.0321 s | fail |
| ether6 loses every frame, 60 to 70 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 0 pings recorded lost, 0 sent in this step (configured interval 100 ms) | error | error. No sender pings were captured in this step. |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → mac-move-host:bond0 | 4 s | 783 at one ping every 100 ms | 81.824 to 82.0321 s | fail |
| ether6 loses every frame, 70 to 80 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 0 pings recorded lost, 0 sent in this step (configured interval 100 ms) | error | error. No sender pings were captured in this step. |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → mac-move-host:bond0 | 4 s | 784 at one ping every 100 ms | 81.824 to 82.0321 s | fail |
| ether6 loses every frame, 80 to 90 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 1 pings recorded lost, 84 sent in this step (configured interval 100 ms) | 0 to 0.207995 s (diagnostic) | error. Sender cadence was invalid in this step. |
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

- switch1 · 159 samples, 0 unreachable, longest interval 1.0013 s.
- switch2 · 159 samples, 0 unreachable, longest interval 1.00118 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.162 | 3.838 | 144 | 109 |
| switch1 | ether2 | -0.162 | 3.838 | 7 | 5 |
| switch1 | ether3 | -0.162 | 3.838 | 50 | 122 |
| switch1 | ether4 | -0.162 | 3.838 | 52 | 46 |
| switch1 | ether5 | -0.162 | 3.838 | 11 | 0 |
| switch1 | ether6 | -0.162 | 3.838 | 99 | 25 |
| switch1 | host1 | -0.162 | 3.838 | 50 | 122 |
| switch1 | host2 | -0.162 | 3.838 | 52 | 46 |
| switch1 | lo | -0.162 | 3.838 | 1 | 1 |
| switch1 | mgmt | -0.162 | 3.838 | 146 | 111 |
| switch1 | peer-bond | -0.162 | 3.838 | 106 | 30 |
| switch2 | ether1 | -0.162 | 3.838 | 135 | 106 |
| switch2 | ether2 | -0.162 | 3.838 | 5 | 7 |
| switch2 | ether3 | -0.162 | 3.838 | 71 | 8 |
| switch2 | ether4 | -0.162 | 3.838 | 13 | 8 |
| switch2 | ether5 | -0.162 | 3.838 | 66 | 59 |
| switch2 | ether6 | -0.162 | 3.838 | 23 | 79 |
| switch2 | host1 | -0.162 | 3.838 | 90 | 9 |
| switch2 | host2 | -0.162 | 3.838 | 14 | 9 |
| switch2 | lo | -0.162 | 3.838 | 1 | 1 |
| switch2 | mgmt | -0.162 | 3.838 | 147 | 116 |
| switch2 | peer-bond | -0.162 | 3.838 | 30 | 106 |

**Both peer bond members forwarding**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.838 | 7.838 | 34 | 26 |
| switch1 | ether2 | 3.838 | 7.838 | 1 | 1 |
| switch1 | ether3 | 3.838 | 7.838 | 44 | 122 |
| switch1 | ether4 | 3.838 | 7.838 | 44 | 44 |
| switch1 | ether5 | 3.838 | 7.838 | 3 | 0 |
| switch1 | ether6 | 3.838 | 7.838 | 89 | 10 |
| switch1 | host1 | 3.838 | 7.838 | 44 | 122 |
| switch1 | host2 | 3.838 | 7.838 | 44 | 44 |
| switch1 | mgmt | 3.838 | 7.838 | 34 | 26 |
| switch1 | peer-bond | 3.838 | 7.838 | 90 | 11 |
| switch2 | ether1 | 3.838 | 7.839 | 43 | 35 |
| switch2 | ether2 | 3.838 | 7.839 | 1 | 1 |
| switch2 | ether3 | 3.838 | 7.839 | 103 | 6 |
| switch2 | ether4 | 3.838 | 7.839 | 7 | 6 |
| switch2 | ether5 | 3.838 | 7.839 | 98 | 97 |
| switch2 | ether6 | 3.838 | 7.839 | 12 | 109 |
| switch2 | host1 | 3.838 | 7.839 | 84 | 5 |
| switch2 | host2 | 3.838 | 7.839 | 6 | 5 |
| switch2 | mgmt | 3.838 | 7.839 | 33 | 26 |
| switch2 | peer-bond | 3.838 | 7.839 | 11 | 90 |

**ether6 loses every frame, 0 to 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.838 | 17.840 | 88 | 64 |
| switch1 | ether2 | 7.838 | 17.840 | 1 | 0 |
| switch1 | ether3 | 7.838 | 17.840 | 105 | 298 |
| switch1 | ether4 | 7.838 | 17.840 | 105 | 106 |
| switch1 | ether6 | 7.838 | 17.840 | 239 | 23 |
| switch1 | host1 | 7.838 | 17.840 | 105 | 298 |
| switch1 | host2 | 7.838 | 17.840 | 105 | 106 |
| switch1 | mgmt | 7.838 | 17.840 | 88 | 63 |
| switch1 | peer-bond | 7.838 | 17.840 | 240 | 23 |
| switch2 | ether1 | 7.839 | 17.840 | 90 | 65 |
| switch2 | ether2 | 7.839 | 17.840 | 0 | 1 |
| switch2 | ether3 | 7.839 | 17.840 | 106 | 10 |
| switch2 | ether4 | 7.839 | 17.840 | 9 | 10 |
| switch2 | ether5 | 7.839 | 17.840 | 2 | 97 |
| switch2 | ether6 | 7.839 | 17.840 | 23 | 2 |
| switch2 | host1 | 7.839 | 17.840 | 106 | 10 |
| switch2 | host2 | 7.839 | 17.840 | 9 | 10 |
| switch2 | mgmt | 7.839 | 17.840 | 90 | 65 |
| switch2 | peer-bond | 7.839 | 17.840 | 23 | 3 |

**ether6 loses every frame, 10 to 20 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.840 | 27.841 | 114 | 81 |
| switch1 | ether2 | 17.840 | 27.841 | 1 | 2 |
| switch1 | ether3 | 17.840 | 27.841 | 108 | 222 |
| switch1 | ether4 | 17.840 | 27.841 | 188 | 106 |
| switch1 | ether5 | 17.840 | 27.841 | 83 | 0 |
| switch1 | ether6 | 17.840 | 27.841 | 147 | 14 |
| switch1 | bridge | 17.840 | 27.841 | 4 | 0 |
| switch1 | host1 | 17.840 | 27.841 | 108 | 222 |
| switch1 | host2 | 17.840 | 27.841 | 188 | 106 |
| switch1 | mgmt | 17.840 | 27.841 | 113 | 80 |
| switch1 | peer-bond | 17.840 | 27.841 | 148 | 16 |
| switch2 | ether1 | 17.840 | 27.841 | 110 | 78 |
| switch2 | ether2 | 17.840 | 27.841 | 2 | 1 |
| switch2 | ether3 | 17.840 | 27.841 | 31 | 10 |
| switch2 | ether4 | 17.840 | 27.841 | 11 | 10 |
| switch2 | ether5 | 17.840 | 27.841 | 1 | 97 |
| switch2 | ether6 | 17.840 | 27.841 | 14 | 0 |
| switch2 | bridge | 17.840 | 27.841 | 4 | 0 |
| switch2 | host1 | 17.840 | 27.841 | 31 | 10 |
| switch2 | host2 | 17.840 | 27.841 | 11 | 10 |
| switch2 | mgmt | 17.840 | 27.841 | 110 | 78 |
| switch2 | peer-bond | 17.840 | 27.841 | 16 | 1 |

**ether6 loses every frame, 20 to 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 27.841 | 37.842 | 91 | 65 |
| switch1 | ether3 | 27.841 | 37.842 | 112 | 204 |
| switch1 | ether4 | 27.841 | 37.842 | 210 | 106 |
| switch1 | ether5 | 27.841 | 37.842 | 105 | 0 |
| switch1 | ether6 | 27.841 | 37.842 | 128 | 12 |
| switch1 | bridge | 27.841 | 37.842 | 3 | 0 |
| switch1 | host1 | 27.841 | 37.842 | 112 | 204 |
| switch1 | host2 | 27.841 | 37.842 | 210 | 106 |
| switch1 | lo | 27.841 | 37.842 | 1 | 1 |
| switch1 | mgmt | 27.841 | 37.842 | 93 | 67 |
| switch1 | peer-bond | 27.841 | 37.842 | 128 | 12 |
| switch2 | ether1 | 27.841 | 37.842 | 96 | 67 |
| switch2 | ether3 | 27.841 | 37.842 | 9 | 10 |
| switch2 | ether4 | 27.841 | 37.842 | 9 | 10 |
| switch2 | ether5 | 27.841 | 37.842 | 5 | 87 |
| switch2 | ether6 | 27.841 | 37.842 | 12 | 0 |
| switch2 | bridge | 27.841 | 37.842 | 3 | 0 |
| switch2 | host1 | 27.841 | 37.842 | 9 | 10 |
| switch2 | host2 | 27.841 | 37.842 | 9 | 10 |
| switch2 | lo | 27.841 | 37.842 | 1 | 1 |
| switch2 | mgmt | 27.841 | 37.842 | 97 | 68 |
| switch2 | peer-bond | 27.841 | 37.842 | 12 | 0 |

**ether6 loses every frame, 30 to 40 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.842 | 47.843 | 93 | 67 |
| switch1 | ether3 | 37.842 | 47.843 | 117 | 214 |
| switch1 | ether4 | 37.842 | 47.843 | 220 | 107 |
| switch1 | ether5 | 37.842 | 47.843 | 113 | 0 |
| switch1 | ether6 | 37.842 | 47.843 | 134 | 20 |
| switch1 | bridge | 37.842 | 47.843 | 3 | 0 |
| switch1 | host1 | 37.842 | 47.843 | 117 | 214 |
| switch1 | host2 | 37.842 | 47.843 | 220 | 107 |
| switch1 | mgmt | 37.842 | 47.843 | 93 | 67 |
| switch1 | peer-bond | 37.842 | 47.843 | 134 | 20 |
| switch2 | ether1 | 37.842 | 47.843 | 89 | 65 |
| switch2 | ether3 | 37.842 | 47.843 | 10 | 10 |
| switch2 | ether4 | 37.842 | 47.843 | 10 | 10 |
| switch2 | ether5 | 37.842 | 47.843 | 0 | 10 |
| switch2 | ether6 | 37.842 | 47.843 | 20 | 0 |
| switch2 | bridge | 37.842 | 47.843 | 3 | 0 |
| switch2 | host1 | 37.842 | 47.843 | 10 | 10 |
| switch2 | host2 | 37.842 | 47.843 | 10 | 10 |
| switch2 | mgmt | 37.842 | 47.843 | 89 | 65 |
| switch2 | peer-bond | 37.842 | 47.843 | 20 | 0 |

**ether6 loses every frame, 40 to 50 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.843 | 57.844 | 98 | 66 |
| switch1 | ether2 | 47.843 | 57.844 | 4 | 2 |
| switch1 | ether3 | 47.843 | 57.844 | 136 | 229 |
| switch1 | ether4 | 47.843 | 57.844 | 203 | 108 |
| switch1 | ether5 | 47.843 | 57.844 | 97 | 0 |
| switch1 | ether6 | 47.843 | 57.844 | 149 | 38 |
| switch1 | bridge | 47.843 | 57.844 | 4 | 0 |
| switch1 | host1 | 47.843 | 57.844 | 136 | 229 |
| switch1 | host2 | 47.843 | 57.844 | 203 | 108 |
| switch1 | mgmt | 47.843 | 57.844 | 97 | 65 |
| switch1 | peer-bond | 47.843 | 57.844 | 153 | 40 |
| switch2 | ether1 | 47.843 | 57.844 | 95 | 66 |
| switch2 | ether2 | 47.843 | 57.844 | 2 | 4 |
| switch2 | ether3 | 47.843 | 57.844 | 9 | 9 |
| switch2 | ether4 | 47.843 | 57.844 | 9 | 9 |
| switch2 | ether5 | 47.843 | 57.844 | 3 | 44 |
| switch2 | ether6 | 47.843 | 57.844 | 38 | 0 |
| switch2 | bridge | 47.843 | 57.844 | 4 | 0 |
| switch2 | host1 | 47.843 | 57.844 | 9 | 9 |
| switch2 | host2 | 47.843 | 57.844 | 9 | 9 |
| switch2 | mgmt | 47.843 | 57.844 | 96 | 66 |
| switch2 | peer-bond | 47.843 | 57.844 | 40 | 4 |

**ether6 loses every frame, 50 to 60 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 57.844 | 67.845 | 96 | 68 |
| switch1 | ether3 | 57.844 | 67.845 | 167 | 260 |
| switch1 | ether4 | 57.844 | 67.845 | 250 | 106 |
| switch1 | ether5 | 57.844 | 67.845 | 145 | 0 |
| switch1 | ether6 | 57.844 | 67.845 | 184 | 67 |
| switch1 | bridge | 57.844 | 67.845 | 3 | 0 |
| switch1 | host1 | 57.844 | 67.845 | 167 | 260 |
| switch1 | host2 | 57.844 | 67.845 | 250 | 106 |
| switch1 | lo | 57.844 | 67.845 | 1 | 1 |
| switch1 | mgmt | 57.844 | 67.845 | 98 | 70 |
| switch1 | peer-bond | 57.844 | 67.845 | 184 | 67 |
| switch2 | ether1 | 57.844 | 67.845 | 98 | 66 |
| switch2 | ether3 | 57.844 | 67.845 | 9 | 10 |
| switch2 | ether4 | 57.844 | 67.845 | 9 | 10 |
| switch2 | ether5 | 57.844 | 67.845 | 5 | 57 |
| switch2 | ether6 | 57.844 | 67.845 | 67 | 0 |
| switch2 | bridge | 57.844 | 67.845 | 3 | 0 |
| switch2 | host1 | 57.844 | 67.845 | 9 | 10 |
| switch2 | host2 | 57.844 | 67.845 | 9 | 10 |
| switch2 | lo | 57.844 | 67.845 | 1 | 1 |
| switch2 | mgmt | 57.844 | 67.845 | 99 | 68 |
| switch2 | peer-bond | 57.844 | 67.845 | 67 | 0 |

**ether6 loses every frame, 60 to 70 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 67.845 | 77.846 | 92 | 65 |
| switch1 | ether3 | 67.845 | 77.846 | 115 | 212 |
| switch1 | ether4 | 67.845 | 77.846 | 214 | 106 |
| switch1 | ether5 | 67.845 | 77.846 | 109 | 0 |
| switch1 | ether6 | 67.845 | 77.846 | 130 | 20 |
| switch1 | bridge | 67.845 | 77.846 | 3 | 0 |
| switch1 | host1 | 67.845 | 77.846 | 115 | 212 |
| switch1 | host2 | 67.845 | 77.846 | 214 | 106 |
| switch1 | mgmt | 67.845 | 77.846 | 92 | 65 |
| switch1 | peer-bond | 67.845 | 77.846 | 130 | 20 |
| switch2 | ether1 | 67.845 | 77.847 | 93 | 65 |
| switch2 | ether3 | 67.845 | 77.847 | 9 | 10 |
| switch2 | ether4 | 67.845 | 77.847 | 9 | 10 |
| switch2 | ether5 | 67.845 | 77.847 | 0 | 10 |
| switch2 | ether6 | 67.845 | 77.847 | 20 | 0 |
| switch2 | bridge | 67.845 | 77.847 | 3 | 0 |
| switch2 | host1 | 67.845 | 77.847 | 9 | 10 |
| switch2 | host2 | 67.845 | 77.847 | 9 | 10 |
| switch2 | mgmt | 67.845 | 77.847 | 93 | 64 |
| switch2 | peer-bond | 67.845 | 77.847 | 20 | 0 |

**ether6 loses every frame, 70 to 80 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 77.846 | 87.847 | 93 | 66 |
| switch1 | ether2 | 77.846 | 87.847 | 1 | 4 |
| switch1 | ether3 | 77.846 | 87.847 | 114 | 210 |
| switch1 | ether4 | 77.846 | 87.847 | 208 | 105 |
| switch1 | ether5 | 77.846 | 87.847 | 103 | 0 |
| switch1 | ether6 | 77.846 | 87.847 | 136 | 19 |
| switch1 | bridge | 77.846 | 87.847 | 4 | 0 |
| switch1 | host1 | 77.846 | 87.847 | 114 | 210 |
| switch1 | host2 | 77.846 | 87.847 | 208 | 105 |
| switch1 | mgmt | 77.846 | 87.847 | 92 | 64 |
| switch1 | peer-bond | 77.846 | 87.847 | 137 | 23 |
| switch2 | ether1 | 77.847 | 87.847 | 92 | 66 |
| switch2 | ether2 | 77.847 | 87.847 | 4 | 1 |
| switch2 | ether3 | 77.847 | 87.847 | 9 | 9 |
| switch2 | ether4 | 77.847 | 87.847 | 9 | 9 |
| switch2 | ether5 | 77.847 | 87.847 | 0 | 9 |
| switch2 | ether6 | 77.847 | 87.847 | 19 | 0 |
| switch2 | bridge | 77.847 | 87.847 | 4 | 0 |
| switch2 | host1 | 77.847 | 87.847 | 9 | 9 |
| switch2 | host2 | 77.847 | 87.847 | 9 | 9 |
| switch2 | mgmt | 77.847 | 87.847 | 91 | 65 |
| switch2 | peer-bond | 77.847 | 87.847 | 23 | 1 |

**ether6 loses every frame, 80 to 90 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 87.847 | 97.848 | 95 | 66 |
| switch1 | ether2 | 87.847 | 97.848 | 186 | 52 |
| switch1 | ether3 | 87.847 | 97.848 | 134 | 287 |
| switch1 | ether4 | 87.847 | 97.848 | 157 | 106 |
| switch1 | ether5 | 87.847 | 97.848 | 52 | 0 |
| switch1 | ether6 | 87.847 | 97.848 | 30 | 2 |
| switch1 | bridge | 87.847 | 97.848 | 2 | 0 |
| switch1 | host1 | 87.847 | 97.848 | 134 | 287 |
| switch1 | host2 | 87.847 | 97.848 | 157 | 106 |
| switch1 | lo | 87.847 | 97.848 | 1 | 1 |
| switch1 | mgmt | 87.847 | 97.848 | 97 | 68 |
| switch1 | peer-bond | 87.847 | 97.848 | 216 | 54 |
| switch2 | ether1 | 87.847 | 97.849 | 91 | 62 |
| switch2 | ether2 | 87.847 | 97.849 | 52 | 186 |
| switch2 | ether3 | 87.847 | 97.849 | 147 | 12 |
| switch2 | ether4 | 87.847 | 97.849 | 11 | 12 |
| switch2 | ether5 | 87.847 | 97.849 | 164 | 162 |
| switch2 | ether6 | 87.847 | 97.849 | 2 | 0 |
| switch2 | bridge | 87.847 | 97.849 | 2 | 0 |
| switch2 | host1 | 87.847 | 97.849 | 147 | 12 |
| switch2 | host2 | 87.847 | 97.849 | 11 | 12 |
| switch2 | lo | 87.847 | 97.849 | 1 | 1 |
| switch2 | mgmt | 87.847 | 97.849 | 93 | 64 |
| switch2 | peer-bond | 87.847 | 97.849 | 54 | 186 |

**ether6 loses every frame, 90 to 100 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 97.848 | 107.849 | 92 | 64 |
| switch1 | ether2 | 97.848 | 107.849 | 216 | 24 |
| switch1 | ether3 | 97.848 | 107.849 | 105 | 297 |
| switch1 | ether4 | 97.848 | 107.849 | 105 | 105 |
| switch1 | host1 | 97.848 | 107.849 | 105 | 297 |
| switch1 | host2 | 97.848 | 107.849 | 105 | 105 |
| switch1 | mgmt | 97.848 | 107.849 | 92 | 64 |
| switch1 | peer-bond | 97.848 | 107.849 | 216 | 24 |
| switch2 | ether1 | 97.849 | 107.850 | 91 | 64 |
| switch2 | ether2 | 97.849 | 107.850 | 24 | 216 |
| switch2 | ether3 | 97.849 | 107.850 | 203 | 11 |
| switch2 | ether4 | 97.849 | 107.850 | 10 | 10 |
| switch2 | ether5 | 97.849 | 107.850 | 193 | 193 |
| switch2 | host1 | 97.849 | 107.850 | 203 | 11 |
| switch2 | host2 | 97.849 | 107.850 | 10 | 10 |
| switch2 | mgmt | 97.849 | 107.850 | 91 | 64 |
| switch2 | peer-bond | 97.849 | 107.850 | 24 | 216 |

**ether6 loses every frame, 100 to 110 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 107.849 | 117.851 | 94 | 67 |
| switch1 | ether2 | 107.849 | 117.851 | 218 | 26 |
| switch1 | ether3 | 107.849 | 117.851 | 107 | 299 |
| switch1 | ether4 | 107.849 | 117.851 | 106 | 108 |
| switch1 | ether5 | 107.849 | 117.851 | 2 | 0 |
| switch1 | ether6 | 107.849 | 117.851 | 1 | 0 |
| switch1 | host1 | 107.849 | 117.851 | 107 | 299 |
| switch1 | host2 | 107.849 | 117.851 | 106 | 108 |
| switch1 | mgmt | 107.849 | 117.851 | 94 | 67 |
| switch1 | peer-bond | 107.849 | 117.851 | 219 | 26 |
| switch2 | ether1 | 107.850 | 117.851 | 92 | 67 |
| switch2 | ether2 | 107.850 | 117.851 | 26 | 218 |
| switch2 | ether3 | 107.850 | 117.851 | 202 | 10 |
| switch2 | ether4 | 107.850 | 117.851 | 10 | 10 |
| switch2 | ether5 | 107.850 | 117.851 | 193 | 193 |
| switch2 | host1 | 107.850 | 117.851 | 202 | 10 |
| switch2 | host2 | 107.850 | 117.851 | 10 | 10 |
| switch2 | mgmt | 107.850 | 117.851 | 92 | 67 |
| switch2 | peer-bond | 107.850 | 117.851 | 26 | 218 |

**ether6 loses every frame, 110 to 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 117.851 | 127.852 | 86 | 62 |
| switch1 | ether2 | 117.851 | 127.852 | 221 | 29 |
| switch1 | ether3 | 117.851 | 127.852 | 110 | 298 |
| switch1 | ether4 | 117.851 | 127.852 | 110 | 106 |
| switch1 | ether5 | 117.851 | 127.852 | 5 | 0 |
| switch1 | ether6 | 117.851 | 127.852 | 1 | 1 |
| switch1 | host1 | 117.851 | 127.852 | 110 | 298 |
| switch1 | host2 | 117.851 | 127.852 | 110 | 106 |
| switch1 | lo | 117.851 | 127.852 | 1 | 1 |
| switch1 | mgmt | 117.851 | 127.852 | 88 | 64 |
| switch1 | peer-bond | 117.851 | 127.852 | 222 | 30 |
| switch2 | ether1 | 117.851 | 127.852 | 86 | 65 |
| switch2 | ether2 | 117.851 | 127.852 | 29 | 221 |
| switch2 | ether3 | 117.851 | 127.852 | 207 | 11 |
| switch2 | ether4 | 117.851 | 127.852 | 14 | 10 |
| switch2 | ether5 | 117.851 | 127.852 | 198 | 193 |
| switch2 | ether6 | 117.851 | 127.852 | 1 | 0 |
| switch2 | host1 | 117.851 | 127.852 | 207 | 11 |
| switch2 | host2 | 117.851 | 127.852 | 14 | 10 |
| switch2 | lo | 117.851 | 127.852 | 1 | 1 |
| switch2 | mgmt | 117.851 | 127.852 | 88 | 67 |
| switch2 | peer-bond | 117.851 | 127.852 | 30 | 221 |

**ether6 loss cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 127.852 | 154.855 | 2093 | 1626 |
| switch1 | ether2 | 127.852 | 154.855 | 483 | 58 |
| switch1 | ether3 | 127.852 | 154.855 | 289 | 806 |
| switch1 | ether4 | 127.852 | 154.855 | 290 | 285 |
| switch1 | ether5 | 127.852 | 154.855 | 6 | 0 |
| switch1 | ether6 | 127.852 | 154.855 | 119 | 18 |
| switch1 | host1 | 127.852 | 154.855 | 289 | 806 |
| switch1 | host2 | 127.852 | 154.855 | 290 | 285 |
| switch1 | lo | 127.852 | 154.855 | 1 | 1 |
| switch1 | mgmt | 127.852 | 154.855 | 2095 | 1628 |
| switch1 | peer-bond | 127.852 | 154.855 | 602 | 76 |
| switch2 | ether1 | 127.852 | 154.855 | 2081 | 1616 |
| switch2 | ether2 | 127.852 | 154.855 | 58 | 483 |
| switch2 | ether3 | 127.852 | 154.855 | 553 | 29 |
| switch2 | ether4 | 127.852 | 154.855 | 32 | 28 |
| switch2 | ether5 | 127.852 | 154.855 | 527 | 521 |
| switch2 | ether6 | 127.852 | 154.855 | 18 | 119 |
| switch2 | host1 | 127.852 | 154.855 | 553 | 29 |
| switch2 | host2 | 127.852 | 154.855 | 32 | 28 |
| switch2 | lo | 127.852 | 154.855 | 1 | 1 |
| switch2 | mgmt | 127.852 | 154.855 | 2083 | 1618 |
| switch2 | peer-bond | 127.852 | 154.855 | 76 | 602 |

**Peer bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 154.855 | 157.856 | 26 | 20 |
| switch1 | ether3 | 154.855 | 157.856 | 31 | 88 |
| switch1 | ether4 | 154.855 | 157.856 | 31 | 31 |
| switch1 | ether6 | 154.855 | 157.856 | 65 | 9 |
| switch1 | host1 | 154.855 | 157.856 | 31 | 88 |
| switch1 | host2 | 154.855 | 157.856 | 31 | 31 |
| switch1 | mgmt | 154.855 | 157.856 | 26 | 20 |
| switch1 | peer-bond | 154.855 | 157.856 | 65 | 9 |
| switch2 | ether1 | 154.855 | 157.856 | 25 | 18 |
| switch2 | ether3 | 154.855 | 157.856 | 61 | 3 |
| switch2 | ether4 | 154.855 | 157.856 | 2 | 2 |
| switch2 | ether5 | 154.855 | 157.856 | 59 | 59 |
| switch2 | ether6 | 154.855 | 157.856 | 9 | 66 |
| switch2 | host1 | 154.855 | 157.856 | 61 | 3 |
| switch2 | host2 | 154.855 | 157.856 | 2 | 2 |
| switch2 | mgmt | 154.855 | 157.856 | 25 | 18 |
| switch2 | peer-bond | 154.855 | 157.856 | 9 | 66 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -1.50947 to 160.846 s, switch2 -1.47045 to 160.878 s | must\_not peer link down | fail | switch1, switch2 logged it<br>2026-12-09T17:39:44.564147+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:39:50.572647+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:39:56.573971+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:02.574737+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:08.574957+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:14.575625+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:20.576713+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:26.576482+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:32.577356+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:38.577082+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:44.577663+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:50.577646+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T17:39:44.562236+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:39:50.562426+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:39:56.563655+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:02.564297+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:08.564817+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:14.565225+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:20.566401+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:26.566097+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:32.566977+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:38.577168+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:44.578269+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T17:40:50.599301+00:00 switch2 bridge,warning "bridge" peer link down |
| Whole test | switch1 -1.50947 to 160.846 s, switch2 -1.47045 to 160.878 s | must\_not heartbeat timeout | fail | switch2 logged it<br>2026-12-09T17:39:44.561297+00:00 switch2 bridge,warning MLAG: remote heartbeat timeout |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -7.712 | test | peer-member-one-way-loss started in lab small-bonded-peer-link-production |
| -6.943 | state | lab state before the test, try 1: fail |
| -1.546 | state | lab state before the test, try 2: pass |
| -1.509 | switch1 log | script,info networka peer-member-one-way-loss start |
| -1.470 | switch2 log | script,info networka peer-member-one-way-loss start |
| -1.460 | switch log | marker 'networka peer-member-one-way-loss start' written on switch1, switch2 |
| -0.163 | state | check before the steps: pass |
| -0.163 | state | Both peers run RouterOS 7.26rc2. pass |
| -0.163 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.163 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.163 | state | Both peers use the LACP bond as their peer port. pass |
| -0.163 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| -0.163 | state | Both peer bond members forward on both peers. pass |
| -0.163 | state | watching MLAG state on switch1, switch2 |
| -0.162 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.162 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at mac-move-host:bond0 |
| -0.006 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.004 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.001 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.896 | quiet window | clean |
| 3.896 | step | Both peer bond members forwarding |
| 7.896 | step | ether6 loses every frame, 0 to 10 s |
| 7.936 | fault | applying the rule for switch1:eth5 on switch1:eth5 |
| 7.943 | fault | read back the rule for switch1:eth5 |
| 8.004 | host1-to-mac-move-host | 783 pings lost at one ping every 100 ms, traffic stopped for 81.824 to 82.032 s, request absent at destination |
| 8.004 | mac-move-host-to-host1 | Diagnostic only: 357 pings recorded lost (configured interval 100 ms), observed outage bounds 54.912 to 82.0324 s, reply absent at source, request absent at destination |
| 18.112 | state | ether6 loses every frame, 0 to 10 s pass |
| 18.112 | step | ether6 loses every frame, 10 to 20 s |
| 19.674 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 19.675 | switch2 log | bridge,warning "bridge" peer link down |
| 19.677 | switch1 log | bridge,warning "bridge" peer disconnected |
| 19.677 | switch1 log | bridge,warning "bridge" peer link down |
| 19.840 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 19.840 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 20.676 | switch2 log | bridge,info "bridge" peer link up |
| 20.685 | switch1 log | bridge,info "bridge" peer link up |
| 25.676 | switch2 log | bridge,warning "bridge" peer link down |
| 25.686 | switch1 log | bridge,warning "bridge" peer link down |
| 26.677 | switch2 log | bridge,info "bridge" peer link up |
| 26.687 | switch1 log | bridge,info "bridge" peer link up |
| 28.112 | step | ether6 loses every frame, 20 to 30 s |
| 31.677 | switch2 log | bridge,warning "bridge" peer link down |
| 31.687 | switch1 log | bridge,warning "bridge" peer link down |
| 32.677 | switch2 log | bridge,info "bridge" peer link up |
| 32.687 | switch1 log | bridge,info "bridge" peer link up |
| 37.677 | switch2 log | bridge,warning "bridge" peer link down |
| 37.688 | switch1 log | bridge,warning "bridge" peer link down |
| 38.112 | step | ether6 loses every frame, 30 to 40 s |
| 38.678 | switch2 log | bridge,info "bridge" peer link up |
| 38.687 | switch1 log | bridge,info "bridge" peer link up |
| 43.678 | switch2 log | bridge,warning "bridge" peer link down |
| 43.688 | switch1 log | bridge,warning "bridge" peer link down |
| 44.679 | switch2 log | bridge,info "bridge" peer link up |
| 44.691 | switch1 log | bridge,info "bridge" peer link up |
| 48.113 | step | ether6 loses every frame, 40 to 50 s |
| 49.678 | switch2 log | bridge,warning "bridge" peer link down |
| 49.689 | switch1 log | bridge,warning "bridge" peer link down |
| 50.679 | switch2 log | bridge,info "bridge" peer link up |
| 50.689 | switch1 log | bridge,info "bridge" peer link up |
| 55.680 | switch2 log | bridge,warning "bridge" peer link down |
| 55.690 | switch1 log | bridge,warning "bridge" peer link down |
| 56.680 | switch2 log | bridge,info "bridge" peer link up |
| 56.690 | switch1 log | bridge,info "bridge" peer link up |
| 58.113 | step | ether6 loses every frame, 50 to 60 s |
| 61.679 | switch2 log | bridge,warning "bridge" peer link down |
| 61.690 | switch1 log | bridge,warning "bridge" peer link down |
| 62.680 | switch2 log | bridge,info "bridge" peer link up |
| 62.690 | switch1 log | bridge,info "bridge" peer link up |
| 67.680 | switch2 log | bridge,warning "bridge" peer link down |
| 67.691 | switch1 log | bridge,warning "bridge" peer link down |
| 68.113 | step | ether6 loses every frame, 60 to 70 s |
| 68.682 | switch2 log | bridge,info "bridge" peer link up |
| 68.691 | switch1 log | bridge,info "bridge" peer link up |
| 73.690 | switch1 log | bridge,warning "bridge" peer link down |
| 73.690 | switch2 log | bridge,warning "bridge" peer link down |
| 74.692 | switch2 log | bridge,info "bridge" peer link up |
| 74.695 | switch1 log | bridge,info "bridge" peer link up |
| 78.113 | step | ether6 loses every frame, 70 to 80 s |
| 79.691 | switch1 log | bridge,warning "bridge" peer link down |
| 79.691 | switch2 log | bridge,warning "bridge" peer link down |
| 80.692 | switch1 log | bridge,info "bridge" peer link up |
| 80.702 | switch2 log | bridge,info "bridge" peer link up |
| 85.691 | switch1 log | bridge,warning "bridge" peer link down |
| 85.712 | switch2 log | bridge,warning "bridge" peer link down |
| 86.692 | switch1 log | bridge,info "bridge" peer link up |
| 86.722 | switch2 log | bridge,info "bridge" peer link up |
| 88.114 | step | ether6 loses every frame, 80 to 90 s |
| 90.692 | switch1 log | bridge,info "bridge" peer connected |
| 90.692 | switch2 log | bridge,info "bridge" peer connected |
| 90.692 | switch2 log | bridge,info "bridge" peer becomes secondary 02:00:00:11:01:01 |
| 90.692 | switch1 log | bridge,info "bridge" peer becomes primary 02:00:00:11:01:01 |
| 90.764 | mac-move-host-to-host1 | Diagnostic only: 1 pings recorded lost (configured interval 100 ms), observed outage bounds 0 to 0.207995 s, request absent at destination |
| 90.764 | host1-to-mac-move-host | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, reply absent at source |
| 90.848 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 90.848 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 98.114 | step | ether6 loses every frame, 90 to 100 s |
| 108.114 | step | ether6 loses every frame, 100 to 110 s |
| 118.114 | step | ether6 loses every frame, 110 to 120 s |
| 128.438 | state | ether6 loses every frame, 110 to 120 s pass |
| 128.438 | step | ether6 loss cleared |
| 128.446 | fault | removed the rule for switch1:eth5, 1277 packets dropped |
| 128.882 | recovery | full lab state after clearing the rule is fail |
| 129.507 | recovery | full lab state after clearing the rule is fail |
| 130.127 | recovery | full lab state after clearing the rule is fail |
| 130.742 | recovery | full lab state after clearing the rule is fail |
| 131.369 | recovery | full lab state after clearing the rule is fail |
| 131.980 | recovery | full lab state after clearing the rule is fail |
| 132.616 | recovery | full lab state after clearing the rule is fail |
| 133.226 | recovery | full lab state after clearing the rule is fail |
| 133.862 | recovery | full lab state after clearing the rule is fail |
| 134.466 | recovery | full lab state after clearing the rule is fail |
| 135.076 | recovery | full lab state after clearing the rule is fail |
| 135.686 | recovery | full lab state after clearing the rule is fail |
| 136.293 | recovery | full lab state after clearing the rule is fail |
| 136.912 | recovery | full lab state after clearing the rule is fail |
| 137.543 | recovery | full lab state after clearing the rule is fail |
| 138.154 | recovery | full lab state after clearing the rule is fail |
| 138.761 | recovery | full lab state after clearing the rule is fail |
| 139.367 | recovery | full lab state after clearing the rule is fail |
| 139.982 | recovery | full lab state after clearing the rule is fail |
| 140.601 | recovery | full lab state after clearing the rule is fail |
| 141.210 | recovery | full lab state after clearing the rule is fail |
| 141.817 | recovery | full lab state after clearing the rule is fail |
| 142.443 | recovery | full lab state after clearing the rule is fail |
| 143.062 | recovery | full lab state after clearing the rule is fail |
| 143.677 | recovery | full lab state after clearing the rule is fail |
| 144.282 | recovery | full lab state after clearing the rule is fail |
| 144.913 | recovery | full lab state after clearing the rule is fail |
| 145.528 | recovery | full lab state after clearing the rule is fail |
| 146.158 | recovery | full lab state after clearing the rule is fail |
| 146.774 | recovery | full lab state after clearing the rule is fail |
| 147.389 | recovery | full lab state after clearing the rule is fail |
| 148.010 | recovery | full lab state after clearing the rule is fail |
| 148.636 | recovery | full lab state after clearing the rule is fail |
| 149.245 | recovery | full lab state after clearing the rule is fail |
| 149.855 | recovery | full lab state after clearing the rule is fail |
| 150.461 | recovery | full lab state after clearing the rule is pass |
| 155.461 | step | Peer bond recovery |
| 158.462 | state | MLAG-state sampling stopped |
| 158.462 | steps | last step ended |
| 160.300 | state | check after the steps: pass |
| 160.300 | state | Both peers run RouterOS 7.26rc2. pass |
| 160.300 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 160.300 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 160.300 | state | Both peers use the LACP bond as their peer port. pass |
| 160.300 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| 160.300 | state | Both peer bond members forward on both peers. pass |
| 160.300 | streams | measurement ended; captures wait for final replies |
| 160.816 | stopped | captures and streams stopped |
| 160.846 | switch1 log | script,info networka peer-member-one-way-loss end |
| 160.878 | switch2 log | script,info networka peer-member-one-way-loss end |
| 160.882 | switch log | marker 'networka peer-member-one-way-loss end' written on switch1, switch2 |
