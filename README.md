# neXtSIM-DG Ensemble

The goal of this work is to evaluate ensemble forecasts from neXtSIM-DG.

Specifically, we will assess uncertainty metrics and probabilistic outputs
from pre-operational 10-member ensemble forecasts with a 10-day forecast lead time.
The probabilistic output can be compared to the nominal deterministic forecast, available on
CMEMS (Copernicus Marine Environment Monitoring Service)
as `ARCTIC_ANALYSYSFORECAST_PHY_ICE_002_011`.

## Ensemble generation

We'll try at least the first option, perhaps the second if time permits
* ECMWF HRES + multi-scale perturbations on:
    * Surface winds and surface pressure
    * Precipitation
    * Surface heat fluxes
* ECMWF IFS ENS members

Unclear if TOPAZ5 boundary conditions will provide stochasticity or if we only
provide the ensemble mean.

## The forecast model

Grid covers northward of 50N, about the TOPAZ5 domain.
Grid resolution will be 6.25km, consistent with TOPAZ5.

Technical details:
* Use uncompressed forcing files, compressed netcdf forcing files dramatically
  hurt performance
* GPU runs are not bit-reproducible.

## References

* CMEMS: https://marine.copernicus.eu/
* Local clone of neXtSIM-DG source code: $WORK/nextsimdg
* neXtSIM-DG GitHub Repository: https://github.com/nextsimhub/nextsimdg
* neXtSIM-DG Documentation: https://nextsim-dg.readthedocs.io/en/latest/index.html
