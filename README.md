# RAPIDS-singlecell shared conda environment

RAPIDS-singlecell 26.04, CUDA 12.9, Python 3.14.  
Shared location: `/lustre/groups/itg/shared/software/conda/envs/rapids_singlecell/`

---

## Activate (any user)

Activate by full prefix — no changes to `~/.condarc` required:

```bash
conda activate /lustre/groups/itg/shared/software/conda/envs/rapids_singlecell
```

Deactivate:

```bash
conda deactivate
```

---

## Use in JupyterLab

Inside the activated env, register it as a Jupyter kernel:

```bash
conda activate /lustre/groups/itg/shared/software/conda/envs/rapids_singlecell
python -m ipykernel install --user --name rapids_singlecell --display-name "RAPIDS singlecell (CUDA 12)"
```

Then launch JupyterLab as usual — the kernel will appear in the kernel selector.

---

## GPU runtime notes

- Environment was built against **CUDA 12.9** (driver version ≥ 525).
- GPU imports will fail silently on CPU-only nodes — this is expected.
- To use GPU features, submit to a GPU-enabled partition and confirm with:

```python
import cuml
print(cuml.__version__)
```

---

## Files

| File | Purpose |
|---|---|
| `rsc_rapids_26.04_cuda12.yml` | Conda environment spec (upstream + `channel_priority: flexible`) |
| `install_env.sbatch` | One-time install job |
| `logs/` | SLURM logs |
