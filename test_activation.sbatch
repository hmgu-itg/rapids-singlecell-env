#!/bin/bash
#SBATCH --job-name=test_rapids_activation
#SBATCH --nodes=1
#SBATCH --cpus-per-task=2
#SBATCH --mem=8G
#SBATCH --time=0:30:00
#SBATCH --partition=interactive_gpu_p
#SBATCH --qos=interactive_gpu_short
#SBATCH --nice=10000
#SBATCH --output=/home/itg/oleg.vlasovets/projects/rapids_singlecell_env/logs/test_activation_%j.log
#SBATCH --error=/home/itg/oleg.vlasovets/projects/rapids_singlecell_env/logs/test_activation_%j.log

# Full test including GPU imports — must run on a GPU node.
# CPU-only imports (anndata, scanpy, jupyterlab) work on any node.

set -euo pipefail

ENV_PREFIX="/lustre/groups/itg/shared/software/conda/envs/rapids_singlecell"

echo "========================================"
echo "Activation test for shared RAPIDS env"
echo "Started: $(date)"
echo "Node: $(hostname)"
echo "User: $(whoami)"
echo "========================================"

nvidia-smi | head -12

source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate "${ENV_PREFIX}"

echo "Python: $(python --version)"

python - <<'EOF'
import importlib, sys

packages = [
    ("anndata",           True),
    ("scanpy",            True),
    ("jupyterlab",        True),
    ("rapids_singlecell", True),
    ("cuml",              True),
    ("cudf",              True),
    ("cugraph",           True),
]

all_ok = True
for pkg, required in packages:
    try:
        mod = importlib.import_module(pkg)
        version = getattr(mod, "__version__", "unknown")
        print(f"  OK    {pkg} {version}")
    except Exception as e:
        status = "FAIL" if required else "SKIP"
        print(f"  {status}  {pkg}: {e}")
        if required:
            all_ok = False

if not all_ok:
    print("\nSome imports failed.")
    sys.exit(1)
else:
    print("\nAll imports OK.")
EOF

echo "========================================"
echo "Test finished: $(date)"
echo "========================================"
