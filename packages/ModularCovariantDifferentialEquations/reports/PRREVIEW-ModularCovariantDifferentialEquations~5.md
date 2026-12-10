# Review of ModularCovariantDifferentialEquations (pull request #5007 at 1da2d3a)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and this head repairs both of its small corrections. The paragraph on the transformation law of the cofactor coefficients now closes §3.2, where the law is stated, and the description names `cofactorCoeff_slash`; the two sentences the change adds to §3.2 are true of `Suggested.lean` (recomputed below), and no statement changed. There is one format note, not blocking; the two questions for the human reviewers stand.

## N01 — In §3.2 (line 210) "The native `cofactorMatrix` definition" calls one of this roadmap's own definitions native, a word the README otherwise keeps for the pinned libraries (lines 255, 271, 380); "the definition `cofactorMatrix`" would avoid the ambiguity. The phrase "The corresponding native acceptance definitions are `serreIter`." (lines 141, 182: plural for one definition) is unchanged, and two blank lines stand after line 210 and before "Ownership and dependency DAG".

## Previous findings

The previous report (of `239c5d4`) had no finding; its small corrections and format note are accounted for here.

- C01 — repaired: the paragraph "The unnormalized cofactor `cofactorCoeff k F l` transforms with weight `s(k+s+1)−2l` and multiplier detρ…" now follows the Checks of §3.2 (lines 232–240), before §3.3; Layer 4 ends with its own Checks.
- C02 — repaired: the description's third paragraph reads "The native cofactorCoeff_slash acceptance target has weight s(k+s+1)-2l and determinant multiplier … Cofactor expansion, leading coefficient and duplicate-row identities are convention controls".
- N01 — partly repaired: line 210 now names `cofactorOperator_eq_sum` and `cofactorMatrix`, so every Lean name appears in the README; the wording is as before (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §3.2 line 210, "`cofactorOperator_eq_sum` states their expansion identity" | general s; s=1; s=0 | Last-row Laplace: `det = Σ_j (−1)^(s+j)·a_(s,j)·det(minor)`; minor columns `succAbove j` = `cofactorCoeff`. s=1: `f∂y − (∂f)y`. s=0: `y = 1·y` | true; agrees with the s=1 Check |
| §3.2 line 210, "`cofactorMatrix` fixes the last-row convention" | `Fin.lastCases` at `i = last`, `i = castSucc r` | last row: `serreIter k j y`; row r<s: `serreIter k j (F r)` | true: y-row last |
| Moved paragraph, weight `Σ_(j≠l)(k+2j) = s(k+s+1)−2l` | s=0; s=1, l=0,1; s=2, l=0,1,2; l=s | s=0: 0. s=1: k+2, k. s=2: 2k+6, 2k+4, 2k+2 (= (k+2)+(k+4), k+(k+4), k+(k+2)). l=s: `s(k+s−1)` | true; l=s equals the weight of `wronskian_slash` |
| Moved paragraph, "same holomorphy and vector-slash hypotheses as `wronskian_slash`" | binders of both theorems | both: `hF : ∀ i, MDifferentiable … (F i)`, `hρ` with `ρ : Γ →* GL (Fin s) ℂ`; the cofactor law adds `l : Fin (s+1)` | true |
| `cofactorCoeff_last` (cited by line 210 context) | `j = Fin.last s` | sign `(−1)^(2s) = 1`; `succAbove (last s) t = castSucc t`, value t | equals `wronskian k F` |

The rows for the other statements stand as in the previous review, of `239c5d4`.

Sample targets in the changed passages (§3.2, Layer 4): the change adds no source locator and alters none; Layer 4 only loses the misplaced paragraph.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.2, Layer 4 (changed) | no other roadmap | — | — | their `*Needs:*` lines (226, 380) cite this roadmap's sections and Tau Ceti only, unchanged |

- Source locators checked against the text: 0 new (the diff adds none).
- Library declarations opened at the pin: 1 (`Derivative.serreDerivative_slash_equivariant`, `{k : ℤ} {F} (hF : MDiff F) {γ : SL(2, ℤ)}`, in `Mathlib/NumberTheory/ModularForms/Derivative.lean`); neither pinned library declares `cofactorCoeff` or `serreIter`.
- Cross-roadmap citations resolved: none in the changed passages; the citation scan of the README finds none unresolved.
- Dependency check: `depcheck: 34 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ModularCovariantDifferentialEquations/Suggested.lean`: six `sorry` warnings, nothing else. The file is unchanged since `239c5d4`; no `set_option`, no sorried data.
- Automatic checks: all passed on this head; no change outside the folder. Title and description read against this head: nothing contradicted, nothing left unstated.
- Overlap check: read VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms, ModularRepresentationCertificates, ModularFormsPartII; value-span stability is owned by VectorValuedModularFunctions §1.2 and ModularFormsPartII §7.3 and cited here; PrincipalPartsOfVectorValuedModularForms consumes this roadmap's Wronskian; nothing else shared (scopes as read in the previous review; the change touches no ownership statement).
- Source independence: changed passages only; 2 passages (line 210 of §3.2, the moved cofactor paragraph) compared with 1 source (Gannon2013, Lemma 2.2(b)), none shared; largest share Gannon2013, all source locators; no layer added, removed or reordered, so the contents were not compared again (previous result: independent).
- Research link: Layers 2–3 are the modular Wronskian and its differential equation of Mason (2007) as restated in Gannon (2013), Lemma 2.2, which Gannon uses for the weight bound (42) of §3.4 and the cyclic class of p.21; rests on Gannon's text as read. Mason's paper was not read.

## Not verifiable

- Mason, IJNT 3 (2007) 377–390: not read; the README cites it as background only and rests no statement on it.
- The description's sentence that hosted CI is pending for this head was not checked.

## Source issues

- **Misprint** in Gannon2013 at Lemma 2.2(b), equation (16), printed p.8: the source says the leading coefficient of the determinant with the y-row first is the Wronskian; it should be `(−1)^d` times the Wronskian for that row order; affects nothing.

## For the human reviewers

- Sourcing: every source locator is to one preprint (Gannon, arXiv:1310.4458v1). The finite-index-subgroup statements, §3.5 and Layer 4 are derived in the README with no published source; Mason 2007 is cited unread (README, References).
- Supplier: §§1.2 and 2.2 consume VectorValuedModularFunctions §1.2, a roadmap that is itself an open pull request by the same author and is not in the merge order; this roadmap must merge after it.
