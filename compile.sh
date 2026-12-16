#!/usr/bin/env bash

compile=true
plot=true
move=true

compile_step_0=true
compile_step_1=true
compile_step_2=true
compile_step_3=true

plot_step_0=true
plot_step_1=true
plot_step_2=true
plot_step_3=true

move_step_0=true
move_step_1=true
move_step_2=true
move_step_3=true

if $compile; then
  # compile source files for step-0
  if $compile_step_0; then
    make sum_JI
    make sum_IJ
  fi
  # compile source files for step-1
  if $compile_step_1; then
    make IJP
    make IPJ
    make JIP
    make JPI
    make PIJ
    make PJI
  fi
  # compile source files for step-2
  if $compile_step_2; then
    make JI_P_Ger NLAST_SMALL=1500
    make JPI NLAST_SMALL=1500
    make JI_4x1Kernel
    make JI_4x2Kernel
    make JI_4x4Kernel
    make JI_4x8Kernel
    make JI_4x12Kernel
    make JI_8x1Kernel
    make JI_8x2Kernel
    make JI_8x4Kernel
    make JI_8x6Kernel
    make JI_8x8Kernel
    make JI_12x1Kernel
    make JI_12x2Kernel
    make JI_12x4Kernel
    make JI_12x6Kernel
  fi
  # compile source files for step-3
  if $compile_step_3; then
    make IJP_JI_8x6Kernel
    make IPJ_JI_8x6Kernel
    make JIP_JI_8x6Kernel
    make JPI_JI_8x6Kernel
    make PIJ_JI_8x6Kernel
    make PJI_JI_8x6Kernel
    make PI_JI_8x6Kernel
  fi
fi

if $plot; then
  # compile plots for step-0
  if $plot_step_0; then
    python3 benchmark/plot_sum.py results/sum_IJ.txt results/sum_JI.txt --labels "IJ" "JI" --logy -o results/step-0/sum.png
  fi
  # compile plots for step-1
  if $plot_step_1; then
    python3 benchmark/plot_gemm.py results/IJP.txt results/IPJ.txt results/JIP.txt results/JPI.txt results/PIJ.txt results/PJI.txt --labels IJP IPJ JIP JPI PIJ PJI -o results/step-1/orderings.png
  fi
  # compile plots for step-2
  if $plot_step_2; then
    python3 benchmark/plot_gemm.py results/JPI.txt results/PJI.txt results/JI_P_Ger.txt --labels JPI PJI JI_P_Ger -o results/step-2/ger.png
    python3 benchmark/plot_gemm.py results/JPI.txt results/JI_P_Ger.txt results/JI_4x4Kernel.txt --labels JPI JI_P_Ger JI_4x4Kernel --peak 51.2 -o results/step-2/kernel.png
    python3 benchmark/plot_gemm.py results/JI_4x1Kernel.txt results/JI_4x2Kernel.txt results/JI_4x4Kernel.txt results/JI_4x8Kernel.txt results/JI_4x12Kernel.txt --labels 4x1 4x2 4x4 4x8 4x12 --peak 51.2 -o results/step-2/segment_mr4.png
    python3 benchmark/plot_gemm.py results/JI_8x1Kernel.txt results/JI_8x2Kernel.txt results/JI_8x4Kernel.txt results/JI_8x6Kernel.txt results/JI_8x8Kernel.txt --labels 8x1 8x2 8x4 8x6 8x8 --peak 51.2 -o results/step-2/segment_mr8.png
    python3 benchmark/plot_gemm.py results/JI_12x1Kernel.txt results/JI_12x2Kernel.txt results/JI_12x4Kernel.txt results/JI_12x6Kernel.txt --labels 12x1 12x2 12x4 12x6 --peak 51.2 -o results/step-2/segment_mr12.png
    python3 benchmark/plot_gemm.py results/JI_4x4Kernel.txt results/JI_12x4Kernel.txt results/JI_8x6Kernel.txt --labels "4x4" "12x4" "8x6" --peak 51.2 -o results/step-2/kernels.png
  fi
  # compile plots for step-3
  if $plot_step_3; then
    python3 benchmark/plot_gemm.py results/JI_8x6Kernel.txt results/IJP_JI_8x6Kernel.txt results/IPJ_JI_8x6Kernel.txt results/JIP_JI_8x6Kernel.txt results/JPI_JI_8x6Kernel.txt results/PIJ_JI_8x6Kernel.txt results/PJI_JI_8x6Kernel.txt --labels "JI_8x6 (no blocking)" IJP IPJ JIP JPI PIJ PJI --peak 51.2 -o results/step-3/blocking_gain.png
    python3 benchmark/plot_gemm.py results/JI_8x6Kernel.txt results/PIJ_JI_8x6Kernel.txt results/PI_JI_8x6Kernel.txt --labels "JI_8x6" "PIJ_JI_8x6" "PI_JI_8x6" --peak 51.2 -o results/step-3/pi_ji.png
  fi
fi

if $move; then
  # move plots for step-0
  if $move_step_0; then
    cp results/step-0/sum.png ~/writeups/post-2/static/
  fi
  # move plots for step-1
  if $move_step_1; then
    cp results/step-1/orderings.png ~/writeups/post-2/static/
  fi
  # move plots for step-2
  if $move_step_2; then
    cp results/step-2/ger.png ~/writeups/post-3/static/
    cp results/step-2/kernel.png ~/writeups/post-3/static/
    cp results/step-2/kernels.png ~/writeups/post-3/static/
    cp results/step-2/segment_mr4.png ~/writeups/post-3/static/
    cp results/step-2/segment_mr8.png ~/writeups/post-3/static/
    cp results/step-2/segment_mr12.png ~/writeups/post-3/static/
  fi
  # move plots for step-3
  if $move_step_3; then
    cp results/step-3/blocking_gain.png ~/writeups/post-4/static/
    cp results/step-3/pi_ji.png ~/writeups/post-4/static/

  fi
fi
