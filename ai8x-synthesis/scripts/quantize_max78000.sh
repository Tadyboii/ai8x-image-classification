#!/bin/bash
# Generated Log folder during the Training
LOG_DIRECTORY="C:/Users/thady/OneDrive/Desktop/4th Year 1st Sem/187.1/Ai8x/ai8x-training/logs/2025.11.09-164155"

# Quantization for cats and dogs
python quantize.py "$LOG_DIRECTORY/qat_best.pth.tar" "$LOG_DIRECTORY/qat_best-quantized.pth.tar" --device MAX78000 -v "$@"

# Quantization for Key Word Spotting (example)
# python quantize.py "../ai8x-training/logs/2023.04.06-172201_kws/qat_best.pth.tar" "../ai8x-training/logs/2023.04.06-172201_kws/qat_best-q.pth.tar" --device MAX78000 -v "$@"

# Common Template for Quantize Scripts
# python quantize.py "../ai8x-training/logs/<your-log-folder>/qat_best.pth.tar" "../ai8x-training/logs/<your-log-folder>/qat_best-q.pth.tar" --device MAX78000 -v "$@"
