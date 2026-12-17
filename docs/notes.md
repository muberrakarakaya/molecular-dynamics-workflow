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

---

## 13 December 2026: system_B Production MD Started

### Completed Tasks
- Created I56V and D64A mutants using PyMOL Mutagenesis Wizard.
- Identified residue numbering discrepancy in PDB 2CI2: literature I57 corresponds to PDB ILE56. Literature D54 has no direct counterpart; D64 selected as surface-exposed alternative.
- Energy minimization successful for both systems:
  - system_B (I56V): Fmax = 890.2, Potential Energy = -2.794 × 10^5 kJ/mol, 542 steps
  - system_C (D64A): Fmax = 986.8, Potential Energy = -2.800 × 10^5 kJ/mol, 632 steps

### Simulation Status
- system_B production MD: 100 ns, started 13 December ~19:00
- Estimated completion: 16 December ~06:00
- caffeinate process (PID 49169) prevents macOS sleep during simulation

### Key Notes
- Residue numbering in PDB 2CI2 differs from literature: I57 (literature) = ILE56 (PDB).
- I56V: hydrophobic core mutation, expected to destabilize protein.
- D64A: surface-exposed mutation, expected to have minimal structural impact.

### Next Steps
- [ ] 16 December: Run final_analysis_v3.py on system_B trajectory
- [ ] 16 December: Start system_C simulation
- [ ] Compare system_A (WT) vs system_B (I56V) RMSD, RMSF, PCA
- [ ] Write scientific report with all three systems

---

## 16 December 2026: system_B (I56V) Final Analysis

### Simulation Complete
- system_B (I56V) production MD: 100 ns completed successfully
- Estimated finish: 16 December 15:29

### Results (GROMACS-validated)
| Metric | system_A (WT) | system_B (I56V) |
|--------|---------------|-----------------|
| Mean RMSD | 0.125 +/- 0.027 nm | 0.121 +/- 0.017 nm |
| Max RMSD | 0.201 nm | 0.191 nm |
| Mean RMSF | 0.076 nm | 0.075 nm |
| Max RMSF | 0.375 nm (Res 19) | 0.312 nm (Res 19) |
| PC1 variance | 12.0% | 10.7% |
| PC2 variance | 6.5% | 7.4% |

### Key Observation
I56V mutation did NOT destabilize CI2 at 300 K over 100 ns. Both systems show nearly identical global stability metrics.

### Interpretation
- I56V is a conservative mutation (Ile -> Val, hydrophobic to hydrophobic).
- 100 ns may be too short to observe subtle destabilization effects.
- Destabilization events typically manifest at microsecond timescales or at higher temperatures.
- The temperature series (350 K, 400 K) will provide crucial contrast.

### Next Step
- Start system_C (D64A) simulation
- Compare all three systems at 300 K
- If no difference, proceed to temperature series (system_D, system_E)

---

## 16 December 2026: system_C Preparation (Corrected)

### Critical Bug Caught and Fixed
During mutation validation, detected that the first system_C preparation was actually a **double mutant (I56V + D64A)** instead of a single D64A mutant. This was caused by performing both mutations in the same PyMOL session.

### Fix Applied
- Regenerated 2CI2_D64A.pdb with only D64A mutation (verified: ILE 56, ALA 64)
- Re-prepared system_C from scratch

### Final Verification
| System | Total atoms | ILE count | Mutation |
|--------|:---:|:---:|:---|
| system_A (WT) | 1076 | 6 | — |
| system_B (I56V) | 1073 | 5 | ILE→VAL (-3) ✅ |
| system_C (D64A) | 1074 | 6 | ASP→ALA (-2) ✅ |

### Lesson Learned
Mutation validation requires multiple independent checks:
1. Residue type at mutation site (CA atom check)
2. Global residue composition (ILE/ASP/ALA counts)
3. Total atom count differences (consistent with mutation)
4. Topology verification (residue name in topol.top)

A single check (mutation site only) can miss unintended changes like double mutations.

### Next Step
- Launch system_C production MD tomorrow

---

## 16 December 2026: system_C Double Mutant Bug — Caught and Fixed

### What Happened
During preparation for the system_C simulation, a critical bug was discovered:
the mutant PDB file (2CI2_D64A.pdb) originally contained **both** mutations
(I56V and D64A), making it a double mutant rather than the intended single-point mutant.

### How It Was Discovered
Inspecting residue 56 and 64 with PyMOL `iterate` commands revealed that
2CI2_D64A.pdb had VAL at position 56 (should have been ILE).

### Fix Applied
The PDB was regenerated in PyMOL with only the D64A mutation.
Verification confirmed:
- 2CI2_D64A.pdb: position 56 = ILE (WT), position 64 = ALA (mutant) ✓
- 2CI2_I56V.pdb: position 56 = VAL (mutant), position 64 = ASP (WT) ✓

### Impact on Simulations
- No system_C production MD was run on the incorrect structure.
- System_C simulation will start on 17 December with the corrected single-mutant PDB.
- A re-verification of the minimization output (em.gro) is planned to confirm
  the corrected PDB was used.

### Lesson Learned
Always verify mutant structures after PyMOL mutagenesis — especially when
creating multiple mutants in the same PyMOL session. The `iterate` command
is a reliable check.

---

## References

### Molecular Dynamics Software and Analysis Tools

[1] Lemkul, J. A. (2024). Introductory Tutorials for Simulating Protein Dynamics with GROMACS. *Journal of Chemical Information and Modeling*.

[2] GROMACS Documentation - Command-line reference. *GROMACS 2025.3 documentation*, https://manual.gromacs.org/current/user-guide/cmdline.html

[3] GROMACS Documentation - User guide. *GROMACS 2025.3 documentation*, https://manual.gromacs.org/current/user-guide/index.html DOI: 10.5281/zenodo.16992569

### Protein Energy Network Analysis

[4] Serçinoğlu, O., Eke, T. E., and Özbek, P. (2026). i-gRINN: a next-generation web server for protein energy network analysis of heterogeneous biomolecular systems with natural language-based data exploration. *Nucleic Acids Research*, gkag516. https://doi.org/10.1093/nar/gkag516

---

## 17 December 2026: system_C (D64A) Simulation Started

### Pre-Simulation Verification
- `em.gro` verified with correct single-mutant sequence:
  - Residue 56 = ILE (WT) ✓
  - Residue 64 = ALA (mutant) ✓
- No VAL at position 56, no ASP at position 64
- Double-mutant bug fully corrected before minimization

### Simulation Launch
- `caffeinate` started to prevent macOS sleep
- `system_C` production MD (100 ns) launched at ~[TIME]
- Estimated completion: ~20 December 2026

### Next Steps
- [ ] 20 December: Run final_analysis_v3.py on system_C
- [ ] 20 December: Prepare i-gRINN input files (md_20_100ns_191frames.xtc)
- [ ] 21 December: i-gRINN PEN analysis for system_C
- [ ] 21-22 December: Three-way comparison (system_A vs system_B vs system_C)
