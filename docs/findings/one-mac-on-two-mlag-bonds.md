# One MAC on two MLAG bonds starts a sync storm

When two hosts on different MLAG bonds send from the same MAC address, the two MLAG peers flood the peer link with MLAG sync frames (EtherType `0x88B5`).
A healthy Small lab carries about 50 sync frames in 10 s; with the shared MAC it carried 2,224 to 5,629 within the 5 s that each run lasted.
MikroTik's forum has reports of such a storm that pins the CPU and ends in heartbeat timeouts.

## Evidence

- The lab is [Small with one MAC on two MLAG bonds](../../tests/small-shared-mac/README.md): host2 has a second interface with host1's MAC, and both hosts ping host3 ten times a second.
- Three local runs of its test [shared-mac](../../tests/small-shared-mac/tests/shared-mac.yaml) on 26 December 2026, RouterOS 7.26rc4, spanning tree off: FAIL in 3 of 3. The [lab README](../../tests/small-shared-mac/README.md#local-runs) lists the counts per run.
- Three runs of an unchanged Small lab on the same day and release: PASS in 3 of 3, at most 48 to 50 sync frames in any 10 s.
- The storm starts with the lab, so pings are already lost before the test's one step, and the run stops there.

## How the tests find it

- Every lab with an MLAG pair counts the sync frames at both ends of each peer link, under `frame_rate` in its lab file. More than 300 in any 10 s fails the test, also when no ping is lost.
- Every test that reboots a switch or cuts its power also fails when a switch logs `heartbeat timeout`.
- FAIL is the correct verdict of `shared-mac` while RouterOS storms. A PASS means that MikroTik fixed it, or that the check no longer works.

## Not verified

- Whether the storm needs a CHR with one vCPU, as every lab uses, or also happens on switch hardware.
- Whether it happens with RSTP. The lab runs with spanning tree off.
- How long it lasts after the second sender is gone.
