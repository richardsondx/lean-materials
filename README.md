# lean-materials

[![Lean](https://github.com/richardsondx/lean-materials/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-materials/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Materials physics in Lean. The library builds the recorded problem-level layer of materials physics: the band gap is recorded as ec - ev, the photonic midgap frequency is recorded as c / a, the relative gap width is recorded as w / m, the Hall-Petch yield strength is recorded as s0 + k / sqrt (d), and the Arrhenius factor is recorded as A * exp (-(Q / T)). It proves band gap positivity, zero, and shift invariance, photonic midgap frequency positivity and halving, relative gap positivity, the Hall-Petch base excess and grain size fall, and Arrhenius factor positivity. It states the photonic band gap class, the hydride superconductivity class, and the phase stability class as recorded schema forms with named parameters. No band structure, superconductivity, or phase selection result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: band gap algebra, photonic scaling, the Hall-Petch law, and the Arrhenius factor, with the structure layer as recorded schema forms. Physlib holds an Optics folder with four basics files and zero files on photonic crystals and band gaps. This pilot builds the missing problem-level layer only, which Physlib does not hold. It never rebuilds the Optics basics. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds an Optics folder with Basic, Frequency, Polarization, and Wavelength files. It holds zero files on photonic crystals, band gaps, Hall-Petch, work hardening, perovskites, and ferroelectrics. Its two materials hits are prose: a comment line in CondensedMatter Basic and a Nature Materials citation in a thermoelectric file. Neither is a materials library. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: photonic 0 files in Physlib, 0 in Mathlib. Band gap 0 and 0. Photonic crystal 0 and 0. Materials 2 and 0, and the two Physlib hits are a comment line and a journal citation, not a library. Hall-Petch 0 and 0. Work hardening 0 and 0. Perovskite 0 and 0. Ferroelectric 0 and 0. No Physlib or Mathlib file holds a band structure, a photonic crystal, or a strength law.

## What Lean has checked

Nine named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `bandGap_pos` in [lean/Materials.lean](lean/Materials.lean): the band gap is positive when the valence edge is below the conduction edge. The order fact ev < ec is a hypothesis of the theorem.
- `bandGap_eq_zero_at_equal` in [lean/Materials.lean](lean/Materials.lean): the band gap vanishes at equal edges.
- `bandGap_shift` in [lean/Materials.lean](lean/Materials.lean): the band gap is invariant under a common energy shift of both edges.
- `midgapFreq_pos` in [lean/Materials.lean](lean/Materials.lean): the photonic midgap frequency is positive at positive data. The positivity of c and of a are hypotheses of the theorem.
- `midgapFreq_double_a` in [lean/Materials.lean](lean/Materials.lean): doubling the lattice period halves the photonic midgap frequency. The period is nonzero, a hypothesis of the theorem.
- `relGap_pos` in [lean/Materials.lean](lean/Materials.lean): the relative gap width is positive at positive data. The positivity of w and of m are hypotheses of the theorem.
- `hallPetch_gt_base` in [lean/Materials.lean](lean/Materials.lean): the Hall-Petch yield strength exceeds the base strength at positive data. The positivity of k and of d are hypotheses of the theorem.
- `hallPetch_falls` in [lean/Materials.lean](lean/Materials.lean): the Hall-Petch yield strength falls as the grain size grows, in the recorded range below the inverse Hall-Petch regime. The positivity of k, the positivity of d1, and the order fact d1 < d2 are hypotheses of the theorem.
- `arrhenius_pos` in [lean/Materials.lean](lean/Materials.lean): the Arrhenius factor is positive at positive prefactor. The positivity of A is a hypothesis of the theorem.

Three statements sit in the same file, stated and not proved:

- `PhotonicBandGapStatement`: a recorded schema form of the photonic band gap class. `PhotonicGap` is a parameter that marks a width and midgap pair as a photonic band gap pair of a periodic structure. The schema says a gap pair with positive width and midgap exists in the recorded class.
- `SuperconductivityStatement`: a recorded schema form of the hydride superconductivity class, Commons PC-000498. `HydrideSC` is a parameter that marks a temperature value as a superconducting transition temperature of a hydride under pressure. The schema says a positive transition temperature exists in the recorded class.
- `PhaseStabilityStatement`: a recorded schema form of the phase stability class, Commons PC-000510 and PC-000513 area. `StablePhase` is a parameter that marks a free energy value as the free energy of the stable phase at a recorded condition. The schema says such a free energy value exists in the recorded class.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded band gap class: positivity, zero at equal edges, and shift invariance.
- The photonic scaling class: midgap frequency positivity and halving, and relative gap positivity.
- The Hall-Petch law: base excess, and the fall with grain size in the recorded range.
- The Arrhenius factor positivity fact.
- Recorded schema forms, in Lean, of the photonic band gap class, the hydride superconductivity class, and the phase stability class.

## What this project does not claim

- It does not compute a band structure for any specific material.
- It does not predict a photonic gap for any specific structure. Gap existence is a GAP item.
- It does not settle hydride superconductivity or any phase ranking. Both are GAP items.
- It does not rebuild the Physlib Optics basics.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build Materials
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/Materials.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds an Optics folder with four basics files, Basic, Frequency, Polarization, and Wavelength, and zero files on photonic crystals, band gaps, Hall-Petch, work hardening, perovskites, and ferroelectrics. Its materials hits are prose only. Mathlib holds no photonic or materials physics. This project builds the recorded problem-level class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-y5.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-materials,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-materials: Materials physics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-materials}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
