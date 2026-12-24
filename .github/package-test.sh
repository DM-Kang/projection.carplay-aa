#!/usr/bin/env bash
# Called by projection-tools' ci/build.sh: svc/extnet.sh and the switch scripts, in the unit's shell (mksh), and the settings rules of
# CarPlay Scale's native part.
set -euo pipefail
EXTNET_SH=mksh bash native/tests/extnet_test.sh
python3 -I native/tests/view_test.py
