# Small MLAG lab with one MAC on two MLAG bonds

This is the [Small lab](../small/README.md) with a second interface on host2 that has host1's MAC, `02:00:00:00:00:01`, so both switches see that MAC on two MLAG bonds at once.
The lab exists to show that the frame-rate check finds an MLAG sync storm: with the shared MAC the two switches exchange thousands of sync frames (EtherType `0x88B5`) over the peer link in 10 s, where the Small lab exchanges about 50.
It has two tests, and FAIL is the verdict of a storm in both:

- [duplicate-burst](tests/duplicate-burst.yaml): host2 sends 96 frames from host1's MAC within about 1 s and then none. It asks whether a short duplicate is enough and whether the storm ends.
- [shared-mac](tests/shared-mac.yaml): host1 and host2 both send from the MAC for the whole test. FAIL is its correct verdict.

The lab has its own name, `small-shared-mac`, and management subnet, `172.30.104.0/24`, so it can run next to the Small lab.

The folder holds only what differs: [topology.clab.yml](lab/topology.clab.yml), which sets `SHARED_MAC: "yes"` for the shared host setup, and [lab.yaml](lab/lab.yaml), which sends pings from both holders of the MAC to host3 and counts the sync frames at the peer port of both switches under `frame_rate`. [duplicate-burst-lab.yaml](lab/duplicate-burst-lab.yaml) is the same without host2's pings.
The startup config, host setup and inventory are the Small lab's files in [tests/small/lab](../small/lab).
With `SHARED_MAC: "yes"` the host setup leaves out the Small lab's `via-switch1` interface. host2's second interface sends only what a test sends from it: it has no IPv6, and host2 and host3 hold each other's MAC as fixed neighbour entries.
Both streams of `shared-mac` use the `eth1` cables to switch1, and the `eth2` cables carry no stream, because the test counts the sync frames of one shared MAC.

## The short duplicate

`duplicate-burst` uses Networka's [distribution check](https://narrowin.github.io/networka/lab-tests/#distribution-check) as the sender, because it sends a fixed number of datagrams and stops: 12 flows in eight rounds, one datagram every 10 ms.
Its report proves that all 96 left on one cable of host2's bond and reached host3 once.
Only host1 pings host3 after that, for 160 s, the last 30 s as a step of their own. The packet counters of the peer port in that step show whether a storm still runs.
Its name puts it before `shared-mac` when a run takes every test of the lab, because a storm can last into the next test.

## The limits

The frame-rate check allows at most 300 sync frames in any 10 s at a peer port.
On 26 December 2026 the highest window in 220 saved captures of labs without a storm held 128 frames, and the lowest window of a sync storm held 2,224.

In `duplicate-burst`, host1 may lose pings for up to 5 s while host2 sends, because host3's replies follow the MAC to host2. After that no ping may be lost: the MAC has one sender again and no cable changes.

## Local runs

### duplicate-burst on RouterOS 7.25.3

Five runs on 27 December 2026 in the OrbStack VM, each on a fresh deployment, with image `mikrotik/chr:7.25.3@sha256:323d433d275d07993accc319e3fd66eda1143218d761c481cd5d8585d9e31082`, spanning tree off and Networka 0.10.0 (commit `f8b90985dd00`). Every replay gave the exit code of its run.
The storm came in the 4 local runs in which host2 sent from host1's MAC, and not in the one run on a GitHub-hosted runner of the same day.

| Run | Verdict | Most sync frames in 10 s | host1's lost pings: while host2 sends and 10 s after, then to the end | Packets sent and received by switch1's peer port in the last step | `heartbeat timeout` in the switch log |
| --- | --- | --- | --- | --- | --- |
| [1](runs/live-20261227-7253-r1/duplicate-burst/report.md) | ERROR | 50 | 0, 0 | not measured | no |
| [2](runs/live-20261227-7253-r2/duplicate-burst/report.md) | FAIL | 10,799 | 1, 13 | not measured | yes |
| [3](runs/live-20261227-7253-r3/duplicate-burst/report.md) | FAIL | 7,295 | 0, 29 and 13 | 2,233 and 2,057 in 35 s | yes |
| [4](runs/live-20261227-7253-r4/duplicate-burst/report.md) | FAIL | 4,607 | 7, 18 and 8 | 1,152 and 1,149 in 30 s | yes |
| [5](runs/live-20261227-7253-r5/duplicate-burst/report.md) | FAIL | 4,160 | 6, 29 and 2 | 4,640 and 4,898 in 30 s | no |
| [GitHub](runs/gh-52069894656-7253/duplicate-burst/report.md) | PASS | 120 | 0, 0 and 0 | 75 and 75 in 30 s | no |

- **Run 1** did not test the duplicate: the datagrams left from host2's own MAC. The host setup then got a route for the address of the second interface.
- **Run 2** ran the test before it had the port counters and the last step.
- **The storm did not end** in runs 3 to 5: it still ran 130 to 160 s after host2's last frame. Without a storm, in the [GitHub run](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52069894656), switch1's peer port sent and received 75 packets each in the same step.
- **Not covered:** RSTP, other releases, other lengths of the duplicate, and switch hardware. Other labs ran in the same VM. In these runs the lab did not fix which switch is MLAG primary. Since lab commit `5cf5db61` it is switch1, and `duplicate-burst` has not run with that yet.

### shared-mac on RouterOS 7.25.3

One run on 27 December 2026 with the same image checked the changed host setup: [FAIL](runs/live-20261227-7253-r6/shared-mac/report.md), 5,175 sync frames in 10 s. Its quiet window was clean, so the 30 s step ran, unlike in the runs below.

### shared-mac on RouterOS 7.26rc4

Run on 26 December 2026 in the OrbStack VM with RouterOS 7.26rc4, image `mikrotik/chr:7.26rc4@sha256:22a9e62ca5c48de917b4a04aea64877d5c46ad245ecd692c5dc3aebcf34b1436`, and Networka from the local branch `frame-rate-check` (commit `a7dacc1`), three runs on one deployment. Every replay produced byte-identical `result.json` and `report.md`. The evidence stays in `test-results/plsup/runs/`.

| Run | Verdict | Sync frames at switch1 | at switch2 |
| --- | --- | --- | --- |
| 1 | FAIL | 5,628 | 5,629 |
| 2 | FAIL | 2,225 | 2,224 |
| 3 | FAIL | 2,625 | 2,625 |

The storm runs from the moment the lab starts, so pings are already lost in the quiet window and every run stops there, before the step. The captures therefore cover about 5 s, not the 30 s of the step, and the 5 s outage limit of the step is never measured. The frame-rate check judges the frames captured up to the stop and gives the verdict.
Every capture ended with 0 frames dropped by the kernel.

## Commands

Start, run, replay and remove the lab as in [Run a lab](../../docs/tests/README.md#run-a-lab), with these values.

```sh
LAB=tests/small-shared-mac NAME=small-shared-mac CONFIG=tests/small/lab/devices.yml TEST=duplicate-burst
```

What the storm means and how the other labs watch for it: [One MAC on two MLAG bonds](../../docs/findings/one-mac-on-two-mlag-bonds.md).
