# Acme and Northstar four-hub qualification

**Qualification incomplete.** Hub B’s standby restart passed with the
pinned Networka build. The selected Hub D, A and C runs failed and replayed
their FAIL verdicts. Keep these as diagnostic results.

Acme and Northstar each use `10.10.1.10` at the central breakout. Their
Smart Meters share `192.168.50.10` at Site 1 and `192.168.51.10` at Site 2.
The access trunk, customer VRFs and WireGuard paths keep those addresses
and transport tuples independent. Site 1 prefers Hub A with B on standby.
Site 2 prefers Hub C with D on standby. [Topology and deployment](README.md)

| Saved Networka run | Verdict | What the evidence showed |
| --- | --- | --- |
| Restart standby B | PASS | Both sites stayed on their preferred hubs. Zero ping or UDP loss. All four TCP sockets stayed open and delivered every record. The longest TCP receive interval was 143 ms. |
| Restart standby D | FAIL | In the closest repeat, Site 1 Acme lost one datagram in the meter-to-central direction and one ping in each direction while D powered off. The remaining steps passed. |
| Lose active A | FAIL | The other pair’s Site 2 streams lost UDP datagrams. TCP continuity remained unproven because the senders fell behind and Networka returned ERROR for TCP. |
| Lose active C | FAIL | Site 1 lost UDP datagrams when C was restored. TCP timing was ERROR because the senders fell behind. |

The passing Hub B captures show both customers’ traffic on Hub A at Site 1
and on Hub C at Site 2 throughout power-off and recovery. The other pair’s
BFD remained up. [Packet audit](evidence/hub-b-packet-audit.txt)

The shared lab machine had 46 running CHRs across 14 logical CPUs. During
qualification, some attempts stopped at preflight and others recorded
loss on the pair that should have been unaffected. Increasing the test
process priority and the isolated routers’ CPU shares left some cases
failing under the same acceptance limits. This batch missed the
four-hub isolation and timing checks.

## Replay from a clean checkout

The public branch contains the qualification report, specifications and
[checksums](evidence/SHA256SUMS). The full captures, worker records and
candidate wheel are in the local `four-hub-replay-bundle.tar`. Extract
that bundle into this lab directory before running the commands below.

Run from this lab directory with uv, Python 3.15 and tshark 4.4 or newer.
Install the [pinned Networka wheel](evidence/NETWORKA.txt) and its locked
dependencies. Dependency installation can use a package cache or PyPI.
Replay only uses the saved files.

```sh
shasum -a 256 -c evidence/SHA256SUMS
replay_dir=$(mktemp -d)
nw_env="$replay_dir/venv"
uv venv --python 3.15 "$nw_env"
uv pip sync --python "$nw_env/bin/python" --require-hashes evidence/requirements.txt
uv pip install --python "$nw_env/bin/python" --no-deps \
  evidence/networka-0.9.0-py3-none-any.whl
for archive in evidence/hub-*.tar.gz; do
  tar -xzf "$archive" -C "$replay_dir"
  case_name=$(basename "$archive" .tar.gz)
  expected=1
  if [ "$case_name" = hub-b-standby-restart ]; then expected=0; fi
  status=0
  uv run --no-project --python "$nw_env/bin/python" nw test replay "$replay_dir/$case_name" \
    || status=$?
  [ "$status" -eq "$expected" ] || exit 1
done
```

Networka compares the new report and result byte for byte with the saved
versions. Each archive also contains the expanded tests, state replies,
packet captures, worker records and fault timeline.

## Negative controls

The pinned build judged temporary copies of the passing Hub B run.
Deleting a worker file or a single receive record, reversing send and
receive time, and reporting local UDP queue overflow all produced ERROR
for the stream and affected step. A TCP reset produced FAIL in the fault
step, including in a transport-only run that reported an interruption.
The originals remained unchanged. [Control results](evidence/negative-controls.txt)
