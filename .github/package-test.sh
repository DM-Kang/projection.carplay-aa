#!/usr/bin/env bash
# Called by projection-tools' ci/build.sh: svc/extnet.sh and the switch scripts, in the unit's shell (mksh).
set -euo pipefail
EXTNET_SH=mksh bash native/tests/extnet_test.sh
python3 native/tests/nemidle_retry_test.py
