include ../common.mk

TARGETS := JI_P_Ger JPI_step2 PJI_step2 \
           JI_4x1Kernel JI_4x2Kernel JI_4x4Kernel JI_4x8Kernel JI_4x12Kernel \
           JI_8x1Kernel JI_8x2Kernel JI_8x4Kernel JI_8x6Kernel JI_8x8Kernel \
           JI_12x1Kernel JI_12x2Kernel JI_12x4Kernel JI_12x6Kernel

# ---------------------

JI_P_Ger: $(DRIVER) Gemm_JI_P_Ger.c Ger_J_Axpy.c Axpy.c $(COMMON_DEPS)
	$(call bench,,$(FULL_RANGE))

# ---------------------

JPI_step2: $(DRIVER) $(ROOT)/step-1/Gemm_JPI.c $(COMMON_DEPS)
	$(call bench,,$(FULL_RANGE),JPI)

# ---------------------

PJI_step2: $(DRIVER) $(ROOT)/step-1/Gemm_PJI.c $(COMMON_DEPS)
	$(call bench,,$(FULL_RANGE),PJI)

# ---------------------

JI_4x1Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_4x1Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=4' -D'NR=1',$(FULL_RANGE))

# ---------------------

JI_4x2Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_4x2Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=4' -D'NR=2',$(FULL_RANGE))

# ---------------------

JI_4x4Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_4x4Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=4' -D'NR=4',$(FULL_RANGE))

# ---------------------

JI_4x8Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_4x8Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=4' -D'NR=8',$(FULL_RANGE))

# ---------------------

JI_4x12Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_4x12Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=4' -D'NR=12',$(FULL_RANGE))

# ---------------------

JI_8x1Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_8x1Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=8' -D'NR=1',$(FULL_RANGE))

# ---------------------

JI_8x2Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_8x2Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=8' -D'NR=2',$(FULL_RANGE))

# ---------------------

JI_8x4Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_8x4Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=8' -D'NR=4',$(FULL_RANGE))

# ---------------------

JI_8x6Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_8x6Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=8' -D'NR=6',$(FULL_RANGE))

# ---------------------

JI_8x8Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_8x8Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=8' -D'NR=8',$(FULL_RANGE))

# ---------------------

JI_12x1Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_12x1Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=12' -D'NR=1',$(FULL_RANGE))

# ---------------------

JI_12x2Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_12x2Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=12' -D'NR=2',$(FULL_RANGE))

# ---------------------

JI_12x4Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_12x4Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=12' -D'NR=4',$(FULL_RANGE))

# ---------------------

JI_12x6Kernel: $(DRIVER) Gemm_JI_MRxNRKernel.c Gemm_12x6Kernel.c $(COMMON_DEPS)
	$(call bench,-D'MR=12' -D'NR=6',$(FULL_RANGE))

# ---------------------

all: $(TARGETS)

.PHONY: help all $(TARGETS)
