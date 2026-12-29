# ERROR — backup-member-loss

Take down and restore one of the VRRP backup's cables and measure virtual MAC placement and traffic across local LACP bonds.

- The quiet window was not clean, so no cable was changed: virtual-address delivered 27 of at least 26 pings, 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, 0 duplicated

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:bond0 → 10.0.20.254 | 0 s | unmeasured | unmeasured | error |
| Steady traffic | host3:bond0 → 10.0.20.101 | 0 s | unmeasured | unmeasured | error |
| Take down the backup's first cable | host3:bond0 → 10.0.20.254 | 0 s | unmeasured | unmeasured | error |
| Take down the backup's first cable | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | unmeasured | unmeasured | error |
| Restore the backup's first cable | host3:bond0 → 10.0.20.254 | 0 s | unmeasured | unmeasured | error |
| Restore the backup's first cable | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | unmeasured | unmeasured | error |
| After the cable returns | host3:bond0 → 10.0.20.254 | 0 s | unmeasured | unmeasured | error |
| After the cable returns | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | unmeasured | unmeasured | error |
| Final observation | host3:bond0 → 10.0.20.254 | 0 s | unmeasured | unmeasured | error |
| Final observation | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | unmeasured | unmeasured | error |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 8 samples, 0 unreachable, longest interval 0.500094 s.
- vrrp-backup · 8 samples, 0 unreachable, longest interval 0.500139 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.181 | test | backup-member-loss started in lab vrrp-lacp |
| -0.646 | state | lab state before the test, try 1: pass |
| -0.612 | switch1 log | script,info networka backup-member-loss start |
| -0.575 | vrrp-backup log | script,info networka backup-member-loss start |
| -0.531 | vrrp-primary log | script,info networka backup-member-loss start |
| -0.528 | switch log | marker 'networka backup-member-loss start' written on switch1, vrrp-backup, vrrp-primary |
| -0.267 | state | check before the steps: pass |
| -0.267 | state | All three CHRs run the selected RouterOS build. pass |
| -0.267 | state | Switch1 is the RSTP root and has no MLAG peer port. pass |
| -0.267 | state | Both members of each LACP bond can collect and distribute. pass |
| -0.267 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.267 | state | Switch1 knows the virtual MAC on the VRRP primary's bond. pass |
| -0.267 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.267 | vrrp-primary VRRP | master (read ended at -0.234 s) |
| -0.267 | vrrp-backup VRRP | backup (read ended at -0.224 s) |
| -0.105 | capture | started at host3:bond0 |
| -0.105 | capture | started at switch1:eth3 |
| -0.105 | capture | started at vrrp-backup:eth1 |
| -0.004 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| -0.003 | primary-address | started from host3:bond0 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.713 | quiet window | not clean: virtual-address delivered 27 of at least 26 pings, 1 ping lost at one ping every 100 ms, traffic stopped for 0 to 0.208 s, 0 duplicated |
| 3.713 | state | VRRP sampling stopped |
| 3.714 | streams | measurement ended; captures wait for final replies |
| 4.235 | stopped | captures and streams stopped |
| 4.255 | switch1 log | script,info networka backup-member-loss end |
| 4.295 | vrrp-backup log | script,info networka backup-member-loss end |
| 4.333 | vrrp-primary log | script,info networka backup-member-loss end |
| 4.343 | switch log | marker 'networka backup-member-loss end' written on switch1, vrrp-backup, vrrp-primary |
