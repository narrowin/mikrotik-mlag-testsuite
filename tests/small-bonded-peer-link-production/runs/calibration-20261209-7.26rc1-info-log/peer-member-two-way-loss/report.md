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
- Step ether6 loses every frame, 70 to 80 s is error.
- Step ether6 loses every frame, 80 to 90 s is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Both peer bond members forwarding | host1:bond0 → mac-move-host:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | mac-move-host:bond0 → host1:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Both peer bond members forwarding | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → mac-move-host:bond0 | 4 s | 372 at one ping every 100 ms | 80.536 to 80.744 s | fail |
| ether6 loses every frame, 0 to 10 s | mac-move-host:bond0 → host1:bond0 | 4 s | 699 at one ping every 100 ms | 75.8559 to 81.1681 s | fail |
| ether6 loses every frame, 0 to 10 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → mac-move-host:bond0 | 4 s | 372 at one ping every 100 ms | 80.536 to 80.744 s | fail |
| ether6 loses every frame, 10 to 20 s | mac-move-host:bond0 → host1:bond0 | 4 s | 699 at one ping every 100 ms | 75.8559 to 81.1681 s | fail |
| ether6 loses every frame, 10 to 20 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → mac-move-host:bond0 | 4 s | 372 at one ping every 100 ms | 80.536 to 80.744 s | fail |
| ether6 loses every frame, 20 to 30 s | mac-move-host:bond0 → host1:bond0 | 4 s | 699 at one ping every 100 ms | 75.8559 to 81.1681 s | fail |
| ether6 loses every frame, 20 to 30 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 372 pings recorded lost, 21 sent in this step (configured interval 100 ms) | 80.536 to 80.744 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 30 to 40 s | mac-move-host:bond0 → host1:bond0 | 4 s | 699 at one ping every 100 ms | 75.8559 to 81.1681 s | fail |
| ether6 loses every frame, 30 to 40 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 372 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 80.536 to 80.744 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 40 to 50 s | mac-move-host:bond0 → host1:bond0 | 4 s | 699 at one ping every 100 ms | 75.8559 to 81.1681 s | fail |
| ether6 loses every frame, 40 to 50 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 372 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 80.536 to 80.744 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 50 to 60 s | mac-move-host:bond0 → host1:bond0 | 4 s | 699 at one ping every 100 ms | 75.8559 to 81.1681 s | fail |
| ether6 loses every frame, 50 to 60 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 372 pings recorded lost, 0 sent in this step (configured interval 100 ms) | 80.536 to 80.744 s (diagnostic) | error. No sender pings were captured in this step. |
| ether6 loses every frame, 60 to 70 s | mac-move-host:bond0 → host1:bond0 | 4 s | 699 at one ping every 100 ms | 75.8559 to 81.1681 s | fail |
| ether6 loses every frame, 60 to 70 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → mac-move-host:bond0 | 4 s | Diagnostic only: 372 pings recorded lost, 56 sent in this step (configured interval 100 ms) | 80.536 to 80.744 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 70 to 80 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 699 pings recorded lost, 55 sent in this step (configured interval 100 ms) | 75.8559 to 81.1681 s (diagnostic) | error. Sender cadence was invalid in this step. |
| ether6 loses every frame, 70 to 80 s | host1:bond0 → host2:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| ether6 loses every frame, 80 to 90 s | host1:bond0 → mac-move-host:bond0 | 4 s | 372 at one ping every 100 ms | 80.536 to 80.744 s | fail |
| ether6 loses every frame, 80 to 90 s | mac-move-host:bond0 → host1:bond0 | 4 s | Diagnostic only: 0 pings recorded lost, 93 sent in this step (configured interval 100 ms) | error | error. Sender cadence was invalid in this step. |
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
  - switch2 mlag · expected {'connected': True}, observed {'connected': False}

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

- switch1 · 162 samples, 0 unreachable, longest interval 1.00012 s.
- switch2 · 162 samples, 0 unreachable, longest interval 1.00048 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

**quiet window**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | -0.124 | 3.876 | 39 | 29 |
| switch1 | ether3 | -0.124 | 3.876 | 34 | 94 |
| switch1 | ether4 | -0.124 | 3.876 | 34 | 34 |
| switch1 | ether6 | -0.124 | 3.876 | 70 | 10 |
| switch1 | host1 | -0.124 | 3.876 | 34 | 94 |
| switch1 | host2 | -0.124 | 3.876 | 34 | 34 |
| switch1 | mgmt | -0.124 | 3.876 | 38 | 28 |
| switch1 | peer-bond | -0.124 | 3.876 | 70 | 10 |
| switch2 | ether1 | -0.123 | 3.877 | 72 | 55 |
| switch2 | ether3 | -0.123 | 3.877 | 64 | 4 |
| switch2 | ether4 | -0.123 | 3.877 | 4 | 4 |
| switch2 | ether5 | -0.123 | 3.877 | 60 | 60 |
| switch2 | ether6 | -0.123 | 3.877 | 10 | 70 |
| switch2 | host1 | -0.123 | 3.877 | 64 | 4 |
| switch2 | host2 | -0.123 | 3.877 | 4 | 4 |
| switch2 | mgmt | -0.123 | 3.877 | 71 | 54 |
| switch2 | peer-bond | -0.123 | 3.877 | 10 | 70 |

**Both peer bond members forwarding**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 3.876 | 7.877 | 37 | 26 |
| switch1 | ether3 | 3.876 | 7.877 | 42 | 121 |
| switch1 | ether4 | 3.876 | 7.877 | 42 | 43 |
| switch1 | ether6 | 3.876 | 7.877 | 86 | 8 |
| switch1 | host1 | 3.876 | 7.877 | 42 | 121 |
| switch1 | host2 | 3.876 | 7.877 | 42 | 43 |
| switch1 | mgmt | 3.876 | 7.877 | 37 | 26 |
| switch1 | peer-bond | 3.876 | 7.877 | 86 | 8 |
| switch2 | ether1 | 3.877 | 7.878 | 39 | 27 |
| switch2 | ether3 | 3.877 | 7.878 | 83 | 6 |
| switch2 | ether4 | 3.877 | 7.878 | 3 | 4 |
| switch2 | ether5 | 3.877 | 7.878 | 80 | 80 |
| switch2 | ether6 | 3.877 | 7.878 | 8 | 86 |
| switch2 | host1 | 3.877 | 7.878 | 83 | 6 |
| switch2 | host2 | 3.877 | 7.878 | 3 | 4 |
| switch2 | mgmt | 3.877 | 7.878 | 39 | 27 |
| switch2 | peer-bond | 3.877 | 7.878 | 8 | 86 |

**ether6 loses every frame, 0 to 10 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 7.877 | 17.877 | 93 | 64 |
| switch1 | ether2 | 7.877 | 17.877 | 6 | 6 |
| switch1 | ether3 | 7.877 | 17.877 | 110 | 280 |
| switch1 | ether4 | 7.877 | 17.877 | 110 | 106 |
| switch1 | ether5 | 7.877 | 17.877 | 5 | 0 |
| switch1 | ether6 | 7.877 | 17.877 | 200 | 2 |
| switch1 | host1 | 7.877 | 17.877 | 110 | 280 |
| switch1 | host2 | 7.877 | 17.877 | 110 | 106 |
| switch1 | lo | 7.877 | 17.877 | 1 | 1 |
| switch1 | mgmt | 7.877 | 17.877 | 95 | 66 |
| switch1 | peer-bond | 7.877 | 17.877 | 206 | 8 |
| switch2 | ether1 | 7.878 | 17.878 | 93 | 65 |
| switch2 | ether2 | 7.878 | 17.878 | 6 | 6 |
| switch2 | ether3 | 7.878 | 17.878 | 103 | 11 |
| switch2 | ether4 | 7.878 | 17.878 | 16 | 11 |
| switch2 | ether5 | 7.878 | 17.878 | 21 | 104 |
| switch2 | ether6 | 7.878 | 17.878 | 23 | 18 |
| switch2 | bridge | 7.878 | 17.878 | 2 | 0 |
| switch2 | host1 | 7.878 | 17.878 | 103 | 11 |
| switch2 | host2 | 7.878 | 17.878 | 16 | 11 |
| switch2 | lo | 7.878 | 17.878 | 1 | 1 |
| switch2 | mgmt | 7.878 | 17.878 | 95 | 66 |
| switch2 | peer-bond | 7.878 | 17.878 | 29 | 24 |

**ether6 loses every frame, 10 to 20 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 17.877 | 27.878 | 112 | 84 |
| switch1 | ether3 | 17.877 | 27.878 | 107 | 202 |
| switch1 | ether4 | 17.877 | 27.878 | 174 | 106 |
| switch1 | ether5 | 17.877 | 27.878 | 67 | 0 |
| switch1 | ether6 | 17.877 | 27.878 | 113 | 0 |
| switch1 | bridge | 17.877 | 27.878 | 4 | 0 |
| switch1 | host1 | 17.877 | 27.878 | 107 | 202 |
| switch1 | host2 | 17.877 | 27.878 | 174 | 106 |
| switch1 | mgmt | 17.877 | 27.878 | 112 | 84 |
| switch1 | peer-bond | 17.877 | 27.878 | 113 | 0 |
| switch2 | ether1 | 17.878 | 27.879 | 107 | 82 |
| switch2 | ether3 | 17.878 | 27.879 | 10 | 9 |
| switch2 | ether4 | 17.878 | 27.879 | 10 | 9 |
| switch2 | ether5 | 17.878 | 27.879 | 0 | 96 |
| switch2 | ether6 | 17.878 | 27.879 | 11 | 0 |
| switch2 | bridge | 17.878 | 27.879 | 2 | 0 |
| switch2 | host1 | 17.878 | 27.879 | 10 | 9 |
| switch2 | host2 | 17.878 | 27.879 | 10 | 9 |
| switch2 | mgmt | 17.878 | 27.879 | 107 | 82 |
| switch2 | peer-bond | 17.878 | 27.879 | 12 | 0 |

**ether6 loses every frame, 20 to 30 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 27.878 | 37.879 | 99 | 70 |
| switch1 | ether3 | 27.878 | 37.879 | 107 | 203 |
| switch1 | ether4 | 27.878 | 37.879 | 203 | 107 |
| switch1 | ether5 | 27.878 | 37.879 | 96 | 0 |
| switch1 | ether6 | 27.878 | 37.879 | 106 | 0 |
| switch1 | bridge | 27.878 | 37.879 | 2 | 0 |
| switch1 | host1 | 27.878 | 37.879 | 107 | 203 |
| switch1 | host2 | 27.878 | 37.879 | 203 | 107 |
| switch1 | mgmt | 27.878 | 37.879 | 98 | 68 |
| switch1 | peer-bond | 27.878 | 37.879 | 106 | 0 |
| switch2 | ether1 | 27.879 | 37.880 | 96 | 68 |
| switch2 | ether3 | 27.879 | 37.880 | 9 | 10 |
| switch2 | ether4 | 27.879 | 37.880 | 9 | 10 |
| switch2 | ether5 | 27.879 | 37.880 | 0 | 98 |
| switch2 | ether6 | 27.879 | 37.880 | 11 | 0 |
| switch2 | bridge | 27.879 | 37.880 | 4 | 0 |
| switch2 | host1 | 27.879 | 37.880 | 9 | 10 |
| switch2 | host2 | 27.879 | 37.880 | 9 | 10 |
| switch2 | mgmt | 27.879 | 37.880 | 96 | 68 |
| switch2 | peer-bond | 27.879 | 37.880 | 10 | 0 |

**ether6 loses every frame, 30 to 40 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 37.879 | 47.880 | 98 | 65 |
| switch1 | ether2 | 37.879 | 47.880 | 7 | 1 |
| switch1 | ether3 | 37.879 | 47.880 | 111 | 148 |
| switch1 | ether4 | 37.879 | 47.880 | 153 | 106 |
| switch1 | ether5 | 37.879 | 47.880 | 48 | 0 |
| switch1 | ether6 | 37.879 | 47.880 | 45 | 0 |
| switch1 | bridge | 37.879 | 47.880 | 4 | 0 |
| switch1 | host1 | 37.879 | 47.880 | 111 | 148 |
| switch1 | host2 | 37.879 | 47.880 | 153 | 106 |
| switch1 | lo | 37.879 | 47.880 | 1 | 1 |
| switch1 | mgmt | 37.879 | 47.880 | 100 | 67 |
| switch1 | peer-bond | 37.879 | 47.880 | 52 | 1 |
| switch2 | ether1 | 37.880 | 47.881 | 98 | 69 |
| switch2 | ether2 | 37.880 | 47.881 | 1 | 7 |
| switch2 | ether3 | 37.880 | 47.881 | 9 | 10 |
| switch2 | ether4 | 37.880 | 47.881 | 9 | 10 |
| switch2 | ether5 | 37.880 | 47.881 | 12 | 82 |
| switch2 | ether6 | 37.880 | 47.881 | 31 | 0 |
| switch2 | bridge | 37.880 | 47.881 | 4 | 0 |
| switch2 | host1 | 37.880 | 47.881 | 9 | 10 |
| switch2 | host2 | 37.880 | 47.881 | 9 | 10 |
| switch2 | lo | 37.880 | 47.881 | 1 | 1 |
| switch2 | mgmt | 37.880 | 47.881 | 99 | 70 |
| switch2 | peer-bond | 37.880 | 47.881 | 32 | 7 |

**ether6 loses every frame, 40 to 50 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 47.880 | 57.881 | 98 | 68 |
| switch1 | ether2 | 47.880 | 57.881 | 11 | 1 |
| switch1 | ether3 | 47.880 | 57.881 | 106 | 116 |
| switch1 | ether4 | 47.880 | 57.881 | 116 | 106 |
| switch1 | ether5 | 47.880 | 57.881 | 10 | 0 |
| switch1 | ether6 | 47.880 | 57.881 | 11 | 0 |
| switch1 | bridge | 47.880 | 57.881 | 4 | 0 |
| switch1 | host1 | 47.880 | 57.881 | 106 | 116 |
| switch1 | host2 | 47.880 | 57.881 | 116 | 106 |
| switch1 | mgmt | 47.880 | 57.881 | 98 | 68 |
| switch1 | peer-bond | 47.880 | 57.881 | 22 | 1 |
| switch2 | ether1 | 47.881 | 57.882 | 97 | 69 |
| switch2 | ether2 | 47.881 | 57.882 | 1 | 11 |
| switch2 | ether3 | 47.881 | 57.882 | 9 | 9 |
| switch2 | ether4 | 47.881 | 57.882 | 9 | 9 |
| switch2 | ether5 | 47.881 | 57.882 | 10 | 112 |
| switch2 | ether6 | 47.881 | 57.882 | 123 | 0 |
| switch2 | bridge | 47.881 | 57.882 | 2 | 0 |
| switch2 | host1 | 47.881 | 57.882 | 9 | 9 |
| switch2 | host2 | 47.881 | 57.882 | 9 | 9 |
| switch2 | mgmt | 47.881 | 57.882 | 97 | 69 |
| switch2 | peer-bond | 47.881 | 57.882 | 125 | 11 |

**ether6 loses every frame, 50 to 60 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 57.881 | 67.882 | 98 | 68 |
| switch1 | ether2 | 57.881 | 67.882 | 9 | 0 |
| switch1 | ether3 | 57.881 | 67.882 | 107 | 117 |
| switch1 | ether4 | 57.881 | 67.882 | 116 | 108 |
| switch1 | ether5 | 57.881 | 67.882 | 9 | 0 |
| switch1 | ether6 | 57.881 | 67.882 | 10 | 0 |
| switch1 | bridge | 57.881 | 67.882 | 2 | 0 |
| switch1 | host1 | 57.881 | 67.882 | 107 | 117 |
| switch1 | host2 | 57.881 | 67.882 | 116 | 108 |
| switch1 | mgmt | 57.881 | 67.882 | 97 | 67 |
| switch1 | peer-bond | 57.881 | 67.882 | 19 | 0 |
| switch2 | ether1 | 57.882 | 67.883 | 97 | 67 |
| switch2 | ether2 | 57.882 | 67.883 | 0 | 9 |
| switch2 | ether3 | 57.882 | 67.883 | 9 | 10 |
| switch2 | ether4 | 57.882 | 67.883 | 9 | 10 |
| switch2 | ether5 | 57.882 | 67.883 | 9 | 109 |
| switch2 | ether6 | 57.882 | 67.883 | 119 | 0 |
| switch2 | bridge | 57.882 | 67.883 | 4 | 0 |
| switch2 | host1 | 57.882 | 67.883 | 9 | 10 |
| switch2 | host2 | 57.882 | 67.883 | 9 | 10 |
| switch2 | mgmt | 57.882 | 67.883 | 97 | 67 |
| switch2 | peer-bond | 57.882 | 67.883 | 118 | 9 |

**ether6 loses every frame, 60 to 70 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 67.882 | 77.883 | 94 | 67 |
| switch1 | ether2 | 67.882 | 77.883 | 10 | 0 |
| switch1 | ether3 | 67.882 | 77.883 | 110 | 115 |
| switch1 | ether4 | 67.882 | 77.883 | 120 | 105 |
| switch1 | ether5 | 67.882 | 77.883 | 15 | 0 |
| switch1 | ether6 | 67.882 | 77.883 | 10 | 0 |
| switch1 | bridge | 67.882 | 77.883 | 4 | 0 |
| switch1 | host1 | 67.882 | 77.883 | 110 | 115 |
| switch1 | host2 | 67.882 | 77.883 | 120 | 105 |
| switch1 | lo | 67.882 | 77.883 | 1 | 1 |
| switch1 | mgmt | 67.882 | 77.883 | 96 | 69 |
| switch1 | peer-bond | 67.882 | 77.883 | 20 | 0 |
| switch2 | ether1 | 67.883 | 77.884 | 95 | 68 |
| switch2 | ether2 | 67.883 | 77.884 | 0 | 10 |
| switch2 | ether3 | 67.883 | 77.884 | 9 | 9 |
| switch2 | ether4 | 67.883 | 77.884 | 9 | 9 |
| switch2 | ether5 | 67.883 | 77.884 | 15 | 109 |
| switch2 | ether6 | 67.883 | 77.884 | 119 | 0 |
| switch2 | bridge | 67.883 | 77.884 | 4 | 0 |
| switch2 | host1 | 67.883 | 77.884 | 9 | 9 |
| switch2 | host2 | 67.883 | 77.884 | 9 | 9 |
| switch2 | lo | 67.883 | 77.884 | 1 | 1 |
| switch2 | mgmt | 67.883 | 77.884 | 96 | 69 |
| switch2 | peer-bond | 67.883 | 77.884 | 119 | 10 |

**ether6 loses every frame, 70 to 80 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 77.883 | 87.884 | 98 | 67 |
| switch1 | ether2 | 77.883 | 87.884 | 7 | 22 |
| switch1 | ether3 | 77.883 | 87.884 | 122 | 175 |
| switch1 | ether4 | 77.883 | 87.884 | 176 | 106 |
| switch1 | ether5 | 77.883 | 87.884 | 71 | 0 |
| switch1 | ether6 | 77.883 | 87.884 | 81 | 0 |
| switch1 | bridge | 77.883 | 87.884 | 4 | 0 |
| switch1 | host1 | 77.883 | 87.884 | 122 | 175 |
| switch1 | host2 | 77.883 | 87.884 | 176 | 106 |
| switch1 | mgmt | 77.883 | 87.884 | 98 | 67 |
| switch1 | peer-bond | 77.883 | 87.884 | 88 | 22 |
| switch2 | ether1 | 77.884 | 87.885 | 98 | 68 |
| switch2 | ether2 | 77.884 | 87.885 | 22 | 7 |
| switch2 | ether3 | 77.884 | 87.885 | 9 | 10 |
| switch2 | ether4 | 77.884 | 87.885 | 9 | 10 |
| switch2 | ether5 | 77.884 | 87.885 | 6 | 78 |
| switch2 | ether6 | 77.884 | 87.885 | 71 | 0 |
| switch2 | bridge | 77.884 | 87.885 | 2 | 0 |
| switch2 | host1 | 77.884 | 87.885 | 9 | 10 |
| switch2 | host2 | 77.884 | 87.885 | 9 | 10 |
| switch2 | mgmt | 77.884 | 87.885 | 98 | 68 |
| switch2 | peer-bond | 77.884 | 87.885 | 94 | 7 |

**ether6 loses every frame, 80 to 90 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 87.884 | 97.885 | 99 | 71 |
| switch1 | ether2 | 87.884 | 97.885 | 200 | 32 |
| switch1 | ether3 | 87.884 | 97.885 | 108 | 287 |
| switch1 | ether4 | 87.884 | 97.885 | 119 | 107 |
| switch1 | ether5 | 87.884 | 97.885 | 14 | 0 |
| switch1 | ether6 | 87.884 | 97.885 | 18 | 0 |
| switch1 | bridge | 87.884 | 97.885 | 2 | 0 |
| switch1 | host1 | 87.884 | 97.885 | 108 | 287 |
| switch1 | host2 | 87.884 | 97.885 | 119 | 107 |
| switch1 | mgmt | 87.884 | 97.885 | 98 | 70 |
| switch1 | peer-bond | 87.884 | 97.885 | 218 | 32 |
| switch2 | ether1 | 87.885 | 97.886 | 96 | 65 |
| switch2 | ether2 | 87.885 | 97.886 | 32 | 200 |
| switch2 | ether3 | 87.885 | 97.886 | 182 | 14 |
| switch2 | ether4 | 87.885 | 97.886 | 11 | 12 |
| switch2 | ether5 | 87.885 | 97.886 | 172 | 172 |
| switch2 | bridge | 87.885 | 97.886 | 4 | 0 |
| switch2 | host1 | 87.885 | 97.886 | 182 | 14 |
| switch2 | host2 | 87.885 | 97.886 | 11 | 12 |
| switch2 | mgmt | 87.885 | 97.886 | 96 | 65 |
| switch2 | peer-bond | 87.885 | 97.886 | 31 | 200 |

**ether6 loses every frame, 90 to 100 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 97.885 | 107.886 | 93 | 66 |
| switch1 | ether2 | 97.885 | 107.886 | 222 | 29 |
| switch1 | ether3 | 97.885 | 107.886 | 110 | 298 |
| switch1 | ether4 | 97.885 | 107.886 | 111 | 105 |
| switch1 | ether5 | 97.885 | 107.886 | 6 | 0 |
| switch1 | host1 | 97.885 | 107.886 | 110 | 298 |
| switch1 | host2 | 97.885 | 107.886 | 111 | 105 |
| switch1 | lo | 97.885 | 107.886 | 1 | 1 |
| switch1 | mgmt | 97.885 | 107.886 | 95 | 68 |
| switch1 | peer-bond | 97.885 | 107.886 | 222 | 29 |
| switch2 | ether1 | 97.886 | 107.887 | 93 | 64 |
| switch2 | ether2 | 97.886 | 107.887 | 29 | 222 |
| switch2 | ether3 | 97.886 | 107.887 | 207 | 10 |
| switch2 | ether4 | 97.886 | 107.887 | 15 | 10 |
| switch2 | ether5 | 97.886 | 107.887 | 198 | 192 |
| switch2 | host1 | 97.886 | 107.887 | 207 | 10 |
| switch2 | host2 | 97.886 | 107.887 | 15 | 10 |
| switch2 | lo | 97.886 | 107.887 | 1 | 1 |
| switch2 | mgmt | 97.886 | 107.887 | 95 | 66 |
| switch2 | peer-bond | 97.886 | 107.887 | 29 | 222 |

**ether6 loses every frame, 100 to 110 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 107.886 | 117.887 | 90 | 69 |
| switch1 | ether2 | 107.886 | 117.887 | 216 | 24 |
| switch1 | ether3 | 107.886 | 117.887 | 105 | 298 |
| switch1 | ether4 | 107.886 | 117.887 | 105 | 106 |
| switch1 | host1 | 107.886 | 117.887 | 105 | 298 |
| switch1 | host2 | 107.886 | 117.887 | 105 | 106 |
| switch1 | mgmt | 107.886 | 117.887 | 90 | 69 |
| switch1 | peer-bond | 107.886 | 117.887 | 216 | 24 |
| switch2 | ether1 | 107.887 | 117.888 | 90 | 68 |
| switch2 | ether2 | 107.887 | 117.888 | 24 | 216 |
| switch2 | ether3 | 107.887 | 117.888 | 201 | 10 |
| switch2 | ether4 | 107.887 | 117.888 | 9 | 10 |
| switch2 | ether5 | 107.887 | 117.888 | 192 | 192 |
| switch2 | host1 | 107.887 | 117.888 | 201 | 10 |
| switch2 | host2 | 107.887 | 117.888 | 9 | 10 |
| switch2 | mgmt | 107.887 | 117.888 | 90 | 68 |
| switch2 | peer-bond | 107.887 | 117.888 | 24 | 216 |

**ether6 loses every frame, 110 to 120 s**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 117.887 | 127.888 | 94 | 66 |
| switch1 | ether2 | 117.887 | 127.888 | 223 | 30 |
| switch1 | ether3 | 117.887 | 127.888 | 106 | 300 |
| switch1 | ether4 | 117.887 | 127.888 | 106 | 107 |
| switch1 | ether6 | 117.887 | 127.888 | 1 | 0 |
| switch1 | host1 | 117.887 | 127.888 | 106 | 300 |
| switch1 | host2 | 117.887 | 127.888 | 106 | 107 |
| switch1 | mgmt | 117.887 | 127.888 | 94 | 66 |
| switch1 | peer-bond | 117.887 | 127.888 | 224 | 30 |
| switch2 | ether1 | 117.888 | 127.889 | 93 | 65 |
| switch2 | ether2 | 117.888 | 127.889 | 30 | 223 |
| switch2 | ether3 | 117.888 | 127.889 | 206 | 13 |
| switch2 | ether4 | 117.888 | 127.889 | 11 | 11 |
| switch2 | ether5 | 117.888 | 127.889 | 195 | 195 |
| switch2 | ether6 | 117.888 | 127.889 | 1 | 0 |
| switch2 | host1 | 117.888 | 127.889 | 206 | 13 |
| switch2 | host2 | 117.888 | 127.889 | 11 | 11 |
| switch2 | mgmt | 117.888 | 127.889 | 93 | 65 |
| switch2 | peer-bond | 117.888 | 127.889 | 31 | 223 |

**ether6 loss cleared**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 127.888 | 157.890 | 2323 | 1826 |
| switch1 | ether2 | 127.888 | 157.890 | 555 | 65 |
| switch1 | ether3 | 127.888 | 157.890 | 321 | 893 |
| switch1 | ether4 | 127.888 | 157.890 | 321 | 316 |
| switch1 | ether5 | 127.888 | 157.890 | 5 | 0 |
| switch1 | ether6 | 127.888 | 157.890 | 99 | 12 |
| switch1 | host1 | 127.888 | 157.890 | 321 | 893 |
| switch1 | host2 | 127.888 | 157.890 | 321 | 316 |
| switch1 | lo | 127.888 | 157.890 | 1 | 1 |
| switch1 | mgmt | 127.888 | 157.890 | 2325 | 1828 |
| switch1 | peer-bond | 127.888 | 157.890 | 654 | 77 |
| switch2 | ether1 | 127.889 | 157.891 | 2326 | 1832 |
| switch2 | ether2 | 127.889 | 157.891 | 65 | 555 |
| switch2 | ether3 | 127.889 | 157.891 | 612 | 31 |
| switch2 | ether4 | 127.889 | 157.891 | 33 | 29 |
| switch2 | ether5 | 127.889 | 157.891 | 584 | 579 |
| switch2 | ether6 | 127.889 | 157.891 | 12 | 99 |
| switch2 | host1 | 127.889 | 157.891 | 612 | 31 |
| switch2 | host2 | 127.889 | 157.891 | 33 | 29 |
| switch2 | lo | 127.889 | 157.891 | 1 | 1 |
| switch2 | mgmt | 127.889 | 157.891 | 2328 | 1834 |
| switch2 | peer-bond | 127.889 | 157.891 | 77 | 654 |

**Peer bond recovery**

| Switch | Interface | From (s) | To (s) | tx packets | rx packets |
| --- | --- | --- | --- | --- | --- |
| switch1 | ether1 | 157.890 | 160.891 | 27 | 20 |
| switch1 | ether3 | 157.890 | 160.891 | 31 | 90 |
| switch1 | ether4 | 157.890 | 160.891 | 31 | 32 |
| switch1 | ether6 | 157.890 | 160.891 | 67 | 8 |
| switch1 | host1 | 157.890 | 160.891 | 31 | 90 |
| switch1 | host2 | 157.890 | 160.891 | 31 | 32 |
| switch1 | mgmt | 157.890 | 160.891 | 27 | 20 |
| switch1 | peer-bond | 157.890 | 160.891 | 67 | 8 |
| switch2 | ether1 | 157.891 | 160.892 | 27 | 21 |
| switch2 | ether3 | 157.891 | 160.892 | 62 | 4 |
| switch2 | ether4 | 157.891 | 160.892 | 4 | 4 |
| switch2 | ether5 | 157.891 | 160.892 | 58 | 58 |
| switch2 | ether6 | 157.891 | 160.892 | 8 | 67 |
| switch2 | host1 | 157.891 | 160.892 | 62 | 4 |
| switch2 | host2 | 157.891 | 160.892 | 4 | 4 |
| switch2 | mgmt | 157.891 | 160.892 | 27 | 21 |
| switch2 | peer-bond | 157.891 | 160.892 | 8 | 67 |

## Switch log rules

| Scope | Switch | Rule | Verdict | Evidence |
| --- | --- | --- | --- | --- |
| Whole test | switch1 -1.44627 to 163.629 s, switch2 -1.40238 to 163.672 s | must\_not peer link down | fail | switch1, switch2 logged it<br>2026-12-09T06:14:00.626521+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:06.625202+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:12.625205+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:18.626182+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:24.626600+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:30.627275+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:36.627986+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:42.627972+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:48.628667+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:54.629531+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:15:00.629673+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:15:06.630551+00:00 switch1 bridge,warning "bridge" peer link down<br>2026-12-09T06:13:55.626833+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:01.626057+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:07.628288+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:13.626187+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:19.627079+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:25.627059+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:31.628097+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:37.629182+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:43.629238+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:49.629248+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:14:55.630229+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:15:01.630618+00:00 switch2 bridge,warning "bridge" peer link down<br>2026-12-09T06:15:07.631027+00:00 switch2 bridge,warning "bridge" peer link down |
| Whole test | switch1 -1.44627 to 163.629 s, switch2 -1.40238 to 163.672 s | must\_not heartbeat timeout | fail | switch1, switch2 logged it<br>2026-12-09T06:14:00.623517+00:00 switch1 bridge,warning MLAG: remote heartbeat timeout<br>2026-12-09T06:13:55.623892+00:00 switch2 bridge,warning MLAG: remote heartbeat timeout |

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.162 | test | peer-member-two-way-loss started in lab small-bonded-peer-link-production |
| -1.483 | state | lab state before the test, try 1: pass |
| -1.446 | switch1 log | script,info networka peer-member-two-way-loss start |
| -1.402 | switch2 log | script,info networka peer-member-two-way-loss start |
| -1.397 | switch log | marker 'networka peer-member-two-way-loss start' written on switch1, switch2 |
| -0.125 | state | check before the steps: pass |
| -0.125 | state | Both peers run RouterOS 7.26rc1. pass |
| -0.125 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| -0.125 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| -0.125 | state | Both peers use the LACP bond as their peer port. pass |
| -0.125 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| -0.125 | state | Both peer bond members forward on both peers. pass |
| -0.125 | state | watching MLAG state on switch1, switch2 |
| -0.124 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.123 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.063 | capture | started at host1:bond0 |
| -0.063 | capture | started at host2:bond0 |
| -0.063 | capture | started at mac-move-host:bond0 |
| -0.009 | host1-to-mac-move-host | started from host1:bond0 to mac-move-host:bond0 at 10.110.0.50 |
| -0.005 | mac-move-host-to-host1 | started from mac-move-host:bond0 to host1:bond0 at 10.110.0.11 |
| -0.002 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.110.0.12 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.988 | quiet window | clean |
| 3.989 | step | Both peer bond members forwarding |
| 7.989 | step | ether6 loses every frame, 0 to 10 s |
| 7.995 | fault | applying the rule for switch1:eth5 on switch1:eth5, switch2:eth5 |
| 8.003 | host1-to-mac-move-host | Diagnostic only: 372 pings recorded lost (configured interval 100 ms), observed outage bounds 80.536 to 80.744 s, late reply, request absent at destination |
| 8.003 | mac-move-host-to-host1 | Diagnostic only: 699 pings recorded lost (configured interval 100 ms), observed outage bounds 75.8559 to 81.1681 s, reply absent at source, request absent at destination |
| 8.007 | fault | read back the rule for switch1:eth5 |
| 15.113 | switch2 log | bridge,warning MLAG: remote heartbeat timeout |
| 15.116 | switch2 log | bridge,warning "bridge" peer link down |
| 15.878 | switch2 MLAG | mlag-state connecting, mlag-active-role — |
| 16.113 | switch2 log | bridge,info "bridge" peer link up |
| 18.167 | state | ether6 loses every frame, 0 to 10 s fail |
| 18.167 | step | ether6 loses every frame, 10 to 20 s |
| 20.112 | switch1 log | bridge,warning MLAG: remote heartbeat timeout |
| 20.115 | switch1 log | bridge,warning "bridge" peer link down |
| 20.878 | switch1 MLAG | mlag-state connecting, mlag-active-role — |
| 21.113 | switch1 log | bridge,info "bridge" peer link up |
| 21.115 | switch2 log | bridge,warning "bridge" peer link down |
| 22.114 | switch2 log | bridge,info "bridge" peer link up |
| 26.114 | switch1 log | bridge,warning "bridge" peer link down |
| 27.113 | switch1 log | bridge,info "bridge" peer link up |
| 27.117 | switch2 log | bridge,warning "bridge" peer link down |
| 28.115 | switch2 log | bridge,info "bridge" peer link up |
| 28.167 | step | ether6 loses every frame, 20 to 30 s |
| 32.114 | switch1 log | bridge,warning "bridge" peer link down |
| 33.114 | switch1 log | bridge,info "bridge" peer link up |
| 33.115 | switch2 log | bridge,warning "bridge" peer link down |
| 34.116 | switch2 log | bridge,info "bridge" peer link up |
| 38.115 | switch1 log | bridge,warning "bridge" peer link down |
| 38.167 | step | ether6 loses every frame, 30 to 40 s |
| 39.114 | switch1 log | bridge,info "bridge" peer link up |
| 39.116 | switch2 log | bridge,warning "bridge" peer link down |
| 40.116 | switch2 log | bridge,info "bridge" peer link up |
| 44.115 | switch1 log | bridge,warning "bridge" peer link down |
| 45.115 | switch1 log | bridge,info "bridge" peer link up |
| 45.116 | switch2 log | bridge,warning "bridge" peer link down |
| 46.116 | switch2 log | bridge,info "bridge" peer link up |
| 48.167 | step | ether6 loses every frame, 40 to 50 s |
| 50.116 | switch1 log | bridge,warning "bridge" peer link down |
| 51.116 | switch1 log | bridge,info "bridge" peer link up |
| 51.117 | switch2 log | bridge,warning "bridge" peer link down |
| 52.117 | switch2 log | bridge,info "bridge" peer link up |
| 56.117 | switch1 log | bridge,warning "bridge" peer link down |
| 57.116 | switch1 log | bridge,info "bridge" peer link up |
| 57.118 | switch2 log | bridge,warning "bridge" peer link down |
| 58.114 | switch2 log | bridge,info "bridge" peer link up |
| 58.167 | step | ether6 loses every frame, 50 to 60 s |
| 62.117 | switch1 log | bridge,warning "bridge" peer link down |
| 63.117 | switch1 log | bridge,info "bridge" peer link up |
| 63.118 | switch2 log | bridge,warning "bridge" peer link down |
| 64.118 | switch2 log | bridge,info "bridge" peer link up |
| 68.117 | switch1 log | bridge,warning "bridge" peer link down |
| 68.168 | step | ether6 loses every frame, 60 to 70 s |
| 69.117 | switch1 log | bridge,info "bridge" peer link up |
| 69.118 | switch2 log | bridge,warning "bridge" peer link down |
| 70.118 | switch2 log | bridge,info "bridge" peer link up |
| 74.118 | switch1 log | bridge,warning "bridge" peer link down |
| 75.118 | switch1 log | bridge,info "bridge" peer link up |
| 75.119 | switch2 log | bridge,warning "bridge" peer link down |
| 76.119 | switch2 log | bridge,info "bridge" peer link up |
| 78.168 | step | ether6 loses every frame, 70 to 80 s |
| 80.118 | switch1 log | bridge,warning "bridge" peer link down |
| 81.118 | switch1 log | bridge,info "bridge" peer link up |
| 81.119 | switch2 log | bridge,warning "bridge" peer link down |
| 82.119 | switch2 log | bridge,info "bridge" peer link up |
| 86.119 | switch1 log | bridge,warning "bridge" peer link down |
| 87.120 | switch2 log | bridge,warning "bridge" peer link down |
| 87.130 | switch1 log | bridge,info "bridge" peer link up |
| 88.120 | switch2 log | bridge,info "bridge" peer link up |
| 88.140 | switch2 log | bridge,info "bridge" peer connected |
| 88.140 | switch1 log | bridge,info "bridge" peer connected |
| 88.141 | switch2 log | bridge,info "bridge" peer becomes secondary 02:00:00:11:01:01 |
| 88.141 | switch1 log | bridge,info "bridge" peer becomes primary 02:00:00:11:01:01 |
| 88.168 | step | ether6 loses every frame, 80 to 90 s |
| 88.884 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| 88.885 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| 98.168 | step | ether6 loses every frame, 90 to 100 s |
| 108.169 | step | ether6 loses every frame, 100 to 110 s |
| 118.169 | step | ether6 loses every frame, 110 to 120 s |
| 128.505 | state | ether6 loses every frame, 110 to 120 s pass |
| 128.505 | step | ether6 loss cleared |
| 128.528 | fault | removed the rule for switch1:eth5, 1084 packets dropped |
| 128.951 | recovery | full lab state after clearing the rule is fail |
| 129.574 | recovery | full lab state after clearing the rule is fail |
| 130.199 | recovery | full lab state after clearing the rule is fail |
| 130.819 | recovery | full lab state after clearing the rule is fail |
| 131.439 | recovery | full lab state after clearing the rule is fail |
| 132.085 | recovery | full lab state after clearing the rule is fail |
| 132.714 | recovery | full lab state after clearing the rule is fail |
| 133.344 | recovery | full lab state after clearing the rule is fail |
| 133.980 | recovery | full lab state after clearing the rule is fail |
| 134.619 | recovery | full lab state after clearing the rule is fail |
| 135.259 | recovery | full lab state after clearing the rule is fail |
| 135.878 | recovery | full lab state after clearing the rule is fail |
| 136.489 | recovery | full lab state after clearing the rule is fail |
| 137.116 | recovery | full lab state after clearing the rule is fail |
| 137.735 | recovery | full lab state after clearing the rule is fail |
| 138.374 | recovery | full lab state after clearing the rule is fail |
| 139.000 | recovery | full lab state after clearing the rule is fail |
| 139.610 | recovery | full lab state after clearing the rule is fail |
| 140.237 | recovery | full lab state after clearing the rule is fail |
| 140.839 | recovery | full lab state after clearing the rule is fail |
| 141.469 | recovery | full lab state after clearing the rule is fail |
| 142.098 | recovery | full lab state after clearing the rule is fail |
| 142.712 | recovery | full lab state after clearing the rule is fail |
| 143.334 | recovery | full lab state after clearing the rule is fail |
| 143.950 | recovery | full lab state after clearing the rule is fail |
| 144.571 | recovery | full lab state after clearing the rule is fail |
| 145.196 | recovery | full lab state after clearing the rule is fail |
| 145.806 | recovery | full lab state after clearing the rule is fail |
| 146.414 | recovery | full lab state after clearing the rule is fail |
| 147.052 | recovery | full lab state after clearing the rule is fail |
| 147.672 | recovery | full lab state after clearing the rule is fail |
| 148.297 | recovery | full lab state after clearing the rule is fail |
| 148.897 | recovery | full lab state after clearing the rule is fail |
| 149.517 | recovery | full lab state after clearing the rule is fail |
| 150.136 | recovery | full lab state after clearing the rule is fail |
| 150.739 | recovery | full lab state after clearing the rule is fail |
| 151.359 | recovery | full lab state after clearing the rule is fail |
| 151.977 | recovery | full lab state after clearing the rule is fail |
| 152.577 | recovery | full lab state after clearing the rule is fail |
| 153.213 | recovery | full lab state after clearing the rule is pass |
| 158.214 | step | Peer bond recovery |
| 161.214 | state | MLAG-state sampling stopped |
| 161.214 | steps | last step ended |
| 163.081 | state | check after the steps: pass |
| 163.081 | state | Both peers run RouterOS 7.26rc1. pass |
| 163.081 | state | The primary and secondary peers are connected and run with spanning tree off. pass |
| 163.081 | state | Both cables of host1 and host2 are eligible in their LACP bonds. pass |
| 163.081 | state | Both peers use the LACP bond as their peer port. pass |
| 163.081 | state | The peer bond runs with lacp-rate=30secs, lacp-strict=no and min-links=0 on both peers. pass |
| 163.081 | state | Both peer bond members forward on both peers. pass |
| 163.081 | streams | measurement ended; captures wait for final replies |
| 163.597 | stopped | captures and streams stopped |
| 163.629 | switch1 log | script,info networka peer-member-two-way-loss end |
| 163.672 | switch2 log | script,info networka peer-member-two-way-loss end |
| 163.683 | switch log | marker 'networka peer-member-two-way-loss end' written on switch1, switch2 |
