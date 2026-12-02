# Review of PadicHodgeTheory (pull request #3429 at 62d7d92)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `08d5774`, so this round reads the pull request's title and description against this head and re-resolves the imports of §0.5 against PadicPeriodRings §4.1, whose Frobenius-injectivity paragraph changed. The previous small correction is repaired (the description now names Brinon's argument, as the supplier does), every object §0.5 imports is still stated by the supplier, and the description's account of this folder is accurate. Accepted, with no finding, no small correction and no format note; one point is left for the human reviewers, as before.

## Previous findings

- C01 (small correction; the previous report had no finding) — repaired: the description now reads "The supplier proves Frobenius injectivity on A_max and B_max by Brinon's direct argument (Lemmas 1–3, Proposition 1 and Theorem 1)", which is what PadicPeriodRings §4.1 does (its README lines 423–436).

## Verified sound

| Statement | Instances | Values | Result |
|---|---|---|---|
| §0.5's imports from PadicPeriodRings §4.1 (`A_max`, `B_max⁺`, `B_max`, `A_max,K`, `B_max,K⁺≅K⊗_{K₀}B_max⁺`, both injective maps; lines 178–197, 1511) against the supplier as changed | each object looked up in the supplier at this head | carriers, Frobenius, Galois, `θ`: supplier 410–421; `K⊗_{K₀}B_max⁺→B_dR⁺`: 417–418, 455; ramified ring and norm comparisons: 444–446; `θ_v`: 451–455 | all resolve; no import lost |
| Supplied Frobenius on `A_max`: the supplier's corrected inclusion `I^n⊆x^(n−1)A_max+pA_max`, `I=(π,p)^(p−1)A_max+xA_max`, `π^p=px` (supplier 428–434) | mod `p` in `(O_C^♭/p^♭)[x]`; `p=2`; `n=pm+1`; the uncorrected exponent | `π^(2(p−1))=0` since `2(p−1)≥p` (`p=2`: `π²=0`); `I^n` spanned by `x^n`, `π^(p−1)x^(n−1)`; `n=pm+1` gives `(x^(pm))`; `π^(p−1)x^(pm−1)∈I^(pm)`, not in `(x^(pm))` | corrected inclusion holds, also at `p=2`; consistent with §0.5's Check `ξ∈pA_max` |
| `potentiallyMultiplicativeTwistReduction` (`Suggested.lean`, unchanged) | elaborated at head | exit 0; `declaration uses sorry` (line 70) the only diagnostic | unchanged |

The rows of the previous review for untouched statements stand as in the previous review, of `08d5774`.

- Source locators: none added or changed in the folder since `08d5774`; the seeded sample has no changed passage to fall in, and its sections stand as read in the earlier reviews.
- Cross-roadmap citations resolved at this head: 1 supplier section with 9 imported objects, PadicPeriodRings §4.1 (rows above). The supplier's reference list drops Caruso; this README never cited it.
- Record against the merge base: 17 lines changed in `TauCetiRoadmap/PadicHodgeTheory/README.md` (§0.5 and the PadicPeriodRings supplier paragraph); no layer, heading or Lean declaration added, removed or retitled.
- Title and description against this head: the bullet on §0.5 ("consume this whole package while retaining its additional logarithm and associated-graded comparison theory") matches lines 178–199; the Brinon sentence, with the exponent correction and `p=2`, matches the supplier's lines 423–438; the Colmez separation matches lines 185–197; the description says this roadmap on main is revised and that no `Suggested.lean` statement changes. No sentence about this folder is contradicted.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 42 roadmaps, 368 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicHodgeTheory/Suggested.lean`: exit 0, `sorry` the only warning; the file is unchanged, so signatures and the one-tactic probe stand as before.
- Changes outside the pull request's own folders: none.
- Overlap check: read PhiGammaModulesAndIwasawaCohomology, FiniteFlatGroupsAndIntegralPadicHodgeTheory, CohomologyComparisons; nothing shared. The maximal period rings, unramified and ramified, have the single owner PadicPeriodRings §4.1, which hands the logarithm and associated-graded theory to PadicHodgeTheory §0.5.
- Source independence: changed passages only; the folder has none since `08d5774`, so 0 passages compared; largest share Brinon–Conrad as in the earlier reviews; arrangement not compared (no layer added, removed or reordered).
- Research link: the roadmap states Fontaine's period-ring formalism and its admissibility theorems (Colmez–Fontaine), Berger's differential equation of a de Rham representation (2002), Fontaine–Laffaille and Scholze's comparison for rigid-analytic varieties (2013), as prerequisites of the comparison layers; README summary and references.

## Not verifiable

- The items of the earlier reviews stand unchanged (Kottwitz 1986, Fontaine 1982, the printed pages of Gleason–Lim–Xu, Heuer, Qian and Nakamura); nothing in the folder changed.
- Brinon's manuscript, which the supplier cites and says it corrects in Proposition 1, was not opened in this review: it is the supplier's citation, and only the inclusion as the supplier states it was recomputed (table above).

## Source issues

- none

## For the human reviewers

- Ownership: `A_max`, `B_max`, the ramified ring `B_max,K⁺≅K⊗_{K₀}B_max⁺` and the injectivity of `K⊗_{K₀}B_max⁺→B_dR⁺`, constructed and proved in §0.5 on `main`, become imports from PadicPeriodRings §4.1 (README lines 178–197). The section, Checks and statements stay; whether the record may change owner is yours.
