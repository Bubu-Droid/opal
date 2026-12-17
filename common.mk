ROOT := $(patsubst %/,%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))

BLAS_LIB := $(HOME)/blis/lib/libblis.a
BLAS_INC := $(HOME)/blis/include/blis

CC      := gcc
CFLAGS  := -O3 -I$(BLAS_INC) -m64 -mavx2 -std=c99 -ffp-contract=fast \
           -march=native -fopenmp -D_POSIX_C_SOURCE=200809L
LDFLAGS := -lpthread -m64 -lm -fopenmp

NREPEATS    := 3
NFIRST      := 48
NLAST_SMALL := 500
NLAST       := 1500
NINC        := 48

# single core, pinned (for multithreaded runs, edit this line)
RUN := OMP_NUM_THREADS=1 taskset -c 0

BUILD        := $(ROOT)/build
RESULTS      := $(ROOT)/results/$(notdir $(CURDIR))
DRIVER       := $(ROOT)/benchmark/driver.c
DRIVER_MCxKC := $(ROOT)/benchmark/driver_MCxKC.c
SUM_DRIVER   := $(ROOT)/benchmark/sum_driver.c
UTIL_SRC     := $(ROOT)/util/FLA_Clock.c $(ROOT)/util/MaxAbsDiff.c \
                $(ROOT)/util/RandomMatrix.c
COMMON_DEPS  := $(UTIL_SRC) $(MAKEFILE_LIST)
LINK_BLAS    := $(BLAS_LIB)

SMALL_RANGE := $(NREPEATS) $(NFIRST) $(NLAST_SMALL) $(NINC)
FULL_RANGE  := $(NREPEATS) $(NFIRST) $(NLAST) $(NINC)
SWEEP_RANGE := $(NREPEATS) 960 960 48

.DEFAULT_GOAL := help
.NOTPARALLEL:

# sources of the current target: its prerequisites minus COMMON_DEPS
SRCS = $(filter-out $(COMMON_DEPS),$^)
BIN  = $(BUILD)/$@.x

# compile SRCS, run the binary, and tail the result
# $(call run_bench,<defines>,<stdin>,<result name>,<tail flags>)
define run_bench
@mkdir -p $(BUILD) $(RESULTS)
$(CC) $(CFLAGS) $(1) $(SRCS) $(UTIL_SRC) $(LINK_BLAS) -o $(BIN) $(LDFLAGS)
echo "$(2)" | $(RUN) $(BIN) > $(RESULTS)/$(or $(3),$@).txt
tail $(4) $(RESULTS)/$(or $(3),$@).txt
endef

# $(call bench,<defines>,<stdin>[,<result name>])
bench = $(call run_bench,$(1),$(2),$(3),)

# $(call sweep,<defines>)
sweep = $(call run_bench,$(1) -D'SWEEP_MC_KC',$(SWEEP_RANGE),,-n 3)

help:
	@echo "usage: make all       (every target below except autotuning)"
	@echo "       make <target>  (targets: $(TARGETS))"
