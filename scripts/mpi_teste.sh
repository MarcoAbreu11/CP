#!/bin/bash
#SBATCH -J mpi_teste
#SBATCH -A f202500010hpcvlabuminhoa
#SBATCH -p normal-arm
#SBATCH -t 5:00
#SBATCH --nodes=2
#SBATCH --ntasks=2
#SBATCH --ntasks-per-node=1
#SBATCH --output=results/%x.o%j
#SBATCH --error=results/%x.e%j

echo "== 1. Maquina e nos"
uname -m
echo "Nos: $SLURM_JOB_NODELIST"

echo "== 2. Modulos OpenMPI (vistos de um no ARM)"
ml av OpenMPI 2>&1

echo "== 3. Modulo carregado"
ml ${MPI_MOD:-OpenMPI} 2>&1
ml 2>&1
which mpicc && mpicc --version | head -n 1
srun --mpi=list 2>&1

echo "== 4. Compilar e correr"
mkdir -p results
mpicc -O2 scripts/hello_mpi.c -o results/hello_mpi || exit 1
echo "-- com srun"
srun ./results/hello_mpi
echo "srun terminou com codigo $?"
echo "-- com mpirun"
mpirun -np 2 ./results/hello_mpi
echo "mpirun terminou com codigo $?"
