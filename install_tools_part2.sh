#!/bin/bash
set -e
source ~/miniconda3/bin/activate
conda activate genai3d

echo "==== 4.5. Correction : Installation Toolkit CUDA et Setuptools ===="
conda install -y -c "nvidia/label/cuda-12.1.0" cuda-toolkit
pip install setuptools wheel

echo "==== 5. Installation des dépendances Nerfstudio (tiny-cuda-nn) ===="
pip install ninja git+https://github.com/NVlabs/tiny-cuda-nn/#subdirectory=bindings/torch

echo "==== 6. Installation de Nerfstudio ===="
pip install nerfstudio

echo "==== Installation terminée avec succès ! ===="
