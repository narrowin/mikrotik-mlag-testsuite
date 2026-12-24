# Walk through the Small MLAG tests

This page follows the cable test and the reboot test of the Small lab and shows where each report proves its result. Start the lab, run and replay each test, and remove the lab as in [Run a lab](tests/README.md#run-a-lab), with the values from the [Small lab README](../tests/small/README.md#commands).

1. Run the cable test, `bond-member-loss`. Networka checks both switches and all six bond members of the hosts, then waits for a clean ping window. It takes each host1 cable down and brings it back.
2. Open `$RUN/bond-member-loss/report.md`. Compare each measured outage with its limit and find the switch's matching port message. The closing ping window and final state check show whether recovery held.
3. Run the reboot test, `switch-reboot`, and open `$RUN/switch-reboot/report.md`. The report names switch1, gives uptime before dispatch and after boot, and shows when the full lab passed its state checks again.
4. Replay each saved run. Networka rebuilds the report from the captures, switch log and device observations. It checks the recomputed result byte for byte against the saved `result.json` and `report.md`.

## Measured on 26 November 2026

In these runs the hosts were still named client1 to client3. The [Small lab README](../tests/small/README.md#live-runs) has the later runs.

The native launcher started Small in 52.161 s. A restart of the client1 container changed its process and network namespace, and both bond members recovered. Both cable runs and the named switch reboot passed and replay reproduced the saved result and report bytes.

| Action | Stream | Lost pings at one ping every 100 ms | Longest outage | Limit |
| --- | --- | --- | --- | --- |
| First run, switch2 cable down | client1 → client2 | 1 | 0 to 0.209 s | 1 s |
| Second run, switch2 cable down | client1 → client2 | 1 | 0 to 0.208 s | 1 s |
| Second run, switch2 cable back | client1 → client2 | 23 | 2.292 to 2.500 s | 4 s |
| Reboot switch1 | client1 → client2 | 0 | 0 s | 4 s |
| Reboot switch1 | client2 → client3 | 0 | 0 s | 4 s |

In both passing cable runs, client2 to client3 lost zero pings at one ping every 100 ms and had an outage of 0 s. Client1 to client2 also measured zero lost pings at that cadence and an outage of 0 s when the switch1 cable went down and came back. Switch1 was secondary with 208 s of uptime. It reported 16 s at +22.667 s and all ten lab checks passed at +23.670 s, within the 60 s limit. Both switches delivered their end markers.

A manually down cable gave `fail` (1) before any cable action. The interface snapshots matched, and replay returned the same verdict. With the collector stopped, `nw test run` gave `error` (2) before the test started and wrote no run folder. Pausing the running collector produced a saved `error` (2) with four missing markers. Its replay matched after the collector resumed.

For raw evidence, follow the timed actions in `events.jsonl`, collector messages in `syslog.log` and saved device replies under `state-before/`, `state-after/` and `recovery/`.
