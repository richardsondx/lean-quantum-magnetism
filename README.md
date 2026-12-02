# lean-quantum-magnetism

[![Lean](https://github.com/richardsondx/lean-quantum-magnetism/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-quantum-magnetism/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Quantum magnetism in Lean. The library builds the recorded two-spin Heisenberg dimer class: in units hbar = 1, the Hamiltonian is H = J * (S1 dot S2), and the recorded dot value at total spin S is (S * (S + 1) - 3 / 4 - 3 / 4) / 2. It proves the dot values at the triplet and the singlet, the two dimer energies, the gap between them, and the order of the two levels for each sign of J. It proves the spin length squared at spin 1/2, and the scaling identity for N identical dimers. It states the Heisenberg ground state class on the triangular and pyrochlore lattices, the kagome ground state class, and the J1-J2 ground state class as recorded schema forms with named parameters. No lattice ground state is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded dimer class: one exchange J, one total spin S, and the recorded dot value, with the lattice side as recorded schema forms. Mathlib holds no Heisenberg spin model and no lattice ground state. This pilot builds that recorded class, which Mathlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds no Heisenberg spin model. Its Heisenberg hits are a citation, and its magnetism hits are electromagnetism. |
| Our own lean-condensed-matter pilot holds an Ising pair only, which is a different model. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: Heisenberg 2 files in Physlib, 0 in Mathlib. Magnetism 42 and 0. Spin liquid 0 and 0. Kagome 0 and 0. Pyrochlore 0 and 0. Triangular 4 and 33. J1-J2 0 and 0. Antiferromagnet 0 and 0. The Physlib Heisenberg hits are two uncertainty principle files, each citing E. Schroedinger, Zum Heisenbergschen Unschaerfeprinzip (1930). A citation is not coverage of the spin model. The magnetism hits are electromagnetism files. The triangular hits are upper triangular matrices in Physlib, and triangular matrices and the triangular inequality in Mathlib. No Physlib or Mathlib file holds a Heisenberg spin model, a kagome or pyrochlore lattice, a spin liquid, or a J1-J2 model. Citations and namesakes are not coverage.

## What Lean has checked

Nine named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `dotValue_triplet` in [lean/QuantumMagnetism.lean](lean/QuantumMagnetism.lean): the recorded dot value at the triplet, S = 1, is 1 / 4.
- `dotValue_singlet` in [lean/QuantumMagnetism.lean](lean/QuantumMagnetism.lean): the recorded dot value at the singlet, S = 0, is -3 / 4.
- `triplet_energy` in [lean/QuantumMagnetism.lean](lean/QuantumMagnetism.lean): the triplet dimer energy is J / 4, for every exchange J.
- `singlet_energy` in [lean/QuantumMagnetism.lean](lean/QuantumMagnetism.lean): the singlet dimer energy is -3 * J / 4, for every exchange J.
- `dimer_gap` in [lean/QuantumMagnetism.lean](lean/QuantumMagnetism.lean): the dimer gap, triplet energy minus singlet energy, is J, for every exchange J.
- `singlet_below_triplet` in [lean/QuantumMagnetism.lean](lean/QuantumMagnetism.lean): the singlet energy is below the triplet energy. The sign fact, 0 < J, is a hypothesis of the theorem. Positive J is the antiferromagnetic sign in this recorded convention.
- `triplet_below_singlet` in [lean/QuantumMagnetism.lean](lean/QuantumMagnetism.lean): the triplet energy is below the singlet energy. The sign fact, J < 0, is a hypothesis of the theorem. Negative J is the ferromagnetic sign in this recorded convention.
- `spin_half_sq` in [lean/QuantumMagnetism.lean](lean/QuantumMagnetism.lean): s * (s + 1) at s = 1 / 2 is 3 / 4, the recorded single spin length squared.
- `chainEnergy_eq` in [lean/QuantumMagnetism.lean](lean/QuantumMagnetism.lean): the recorded energy of N identical dimers is N times J times the dot value, a scaling identity of the recorded class.

Three statements sit in the same file, stated and not proved:

- `HeisenbergGroundStateStatement`: a recorded schema form of the Heisenberg ground state class on the triangular and pyrochlore lattices, the bench tasks triangular-heisenberg-mps and heisenberg-pyrochlore-lb. `TriangularEnergy` and `PyrochloreEnergy` are parameters that mark a ground state energy per site on each lattice. The schema says a negative ground state energy per site exists on each lattice.
- `KagomeGroundStateStatement`: a recorded schema form of the kagome Heisenberg ground state class, the Commons problem PC-000453. `KagomeEnergy` is a parameter that marks a ground state energy per site. The schema says a negative ground state energy per site exists.
- `J1J2Statement`: a recorded schema form of the J1-J2 ground state class, the Commons problem PC-000488. `IntermediatePhase` is a parameter that marks a ratio J2 / J1 in the intermediate phase. The schema says such a ratio exists in the recorded window 0.07 to 0.16.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded two-spin Heisenberg dimer class: the dot value from the total spin, its triplet and singlet values, and the spin length squared at spin 1/2.
- The dimer energies, the gap J between the singlet and the triplet, and the level order for each sign of J.
- The scaling identity for N identical dimers.
- Recorded schema forms, in Lean, of the triangular and pyrochlore Heisenberg ground state class, the kagome ground state class, and the J1-J2 ground state class.

## What this project does not claim

- It does not build a spin operator or a lattice. No Hilbert space, no spin operator, and no lattice is defined in this file.
- It does not prove any ground state, on any lattice.
- It does not solve the bench tasks triangular-heisenberg-mps or heisenberg-pyrochlore-lb. Both are stated as recorded schema forms only.
- The dimer is a recorded class. Its algebra is proved. Its link to a lattice model is a GAP item.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build QuantumMagnetism
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/QuantumMagnetism.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds no Heisenberg spin model. Its audit hits on Heisenberg are a 1930 Schroedinger citation on the uncertainty principle, its magnetism hits are electromagnetism, and its triangular hits are upper triangular matrices. Mathlib holds no file on Heisenberg, magnetism, spin liquid, kagome, pyrochlore, J1-J2, or antiferromagnet, and its triangular hits are matrices and the triangular inequality. Our own lean-condensed-matter pilot holds an Ising pair only, which is a different model. This project builds the recorded dimer class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-x4.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-quantum-magnetism,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-quantum-magnetism: Quantum magnetism and the Heisenberg model in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-quantum-magnetism}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
