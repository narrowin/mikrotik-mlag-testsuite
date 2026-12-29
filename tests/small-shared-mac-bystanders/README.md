# Small lab with two independent hosts during a duplicate MAC burst

Use this lab to check whether traffic between host4 and host5 stops when host2 sends from host1's MAC address. Each of the two independent hosts has its own MAC address and MLAG bond. The [original Small lab with one MAC on two MLAG bonds](../small-shared-mac/README.md) keeps the other burst durations and ingress choices.

The [short burst](tests/duplicate-burst-primary-short.yaml) sends 96 datagrams through the MLAG primary. The [long burst](tests/duplicate-burst-secondary-long.yaml) sends 1,400 through the MLAG secondary. Compare fallback settings within each test. Duration and ingress both change between the two tests.

The [lab file](lab/lab.yaml) puts the first two ping streams on different bond members by ICMP identifier. The tests check both directions on each cable before the burst and count the datagrams on each ingress port. Every ping between host4 and host5 must arrive. A sync storm can fail the test even when those pings arrive.

Compare the loss times with MLAG state sampled every 500 ms, the host bonds sampled every 200 ms and the switch log. A gap in sampling can hide a short change. The final 30 seconds show whether the peer link still carries excess traffic after the burst.

## Run the comparison

Use [lab calibration](../../docs/tests/README.md#lab-calibration) with the lab name `small-shared-mac-bystanders` and explicit `mlag-lacp-fallback=no` and `yes` in separate runs. Each test needs a fresh deployment because [with-members.sh](lab/with-members.sh) selects the ingress peer when the cables are connected.

```sh
LAB=tests/small-shared-mac-bystanders
NAME=small-shared-mac-bystanders
CONFIG=tests/small-shared-mac-bystanders/lab/devices.yml
```
