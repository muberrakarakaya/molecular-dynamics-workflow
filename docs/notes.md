# 📔 Molecular Dynamics Learning Journal

## Day 1: GROMACS Fundamentals & System Preparation

### 🎯 Objective
Understand GROMACS file structures and complete the initial system preparation (solvation, ionization, energy minimization) for the CI2 protein.

### 📚 Theoretical Learnings
- **Force Field (amber99sb-ildn):** Defines all bonded and non-bonded interactions. Optimized for proteins, paired with TIP3P water.
- **pdb2gmx:** Converts raw PDB to GROMACS format, adds missing hydrogens (`-ignh`), and generates topology.
- **Periodic Boundary Conditions (PBC):** Dodecahedron box (`-bt dodecahedron`) with 1.0 nm solute-box distance saves water molecules compared to a cube.
- **Energy Minimization (EM):** Removes steric clashes using the steepest descent algorithm. Success: negative potential energy and `Fmax < 1000 kJ mol⁻¹ nm⁻¹`.

### 💻 Implementation Steps
1. Wrote 5 GROMACS parameter files: `ions.mdp`, `minim.mdp`, `nvt.mdp`, `npt.mdp`, `production.mdp`.
2. Downloaded CI2 (PDB: 2CI2, 83 aa).
3. Wrote `01_prepare_systems.sh` to automate pdb2gmx, editconf, solvate, genion, and EM.
4. Ran the script for `system_A`.

### 📊 Results
Steepest Descents converged to Fmax < 1000 in 759 steps
Potential Energy  = -3.1290841e+05
Maximum force     =  9.9224219e+02

### ❓ Notes
- `nstxout-compressed = 10000` (20 ps) keeps trajectory files manageable for 8GB RAM.
- **Lesson Learned:** Relative paths (`../../data/`) broke when the script was run from `scripts/`. Fixed by computing `PROJECT_ROOT` dynamically with `BASH_SOURCE`.

### ✅ Status: Day 1 Completed.

---

## Day 2: Production MD Initiation

### 🎯 Objective
Run NVT and NPT equilibrations, then launch the 100 ns production MD in the background while working on the CADD pipeline.

### 📚 Theoretical Learnings
- **NVT Equilibration:** Constant Number, Volume, Temperature. Uses V-rescale thermostat to reach 300 K. Position restraints (`-DPOSRES`) keep the protein stable while solvent equilibrates.
- **NPT Equilibration:** Constant Number, Pressure, Temperature. Uses Parrinello-Rahman barostat to reach 1 bar and correct density.
- **Background Jobs:** Used `nohup` to run GROMACS in the background, allowing parallel work on CADD.

### 💻 Implementation Steps
1. Wrote `02_run_replicas.sh` to automate NVT → NPT → Production MD.
2. Launched the simulation:
   nohup ./02_run_replicas.sh system_A > run_system_A.log 2>&1 &
3. Monitored progress with `tail -f run_system_A.log`.

### 📊 Results
- NVT completed successfully.
- NPT completed successfully.
- Production MD started: **50,000,000 steps (100 ns)**.
- Estimated completion: **~3 days** (CPU-only execution on Apple Silicon).

### ❓ Notes
- Mac must remain plugged in and awake for the simulation to continue.
- While MD runs, CADD case study (GSK-3β) was initiated.

### ✅ Status: Day 2 Completed.

---

## Day 3 (Parallel): CADD Redocking Validation
- See CADD repo (`cadd-docking-pipeline`) for details.
- Summary: Redocking RMSD = 0.10 Å. Protocol validated.
