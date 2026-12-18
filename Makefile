STEPS := step-0 step-1 step-2 step-3

POST-2 := blas-subroutines-and-loop-orderings
POST-3 := register-blocking-and-micro-kernel
POST-4 := cache-blocking-and-packing-loops

R0 := results/step-0
R1 := results/step-1
R2 := results/step-2
R3 := results/step-3

DP2 := diagrams/post-2
DP3 := diagrams/post-3
DP4 := diagrams/post-4

PLOT_SUM  := python3 benchmark/plot_sum.py
PLOT_GEMM := python3 benchmark/plot_gemm.py
PLOT_MCKC := python3 benchmark/plot_mc_kc.py

# ryzen 7 7735HS, boost off: 3.2 GHz * 16 DP flops/cycle, 32K L1d, 512K L2
PEAK  := --peak 51.2
CACHE := --l1 32 --l2 512

WRITEUPS := $(HOME)/writeups

.DEFAULT_GOAL := help
.NOTPARALLEL:

help:
	@echo "usage: make bench | plot | copy   (every step, no autotuning)"
	@echo "       make step-<N>       (bench + plot + copy for one step)"
	@echo "       make bench-step-<N> | plot-step-<N> | copy-step-<N>"
	@echo "       make autotune-unpacked | autotune-packed"
	@echo "                           (MC x KC sweep + its plot + copy)"
	@echo "       make bench-autotune-<kind> | plot-autotune-<kind> |"
	@echo "            copy-autotune-<kind>"
	@echo "       make copy-diagrams   (diagrams/post-<N> -> writeups)"
	@echo "       make -C step-<N> <target>   (a single benchmark)"
	@echo "       make clean"

# ---------------------

bench: $(addprefix bench-,$(STEPS))
plot:  $(addprefix plot-,$(STEPS))
copy:  $(addprefix copy-,$(STEPS))

$(STEPS): step-%: bench-step-% plot-step-% copy-step-%

# ---------------------

bench-step-0:
	$(MAKE) -C step-0 all

bench-step-1:
	$(MAKE) -C step-1 all

bench-step-2:
	$(MAKE) -C step-2 all

bench-step-3:
	$(MAKE) -C step-3 all

# ---------------------

plot-step-0:
	$(PLOT_SUM) $(R0)/sum_IJ.txt $(R0)/sum_JI.txt \
	  --labels "IJ" "JI" --logy -o $(R0)/sum.png

plot-step-1:
	$(PLOT_GEMM) $(R1)/IJP.txt $(R1)/IPJ.txt $(R1)/JIP.txt \
	  $(R1)/JPI.txt $(R1)/PIJ.txt $(R1)/PJI.txt \
	  --labels IJP IPJ JIP JPI PIJ PJI -o $(R1)/orderings.png

plot-step-2:
	$(PLOT_GEMM) $(R2)/JPI.txt $(R2)/PJI.txt $(R2)/JI_P_Ger.txt \
	  --labels JPI PJI JI_P_Ger -o $(R2)/ger.png
	$(PLOT_GEMM) $(R2)/JPI.txt $(R2)/JI_P_Ger.txt $(R2)/JI_4x4Kernel.txt \
	  --labels JPI JI_P_Ger JI_4x4Kernel $(PEAK) -o $(R2)/kernel.png
	$(PLOT_GEMM) $(R2)/JI_4x1Kernel.txt $(R2)/JI_4x2Kernel.txt \
	  $(R2)/JI_4x4Kernel.txt $(R2)/JI_4x8Kernel.txt \
	  $(R2)/JI_4x12Kernel.txt \
	  --labels 4x1 4x2 4x4 4x8 4x12 $(PEAK) -o $(R2)/segment_mr4.png
	$(PLOT_GEMM) $(R2)/JI_8x1Kernel.txt $(R2)/JI_8x2Kernel.txt \
	  $(R2)/JI_8x4Kernel.txt $(R2)/JI_8x6Kernel.txt $(R2)/JI_8x8Kernel.txt \
	  --labels 8x1 8x2 8x4 8x6 8x8 $(PEAK) -o $(R2)/segment_mr8.png
	$(PLOT_GEMM) $(R2)/JI_12x1Kernel.txt $(R2)/JI_12x2Kernel.txt \
	  $(R2)/JI_12x4Kernel.txt $(R2)/JI_12x6Kernel.txt \
	  --labels 12x1 12x2 12x4 12x6 $(PEAK) -o $(R2)/segment_mr12.png
	$(PLOT_GEMM) $(R2)/JI_4x4Kernel.txt $(R2)/JI_12x4Kernel.txt \
	  $(R2)/JI_8x6Kernel.txt \
	  --labels "4x4" "12x4" "8x6" $(PEAK) -o $(R2)/kernels.png

plot-step-3:
	$(PLOT_GEMM) $(R2)/JI_8x6Kernel.txt $(R3)/IJP_JI_8x6Kernel.txt \
	  $(R3)/IPJ_JI_8x6Kernel.txt $(R3)/JIP_JI_8x6Kernel.txt \
	  $(R3)/JPI_JI_8x6Kernel.txt $(R3)/PIJ_JI_8x6Kernel.txt \
	  $(R3)/PJI_JI_8x6Kernel.txt \
	  --labels "JI_8x6 (no blocking)" IJP IPJ JIP JPI PIJ PJI $(PEAK) \
	  -o $(R3)/blocking_gain.png
	$(PLOT_GEMM) $(R2)/JI_8x6Kernel.txt $(R3)/PIJ_JI_8x6Kernel.txt \
	  $(R3)/PI_JI_8x6Kernel.txt \
	  --labels "JI_8x6" "PIJ_JI_8x6" "PI_JI_8x6" $(PEAK) -o $(R3)/pi_ji.png
	$(PLOT_GEMM) $(R3)/PI_JI_8x6Kernel.txt $(R3)/PI_JI_8x6_tuned.txt \
	  --labels "MC=KC=144" "MC=504, KC=44" $(PEAK) -o $(R3)/tuned.png
	$(PLOT_GEMM) $(R2)/JI_8x6Kernel.txt $(R3)/PI_JI_8x6_tuned.txt \
	  $(R3)/Five_Loops_Packed_8x6_untuned.txt \
	  --labels "JI_8x6" "PI_JI_8x6 (unpacked, MC=504 KC=44)" \
	  "Five loops packed (MC=504 KC=44)" $(PEAK) -o $(R3)/packing.png
	$(PLOT_GEMM) $(R2)/JI_8x6Kernel.txt $(R3)/PI_JI_8x6_tuned.txt \
	  $(R3)/Five_Loops_Packed_8x6_untuned.txt \
	  $(R3)/Five_Loops_Packed_8x6_tuned.txt \
	  --labels "JI_8x6" "PI_JI_8x6 (unpacked, MC=504 KC=44)" \
	  "Five loops packed (MC=504 KC=44)" \
	  "Five loops packed (MC=192 KC=120)" $(PEAK) \
	  -o $(R3)/packing_tuned.png

# ---------------------

copy-diagrams:
	cp $(DP2)/IJ-JI.png $(WRITEUPS)/$(POST-2)/static/
	cp $(DP3)/simple-memory-model.png $(DP3)/scalar-vector-registers.png \
	  $(DP3)/gemm-ger-blocks.png $(DP3)/gemm-tile-ger.png \
	  $(DP3)/gemm-stream-micro-panels.png $(DP3)/gemm-micro-impl.png \
	  $(WRITEUPS)/$(POST-3)/static/
	cp $(DP4)/complete-memory-model.png $(DP4)/ji4x4-[1-4].png \
	  $(DP4)/five-loops-unpacked-overview.png \
	  $(DP4)/five-loops-unpacked-[1-5].png $(DP4)/unpacked-cache-block.png \
	  $(DP4)/packing-a.jpg $(DP4)/packing-aip.png \
	  $(DP4)/packing-b.jpg $(DP4)/packing-bpj.png \
	  $(DP4)/five-loops-packed-[1-5].png $(WRITEUPS)/$(POST-4)/static/

copy-step-0:
	cp $(R0)/sum.png $(WRITEUPS)/$(POST-2)/static/

copy-step-1:
	cp $(R1)/orderings.png $(WRITEUPS)/$(POST-2)/static/

copy-step-2:
	cp $(R2)/ger.png $(R2)/kernel.png $(R2)/kernels.png \
	  $(R2)/segment_mr4.png $(R2)/segment_mr8.png $(R2)/segment_mr12.png \
	  $(WRITEUPS)/$(POST-3)/static/

copy-step-3:
	cp $(R3)/blocking_gain.png $(R3)/pi_ji.png $(R3)/tuned.png \
	  $(R3)/packing.png $(R3)/packing_tuned.png $(WRITEUPS)/$(POST-4)/static/

# ---------------------

AUTOTUNE := autotune-unpacked autotune-packed

$(AUTOTUNE): autotune-%: bench-autotune-% plot-autotune-% copy-autotune-%

bench-autotune-unpacked:
	$(MAKE) -C step-3 PI_JI_8x6_MCxKC

bench-autotune-packed:
	$(MAKE) -C step-3 Five_Loops_Packed_8x6_MCxKC

plot-autotune-unpacked:
	$(PLOT_MCKC) $(R3)/PI_JI_8x6_MCxKC.txt $(CACHE) -o $(R3)/mc_kc.png

plot-autotune-packed:
	$(PLOT_MCKC) $(R3)/Five_Loops_Packed_8x6_MCxKC.txt $(CACHE) \
	  -o $(R3)/mc_kc_packed.png

copy-autotune-unpacked:
	cp $(R3)/mc_kc.png $(WRITEUPS)/$(POST-4)/static/

copy-autotune-packed:
	cp $(R3)/mc_kc_packed.png $(WRITEUPS)/$(POST-4)/static/

# ---------------------

clean:
	rm -rf build
	find . -name '*.o' -delete

.PHONY: help bench plot copy copy-diagrams clean $(STEPS) \
        $(addprefix bench-,$(STEPS)) $(addprefix plot-,$(STEPS)) \
        $(addprefix copy-,$(STEPS)) \
        $(AUTOTUNE) $(addprefix bench-,$(AUTOTUNE)) \
        $(addprefix plot-,$(AUTOTUNE)) $(addprefix copy-,$(AUTOTUNE))
