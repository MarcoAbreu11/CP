CC     = mpicxx
SRC    = src/
CFLAGS = -O3 -ffast-math -march=native
N      = 5000

.DEFAULT_GOAL = md

md: $(SRC)MD.cpp
	$(CC) $(CFLAGS) -DNPART=$(N) $(SRC)MD.cpp -lm -o md

clean:
	rm -f ./md

run:
	sbatch $(SRC)run.sh
