BLAS_LIB := $(HOME)/blis/lib/libblis.a
BLAS_INC := $(HOME)/blis/include/blis

CC      := gcc
CFLAGS  := -O3 -I$(BLAS_INC) -m64 -mavx2 -std=c99 -march=native -fopenmp -D_POSIX_C_SOURCE=200809L
LDFLAGS := -lpthread -m64 -lm -fopenmp

NREPEATS    := 3
NFIRST      := 48
NLAST_SMALL := 500
NLAST       := 1500
NINC        := 48

# single core, pinned (for multithreaded runs, edit this line)
RUN := OMP_NUM_THREADS=1 taskset -c 0

UTIL_OBJS := util/FLA_Clock.o util/MaxAbsDiff.o util/RandomMatrix.o
DRIVER    := benchmark/driver.o

# ---------------------

OBJS_SUM_IJ := benchmark/sum_driver.o step-0/Sum_IJ.o

build/sum_IJ.x: $(OBJS_SUM_IJ) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_SUM_IJ) $(UTIL_OBJS) -o build/sum_IJ.x $(LDFLAGS)

sum_IJ: build/sum_IJ.x
	@mkdir -p results
	echo "10 256 4096 256" | $(RUN) ./build/sum_IJ.x > results/sum_IJ.txt
	tail results/sum_IJ.txt

# ---------------------

OBJS_SUM_JI := benchmark/sum_driver.o step-0/Sum_JI.o

build/sum_JI.x: $(OBJS_SUM_JI) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_SUM_JI) $(UTIL_OBJS) -o build/sum_JI.x $(LDFLAGS)

sum_JI: build/sum_JI.x
	@mkdir -p results
	echo "10 256 4096 256" | $(RUN) ./build/sum_JI.x > results/sum_JI.txt
	tail results/sum_JI.txt

# ---------------------

OBJS_IJP := $(DRIVER) step-1/Gemm_IJP.o

build/IJP.x: $(OBJS_IJP) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_IJP) $(UTIL_OBJS) $(BLAS_LIB) -o build/IJP.x $(LDFLAGS)

IJP: build/IJP.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/IJP.x > results/IJP.txt
	tail results/IJP.txt

# ---------------------

OBJS_IPJ := $(DRIVER) step-1/Gemm_IPJ.o

build/IPJ.x: $(OBJS_IPJ) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_IPJ) $(UTIL_OBJS) $(BLAS_LIB) -o build/IPJ.x $(LDFLAGS)

IPJ: build/IPJ.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/IPJ.x > results/IPJ.txt
	tail results/IPJ.txt

# ---------------------

OBJS_JIP := $(DRIVER) step-1/Gemm_JIP.o

build/JIP.x: $(OBJS_JIP) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JIP) $(UTIL_OBJS) $(BLAS_LIB) -o build/JIP.x $(LDFLAGS)

JIP: build/JIP.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/JIP.x > results/JIP.txt
	tail results/JIP.txt

# ---------------------

OBJS_JPI := $(DRIVER) step-1/Gemm_JPI.o

build/JPI.x: $(OBJS_JPI) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JPI) $(UTIL_OBJS) $(BLAS_LIB) -o build/JPI.x $(LDFLAGS)

JPI: build/JPI.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/JPI.x > results/JPI.txt
	tail results/JPI.txt

# ---------------------

OBJS_PIJ := $(DRIVER) step-1/Gemm_PIJ.o

build/PIJ.x: $(OBJS_PIJ) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_PIJ) $(UTIL_OBJS) $(BLAS_LIB) -o build/PIJ.x $(LDFLAGS)

PIJ: build/PIJ.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/PIJ.x > results/PIJ.txt
	tail results/PIJ.txt

# ---------------------

OBJS_PJI := $(DRIVER) step-1/Gemm_PJI.o

build/PJI.x: $(OBJS_PJI) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_PJI) $(UTIL_OBJS) $(BLAS_LIB) -o build/PJI.x $(LDFLAGS)

PJI: build/PJI.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/PJI.x > results/PJI.txt
	tail results/PJI.txt

# ---------------------

OBJS_JI_P_Ger := $(DRIVER) step-2/Gemm_JI_P_Ger.o step-2/Ger_J_Axpy.o step-2/Axpy.o

build/JI_P_Ger.x: $(OBJS_JI_P_Ger) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_P_Ger) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_P_Ger.x $(LDFLAGS)

JI_P_Ger: build/JI_P_Ger.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/JI_P_Ger.x > results/JI_P_Ger.txt
	tail results/JI_P_Ger.txt

# ---------------------

step-2/Gemm_JI_4x4Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=4' -D'NR=4' -o step-2/Gemm_JI_4x4Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_4x4Kernel := $(DRIVER) step-2/Gemm_JI_4x4Kernel.o step-2/Gemm_4x4Kernel.o

build/JI_4x4Kernel.x: $(OBJS_JI_4x4Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_4x4Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_4x4Kernel.x $(LDFLAGS)

JI_4x4Kernel: build/JI_4x4Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_4x4Kernel.x > results/JI_4x4Kernel.txt
	tail results/JI_4x4Kernel.txt

# ---------------------

step-2/Gemm_JI_12x4Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=12' -D'NR=4' -o step-2/Gemm_JI_12x4Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_12x4Kernel := $(DRIVER) step-2/Gemm_JI_12x4Kernel.o step-2/Gemm_12x4Kernel.o

build/JI_12x4Kernel.x: $(OBJS_JI_12x4Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_12x4Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_12x4Kernel.x $(LDFLAGS)

JI_12x4Kernel: build/JI_12x4Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_12x4Kernel.x > results/JI_12x4Kernel.txt
	tail results/JI_12x4Kernel.txt

# ---------------------

step-2/Gemm_JI_8x6Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' -o step-2/Gemm_JI_8x6Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_8x6Kernel := $(DRIVER) step-2/Gemm_JI_8x6Kernel.o step-2/Gemm_8x6Kernel.o

build/JI_8x6Kernel.x: $(OBJS_JI_8x6Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_8x6Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_8x6Kernel.x $(LDFLAGS)

JI_8x6Kernel: build/JI_8x6Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_8x6Kernel.x > results/JI_8x6Kernel.txt
	tail results/JI_8x6Kernel.txt

# ---------------------

clean:
	rm -rf build
	find . -name '*.o' -delete

.PHONY: IJP IPJ JIP JPI PIJ PJI JI_P_Ger JI_4x4Kernel JI_12x4Kernel JI_8x6Kernel clean
