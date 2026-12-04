# Review of CriticalDispersiveScattering (pull request #3517 at 3d7636e)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired and the repair introduces no new problem. The three statements added to `Suggested.lean` (blow-up for the cubic equation above `Q`, and the non-scattering solutions `e^{it}Q` and, for `d = 5`, `W` and `(W, 0)`) were recomputed against the file's own definitions and are true as written; the docstring now names what is left to the README. One format note is carried over, not blocking; the two questions of source access from the previous review remain for the human reviewers.

## N01 — Line numbers after library declarations in the supplier contracts

The contracts from Mathlib and Tau Ceti still give `file.lean:NNN` after each name (29 places). The numbers move with the next commit of either library; the name and the file are enough.

## Previous findings

- R01 — repaired: `exists_le_of_mass_mul_energy_lt_of_lt_kineticEnergy` (radial or finite variance), `exists_isH1SolutionOn_not_scattersInH1_of_isCubicGroundState` and `exists_ae_eq_groundStateW_not_scatters` are stated; the docstring lists `M(δ₀)`, `W` for `d = 3, 4` and `Ḣ¹ ∖ L²` as README-only.
- C01 — repaired: §9.1 and §9.2 now say the Lean theorem "states the qualitative part … and not the bound `M(δ₀)`", and the docstring says the same.
- C02 — repaired: "Their (3.5) and (3.6) share one `δ̄`; the proof gives (3.6) with a constant `Cδ̄`, and the route above makes it explicit as `min(1, 2/(N − 2))δ₁`."
- C03 — repaired: the description now reads "states 13 theorems … the headline theorems for data in `L²`, with the scattering theorems in their qualitative form", which the head matches (13 theorems counted).
- N01 — not repaired: the line numbers remain (N01 above).
- N02 — repaired: "the `ε₁` of §4.3 depends on `K`, `K′` and `L`", the letters of §4.3.
- N03 — repaired: the sentence in §6.1 begins with a capital; §8.8 now says the identity "holds for every `d ≥ 3`, by the conformal covariance of the Laplacian under stereographic projection".

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Lean: `exists_le_of_mass_mul_energy_lt_of_lt_kineticEnergy` (§9.3) | `u₀ = λQ`, `s = λ² = 2`; `u₀ = 0`; `T ≤ 0` | `M·E(λQ)/M(Q)² = 3s²/2 − s³ = −2 < 1/2`, `y = 2 > 1`; `u₀ = 0` fails `hK` (`M(Q)D(Q) < 0`); `Ico 0 T = ∅`, `T ≤ 0 < T₀` | true, not vacuous; Holmer–Roudenko Thm 1.1 (2) radial (line 103), finite variance Thm 4.2 |
| Lean: `exists_isH1SolutionOn_not_scattersInH1_of_isCubicGroundState` (§9.4) | `u = e^{it}Q` in the weak form, `μ = −1`, `α = 2` | `∂ₜu = iu`; `iΔu + i|u|²u = ie^{it}(ΔQ + Q³) = ie^{it}Q`; pair `(8/3, 4)`: `3/4 + 3/4 = 3/2`; `∫₀^∞∫Q⁵ = ∞`; scattering would force `‖Q‖₄ = lim‖e^{itΔ}g‖₄ = 0` | true |
| Lean: `exists_ae_eq_groundStateW_not_scatters` (§9.4) | `d = 5, 4, 3`; `u ≡ W`, `v ≡ 0` | `W² ~ r⁻⁶`, `∫r⁴⁻⁶dr < ∞` (`d = 4`: `∫dr/r`, `d = 3`: `∫dr` diverge); `α + 2 = 10/3`, `q = 2`; weak form `t(⟨Δφ, W⟩ + ∫φ̄W^{7/3}) = 0`; exponents `14/3` and `4`; wave profile has constant norm `‖2π|ξ|Ŵ‖₂ ≠ 0` and weak limit `0` | true; `W ∉ L²` for `d = 3, 4` as the docstring says |
| §8.8 operator identity, every `d ≥ 3` | round metric `λ²dx²`, `λ = 2/(1 + r²)` | `Δ_g = λ⁻²Δ + (d − 2)λ⁻³∇λ·∇`, `∇λ = −λ²x`: `((1 + r²)²/4)Δ − ((d − 2)(1 + r²)/2)x·∇`; `c_d = d(d − 2)/4` | holds for all `d` |
| §6.2 source remark | `d = 3, 4, 5` | `min(1, 2/(d − 2)) = 1, 1, 2/3`, so the constant is `≥ (2/3)δ₁`, as the first bullet of §6.2 states | consistent |

The rows for the untouched statements stand as in the previous review, of `b3f7674`.

- Source locators checked against the text this round: 2 (HolmerRoudenko2008 Theorem 1.1, line 94–104; KenigMerle2008 Theorem 1.1, line 84), both in changed bullets; the sampled sections otherwise untouched.
- Signatures: the elaborated types of the three new theorems were compared with §9.3 and §9.4; each carries all five instance binders, and the exponents elaborate in `ℝ` (`↑(finrank ℝ E) − 2`).
- One-tactic probe on a copy: none of the three new theorems closes by `rfl` or `simp`.
- Elaboration of `Suggested.lean`: 13 `sorry` warnings and nothing else. No `set_option`, no sorry'd data, single `import Mathlib`.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no upward or cyclic line. No change outside the roadmap folder.
- Duplication: SolitaryWavesAndBlowUp's `Suggested.lean` on main (32 declarations read by name) states neither the mass–energy blow-up nor a non-scattering statement; its scope lists scattering below the ground state as outside it.
- Overlap check: read NonlinearSchrodingerEquations, SemilinearWaveEquations, SolitaryWavesAndBlowUp, FourierRestrictionSpacesAndKdV, PDE; nothing shared (SolitaryWavesAndBlowUp owns `Q` and the finite-variance dichotomy, cited in §6.4 and §9.3).

Source independence: changed passages only; 6 passages compared with 3 sources (KenigMerle2006, HolmerRoudenko2008, KenigMerle2008), none shared; largest share KenigMerle2008, 62 of 238 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: Layers 7–9 are the threshold theorems of Kenig–Merle 2006 and 2008, Holmer–Roudenko 2008 and Duyckaerts–Holmer–Roudenko 2008; Layer 10 is Colliander–Keel–Staffilani–Takaoka–Tao 2004. The README's downstream consumers name threshold dynamics, soliton resolution and the mass-critical theory. Rests on the README's references and the texts read.

## Not verifiable

- Gérard 1998 (§2.2), Gérard–Meyer–Oru (§2.1), Trudinger 1968 (§8.6), Keraani 2001, Bahouri–Gérard 1999, Kenig's CBMS lectures, Tao's book and Levine 1974: not readable legally, as in the previous review; none is cited in a changed passage.

Automatic checks set aside as false positives: the scan for TeX-only syntax reported the display of Killip–Visan's (3.51) in §4.2, which stands in an indented code block inside a list item; the scan for library names reported the five Tau Ceti names that the README itself cites at a named later revision.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kenig's CBMS lectures carry 21 of the README's 238 locators and Keraani, Bahouri–Gérard, Gérard, Gérard–Meyer–Oru, Trudinger, Levine and Tao's book could not be read; wording and locators were not compared with them.
- **Licence.** Killip–Visan's notes were read from the copy on one author's university page, which the README also cites ("the authors' copy, numbered 1–113"); its page numbers differ from the published volume.
