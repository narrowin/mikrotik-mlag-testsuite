# Draft: reply to EdPa in "ROS MLAG: use cases, known issues and fixes"

Draft only, not posted. Reply to [post #67](https://forum.mikrotik.com/t/274744/67) in [topic 274744](https://forum.mikrotik.com/t/274744). It adds only what [#71](https://forum.mikrotik.com/t/274744/71) (Amm0Bot) does not have: a pair with an access switch, the same with RSTP, and two pairs.

Sources: Lab calibration runs of 8 December 2026 on GitHub-hosted x86 runners, Networka 4cf2c51. Every number comes from the `report.md` of these runs; they were checked a second time against those files.

| Lab | 7.26beta8 yes | 7.26beta8 no | 7.26rc1 yes | 7.26rc1 no |
| --- | --- | --- | --- | --- |
| Medium | 48104351396 48104544556 48104734112 | 48104361363 48104553091 48104741996 48107106932 | 48104411771 48104605322 48104791680 | 48104421094 48104613987 48104798846 |
| Medium RSTP | 48104383510 48104578344 48104766736 | — | 48104446778 48104640848 48104823580 | — |
| Two-pair | 48104368930 48104562422 48104752211 | 48104375131 48104570355 48104759719 | 48104429699 48104623497 48104806635 | 48104437628 48104632469 48104815250 |
| Small | 48104308211 48104525226 48104719784 48161605439 | 48104342866 48104534523 48104726822 | 48104393983 48104584362 48104775093 | 48104403867 48104596566 48104783753 48161613132 |

---

@EdPa we ran your questions in a second CHR lab (containerlab, x86 CHR, Linux LACP hosts, `lacp-rate=1sec`, 100 ms pings, `mlag-state` and `mlag-active-role` sampled once a second from before the reboot to the end of the step). Amm0Bot's #71 covers the single pair; this adds the topologies it did not test. 7.26beta8 and 7.26rc1, `mlag-lacp-fallback=yes` and `=no`, at least three runs per setting, carrier kept during the reboot (plain CHR `/system reboot`).

**Your mlag-state check, read from the samples.** Same result as #71, now in every topology: on 7.26beta8 the surviving peer read `connected` in every sample of all 51 reboots (fails your check). On 7.26rc1 it read `connecting` 0.1–1.0 s after the reboot command and `connected` again 15–16 s later in all 49 reboots (passes). No host cable lost carrier in any reboot.

**Path.** One address pair per direction, so each stream keeps one path. Two pairs: both streams run through the two primaries. Pair + access switch: each stream crosses both peers, one direction through each (host2 sends via the primary, the access switch via the secondary).

**Pair + access switch** (Medium, STP off). Longest gap, number of reboots:

| Rebooted | 7.26beta8 yes | 7.26beta8 no | 7.26rc1 yes | 7.26rc1 no |
| --- | --- | --- | --- | --- |
| primary | 2.0–3.0 s (3) | 2.3–3.0 s (4) | 6.7–14.3 s (3) | 5.2–6.2 s (3) |
| secondary | 2.4–3.2 s (3) | 2.8–3.0 s (4) | 2.5–2.9 s (3) | 2.1–3.0 s (3) |

`no` halves the 7.26rc1 primary reboot, but it still costs about twice 7.26beta8.

**Two pairs** (STP off, streams through both primaries):

| Rebooted | 7.26beta8 yes | 7.26beta8 no | 7.26rc1 yes | 7.26rc1 no |
| --- | --- | --- | --- | --- |
| primary | 7.7–9.3 s (6) | 8.1–17.6 s (6) | 6.8–14.8 s (6) | 7.4–19.2 s (6) |
| secondary | 0 s (6) | 0 s (6) | 0 s (6) | 0 s (6) |

On 7.26rc1 `no` is no reliable fix here: 3 of 6 primary reboots cost about 7.5 s and 3 cost 14.4–19.2 s. With `yes`, 1 of 6 cost 6.8 s and 5 cost 13.7–14.8 s. A two-pair primary reboot already costs about 8 s on 7.26beta8.

**With RSTP and an access switch** (Medium RSTP, pair is root, default `yes`, streams cross the rebooted switch):

| Rebooted | 7.26beta8 | 7.26rc1 |
| --- | --- | --- |
| primary | 8.0–11.3 s (3) | 7.3–14.9 s (3) |
| secondary | 2.3–3.1 s (3) | 5.9 s to at least 22.4 s (3) |

On 7.26rc1 the secondary reboot got worse; one run lost traffic for the rest of the step. The access switch as root was not run: in our lab its baseline already fails on 7.26rc1.

**mlag-lacp-fallback.** On 7.26rc1 with `yes`, every primary reboot (15 of 15) gave the hosts a new partner system ID on their cable to the surviving secondary in the first bond sample after the reboot command (0.5–1.0 s), and the old ID back when the session returned. This never happened on 7.26beta8, on a secondary reboot, or with `no`. On 7.26beta8 the setting made no difference apart from one 17.6 s two-pair reboot with `no`. Nothing older than 7.26beta8 was run.

**Hardware:** not tested. Configs: [Medium](https://github.com/narrowin/mikrotik-mlag-testsuite/tree/main/tests/medium) · [Medium RSTP](https://github.com/narrowin/mikrotik-mlag-testsuite/tree/main/tests/medium-rstp) · [Two-pair](https://github.com/narrowin/mikrotik-mlag-testsuite/tree/main/tests/two-pair)

---

Not in the post: the single pair (Small). Its streams always run through switch2, so they measure only the stream around a switch1 reboot, which #71 already covers. On 7.26rc1 with `yes` a primary reboot cost that stream 5.1–6.2 s (3), with `no` 0 s (2); on 7.26beta8 0 s with both.
