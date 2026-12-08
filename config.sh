#!/bin/bash

################################
# Installation-dependent paths #
################################
# Sourced by run.sh and read by download_gridpack.py.
# Note: every path can be overridden by an environment variable.
# For example:
#   MG5_PATH=/my/own/mg5 ./run.sh delphes jetclass2/train_qcd 10 10 0

# Base path.
# Note: $USER is not guaranteed to be set in a condor job, hence the fallback.
JC_USER=${USER:-$(id -un)}
JETCLASS_BASE=${JETCLASS_BASE:-/eos/user/${JC_USER:0:1}/$JC_USER/jetclass}

# MG5_aMC install, and HEPTools inside it.
MG5_PATH=${MG5_PATH:-$JETCLASS_BASE/MG5_aMC_v3_7_2}
MG5_HEPTOOLS=${MG5_HEPTOOLS:-$MG5_PATH/bin/HEPTools}

# Delphes install.
DELPHES_PATH=${DELPHES_PATH:-$JETCLASS_BASE/delphes}

# Persistent cache of the jetclass1 "precompiled" gridpacks.
# Read by download_gridpack.py.
GRIDPACK_CACHE=${GRIDPACK_CACHE:-$JETCLASS_BASE/gridpack_cache}

# Default output path.
# (i.e. where run.sh writes its ntuples when called without an output path).
DEFAULT_OUTPUT_PATH=${DEFAULT_OUTPUT_PATH:-$JETCLASS_BASE/output_test}

# LHAPDF and Pythia8 data inside HEPTools.
LHAPDFCONFIG=${LHAPDFCONFIG:-$MG5_HEPTOOLS/lhapdf6_py3/share/LHAPDF/lhapdf.conf}
LHAPDF_DATA_PATH=${LHAPDF_DATA_PATH:-$MG5_HEPTOOLS/lhapdf6_py3/share/LHAPDF}
PYTHIA8DATA=${PYTHIA8DATA:-$MG5_HEPTOOLS/pythia8/share/Pythia8/xmldoc}

# LHAPDF's python extension module and shared library.
LHAPDF_PYTHON_PATH=${LHAPDF_PYTHON_PATH:-$MG5_HEPTOOLS/lhapdf6_py3/lib64/python3.9/site-packages}
LHAPDF_LIB_PATH=${LHAPDF_LIB_PATH:-$MG5_HEPTOOLS/lhapdf6_py3/lib}
