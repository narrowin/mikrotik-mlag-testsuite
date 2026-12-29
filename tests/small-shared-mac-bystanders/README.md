# Small lab with two independent hosts during a duplicate MAC burst

Use this lab to check whether traffic between host4 and host5 stops when host2 sends from host1's MAC address. Each of the two independent hosts has its own MAC address and MLAG bond. The [original Small lab with one MAC on two MLAG bonds](../small-shared-mac/README.md) keeps the other burst durations and ingress choices.

The [short burst](tests/duplicate-burst-primary-short.yaml) sends 96 datagrams through the MLAG primary. The [long burst](tests/duplicate-burst-secondary-long.yaml) sends 1,400 through the MLAG secondary. Compare fallback settings within each test. Duration and ingress both change between the two tests.

The [lab file](lab/lab.yaml) puts the first two ping streams on different bond members by ICMP identifier. The tests check both directions on each cable before the burst and count the datagrams on each ingress port. Every ping between host4 and host5 must arrive. A sync storm can fail the test even when those pings arrive.

Compare outages with MLAG state sampled every 500 ms, the host bonds sampled every 200 ms and the switch log. A gap in sampling can hide a short change. The switch interface counters include every frame on the peer link.

## Compare what happens when both senders stop

Both tests send 1,400 datagrams from host2 through the MLAG secondary while host1 pings host3 from the same MAC. In [both senders stop](tests/duplicate-burst-secondary-long-silent.yaml), host1 stops with host2. In [host1 continues](tests/duplicate-burst-secondary-long-continuing.yaml), host1 keeps sending through the observation windows. Each sender uses the shared MAC on a separate interface so its bond can keep exchanging LACPDUs after it stops sending from that address.

Compare the sync frame counts on the peer link in the first 10 seconds, the next 120 seconds and the last 30 seconds. The silent test verifies zero frames from the shared MAC on every data cable in those windows and reports the last matching frame at each capture point. The continuing test verifies that host1 still appears on its selected cable in each window. Use the independent streams, MLAG state and switch log to compare any interruption with session changes.

## Run the comparison

Use [lab calibration](../../docs/tests/README.md#lab-calibration) with the lab name `small-shared-mac-bystanders` and explicit `mlag-lacp-fallback=no` and `yes` in separate runs. Each test needs a fresh deployment because [with-members.sh](lab/with-members.sh) selects the ingress peer when the cables are connected.

For the sender stop comparison, select `duplicate-burst-secondary-long-silent` and `duplicate-burst-secondary-long-continuing` with the same RouterOS image and `mlag-lacp-fallback=yes` for both. The deployment script also selects the separate shared MAC interface on host1 for those two tests.

```sh
LAB=tests/small-shared-mac-bystanders
NAME=small-shared-mac-bystanders
CONFIG=tests/small-shared-mac-bystanders/lab/devices.yml
```
