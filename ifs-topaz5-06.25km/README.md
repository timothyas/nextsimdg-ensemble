# IFS / TOPAZ5 6.25 km
## IFS ENS atmospheric forcing, TOPAZ5 ocean forcing, and TOPAZ5 sea-ice initial conditions

A 10-day neXtSIM-DG forecast on a 6.25 km Northern Hemisphere grid.

## Model grid

```bash
sbatch slurm/00-grid.slurm   # once: 6.25 km grid + land mask
```

`common.py`, `make_grid.py` and `slurm/00-grid.slurm` are copied from
`$WORK/edito-nextsimdg/ifs-topaz5-10km`; only the resolution and paths changed. The grid is
written to `${PROJECTWORK}/nextsimdg-ensemble/ifs-topaz5-06.25km/grid/grid_6.25km_NH_border.nc`.

- **Projection:** EPSG:3413, the same as the 10 km grid and SASIP's 25 km NH grid. SASIP's
  25 km cell centres are exactly 25 000 m apart in EPSG:3413 (25 702 m in the spherical
  stereographic projection above). The model runs in spherical lon/lat, so the projection only
  sets where the nodes go. The spherical projection is used only for the output grid.
- **Extent:** the same box as 10 km, x −3450…3600 km and y −4150…2700 km (outer cell edges).
  That's all TOPAZ5 ocean north of 50°N, so it covers the CMEMS 002_011 domain (≥ 52.6°N).
- **Mask:** TOPAZ5 ocean fraction > 0.5, ocean patches < 50 cells removed, border closed.
  At 6.25 km, `MIN_BASIN = 50` cells is 1 950 km² (5 000 km² at 10 km). Not re-tuned.

Built on Olivia on 2026-12-01 (job 3231485, `slurm/logs/00-grid-3231485.out`):

| | 6.25 km | 10 km |
|---|---|---|
| cells (x × y) | 1128 × 1096 = 1 236 288 | 705 × 685 = 482 925 |
| ocean cells | 538 777 (43.6 %) | 210 349 |
| `00-grid` wall time | 1.7 min | 1.3 min |
| `00-grid` peak RAM | 7.8 GB | 6.2 GB |
| grid directory on disk | 49 MB | 23 MB |

The ocean-cell ratio is 2.56, exactly (10/6.25)², so the coastline and basin filtering scale as
expected.
