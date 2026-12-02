import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# lean-quantum-magnetism, Tier 1 pilot

This library builds the recorded two-spin Heisenberg
dimer class in Lean, and states the Heisenberg ground
state classes on the triangular, kagome, and pyrochlore
lattices, and the J1-J2 ground state class, as recorded
schema forms in the same file.

The proved layer is the recorded dimer class, in units
hbar = 1, with the recorded Hamiltonian H = J * (S1 dot
S2). For two spins 1/2 with total spin S, the recorded dot
value is S1 dot S2 = (S * (S + 1) - 3 / 4 - 3 / 4) / 2.
For this class this file proves the dot value at the
triplet, S = 1, is 1 / 4, and at the singlet, S = 0, is
-3 / 4. It proves the dimer energies J / 4 and -3 * J / 4,
the gap J between them, and the order of the two levels
for each sign of J. It proves s * (s + 1) = 3 / 4 at
s = 1 / 2, and the scaling identity for N identical
dimers. The algebra is elementary real algebra.

The stated layer is the lattice side. The Heisenberg
ground state class on the triangular and pyrochlore
lattices, the kagome Heisenberg ground state class, and
the J1-J2 ground state class are stated as recorded
schema forms with named parameters. Each one is labelled
a recorded schema form in its docstring. No ground state
on any lattice is proved here. That layer is the GAP
step.

Physlib holds no Heisenberg spin model. Its two
Heisenberg hits cite E. Schroedinger, Zum
Heisenbergschen Unschaerfeprinzip (1930), on the
uncertainty principle. A citation is not coverage. Its
42 magnetism hits are electromagnetism files. Its
triangular hits are upper triangular matrices. Mathlib
holds no file on any audit term except triangular, 33
files on triangular matrices and the triangular
inequality. Spin liquid, kagome, pyrochlore, J1-J2, and
antiferromagnet hold zero files in both libraries. The
audit is in the expansion run workspace, file
evidence/audit-x4.txt.

Our own condensed matter pilot holds an Ising pair only,
no Heisenberg model. The Ising model is a different
model from the Heisenberg model.

The OpenRSI problem classes this library records: the
bench tasks triangular-heisenberg-mps and
heisenberg-pyrochlore-lb in tasks.json, and the Commons
problems PC-000453 (kagome), PC-000454 (pyrochlore), and
PC-000488 (J1-J2) in commons_founding.json. GAP.md names
each gap.

This file proves the first theorems of the recorded
dimer class. It states recorded schema forms of the
lattice ground state classes. It does not prove them.
GAP.md names each gap.
-/

namespace QuantumMagnetism

/-- The recorded S1 dot S2 value at total spin S for two
spins 1/2: (S * (S + 1) - 3 / 4 - 3 / 4) / 2. Each spin
contributes s * (s + 1) = 3 / 4 at s = 1 / 2. -/
noncomputable def dotValue (S : ℝ) : ℝ := (S * (S + 1) - 3 / 4 - 3 / 4) / 2

/-- The recorded dimer energy at exchange J and total
spin S: J times the recorded dot value. -/
noncomputable def dimerEnergy (J S : ℝ) : ℝ := J * dotValue S

/-- The recorded energy of N identical dimers, each with
exchange J and total spin S. -/
noncomputable def chainEnergy (N : ℕ) (J S : ℝ) : ℝ := (N : ℝ) * dimerEnergy J S

/-- A recorded schema form of the Heisenberg ground state
class on the triangular and pyrochlore lattices, the
bench tasks triangular-heisenberg-mps and
heisenberg-pyrochlore-lb. `TriangularEnergy` is a
parameter: `TriangularEnergy e` marks e as the ground
state energy per site of the triangular lattice
Heisenberg antiferromagnet. `PyrochloreEnergy` is a
parameter in the same sense for the pyrochlore lattice.
The schema says a negative ground state energy per site
exists on each lattice. The lattice models themselves,
spin operators on a lattice Hilbert space, are not built
here. That layer is the GAP step. This file does not
prove this statement. -/
def HeisenbergGroundStateStatement
    (TriangularEnergy PyrochloreEnergy : ℝ → Prop) : Prop :=
  (∃ e : ℝ, TriangularEnergy e ∧ e < 0) ∧
    ∃ e : ℝ, PyrochloreEnergy e ∧ e < 0

/-- A recorded schema form of the kagome Heisenberg
ground state class, the Commons problem PC-000453.
`KagomeEnergy` is a parameter: `KagomeEnergy e` marks e
as the ground state energy per site of the kagome
Heisenberg antiferromagnet. The schema says a negative
ground state energy per site exists. Whether the ground
state is a gapped spin liquid, a gapless Dirac spin
liquid, or another phase is not recorded here and is not
proved here. That question is the GAP step. This file
does not prove this statement. -/
def KagomeGroundStateStatement (KagomeEnergy : ℝ → Prop) :
    Prop :=
  ∃ e : ℝ, KagomeEnergy e ∧ e < 0

/-- A recorded schema form of the J1-J2 ground state
class, the Commons problem PC-000488. `IntermediatePhase`
is a parameter: `IntermediatePhase r` marks r = J2 / J1
as a ratio in the intermediate ground state phase of the
triangular lattice J1-J2 Heisenberg model, between the
120 degree phase at small r and the stripe phase at
larger r. The schema says such a ratio exists in the
recorded window 0.07 to 0.16. The phase itself, and
whether it is a spin liquid, is not proved here. That
layer is the GAP step. This file does not prove this
statement. -/
def J1J2Statement (IntermediatePhase : ℝ → Prop) : Prop :=
  ∃ r : ℝ, IntermediatePhase r ∧ 0.07 ≤ r ∧ r ≤ 0.16

/-- The recorded dot value at the triplet, S = 1, is
1 / 4. -/
theorem dotValue_triplet : dotValue 1 = 1 / 4 := by
  unfold dotValue
  norm_num

/-- The recorded dot value at the singlet, S = 0, is
-3 / 4. -/
theorem dotValue_singlet : dotValue 0 = -3 / 4 := by
  unfold dotValue
  norm_num

/-- The triplet dimer energy is J / 4. -/
theorem triplet_energy (J : ℝ) : dimerEnergy J 1 = J / 4 := by
  unfold dimerEnergy
  rw [dotValue_triplet]
  ring

/-- The singlet dimer energy is -3 * J / 4. -/
theorem singlet_energy (J : ℝ) :
    dimerEnergy J 0 = -3 * J / 4 := by
  unfold dimerEnergy
  rw [dotValue_singlet]
  ring

/-- The dimer gap, triplet energy minus singlet energy,
is J. -/
theorem dimer_gap (J : ℝ) :
    dimerEnergy J 1 - dimerEnergy J 0 = J := by
  rw [triplet_energy, singlet_energy]
  ring

/-- Positive J is the antiferromagnetic sign in this
recorded convention, and the singlet sits below the
triplet: the singlet energy is below the triplet energy
when 0 < J. The hypothesis is 0 < J. -/
theorem singlet_below_triplet {J : ℝ} (hJ : 0 < J) :
    dimerEnergy J 0 < dimerEnergy J 1 := by
  have h := dimer_gap J
  linarith [h, hJ]

/-- Negative J is the ferromagnetic sign in this recorded
convention: the triplet energy is below the singlet
energy when J < 0. The hypothesis is J < 0. -/
theorem triplet_below_singlet {J : ℝ} (hJ : J < 0) :
    dimerEnergy J 1 < dimerEnergy J 0 := by
  have h := dimer_gap J
  linarith [h, hJ]

/-- s * (s + 1) at s = 1 / 2 is 3 / 4, the recorded single
spin length squared for a spin 1/2. -/
theorem spin_half_sq : (1 / 2 : ℝ) * (1 / 2 + 1) = 3 / 4 := by
  norm_num

/-- The recorded energy of N identical dimers is N times
the single dimer energy, written with the dot value:
a scaling identity of the recorded class. -/
theorem chainEnergy_eq (N : ℕ) (J S : ℝ) :
    chainEnergy N J S = (N : ℝ) * (J * dotValue S) := by
  unfold chainEnergy dimerEnergy
  rfl

end QuantumMagnetism

#print axioms QuantumMagnetism.dotValue_triplet
#print axioms QuantumMagnetism.dotValue_singlet
#print axioms QuantumMagnetism.triplet_energy
#print axioms QuantumMagnetism.singlet_energy
#print axioms QuantumMagnetism.dimer_gap
#print axioms QuantumMagnetism.singlet_below_triplet
#print axioms QuantumMagnetism.triplet_below_singlet
#print axioms QuantumMagnetism.spin_half_sq
#print axioms QuantumMagnetism.chainEnergy_eq
