#!/usr/bin/env -S bash -l
set -euo pipefail

source /cvmfs/nica.jinr.ru/sw/os/login.sh "${NICA_ENV:-latest}"
module add "${MPD_MODULE:-mpdroot/v26.06.11-1}"

EVENTS="${EVENTS:-5}"
cd /work

root -l -b -q "${MPDROOT}/macros/common/runMC.C(EGenerators::BOX, EVMCType::GEANT4, 0, \"\", \"evetest.root\", 0, ${EVENTS})"
root -l -b -q "${MPDROOT}/macros/common/runReco.C(\"evetest.root\", \"mpddst.root\", 0, ${EVENTS})"
ls -lh /work/evetest.root /work/mpddst.root*
