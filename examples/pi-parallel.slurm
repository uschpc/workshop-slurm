#!/bin/bash

#SBATCH --partition=main
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=1:00

module purge
module load julia/1.12.6

julia --threads $SLURM_CPUS_PER_TASK pi.jl
