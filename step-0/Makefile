include ../common.mk

LINK_BLAS :=

TARGETS := sum_IJ sum_JI

# ---------------------

sum_IJ: $(SUM_DRIVER) Sum_IJ.c $(COMMON_DEPS)
	$(call bench,,10 256 4096 256)

# ---------------------

sum_JI: $(SUM_DRIVER) Sum_JI.c $(COMMON_DEPS)
	$(call bench,,10 256 4096 256)

# ---------------------

all: $(TARGETS)

.PHONY: help all $(TARGETS)
