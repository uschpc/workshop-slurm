 #!/bin/bash

 #SBATCH --partition=main
 #SBATCH --nodes=1
 #SBATCH --ntasks=1
 #SBATCH --cpus-per-task=1
 #SBATCH --mem=2G
 #SBATCH --time=1:00
 #SBATCH --array=1-3

 module purge

 echo "Hello world from array task $SLURM_ARRAY_TASK_ID"
