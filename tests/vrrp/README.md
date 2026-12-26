# VRRP lab

This lab measures how long a client loses its gateway and a WAN host when a VRRP router loses power or its WAN cable. Two RouterOS 7.24.7 CHR routers share a LAN with one client and reach a WAN host through separate cables. The client routes to the WAN host via the IPv4 VRRPv3 gateway. The routers advertise every second, use priorities 150 and 100 and preempt on return. Each router translates traffic to its own WAN address. VRRP runs on a one-port LAN bridge in each guest. On the arm64 CHR runner, the same VIP answered ARP when bound directly to the data NIC, but unicast pings only worked with the bridge.

Networka sends a ping every 100 ms to the gateway and to the WAN host. The gateway stream is measured at the client. The routed stream is captured at both ends.

| Test | Expected result |
| --- | --- |
| [Baseline](tests/baseline.yaml) | Both paths deliver every ping. |
| [Primary power loss](tests/primary-power-loss.yaml) | The backup takes over within the 5 s traffic limit. The primary preempts on return with zero lost pings. |
| [Backup power loss](tests/backup-power-loss.yaml) | The primary stays master and both paths deliver every ping through loss and return. |
| [Primary WAN loss](tests/primary-wan-loss.yaml) | The primary stays master and the gateway stays reachable. The client loses WAN reachability during the cut and recovers after reconnection. |

## Verified run

On 6 December 2026 all four tests passed on the official RouterOS 7.24.7 CHR image on arm64 OrbStack with QEMU TCG, containerlab `b58232c`, and Networka 0.5.2 at `25f9a188ce54`. Networka replay matched each saved report and result byte for byte.

| Report | Observed traffic |
| --- | --- |
| [Baseline](runs/2026-12-06/baseline/report.md) | Zero lost pings. |
| [Primary power loss](runs/2026-12-06/primary-power-loss/report.md) | Both streams were interrupted for 3.02–3.23 s. Zero lost pings on failback. |
| [Backup power loss](runs/2026-12-06/backup-power-loss/report.md) | Zero lost pings during power loss and return. |
| [Primary WAN loss](runs/2026-12-06/primary-wan-loss/report.md) | The primary kept the gateway with zero lost pings. The routed stream was interrupted for 12.52–12.72 s and recovered after reconnection. |

## RouterOS 7.26rc4

On 26 December 2026 a copy of the lab with only the image, its version check, the lab name and the management subnet changed passed all four tests on `mikrotik/chr:7.26rc4`, on arm64 OrbStack with Networka 0.10.0 at `f8b90985dd00`. Each test ran once, and each replay gave the exit code of its run. The lab keeps its 7.24.7 pin.

| Report | Observed traffic |
| --- | --- |
| [Baseline](runs/2026-12-26-7.26rc4/baseline/report.md) | Zero lost pings. |
| [Primary power loss](runs/2026-12-26-7.26rc4/primary-power-loss/report.md) | Both streams were interrupted for 2.71–2.92 s. Zero lost pings on failback. |
| [Backup power loss](runs/2026-12-26-7.26rc4/backup-power-loss/report.md) | Zero lost pings during power loss and return. |
| [Primary WAN loss](runs/2026-12-26-7.26rc4/primary-wan-loss/report.md) | The primary kept the gateway with zero lost pings. The routed stream was interrupted for 10.66–10.87 s and recovered after reconnection. |

## Run and replay

Use Linux with Docker, sudo, uv, tcpdump, TShark 4.4 or newer, iputils ping, ip and nsenter. Use upstream containerlab with native `mikrotik_chr` support. To install the revision used for the verified run, use Go 1.26:

```sh
go install github.com/srl-labs/containerlab@b58232c09cc1ff65f206fe1a1dab770592503540
sudo install "$(go env GOPATH)/bin/containerlab" /usr/local/bin/containerlab
```

From the repository root on the lab machine, check with `sudo containerlab inspect --all` that no lab named `vrrp` is deployed and that its management subnet, `172.30.121.0/24`, is free. Then deploy, run, replay and remove the lab:

```sh
uv run --locked nw test check tests/vrrp/tests/*.yaml --config tests/vrrp/lab/devices.yml
sudo docker build -t mlag-host:local - < tests/shared/host.Dockerfile
sudo containerlab deploy -t tests/vrrp/lab/topology.clab.yml
mkdir -p test-results
out=$(mktemp -d "$PWD/test-results/vrrp.XXXXXX")
sudo env -u SSH_AUTH_SOCK "PATH=$PATH:/usr/sbin:/sbin" \
  "UV_PROJECT_ENVIRONMENT=/var/tmp/mlag-lab-venvs$PWD" \
  uv run --locked nw test run tests/vrrp/tests/baseline.yaml tests/vrrp/tests/primary-power-loss.yaml \
  tests/vrrp/tests/backup-power-loss.yaml tests/vrrp/tests/primary-wan-loss.yaml \
  --config tests/vrrp/lab/devices.yml --lab tests/vrrp/lab/clab-vrrp --save "$out"
for test in baseline primary-power-loss backup-power-loss primary-wan-loss; do
  sudo env "PATH=$PATH:/usr/sbin:/sbin" "UV_PROJECT_ENVIRONMENT=/var/tmp/mlag-lab-venvs$PWD" \
    uv run --locked nw test replay "$out/$test"
done
sudo containerlab destroy -t tests/vrrp/lab/topology.clab.yml --cleanup
```
