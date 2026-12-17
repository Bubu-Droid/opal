include ../common.mk

TARGETS := IJP IPJ JIP JPI PIJ PJI

# ---------------------

IJP: $(DRIVER) Gemm_IJP.c $(COMMON_DEPS)
	$(call bench,,$(SMALL_RANGE))

# ---------------------

IPJ: $(DRIVER) Gemm_IPJ.c $(COMMON_DEPS)
	$(call bench,,$(SMALL_RANGE))

# ---------------------

JIP: $(DRIVER) Gemm_JIP.c $(COMMON_DEPS)
	$(call bench,,$(SMALL_RANGE))

# ---------------------

JPI: $(DRIVER) Gemm_JPI.c $(COMMON_DEPS)
	$(call bench,,$(SMALL_RANGE))

# ---------------------

PIJ: $(DRIVER) Gemm_PIJ.c $(COMMON_DEPS)
	$(call bench,,$(SMALL_RANGE))

# ---------------------

PJI: $(DRIVER) Gemm_PJI.c $(COMMON_DEPS)
	$(call bench,,$(SMALL_RANGE))

# ---------------------

all: $(TARGETS)

.PHONY: help all $(TARGETS)
