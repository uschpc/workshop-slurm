#!/bin/bash

#SBATCH --partition=main
#SBATCH --constraint=epyc-7542
#SBATCH --nodes=2
#SBATCH --ntasks-per-node=64
#SBATCH --cpus-per-task=1
#SBATCH --mem=0
#SBATCH --time=10:00

module purge
module load ver/2506
module load gcc/14.3.0
module load mpich/4.3.1
module load hpcg/3.1

export OMP_NUM_THREADS=1

srun xhpcg --nx=128 --ny=128 --nz=128 --rt=120
