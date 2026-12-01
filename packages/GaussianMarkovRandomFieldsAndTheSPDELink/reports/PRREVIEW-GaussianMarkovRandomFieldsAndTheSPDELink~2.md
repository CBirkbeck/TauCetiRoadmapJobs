# Review of GaussianMarkovRandomFieldsAndTheSPDELink (pull request #3387 at b6313f0)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 48 lines changed since ce463f1; all four remarks of the previous review are repaired, and the strengthened strictness theorem of 5.3 (now without `b 0 = 0`) was recomputed and holds for every finitely supported `b`. There are no small corrections and no format notes. Left for a human, as before: none of the cited sources could be read legally, so no source locator, wording or arrangement was checked against a text.

## Previous findings

- C01 — repaired: `not_exists_sar_nearestNeighbourCar` now reads `¬∃ b τ2, ∀ u, σ2 / carSymbol … u = τ2 / ‖sarSymbol b u‖ ^ 2`; the route of 5.3 says the support is nonempty and the width translation invariant.
- C02 — repaired: the *Needs:* line of Layer 2 ends "MarkovRandomFieldsAndAutoModels 1.2–1.3 (for the last bullet of 2.1 only)"; the scope list, the supplier contract and the description's supplier entry say the same.
- N01 — repaired: the negative control of 1.1 names `Q = [[2, 0.5], [0.5, 1]]`, `b = (1, −1)` "as in the third Check".
- N02 — repaired: the header is now a comment saying that the `#check` lines pin the library declarations the README names in code font; every such name of the README occurs in the file.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.3 strictness for `d ≥ 2`, every `b` (`not_exists_sar_nearestNeighbourCar`) | `b = δ₀` (`P_b ≡ 0`); `τ² = 0`; `P*` with a zero or negative values (`2d|c| ≥ 1`); `b₀ ≠ 0`; lattice sets in a 3×3 window | `b = δ₀`: right side `0`, left side `σ_e²/P* ≠ 0` where `P* ≠ 0` (mean of `P*` is `1`); max of `⟨w,·⟩` on `{0, ±e_k}` for `w = e₁, e₂, e₁+e₂, e₁−e₂`: `1, 1, 1, 1`; nonempty subsets with all four widths `1`: `0` of `511` | true without `b₀ = 0` | none |
| 5.3 route, width of the support of `P_b` | support translated by `t`; constant term `1 − b₀` | width `max − min` of `⟨w,·⟩` unchanged by `t`; product `P_b(z)P_b(z⁻¹)` has top `w`-degree `max − min`, equal to `1` from `P*` | agrees | none |
| 2.1 last bullet against MarkovRandomFieldsAndAutoModels 1.2–1.3 | hypotheses compared at that roadmap's open head | its 1.3: nonempty standard Borel factors, `ρ i` σ-finite, `π` measurable, `(Measure.pi ρ).withDensity π` a probability measure; conclusion `CondIndepFun` of `x i` and the sites outside `{i} ∪ ∂i` given `∂i`: the contract as stated here | agrees | none |
| 1.1 negative control (normalizing constant) | `Q = [[2, .5], [.5, 1]]`, `b = (1, −1)` | `det Q = 1.75`, `Q⁻¹b = (6/7, −10/7)`, `bᵀQ⁻¹b = 16/7`, `e^{8/7} = 3.135715`; this is the third Check's data | agrees | none |

The rows for the untouched statements stand as in the previous review, of `ce463f1`.

- Source locators checked against the text: 0 (no cited source readable; the changed passages add no locator).
- Library declarations opened at the pin: 1 (`AddMonoidAlgebra.supDegree_mul`, pinned by `#check` in `Suggested.lean`, elaborates); the README's code-font library names were matched against the `#check` block, none missing.
- Cross-roadmap citations resolved: 2 sections (MarkovRandomFieldsAndAutoModels 1.2 and 1.3, at its open head), both present with the hypotheses the contract states.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, `sorry` the only warning (36). One-tactic probe on a separate copy (`rfl`, `simp`, `simp` with the three definitions unfolded, `infer_instance`) of the changed theorem: none closes. Its elaborated hypotheses are `2 ≤ d`, `c ≠ 0`, `0 < σ2`, as in the README.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the folder is changed.
- Pull request text: the title and description agree with this head (36 `sorry`, the supplier entry for MarkovRandomFieldsAndAutoModels §§1.2–1.3, the strict inclusion for `d ≥ 2` stated without a restriction on `b`).
- Seeded sample within the changed passages: 1.1 (a Check only, recomputed) and 2.1 (cites no external source; its supplier citation resolved).

Overlap check: read MarkovRandomFieldsAndAutoModels (open), SecondOrderRandomFields (main), SpatialLinearPredictionAndLikelihood (open), as in the previous review; the change adds a citation of MarkovRandomFieldsAndAutoModels 1.2–1.3 (owner: that roadmap) and no object; nothing has two owners.

Source independence: changed passages only; 0 passages compared with 0 sources, because no cited text could be read legally and the change adds no sourced statement; largest share RH (Rue–Held 2005), about 20 of 63 locators; contents not compared with RH (table of contents not read); the change adds, removes or reorders no layer.

Research link: Layers 6–7 state the spectral and finite-element results of Lindgren, Rue and Lindström (2011), the SPDE approach to Matérn fields; Layers 1–4 the Gaussian Markov random field theory of Rue and Held (2005). Rests on the README's Summary and References; no source text was read.

## Not verifiable

- RH (Rue–Held 2005), HB (Rue–Held, Handbook chapter 12), LRL (Lindgren–Rue–Lindström 2011), GG (Gaetan–Guyon 2010), Cressie (1993), Chilès–Delfiner (2012), Spodarev (LNM 2068): no open copy, as in the previous review; none was looked for again, since the changed passages add no locator.
- GG, Proposition 1.8(2), pp. 32–33, cited beside the changed route of 5.3 (the README says its proof assumes the support of `b` inside that of `c`): not readable; the route here was checked by computation instead.

## Source issues

- none

## For the human reviewers

- **Not tested.** RH (Rue–Held 2005) has the largest share of locators (about 20 of 63); neither its text nor its table of contents could be read, and no other cited source could either. No locator, wording or arrangement was checked against a source.
- **Licence.** `README.md`, section "Prior formalization", says several statements are proved in the author's own repository lean-MSSS (Apache-2.0, commit 6826ba2, `MSSS/Lattice/GaussianMarkov.lean`, `MSSS/Lattice/SPDE.lean`), with the same declaration names; the repository was not opened.
- **Source errata claimed by the roadmap.** The README (5.2) says Gaetan–Guyon, Example 1.9(2), p. 33, and Cressie, p. 409, print wrong coefficients; someone holding the books could confirm before these enter the errata register.
