#!/bin/bash
set -e

# Initialisation de Conda (qui est déjà installé)
source ~/miniconda3/bin/activate

echo "==== 1. Acceptation des conditions d'utilisation Conda ===="
conda tos accept --override-channels --channel https://repo.anaconda.com/pkgs/main
conda tos accept --override-channels --channel https://repo.anaconda.com/pkgs/r

echo "==== 2. Création de l'environnement virtuel genai3d ===="
conda create -y -n genai3d python=3.10
conda activate genai3d

echo "==== 3. Installation de COLMAP (version stable Conda) ===="
conda install -y -c conda-forge colmap

echo "==== 4. Installation de PyTorch (CUDA 12.1) ===="
python -m pip install --upgrade pip
pip install torch torchvision --index-url https://download.pytorch.org/whl/cu121

echo "==== 5. Installation des dépendances Nerfstudio (tiny-cuda-nn) ===="
pip install ninja git+https://github.com/NVlabs/tiny-cuda-nn/#subdirectory=bindings/torch

echo "==== 6. Installation de Nerfstudio ===="
pip install nerfstudio

echo "==== Installation terminée avec succès ! ===="
