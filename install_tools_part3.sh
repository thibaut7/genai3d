#!/bin/bash
set -e
source ~/miniconda3/bin/activate

conda activate genai3d

echo "==== 5. Installation des dépendances Nerfstudio (tiny-cuda-nn) sans isolation pip ===="
pip install setuptools wheel ninja
pip install --no-build-isolation git+https://github.com/NVlabs/tiny-cuda-nn/#subdirectory=bindings/torch

echo "==== 6. Installation de Nerfstudio ===="
pip install nerfstudio

echo "==== Installation terminée avec succès ! ===="
