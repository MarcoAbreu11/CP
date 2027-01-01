#!/bin/bash
#SBATCH -A f202500010hpcvlabuminhoa
#SBATCH -p normal-arm
#SBATCH -t 00:05:00
#SBATCH --nodes=1
#SBATCH --ntasks=48
#SBATCH --output=out.o%j
#SBATCH --error=err.e%j

ml OpenMPI/5.0.10-GCC-15.2.0

# Compile on the ARM node: the login nodes are x86
make -B md

mpirun -np $SLURM_NTASKS --map-by core --bind-to core ./md < inputdata.txt