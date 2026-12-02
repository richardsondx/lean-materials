# GAP, lean-materials

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: Photonic band gaps from Maxwell's equations in a periodic medium: existence and width of a complete gap for a given structure. Source: open as a single named theorem. Status: stated in Lean as a recorded schema form, PhotonicBandGapStatement, with `PhotonicGap` as a parameter, not proved.
- G2: Near-room-temperature hydride superconductivity below a megabar: realization and mechanism. Source: open. Status: stated in Lean as a recorded schema form, SuperconductivityStatement, with `HydrideSC` as a parameter, not proved. Commons id: PC-000498.
- G3: Phase stability ranking: ranking near-degenerate crystal polymorphs by free energy, and selection of the polar phase in hafnia films. Source: open. Status: stated in Lean as a recorded schema form, PhaseStabilityStatement, with `StablePhase` as a parameter, not proved. Commons ids: PC-000510, PC-000513.
- G4: Inverse Hall-Petch softening: the grain boundary mechanisms that reverse the Hall-Petch law at small grain size. Source: open. Status: not built here. The Hall-Petch law of this file is the recorded direct law only, and its fall with grain size is proved in that recorded range. Commons id: PC-000504.
- G5: Crystalline work hardening from collective dislocation motion. Source: open. Status: not built here. No dislocation layer is defined in this file. Commons id: PC-000505.
- G6: Large polarons and long carrier lifetimes in lead-halide perovskites. Source: open. Status: not built here. Commons id: PC-000511.
- G7: The link from the recorded algebra of this file to the structure layer: from gap values, frequency scalings, and strength laws as real numbers, to band structures, phase diagrams, and defect dynamics of specific materials. Source: open in Lean. The recorded class is proved in this file. The structure layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: band gap positivity, zero, and shift invariance, photonic midgap frequency positivity and halving, relative gap positivity, Hall-Petch base excess and grain size fall, and Arrhenius factor positivity.
- It states the photonic band gap class, the hydride superconductivity class, and the phase stability class as recorded schema forms. It does not prove them.
- It does not compute a band structure for any specific material, and it does not predict a gap for any specific structure.
- It does not rebuild the Physlib Optics basics. Those files stay as they are.
