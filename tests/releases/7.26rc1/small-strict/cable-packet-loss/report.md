# PASS — cable-packet-loss

Check failover when every frame leaving host1 on its cable to switch2 is lost. The link keeps carrier and frames in the reverse direction are left unfiltered.

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| One-way cable loss | host1:bond0 → host2:bond0 | 4 s | 28 at one ping every 100 ms | 2.80801 to 3.01599 s | pass |
| One-way cable loss | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |
| Cable loss cleared | host1:bond0 → host2:bond0 | 4 s | 4 at one ping every 100 ms | 0.312012 to 0.520989 s | pass |
| Cable loss cleared | host2:bond0 → host3:bond0 | 0 s | 0 at one ping every 100 ms | 0 s | pass |

**quiet window** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

**after the steps** · pass

- host1:bond0 → host2:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates
- host2:bond0 → host3:bond0 · 0 pings lost at one ping every 100 ms, traffic stopped for 0 s · 0 duplicates

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -2.143 | test | cable-packet-loss started in lab small-strict |
| -1.577 | state | lab state before the test, try 1: pass |
| -1.550 | switch1 log | script,info networka cable-packet-loss start |
| -1.506 | switch2 log | script,info networka cable-packet-loss start |
| -1.501 | switch log | marker 'networka cable-packet-loss start' written on switch1, switch2 |
| -0.108 | state | check before the steps: pass |
| -0.108 | state | Both switches show MLAG connected. pass |
| -0.108 | state | Both switches run with spanning tree off. pass |
| -0.108 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| -0.108 | state | Both cables of every host are eligible in its LACP bond. pass |
| -0.056 | capture | started at host1:bond0 |
| -0.056 | capture | started at host2:bond0 |
| -0.056 | capture | started at host3:bond0 |
| -0.004 | host1-to-host2 | started from host1:bond0 to host2:bond0 at 10.0.10.2 |
| -0.001 | host2-to-host3 | started from host2:bond0 to host3:bond0 at 10.0.10.3 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.890 | quiet window | clean |
| 3.890 | step | One-way cable loss |
| 3.892 | fault | applying the rule for host1:eth2 on host1:eth2 |
| 3.896 | fault | read back the rule for host1:eth2 |
| 3.951 | host1-to-host2 | 28 pings lost at one ping every 100 ms, traffic stopped for 2.808 to 3.016 s, request absent at destination |
| 6.519 | switch2 log | interface,info host1 link down |
| 28.896 | step | Cable loss cleared |
| 28.903 | fault | removed the rule for host1:eth2, 46 packets dropped |
| 42.819 | switch2 log | interface,info host1 link up |
| 42.847 | host1-to-host2 | 4 pings lost at one ping every 100 ms, traffic stopped for 0.312 to 0.521 s, reply absent at source |
| 43.584 | recovery | full lab state after clearing the rule is pass |
| 48.584 | steps | last step ended |
| 50.542 | state | check after the steps: pass |
| 50.542 | state | Both switches show MLAG connected. pass |
| 50.542 | state | Both switches run with spanning tree off. pass |
| 50.542 | state | Every host bond runs with lacp-strict=yes and min-links=1 on both switches. pass |
| 50.542 | state | Both cables of every host are eligible in its LACP bond. pass |
| 50.542 | streams | measurement ended; captures wait for final replies |
| 51.057 | stopped | captures and streams stopped |
| 51.091 | switch1 log | script,info networka cable-packet-loss end |
| 51.138 | switch2 log | script,info networka cable-packet-loss end |
| 51.143 | switch log | marker 'networka cable-packet-loss end' written on switch1, switch2 |
