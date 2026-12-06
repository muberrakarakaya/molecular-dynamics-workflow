# 📔 Molecular Dynamics Learning Journal

## Day 1: GROMACS Fundamentals and System Preparation

### 🎯 Objective
Understand GROMACS file structures (.mdp, .top, .gro) and complete the initial system preparation pipeline (solvation, ionization, energy minimization) based on the Lemkul GROMACS tutorial.

### 📚 Theoretical Learnings
- **Force Field (amber99sb-ildn):** A mathematical model defining atomic interactions. We use AMBER99SB-ILDN, optimized for proteins, paired with the TIP3P water model.
- **pdb2gmx:** Converts raw PDB files into GROMACS format, adding missing hydrogens (`-ignh`) and generating the topology (`topol.top`).
- **Periodic Boundary Conditions (PBC):** We defined a dodecahedron box (`-bt dodecahedron`) with a 1.0 nm distance (`-d 1.0`) from the protein to the edge. This saves computational resources compared to a cubic box while preventing the protein from interacting with its own periodic image.
- **Solvation & Ionization:** `gmx solvate` fills the box with water. `gmx genion` replaces water molecules with Na+ and Cl- ions to neutralize the system and achieve a physiological salt concentration (0.15 M NaCl).
- **Energy Minimization (EM):** Before running dynamics, we must remove steric clashes. Using the `steep` (steepest descent) integrator, the system's potential energy is minimized. Success is indicated by a negative Potential Energy (\(E_{pot}\)) and a Maximum Force (\(F_{max}\)) below 1000 kJ mol⁻¹ nm⁻¹.

### 💻 Implementation Steps
1. Wrote 5 GROMACS parameter files (`.mdp`) for ions, minimization, NVT, NPT, and production.
2. Downloaded the CI2 protein structure (PDB: 2CI2, 83 amino acids - chosen for low RAM footprint).
3. Wrote `01_prepare_systems.sh` to automate topology generation, box definition, solvation, ionization, and minimization.
4. Executed the script for `system_A`.

### ❓ Notes & Questions
- Setting `nstxout-compressed = 10000` (every 20 ps) in production.mdp is crucial to prevent trajectory files from becoming too large for an 8GB RAM machine.
- Next step: Run the production MD and initiate the CADD pipeline.

### ✅ Status: Day 1 Completed.
