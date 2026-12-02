# Review of PadicHodgeTheory (pull request #3429 at 08d5774)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `85c96fe`, so this round reads the pull request's title and description against this head and re-resolves the citations of §0.5 against PadicPeriodRings §4.1, which did change. Every object §0.5 imports is still stated by the supplier, and the description's account of this folder is accurate. Accepted, with no finding and one small correction (a sentence of the description names a proof route the supplier no longer uses); one point is left for the human reviewers, as before.

## C01 — The description says the supplier proves Frobenius injectivity by Caruso's radius-indexed isomorphisms; at this head it follows Brinon

The description reads: "The supplier now cites Caruso’s radius-indexed Frobenius isomorphisms as the injectivity proof route." A reader who looks for that route in PadicPeriodRings §4.1 does not find it: the paragraph on Frobenius injectivity (its README lines 423–434) now follows Brinon, *On the injectivity of Frobenius on p-adic period rings*, Lemmas 1–3 and Proposition 1, through `x=[p^♭]/p`, `A_max/p≅(O_C^♭/p^♭)[x]` and `φ(x)=p^(p−1)x^p`; Caruso stays in the References only for the radius-indexed rings and `A_1=A_max`. The sentence was written for an earlier head.

Text that would be right: "The supplier proves Frobenius injectivity on `B_max` by Brinon's direct argument (Lemmas 1–3 and Proposition 1 of *On the injectivity of Frobenius on p-adic period rings*)." Nothing in PadicHodgeTheory depends on the route: §0.5 imports the Frobenius, not its proof.

## Previous findings

- The previous review, of `85c96fe`, had no finding, no small correction and no format note; there is nothing to carry.

## Verified sound

| Statement | Instances | Values | Result |
|---|---|---|---|
| §0.5's import of `A_max`, `B_max⁺`, `B_max`, `A_max,K`, `B_max,K⁺≅K⊗_{K₀}B_max⁺`, both injective maps (lines 178–197, 1511), against the supplier as changed | each imported object looked up in PadicPeriodRings §4.1 at this head | carriers and Frobenius, Galois, `θ`: supplier lines 409–421; `A_cris→A_max`: 416; ramified ring, norm comparisons, `σ`-base-changed Frobenius: 437–444; `θ_v` proof: 446–452; `K⊗_{K₀}B_cris→B_dR`: 462 | all resolve; no import lost by the supplier's edits |
| Supplied Frobenius on `A_max` (the supplier's rewritten injectivity route, imported by §0.5 as "their Frobenius") | `x=[p^♭]/p`, `ξ=[p^♭]−p`; `p=2` | `ξ/p=x−1`, so `A_inf[ξ/p]=A_inf[x]`; `φ(x)=[p^♭]^p/p=p^(p−1)x^p`; mod `p`: `A_inf[X]/(p,pX−[p^♭])=(O_C^♭/p^♭)[X]`; `p=2`: `φ(x)=2x²` | consistent with §0.5's Check `ξ∈pA_max`; holds |
| `potentiallyMultiplicativeTwistReduction` (`Suggested.lean`, unchanged) | elaborated at head | exit 0; `declaration uses sorry` (line 70) the only diagnostic | unchanged |

The rows of the previous review for untouched statements stand as in the previous review, of `85c96fe`.

- Source locators: none added or changed in the folder since `85c96fe`; the seeded sample has no changed passage to fall in, and its sections stand as read in the earlier reviews.
- Cross-roadmap citations resolved at this head, 1 supplier section with 9 imported objects: PadicPeriodRings §4.1 (rows above).
- Record against the merge base: 17 lines changed in `TauCetiRoadmap/PadicHodgeTheory/README.md` (§0.5 and the PadicPeriodRings supplier paragraph); no layer, heading or Lean declaration added, removed or retitled.
- Title and description against this head: the bullet "Update PadicHodgeTheory §0.5 to consume this whole package while retaining its additional logarithm and associated-graded comparison theory" matches lines 178–199 (logarithm `λ` and the `B_HT` graded isomorphism remain targets); the Colmez separation matches lines 185–197 and the reference entry at line 1601; the description says this roadmap on main is revised; one sentence is out of date (C01).
- Automatic checks at this head: all passed. Dependency check: `depcheck: 42 roadmaps, 368 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicHodgeTheory/Suggested.lean`: exit 0, `sorry` the only warning; the file is unchanged, so signatures and the one-tactic probe stand as before.
- Changes outside the pull request's own folders: none.
- Overlap check: read PhiGammaModulesAndIwasawaCohomology, FiniteFlatGroupsAndIntegralPadicHodgeTheory, CohomologyComparisons; nothing shared. The maximal period rings, unramified and ramified, have the single owner PadicPeriodRings §4.1, which hands the logarithm and associated-graded theory to PadicHodgeTheory §0.5 (its README lines 420–421).
- Source independence: changed passages only; the folder has none since `85c96fe`, so 0 passages compared; largest share Brinon–Conrad as in the earlier reviews; arrangement not compared (no layer added, removed or reordered).
- Research link: the roadmap states Fontaine's period-ring formalism and its admissibility theorems (Colmez–Fontaine), Berger's differential equation of a de Rham representation (2002), Fontaine–Laffaille and Scholze's comparison for rigid-analytic varieties (2013), as prerequisites of the comparison layers; README summary and references.

## Not verifiable

- The items of the earlier reviews stand unchanged (Kottwitz 1986, Fontaine 1982, the printed pages of Gleason–Lim–Xu, Heuer, Qian and Nakamura); nothing in the folder changed.
- Brinon's manuscript, which the supplier now cites, was not opened in this review: it is the supplier's citation, and only the identities in the table were recomputed.

## Source issues

- none

## For the human reviewers

- Ownership: `A_max`, `B_max`, the ramified ring `B_max,K⁺≅K⊗_{K₀}B_max⁺` and the injectivity of `K⊗_{K₀}B_max⁺→B_dR⁺`, constructed and proved in §0.5 on `main`, become imports from PadicPeriodRings §4.1 (README lines 178–197). The section, Checks and statements stay; whether the record may change owner is yours.
