# Draft: reply to EdPa in "ROS MLAG: use cases, known issues and fixes"

Draft only, not posted. Reply to [post #67](https://forum.mikrotik.com/t/274744/67) in [topic 274744](https://forum.mikrotik.com/t/274744).

Sources: Lab calibration runs of 8 December 2026 on GitHub-hosted x86 runners, Networka 2a21cae, one run per lab, version and setting. Small: 48095325817, 48095343730, 48095333968, 48097799789. Medium: 48095361732, 48095379644, 48095368898, 48095389935. Two-pair: 48095397677, 48095414782, 48095405635, 48095423907. The 7.26rc1 Small primary reboot with the default comes from release run 47918152609 ([report](../tests/releases/7.26rc1/small/switch-reboot/report.md)), which had no watches.

---

@EdPa thanks. We added what you asked for to our lab: `mlag-state` and `mlag-active-role` of every switch once a second, and each host's `/proc/net/bonding` (carrier, aggregator, partner system ID) plus per-cable packet counters once a second. Then we ran every reboot test on 7.26beta7 and 7.26rc1, each with `mlag-lacp-fallback=yes` and `=no`. Setup: containerlab, x86 CHR, Linux LACP hosts, `lacp-rate=1sec`, STP off, one 100 ms ping stream per direction. One run per setting.

**What is mlag-state during a peer reboot?**

- 7.26beta7: the surviving peer reports `connected` in every sample through the whole reboot, with both settings. It logs `peer disconnected` only 6–7 s after the reboot command.
- 7.26rc1: the survivor logs `peer rebooted` about 40 ms after the reboot command, reports `connecting` from the first sample (0.9 s), and `connected` again 15.9–16.9 s later, when the rebooted switch is back. Same with both settings.

**Do reboots cause link downs?**
No. In all 28 reboots no host cable lost carrier. The hosts drop the cable to the rebooting switch from the bond after the LACP timeout (about 3 s), and take it back when the switch answers LACP again.

**Does the stream cross the rebooted switch?**
Each host bond sends the stream on one cable in every run (fixed MAC and hash). In Small the hosts send on their cables to switch2, so a switch1 reboot hits a switch the stream does not use. In Two-pair host1 sits on pair B and sends on its cable to switch-b1.

**What does the reboot cost?** Longest gap, 100 ms ping:

| Lab, rebooted switch | 7.26beta7 yes | 7.26beta7 no | 7.26rc1 yes | 7.26rc1 no |
| --- | --- | --- | --- | --- |
| Small, primary (stream on the survivor) | — | 0 s | 13.7–13.9 s ¹ | 0 s |
| Small, secondary (stream on the survivor) | 0 s | — | 0 s | — |
| Medium, primary | 1.9 s | 3.1 s | 6.3 s | 6.2 s |
| Medium, secondary | 2.1 s | 2.8 s | 3.1 s | 2.9 s |
| Two-pair, primary of pair A | 8.2 s | 8.0 s | 7.9 s | 14.1 s |
| Two-pair, primary of pair B | 8.1 s | 8.0 s | 7.5 s | 14.2 s |
| Two-pair, secondary of pair A or B | 0 s | 0 s | 0 s | 0 s |

¹ Release run, no watches. "—": in that deploy switch1 took the other MLAG role.

What we read from it:

- On 7.26rc1 only a **primary** reboot costs more. A secondary reboot costs the same as on 7.26beta7.
- With `yes`, the host cables to the surviving secondary get a new partner system ID 0.9 s after the reboot command, and the old one back when the session returns. With `no` they keep the shared ID.
- `mlag-lacp-fallback=no` removes the outage in Small (0 s instead of 13.7–13.9 s). It does not help in Medium (6.2 s against 6.3 s) and makes Two-pair worse (14.1–14.2 s against 7.5–7.9 s). In Two-pair the 7.26beta7 primary reboot already cost 8 s with either setting.

**Hardware?** Not tested.

Configs and tests: [Small](https://github.com/narrowin/mikrotik-mlag-testsuite/tree/main/tests/small) · [Medium](https://github.com/narrowin/mikrotik-mlag-testsuite/tree/main/tests/medium) · [Two-pair](https://github.com/narrowin/mikrotik-mlag-testsuite/tree/main/tests/two-pair)
