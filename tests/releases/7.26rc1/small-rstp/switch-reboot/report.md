# FAIL — switch-reboot

Reboot switch1 in its current MLAG role while measuring both host streams. Verify that RouterOS restarted, then wait for MLAG and all host bonds to recover.

- Step Reboot switch1 is fail.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Reboot switch1 | host1:bond0 → host2:bond0 | 4 s | 138 at one ping every 100 ms | 13.96 to 14.168 s | fail |
| Reboot switch1 | host2:bond0 → host3:bond0 | 4 s | 40 at one ping every 100 ms | at least 4.02539 s | fail |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Reboot of switch1

Reboot switch1 · pass

- Uptime before dispatch was 166 s. The switch reported 9 s at +12.3018 s.
- Full lab state was pass at +20.2794 s, against a 60 s limit.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.403 | test | switch-reboot started in lab small-mlag-rstp |
| -1.708 | state | lab state before the test, try 1: pass |
| -1.674 | switch1 log | script,info networka switch-reboot start |
| -1.626 | switch2 log | script,info networka switch-reboot start |
| -1.622 | switch log | marker 'networka switch-reboot start' written on switch1, switch2 |
| -0.113 | state | check before the steps: pass |
| -0.113 | state | Both switches show MLAG connected. pass |
| -0.113 | state | Both switches run RSTP. pass |
| -0.113 | state | Both MLAG peers are the RSTP root bridge. pass |
| -0.113 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| -0.113 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.059 | capture | started at host1:bond0 |
| -0.059 | capture | started at host2:bond0 |
| -0.059 | capture | started at host3:bond0 |
| -0.005 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.002 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.948 | quiet window | clean |
| 3.948 | step | Reboot switch1 |
| 4.013 | reboot | dispatching the reboot to switch1 |
| 4.055 | switch2 log | bridge,warning "bridge" peer rebooted |
| 4.055 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 4.055 | switch2 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 4.055 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 4.055 | switch2 log | bridge,warning "bridge" peer link down |
| 4.056 | reboot | switch1 command returned: accepted |
| 4.056 | switch1 log | bridge,warning "bridge" peer disconnected |
| 4.057 | switch1 log | bridge,warning "bridge" peer link down |
| 4.164 | host2-to-host3 | 40 pings lost at one ping every 100 ms, traffic stopped for 4.025 to 15.544 s, request absent at destination |
| 4.260 | host1-to-host2 | 137 pings lost at one ping every 100 ms, traffic stopped for 13.96 to 14.168 s, request absent at destination |
| 10.561 | switch1 log | bridge,stp host1:0  becomes Designated |
| 10.561 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 10.561 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 10.561 | switch1 log | bridge,stp host1:0  learning |
| 10.561 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 10.561 | switch1 log | bridge,stp host1:0  forwarding |
| 10.561 | switch1 log | bridge,stp host2:0  becomes Designated |
| 10.561 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 10.561 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 10.561 | switch1 log | bridge,stp host2:0  learning |
| 10.561 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 10.561 | switch1 log | bridge,stp host2:0  forwarding |
| 10.561 | switch1 log | bridge,stp host3:0  becomes Designated |
| 10.561 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 10.561 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_LEARN |
| 10.561 | switch1 log | bridge,stp host3:0  learning |
| 10.561 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_FORWARD |
| 10.561 | switch1 log | bridge,stp host3:0  forwarding |
| 10.561 | switch1 log | interface,info lo link up |
| 10.561 | switch1 log | interface,info mgmt link up |
| 10.561 | switch1 log | interface,info host1 link up |
| 10.561 | switch1 log | interface,info host2 link up |
| 10.561 | switch1 log | interface,info host3 link up |
| 15.286 | switch1 log | bridge,warning "bridge" peer link down |
| 17.778 | recovery | full lab state after reboot of switch1: fail |
| 19.057 | switch2 log | bridge,stp ether2:0  learning |
| 19.057 | switch1 log | bridge,stp ether2:0  learning |
| 19.057 | switch1 log | bridge,stp ether2:0  forwarding |
| 19.057 | switch2 log | bridge,stp ether2:0  forwarding |
| 19.057 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.057 | switch2 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 19.057 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 19.057 | switch2 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 19.057 | switch2 log | bridge,stp,debug ether2:0  TCHANGE start |
| 19.059 | switch2 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 19.059 | switch2 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.061 | switch1 log | interface,info host1 link down |
| 19.061 | switch2 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 19.062 | switch1 log | interface,info host1 link up |
| 19.066 | switch1 log | interface,info host2 link down |
| 19.066 | switch1 log | interface,info host2 link up |
| 19.069 | switch1 log | interface,info host3 link down |
| 19.070 | switch1 log | bridge,stp,debug ether2:0  TCHANGE start |
| 19.072 | switch1 log | interface,info host3 link up |
| 19.072 | switch1 log | bridge,stp,debug ether2:0  role transition DESIGNATED\_AGREE |
| 19.074 | switch1 log | bridge,stp host1:0  becomes Designated |
| 19.075 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_SYNCED |
| 19.075 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_LEARN |
| 19.075 | switch1 log | bridge,stp host1:0  learning |
| 19.075 | switch1 log | bridge,stp,debug host1:0  role transition DESIGNATED\_FORWARD |
| 19.075 | switch1 log | bridge,stp host1:0  forwarding |
| 19.077 | switch1 log | bridge,stp host2:0  becomes Designated |
| 19.077 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_SYNCED |
| 19.077 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_LEARN |
| 19.078 | switch1 log | bridge,stp host2:0  learning |
| 19.078 | switch1 log | bridge,stp,debug host2:0  role transition DESIGNATED\_FORWARD |
| 19.078 | switch1 log | bridge,stp host2:0  forwarding |
| 19.082 | switch1 log | bridge,stp host3:0  becomes Designated |
| 19.083 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_SYNCED |
| 19.083 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_LEARN |
| 19.083 | switch1 log | bridge,stp host3:0  learning |
| 19.083 | switch1 log | bridge,stp,debug host3:0  role transition DESIGNATED\_FORWARD |
| 19.083 | switch1 log | bridge,stp host3:0  forwarding |
| 19.260 | host1-to-host2 | 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, request absent at destination |
| 21.475 | switch1 log | bridge,stp,debug ether2:0  TCHANGE over |
| 21.746 | switch2 log | bridge,stp,debug ether2:0  TCHANGE over |
| 24.292 | recovery | full lab state after reboot of switch1: pass |
| 29.293 | steps | last step ended |
| 31.407 | state | check after the steps: pass |
| 31.407 | state | Both switches show MLAG connected. pass |
| 31.407 | state | Both switches run RSTP. pass |
| 31.407 | state | Both MLAG peers are the RSTP root bridge. pass |
| 31.407 | state | Every bridge port of both peers forwards, and the host ports are edge ports. pass |
| 31.407 | state | Both cables of every host are eligible in its LACP bond. pass |
| 31.407 | streams | measurement ended; captures wait for final replies |
| 31.920 | stopped | captures and streams stopped |
| 31.947 | switch1 log | script,info networka switch-reboot end |
| 31.984 | switch2 log | script,info networka switch-reboot end |
| 31.985 | switch log | marker 'networka switch-reboot end' written on switch1, switch2 |
