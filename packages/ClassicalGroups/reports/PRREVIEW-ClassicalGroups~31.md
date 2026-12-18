# Review of ClassicalGroups (pull request #6701 at e1411a3)
Folder: `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `11b3c3e`, and this round reads the pull request's title and description against the head. Every sentence they make about this folder holds at `e1411a3`, and the two small corrections the previous review made to the description are applied. No finding; two small corrections and one format note, all on untouched text and carried from the previous review, none blocking. Two cited texts could not be read (for the human reviewers).

## C01 — Untouched text: README §0.4 (lines 172–181) names no pinned declaration, although the pin proves it.

`TauCeti.IsRationalRep.isSemisimpleRepresentation` (`TauCeti/RepresentationTheory/ClassicalGroups/Unitary/Trick.lean`) proves complete reducibility of every rational representation of `GL n ℂ`, by the unitarian trick that §0.4's parenthesis (line 179) sets aside as a route. `rationalRep_isSemisimple` of `Suggested.lean` (line 51) therefore restates a proved statement. A separate pull request could name the declaration in §0.4 and drop or mark the restatement.

## C02 — Untouched text: README §6.6 still asks for the centrality of `A_k(u)` and the determinant-shift formula without naming the pinned theorems that give them.

§6.6b says that Tau Ceti proves the centrality of `qdet(u)` for every family with the matrix-unit relations and that `U(gl_n)` is the universal case; §6.6 (line 1072) still reads "prove centrality in U(gl_k) … and the determinant-shift formula" with no declaration. `Matrix.commute_quantumMinor_self` (`TauCeti/Algebra/Lie/GeneralLinear/QuantumMinor/Centrality.lean`) and `Matrix.quantumMinor_add_diagonal_algebraMap` (`Basic.lean` of the same folder) are the two. A separate pull request could add an *In Tau Ceti:* line for these two clauses of §6.6; generation of the centre, block compatibility and the action on the Gelfand–Tsetlin basis stay targets.

## N01 — Untouched text: the *From Mathlib* and *From Tau Ceti* contracts keep line numbers after file names on 31 lines (for example `Weight/Decomposition.lean:233`, `ExteriorPower.lean:138`), which drift with the next library commit; the file name alone is enough.

## Previous findings

The previous review, of `11b3c3e`, had no finding (no R item). Its other remarks:

- C01 (description called the folder byte-identical to #3027's and did not say the two sections are not targets) — repaired: "Tau Ceti already proves both, so the sections name those theorems and are not targets", and "ClassicalGroups' README differs as well: …".
- C02 (order against #3027's §§6.6a–6.6b) — repaired: "merging `main` there once this part is merged conflicts there and keeps this part's text, so that neither section becomes a target."
- C03, C04, N01 (untouched text) — not repaired, the folder being unchanged: C01, C02 and N01 above.

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| §6.6a Capelli identity, which the description cites as proved in Tau Ceti | `k=2`, `f = g₁₁g₂₂ − g₁₂g₂₁` by hand | `det(∂)f = 1−(−1) = 2`, left `2f`; `E₂₂f = f`, `E₁₂f = −g₁₁g₁₂+g₁₂g₁₁ = 0`, `(E₁₁+1)f = 2f`, right `2f` | holds; both pinned theorems found in `QuantumMinor/Capelli.lean` | none |
| Description: "ClassicalGroups (2) … (6.6a, 6.6b)", "not targets" | diff of the folder against the merge base `ecfde0d` | 133 insertions, 13 deletions; headings +2 (6.6a, 6.6b), −0; both sections read "Tau Ceti proves …, so … not a target/targets here" | true | none |
| Description: "§4.2 and the Tau Ceti contract also use the pinned name of the Frobenius-sum theorem" | same diff; pin | `…diagramOf…` → `…ofPartition…` in §4.2 *Needs:* and in the contract; the new name is declared in `WeylModule/SchurWeyl.lean` at the pin | true | none |
| Description: "gives the pinned file of the tensor-power theorems and drops two character identities the pin lacks" | same diff; pin | `TensorPower.lean` → `TensorPower/Basic.lean` twice, both theorems declared there; the one-row and one-column identities removed from the contract | true | none |
| Description: comparison with #3027's version | this README against #3027's at its head | 71 differing lines: §§6.6a–6.6b (statement verbs, routes replaced, *In Tau Ceti:* lines, one *Needs:*), the Dependencies sentence, the scope sentence, the new contract paragraph, and two paths (`:239`, `:167`) without line number | as the description says ("two file paths without a line number", scope "does not claim the two sections") | none |
| Title and counts | diff of the whole pull request against the merge base | 22+14+2+2+2+1+1+1 = 45 sections in 8 roadmaps; 15 files; 5 `Suggested.lean` files change or are new; `Suggested.lean` of this folder unchanged | true | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `11b3c3e`.

- The folder's change since `11b3c3e`: 0 lines; the pins (`lake-manifest.json`, `lean-toolchain`) are unchanged since then as well.
- Library declarations confirmed at the pin, 15: the eleven of the §§6.6a–6.6b contract, the renamed Frobenius-sum theorem, `TauCeti.char_tensorPowerRep`, `TauCeti.commute_permTensorAction_tensorPowerRep`, and for C01–C02 `TauCeti.IsRationalRep.isSemisimpleRepresentation` and `Matrix.quantumMinor_add_diagonal_algebraMap`.
- Description's "Checks run": the section check against the merge base reports 0 errors on the 9 changed READMEs (run against the tip of `main`, which has moved since, it also reads READMEs this pull request does not touch); the changes outside the folder lie only in folders named as the pull request's own.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 11 warnings `declaration uses sorry`, nothing else.
- Automatic checks: all passed.
- No section changed, so there is no supplier citation of a changed section to tabulate; the seeded sample falls in no changed passage.

Overlap check: read SchurWeyl, LieHighestWeight, TensorProductCombinatorics; nothing shared with the change. #3027 adds §§6.6a–6.6b under the same ids, and the description now states which text is kept; #6060 adds other sections (3.6, 4.4 and further ones) to this README and conflicts with this head, and the description's shared-folders paragraph says that the second of the two to merge is rebased on the first.

Source independence: changed passages only; the folder has no changed passage since `11b3c3e`, so 0 passages were compared this round (the previous review compared 8 passages with 4 sources, none shared; largest share of those locators molev2003, 5 of 11); no layer added, removed or reordered, contents not compared.

Research link: §§6.6a–6.6b record the Capelli identity (Capelli 1887; Howe–Umeda 1991; Caracciolo–Sokal–Sportiello 2009) and the images in `U(gl_n)` of the Yangian quantum minors (Molev–Nazarov–Olshanski 1996; Molev 2003), whose coefficients are the Capelli generators acting on Molev's Gelfand–Tsetlin bases (Molev 2002); README References and the four texts read.

Scope: mainstream mathematics — the change adds no target: two sections recording theorems of Math. Ann. 29 (1887) and 290 (1991), Electron. J. Combin. 16 (2009, read in the arXiv copy's running head), Russian Math. Surveys 51 (1996) and Handbook of Algebra 3, Elsevier (2003), the last four venues as the README gives them; no cited author is the pull request's author.

## Not verifiable

- Howe–Umeda 1991, formula (1.12), p. 568, and Capelli 1887 (Math. Ann. 29, 331–338): paywalled, as in the previous review; not looked for again this round, the passages being unchanged.
- The description after the point where its quotation is cut, if any, was not read.

Automatic checks set aside as false positives: the citation lookup lists ten Layer 6A names (`DiagonalOvergroups.determinantEqual` and nine more) as found nowhere, but the roadmap's own `Suggested.lean` declares each in its `DiagonalOvergroups` namespace.

## Source issues

- none

## For the human reviewers

- Not read: Howe–Umeda 1991 (paywalled) and Capelli 1887 (paywalled), both cited in §6.6a for a theorem the pinned Tau Ceti proves. The board's source manifest for ClassicalGroups records only molev2002 and milne2022; §§6.6a–6.6b cite five more works.
