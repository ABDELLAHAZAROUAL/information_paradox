# Analytical and Numerical Descriptions of Black Hole Information Paradox

This repository contains the numerical simulations and visualization notebooks accompanying the work *"Analytical and Numerical Descriptions of Black Hole Information Paradox"* (**Equipe Sciences de la Matière et du Rayonnement - ESMaR**, Faculty of Sciences, Mohammed V University in Rabat).

## Repository Structure

```text
.
├── figures/
│   ├── fig_evaporation.pdf          # Page curve & entropy evolution for evaporating black holes
│   ├── fig_random_page.pdf          # Page's theorem verification for random pure quantum states
│   └── fig_rn.pdf                   # Entanglement entropy evolution for Reissner-Nordström black holes
├── fortran_programs/
│   ├── evaporation/
│   │   ├── evaporation.f90          # Fortran simulation of Hawking radiation & Page curve
│   │   └── evaporation_*.txt        # Generated numerical output datasets
│   ├── random_page/
│   │   ├── random_page.f90          # Fortran simulation of random quantum subsystems (Page's formula)
│   │   └── random_page.txt          # Generated numerical output dataset
│   └── rn/
│       ├── rn.f90                   # Fortran simulation for charged (Reissner-Nordström) black holes
│       └── rnq*.txt                 # Generated numerical output datasets for different charge ratios
├── information_paradox_simulation.ipynb   # Jupyter Notebook for data analysis and figure generation
└── README.md
