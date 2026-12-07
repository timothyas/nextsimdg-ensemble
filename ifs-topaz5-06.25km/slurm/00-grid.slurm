#!/bin/bash -l
#SBATCH --job-name=00-grid
#SBATCH --account=nn2993k
#SBATCH --partition=small
#SBATCH --qos=devel
#SBATCH --time=02:00:00
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --export=NONE
#SBATCH --output=/cluster/projects/nn2993k/timith/nextsimdg-ensemble/ifs-topaz5-06.25km/slurm/logs/%x-%j.out
#
# Step 00 (once): build the 6.25 km grid and land mask from TOPAZ5's ocean mask.
#   sbatch 00-grid.slurm
set -euo pipefail
module purge
module use /cluster/projects/nn2993k/timith/sw/modules
module load nextsimdg
cd /cluster/projects/nn2993k/timith/nextsimdg-ensemble/ifs-topaz5-06.25km
/usr/bin/time -v python make_grid.py
du -sh ${IFS_TOPAZ5_DATA:-/cluster/work/projects/nn2993k/timith/nextsimdg-ensemble/ifs-topaz5-06.25km}/grid
