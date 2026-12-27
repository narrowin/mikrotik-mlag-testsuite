# One MAC on two MLAG bonds starts a sync storm

When two hosts on different MLAG bonds send from the same MAC address, the two MLAG peers flood the peer link with MLAG sync frames (EtherType `0x88B5`).
A healthy Small lab carries about 50 sync frames in 10 s; with the shared MAC it carried 2,224 to 5,629 within the 5 s that each run lasted.
The second host does not have to stay: 96 frames within about 1 s started a storm that still ran more than two minutes later.
MikroTik's forum has reports of such a storm that pins the CPU and ends in heartbeat timeouts.

## Evidence

- The lab is [Small with one MAC on two MLAG bonds](../../tests/small-shared-mac/README.md): host2 has a second interface with host1's MAC, and both hosts ping host3 ten times a second.
- Three local runs of its test [shared-mac](../../tests/small-shared-mac/tests/shared-mac.yaml) on 26 December 2026, RouterOS 7.26rc4, spanning tree off: FAIL in 3 of 3. The [lab README](../../tests/small-shared-mac/README.md#local-runs) lists the counts per run.
- Three GitHub runs of the same test on the same day and release: FAIL in 3 of 3, with 784, 5,076 and 10,111 sync frames in 10 s ([full rerun](../../tests/releases/7.26rc4-rerun-20261226/README.md)).
- Three GitHub runs on RouterOS 7.25.3: FAIL in 3 of 3, with 784, 9,513 and 13,377 sync frames in 10 s. The storm is not new in 7.26.
- Three runs of an unchanged Small lab on the same day and release: PASS in 3 of 3, at most 48 to 50 sync frames in any 10 s.
- The storm starts with the lab, so pings are already lost before the test's one step, and the run stops there.

## A short duplicate is enough

- In the same lab, the test [duplicate-burst](../../tests/small-shared-mac/tests/duplicate-burst.yaml) lets host2 send 96 frames from host1's MAC within about 1 s and then none, while host1 keeps pinging host3.
- Five local runs on 27 December 2026, RouterOS 7.25.3, spanning tree off, each on a fresh deployment: FAIL in 4, with 4,160 to 10,799 sync frames in 10 s. The first run was ERROR, because host2 sent from its own MAC; it held at most 50.
- The storm did not end within the test. In the three runs that measured it, it still ran 130 to 160 s after host2's last frame.
- host1 kept losing pings after host2 had stopped, for at most 0.33 s at a time, and in three of the four storms the switches logged `heartbeat timeout`.
- The [lab README](../../tests/small-shared-mac/README.md#duplicate-burst-on-routeros-7253) lists the counts per run and links the reports.

## How the tests find it

- Every lab with an MLAG pair counts the sync frames at both ends of each peer link, under `frame_rate` in its lab file. More than 300 in any 10 s fails the test, also when no ping is lost.
- Every test that reboots a switch or cuts its power also fails when a switch logs `heartbeat timeout`.
- FAIL is the correct verdict of `shared-mac` while RouterOS storms. A PASS means that MikroTik fixed it, or that the check no longer works.
- FAIL of `duplicate-burst` is a storm too. One PASS does not prove a fix, because four runs do not show that a short duplicate starts a storm every time.

## A storm without a shared host MAC

The same storm comes without two hosts on one MAC, on both releases. The Large lab stormed in 4 of 20 fresh deployments on 7.26rc4, with 2,937 to 7,691 sync frames in 10 s, and in 1 of 28 on 7.25.3, with 3,397 in its test `baseline` ([run 51982481105](https://github.com/narrowin/mikrotik-mlag-testsuite/actions/runs/51982481105)). The rerun page links [all 28 runs on 7.25.3](../../tests/releases/7.26rc4-rerun-20261226/README.md#7253).
In the four storms whose MAC was read, the one on 7.25.3 among them, the two peers kept moving the VRRP MAC between two of their MLAG bonds. In one of them they also moved four switch MACs, and in a local storm only a switch MAC.
What the storms have in common is one MAC that the peers learn on two MLAG bonds.
[Finding 1 of the rerun](../../tests/releases/7.26rc4-rerun-20261226/README.md#1-the-large-lab-shows-a-sync-storm-without-a-shared-host-mac) names the runs, the MACs and the bonds.

## Not verified

- Whether the storm needs a CHR with one vCPU, as every lab uses, or also happens on switch hardware.
- Whether it happens with RSTP. The lab runs with spanning tree off.
- Whether a storm ever ends by itself. The tests watch it for 160 s after the second sender has stopped.
- How short the duplicate can be. Only 96 frames in about 1 s were tested, on 7.25.3.
