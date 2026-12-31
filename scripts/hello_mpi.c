#include <mpi.h>
#include <stdio.h>

int main(int argc, char *argv[]) {
    int rank, size, len, token = 0;
    char node[MPI_MAX_PROCESSOR_NAME];

    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);
    MPI_Comm_size(MPI_COMM_WORLD, &size);
    MPI_Get_processor_name(node, &len);
    printf("Processo %d de %d no no %s\n", rank, size, node);

    /* o processo 0 envia um inteiro ao processo 1 */
    if (size > 1 && rank == 0) {
        token = 42;
        MPI_Send(&token, 1, MPI_INT, 1, 0, MPI_COMM_WORLD);
    } else if (rank == 1) {
        MPI_Recv(&token, 1, MPI_INT, 0, 0, MPI_COMM_WORLD, MPI_STATUS_IGNORE);
        printf("Processo 1 recebeu %d do processo 0\n", token);
    }

    MPI_Finalize();
    return 0;
}
