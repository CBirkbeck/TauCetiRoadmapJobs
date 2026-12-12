# Review of DeformationAndDerivedPatchingAlgebraPartII (pull request #5319 at 7352636)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `7352636`; this round reads the pull request's title and description against the folder's change (76 added lines: the new section K0.8 and two list entries). Every sentence of the title and description that concerns this folder agrees with the head, and no change to the folder is left unstated. No findings; one small correction, carried over on untouched text, and no format notes; nothing is left for a human to decide.

## C01 — Untouched text: the headings of the library contracts name commits that are no longer the pins

In `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebraPartII/README.md`, the headings "From Mathlib (pinned at `1b1ccf4b…`)" (line 2188) and "From Tau Ceti (pinned at `2fd255d9…`)" (line 2230) give commits that `lake-manifest.json` no longer pins: it pins Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008` and Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`. The entry this pull request adds under the second heading says, correctly, that its four modules are read at `f98bd9c`, so a reader finds two commits in one list and cannot tell which the older entries were read at. This is for a separate pull request: either say in the headings that the entries below were read at those commits, or re-read them at the present pins. The added entry needs no change.

## Previous findings

- The previous review (of `7352636`) had no findings and no format notes. Its one small correction, C01, concerns untouched text it assigned to a separate pull request; the headings stand as they were (lines 2188 and 2230), and it is written again above.

## Verified sound

"SOP" means `TauCeti.IsSystemOfParameters`; `k` is a field.

| Statement | Instances tried | Left / construction value | Right / comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| K0.8 criterion and finite case (cited by the description's table row "§K0.8") | `k⟦t², t³⟧ → k⟦t⟧`, finite injective; SOP `(t²)` | image `(t²)`, length 1; `𝔪S = (t², t³)`, radical `(t)` | `dim k⟦t⟧ = 1 = dim R`; `rad(t²) = (t) = 𝔫` | Holds | — |
| K0.8 flat case, radical hypothesis | `k⟦x⟧ → k⟦x⟧[y]_(x,y)`, flat local; SOP `(x)` | image `(x)`, length 1; `rad(𝔪S) = (x) ≠ (x, y)` | `dim S = 2 = 1 + dim S/𝔪S = 1 + 1` | Excluded by the hypothesis, as it must be | — |

The rows of the previous review for the untouched statements stand as in that review, of `7352636`.

No changed section cites another roadmap (the folder did not change since `7352636`), so there is no new row for the table of supplier citations; the two rows of the previous review stand:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (lines 2083–2084) | DirectSummandsAndBigCohenMacaulay §4.7 | yes | yes | its Needs line and proof route cite §K0.8, read again at this head |
| Downstream consumers (lines 2083–2084) | DirectSummandsAndBigCohenMacaulay §0.4 | yes | yes | its Needs line cites §K0.8, read again at this head |

- Pull request text against this head, for this folder, 7 statements read: the title (the folder's part is the closing of the request on parameter systems that DirectSummandsAndBigCohenMacaulay declared on `main`: its contract line and token are removed and replaced by a citation of §K0.8); "6 new units in 6 supplier roadmaps, each at the end of its layer" (K0.8 at line 725, after K0.7 and before the Examples of Layer K0); "No existing statement of a supplier is moved or renumbered" (76 insertions, 0 deletions); "the other changes to suppliers are entries added to their own lists" (one sentence under Downstream consumers, one entry under From Tau Ceti); the table row "DeformationAndDerivedPatchingAlgebraPartII | §K0.8 | DirectSummandsAndBigCohenMacaulay"; "6 gap declarations become ordinary citations: 4 of the new units" (K0.8 is one of the four; the consumer had four tokens on `main`, three now stated by itself and this one cited); "Every cited roadmap is on `main`". None is contradicted; the description states that it revises roadmaps on `main` by added units, removes no section, heading or `Suggested.lean` declaration of this folder, and adds no roadmap supplier to it.
- Library declarations reopened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): 7 in 4 files, all present: `TauCeti.IsSystemOfParameters`, `.exists_pow_le` (`[IsNoetherianRing R]`), `.eq_nil_of_ringKrullDim_eq_zero` in `TauCeti/RingTheory/LocalRing/SystemOfParameters.lean`; `TauCeti.AdicCompletion.maximalIdeal_eq_map_of_le`, `.ringKrullDim_eq` in `TauCeti/RingTheory/AdicCompletion/LocalRing.lean`; `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul` in `TauCeti/RingTheory/KrullDimension/Integral.lean`; `TauCeti.ringKrullDim_eq_ringKrullDim_add_ringKrullDim_quotient_map_maximalIdeal` in `TauCeti/RingTheory/KrullDimension/Fiber.lean`.
- Source locators: none in changed passages (there are none); the seeded sample falls wholly in untouched text and was not re-read.
- Record: the README on `main` is the README at the merge base `d39b787`; the head keeps its 5 layers, removes and retitles none.
- Supply direction: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head (one note of form on the bare `import Mathlib`, not a remark). Elaboration of `Suggested.lean`: exit 0, 9 `sorry` warnings and nothing else; no `set_option`. No file changes outside the pull request's ten folders.
- Overlaps: no cited id dropped or defined only by an open revision; no id added twice; the open pull requests reported as conflicting with this one conflict in other folders (BelyiMaps, DirectSummandsAndBigCohenMacaulay), not in this one.

Overlap check: read DeformationAndDerivedPatchingAlgebra, IntegralClosureOfIdealsAndReductionsPartII, DirectSummandsAndBigCohenMacaulay (the list by results is empty); the transport of systems of parameters is owned only here (§K0.8) and cited by DirectSummandsAndBigCohenMacaulay; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change since the previous review (which compared 3 passages of the pull request's change, none shared); largest share cesnavicius, about 48 locators; no layer added, removed or reordered, so contents not compared.

Research link: Layers K2–K4 state Kawasaki's Cohen–Macaulay blowing-up theorem (Kawasaki 2000), the input to Macaulayfication of Noetherian schemes in Česnavičius (2018); §K0.8 serves the reductions for André's big Cohen–Macaulay algebras in DirectSummandsAndBigCohenMacaulay §§0.4 and 4.7. Rests on the README's Summary and the consumer's README.

## Not verifiable

- Nothing in the changed passages or in the pull request's text about this folder. schenzel1982 and huneke1982 (settled as uncertified) are cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
