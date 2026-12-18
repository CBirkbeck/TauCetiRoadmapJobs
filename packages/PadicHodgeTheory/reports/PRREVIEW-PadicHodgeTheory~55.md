# Review of PadicHodgeTheory (pull request #7026 at f86d71a)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head `4bedce6` that the previous review accepted, so this round reads the pull request's title and description against the head. They describe the change correctly: the folder's only change against `main` is the citation closing §3.8's descent clause, extended from ArithmeticGaloisRepresentations §§1.5 and 2.10 to §§1.5, 2.10 and 5.13a, which is what the description's table row says, and the six commits added since `4bedce6` (in five other folders) are each stated in a paragraph of the description. Accepted: no findings, no small corrections, no format notes, and nothing left for a human to decide.

## Previous findings

- The previous review, of `4bedce6`, had no findings, small corrections or format notes; there is nothing to repair.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.8 descent clause, geometric case (cited to ArithmeticGaloisRepresentations §5.13a, the citation the description's row names) | `F = ℚ`, `ρ = χ_ℓ` on `E = ℚ_ℓ(√ℓ)`, read over `ℚ_ℓ` and extended to `ℚ̄_ℓ` | Ram `= {ℓ}`, finite; as a `ℚ_ℓ`-space `dim V = 2`, Hodge–Tate weight 1 twice, `dim D_dR = 2`: geometric; over `ℚ̄_ℓ` geometric by §5.13a's invariance under `E ⊆ E'` | agree | none |
| same, negative control | odd `ℓ`, `s ∈ ℤ_ℓ ∖ ℤ`, `⟨χ_ℓ⟩^s` over `ℚ_ℓ` and over `ℚ̄_ℓ` | Ram `⊆ {ℓ}`; Sen weight `s ∉ ℤ`, so `dim D_dR = 0 ≠ 1` on the descent: not geometric on either side | agree | none |

The rows of the previous review for the other statements stand as in the previous review, of `4bedce6`: the folder is unchanged since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.8 | ArithmeticGaloisRepresentations §5.13a | yes, at this head | yes: *GaloisRep.IsGeometric*, invariant under isomorphism and under coefficient extension `E ⊆ E'` | since `4bedce6` this pull request changed only the *Needs* line of §5.13a's function-field target (it now also lists §§1.2 and 1.7) and one sentence of §1.19; the number-field statement §3.8 uses is untouched |

- The pull request's text against the head. Title: the change is review repairs to roadmaps on `main`; true of this folder (2 changed lines against the merge base, no heading, layer or Lean declaration removed or added). Table row for this folder ("§3.8 descent clause cites ArithmeticGaloisRepresentations §5.13a"): matches the word-level change `§§1.5 and 2.10` → `§§1.5, 2.10 and 5.13a`. "Twelve repair commits": the branch has 18 commits, the first twelve the cherry-picked repairs and the other six the further changes that the description's paragraphs on ClassFieldTheory, AnalyticNumberTheoryPartI, ArithmeticGaloisRepresentations, FactorRigidity (two commits) and NeronModelsAndSemistableAbelianVarieties each state. "The 10 changed READMEs" and "the two `Suggested.lean` files": 10 and 2 in the diff against `main`.
- Spot checks of the description's claims about the other folders, at this head: `isEmpty_starAlgEquiv_spatialTensor_freeGroup` is declared in FactorRigidity's `Suggested.lean` and named in its README; its 4.1 *Needs* line cites §§3.1–3.2; the Néron contracts give Mathlib `9a422c5b` and Tau Ceti `f98bd9c3`, the revisions of `lake-manifest.json`; `TauCeti.quadraticNormSubgroup_eq_top_of_isSquare` (`TauCeti/NumberTheory/HilbertSymbol/NormSubgroup.lean`) and `TauCeti.quadraticNormSubgroup_index_eq_two_of_not_isSquare` (`TauCeti/NumberTheory/LocalField/QuadraticForm/Bimultiplicativity.lean`) exist at the pin; the conflict with #6712 in ArithmeticGaloisRepresentations' README is as the description says.
- Changed passages since `4bedce6`: none in the folder. The seeded sample falls outside changed text and was not re-verified; no source locator was opened this round.
- Cross-roadmap citations resolved: 1 (table above). No citation of this README is unresolved on `main` or at the open heads.
- `Suggested.lean` (unchanged, 3 declarations) elaborates with exit 0 and one warning, `declaration uses sorry` at line 70; the elaborated signatures keep every binder (`NormedField`, `IsUltrametricDist`, `ValuativeRel`, `IsNonarchimedeanLocalField`, `CharZero`, `E.IsElliptic`).
- Automatic checks: all passed; the note on a bare `import Mathlib` is form only.
- Dependency check: `depcheck: 42 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlaps: a trial merge of this head with `main` is clean. No id this README cites is dropped by an open pull request, and this pull request drops none. #4629 changes this README and conflicts with this head; the description's shared-folders paragraph lists it and states the rule (whichever merges second is rebased onto the first).
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared with the changed text. The predicates of §3.8 are owned by ArithmeticGaloisRepresentations §§2.10 and 5.13a and cited here; their stability under tensor operations is §3.8's.

Source independence: changed passages only; the folder has no changed passage since `4bedce6`, so 0 passages were compared this round; largest share Brinon–Conrad, as in the previous reviews (about 32 of 131 locators); contents not compared (no layer added, removed or reordered).

Research link: §3.8 gives the stability properties of Fontaine–Mazur geometric representations, the notion Khare–Wintenberger (2009, §5.1) use and ArithmeticGaloisRepresentations §5.13a defines; the comparison headlines are those of Scholze 2013 and Bhatt–Morrow–Scholze 2018. Rests on the README's overview and references.

Scope: mainstream mathematics — the change is a citation correction and adds no target. Headline sources: Scholze, Forum Math. Pi 1 (2013) e1; Colmez–Fontaine, Invent. Math. 140 (2000); Berger, Invent. Math. 148 (2002); Fontaine, Astérisque 295 (2004). Venues read from the Numdam header and from bibliographies in cached arXiv texts.

## Not verifiable

- The description's count of lines the five parts add and `main` lacks (115, of which 113 are on this branch) was not recomputed: the parts' branches were not read.

## Source issues

- none

## For the human reviewers

- none
