# Review of AutomorphicSpectralTheory (pull request #4856 at 7ca2867)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `a3c0f35`, reading the title and description against this head: the folder is unchanged and no finding arises. One small correction: the description says that this README and #3027 conflict in one paragraph only, but #3027's head has since rewritten the three lines that cite AL.0.6.1, and the two heads now conflict in four places. Two carried format notes; none of the three blocks. Nothing is left for a human to decide beyond the final approval.

## C01 — The description says the Layer 4 dependencies are the only conflict with #3027 in this README; the two heads now conflict in four places

Whoever merges second is told to expect one conflict and meets four. The description says of the Layer 4 dependencies: "that paragraph is their only conflict in this README, and the second to merge keeps both". A trial merge of this head with #3027's head `b87a361`, over their merge base `66d1f26`, gives four conflicting hunks: the Layer 4 dependencies, as described, and the three lines on which this pull request writes "AutomorphicLFunctionsAndLocalFactors AL.0.6.1 (Curve additive analysis)" for AL.3.10.1 (the statement of §1.10a, line 987; the statement of §6.24, line 3369; the supplier-contract paragraph, line 3899). #3027 now makes the same replacement on those lines with a section sign, "§AL.0.6.1", and in the contract paragraph it also writes "AnalyticNumberTheoryPartI §2.3a supplies the algebraic Hecke comparison" for the AL.1.5.3 sentence.

The description has almost no room left, so the cheaper repair is in the README: write `§AL.0.6.1` on lines 987 and 3369 and take #3027's wording of the contract paragraph on line 3899 (the *Needs:* lines of §§1.25–1.26 already cite AnalyticNumberTheoryPartI §2.3a for that comparison). With those three lines so written the trial merge leaves the Layer 4 dependencies as the single conflict, and the description's sentence is true as it stands. Otherwise, replace the clause by "they conflict in that paragraph and on the three lines citing AL.0.6.1, which #3027 writes §AL.0.6.1; the second to merge keeps one spelling".

## N01 — The scope paragraph says who owns Bernstein's admissibility theorem without naming the roadmap

Carried; the sentence is unchanged (Scope and ownership, line 3809). "… belongs to the unitary representation theory of `p`-adic groups, which consumes §7.0b here". SmoothRepresentationsOfLocalGroupsPartII §2.6, on `main`, states the theorem; naming it there, as an owner and not as a supplier, would let a reader of §0.52 find what discharges the finite-place hypothesis.

## N02 — The Layer 1 dependencies say that §1.12 uses §1.11, which the needs line of §1.12 does not list

Carried; both lines are unchanged and are `main`'s text. "The function-field section normalization of §1.12 uses the character torus of §1.11 …" (Layer 1 dependencies, line 1413), while the *Needs:* line of §1.12 (line 1054) lists §§4.11, 4.12, 1.10a and 1.10b only. Adding §1.11 to that line would make the two agree, here or in a later revision.

## Previous findings

- none: the review of `a3c0f35` had no finding and no small correction.

The other remarks of that review: N01 and N02 not repaired; written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.21 (untouched; newly cited by QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups for kernel expansion and eigenvalue count) | `X=ℝ/ℤ`, `d_X=1`, `N=1`; `f=dist(t,ℤ)` | `μ_n=1+4π²n²`; `Σμ_n^(−2)<∞`, count `≈√Λ/π≤CΛ²`; `f̂(n)=−1/(π²n²)` odd `n`, `‖∂_x k_nn‖_∞=2π|n|/(π²n²)=2/(π|n|)`, sum diverges | agree with the Checks | none |
| §4.22 (untouched; newly cited there for the restriction Sobolev bound) | `ℝ²/ℤ²`, `H=ℝ(1,0)`, `f_B` | `‖f_B‖²=(2B+1)/(2B+1)=1`; restriction `=(2B+1)^(−1/2)(2B+1)=(2B+1)^(1/2)`, unbounded on `L²` | agree | none |
| Description: "§§1.10a and 6.24 and the supplier contracts cite … AL.0.6.1 … in place of AL.3.10.1" | occurrences at head and on `main` | head: AL.0.6.1 on lines 987, 999, 3369, 3398, 3899, AL.3.10.1 on none; `main`: AL.3.10.1 on 3 lines; supplier heading "#### AL.0.6.1 Curve additive analysis" | true | none |
| Description: unit list "AutomorphicSpectralTheory: §0.52, §2.26, §2.27, §4.21, §4.22"; "PseudodifferentialOperators" cited for the first time | headings at head; `main`'s README | all five headings present (lines 774, 1796, 1816, 2588, 2611); `main` has 0 mentions of PseudodifferentialOperators, head has §§5.2, 5.3, 6.2, 7.1 | true | none |
| Description: one conflict with #3027 in this README; two PseudodifferentialOperators rows after the merge | trial merge with #3027 at `b87a361`, base `66d1f26` | 4 conflicting hunks (lines 987, 3369, 3899 and the Layer 4 dependencies); rows §6.1 and §§5.2, 5.3, 6.2, 7.1 both present, no conflict there; with #3027's three lines copied, 1 hunk | first clause false | C01 |
| Description: consumers named for this roadmap's sections | LevelOne… §6.20; GanGrossPrasad… §2.27; QuantitativeOrbitMethod… §§2.26–2.27 | §6.20 heading at line 3216; all cited ids are headings of this README at head; QuantitativeOrbitMethod also cites §§4.21–4.22, which state what it names | true | none |
| Folder's change against `main` | diffstat, headings, layers, trial merge with `main` | 116 insertions, 10 deletions, `README.md` only; 5 headings added, 0 removed; 8 layers kept; `main` since the merge base changed only the generated `PROGRESS.md` and `STATUS.md`; 0 conflicts | no layer or item removed | none |

The rows for the untouched statements stand as in the previous review, of `a3c0f35`. No section of this folder changed, so there is no new row for the table of supplier citations (`| section | cites | found | states what is used? | note |`): its rows stand as in that review.

- Change since `a3c0f35`: 0 lines in the folder; `README.md` and `Suggested.lean` identical.
- Seeded sample: no target lies in a changed passage; no source locator was re-read this round.
- Description read from the live text in full (64,912 characters), every sentence naming this roadmap: the AL.0.6.1 sentence, the unit list, the first-time-supplier line, the paragraphs on #3027 and #4628, the three consumer sentences. One contradicted (C01). The description has no summary block. The title's count (149 = 128 + 21) agrees with the description's own figures; it is the pull request's as a whole and was not recounted.
- #5417 at `0cf3975` merges with this README without conflict.
- Changes outside the roadmap folders of the pull request, against `main`: none.
- Dependency check: `depcheck: 29 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared. No id this README cites is dropped or defined only by an open revision, and this pull request drops none of its ids.

Source independence: changed passages only; 0 changed lines in the folder, so no passage was compared this round; largest share Yu22, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

## Not verifiable

- The description's statements about the other folders of the pull request and its counts (149, 106, 27, 28): each folder has a review of its own; not recounted here.
- [AC89] (Chapter I, Lemma 6.5; Chapter II, Theorems A and B), cited by §7.3: no text available; the locators stand as on `main`.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
