# Review of HodgeClassesForJacquetLanglands (pull request #4856 at 07d4593)

**Verdict:** accepted

**Summary.** An incremental re-review of the 48 lines changed since `63d529e`. They lie only in the generated `STATUS.md` and `PROGRESS.md`, which the merge of `main` brought in and which equal `main`'s; `README.md` and `Suggested.lean` are byte for byte as the previous review read them. No finding. The previous small correction is repaired (title and description now both say 183); one new small correction on the description (it counts fourteen Lean files, the head changes thirteen) and two format notes carried over, none blocking. One fact is left for the human reviewers.

## C01 — The description counts fourteen changed Lean files; this head changes thirteen, and BorelRegulators' is not among them

A reader checking the change against the description finds one Lean file fewer than announced. The description says "The pull request changes 51 README files and fourteen Lean files" and, right after, "In HodgeClassesForJacquetLanglands and BorelRegulators, §1.3 keeps its statement and names the Tau Ceti declarations that realise it, and `Suggested.lean` drops its restatement". Against the merge base `5cf9e1b` the head changes 51 `README.md` files and 13 `Suggested.lean` files; `TauCetiRoadmap/BorelRegulators/Suggested.lean` is unchanged, and the only change in that folder is to `*Needs:*` lines and the supplier contracts of its README (seven lines), none in a §1.3.

The smallest change: "thirteen Lean files", and the sentence restricted to this roadmap ("In HodgeClassesForJacquetLanglands, §1.3 keeps its statement …"), unless another roadmap was meant in place of BorelRegulators. What the sentence says of this folder is right at this head: §1.3 carries its `*In Tau Ceti:*` line, and `Suggested.lean` states §§1.4 and 1.7 on `LinearMap.IsExteriorStar` and declares no predicate.

## N01 — ClassFieldTheory's quadratic norm criterion is cited under two ids

As in the previous two reviews: the `*Needs:*` line of §7.6 (line 1842) and the Layer 9 contract (line 2360) cite ClassFieldTheory §W.4; the Layer 7 Dependencies (line 1942) and line 2543 say §5.4. Both resolve; one id throughout would save the lookup.

## N02 — The two Lean theorems sit in a namespace `IsExteriorStar` that has no predicate

As before: `IsExteriorStar.comp_self` and `IsExteriorStar.map_similitude` live under `TauCetiRoadmap.HodgeClassesForJacquetLanglands.IsExteriorStar`, so `hL.comp_self` is not available as dot notation on `LinearMap.IsExteriorStar`. The statements are unaffected.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report had no finding (no R01). Its small correction C01 (title 154 against description 156) is repaired: the title reads "Close 183 declared supplier gaps …", the description "closes 183 of these declarations", and its parts give `136 + 47 = 183`.
- Its format notes N01 and N02 are unchanged and written again above.

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / source side | Result |
| --- | --- | --- | --- | --- |
| §1.5, first identity `b(Lx, y) = b(Ly, x)` (cited by the changed status text; seeded sample) | `H = diag(a₁,…,a₄)`, `a_i ∈ F`, `d_U(e₁₂₃₄) = −1`, `x = e₁₂`, `y = e₃₄` | `b(Le₁₂, e₃₄) = i·h₂(−a₁a₂e₃₄, e₃₄) = −i·a₁a₂a₃a₄` | `b(Le₃₄, e₁₂) = i·h₂(−a₃a₄e₁₂, e₁₂) = −i·a₁a₂a₃a₄`; IP23 Lemma 5.4(i) | equal |
| §1.5, second identity `σ(b(Lx, Ly)) = −J·b(x, y)` | same form, `x = y = e₁₂`, `J = a₁a₂a₃a₄` | `b(Le₁₂, Le₁₂) = i·a₁²a₂²·a₃a₄`, so `σ(…) = −i·a₁²a₂²a₃a₄` | `−J·b(e₁₂, e₁₂) = −a₁a₂a₃a₄·i·a₁a₂`; IP23 Lemma 5.4(ii), Remark 5.5 | equal |
| §1.5, Check that the Hermitian hypothesis is needed | `H = diag(i,1,1,1)` over `ℚ(i)`, `d_U(e₁₂₃₄) = −1` | `b(Le₁₂, e₃₄) = −1`, `b(Le₃₄, e₁₂) = 1` | `L e₁₂ = −i e₃₄`: `i·σ(−i)·1 = −1`; `L e₃₄ = −e₁₂`: `i·(−1)·i = 1` | Check true |
| Status text against §1.5: sign `(−1)^k` in middle degree `k` | `k = 2`; `k = 1` | README: symmetric in rank four, antisymmetric for the plane of §2.1 (`−i a₁a₂ = −b(L₁e₂, e₁)`) | `(−1)² = 1`, `(−1)¹ = −1` | agrees |
| Description against the head (C01) | files changed against the merge base | "51 README files and fourteen Lean files" | 51 `README.md`, 13 `Suggested.lean`; BorelRegulators' Lean file unchanged | disagree |
| Title against description (previous C01) | totals | 183 | `136 + 47 = 183` | agree |

The rows for untouched statements stand as in the previous review, of `63d529e`.

- Changed passages: none in `README.md` or `Suggested.lean` (the diff from `63d529e` touches `STATUS.md` and `PROGRESS.md` only, and both equal `main`'s); so no changed section cites another roadmap, and the citation table of the previous review stands.
- Source locators checked against the text (1): IP23, Lemma 5.4 and Remark 5.5, printed pp. 29–30 (`IP23` lines 1225–1246): the two identities for the trace-zero twist of the induced Hermitian form, the second derived from the first and `L∘L = J`, as §1.5 states.
- Library declarations opened at the pin: the Tau Ceti pin `f98bd9c` has `LinearAlgebra/ExteriorPower/ExteriorStar.lean` with the predicate the Lean file uses, and neither `comp_self` nor the skew-pairing identities there; so §§1.4 and 1.7 are not restated library theorems at the pin.
- Record: against the merge base no layer is removed, retitled or added; one heading added (`### From TauCetiRoadmap.HeckeStacksAndLocalShtukas`); two Lean declarations removed as the description says.
- Dependency check: `depcheck: 41 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head (one note on `import Mathlib`, not a remark). Elaboration: two `sorry` warnings (lines 67, 81), nothing else; no `set_option`, no definition.
- Changes outside the folder against the merge base: only the 50 other roadmap folders the pull request names as its own; nothing outside `TauCetiRoadmap/`.
- Other open pull requests: the one other pull request changing this roadmap merges cleanly; no cited id is dropped or defined only by an open revision; none of the four ids two pull requests both add is cited by this roadmap.

Overlap check: read MetaplecticAutomorphicForms, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicLFunctionsAndLocalFactorsPartII (the results list is empty); nothing shared by the changed passages, which state no target.

Source independence: changed passages only; the diff changes no passage of the README or of the Lean file, so 0 passages compared; 1 locator re-read (IP23, Lemma 5.4), §1.5 shares no run of words with it beyond the formulas; largest share IP23, about 127 of 147 locators; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap builds toward Ichino–Prasanna (2023), Hodge classes and the Jacquet–Langlands correspondence, whose main theorem gives a Hodge class realising the correspondence on products of quaternionic Shimura varieties. Rests on the README's summary and IP23.

Scope: mainstream mathematics — number theory (automorphic forms, Shimura varieties). Headline targets are the main theorems of Ichino–Prasanna, Forum of Mathematics, Pi 11 (2023), e22, venue read from the article's first page; its authors do not match the pull request's author; Layer 1 already rests on Tau Ceti's exterior operator.

## Not verifiable

- The declarations the regenerated `STATUS.md` and `PROGRESS.md` name for §1.4 and §1.5 (`LinearMap.IsExteriorStar.comp_self`, `LinearMap.IsExteriorStar.smul_sesqExteriorPower_apply_comm` and others): they are of a Tau Ceti commit later than the pin and are absent at the pin, so they were not opened. Both files are generated and equal `main`'s.

## Source issues

- none

## For the human reviewers

- This acceptance relies on HeckeStacksAndLocalShtukas §HS2.19, GL2AutomorphicRepresentationsAndTransfer §R17.3.13 and MetaplecticAutomorphicForms §3.45 as they stand at this head; each is added by this pull request and assessed in its own folder's review.
