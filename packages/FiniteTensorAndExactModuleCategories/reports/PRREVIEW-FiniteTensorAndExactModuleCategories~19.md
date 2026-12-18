# Review of FiniteTensorAndExactModuleCategories (pull request #6418 at c55460b)
**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 14 lines changed since `a584646`: the locator of the projective tensor-action formulas of §0.5 is now a numbered proposition that the source contains and that states the formulas, and the three Mathlib names of the Conventions comparison carry their namespaces. Both points of the previous report are repaired and the repairs introduce nothing new. No finding, no small correction, no format note; nothing is left for a human to decide.

## Previous findings

The previous report (of `a584646`) had no finding; its small correction and its format note are accounted for here.

- C01 — repaired: "the projective action calculation of [EO] Proposition 2.2 (= [EGNO] Proposition 6.1.2), taken with `Z=S_j`" in §0.5, and "Proposition 2.2 in §2.2 (= [EGNO] Proposition 6.1.2)" in the reference entry.
- N01 — repaired: `CategoryTheory.Limits.hasBinaryBiproduct_of_total`, `CategoryTheory.monoidalOfHasFiniteCoproducts`, `CategoryTheory.Limits.biprodIso`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.5: `P_i⊗S_j ≅ ⊕_l N_(l,d(j))^i P_l` against the newly cited EGNO Proposition 6.1.2 with `Z=S_j` | general; `Vec_{ℤ/3}`, `i=j=1` | source: `[Z:X_j]=1` only at `j`, coefficient `N^i_(k,j*)`; README: `N_(l,d(j))^i`, `d(j)=j*` (coev `𝟙→S_j⊗S_d(j)`); `ℤ/3`: `l+2=1`, `l=2`, `S_1⊗S_1=S_2` ✓ | agree | none |
| §0.5: `S_j⊗P_i ≅ ⊕_l N_(e(j),l)^i P_l` against the same proposition | general; `Vec_{ℤ/3}`, `i=j=1` | source coefficient `N^i_(*j,k)`; README `N_(e(j),l)^i`, `e(j)=*j` (ev `S_j⊗S_e(j)→𝟙`); `ℤ/3`: `2+l=1`, `l=2` ✓ | agree | none |
| Conventions: total equation gives the biproduct, via the now qualified name | declaration opened | `hasBinaryBiproduct_of_total (b : BinaryBicone X Y) (total : b.fst ≫ b.inl + b.snd ≫ b.inr = 𝟙 b.pt) : HasBinaryBiproduct X Y` | as the text uses it | none |

The rows for the untouched statements stand as in the previous review, of `a584646`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5 (changed) | no other roadmap in the changed sentence (*Needs:* line unchanged) | n/a | n/a | the changed Conventions sentences cite Mathlib only |

- Source locators checked against the text: 1 new (EGNO Proposition 6.1.2, EGNO lines 6102–6114, both formulas and the adjunction route the README names); EO Proposition 2.2 stands as read for the previous review.
- Library declarations opened at the pin: 3, all present in the namespaces now written (`Mathlib/CategoryTheory/Preadditive/Biproducts.lean`, `Mathlib/CategoryTheory/Limits/Shapes/BinaryBiproducts.lean`, `Mathlib/CategoryTheory/Monoidal/OfHasFiniteProducts.lean`).
- Cross-roadmap citations: BasedRingsAndFusionGradings cites the same calculation as "[EO] §2, Propositions 2.1–2.2", consistent with the new locator; no id cited here is dropped by an open pull request, and this pull request drops none.
- Change against main: 74 lines of the README, one heading added (§0.6), none removed; no layer removed or retitled; `Suggested.lean` unchanged. Nothing changes outside the pull request's ten roadmap folders.
- Elaboration of `TauCetiRoadmap/FiniteTensorAndExactModuleCategories/Suggested.lean`: four `sorry` warnings (lines 66, 72, 82, 90), nothing else. Automatic checks: all passed.
- Dependency check output: `depcheck: 42 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: its sentences on this folder (projective tensor-action and Cartan matrices; the last paragraph on EGNO 1.2.1, 1.3.1 and the direct-sum example; 13 numbered statements kept) agree with this head; the change since `a584646` alters nothing they describe.
- Overlap: the one other open pull request changing this folder merges cleanly.

Overlap check: read TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, BraidedFusionAndModularData; nothing shared.

Source independence: changed passages only; 1 passage compared with 1 source (EGNO Proposition 6.1.2), none shared beyond the forced formulas; largest share EGNO; contents not compared (no layer added, removed or reordered).

Research link: §0.6 is the Deligne–Milne semisimplicity of the unit and the Etingof–Ostrik absence of unit self-extensions as given in Etingof–Gelaki–Nikshych–Ostrik (2015, §§4.3–4.4); Layers 2–3 are their exact module categories, with Douglas–Schommer-Pries–Snyder (2014), prerequisites of tensor Morita theory; rests on the README's sources, both read.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (AMS Math. Surveys Monogr. 205, 2015; AMS notice in the text read), Douglas–Schommer-Pries–Snyder (Kyoto J. Math. 59, 2019; arXiv journal reference) and Etingof–Ostrik (Moscow Math. J. 4, 2004; per EGNO's bibliography). No cited author matches the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
