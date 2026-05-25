#!/bin/bash
#SBATCH --job-name=pip_rapids_singlecell
#SBATCH --nodes=1
#SBATCH --cpus-per-task=4
#SBATCH --mem=16G
#SBATCH --time=2:00:00
#SBATCH --partition=interactive_cpu_p
#SBATCH --qos=interactive_cpu_short
#SBATCH --nice=10000
#SBATCH --output=/home/itg/oleg.vlasovets/projects/rapids_singlecell_env/logs/pip_rapids_%j.log
#SBATCH --error=/home/itg/oleg.vlasovets/projects/rapids_singlecell_env/logs/pip_rapids_%j.log

set -euo pipefail

ENV_PREFIX="/lustre/groups/itg/shared/software/conda/envs/rapids_singlecell"

echo "========================================"
echo "pip install RAPIDS-singlecell (CUDA 12)"
echo "Started: $(date)"
echo "Node: $(hostname)"
echo "Env: ${ENV_PREFIX}"
echo "========================================"

source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate "${ENV_PREFIX}"

echo "Python: $(which python) $(python --version)"

pip install \
    'rapids-singlecell-cu12[rapids]' \
    --extra-index-url https://pypi.nvidia.com \
    --no-cache-dir

echo "========================================"
echo "Fixing permissions..."
echo "========================================"

chmod -R a+rX "${ENV_PREFIX}"

echo "Done: $(date)"
