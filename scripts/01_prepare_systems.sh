#!/bin/bash
# Usage: ./01_prepare_systems.sh <pdb_file> <system_name>
# Example: ./01_prepare_systems.sh 2CI2.pdb system_A

# Determine the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

PDB=$1
NAME=$2
WORKDIR="${PROJECT_ROOT}/simulations/${NAME}"

if [ -z "$PDB" ] || [ -z "$NAME" ]; then
    echo "Error: Missing arguments. Usage: ./01_prepare_systems.sh <pdb> <name>"
    exit 1
fi

mkdir -p ${WORKDIR}
cd ${WORKDIR}

echo ">>> 1. PDB2GMX: Generating topology and processed structure..."
gmx pdb2gmx -f "${PROJECT_ROOT}/data/raw/${PDB}" -o processed.gro -water tip3p -ff amber99sb-ildn -ignh

echo ">>> 2. Defining box and adding solvent..."
gmx editconf -f processed.gro -o boxed.gro -c -d 1.0 -bt dodecahedron
gmx solvate -cp boxed.gro -cs spc216.gro -o solvated.gro -p topol.top

echo ">>> 3. Adding ions (0.15 M NaCl) to neutralize the system..."
gmx grompp -f "${PROJECT_ROOT}/mdps/ions.mdp" -c solvated.gro -p topol.top -o ions.tpr -maxwarn 1
echo "SOL" | gmx genion -s ions.tpr -o ionized.gro -p topol.top -pname NA -nname CL -neutral -conc 0.15

echo ">>> 4. Running Energy Minimization..."
gmx grompp -f "${PROJECT_ROOT}/mdps/minim.mdp" -c ionized.gro -p topol.top -o em.tpr
gmx mdrun -v -deffnm em

echo ">>> Preparation for ${NAME} complete. Check ${WORKDIR}/em.log for convergence."
