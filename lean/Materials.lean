import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-materials, Tier 1 pilot

This library builds the recorded problem-level layer of
materials physics in Lean: band gap algebra, the
recorded photonic midgap frequency scaling, the
Hall-Petch yield strength law, and the recorded
Arrhenius factor. It states the photonic band gap
class, the hydride superconductivity class, and the
phase stability class as recorded schema forms in the
same file.

The proved layer is elementary real algebra. The band
gap is recorded as ec - ev, the conduction edge minus
the valence edge, and this file proves its positivity
under an edge order, its zero at equal edges, and its
invariance under a common energy shift. The photonic
midgap frequency is recorded as c / a, with wave speed
c and lattice period a, and this file proves its
positivity and its halving when the period doubles.
The relative gap width is recorded as w / m, and this
file proves its positivity. The Hall-Petch yield
strength is recorded as s0 + k / sqrt (d), and this
file proves it exceeds the base strength s0 and that
it falls as the grain size d grows. The Arrhenius
factor is recorded as A * exp (-(Q / T)), and this
file proves its positivity.

The stated layer is the structure layer. The photonic
band gap class, the hydride superconductivity class
(Commons PC-000498), and the phase stability class
(Commons PC-000510 and PC-000513 area) are stated as
recorded schema forms with named parameters. Each one
is labelled a recorded schema form in its docstring.
No band structure, superconductivity, or phase
selection result of that layer is proved here. That
layer is the GAP step.

This library is narrowed against Physlib. Physlib
holds an Optics folder with four basics files: Basic,
Frequency, Polarization, and Wavelength. It holds zero
files on photonic crystals, band gaps, and photonic
band structure. Its two materials hits are prose: a
comment line in CondensedMatter Basic and a Nature
Materials citation in a thermoelectric file. Neither
is a materials library. Mathlib holds no photonic or
materials physics. The audit is in the expansion run
workspace, file evidence/audit-y5.txt.

The OpenRSI problem classes this library records: the
materials Commons field, 21 problems, with PC-000495
(the lowest optical transition in CdSe quantum dots),
PC-000498 (near-room-temperature hydride
superconductivity), PC-000504 (grain boundary
mechanisms of inverse Hall-Petch softening), PC-000505
(crystalline work hardening), PC-000510 (polymorph
ranking by free energy), PC-000511 (polarons in
lead-halide perovskites), and PC-000513 (the polar
phase in hafnia films) as the named area ids.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the structure classes. It does not prove them.
GAP.md names each gap.
-/

namespace Materials

/-- The recorded band gap: ec - ev, the conduction
edge value minus the valence edge value. -/
def bandGap (ec ev : ℝ) : ℝ := ec - ev

/-- The recorded photonic midgap frequency scaling:
c / a, with wave speed c and lattice period a. -/
noncomputable def midgapFreq (c a : ℝ) : ℝ := c / a

/-- The recorded relative gap width: w / m, with gap
width w and midgap value m. -/
noncomputable def relGap (w m : ℝ) : ℝ := w / m

/-- The recorded Hall-Petch yield strength:
s0 + k / sqrt (d), with base strength s0, Hall-Petch
coefficient k, and grain size d. -/
noncomputable def hallPetch (s0 k d : ℝ) : ℝ :=
  s0 + k / Real.sqrt d

/-- The recorded Arrhenius factor: A * exp (-(Q / T)),
with prefactor A, activation value Q, and temperature
T. -/
noncomputable def arrhenius (A Q T : ℝ) : ℝ :=
  A * Real.exp (-(Q / T))

/-- A recorded schema form of the photonic band gap
class. `PhotonicGap` is a parameter: `PhotonicGap w m`
marks the width value w and the midgap value m as a
photonic band gap pair of a periodic structure. The
schema says a gap pair with positive width exists in
the recorded class. The band structure itself, from
Maxwell's equations in a periodic medium, is not built
here. That layer is the GAP step. This file does not
prove this statement. -/
def PhotonicBandGapStatement
    (PhotonicGap : ℝ → ℝ → Prop) : Prop :=
  ∃ w m : ℝ, PhotonicGap w m ∧ 0 < w ∧ 0 < m

/-- A recorded schema form of the hydride
superconductivity class, Commons PC-000498.
`HydrideSC` is a parameter: `HydrideSC Tc` marks the
temperature value Tc as a superconducting transition
temperature of a hydride under pressure. The schema
says a positive transition temperature exists in the
recorded class. The superconductivity itself is not
built here. That layer is the GAP step. This file does
not prove this statement. -/
def SuperconductivityStatement (HydrideSC : ℝ → Prop) :
    Prop :=
  ∃ Tc : ℝ, HydrideSC Tc ∧ 0 < Tc

/-- A recorded schema form of the phase stability
class. `StablePhase` is a parameter: `StablePhase F`
marks the free energy value F as the free energy of
the stable phase at a recorded condition, in the sense
of the polymorph ranking area of Commons PC-000510 and
PC-000513. The schema says such a free energy value
exists in the recorded class. The phase selection
itself, from free energy comparisons over candidate
structures, is not built here. That layer is the GAP
step. This file does not prove this statement. -/
def PhaseStabilityStatement (StablePhase : ℝ → Prop) :
    Prop :=
  ∃ F : ℝ, StablePhase F

/-- The band gap is positive when the valence edge is
below the conduction edge. The order fact ev < ec is a
hypothesis of the theorem. -/
theorem bandGap_pos {ec ev : ℝ} (h : ev < ec) :
    0 < bandGap ec ev := by
  unfold bandGap
  linarith

/-- The band gap vanishes at equal edges. -/
theorem bandGap_eq_zero_at_equal (e : ℝ) :
    bandGap e e = 0 := by
  unfold bandGap
  simp

/-- The band gap is invariant under a common energy
shift of both edges. -/
theorem bandGap_shift (ec ev s : ℝ) :
    bandGap (ec + s) (ev + s) = bandGap ec ev := by
  unfold bandGap
  ring

/-- The photonic midgap frequency is positive at
positive data. The positivity of c and of a are
hypotheses of the theorem. -/
theorem midgapFreq_pos {c a : ℝ} (hc : 0 < c)
    (ha : 0 < a) : 0 < midgapFreq c a := by
  unfold midgapFreq
  positivity

/-- Doubling the lattice period halves the photonic
midgap frequency. The period is nonzero, a hypothesis
of the theorem. -/
theorem midgapFreq_double_a {c a : ℝ} (ha : a ≠ 0) :
    midgapFreq c (2 * a) = midgapFreq c a / 2 := by
  unfold midgapFreq
  rw [div_div, mul_comm 2 a]

/-- The relative gap width is positive at positive
data. The positivity of w and of m are hypotheses of
the theorem. -/
theorem relGap_pos {w m : ℝ} (hw : 0 < w) (hm : 0 < m) :
    0 < relGap w m := by
  unfold relGap
  positivity

/-- The Hall-Petch yield strength exceeds the base
strength at positive data. The positivity of k and of
d are hypotheses of the theorem. -/
theorem hallPetch_gt_base {s0 k d : ℝ} (hk : 0 < k)
    (hd : 0 < d) : s0 < hallPetch s0 k d := by
  unfold hallPetch
  have h1 : (0 : ℝ) < k / Real.sqrt d :=
    div_pos hk (Real.sqrt_pos.mpr hd)
  linarith

/-- The Hall-Petch yield strength falls as the grain
size grows, in the recorded range below the inverse
Hall-Petch regime of Commons PC-000504. The positivity
of k, the positivity of d1, and the order fact
d1 < d2 are hypotheses of the theorem. -/
theorem hallPetch_falls {s0 k d1 d2 : ℝ} (hk : 0 < k)
    (hd1 : 0 < d1) (h : d1 < d2) :
    hallPetch s0 k d2 < hallPetch s0 k d1 := by
  unfold hallPetch
  have hs : Real.sqrt d1 < Real.sqrt d2 :=
    Real.sqrt_lt_sqrt hd1.le h
  have h2 : k / Real.sqrt d2 < k / Real.sqrt d1 :=
    div_lt_div_of_pos_left hk (Real.sqrt_pos.mpr hd1) hs
  linarith

/-- The Arrhenius factor is positive at positive
prefactor. The positivity of A is a hypothesis of the
theorem. -/
theorem arrhenius_pos {A Q T : ℝ} (hA : 0 < A) :
    0 < arrhenius A Q T :=
  mul_pos hA (Real.exp_pos _)

end Materials

#print axioms Materials.bandGap_pos
#print axioms Materials.bandGap_eq_zero_at_equal
#print axioms Materials.bandGap_shift
#print axioms Materials.midgapFreq_pos
#print axioms Materials.midgapFreq_double_a
#print axioms Materials.relGap_pos
#print axioms Materials.hallPetch_gt_base
#print axioms Materials.hallPetch_falls
#print axioms Materials.arrhenius_pos
