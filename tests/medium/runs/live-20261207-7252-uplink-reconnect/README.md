# Medium access uplink reconnect on RouterOS 7.25.2 and 7.26beta8

Both runs used the committed `access-uplink-member-loss` test from `c69d38c`, the same Medium wiring, arm64 CHR, Containerlab `b58232c` and Networka `25c51c767902`. The access switch was the RSTP root. Its uplink kept `edge=no point-to-point=no`. Both peers used `mlag-lacp-fallback=no`, and the RouterOS bonds used fast LACP and `min-links=1`. The 7.25.2 startup config omitted `lacp-strict`. The beta8 run used `lacp-strict=yes`.

Outage values are Networka's worst upper bound across the two streams. Event times are measured from dispatch of the cable reconnect.

| Measurement | 7.25.2 | 7.26beta8 |
| --- | ---: | ---: |
| Disconnect outage | 0.31 s | 0.21 s |
| Reconnect outage | 18.12 s | 17.59 s |
| First lost ping in the reconnect outage | +0.15 s | +2.49 s |
| Both ends advertise LACP synchronized, collecting and distributing | +2.73 s | +2.65 s |
| Primary first advertises RSTP forwarding on the restored member | +18.12 s | +19.91 s |
| First ICMP on the restored member | +18.13 s | +19.97 s |

Both passed the 1 s disconnect limit and failed the 4 s reconnect limit. Both final traffic and state checks passed. Captures matched traffic from both test streams at both ends of the primary's access cable before disconnect and matched both streams across the secondary's cable before reconnect.

Both peers advertised the same shared LACP system ID throughout the capture. The surviving cable kept its LACP state and carried forwarding BPDUs from the access switch, which remained RSTP root. During the first second after reconnect, the 7.25.2 captures show packets from both streams on the primary's host-facing cable and no corresponding packets leaving toward the access switch. The beta8 capture still shows those packets on the surviving path during that interval. In both runs, traffic on the restored access cable appeared as soon as the primary's RSTP port began forwarding. The earlier start of the 7.25.2 outage accounts for its slightly longer interruption despite its earlier RSTP forwarding time. The two runs vary both RouterOS version and the `lacp-strict` setting.

[7.25.2 run report](access-uplink-member-loss/report.md) · [Matched 7.26beta8 run report](../live-20261207-726beta8-uplink-reconnect/access-uplink-member-loss/report.md)

Networka replay reproduced both reports and verdicts. Packet captures stay local.
