#!/bin/bash
# Usage: ./02_run_replicas.sh <system_name>

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

NAME=$1
WORKDIR="${PROJECT_ROOT}/simulations/${NAME}"

if [ -z "$NAME" ]; then
    echo "Error: Missing system name. Usage: ./02_run_replicas.sh <name>"
    exit 1
fi

cd ${WORKDIR}

echo ">>> 1. NVT Equilibration (100 ps)..."
gmx grompp -f "${PROJECT_ROOT}/mdps/nvt.mdp" -c em.gro -r em.gro -p topol.top -o nvt.tpr -maxwarn 1
gmx mdrun -v -deffnm nvt

echo ">>> 2. NPT Equilibration (100 ps)..."
gmx grompp -f "${PROJECT_ROOT}/mdps/npt.mdp" -c nvt.gro -t nvt.cpt -r nvt.gro -p topol.top -o npt.tpr -maxwarn 1
gmx mdrun -v -deffnm npt

echo ">>> 3. Production MD (100 ns)..."
gmx grompp -f "${PROJECT_ROOT}/mdps/production.mdp" -c npt.gro -t npt.cpt -p topol.top -o md.tpr -maxwarn 1
gmx mdrun -v -deffnm md

echo ">>> Simulation for ${NAME} complete!"
