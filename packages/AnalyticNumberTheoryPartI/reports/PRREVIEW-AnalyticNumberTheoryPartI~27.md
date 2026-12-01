# Review of AnalyticNumberTheoryPartI (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `e4921d5`. The added sentence and *Needs:* entry of §0.34c were checked again against Tau Ceti at the pin, SuccessiveMinima §0.1 on `main` and Green's argument [110], together with the untouched passages they bear on; the head is the one the previous review read. `Matrix.det_gram_le_prod_norm_sq` exists at the pin, needs no independence hypothesis, and is exactly the bound fact 2 applies to the Gram matrix `G`. Accepted with no finding; one small correction and two format notes (one on untouched text) remain open from the previous review, none blocking. One licence fact is left for the human reviewers.

## C01 — §0.34c and the Layer 0 proof-route note still list as a target here the Hadamard inequality that the new sentence takes from Tau Ceti

An implementer of §0.34c cannot tell whether a Hadamard inequality remains to be proved for the route. Fact 2 (line 789) applies the inequality only to `G`, and the new sentence (line 792) says that for a Gram matrix, as `G` is, it is already in Tau Ceti. The sentence just before it still lists "Hadamard's inequality for positive semidefinite real matrices" among the targets here, and the proof-route note (line 812) still says the determinant method's "Hadamard inequality, resultant multiplicity bound and multiplicity estimate are targets".

The smallest change keeps the target and adds a clause. In line 812: "whose resultant multiplicity bound and multiplicity estimate are targets, its Hadamard step being Tau Ceti's Gram form". In §0.34c: either "the route uses only the Gram form", or, if the positive semidefinite form is kept for its own sake, a note that it follows from the Gram form, a positive semidefinite matrix being the Gram matrix of the columns of its square root. The description says this was left open on purpose; neither wording removes a target.

## N01 — The new Tau Ceti input of §0.34c appears neither under Exact supplier contracts nor in Layer 0's Dependencies

`Matrix.det_gram_le_prod_norm_sq` is on the *Needs:* line of §0.34c (line 792), but the subsection "From Tau Ceti, Multiquadratic and ContourIntegration" (line 3500) does not list it and Layer 0's Dependencies (line 822) name only "Mathlib Gram matrices, resultants, Schwartz–Zippel and the Jacobi symbol for §0.34". One clause in each would complete the record.

## N02 — Untouched text: §§0.6 and 0.18 cite Iwaniec–Kowalski by name and the References have no entry for the book

Lines 150 and 481 of `TauCetiRoadmap/AnalyticNumberTheoryPartI/README.md` cite "Iwaniec–Kowalski Theorem 5.26" and "Theorem 5.27"; the References (from line 3510) contain no entry for the book. For a separate pull request.

## Previous findings

The previous review read this same head and had no finding.

- Its C01 (line 812 and the sentence before the new one still call Hadamard's inequality a target): not repaired, "whose Hadamard inequality, resultant multiplicity bound and multiplicity estimate are targets" stands at line 812. Kept as C01; a small correction, not blocking.
- Its N01 (supplier contracts and Dependencies): not repaired; kept as N01.
- Its N02 (Iwaniec–Kowalski, untouched text): not repaired; kept as N02.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | New sentence: Tau Ceti `Matrix.det_gram_le_prod_norm_sq` gives fact 2's `det G≤∏G_ii` | empty family; `v=(e₁,e₂)`; dependent pair `(1,1),(1,1)`; `(1,0),(1,1)` | `1≤1`; `1≤1`; `0≤4`; `1≤2` | holds; no independence needed |
| B | Declaration at the pin (`Hadamard.lean` line 115) | signature read | `(gram 𝕜 v).det ≤ ∏ i, (‖v i‖:𝕜)^2`, `v : ι → E`, proof splits on `LinearIndependent` | matches SuccessiveMinima 0.1.2 (`0≤Re det≤∏‖v_i‖²`, no independence) |
| C | "Mathlib has no Hadamard inequality at the pin" | search of pinned Mathlib for "Hadamard" | 9 files: Hadamard products, Hadamard matrices, three-lines theorem, radius formula; no determinant inequality | true |
| D | §0.34c: `(1+1/C)(2/3+1/(2C))≤3/4` for large `C` | `C=3, 12, 15, 30` | 10/9; 221/288≈0.767; 56/75≈0.747; 1271/1800≈0.706 | holds from `C=15` (with `3∣C`) |
| E | [110] as described in line 792 | `green2026` lines 25–34, 43, 138–152 | `C` even, constant `1/2+O(1/C)`; `R=X`, `S=J=⌊X/C⌋`, `N=2X^(1/2)`; (4.1) is `det G≤∏‖v_(r,s)‖²`, the Gram form | matches |
| F | Fact 2's conjugate bound (line 789, untouched, cited by the change) | `green2026` lines 143–148 | `|x±y√d|≤N(1+√|d|)≤2N√q`; entries `≤R^J(2N√q)^(r+s)`; README has `R^N` with its own `J=N` | consistent |

The rows of earlier reviews for statements this change does not touch stand.

- Change: one README line replaced (a sentence and one *Needs:* entry added in §0.34c); `Suggested.lean` unchanged; no heading or declaration removed or added; the 4 layers keep ids and titles.
- Source locators checked against the text this round: 4 (`green2026` Theorem 1.1 lines 25–34, (2.1) line 43, (4.1) lines 138–142, (4.2) lines 150–152). None of the fifteen seeded targets lies in changed or affected text.
- Library declarations opened: Tau Ceti `Matrix.det_gram_le_prod_norm_sq` and `Matrix.re_det_gram_le_prod_norm_sq` (`TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean` lines 115 and 139).
- Cross-roadmap citations resolved: SuccessiveMinima §0.1 target 0.1.2 on `main` (README line 210). SuccessiveMinima does not cite this roadmap (0 occurrences), so no cycle.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0; 62 warnings, all `declaration uses sorry`. Signatures not rechecked (file unchanged).
- Pull request text: the B3 row and the B3 paragraph of the description describe this folder's change as the head shows it, including that "targets here" was left; the order against the other open revision of this folder (this pull request first) is stated. Every file changed outside this folder lies in a folder the pull request names as its own.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions, ExplicitNumberFields, AnalyticNumberTheoryPartIII, ZeroFreeRegionsAndPrimesInShortWindows and SieveMethodsAndPrimePatterns (as read in the previous round, same heads index) for the changed object, Hadamard's inequality for Gram determinants; none states it; its owner is SuccessiveMinima §0.1 (0.1.2), realised in Tau Ceti; nothing shared.

Source independence: changed passages only; 1 passage (the added sentence and *Needs:* entry) compared with 2 sources (`green2026` §4, `openai2026lspdf` line 371), sharing only the name "Hadamard's inequality"; largest share `bennettsiksek2020` ([47]), 20 of 237 bracketed locators (count of the previous round, text unchanged); contents not compared, since no layer is added, removed or reordered.

Research link: §0.34 is the uniform exclusion of Landau–Siegel zeros of the OpenAI preprint (2026) [109]; §0.34c is the Gram-determinant variant of Green (2026) [110], whose archimedean step is the Hadamard inequality now cited. Rests on the README and on `green2026`.

## Not verifiable

- Nothing in the changed text. Tao's exposition [111] and Davenport [112], cited by untouched parts of §0.34, were not reopened.

## Source issues

- none

## For the human reviewers

- Licence: `green2026` ([110], cited by the changed paragraph of §0.34c) was read from the preprint host `hexagonmath.org` (2610.00311v2), which names no author and which this review could not classify.
