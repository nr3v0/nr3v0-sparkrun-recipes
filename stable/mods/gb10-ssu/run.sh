#!/bin/bash

# Copy the files to the SSU area
set -e
#cd $WORKSPACE_DIR

pip install flashinfer-python flashinfer-cubin
pip install flashinfer-jit-cache --index-url https://flashinfer.ai/whl/cu130 --no-deps

# Locate the installed vllm package, whatever Python version the image has.
VLLM_DIR="$(python3 -c 'import importlib.util; print(importlib.util.find_spec("vllm").submodule_search_locations[0])')"

cp "$VLLM_DIR/model_executor/layers/mamba/ops/configs/selective_state_update/headdim=64,dstate=128,device_name=NVIDIA_B200,cache_dtype=float32.json" "$VLLM_DIR/model_executor/layers/mamba/ops/configs/selective_state_update/headdim=64,dstate=128,device_name=NVIDIA_GB10,cache_dtype=float32.json"
cp "$VLLM_DIR/model_executor/layers/mamba/ops/configs/selective_state_update/headdim=64,dstate=128,device_name=NVIDIA_B200,cache_dtype=float16.json" "$VLLM_DIR/model_executor/layers/mamba/ops/configs/selective_state_update/headdim=64,dstate=128,device_name=NVIDIA_GB10,cache_dtype=float16.json"
