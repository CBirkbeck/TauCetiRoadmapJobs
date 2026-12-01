# Review of AnalyticNumberTheoryPartI (pull request #3391 at f11fdd6)

**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `7e07ecc`, together with the pull request's title and description. The two changed passages (the Hadamard sentence of §0.34c and the Landau–Siegel proof-route note of Layer 0) repair the previous small correction and are mathematically correct: a positive semidefinite matrix is the Gram matrix of the columns of its square root, so the positive semidefinite form does follow from Tau Ceti's Gram form. Accepted with no finding; one small correction (the description's general statements about Lean files and the size of the diff are out of date) and two format notes carried from the previous review, none blocking. One licence fact is left for the human reviewers.

## C01 — The description says the pull request changes no `Suggested.lean` and no Lean file, and gives the diff as 64 insertions and 40 deletions; the head changes two `Suggested.lean` files and is 88 insertions and 59 deletions

A reader who relies on the description would skip the Lean changes. The description says "It changes no `Suggested.lean`", "a human should read the diff (64 insertions, 40 deletions)" and, under "Not done", "This PR changes no Lean file". Against the merge base `e4921d5` the head changes 20 files, 88 insertions and 59 deletions, among them `TauCetiRoadmap/LinearFormsInLogarithms/Suggested.lean` (17 lines: an import of `TauCeti.NumberTheory.Height.House`, a `#check` of `NumberField.one_le_norm_mul_house_pow`, and the removal of the sorried `NumberField.one_le_norm_embedding_mul_house_pow`) and `TauCetiRoadmap/ExpanderGraphs/Suggested.lean` (one comment line). The E1 row's sentence that `Suggested.lean` "still states §3.1 with `sorry` as `NumberField.one_le_norm_embedding_mul_house_pow` (line 289)" is contradicted by the same change: that declaration is gone.

Nothing in the description's account of this folder is affected: the B3 row and the B3 paragraph describe §0.34c and the proof-route note as the head has them, `AnalyticNumberTheoryPartI/Suggested.lean` is unchanged, and the order against the other open revision of this folder is stated. The text that would be right: "It changes two `Suggested.lean` files: `LinearFormsInLogarithms` (the restatement of §3.1 is dropped, the Tau Ceti theorem is imported and pinned by `#check`) and `ExpanderGraphs` (one comment)"; "the diff (88 insertions, 59 deletions)"; and in the E1 row, "`Suggested.lean` no longer states §3.1 and pins the library theorem instead".

## N01 — The Tau Ceti input of §0.34c appears neither under Exact supplier contracts nor in Layer 0's Dependencies

`Matrix.det_gram_le_prod_norm_sq` is on the *Needs:* line of §0.34c (line 792) and in the proof-route note (line 812), but the subsection "From Tau Ceti, Multiquadratic and ContourIntegration" (line 3500) does not list it, and Layer 0's Dependencies (line 822) name only "Mathlib Gram matrices, resultants, Schwartz–Zippel and the Jacobi symbol for §0.34". One clause in each would complete the record.

## N02 — Untouched text: §§0.6 and 0.18 cite Iwaniec–Kowalski by name and the References have no entry for the book

Lines 150 and 481 of `TauCetiRoadmap/AnalyticNumberTheoryPartI/README.md` cite "Iwaniec–Kowalski Theorem 5.26" and "Theorem 5.27"; the References contain no entry for the book. For a separate pull request.

## Previous findings

The previous review, of `7e07ecc`, had no finding (no R-numbered point). Its other remarks:

- C01 — repaired: line 792 now says "the route uses only this Gram form, from which the positive semidefinite form follows"; line 812 says "whose resultant multiplicity bound and multiplicity estimate are targets, its Hadamard step being Tau Ceti's Gram form". No target removed; no new problem.
- N01 — not repaired: `Matrix.det_gram_le_prod_norm_sq` is still absent from the supplier contracts and from Layer 0's Dependencies. Kept as N01.
- N02 — not repaired (untouched text): kept as N02.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | New clause (line 792): a positive semidefinite `A` is the Gram matrix of the columns of `B=A^(1/2)`, so `det A≤∏A_ii` follows from the Gram form | `A=0`; `A=I₂`; `[[2,1],[1,2]]`; singular `[[1,1],[1,1]]`; 1×1 `(a)`, `a≥0` | `0≤0`; `1≤1`; `3≤4`, columns of `B` have squared norm `2=A_ii`; `0≤1`; `a≤a` | holds; `A_ij=Σ_k B_ki B_kj` since `B` symmetric, `B²=A` |
| B | Negative control: the sentence claims the bound for positive semidefinite matrices only | non-symmetric `[[1,2],[−2,1]]`; symmetric indefinite `[[0,2],[2,0]]` | `det=5>1=∏A_ii`, fails; `det=−4≤0`, no square root, not a Gram matrix | hypothesis needed and stated; no overclaim |
| C | Line 812: the Hadamard step of §0.34c is Tau Ceti's `Matrix.det_gram_le_prod_norm_sq` | declaration read at the pin, `Hadamard.lean` line 115; `v=(e₁,e₂)`; `(1,1),(1,1)`; `(1,0),(1,1)` | `(gram 𝕜 v).det ≤ ∏ i, (‖v i‖:𝕜)^2`, any `v : ι → E`; `1≤1`; `0≤4`; `1≤2` | matches fact 2's `det G≤∏G_ii`, `G` a `Matrix.gram`; no independence hypothesis |
| D | Line 812 against §0.34c: "resultant multiplicity bound and multiplicity estimate are targets" | line 792 read beside it | line 792 lists those two and the positive semidefinite Hadamard form as targets, the last now said to follow from the Gram form | consistent: 812 names the route's targets, 792 keeps the wider form as a derived target |
| E | §0.34c constant cited by the changed sentence: `(1+1/C)(2/3+1/(2C))≤3/4` | `C=3, 12, 15, 30` | 10/9; 221/288≈0.767; 56/75≈0.747; 1271/1800≈0.706 | holds from `C=15` with `3∣C` |

The rows of earlier reviews for statements this change does not touch stand as in the previous review, of `7e07ecc`.

- Change since `7e07ecc`: two README lines replaced (792 and 812); `Suggested.lean` unchanged; no heading, layer or declaration removed, added or renamed; against the merge base the folder differs by the same 4 lines.
- Source locators checked this round: none new; the diff adds no locator. None of the fifteen seeded targets lies in the changed passages or in text that cites them.
- Library declarations opened at the pin (Tau Ceti `2fd255d`): `Matrix.det_gram_le_prod_norm_sq` (`TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean` line 115), `Matrix.re_det_gram_nonneg` (line 108), `Matrix.re_det_gram_le_prod_norm_sq` (line 139).
- Cross-roadmap citations resolved: SuccessiveMinima §0.1, target 0.1.2, on `main` (README lines 193 and 210); SuccessiveMinima does not cite this roadmap (0 occurrences), so no cycle. The description's remark that EigenvalueAndSingularValueInequalities §6.1 uses the same square-root derivation is true (its README lines 557–560).
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AnalyticNumberTheoryPartI/Suggested.lean` exits 0 with 62 warnings, all `declaration uses sorry`. Signatures not rechecked with `#check` (file unchanged; none reported as having lost a binder).
- Pull request text: title and description read against the head. For this folder they agree with it (B3 row, B3 paragraph, shared-folder order "this pull request → #3027"). Two `Suggested.lean` files and the diff size contradict general sentences (C01). Every file changed outside this folder lies in a folder the pull request names as its own (18 READMEs, 2 Lean files).
- Overlaps: the other open revision of this folder conflicts in other folders only, and the description states the order; no cited id dropped, no id of this roadmap dropped.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions, ExplicitNumberFields, AnalyticNumberTheoryPartIII, ZeroFreeRegionsAndPrimesInShortWindows and SieveMethodsAndPrimePatterns (as read in the previous rounds) for the changed object, Hadamard's inequality for Gram and positive semidefinite determinants; none states it; its owner is SuccessiveMinima §0.1 (0.1.2), realised in Tau Ceti; nothing shared.

Source independence: changed passages only; 2 passages (the added clause of §0.34c and the rewritten clause of the proof-route note) compared with 2 sources (`green2026` §4, `openai2026lspdf` line 371), sharing only the name "Hadamard's inequality"; largest share `bennettsiksek2020` ([47]), 20 of 237 bracketed locators (count of an earlier round, locators unchanged); contents not compared, since no layer is added, removed or reordered.

Research link: §0.34 is the uniform exclusion of Landau–Siegel zeros of the OpenAI preprint (2026) [109]; §0.34c is the Gram-determinant variant of Green (2026) [110], whose archimedean step is the Hadamard inequality now cited. Rests on the README and on `green2026`.

## Not verifiable

- Nothing in the changed text. Tao's exposition [111] and Davenport [112], cited by untouched parts of §0.34, were not reopened.

## Source issues

- none

## For the human reviewers

- Licence: `green2026` ([110], cited by the changed paragraph of §0.34c) was read from the preprint host `hexagonmath.org` (2610.00311v2), which names no author and which this review could not classify.
