#!/bin/sh
MODEL="ai85cdnet"
DATASET="guitar_vs_violin"
QUANTIZED_MODEL="C:/Users/thady/OneDrive/Desktop/4th Year 1st Sem/187.1/Ai8x/ai8x-training/logs/2025.11.09-164155/qat_best-quantized.pth.tar"

# evaluate scripts for cats vs dogs
python train.py --model $MODEL --dataset $DATASET --confusion --evaluate --exp-load-weights-from "$QUANTIZED_MODEL"  -8 --save-sample 1 --enable-tensorboard --device MAX78000 "$@"

#evaluate scripts for kws
# python train.py --model $MODEL --dataset $DATASET --confusion --evaluate --exp-load-weights-from $QUANTIZED_MODEL -8 --save-sample 1 --device MAX78000 "$@"

