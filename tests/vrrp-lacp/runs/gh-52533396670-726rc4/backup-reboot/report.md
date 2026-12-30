# ERROR — backup-reboot

Reboot the VRRP backup and measure virtual MAC placement and traffic across local LACP bonds.

- The quiet window was not clean, so no cable was changed: virtual-address delivered 26 of at least 26 pings, 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, 0 duplicated

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host3:bond0 → 10.0.20.254 | 0 s | unmeasured | unmeasured | error |
| Steady traffic | host3:bond0 → 10.0.20.101 | 0 s | unmeasured | unmeasured | error |
| Reboot the VRRP backup | host3:bond0 → 10.0.20.254 | 0 s | unmeasured | unmeasured | error |
| Reboot the VRRP backup | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | unmeasured | unmeasured | error |
| After the backup rejoins | host3:bond0 → 10.0.20.254 | 0 s | unmeasured | unmeasured | error |
| After the backup rejoins | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | unmeasured | unmeasured | error |
| Final observation | host3:bond0 → 10.0.20.254 | 0 s | unmeasured | unmeasured | error |
| Final observation | host3:bond0 → 10.0.20.101 (control primary-address) | 0 s | unmeasured | unmeasured | error |

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 9 samples, 0 unreachable, longest interval 0.5001 s.
- vrrp-backup · 9 samples, 0 unreachable, longest interval 0.500089 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.247 | test | backup-reboot started in lab vrrp-lacp |
| -0.695 | state | lab state before the test, try 1: pass |
| -0.659 | switch1 log | script,info networka backup-reboot start |
| -0.627 | vrrp-backup log | script,info networka backup-reboot start |
| -0.597 | vrrp-primary log | script,info networka backup-reboot start |
| -0.594 | switch log | marker 'networka backup-reboot start' written on switch1, vrrp-backup, vrrp-primary |
| -0.362 | state | check before the steps: pass |
| -0.362 | state | All three CHRs run the selected RouterOS build. pass |
| -0.362 | state | Switch1 is the RSTP root and has no MLAG peer port. pass |
| -0.362 | state | Both members of each LACP bond can collect and distribute. pass |
| -0.362 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.362 | state | Switch1 knows the virtual MAC on the VRRP primary's bond. pass |
| -0.362 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.362 | vrrp-primary VRRP | master (read ended at -0.319 s) |
| -0.361 | vrrp-backup VRRP | backup (read ended at -0.328 s) |
| -0.055 | capture | started at host3:bond0 |
| -0.003 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| -0.003 | primary-address | started from host3:bond0 to 10.0.20.101 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.717 | quiet window | not clean: virtual-address delivered 26 of at least 26 pings, 2 pings lost at one ping every 100 ms, traffic stopped for 0.104 to 0.312 s, 0 duplicated |
| 3.717 | state | VRRP sampling stopped |
| 3.718 | streams | measurement ended; captures wait for final replies |
| 4.245 | stopped | captures and streams stopped |
| 4.267 | switch1 log | script,info networka backup-reboot end |
| 4.308 | vrrp-backup log | script,info networka backup-reboot end |
| 4.333 | vrrp-primary log | script,info networka backup-reboot end |
| 4.338 | switch log | marker 'networka backup-reboot end' written on switch1, vrrp-backup, vrrp-primary |
