# GenAI3D

Proof of concept for building a 3D digital twin of a real articulated object from video, with a first focus on a book captured in the real world.

The project is designed as a research-oriented prototype for a PhD application on articulated object modeling, 3D reconstruction, and digital twins.

## Objective

The long-term goal is not only to reconstruct a photorealistic 3D object, but to obtain a more structured digital model that can support:

- 3D reconstruction from real image/video captures
- separation of fixed and moving parts
- articulated motion modeling
- future integration of physics-informed constraints

The current proof of concept uses a rigid book as the first articulated object.

## Current Status

### Phase 1: Data acquisition

Completed.

- Smartphone video of a real book acquired
- Frames extracted from video
- Camera poses estimated with `COLMAP` through `Nerfstudio`
- Sparse point cloud successfully generated

According to the current project log:

- 318 frames were extracted
- 312 frames were successfully matched by COLMAP
- pose estimation success rate is about 98.11%

### Phase 2: Static 3DGS baseline

In progress.

- A baseline reconstruction pipeline with `3D Gaussian Splatting` (`splatfacto` in Nerfstudio) has been launched
- The goal of this phase is to validate that the object appearance can be reconstructed correctly before moving to segmentation and articulated modeling

## Research Direction

This project is motivated by a limitation of standard NeRF / 3DGS-style methods: they often reconstruct a scene as a single visual entity, without explicitly separating:

- object vs environment
- fixed part vs moving part
- geometry vs appearance
- visual motion vs physically meaningful articulation

The intended next steps are therefore:

1. isolate the book from the background
2. separate the fixed and moving components
3. model the hinge motion explicitly
4. move toward a hybrid reconstruction constrained by articulation physics

## Tech Stack

- Python 3.10
- PyTorch
- CUDA 12.1
- COLMAP
- Nerfstudio
- 3D Gaussian Splatting (`splatfacto`)

## Repository Structure

```text
.
├── README.md
├── rapport.md                  # Project log and technical decisions
├── roadmap.md                  # POC roadmap
├── video1.mp4                  # First real capture
├── video2.mp4                  # Additional capture
├── dataset_video1/             # Processed dataset from video1
│   ├── images/                 # Extracted frames
│   ├── images_2/ images_4/ images_8/
│   ├── colmap/                 # COLMAP outputs
│   ├── sparse_pc.ply
│   └── transforms.json
├── outputs/                    # Nerfstudio training outputs
├── Splatfacto_GenAI3D_Colab.ipynb
└── install_tools*.sh           # Environment setup attempts and fixes
```

## Setup Notes

The environment setup required several practical adjustments:

- use `COLMAP` from `conda-forge` rather than a system package
- use a `COLMAP` version compatible with Nerfstudio scripts
- avoid relying on `tiny-cuda-nn` for this project path
- work around CUDA compiler incompatibilities by using an older GCC toolchain in the Conda environment

The detailed setup history is documented in [rapport.md](./rapport.md).

## Typical Workflow

### 1. Activate the environment

```bash
conda activate genai3d
```

### 2. Process a video into a Nerfstudio dataset

Example workflow:

```bash
ns-process-data video \
  --data video1.mp4 \
  --output-dir dataset_video1
```

### 3. Train a static 3DGS baseline

```bash
ns-train splatfacto --data dataset_video1
```

### 4. Inspect outputs

Training runs are stored under:

```text
outputs/<dataset-or-run-name>/splatfacto/<timestamp>/
```

Large output artifacts can also be accessed here:

- https://drive.google.com/drive/folders/1WekLgW08ThN5HpWWl0-2zpHYF2fmO4t0?usp=sharing

## Known Constraints

- GPU memory is limited to 6 GB VRAM on the current machine
- input images may need downsampling to avoid out-of-memory errors
- reflective, transparent, or highly curved surfaces remain difficult for current 3DGS pipelines
- articulated structure is not yet explicitly modeled in the baseline phase

## Next Steps

- validate the static splat reconstruction quality
- export and inspect Gaussian parameters
- remove background geometry
- cluster or segment the book into fixed and mobile parts
- introduce a constrained articulation model for hinge rotation
- explore a physics-informed loss for motion consistency

## Notes

This repository currently mixes:

- research notes
- environment setup scripts
- raw/processed experimental data
- training outputs

It should be considered an active prototype rather than a polished software package.
