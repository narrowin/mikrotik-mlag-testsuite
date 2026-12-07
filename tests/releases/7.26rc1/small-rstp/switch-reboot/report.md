# PASS — switch-reboot

Reboot switch1 in its current MLAG role while measuring both host streams. Verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Reboot switch1 | host1:bond0 → host2:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |
| Reboot switch1 | host2:bond0 → host3:bond0 | 4 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 166 s. The switch reported 19 s at +22.3603 s.
- Full lab state was pass at +23.8869 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.466 | test | switch-reboot started in lab small-mlag-rstp |
| -1.773 | state | lab state before the test, try 1: pass |
| -1.736 | switch1 log | script,info networka switch-reboot start |
| -1.704 | switch2 log | script,info networka switch-reboot start |
| -1.702 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.111 | state | check before the steps: pass |
| -0.111 | state | Both switches show MLAG connected. pass |
| -0.111 | state | Both switches run RSTP. pass |
| -0.111 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.111 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.111 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.058 | capture | started at host1:bond0 |
| -0.058 | capture | started at host2:bond0 |
| -0.058 | capture | started at host3:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.001 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.993 | quiet window | clean |
| 3.993 | step | Reboot switch1 |
| 4.071 | reboot | dispatching the reboot to switch1 |
| 4.111 | switch2 log | bridge,warning "bridge" peer rebooted |
| 4.112 | switch2 log | bridge,warning "bridge" peer link down |
| 4.113 | switch1 log | bridge,warning "bridge" peer disconnected |
| 4.114 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.114 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 4.114 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 4.114 | switch1 log | bridge,warning "bridge" peer link down |
| 4.115 | reboot | switch1 command returned: accepted |
| 20.295 | switch2 log | bridge,stp ether2:0  learning |
| 20.295 | switch2 log | bridge,stp ether2:0  forwarding |
| 20.299 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 21.348 | switch1 log | interface,info lo link up |
| 21.348 | switch1 log | interface,info mgmt link up |
| 21.348 | switch1 log | bridge,stp ether2:0  learning |
| 21.348 | switch1 log | bridge,stp ether2:0  forwarding |
| 21.348 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 21.348 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 21.348 | switch1 log | interface,info host1 link up |
| 21.348 | switch1 log | interface,info host2 link up |
| 21.348 | switch1 log | interface,info host3 link up |
| 21.348 | switch1 log | bridge,stp host1:0  becomes Designated |
| 21.348 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 21.348 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 21.348 | switch1 log | bridge,stp host1:0  learning |
| 21.348 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 21.348 | switch1 log | bridge,stp host1:0  forwarding |
| 21.348 | switch1 log | bridge,stp host2:0  becomes Designated |
| 21.348 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 21.348 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 21.348 | switch1 log | bridge,stp host2:0  learning |
| 21.348 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 21.348 | switch1 log | bridge,stp host2:0  forwarding |
| 21.348 | switch1 log | bridge,stp host3:0  becomes Designated |
| 21.348 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 21.348 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_LEARN |
| 21.348 | switch1 log | bridge,stp host3:0  learning |
| 21.348 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_FORWARD |
| 21.348 | switch1 log | bridge,stp host3:0  forwarding |
| 21.372 | switch1 log | script,error collector logging could not find the active management route |
| 22.489 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 22.970 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 27.958 | recovery | full lab state after reboot of switch1: pass |
| 32.958 | steps | last step ended |
| 35.079 | state | check after the steps: pass |
| 35.079 | state | Both switches show MLAG connected. pass |
| 35.079 | state | Both switches run RSTP. pass |
| 35.079 | state | Both MLAG peers are the RSTP root bridge. pass |
| 35.079 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 35.079 | state | Both cables of every host are eligible in its LACP bond. pass |
| 35.079 | streams | measurement ended; captures wait for final replies |
| 35.593 | stopped | captures and streams stopped |
| 35.626 | switch1 log | script,info networka switch-reboot end |
| 35.668 | switch2 log | script,info networka switch-reboot end |
| 35.669 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
