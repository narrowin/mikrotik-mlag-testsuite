# Draft: reply to EdPa in "ROS MLAG: use cases, known issues and fixes"

Draft only, not posted. Reply to [post #67](https://forum.mikrotik.com/t/274744/67) in [topic 274744](https://forum.mikrotik.com/t/274744). It gives only what the thread did not have by post #79: two pairs with `mlag-lacp-fallback=no`, and 7.26beta8 against 7.26rc1 with RSTP and an access switch.

Sources: the Lab calibration runs of 8 December 2026 listed in the [Two-pair](../tests/two-pair/README.md#routeros-726beta8-and-726rc1-reboots) and [Medium RSTP](../tests/medium-rstp/README.md#routeros-726beta8-and-726rc1-reboots) READMEs. Traffic lost per reboot is the lost pings of each reboot's `report.md` at one ping every 100 ms, rounded to whole seconds.

---

@EdPa two more CHR lab results for your questions in #67.

**Problem.** On 7.26rc1 a primary reboot costs far more than on 7.26beta8, and `mlag-lacp-fallback=no` is the suggested fix. So far that was only tested with one pair and STP off.

**What we tested and why.** The two setups nobody has posted yet: two MLAG pairs joined together with `mlag-lacp-fallback=no`, and one pair with an access switch running RSTP on both versions (your question 5). We rebooted a switch with `/system reboot` on 7.26beta8 and 7.26rc1 while pings ran through it every 100 ms, and counted the traffic lost per reboot. All bonds use `lacp-rate=1sec`.

**Results.**

Two pairs, traffic lost per primary reboot (6 reboots per cell):

| | 7.26beta8 | 7.26rc1 |
| --- | --- | --- |
| `mlag-lacp-fallback=yes` | 7–9 s | 13–17 s |
| `mlag-lacp-fallback=no` | 8 s, once 17 s | 13–18 s |

With two pairs, `no` does not fix the rc1 primary reboot. It loses 13–18 s with either setting, against 7–9 s on beta8.

Access switch with RSTP, pair as root, default `yes`, traffic lost per reboot (3 reboots per cell):

| | 7.26beta8 | 7.26rc1 |
| --- | --- | --- |
| Primary reboot | 10–13 s | 8–15 s |
| Secondary reboot | 2–3 s | 6 s, 6 s and more than 27 s |

With RSTP, rc1 makes the secondary reboot worse. In one run traffic stopped again when the secondary rejoined and was still down when the test ended.

**Proof.** Every run with its report: [two pairs](https://github.com/narrowin/mikrotik-mlag-testsuite/blob/main/tests/two-pair/README.md#routeros-726beta8-and-726rc1-reboots) · [access switch with RSTP](https://github.com/narrowin/mikrotik-mlag-testsuite/blob/main/tests/medium-rstp/README.md#routeros-726beta8-and-726rc1-reboots). CHR lab only, not hardware.
