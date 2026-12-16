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

step-2/Gemm_JI_4x1Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=4' -D'NR=1' -o step-2/Gemm_JI_4x1Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_4x1Kernel := $(DRIVER) step-2/Gemm_JI_4x1Kernel.o step-2/Gemm_4x1Kernel.o

build/JI_4x1Kernel.x: $(OBJS_JI_4x1Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_4x1Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_4x1Kernel.x $(LDFLAGS)

JI_4x1Kernel: build/JI_4x1Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_4x1Kernel.x > results/JI_4x1Kernel.txt
	tail results/JI_4x1Kernel.txt

# ---------------------

step-2/Gemm_JI_4x2Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=4' -D'NR=2' -o step-2/Gemm_JI_4x2Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_4x2Kernel := $(DRIVER) step-2/Gemm_JI_4x2Kernel.o step-2/Gemm_4x2Kernel.o

build/JI_4x2Kernel.x: $(OBJS_JI_4x2Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_4x2Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_4x2Kernel.x $(LDFLAGS)

JI_4x2Kernel: build/JI_4x2Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_4x2Kernel.x > results/JI_4x2Kernel.txt
	tail results/JI_4x2Kernel.txt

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

step-2/Gemm_JI_4x8Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=4' -D'NR=8' -o step-2/Gemm_JI_4x8Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_4x8Kernel := $(DRIVER) step-2/Gemm_JI_4x8Kernel.o step-2/Gemm_4x8Kernel.o

build/JI_4x8Kernel.x: $(OBJS_JI_4x8Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_4x8Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_4x8Kernel.x $(LDFLAGS)

JI_4x8Kernel: build/JI_4x8Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_4x8Kernel.x > results/JI_4x8Kernel.txt
	tail results/JI_4x8Kernel.txt

# ---------------------

step-2/Gemm_JI_4x12Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=4' -D'NR=12' -o step-2/Gemm_JI_4x12Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_4x12Kernel := $(DRIVER) step-2/Gemm_JI_4x12Kernel.o step-2/Gemm_4x12Kernel.o

build/JI_4x12Kernel.x: $(OBJS_JI_4x12Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_4x12Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_4x12Kernel.x $(LDFLAGS)

JI_4x12Kernel: build/JI_4x12Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_4x12Kernel.x > results/JI_4x12Kernel.txt
	tail results/JI_4x12Kernel.txt

# ---------------------

step-2/Gemm_JI_8x1Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=1' -o step-2/Gemm_JI_8x1Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_8x1Kernel := $(DRIVER) step-2/Gemm_JI_8x1Kernel.o step-2/Gemm_8x1Kernel.o

build/JI_8x1Kernel.x: $(OBJS_JI_8x1Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_8x1Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_8x1Kernel.x $(LDFLAGS)

JI_8x1Kernel: build/JI_8x1Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_8x1Kernel.x > results/JI_8x1Kernel.txt
	tail results/JI_8x1Kernel.txt

# ---------------------

step-2/Gemm_JI_8x2Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=2' -o step-2/Gemm_JI_8x2Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_8x2Kernel := $(DRIVER) step-2/Gemm_JI_8x2Kernel.o step-2/Gemm_8x2Kernel.o

build/JI_8x2Kernel.x: $(OBJS_JI_8x2Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_8x2Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_8x2Kernel.x $(LDFLAGS)

JI_8x2Kernel: build/JI_8x2Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_8x2Kernel.x > results/JI_8x2Kernel.txt
	tail results/JI_8x2Kernel.txt

# ---------------------

step-2/Gemm_JI_8x4Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=4' -o step-2/Gemm_JI_8x4Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_8x4Kernel := $(DRIVER) step-2/Gemm_JI_8x4Kernel.o step-2/Gemm_8x4Kernel.o

build/JI_8x4Kernel.x: $(OBJS_JI_8x4Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_8x4Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_8x4Kernel.x $(LDFLAGS)

JI_8x4Kernel: build/JI_8x4Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_8x4Kernel.x > results/JI_8x4Kernel.txt
	tail results/JI_8x4Kernel.txt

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

step-2/Gemm_JI_8x8Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=8' -o step-2/Gemm_JI_8x8Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_8x8Kernel := $(DRIVER) step-2/Gemm_JI_8x8Kernel.o step-2/Gemm_8x8Kernel.o

build/JI_8x8Kernel.x: $(OBJS_JI_8x8Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_8x8Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_8x8Kernel.x $(LDFLAGS)

JI_8x8Kernel: build/JI_8x8Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_8x8Kernel.x > results/JI_8x8Kernel.txt
	tail results/JI_8x8Kernel.txt

# ---------------------

step-2/Gemm_JI_12x1Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=12' -D'NR=1' -o step-2/Gemm_JI_12x1Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_12x1Kernel := $(DRIVER) step-2/Gemm_JI_12x1Kernel.o step-2/Gemm_12x1Kernel.o

build/JI_12x1Kernel.x: $(OBJS_JI_12x1Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_12x1Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_12x1Kernel.x $(LDFLAGS)

JI_12x1Kernel: build/JI_12x1Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_12x1Kernel.x > results/JI_12x1Kernel.txt
	tail results/JI_12x1Kernel.txt

# ---------------------

step-2/Gemm_JI_12x2Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=12' -D'NR=2' -o step-2/Gemm_JI_12x2Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_12x2Kernel := $(DRIVER) step-2/Gemm_JI_12x2Kernel.o step-2/Gemm_12x2Kernel.o

build/JI_12x2Kernel.x: $(OBJS_JI_12x2Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_12x2Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_12x2Kernel.x $(LDFLAGS)

JI_12x2Kernel: build/JI_12x2Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_12x2Kernel.x > results/JI_12x2Kernel.txt
	tail results/JI_12x2Kernel.txt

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

step-2/Gemm_JI_12x6Kernel.o: step-2/Gemm_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=12' -D'NR=6' -o step-2/Gemm_JI_12x6Kernel.o -c step-2/Gemm_JI_MRxNRKernel.c

OBJS_JI_12x6Kernel := $(DRIVER) step-2/Gemm_JI_12x6Kernel.o step-2/Gemm_12x6Kernel.o

build/JI_12x6Kernel.x: $(OBJS_JI_12x6Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JI_12x6Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JI_12x6Kernel.x $(LDFLAGS)

JI_12x6Kernel: build/JI_12x6Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_12x6Kernel.x > results/JI_12x6Kernel.txt
	tail results/JI_12x6Kernel.txt

# ---------------------

step-3/Gemm_IJP_JI_8x6Kernel.o: step-3/Gemm_IJP_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' -o step-3/Gemm_IJP_JI_8x6Kernel.o -c step-3/Gemm_IJP_JI_MRxNRKernel.c

OBJS_IJP_JI_8x6Kernel := $(DRIVER) step-3/Gemm_IJP_JI_8x6Kernel.o step-2/Gemm_8x6Kernel.o

build/IJP_JI_8x6Kernel.x: $(OBJS_IJP_JI_8x6Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_IJP_JI_8x6Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/IJP_JI_8x6Kernel.x $(LDFLAGS)

IJP_JI_8x6Kernel: build/IJP_JI_8x6Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/IJP_JI_8x6Kernel.x > results/IJP_JI_8x6Kernel.txt
	tail results/IJP_JI_8x6Kernel.txt

# ---------------------

step-3/Gemm_IPJ_JI_8x6Kernel.o: step-3/Gemm_IPJ_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' -o step-3/Gemm_IPJ_JI_8x6Kernel.o -c step-3/Gemm_IPJ_JI_MRxNRKernel.c

OBJS_IPJ_JI_8x6Kernel := $(DRIVER) step-3/Gemm_IPJ_JI_8x6Kernel.o step-2/Gemm_8x6Kernel.o

build/IPJ_JI_8x6Kernel.x: $(OBJS_IPJ_JI_8x6Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_IPJ_JI_8x6Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/IPJ_JI_8x6Kernel.x $(LDFLAGS)

IPJ_JI_8x6Kernel: build/IPJ_JI_8x6Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/IPJ_JI_8x6Kernel.x > results/IPJ_JI_8x6Kernel.txt
	tail results/IPJ_JI_8x6Kernel.txt

# ---------------------

step-3/Gemm_JIP_JI_8x6Kernel.o: step-3/Gemm_JIP_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' -o step-3/Gemm_JIP_JI_8x6Kernel.o -c step-3/Gemm_JIP_JI_MRxNRKernel.c

OBJS_JIP_JI_8x6Kernel := $(DRIVER) step-3/Gemm_JIP_JI_8x6Kernel.o step-2/Gemm_8x6Kernel.o

build/JIP_JI_8x6Kernel.x: $(OBJS_JIP_JI_8x6Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JIP_JI_8x6Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JIP_JI_8x6Kernel.x $(LDFLAGS)

JIP_JI_8x6Kernel: build/JIP_JI_8x6Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JIP_JI_8x6Kernel.x > results/JIP_JI_8x6Kernel.txt
	tail results/JIP_JI_8x6Kernel.txt

# ---------------------

step-3/Gemm_JPI_JI_8x6Kernel.o: step-3/Gemm_JPI_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' -o step-3/Gemm_JPI_JI_8x6Kernel.o -c step-3/Gemm_JPI_JI_MRxNRKernel.c

OBJS_JPI_JI_8x6Kernel := $(DRIVER) step-3/Gemm_JPI_JI_8x6Kernel.o step-2/Gemm_8x6Kernel.o

build/JPI_JI_8x6Kernel.x: $(OBJS_JPI_JI_8x6Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_JPI_JI_8x6Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/JPI_JI_8x6Kernel.x $(LDFLAGS)

JPI_JI_8x6Kernel: build/JPI_JI_8x6Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JPI_JI_8x6Kernel.x > results/JPI_JI_8x6Kernel.txt
	tail results/JPI_JI_8x6Kernel.txt

# ---------------------

step-3/Gemm_PIJ_JI_8x6Kernel.o: step-3/Gemm_PIJ_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' -o step-3/Gemm_PIJ_JI_8x6Kernel.o -c step-3/Gemm_PIJ_JI_MRxNRKernel.c

OBJS_PIJ_JI_8x6Kernel := $(DRIVER) step-3/Gemm_PIJ_JI_8x6Kernel.o step-2/Gemm_8x6Kernel.o

build/PIJ_JI_8x6Kernel.x: $(OBJS_PIJ_JI_8x6Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_PIJ_JI_8x6Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/PIJ_JI_8x6Kernel.x $(LDFLAGS)

PIJ_JI_8x6Kernel: build/PIJ_JI_8x6Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/PIJ_JI_8x6Kernel.x > results/PIJ_JI_8x6Kernel.txt
	tail results/PIJ_JI_8x6Kernel.txt

# ---------------------

step-3/Gemm_PJI_JI_8x6Kernel.o: step-3/Gemm_PJI_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' -o step-3/Gemm_PJI_JI_8x6Kernel.o -c step-3/Gemm_PJI_JI_MRxNRKernel.c

OBJS_PJI_JI_8x6Kernel := $(DRIVER) step-3/Gemm_PJI_JI_8x6Kernel.o step-2/Gemm_8x6Kernel.o

build/PJI_JI_8x6Kernel.x: $(OBJS_PJI_JI_8x6Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_PJI_JI_8x6Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/PJI_JI_8x6Kernel.x $(LDFLAGS)

PJI_JI_8x6Kernel: build/PJI_JI_8x6Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/PJI_JI_8x6Kernel.x > results/PJI_JI_8x6Kernel.txt
	tail results/PJI_JI_8x6Kernel.txt

# ---------------------

step-3/Gemm_PI_JI_8x6Kernel.o: step-3/Gemm_PI_JI_MRxNRKernel.c
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' -o step-3/Gemm_PI_JI_8x6Kernel.o -c step-3/Gemm_PI_JI_MRxNRKernel.c

OBJS_PI_JI_8x6Kernel := $(DRIVER) step-3/Gemm_PI_JI_8x6Kernel.o step-2/Gemm_8x6Kernel.o

build/PI_JI_8x6Kernel.x: $(OBJS_PI_JI_8x6Kernel) $(UTIL_OBJS)
	@mkdir -p build
	$(CC) $(OBJS_PI_JI_8x6Kernel) $(UTIL_OBJS) $(BLAS_LIB) -o build/PI_JI_8x6Kernel.x $(LDFLAGS)

PI_JI_8x6Kernel: build/PI_JI_8x6Kernel.x
	@mkdir -p results
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/PI_JI_8x6Kernel.x > results/PI_JI_8x6Kernel.txt
	tail results/PI_JI_8x6Kernel.txt

# ---------------------

clean:
	rm -rf build
	find . -name '*.o' -delete

.PHONY: IJP IPJ JIP JPI PIJ PJI JI_P_Ger\
JI_4x1Kernel JI_4x2Kernel JI_4x4Kernel JI_4x8Kernel JI_4x12Kernel\
JI_8x1Kernel JI_8x2Kernel JI_8x4Kernel JI_8x6Kernel JI_8x8Kernel\
JI_12x1Kernel JI_12x2Kernel JI_12x4Kernel JI_12x6Kernel\
IJP_JI_8x6Kernel IPJ_JI_8x6Kernel JIP_JI_8x6Kernel JPI_JI_8x6Kernel PIJ_JI_8x6Kernel PJI_JI_8x6Kernel\
PI_JI_8x6Kernel\
clean
