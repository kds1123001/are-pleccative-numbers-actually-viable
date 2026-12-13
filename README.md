# Are Pleccative Numbers Actually Viable?

[![Paper](https://img.shields.io/badge/Paper-PDF-b31b1b.svg)](./main_research_paper.pdf)
[![Field](https://img.shields.io/badge/Math-Abstract%20Algebra-blue.svg)](#overview)
[![Status](https://img.shields.io/badge/Status-Active%20Research-brightgreen.svg)](#repository-contents)
[![CI](https://github.com/kds1123001/are-pleccative-numbers-actually-viable/actions/workflows/ci.yml/badge.svg)](https://github.com/kds1123001/are-pleccative-numbers-actually-viable/actions/workflows/ci.yml)

An investigation into the algebraic structure, coordinate geometry, and spectral theory of **pleccative numbers** ($\mathbb{P} = \mathbb{R} \oplus \mathbb{R}\psi$, where $\psi^2 = 1 - \psi$).

## Overview

This repository houses the research paper and supporting computational verification suite examining whether pleccative numbers offer a viable mathematical framework beyond standard two-dimensional real unital algebras ($\mathbb{C}$, $\mathbb{D}$, and $\mathbb{R}[\varepsilon]$).

### Core Concepts Covered in the Paper
* **Geometric Intuition (The Ternary Ray Diagram):** Modeling a three-ray "Y-branch" coordinate diagram—positive ($+1, +2, +3, \dots$), negative ($-1, -2, -3, \dots$), and pleccative ($'1, '2, '3, \dots$) rays meeting at the origin—and embedding it into a two-dimensional associative algebra via $1 + (-1) = 0$ and the quadratic folding law $\psi^2 = 1 - \psi$.
* **Algebraic & Matrix Structure:** Retaining the uncentered minimal polynomial $t^2 + t - 1$ (rather than normalizing immediately to $\mathbb{R} \times \mathbb{R}$) to study the induced non-orthogonal shearing and folding action on $\mathbb{R}^2$ via left-regular matrix representations.
* **Zero-Divisor Geometry & Spectral Flows:** Analyzing the zero-divisor geometry and spectral properties emerging from this representation.

## Computational Verification & Spectral Simulation

To verify that all algebraic identities, left-regular matrix representations, zero-divisor loci, and golden-ratio spectral properties hold numerically, run the Fortran 2008 verification suite and Python visualization pipeline from the repository root.

### 1. Algebraic & Spectral Axiom Verification
Compiles and runs [`src/verify_pleccative.f90`](./src/verify_pleccative.f90) to check the folding law $\psi^2 + \psi - 1 = 0$, associativity, the left-regular matrix isomorphism $L(x \cdot y) = L(x)L(y)$ to machine precision ($\sim 10^{-16}$), zero-divisor annihilation along the golden-ratio rays $a/b = \frac{1 \pm \sqrt{5}}{2}$, and the eigenvalues of $L(\psi)$.

**Windows (`cmd`):**
```cmd
mkdir output
gfortran -O2 -std=f2008 src\verify_pleccative.f90 -o output\verify_pleccative.exe
output\verify_pleccative.exe
```

**Linux / macOS:**
```bash
mkdir -p output
gfortran -O2 -std=f2008 src/verify_pleccative.f90 -o output/verify_pleccative
./output/verify_pleccative
```

### 2. Spectral Flow Trajectory & Plotting
Compiles and runs [`src/spectral_flow_pleccative.f90`](./src/spectral_flow_pleccative.f90) to sweep a parameterized curve $\gamma(t) = a(t) + b(t)\psi$ across the zero-divisor cone, exporting eigenvalues and Euclidean zero-divisor distances to `output/spectral_flow.csv`, then visualizes the results with [`scripts/plot_spectral_flow.py`](./scripts/plot_spectral_flow.py) into `output/spectral_flow_plot.png`.

**Windows (`cmd`):**
```cmd
gfortran -O2 -std=f2008 src\spectral_flow_pleccative.f90 -o output\spectral_flow.exe
output\spectral_flow.exe
python scripts\plot_spectral_flow.py
```

**Linux / macOS:**
```bash
gfortran -O2 -std=f2008 src/spectral_flow_pleccative.f90 -o output/spectral_flow
./output/spectral_flow
python3 scripts/plot_spectral_flow.py
```

## Repository Contents

```text
are-pleccative-numbers-actually-viable/
├── .gitignore
├── README.md
├── main_research_paper.pdf
├── src/
│   ├── verify_pleccative.f90
│   └── spectral_flow_pleccative.f90
├── scripts/
│   └── plot_spectral_flow.py
└── output/                         # Generated binaries, CSV trajectories, and plots (git-ignored)
```

* [`main_research_paper.pdf`](./main_research_paper.pdf) — *Left-Regular Matrix Representations, Zero-Divisor Geometry, and Spectral Flows of Pleccative Numbers* (kds1123, December 2026)
* [`src/verify_pleccative.f90`](./src/verify_pleccative.f90) — Standalone Fortran 2008 verification of $\mathbb{P}$'s ring axioms, left-regular matrix homomorphism, zero divisors, and generator spectrum.
* [`src/spectral_flow_pleccative.f90`](./src/spectral_flow_pleccative.f90) — Parameterized trajectory solver computing $\mathrm{Spec}(L(\gamma(t)))$, $\det(L(\gamma(t)))$, and exact Euclidean distance to the zero-divisor cone.
* [`scripts/plot_spectral_flow.py`](./scripts/plot_spectral_flow.py) — Matplotlib visualization script generating multi-panel phase-plane, eigenvalue flow, and zero-divisor distance plots from `output/spectral_flow.csv`.

## Tutorial: How to Run Locally

### Prerequisites
* **Fortran Compiler:** `gfortran` (GCC 9+ supporting Fortran 2008)
* **Python 3:** `python` (3.9+)

### Step 1: Clone the Repository & Install Python Dependencies
```bash
git clone [https://github.com/kds1123001/are-pleccative-numbers-actually-viable.git](https://github.com/kds1123001/are-pleccative-numbers-actually-viable.git)
cd are-pleccative-numbers-actually-viable
pip install .
```

### Step 2: Create the Output Directory
**Windows (`cmd`):**
```cmd
if not exist output mkdir output
```

**Linux / macOS:**
```bash
mkdir -p output
```

### Step 3: Run the Algebraic Axiom Verification
Compiles and runs `src/verify_pleccative.f90` to verify the folding law $\psi^2 + \psi - 1 = 0$, associativity, the left-regular matrix homomorphism, zero-divisor determinants, and generator eigenvalues.

**Windows (`cmd`):**
```cmd
gfortran -O2 -std=f2008 src\verify_pleccative.f90 -o output\verify_pleccative.exe
output\verify_pleccative.exe
```

**Linux / macOS:**
```bash
gfortran -O2 -std=f2008 src/verify_pleccative.f90 -o output/verify_pleccative
./output/verify_pleccative
```

### Step 4: Run the Spectral Flow Simulation & Generate Plots
Compiles and runs `src/spectral_flow_pleccative.f90` to export trajectory data to `output/spectral_flow.csv`, then runs `scripts/plot_spectral_flow.py` to generate `output/spectral_flow_plot.png`.

**Windows (`cmd`):**
```cmd
gfortran -O2 -std=f2008 src\spectral_flow_pleccative.f90 -o output\spectral_flow.exe
output\spectral_flow.exe
python scripts\plot_spectral_flow.py
```

**Linux / macOS:**
```bash
gfortran -O2 -std=f2008 src/spectral_flow_pleccative.f90 -o output/spectral_flow
./output/spectral_flow
python3 scripts/plot_spectral_flow.py
```

### Step 5: View the Generated Outputs
* **Trajectory Data:** `output/spectral_flow.csv`
* **Spectral & Zero-Divisor Plot:** `output/spectral_flow_plot.png`
python3 scripts/plot_spectral_flow.py
```

### Step 5: View the Generated Outputs
* **Trajectory Data:** `output/spectral_flow.csv`
* **Spectral & Zero-Divisor Plot:** `output/spectral_flow_plot.png`
