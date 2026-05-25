# RAPIDS-singlecell shared conda environment

RAPIDS-singlecell 26.04, CUDA 12.9, Python 3.14.  
Shared location: `/lustre/groups/itg/shared/software/conda/envs/rapids_singlecell/`

---

## Install (run once, by the owner)

```bash
cd /home/itg/oleg.vlasovets/projects/rapids_singlecell_env
mkdir -p logs
sbatch install_env.sbatch
```

Monitor progress:

```bash
tail -f logs/install_rapids_<JOBID>.log
```

The install can take **30–60 minutes**. When finished the script sets world-readable
permissions (`chmod -R a+rX`) so any cluster user can activate it.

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

## Test activation (any user)

Submit the test job to verify imports are working:

```bash
cd /home/itg/oleg.vlasovets/projects/rapids_singlecell_env
sbatch test_activation.sbatch
```

This tests CPU-importable packages (anndata, scanpy, rapids_singlecell, jupyterlab).
GPU-dependent imports (cuml, cugraph, cucim) require a GPU node and must be tested
separately on a GPU partition.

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
| `test_activation.sbatch` | Post-install smoke test |
| `logs/` | SLURM logs |
