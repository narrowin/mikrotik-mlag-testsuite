# Small MLAG lab with one MAC on two MLAG bonds

This is the [Small lab](../small/README.md) with a second interface on host2 that has host1's MAC, `02:00:00:00:00:01`, so both switches see that MAC on two MLAG bonds at once.
The lab exists to show that the frame-rate check finds an MLAG sync storm: with the shared MAC the two switches exchange thousands of sync frames (EtherType `0x88B5`) over the peer link in 10 s, where the Small lab exchanges about 50.

Six tests vary the duration and ingress of a duplicate MAC. Two controls retain the original wiring.

- [duplicate-burst](tests/duplicate-burst.yaml): host2 sends 96 frames from host1's MAC within about 1 s and then none. It asks whether a short duplicate is enough and whether the storm ends.
- [shared-mac](tests/shared-mac.yaml): host1 and host2 both send from the MAC for the whole test.

One PASS does not prove a fix, because the storm does not start in every run of either test.

The lab has its own name, `small-shared-mac`, and management subnet, `172.30.104.0/24`, so it can run next to the Small lab.

The [topology](lab/topology.clab.yml) sets `SHARED_MAC: "yes"`. The [continuous test](lab/lab.yaml) sends pings from both holders of the MAC to host3 and counts the sync frames at both ends of the peer link. The [burst tests](lab/duplicate-burst-lab.yaml) omit host2's pings.

The startup config, host setup and inventory are the Small lab's files in [tests/small/lab](../small/lab).
With `SHARED_MAC: "yes"` the host setup leaves out the Small lab's `via-switch1` interface. host2's second interface sends only what a test sends from it: it has no IPv6, and host2 and host3 hold each other's MAC as fixed neighbour entries.
Both streams of `shared-mac` use the `eth1` cables to switch1, and the `eth2` cables carry no stream, because the test counts the sync frames of one shared MAC.

The [29 December 2026 calibration on RouterOS 7.26rc4 with Networka 0.10.1](../../docs/tests/2026-12-29-mlag-calibration.md#duplicate-mac-bursts) compares the six burst tests and both controls.

## The short duplicate

`duplicate-burst` uses Networka's [distribution check](https://narrowin.github.io/networka/lab-tests/#distribution-check) as the sender, because it sends a fixed number of datagrams and stops: 12 flows in eight rounds, one datagram every 10 ms.
Its report proves that all 96 left on one cable of host2's bond and reached host3 once.
Only host1 pings host3 after that, for 160 s, the last 30 s as a step of their own. The packet counters of the peer port in that step show whether a storm still runs.

GitHub deploys a fresh lab for each test so a previous storm cannot affect the next observation.

## Burst duration and ingress

The six `duplicate-burst-*` tests start with a 10 s baseline. Host1 keeps pinging host3 while host2 sends 96 datagrams in about 1 s or 1,400 in about 14 s. The [wiring selector](lab/with-members.sh) changes which switch receives the frames on each host's `eth1`. Switch1 remains the MLAG primary.

| Host1 and host2 ingress | About 1 s | About 14 s |
| --- | --- | --- |
| Both on the primary | [Short](tests/duplicate-burst-primary-short.yaml) | [Long](tests/duplicate-burst-primary-long.yaml) |
| Both on the secondary | [Short](tests/duplicate-burst-secondary-short.yaml) | [Long](tests/duplicate-burst-secondary-long.yaml) |
| Host1 on the primary and host2 on the secondary | [Short](tests/duplicate-burst-split-short.yaml) | [Long](tests/duplicate-burst-split-long.yaml) |

Check host1's baseline path and host2's per-port totals before comparing runs. The distribution check requires every datagram to arrive once and only one switch port to carry the burst. Verify that the port with all the datagrams belongs to the intended peer. The peak counts only sync frames. The last 30 s of peer port counters include all packets and serve as a separate sign of continued activity.

## The limits

The frame-rate check allows at most 300 sync frames in any second at a peer port. The labs without a shared MAC allow 300 in any 10 s.
That limit is too strict here, because two senders that take turns with one MAC make the MLAG peers exchange about 80 sync frames a second without a storm. The [run of `shared-mac` on 7.25.3 of 26 December 2026](../releases/7.26rc4-rerun-20261226/7.25.3/small-shared-mac/shared-mac/report.md) held 784 in 10 s that way, at most 84 in any second, and lost no ping.
In the reports saved in this repository on 29 December 2026, the 15 runs with a storm held 571 to 4,247 sync frames in their busiest second, and all other runs at most 110.
The runs below were judged with 300 in any 10 s, and the new limit gives each of their frame-rate checks the same verdict.

All burst tests allow a 5 s outage during the burst step, which includes the next 10 s. The shared MAC can direct host3's replies to host2. The baseline and the remaining 150 s allow no lost ping. Check the frame count separately because an outage alone can fail a long burst.

## Runs

### duplicate-burst on RouterOS 7.25.3 and 7.26rc4

Six runs in the OrbStack VM and seven on GitHub-hosted runners, all on 27 December 2026, each on a fresh deployment, with spanning tree off and Networka 0.10.0 (commit `f8b90985dd00`).
The images are `mikrotik/chr:7.25.3@sha256:323d433d275d07993accc319e3fd66eda1143218d761c481cd5d8585d9e31082` and `mikrotik/chr:7.26rc4@sha256:22a9e62ca5c48de917b4a04aea64877d5c46ad245ecd692c5dc3aebcf34b1436`. Every replay gave the exit code of its run.
Without the ERROR run, the storm came in 7 of 9 runs on 7.25.3 and in 1 of 3 on 7.26rc4: in all 5 local runs, and in 3 of 7 on GitHub.

| Run | RouterOS | switch1's MLAG role | Verdict | Most sync frames in 10 s | host1's lost pings: while host2 sends and 10 s after, then to the end | Packets sent and received by switch1's peer port in the last step | `heartbeat timeout` in the switch log |
| --- | --- | --- | --- | --- | --- | --- | --- |
| [local 1](runs/live-20261227-7253-r1/duplicate-burst/report.md) | 7.25.3 | not measured | ERROR | 50 | 0, 0 | not measured | no |
| [local 2](runs/live-20261227-7253-r2/duplicate-burst/report.md) | 7.25.3 | not measured | FAIL | 10,799 | 1, 13 | not measured | yes |
| [local 3](runs/live-20261227-7253-r3/duplicate-burst/report.md) | 7.25.3 | primary | FAIL | 7,295 | 0, 29 and 13 | 2,233 and 2,057 in 35 s | yes |
| [local 4](runs/live-20261227-7253-r4/duplicate-burst/report.md) | 7.25.3 | secondary | FAIL | 4,607 | 7, 18 and 8 | 1,152 and 1,149 in 30 s | yes |
| [local 5](runs/live-20261227-7253-r5/duplicate-burst/report.md) | 7.25.3 | primary | FAIL | 4,160 | 6, 29 and 2 | 4,640 and 4,898 in 30 s | no |
| [GitHub 52069894656](runs/gh-52069894656-7253/duplicate-burst/report.md) | 7.25.3 | secondary | PASS | 120 | 0, 0 and 0 | 75 and 75 in 30 s | no |
| [local 7](runs/live-20261227-7253-r7/duplicate-burst/report.md) | 7.25.3 | primary, fixed | FAIL | 7,584 | 0, 2 and 6 | 1,543 and 1,431 in 30 s | yes |
| [GitHub 52082182336](runs/gh-52082182336-7253/duplicate-burst/report.md) | 7.25.3 | primary, fixed | FAIL | 13,809 | 1, 12 and 3 | 10,567 and 11,343 in 30 s | no |
| [GitHub 52082199425](runs/gh-52082199425-7253/duplicate-burst/report.md) | 7.25.3 | primary, fixed | FAIL | 13,059 | 1, 13 and 2 | 8,319 and 9,977 in 30 s | no |
| [GitHub 52082216628](runs/gh-52082216628-7253/duplicate-burst/report.md) | 7.25.3 | primary, fixed | PASS | 122 | 0, 0 and 0 | 69 and 69 in 30 s | no |
| [GitHub 52082191166](runs/gh-52082191166-726rc4/duplicate-burst/report.md) | 7.26rc4 | primary, fixed | PASS | 128 | 0, 0 and 0 | 74 and 74 in 30 s | no |
| [GitHub 52082207800](runs/gh-52082207800-726rc4/duplicate-burst/report.md) | 7.26rc4 | primary, fixed | FAIL | 14,457 | 0, 5 and 0 | 70 and 70 in 30 s | yes |
| [GitHub 52082226388](runs/gh-52082226388-726rc4/duplicate-burst/report.md) | 7.26rc4 | primary, fixed | PASS | 124 | 0, 0 and 0 | 69 and 68 in 30 s | no |

- **Local 1** did not test the duplicate: the datagrams left from host2's own MAC. The host setup then got a route for the address of the second interface.
- **Local 2** ran the test before it had the port counters and the last step.
- **MLAG role:** the first six runs used the lab before commit `5cf5db61`, which did not fix the role. Since then switch1 is MLAG primary in every deploy.
- **End of the storm:** six of the seven storms with port counters still ran in the last step, 130 to 160 s after host2's last frame. The storm of GitHub 52082207800 had ended by then: about 52 s after the duplicate both switches logged `peer link down`, and no ping was lost after that. The report does not show what ended it.
- **Not covered:** RSTP, other releases, other lengths of the duplicate, and switch hardware. Other labs ran in the same VM during the local runs.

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

For a test with a placement in its name, set `TEST` to that name and use these commands for deployment and removal. Run the test and replay between them as above.

```sh
sudo "$LAB/lab/with-members.sh" "$TEST" tests/shared/start.sh "$LAB"
sudo "$LAB/lab/with-members.sh" "$TEST" containerlab destroy -t "$LAB/lab/topology.clab.yml" --cleanup
```

See [One MAC on two MLAG bonds](../../docs/findings/one-mac-on-two-mlag-bonds.md).
