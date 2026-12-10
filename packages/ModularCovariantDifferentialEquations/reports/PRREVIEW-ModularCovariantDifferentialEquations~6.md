# Review of ModularCovariantDifferentialEquations (pull request #5007 at ceb5ddf)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and this head repairs all three points of its one format note. The change is wording and blank lines in §§2.1, 3.1 and 3.2 and before the ownership section; no statement, locator or Lean declaration changed, and the three reworded sentences are true of `Suggested.lean` (recomputed below). There are no small corrections and no format notes; the two questions for the human reviewers stand.

## Previous findings

The previous report (of `1da2d3a`) had no finding and no small correction; its format note is accounted for here.

- N01 — repaired: §3.2 now reads "The definition `cofactorMatrix` fixes the last-row determinant convention."; §§2.1 and 3.1 read "The corresponding native acceptance definition is `serreIter`." and "… is `wronskian`."; the doubled blank lines are gone.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §2.1, "the … acceptance definition is `serreIter`" against `∂_k^[j+1]F=∂_(k+2j)(∂_k^[j]F)` | j = 0, 1, 2 | Lean: `serreIter k 0 f = f`; `k 1 f = ∂_k f` (weight cast `k+2·0`); `k 2 f = ∂_(k+2)(∂_k f)`. README recursion gives the same three | agree; one definition, singular is right |
| §3.1, "the … acceptance definition is `wronskian`" against `C_i,j=∂_k^[j]f_i`, W = det C | s = 0, 1, 2 | Lean entry (i,j) = `serreIter k j (F i) τ`. s=0: det of empty matrix 1. s=1: f₁. s=2: `f₁∂_k f₂ − f₂∂_k f₁` | agree: rows components, columns iterates |
| §3.2, "The definition `cofactorMatrix` fixes the last-row determinant convention" | `Fin.lastCases` at `i = last s`, `i = castSucc r`; s = 1 | last row `serreIter k j y`; row r<s `serreIter k j (F r)`. s=1: det = `f₁∂_k y − (∂_k f₁)y`, the Check's value; first-row order gives the negative | true: y-row last |
| §3.2, "`cofactorOperator_eq_sum` states their expansion identity" (sentence kept, line rewritten) | s = 0, 1 | s=0: `y = 1·y`. s=1: `cofactorCoeff 0 = (−1)^1·∂_k f₁`, `cofactorCoeff 1 = (−1)^2·f₁`; sum `f₁∂_k y − (∂_k f₁)y` | true |

The rows for the other statements stand as in the previous review, of `1da2d3a`.

Sample targets in the changed passages (§§2.1, 3.1, 3.2): the change adds no source locator and alters none; the Gannon locators of these sections (Lemma 2.2(a), p.7; Lemma 2.2(b), pp.7–8, equation (16)) are as the earlier reviews verified them.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §§2.1, 3.1, 3.2 (changed lines) | no other roadmap | — | — | the changed sentences name only this roadmap's own declarations; the `*Needs:*` lines of the three sections are unchanged and cite this roadmap's sections and the pinned libraries |

- Source locators checked against the text: 0 new (the diff adds none).
- Declarations opened: 4 of `TauCetiRoadmap/ModularCovariantDifferentialEquations/Suggested.lean` (`serreIter`, `wronskian`, `cofactorMatrix`, `cofactorCoeff`), each compared with the sentence that names it; the Lean file is unchanged since `239c5d4`.
- Cross-roadmap citations resolved: none in the changed passages; the overlap report lists no dropped or revision-only id and no other pull request changing this folder.
- Dependency check: `depcheck: 34 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ModularCovariantDifferentialEquations/Suggested.lean`: six `sorry` warnings, nothing else; no `set_option`, no sorried data.
- Automatic checks: all passed on this head; no change outside the folder. Title and description read against this head: nothing contradicted, nothing left unstated (the change is wording only).
- Overlap check: read VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms, ModularRepresentationCertificates, ModularFormsPartII; value-span stability is owned by VectorValuedModularFunctions §1.2 and ModularFormsPartII §7.3 and cited here; PrincipalPartsOfVectorValuedModularForms consumes this roadmap's Wronskian; nothing else shared (scopes as read in the earlier reviews; the change touches no ownership statement).
- Source independence: changed passages only; 3 passages (the opening sentences of §§2.1, 3.1 and 3.2) compared with 1 source (Gannon2013, Lemma 2.2), none shared (they name Lean declarations only); largest share Gannon2013, all source locators; no layer added, removed or reordered, so the contents were not compared again (previous result: independent).
- Research link: Layers 2–3 are the modular Wronskian and its differential equation of Mason (2007) as restated in Gannon (2013), Lemma 2.2, which Gannon uses for the weight bound (42) of §3.4 and the cyclic class of p.21; rests on Gannon's text as read. Mason's paper was not read.

## Not verifiable

- Mason, IJNT 3 (2007) 377–390: not read; the README cites it as background only and rests no statement on it.
- The description's sentence that hosted CI is pending for this head was not checked.

## Source issues

- **Misprint** in Gannon2013 at Lemma 2.2(b), equation (16), printed p.8: the source says the leading coefficient of the determinant with the y-row first is the Wronskian; it should be `(−1)^d` times the Wronskian for that row order; affects nothing.

## For the human reviewers

- Sourcing: every source locator is to one preprint (Gannon, arXiv:1310.4458v1). The finite-index-subgroup statements, §3.5 and Layer 4 are derived in the README with no published source; Mason 2007 is cited unread (README, References).
- Supplier: §§1.2 and 2.2 consume VectorValuedModularFunctions §1.2, a roadmap that is itself an open pull request by the same author and is not in the merge order; this roadmap must merge after it.
