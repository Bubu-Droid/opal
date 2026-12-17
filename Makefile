BLAS_LIB := $(HOME)/blis/lib/libblis.a
BLAS_INC := $(HOME)/blis/include/blis

CC      := gcc
CFLAGS  := -O3 -I$(BLAS_INC) -m64 -mavx2 -std=c99 -ffp-contract=fast -march=native -fopenmp -D_POSIX_C_SOURCE=200809L
LDFLAGS := -lpthread -m64 -lm -fopenmp

NREPEATS    := 3
NFIRST      := 48
NLAST_SMALL := 500
NLAST       := 1500
NINC        := 48

# single core, pinned (for multithreaded runs, edit this line)
RUN := OMP_NUM_THREADS=1 taskset -c 0

DRIVER   := benchmark/driver.c
UTIL_SRC := util/FLA_Clock.c util/MaxAbsDiff.c util/RandomMatrix.c

.DEFAULT_GOAL := help
.NOTPARALLEL:

help:
	@echo "usage: make <target>   (targets are listed in .PHONY at the bottom of this file)"

# ---------------------

sum_IJ: step-0/Sum_IJ.c benchmark/sum_driver.c $(UTIL_SRC) Makefile
	@mkdir -p build results/step-0
	$(CC) $(CFLAGS) benchmark/sum_driver.c step-0/Sum_IJ.c $(UTIL_SRC) -o build/sum_IJ.x $(LDFLAGS)
	echo "10 256 4096 256" | $(RUN) ./build/sum_IJ.x > results/step-0/sum_IJ.txt
	tail results/step-0/sum_IJ.txt

# ---------------------

sum_JI: step-0/Sum_JI.c benchmark/sum_driver.c $(UTIL_SRC) Makefile
	@mkdir -p build results/step-0
	$(CC) $(CFLAGS) benchmark/sum_driver.c step-0/Sum_JI.c $(UTIL_SRC) -o build/sum_JI.x $(LDFLAGS)
	echo "10 256 4096 256" | $(RUN) ./build/sum_JI.x > results/step-0/sum_JI.txt
	tail results/step-0/sum_JI.txt

# ---------------------

IJP: step-1/Gemm_IJP.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-1
	$(CC) $(CFLAGS) $(DRIVER) step-1/Gemm_IJP.c $(UTIL_SRC) $(BLAS_LIB) -o build/IJP.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/IJP.x > results/step-1/IJP.txt
	tail results/step-1/IJP.txt

# ---------------------

IPJ: step-1/Gemm_IPJ.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-1
	$(CC) $(CFLAGS) $(DRIVER) step-1/Gemm_IPJ.c $(UTIL_SRC) $(BLAS_LIB) -o build/IPJ.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/IPJ.x > results/step-1/IPJ.txt
	tail results/step-1/IPJ.txt

# ---------------------

JIP: step-1/Gemm_JIP.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-1
	$(CC) $(CFLAGS) $(DRIVER) step-1/Gemm_JIP.c $(UTIL_SRC) $(BLAS_LIB) -o build/JIP.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/JIP.x > results/step-1/JIP.txt
	tail results/step-1/JIP.txt

# ---------------------

JPI: step-1/Gemm_JPI.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-1
	$(CC) $(CFLAGS) $(DRIVER) step-1/Gemm_JPI.c $(UTIL_SRC) $(BLAS_LIB) -o build/JPI.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/JPI.x > results/step-1/JPI.txt
	tail results/step-1/JPI.txt

# ---------------------

PIJ: step-1/Gemm_PIJ.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-1
	$(CC) $(CFLAGS) $(DRIVER) step-1/Gemm_PIJ.c $(UTIL_SRC) $(BLAS_LIB) -o build/PIJ.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/PIJ.x > results/step-1/PIJ.txt
	tail results/step-1/PIJ.txt

# ---------------------

PJI: step-1/Gemm_PJI.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-1
	$(CC) $(CFLAGS) $(DRIVER) step-1/Gemm_PJI.c $(UTIL_SRC) $(BLAS_LIB) -o build/PJI.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/PJI.x > results/step-1/PJI.txt
	tail results/step-1/PJI.txt

# ---------------------

JI_P_Ger: step-2/Gemm_JI_P_Ger.c step-2/Ger_J_Axpy.c step-2/Axpy.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) $(DRIVER) step-2/Gemm_JI_P_Ger.c step-2/Ger_J_Axpy.c step-2/Axpy.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_P_Ger.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)" | $(RUN) ./build/JI_P_Ger.x > results/step-2/JI_P_Ger.txt
	tail results/step-2/JI_P_Ger.txt

# ---------------------

JPI_step2: step-1/Gemm_JPI.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) $(DRIVER) step-1/Gemm_JPI.c $(UTIL_SRC) $(BLAS_LIB) -o build/JPI_step2.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JPI_step2.x > results/step-2/JPI.txt
	tail results/step-2/JPI.txt

# ---------------------

PJI_step2: step-1/Gemm_PJI.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) $(DRIVER) step-1/Gemm_PJI.c $(UTIL_SRC) $(BLAS_LIB) -o build/PJI_step2.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/PJI_step2.x > results/step-2/PJI.txt
	tail results/step-2/PJI.txt

# ---------------------

JI_4x1Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_4x1Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=4' -D'NR=1' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_4x1Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_4x1Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_4x1Kernel.x > results/step-2/JI_4x1Kernel.txt
	tail results/step-2/JI_4x1Kernel.txt

# ---------------------

JI_4x2Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_4x2Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=4' -D'NR=2' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_4x2Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_4x2Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_4x2Kernel.x > results/step-2/JI_4x2Kernel.txt
	tail results/step-2/JI_4x2Kernel.txt

# ---------------------

JI_4x4Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_4x4Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=4' -D'NR=4' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_4x4Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_4x4Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_4x4Kernel.x > results/step-2/JI_4x4Kernel.txt
	tail results/step-2/JI_4x4Kernel.txt

# ---------------------

JI_4x8Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_4x8Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=4' -D'NR=8' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_4x8Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_4x8Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_4x8Kernel.x > results/step-2/JI_4x8Kernel.txt
	tail results/step-2/JI_4x8Kernel.txt

# ---------------------

JI_4x12Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_4x12Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=4' -D'NR=12' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_4x12Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_4x12Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_4x12Kernel.x > results/step-2/JI_4x12Kernel.txt
	tail results/step-2/JI_4x12Kernel.txt

# ---------------------

JI_8x1Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_8x1Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=1' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_8x1Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_8x1Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_8x1Kernel.x > results/step-2/JI_8x1Kernel.txt
	tail results/step-2/JI_8x1Kernel.txt

# ---------------------

JI_8x2Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_8x2Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=2' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_8x2Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_8x2Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_8x2Kernel.x > results/step-2/JI_8x2Kernel.txt
	tail results/step-2/JI_8x2Kernel.txt

# ---------------------

JI_8x4Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_8x4Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=4' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_8x4Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_8x4Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_8x4Kernel.x > results/step-2/JI_8x4Kernel.txt
	tail results/step-2/JI_8x4Kernel.txt

# ---------------------

JI_8x6Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_8x6Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_8x6Kernel.x > results/step-2/JI_8x6Kernel.txt
	tail results/step-2/JI_8x6Kernel.txt

# ---------------------

JI_8x8Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_8x8Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=8' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_8x8Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_8x8Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_8x8Kernel.x > results/step-2/JI_8x8Kernel.txt
	tail results/step-2/JI_8x8Kernel.txt

# ---------------------

JI_12x1Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_12x1Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=12' -D'NR=1' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_12x1Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_12x1Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_12x1Kernel.x > results/step-2/JI_12x1Kernel.txt
	tail results/step-2/JI_12x1Kernel.txt

# ---------------------

JI_12x2Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_12x2Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=12' -D'NR=2' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_12x2Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_12x2Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_12x2Kernel.x > results/step-2/JI_12x2Kernel.txt
	tail results/step-2/JI_12x2Kernel.txt

# ---------------------

JI_12x4Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_12x4Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=12' -D'NR=4' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_12x4Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_12x4Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_12x4Kernel.x > results/step-2/JI_12x4Kernel.txt
	tail results/step-2/JI_12x4Kernel.txt

# ---------------------

JI_12x6Kernel: step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_12x6Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-2
	$(CC) $(CFLAGS) -D'MR=12' -D'NR=6' $(DRIVER) step-2/Gemm_JI_MRxNRKernel.c step-2/Gemm_12x6Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JI_12x6Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JI_12x6Kernel.x > results/step-2/JI_12x6Kernel.txt
	tail results/step-2/JI_12x6Kernel.txt

# ---------------------

IJP_JI_8x6Kernel: step-3/Gemm_IJP_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-3
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' $(DRIVER) step-3/Gemm_IJP_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/IJP_JI_8x6Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/IJP_JI_8x6Kernel.x > results/step-3/IJP_JI_8x6Kernel.txt
	tail results/step-3/IJP_JI_8x6Kernel.txt

# ---------------------

IPJ_JI_8x6Kernel: step-3/Gemm_IPJ_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-3
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' $(DRIVER) step-3/Gemm_IPJ_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/IPJ_JI_8x6Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/IPJ_JI_8x6Kernel.x > results/step-3/IPJ_JI_8x6Kernel.txt
	tail results/step-3/IPJ_JI_8x6Kernel.txt

# ---------------------

JIP_JI_8x6Kernel: step-3/Gemm_JIP_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-3
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' $(DRIVER) step-3/Gemm_JIP_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JIP_JI_8x6Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JIP_JI_8x6Kernel.x > results/step-3/JIP_JI_8x6Kernel.txt
	tail results/step-3/JIP_JI_8x6Kernel.txt

# ---------------------

JPI_JI_8x6Kernel: step-3/Gemm_JPI_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-3
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' $(DRIVER) step-3/Gemm_JPI_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/JPI_JI_8x6Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/JPI_JI_8x6Kernel.x > results/step-3/JPI_JI_8x6Kernel.txt
	tail results/step-3/JPI_JI_8x6Kernel.txt

# ---------------------

PIJ_JI_8x6Kernel: step-3/Gemm_PIJ_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-3
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' $(DRIVER) step-3/Gemm_PIJ_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/PIJ_JI_8x6Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/PIJ_JI_8x6Kernel.x > results/step-3/PIJ_JI_8x6Kernel.txt
	tail results/step-3/PIJ_JI_8x6Kernel.txt

# ---------------------

PJI_JI_8x6Kernel: step-3/Gemm_PJI_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-3
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' $(DRIVER) step-3/Gemm_PJI_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/PJI_JI_8x6Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/PJI_JI_8x6Kernel.x > results/step-3/PJI_JI_8x6Kernel.txt
	tail results/step-3/PJI_JI_8x6Kernel.txt

# ---------------------

PI_JI_8x6Kernel: step-3/Gemm_PI_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-3
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' $(DRIVER) step-3/Gemm_PI_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/PI_JI_8x6Kernel.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/PI_JI_8x6Kernel.x > results/step-3/PI_JI_8x6Kernel.txt
	tail results/step-3/PI_JI_8x6Kernel.txt

# ---------------------

PI_JI_8x6_MCxKC: step-3/Gemm_PI_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c benchmark/driver_MCxKC.c $(UTIL_SRC) Makefile
	@mkdir -p build results/step-3
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' -D'SWEEP_MC_KC' benchmark/driver_MCxKC.c step-3/Gemm_PI_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/PI_JI_8x6_MCxKC.x $(LDFLAGS)
	echo "$(NREPEATS) 960 960 48" | $(RUN) ./build/PI_JI_8x6_MCxKC.x > results/step-3/PI_JI_8x6_MCxKC.txt
	tail -n 3 results/step-3/PI_JI_8x6_MCxKC.txt

# ---------------------

PI_JI_8x6_tuned: step-3/Gemm_PI_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-3
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' -D'MC=488' -D'KC=44' $(DRIVER) step-3/Gemm_PI_JI_MRxNRKernel.c step-2/Gemm_8x6Kernel.c $(UTIL_SRC) $(BLAS_LIB) -o build/PI_JI_8x6_tuned.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/PI_JI_8x6_tuned.x > results/step-3/PI_JI_8x6_tuned.txt
	tail results/step-3/PI_JI_8x6_tuned.txt

# ---------------------

Five_Loops_Packed_8x6_untuned: step-3/Gemm_Five_Loops_Packed_MRxNRKernel.c step-3/PackA.c step-3/PackB.c step-3/Gemm_8x6Kernel_Packed.c $(DRIVER) $(UTIL_SRC) Makefile
	@mkdir -p build results/step-3
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' -D'MC=488' -D'KC=44' -D'NC=2016' $(DRIVER) step-3/Gemm_Five_Loops_Packed_MRxNRKernel.c step-3/PackA.c step-3/PackB.c step-3/Gemm_8x6Kernel_Packed.c $(UTIL_SRC) $(BLAS_LIB) -o build/Five_Loops_Packed_8x6_untuned.x $(LDFLAGS)
	echo "$(NREPEATS) $(NFIRST) $(NLAST) $(NINC)" | $(RUN) ./build/Five_Loops_Packed_8x6_untuned.x > results/step-3/Five_Loops_Packed_8x6_untuned.txt
	tail results/step-3/Five_Loops_Packed_8x6_untuned.txt

# ---------------------

Five_Loops_Packed_8x6_MCxKC: step-3/Gemm_Five_Loops_Packed_MRxNRKernel.c step-3/PackA.c step-3/PackB.c step-3/Gemm_8x6Kernel_Packed.c benchmark/driver_MCxKC.c $(UTIL_SRC) Makefile
	@mkdir -p build results/step-3
	$(CC) $(CFLAGS) -D'MR=8' -D'NR=6' -D'SWEEP_MC_KC' benchmark/driver_MCxKC.c step-3/Gemm_Five_Loops_Packed_MRxNRKernel.c step-3/PackA.c step-3/PackB.c step-3/Gemm_8x6Kernel_Packed.c $(UTIL_SRC) $(BLAS_LIB) -o build/Five_Loops_Packed_8x6_MCxKC.x $(LDFLAGS)
	echo "$(NREPEATS) 960 960 48" | $(RUN) ./build/Five_Loops_Packed_8x6_MCxKC.x > results/step-3/Five_Loops_Packed_8x6_MCxKC.txt
	tail -n 3 results/step-3/Five_Loops_Packed_8x6_MCxKC.txt

# ---------------------

clean:
	rm -rf build
	find . -name '*.o' -delete

.PHONY: help \
sum_IJ sum_JI \
IJP IPJ JIP JPI PIJ PJI JI_P_Ger JPI_step2 PJI_step2 \
JI_4x1Kernel JI_4x2Kernel JI_4x4Kernel JI_4x8Kernel JI_4x12Kernel \
JI_8x1Kernel JI_8x2Kernel JI_8x4Kernel JI_8x6Kernel JI_8x8Kernel \
JI_12x1Kernel JI_12x2Kernel JI_12x4Kernel JI_12x6Kernel \
IJP_JI_8x6Kernel IPJ_JI_8x6Kernel JIP_JI_8x6Kernel JPI_JI_8x6Kernel PIJ_JI_8x6Kernel PJI_JI_8x6Kernel \
PI_JI_8x6Kernel \
PI_JI_8x6_MCxKC \
PI_JI_8x6_tuned \
Five_Loops_Packed_8x6_untuned \
Five_Loops_Packed_8x6_MCxKC \
clean
