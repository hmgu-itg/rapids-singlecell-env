#!/bin/bash
#SBATCH --job-name=install_rapids_singlecell
#SBATCH --nodes=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=5:00:00
#SBATCH --partition=interactive_cpu_p
#SBATCH --qos=interactive_cpu_short
#SBATCH --nice=10000
#SBATCH --output=/home/itg/oleg.vlasovets/projects/rapids_singlecell_env/logs/install_rapids_%j.log
#SBATCH --error=/home/itg/oleg.vlasovets/projects/rapids_singlecell_env/logs/install_rapids_%j.log

set -euo pipefail

PROJECT_DIR="/home/itg/oleg.vlasovets/projects/rapids_singlecell_env"
ENV_PREFIX="/lustre/groups/itg/shared/software/conda/envs/rapids_singlecell"
YML="${PROJECT_DIR}/rsc_rapids_26.04_cuda12.yml"

# Install to local scratch first — avoids slow Lustre small-file I/O during build
# /tmp is only 10GB; use /var/tmp (local root disk, ~146GB free)
SCRATCH_ENV="/var/tmp/rapids_singlecell_${SLURM_JOB_ID}"

echo "========================================"
echo "RAPIDS-singlecell environment install"
echo "Started:    $(date)"
echo "Node:       $(hostname)"
echo "Scratch:    ${SCRATCH_ENV}"
echo "Final dest: ${ENV_PREFIX}"
echo "========================================"

# --- Step 1: remove partial/old env on Lustre if present ---
if [[ -d "${ENV_PREFIX}" ]]; then
    echo "Removing existing env at ${ENV_PREFIX}..."
    conda env remove --prefix "${ENV_PREFIX}" -y
fi

mkdir -p "$(dirname "${ENV_PREFIX}")"

# --- Step 2: create conda base env on local scratch ---
echo "========================================"
echo "Step 1/4: conda env create (on scratch)"
echo "========================================"

conda env create \
    --prefix "${SCRATCH_ENV}" \
    --file "${YML}"

# --- Step 3: activate and install RAPIDS via pip ---
echo "========================================"
echo "Step 2/4: pip install rapids-singlecell-cu12"
echo "========================================"

source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate "${SCRATCH_ENV}"

echo "Python: $(which python) — $(python --version)"

pip install \
    'rapids-singlecell-cu12[rapids]' \
    --extra-index-url https://pypi.nvidia.com \
    --no-cache-dir

conda deactivate

# --- Step 4: rsync from scratch to Lustre ---
echo "========================================"
echo "Step 3/4: rsync scratch -> Lustre"
echo "========================================"

rsync -a --info=progress2 "${SCRATCH_ENV}/" "${ENV_PREFIX}/"

# --- Step 5: fix permissions ---
echo "========================================"
echo "Step 4/4: fixing permissions"
echo "========================================"

chmod -R a+rX "${ENV_PREFIX}"

# Copy README into the env so it survives future activations
cp "${PROJECT_DIR}/README_env.md" "${ENV_PREFIX}/README.md"

echo "========================================"
echo "Cleaning up scratch..."
echo "========================================"

rm -rf "${SCRATCH_ENV}"

echo "========================================"
echo "Done: $(date)"
echo "Activate with:"
echo "  conda activate ${ENV_PREFIX}"
echo "========================================"
