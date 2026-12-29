# ERROR — backup-reboot

Reboot the VRRP backup and measure virtual MAC placement and traffic while the original VRRP primary is in service.

- The quiet window was not clean, so no cable was changed: virtual-address delivered 26 of at least 26 pings, 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, 0 duplicated

## Traffic

| Step | Stream | Limit | Total lost pings | Longest measured outage | Verdict |
| --- | --- | --- | --- | --- | --- |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | unmeasured | unmeasured | error |
| Steady traffic | host4:bond0 → host5:bond0 | 0 s | unmeasured | unmeasured | error |
| Steady traffic | host3:bond0 → 10.0.20.254 | 0 s | unmeasured | unmeasured | error |
| Reboot the VRRP backup | host4:bond0 → host5:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot the VRRP backup | host4:bond0 → host5:bond0 | 0 s | unmeasured | unmeasured | error |
| Reboot the VRRP backup | host3:bond0 → 10.0.20.254 | 0 s | unmeasured | unmeasured | error |
| After the backup rejoins | host4:bond0 → host5:bond0 | 0 s | unmeasured | unmeasured | error |
| After the backup rejoins | host4:bond0 → host5:bond0 | 0 s | unmeasured | unmeasured | error |
| After the backup rejoins | host3:bond0 → 10.0.20.254 | 0 s | unmeasured | unmeasured | error |
| Final observation | host4:bond0 → host5:bond0 | 0 s | unmeasured | unmeasured | error |
| Final observation | host4:bond0 → host5:bond0 | 0 s | unmeasured | unmeasured | error |
| Final observation | host3:bond0 → 10.0.20.254 | 0 s | unmeasured | unmeasured | error |

## Frame-rate check · peer-link-sync

**pass** · EtherType 0x88b5, at most 300 frames in any 10 s
- switch1:eth1 · 36 frames (18 from 52:54:00:81:36:01, 18 from 52:54:00:e4:fe:01), most in 10 s: 36, from -0.000242 s (before the quiet window), most in 1 s: 20 · pass.
- switch2:eth1 · 36 frames (18 from 52:54:00:81:36:01, 18 from 52:54:00:e4:fe:01), most in 10 s: 36, from -0.000231 s (before the quiet window), most in 1 s: 20 · pass.

## VRRP roles

Sampled vrrp-lan every 0.5 s.

- vrrp-primary · 9 samples, 0 unreachable, longest interval 0.500108 s.
- vrrp-backup · 9 samples, 0 unreachable, longest interval 0.500164 s.

## MLAG state

Diagnostic only, sampled every 0.5 s from the start of the streams. What happened lists each switch's first state and every change.

- switch1 · 9 samples, 0 unreachable, longest interval 0.500082 s.
- switch2 · 9 samples, 0 unreachable, longest interval 0.500121 s.

Per window, the tx and rx packets of each switch interface that counted any. A counter that went back, as after a reboot, counts from zero.

## Host bonds

Diagnostic only, sampled every 0.2 s from the start of the streams. What happened lists each member's first state and every change. Per window, the tx and rx packets of each member.

- host4 · 21 samples, 0 unreachable, longest interval 0.200095 s.
- host5 · 21 samples, 0 unreachable, longest interval 0.200274 s.

## Switch log rules

This test declares no switch log rules.

## What happened

Times are relative to the start of the quiet window or, if it never started, the first recorded event.

| Time (s) | Event | Detail |
| --- | --- | --- |
| -1.261 | test | backup-reboot started in lab small-rstp-vrrp |
| -0.640 | state | lab state before the test, try 1: pass |
| -0.604 | switch1 log | script,info networka backup-reboot start |
| -0.566 | switch2 log | script,info networka backup-reboot start |
| -0.534 | vrrp-backup log | script,info networka backup-reboot start |
| -0.496 | vrrp-primary log | script,info networka backup-reboot start |
| -0.489 | switch log | marker 'networka backup-reboot start' written on switch1, switch2, vrrp-backup, vrrp-primary |
| -0.234 | state | check before the steps: pass |
| -0.234 | state | All four CHRs run the selected RouterOS build. pass |
| -0.234 | state | Switch1 is the connected MLAG primary and switch2 the connected MLAG secondary. pass |
| -0.234 | state | Both MLAG peers run RSTP and report the MLAG pair as root. pass |
| -0.234 | state | Both peers use the selected fallback setting. pass |
| -0.234 | state | The two router bonds can collect and distribute on both members. pass |
| -0.234 | state | Both bond members of all three hosts can collect and distribute. pass |
| -0.234 | state | The primary owns the VRRP address and the backup is ready. pass |
| -0.234 | state | Both MLAG peers know the virtual MAC on the VRRP primary's bond. pass |
| -0.234 | state | watching MLAG state on switch1, switch2 |
| -0.234 | state | watching host bonds on host4, host5 |
| -0.234 | state | watching VRRP roles on vrrp-primary, vrrp-backup |
| -0.233 | switch1 MLAG | mlag-state connected, mlag-active-role primary |
| -0.233 | switch2 MLAG | mlag-state connected, mlag-active-role secondary |
| -0.233 | host4 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e4:fe:05 |
| -0.233 | host4 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e4:fe:05 |
| -0.233 | host5 eth1 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e4:fe:06 |
| -0.233 | host5 eth2 | carrier yes, aggregator 2, eligible yes, partner system 52:54:00:e4:fe:06 |
| -0.231 | vrrp-backup VRRP | backup (read ended at -0.185 s) |
| -0.230 | vrrp-primary VRRP | master (read ended at -0.198 s) |
| -0.111 | capture | started at host3:bond0 |
| -0.111 | capture | started at host4:bond0 |
| -0.111 | capture | started at host4:eth1 |
| -0.111 | capture | started at host4:eth2 |
| -0.111 | capture | started at host5:bond0 |
| -0.111 | capture | started at host5:eth1 |
| -0.111 | capture | started at host5:eth2 |
| -0.060 | capture | started at switch1:eth1 |
| -0.060 | capture | started at switch2:eth1 |
| -0.007 | host4-to-host5-via-switch1 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.004 | host4-to-host5-via-switch2 | started from host4:bond0 to host5:bond0 at 10.0.10.5 |
| -0.004 | virtual-address | started from host3:bond0 to 10.0.20.254 |
| 0.000 | quiet window | starts at the first reply of every stream |
| 3.909 | quiet window | not clean: virtual-address delivered 26 of at least 26 pings, 2 pings lost at one ping every 100 ms, traffic stopped for 0.105 to 0.312 s, 0 duplicated |
| 3.909 | state | MLAG-state sampling stopped |
| 3.909 | state | host-bond sampling stopped |
| 3.909 | state | VRRP sampling stopped |
| 3.910 | streams | measurement ended; captures wait for final replies |
| 4.436 | stopped | captures and streams stopped |
| 4.464 | switch1 log | script,info networka backup-reboot end |
| 4.495 | switch2 log | script,info networka backup-reboot end |
| 4.541 | vrrp-backup log | script,info networka backup-reboot end |
| 4.565 | vrrp-primary log | script,info networka backup-reboot end |
| 4.567 | switch log | marker 'networka backup-reboot end' written on switch1, switch2, vrrp-backup, vrrp-primary |
