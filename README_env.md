# RAPIDS-singlecell — shared conda environment

GPU-accelerated single-cell analysis.  
Installed by: oleg.vlasovets@helmholtz-munich.de  
Location: `/lustre/groups/itg/shared/software/conda/envs/rapids_singlecell/`

## Key packages

| Package | Version |
|---|---|
| rapids_singlecell | 0.15.1 |
| cuml | 26.04 |
| cudf | 26.04 |
| scanpy | 1.12.1 |
| anndata | 0.12.7 |
| jupyterlab | 4.4.9 |
| Python | 3.12 |
| CUDA | 12 |

---

## Requirements

- You must be a member of the `OG-ITG-User` group on the cluster.
- GPU features (cuml, cudf, rapids_singlecell) require a GPU node. CPU-only imports (scanpy, anndata) work on any node.

---

## Activate

```bash
conda activate /lustre/groups/itg/shared/software/conda/envs/rapids_singlecell
```

Deactivate when done:

```bash
conda deactivate
```

---

## Register as a JupyterLab kernel (run once per user)

```bash
conda activate /lustre/groups/itg/shared/software/conda/envs/rapids_singlecell
python -m ipykernel install --user \
    --name rapids_singlecell \
    --display-name "RAPIDS singlecell (CUDA 12)"
```

Then launch JupyterLab as usual and select **"RAPIDS singlecell (CUDA 12)"** from the kernel menu.

---

## GPU interactive session

```bash
salloc --nodes=1 --cpus-per-task=4 --mem=16G --time=1:00:00 \
    --partition=interactive_gpu_p --qos=interactive_gpu_short --nice=10000
```

---

## Quick import test (GPU node only)

```python
import scanpy as sc
import rapids_singlecell as rsc
import cuml, cudf
print(sc.__version__, rsc.__version__, cuml.__version__)
```

---

## Contact

oleg.vlasovets@helmholtz-munich.de
