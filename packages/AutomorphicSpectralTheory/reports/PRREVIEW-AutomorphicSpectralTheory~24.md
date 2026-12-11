# Review of AutomorphicSpectralTheory (pull request #4856 at 1aad0c0)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `1b6e971`, and this round read the pull request's title and description against the head. No finding. One small correction: the description says this README merges without conflict with #3027, and is silent on eight other open heads, while all nine conflict with this head on the Layer 4 dependencies paragraph. One format note is carried from the previous review. Nothing is left for a human to decide beyond the final approval.

## C01 — The description says this README merges cleanly with #3027; it conflicts with #3027 and with eight other open heads, on one paragraph

"In this README the two edits merge without conflict and leave that supplier on two rows" (the bullet "AutomorphicSpectralTheory is also edited by #3027"). That holds for the two PseudodifferentialOperators rows of the supplier contracts, but not for the README: a trial merge of this head with the head of #3027 (`aba254c`) stops on the Layer 4 dependencies paragraph (README line 2634, "The associate model uses direct integrals …"). This pull request ends that paragraph's sentence on compact quotient kernels with "; the Laplacian of a compact quotient in §§4.21–4.22 uses the elliptic theory of PseudodifferentialOperators §§5.2, 5.3, 6.2 and 7.1", and #3027 appends to the same paragraph a sentence on the polynomial bound on the discrete spectrum. The heads of #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 conflict with this one in the same paragraph, where they write "The isometric packet map of §4.2 uses the norm identities of §§3.7–3.8; onto completeness, §4.3, also uses the elementary decomposition of §1.10" for the wording with "Layer 3" and "Layer 1". The description names this README in none of its bullets on those eight: "#4629 … conflicts with this pull request in nine of these READMEs" and "#4628 … in eight of these READMEs" both omit it. A reader who rebases either side is told there is nothing to resolve here.

Text that would be right, in place of the quoted sentence: "The two rows merge without conflict and leave that supplier on two rows; whichever of the two merges second folds them into one row (…). The two heads conflict in the Layer 4 dependencies, where #3027 appends a sentence on the polynomial bound on the discrete spectrum and this pull request appends the clause on the Laplacian of §§4.21–4.22; whichever merges second keeps both." And one bullet: "AutomorphicSpectralTheory is also edited by #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629, which in the Layer 4 dependencies cite §§4.2, 3.7–3.8, 4.3 and 1.10 for the layers named there, while this pull request appends the clause on §§4.21–4.22 to the same paragraph; each head conflicts with this one there and nowhere else in that README, and whichever of a pair merges second keeps both edits." The counts for #4629 and #4628 then read ten and nine, with AutomorphicSpectralTheory in each list.

## N01 — The scope paragraph says who owns Bernstein's admissibility theorem without naming the roadmap

Carried from the previous review; the text is unchanged. "… belongs to the unitary representation theory of `p`-adic groups, which consumes §7.0b here" (Scope and ownership, line 3794). SmoothRepresentationsOfLocalGroupsPartII §2.6, on `main`, states the theorem; naming it there, as an owner and not as a supplier, would let a reader of §0.52 find what discharges the finite-place hypothesis.

## Previous findings

- none: the review of `1b6e971` had no finding (R01–R03 of the review before it were recorded there as repaired, and the passages are unchanged).

The other remark of that review: N01 not repaired (the folder did not change); written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description: this README and #3027 "merge without conflict" | trial merge of `1aad0c0` with `aba254c` | one conflict hunk, line 2634; ours ends "…§§5.2, 5.3, 6.2 and 7.1.", theirs adds a sentence on the discrete-spectrum bound | false for the README, true for the contract rows | C01 |
| Description: conflicts with #4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629 | trial merges with the eight heads | each merge reports this README in conflict; hunks read for #4172, #4186, #4628, #4629: one each, same paragraph | unstated | C01 |
| §4.21 `eigenvalue_count`, cited by the description's row for §4.21 | `ℝ/ℤ`, `d_X=1`, `N=1`; `d_X=0`, `N=0` | `Σ_n(1+4π²n²)^(−2)=1.001325…<∞`; finite set: `Σ1` finite; convergence needs `4N>d_X`, implied by `2N≥d_X≥1` | true | none |
| §4.21 Check on `f(t)=dist(t,ℤ)` | `n=1,2,3`, numerical integration | `f̂(1)=−0.101321=−1/π²`; `f̂(2)=0`; `f̂(3)=−0.011258=−1/(9π²)`; `‖∂_x k_nn‖_∞=2π|n|·|f̂(n)|=2/(π|n|)`, sum diverges | true | none |
| Description: LevelOne §4.2 derives rationality of masses from §6.20 here | §6.20 at this head; LevelOne §§4.2–4.3 | §6.20 states `EP(G;λ)=T_geom(G;λ)` at level one with its elliptic term; LevelOne §4.2 *Needs:* cites §6.20 | description true | none |
| Description: §0.52 "with admissible smooth vectors at finite places" | §0.52 standing hypotheses | "at a finite place admissibility of `π^∞` is assumed"; identity on `ℓ²` under trivial action has trace `∞` | description true | none |

The rows for the untouched statements stand as in the previous review, of `1b6e971`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed since `1b6e971`) | — | — | — | the nine citations of §§0.52, 2.26, 2.27 and the Layer 4 Dependencies stand as resolved in the previous review |

- Description sentences about this roadmap checked against the head: 7 (the New units row; the §0.52, §2.26 and §2.27 clauses of the GanGrossPrasadUnitaryGroups bullet; the LevelOne sentence on §6.20; "Roadmaps cited for the first time by a supplier: PseudodifferentialOperators"; the #3027 bullet). The row "§0.52, §2.26, §2.27, §4.21, §4.22" equals the five added headings; PseudodifferentialOperators is absent from the README on `main` and named four times at the head, as the description says.
- Change against the merge base: 113 insertions, 7 deletions; the seven changed old lines are three layer Dependencies paragraphs, the downstream-consumers paragraph, one Scope paragraph and two supplier-contract paragraphs, each changed by sentences or a clause appended; 0 headings removed, 0 layers changed, 0 Lean declarations changed.
- Consumers of the new sections at this head: GanGrossPrasadUnitaryGroups (§§0.52, 2.26, 2.27) and QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (§§4.21, 4.22, in the *Needs:* line of its §9.1 and its Layer 9 dependencies), as the downstream-consumers paragraph says.
- Cross-roadmap citations resolved this round: 2 (LevelOneAutomorphicFormsForClassicalGroups §4.2 → §6.20 here; SmoothRepresentationsOfLocalGroupsPartII §2.6 on `main`, for N01).
- Source locators checked: 0; the folder did not change and the seeded sample has no target in a changed passage.
- Dependency check: `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared with the changed text. No id this README cites is dropped or defined only by an open revision, and this pull request drops none of its ids. Nine open heads conflict with this README, on one paragraph (C01).

Source independence: changed passages only; no passage of the folder changed, so 0 passages compared; largest share Yu22, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

## Not verifiable

- The description's statements about the other folders of the pull request, and its counts (94, 82, 88, 26): each folder has a review of its own; not recounted here.
- The conflict hunks of #4189, #4349, #4355 and #4396 were not read one by one: each trial merge reports this README in conflict, and their copies differ from `main` by the same number of lines as #4186's.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
