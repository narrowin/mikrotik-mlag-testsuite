# One MAC on two MLAG bonds starts a sync storm

When two hosts on different MLAG bonds send from the same MAC address, the two MLAG peers flood the peer link with MLAG sync frames (EtherType `0x88B5`).
A healthy Small lab carries about 50 sync frames in 10 s; with the shared MAC it carried 2,224 to 5,629 within the 5 s that each run lasted.
The second host does not have to stay: 96 frames within about 1 s started a storm in 7 of 9 runs on 7.25.3 and in 1 of 3 on 7.26rc4, on GitHub-hosted runners too. In 6 of the 7 storms that were measured to the end of the test, it still ran more than two minutes later.
MikroTik's forum has reports of such a storm that pins the CPU and ends in heartbeat timeouts.

## Evidence

- The lab is [Small with one MAC on two MLAG bonds](../../tests/small-shared-mac/README.md): host2 has a second interface with host1's MAC, and both hosts ping host3 ten times a second.
- Three local runs of its test [shared-mac](../../tests/small-shared-mac/tests/shared-mac.yaml) on 26 December 2026, RouterOS 7.26rc4, spanning tree off: FAIL in 3 of 3. The [lab README](../../tests/small-shared-mac/README.md#runs) lists the counts per run.
- Three GitHub runs of the same test on the same day and release held 784, 5,076 and 10,111 sync frames in 10 s ([full rerun](../../tests/releases/7.26rc4-rerun-20261226/README.md)). The last two are storms.
- Three GitHub runs on RouterOS 7.25.3 held 784, 9,513 and 13,377 sync frames in 10 s. The last two are storms, so the storm is not new in 7.26.
- The [7.25.3 run with 784](../../tests/releases/7.26rc4-rerun-20261226/7.25.3/small-shared-mac/shared-mac/report.md) is not a storm. It held at most 84 sync frames in any second and lost no ping: the switches only reported each move of the MAC between its two senders. The report of the 7.26rc4 run with 784 is not saved here, so the same is likely but not proven for it.
- Both runs with 784 were FAIL, because the limit was 300 in any 10 s until 29 December 2026. This page counted them as storms until then.
- Three runs of an unchanged Small lab on the same day and release: PASS in 3 of 3, at most 48 to 50 sync frames in any 10 s.
- The storm can start with the lab or later. In the three local runs, pings were already lost before the test's one step, and the run stopped there. In the [7.26rc4 run with 5,076](../../tests/releases/7.26rc4-rerun-20261226/small-shared-mac/shared-mac/report.md) no ping was lost before the step, and the sync frames peaked 25 s after the start of the quiet window.

## A short duplicate can be enough

- In the same lab, the test [duplicate-burst](../../tests/small-shared-mac/tests/duplicate-burst.yaml) lets host2 send 96 frames from host1's MAC within about 1 s and then none, while host1 keeps pinging host3.
- All runs are of 27 December 2026, with spanning tree off and each on a fresh deployment. The storm did not start in every run:

| RouterOS | switch1's MLAG role | Local runs with a storm | GitHub runs with a storm | Most sync frames in 10 s, with a storm | Without |
| --- | --- | --- | --- | --- | --- |
| 7.25.3 | differed per deploy | 4 of 4 | 0 of 1 | 4,160 to 10,799 | 120 |
| 7.25.3 | always primary | 1 of 1 | 2 of 3 | 7,584 to 13,809 | 122 |
| 7.26rc4 | always primary | not run | 1 of 3 | 14,457 | 124 and 128 |

- One more local run on 7.25.3 was ERROR, because host2 sent from its own MAC. It is not counted.
- The storm came with switch1 as MLAG primary and as MLAG secondary, so it does not need one of the two roles.
- In 6 of the 7 storms that were measured to the end of the test, the storm still ran 130 to 160 s after host2's last frame.
- The storm on 7.26rc4 had ended by then ([run 52082207800](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52082207800)). About 52 s after the duplicate both switches logged `peer link down`, and no ping was lost after that. The report does not show what ended it.
- host1 kept losing pings after host2 had stopped, for at most 0.33 s at a time, and in 5 of the 8 storms the switches logged `heartbeat timeout`.
- The [lab README](../../tests/small-shared-mac/README.md#duplicate-burst-on-routeros-7253-and-726rc4) lists the counts per run and links the reports.

## What keeps it going

The storm runs in the sync messages between the two MLAG peers and needs no traffic from the MAC.
This comes from the frames of two runs of a copy of the Small lab on RouterOS 7.25.3, one with a storm and one without, captured on 27 December 2026. It describes frames on the cables, not RouterOS code.

1. Normally a MAC move takes two messages. The switch that sees the MAC on another MLAG bond sends one sync update, its MLAG peer sends the same update back, and both go quiet.
2. In the storm run, the duplicate frame and host1's own frame reached switch1 16 ms apart. switch1 put both moves, one per MLAG bond, into a single sync frame.
3. switch2 answered with both moves, twice. switch1 answered each of those with both moves again, and so on.
4. The two switches still exchanged these updates when the capture ended, 88 s after the last frame from the MAC on any cable.

The run without a storm holds no sync frame with both moves, although the same two hosts sent in turn.
So the storm depends on how close together the two frames reach one switch, which explains why a short duplicate does not have to start one every time.
The captures are not published ([ADR 0012](../adr/0012-a-run-keeps-only-the-capture-slices-that-prove-its-verdict-and-captures-are-never-published.md)).

## How the tests find it

- Every lab with an MLAG pair counts the sync frames at both ends of each peer link, under `frame_rate` in its lab file. More than 300 in any 10 s fails the test, also when no ping is lost.
- The lab with one MAC on two MLAG bonds allows 300 in any second instead, because two senders that take turns with one MAC cause about 80 sync frames a second without a storm. Its [README](../../tests/small-shared-mac/README.md#the-limits) gives the counts behind the limit.
- Every test that reboots a switch or cuts its power also fails when a switch logs `heartbeat timeout`.
- When `shared-mac` or `duplicate-burst` fails its frame-rate check, RouterOS stormed. One PASS does not prove a fix, because the storm does not start in every run of either test.

## A storm without a shared host MAC

The same storm comes without two hosts on one MAC, on both releases. The Large lab stormed in 4 of 20 fresh deployments on 7.26rc4, with 2,937 to 7,691 sync frames in 10 s, and in 1 of 28 on 7.25.3, with 3,397 in its test `baseline` ([run 51982481105](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982481105)). The rerun page links [all 28 runs on 7.25.3](../../tests/releases/7.26rc4-rerun-20261226/README.md#7253).
In the four storms whose MAC was read, the one on 7.25.3 among them, the two peers kept moving the VRRP MAC between two of their MLAG bonds. In one of them they also moved four switch MACs, and in a local storm only a switch MAC.
What the storms have in common is one MAC that the peers learn on two MLAG bonds.
[Finding 1 of the rerun](../../tests/releases/7.26rc4-rerun-20261226/README.md#1-the-large-lab-shows-a-sync-storm-without-a-shared-host-mac) names the runs, the MACs and the bonds.

## Not verified

- Whether the storm needs a CHR with one vCPU, as every lab uses, or also happens on switch hardware.
- Whether it happens with RSTP. The lab runs with spanning tree off.
- What ended the storm in [run 52082207800](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/52082207800), and how long the other storms would last. The tests watch for 160 s after the second sender has stopped.
- How short the duplicate can be. Only 96 frames in about 1 s were tested.
- How often it starts. The runs are too few to say that 7.26rc4 storms less often than 7.25.3.
