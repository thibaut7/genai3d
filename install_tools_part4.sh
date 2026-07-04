#!/bin/bash
set -e
source ~/miniconda3/bin/activate
conda activate genai3d

echo "==== 5. Downgrading setuptools to fix tiny-cuda-nn pkg_resources issue ===="
pip install "setuptools<70.0.0" wheel ninja

echo "==== 6. Installation des dépendances Nerfstudio (tiny-cuda-nn) sans isolation pip ===="
pip install --no-build-isolation git+https://github.com/NVlabs/tiny-cuda-nn/#subdirectory=bindings/torch

echo "==== 7. Installation de Nerfstudio ===="
pip install nerfstudio

echo "==== Installation terminée avec succès ! ===="
