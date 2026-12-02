# Review of PadicHodgeTheory (pull request #3429 at 85c96fe)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `edb49ec`: the one sentence of §0.5 that wrote the tensor subscript with parentheses now writes `K⊗_{K₀}B_max⁺→B_dR⁺` and `K⊗_{K₀}B_cris→B_dR`, as the rest of §0.5, the supplier contract and PadicPeriodRings §4.1 do. The change alters notation only, the statement and its citations are as the previous review verified them, and that review's format note is settled. Accepted, with no finding, no small correction and no format note. One point is left for the human reviewers, as before: objects that §0.5 constructs on `main` change owner.

## Previous findings

- The previous review, of `edb49ec`, had no finding. Its one other remark, at this head:
- N01 — repaired: "Use the injective maps `K⊗_{K₀}B_max⁺→B_dR⁺` and `K⊗_{K₀}B_cris→B_dR` supplied by PadicPeriodRings §4.1" (line 194); lines 181 and 1511 and the supplier's §4.1 use the same spelling.

## Verified sound

| Statement | Instances | Values | Result |
|---|---|---|---|
| Imported injectivity of `K⊗_{K₀}B_max⁺→B_dR⁺`, `K⊗_{K₀}B_cris→B_dR` (§0.5, line 194; only the subscript spelling changed) | `K=K₀`; tensor over `ℚ_p` with `K₀≠ℚ_p`; spelling against lines 181, 1511 and the supplier | `K=K₀`: `B_max⁺⊂B_dR⁺`; `K₀⊗_{ℚ_p}K₀` has zero divisors mapping to a field, so `K₀` is the right base; three other occurrences all braces | holds; supplier §4.1 states both maps (its README lines 418, 447, 459) |
| `potentiallyMultiplicativeTwistReduction` (`Suggested.lean`, unchanged) | elaborated at head | exit 0; `declaration uses sorry` (line 70) the only diagnostic | unchanged |

The rows of the previous review for untouched statements stand as in that review, of `edb49ec`.

- Source locators: none added or changed by the diff; the Colmez locators of line 195 stand as read in the previous review. Seeded sample: §0.5 is in it; its changed sentence keeps the statement and locators (Proposition 8.14, p. 62; the `θ_v` expansion, p. 60) verified there. No other sampled section lies in or depends on the changed line.
- Cross-roadmap citations resolved at this head, 1: PadicPeriodRings §4.1 for both injective maps (its README lines 418, 438, 447, 459, same subscript spelling).
- Record against the merge base: no layer, heading or Lean declaration added, removed or retitled by the diff.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 42 roadmaps, 368 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicHodgeTheory/Suggested.lean`: exit 0, `sorry` the only warning; the file is unchanged since `edb49ec`, so signatures and the one-tactic probe stand as before.
- Changes outside the pull request's own folders: none. Title and description read against this head: the bullet on §0.5 ("consume this whole package while retaining its additional logarithm and associated-graded comparison theory") is accurate; a notation change needs no mention.
- Overlap check: read PhiGammaModulesAndIwasawaCohomology, FiniteFlatGroupsAndIntegralPadicHodgeTheory, CohomologyComparisons; nothing shared. The maximal period rings, unramified and ramified, have the single owner PadicPeriodRings §4.1.
- Source independence: changed passages only; 1 passage compared with 1 source (Colmez, *Espaces de Banach de dimension finie*), nothing shared beyond the formula; largest share Brinon–Conrad as in the earlier reviews; arrangement not compared (the diff adds, removes and reorders no layer).
- Research link: the roadmap states Fontaine's period-ring formalism and its admissibility theorems (Colmez–Fontaine), Berger's differential equation of a de Rham representation (2002), Fontaine–Laffaille and Scholze's comparison for rigid-analytic varieties (2013), as prerequisites of the comparison layers; README summary and references.

## Not verifiable

- The items of the earlier reviews stand unchanged (Kottwitz 1986, Fontaine 1982, the printed pages of Gleason–Lim–Xu, Heuer, Qian and Nakamura); the diff touches none of them.

## Source issues

- none

## For the human reviewers

- Ownership: `A_max`, `B_max`, the ramified ring `B_max,K⁺≅K⊗_{K₀}B_max⁺` and the injectivity of `K⊗_{K₀}B_max⁺→B_dR⁺`, constructed and proved in §0.5 on `main`, become imports from PadicPeriodRings §4.1 (README lines 178–197). The section, Checks and statements stay; whether the record may change owner is yours.
