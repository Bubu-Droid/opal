include ../common.mk

BENCHES := IJP_JI_8x6Kernel IPJ_JI_8x6Kernel JIP_JI_8x6Kernel \
           JPI_JI_8x6Kernel PIJ_JI_8x6Kernel PJI_JI_8x6Kernel \
           PI_JI_8x6Kernel PI_JI_8x6_tuned Five_Loops_Packed_8x6_untuned \
           Five_Loops_Packed_8x6_tuned

# autotuning sweeps over MC and KC: slow, so kept out of `all`
SWEEPS  := PI_JI_8x6_MCxKC Five_Loops_Packed_8x6_MCxKC

TARGETS := $(BENCHES) $(SWEEPS)

DEFS   := -D'MR=8' -D'NR=6'
KERNEL := $(ROOT)/step-2/Gemm_8x6Kernel.c
PACKED := Gemm_Five_Loops_Packed_MRxNRKernel.c PackA.c PackB.c \
          Gemm_8x6Kernel_Packed.c

# ---------------------

IJP_JI_8x6Kernel: $(DRIVER) Gemm_IJP_JI_MRxNRKernel.c $(KERNEL) \
                  $(COMMON_DEPS)
	$(call bench,$(DEFS),$(FULL_RANGE))

# ---------------------

IPJ_JI_8x6Kernel: $(DRIVER) Gemm_IPJ_JI_MRxNRKernel.c $(KERNEL) \
                  $(COMMON_DEPS)
	$(call bench,$(DEFS),$(FULL_RANGE))

# ---------------------

JIP_JI_8x6Kernel: $(DRIVER) Gemm_JIP_JI_MRxNRKernel.c $(KERNEL) \
                  $(COMMON_DEPS)
	$(call bench,$(DEFS),$(FULL_RANGE))

# ---------------------

JPI_JI_8x6Kernel: $(DRIVER) Gemm_JPI_JI_MRxNRKernel.c $(KERNEL) \
                  $(COMMON_DEPS)
	$(call bench,$(DEFS),$(FULL_RANGE))

# ---------------------

PIJ_JI_8x6Kernel: $(DRIVER) Gemm_PIJ_JI_MRxNRKernel.c $(KERNEL) \
                  $(COMMON_DEPS)
	$(call bench,$(DEFS),$(FULL_RANGE))

# ---------------------

PJI_JI_8x6Kernel: $(DRIVER) Gemm_PJI_JI_MRxNRKernel.c $(KERNEL) \
                  $(COMMON_DEPS)
	$(call bench,$(DEFS),$(FULL_RANGE))

# ---------------------

PI_JI_8x6Kernel: $(DRIVER) Gemm_PI_JI_MRxNRKernel.c $(KERNEL) $(COMMON_DEPS)
	$(call bench,$(DEFS),$(FULL_RANGE))

# ---------------------

PI_JI_8x6_MCxKC: $(DRIVER_MCxKC) Gemm_PI_JI_MRxNRKernel.c $(KERNEL) \
                 $(COMMON_DEPS)
	$(call sweep,$(DEFS))

# ---------------------

PI_JI_8x6_tuned: $(DRIVER) Gemm_PI_JI_MRxNRKernel.c $(KERNEL) $(COMMON_DEPS)
	$(call bench,$(DEFS) -D'MC=504' -D'KC=44',$(FULL_RANGE))

# ---------------------

Five_Loops_Packed_8x6_untuned: $(DRIVER) $(PACKED) $(COMMON_DEPS)
	$(call bench,$(DEFS) -D'MC=504' -D'KC=44' -D'NC=2016',$(FULL_RANGE))

# ---------------------

Five_Loops_Packed_8x6_tuned: $(DRIVER) $(PACKED) $(COMMON_DEPS)
	$(call bench,$(DEFS) -D'MC=192' -D'KC=120' -D'NC=2016',$(FULL_RANGE))

# ---------------------

Five_Loops_Packed_8x6_MCxKC: $(DRIVER_MCxKC) $(PACKED) $(COMMON_DEPS)
	$(call sweep,$(DEFS))

# ---------------------

all: $(BENCHES)

.PHONY: help all $(TARGETS)
