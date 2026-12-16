# Molecular Dynamics Workflow

A reproducible pipeline for setting up, running, and analyzing molecular dynamics simulations using GROMACS and MDAnalysis.

## Project Overview
This repository contains a complete workflow for simulating a soluble globular protein (Chymotrypsin Inhibitor 2, CI2, PDB: 2CI2). The goal is to demonstrate a robust MD pipeline, from system preparation to trajectory analysis.

## Project Status
- [x] Day 1: GROMACS parameters and system preparation (Energy Minimization).
- [x] Day 2: NVT/NPT Equilibration and launch of 100 ns Production MD.
- [ ] Day 3: Trajectory Analysis (RMSD, RMSF, PCA) - Pending simulation completion.
- [ ] Day 4: Replica comparison and statistical analysis.

## Simulation Details
- Protein: CI2 (83 amino acids, PDB: 2CI2)
- Force Field: AMBER99SB-ILDN
- Water Model: TIP3P
- Box: Dodecahedron, 1.0 nm solute-box distance
- Ions: 0.15 M NaCl (neutralized)
- Production: 100 ns (50,000,000 steps, 2 fs timestep)

## Current Results
- Energy Minimization: Converged with Fmax < 1000 in 759 steps.
- Equilibration: NVT and NPT completed successfully.
- Production MD: Currently running. Estimated completion: ~3 days.
- Stability Check (at ~30 ns): Backbone RMSD ~0.10 nm, Radius of Gyration (Rg) ~1.16 nm. The protein is highly stable and compact.

## Requirements
- GROMACS (2020 or newer)
- Python 3.10+ (MDAnalysis, NumPy, Matplotlib)
- Conda (for environment management)

## Setup Instructions
1. Clone this repository: git clone <your-repo-url>
2. Create the Conda environment: conda env create -f environment.yml
3. Activate the environment: conda activate cadd-md-env
4. Navigate to the scripts/ directory.

## Usage
To prepare a system:
    cd scripts/
    ./01_prepare_systems.sh 2CI2.pdb system_A

To run equilibration and production (in the background):
    nohup ./02_run_replicas.sh system_A > run_system_A.log 2>&1 &

---

## References

### Software and Tutorials
- Lemkul, J. A. (2024). Introductory Tutorials for Simulating Protein Dynamics with GROMACS. *J. Chem. Inf. Model.*
- GROMACS Documentation (2025.3). https://manual.gromacs.org/current/user-guide/cmdline.html
- GROMACS Documentation (2025.3). https://manual.gromacs.org/current/user-guide/index.html (DOI: 10.5281/zenodo.16992569)

### Protein Energy Network Analysis
- Serçinoğlu, O., Eke, T. E., and Özbek, P. (2026). i-gRINN: a next-generation web server for protein energy network analysis of heterogeneous biomolecular systems with natural language-based data exploration. *Nucleic Acids Research*, gkag516. https://doi.org/10.1093/nar/gkag516
