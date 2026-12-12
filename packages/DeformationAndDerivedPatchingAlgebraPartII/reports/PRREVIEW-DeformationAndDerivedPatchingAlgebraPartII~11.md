# Review of DeformationAndDerivedPatchingAlgebraPartII (pull request #5319 at 7352636)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 76 changed lines since `d39b787`. The new section K0.8 (transport of systems of parameters along completion, quotients, finite maps and flat local maps), its two added list entries, every pinned Tau Ceti and Mathlib declaration it names, and the two consumer sections that cite it were checked by computation and at the pins; the criterion and its four cases hold, the Checks are true, and nothing else states the result. No findings; one small correction, on untouched text, and no format notes; nothing is left for a human to decide.

## Previous findings

- The previous review (at `7550235`) had no findings, no small corrections and no format notes, so there is nothing to repair. The folder's text has changed since that head only because `main` was merged into the branch (the module blowing-up now stands in K3.7 on `main`); against the merge base the pull request's change to the folder is the same 76 added lines.

## C01 — Untouched text: the heading of the Tau Ceti contracts names a commit that is no longer the pin

In `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebraPartII/README.md`, the heading "From Tau Ceti (pinned at `2fd255d997f47c0b5d834ee416c7015d55444ce5`)" (line 2230) and the Mathlib heading above it (line 2188, `1b1ccf4b…`) give commits that the repository's `lake-manifest.json` no longer pins: it pins Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008` and Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`. The entry this pull request adds under the first heading says, correctly, that its four modules are read at `f98bd9c`, so a reader now finds two commits in one list and cannot tell which the older entries were read at. This is for a separate pull request: either say in the headings that the entries below were read at those commits, or re-read them at the present pin. The added entry needs no change.

## Verified sound

"SOP" means `TauCeti.IsSystemOfParameters`; `k` is a field.

| Statement | Instances tried | Left / construction value | Right / comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| K0.8 criterion (`rad(φ(𝔪)S) = 𝔫`, `dim S = dim R`) | General proof; `d = 0`; `S` non-Noetherian | `𝔪^N ⊆ (x)`, `N ≥ 1` forced since `(x) ⊆ 𝔪`; `(φ(𝔪)S)^N ⊆ (φ(x))S ⊆ 𝔫` | radical of left is `𝔫`; length `d = dim S`; `d = 0`: empty list, SOP iff `dim S = 0` | Holds | — |
| K0.8 "so `φ` is local" | `rad(φ(𝔪)S) = 𝔫` | `φ(𝔪) ⊆ 𝔫` | non-units map to non-units | Holds | — |
| K0.8 completion | `R` Noetherian local, `I = 𝔪` | max ideal of `R̂` is `𝔪R̂` (`maximalIdeal_eq_map_of_le`, needs `I` f.g.) | `dim R̂ = dim R` (`AdicCompletion.ringKrullDim_eq`) | Holds | — |
| K0.8 quotients | `R = k⟦x,y,z⟧/(xy,xz)`, `I = (x)` and `I = (y,z)`; `I = R` | `dim R/I = dim R ≥ 0` forces `I ≠ R`; max ideal `𝔪/I` | `R/(x)`: `(y,z)` SOP; `R/(y,z)`: `(x,0)`, length 2, dim 1 | Holds; dimension needed | — |
| K0.8 finite maps | `k⟦u,v⟧ → k⟦x,y⟧`; `k⟦x⟧ → k`; `k → k[ε]/(ε²)` | `S/𝔪S` finite over `R/𝔪`, nonzero (contraction of `𝔫` is `𝔪`), Artinian local: `𝔫^n ⊆ 𝔪S` | `(x²,y²)` SOP; `(0)` length 1, `dim k = 0`; empty list, `dim = 0`: SOP | Holds; dimension needed | — |
| K0.8 flat maps | `k → k⟦y⟧`; `R → R̂`; `rad(𝔪S) = 𝔫` | `dim S = dim R + dim S/𝔪S`; `dim S/𝔪S = 0` since `𝔫` is the only prime over `𝔪S` | `k → k⟦y⟧`: fibre dim 1, empty list not SOP of `k⟦y⟧` | Holds; radical needed | — |
| Check 1 (dimension condition) | `R = k⟦x,y,z⟧/(xy,xz)` | `dim R = 2` (components `V(x)`, dim 2; `V(y,z)`, dim 1); `R/(x+y,z) = k⟦x⟧/(x²)` | images `(x,0)` in `k⟦x⟧`, `(y,z)` in `k⟦y,z⟧` | True | — |
| Check 2 (radical condition) | `k⟦x⟧ → k⟦y⟧`, `x ↦ 0` | local, dims 1 and 1; image `(0)` | `rad(0) = (0) ≠ (y)` | True | — |
| Check 3 (finite) | `k⟦x⟧ → k`; `u ↦ x²`, `v ↦ y²` | length 1 against `dim k = 0` | `k⟦x,y⟧/(x²,y²)` of length 4, Artinian | True | — |
| Check 4 (dimension 0) | `dim R = dim S = 0` | only SOP is `[]` (`eq_nil_of_ringKrullDim_eq_zero`) | `[]` SOP iff `dim S = 0` (`isSystemOfParameters_nil_iff`) | True | — |
| Definition quoted in K0.8 and in the Tau Ceti entry | `TauCeti.IsSystemOfParameters` at the pin | README: length `dim R`, `rad (xs) = 𝔪` | fields `length_eq`, `radical_ofList_eq`; no Noetherian hypothesis in the structure | Agrees | — |
| Consumer line (README 2083–2084) | DirectSummandsAndBigCohenMacaulay §4.7, §0.4 at this head | claimed: completion, quotients, flat in §4.7; finite in §0.4 | §4.7 route: `B/P` (equal dim), `B̂`, flat `B → B′` with `m_B B′ = m_{B′}`; §0.4: finite injective local, equal dim | Agrees | — |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (lines 2083–2084) | DirectSummandsAndBigCohenMacaulay §4.7 | yes | yes | proof route of (1), (2), (4) and its Needs line cite §K0.8 |
| Downstream consumers (lines 2083–2084) | DirectSummandsAndBigCohenMacaulay §0.4 | yes | yes | third law (finite injective local map of equal dimension); Needs line cites §K0.8 |

K0.8's own Needs line cites no roadmap, only Tau Ceti and Mathlib declarations.

- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): 10. `TauCeti.IsSystemOfParameters`, `.exists_pow_le` (`[IsNoetherianRing R]`), `.eq_nil_of_ringKrullDim_eq_zero` in `TauCeti/RingTheory/LocalRing/SystemOfParameters.lean`; `TauCeti.AdicCompletion.maximalIdeal_eq_map_of_le`, `.ringKrullDim_eq` in `TauCeti/RingTheory/AdicCompletion/LocalRing.lean`; `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul` in `TauCeti/RingTheory/KrullDimension/Integral.lean`; `TauCeti.ringKrullDim_eq_ringKrullDim_add_ringKrullDim_quotient_map_maximalIdeal` in `TauCeti/RingTheory/KrullDimension/Fiber.lean`; Mathlib `IsArtinianRing.of_finite`, `Algebra.HasGoingDown.of_flat`, `AdicCompletion`. Each exists with the hypotheses the added "From Tau Ceti" entry gives.
- Duplication by object: the pinned Tau Ceti has only `IsSystemOfParameters.quotient` (the quotient by one parameter, dimension dropping) and no transport along a homomorphism; Mathlib has no systems of parameters; a search of the READMEs on main and at the open heads finds the transport only in K0.8 and in its consumer's citations.
- Source locators: none in the changed passages (K0.8 has no source line; its statement is derived in its proof sketch from the declarations its Needs line names). Seeded sample: none of the sampled targets lies in the changed or affected text.
- Supplier addition: K0.8 stands after K0.7 and before the layer's Examples, as a `###` heading like K0.7; no existing line is changed (76 insertions, 0 deletions); no record line, no gap wording; the two list entries name only the consumer's sections and the declarations K0.8 uses.
- Supply direction: `depcheck: 36 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head (one note of form on the bare `import Mathlib`). No file changes outside the pull request's ten folders. Elaboration of `Suggested.lean`: exit 0, 9 `sorry` warnings and nothing else; no `set_option`; the file is unchanged against the merge base, so no declaration was added, removed or restated.
- Pull request text against this head, for this folder: the table row "DeformationAndDerivedPatchingAlgebraPartII | §K0.8 | DirectSummandsAndBigCohenMacaulay"; "6 new units in 6 supplier roadmaps" (the diff adds 8.8, 8.5, K0.8, DerivedModuleAlgebra 1.10, QWittVectors 1.10, SporadicOrders 1.3 to suppliers); "No existing statement of a supplier is moved or renumbered; the other changes to suppliers are entries added to their own lists" (true here); "Every cited roadmap is on `main`" (true of K0.8's consumer). No sentence about this folder is contradicted, and no change to it is left unstated.
- Record: the README at the merge base has 5 layers; the head lacks none, retitles none and adds none.

Overlap check: read DeformationAndDerivedPatchingAlgebra, IntegralClosureOfIdealsAndReductionsPartII, DirectSummandsAndBigCohenMacaulay (the list by results is empty); the transport of systems of parameters is owned only here (§K0.8) and cited by DirectSummandsAndBigCohenMacaulay; nothing else shared. No cited id is dropped or defined only by an open revision; the open pull requests reported as conflicting with this pull request conflict in other folders, not in this one.

Source independence: changed passages only; 3 passages (the statement of K0.8, its proof sketch, the added Tau Ceti entry) compared with 0 sources, since they cite none, and with the docstrings of the 7 pinned Tau Ceti declarations they describe, none shared; largest share cesnavicius, about 48 locators; no layer added, removed or reordered, so contents not compared.

Research link: Layers K2–K4 state Kawasaki's Cohen–Macaulay blowing-up theorem (Kawasaki 2000), the input to Macaulayfication of Noetherian schemes in Česnavičius (2018); §K0.8 serves the reductions for André's big Cohen–Macaulay algebras in DirectSummandsAndBigCohenMacaulay §§0.4 and 4.7. Rests on the README's Summary and the consumer's README.

## Not verifiable

- Nothing in the changed passages. schenzel1982 and huneke1982 (settled as uncertified) are cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
