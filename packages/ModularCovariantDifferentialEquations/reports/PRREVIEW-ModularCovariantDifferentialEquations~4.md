# Review of ModularCovariantDifferentialEquations (pull request #5007 at 239c5d4)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and this head repairs its two small corrections and three format notes without introducing a defect. The one new statement, the transformation law of the cofactor coefficients (`cofactorCoeff_slash`, weight `s(k+s+1)−2l`, multiplier `det ρ`), is correct: I recomputed it for s = 0, 1 and in general, and `Suggested.lean` elaborates with `sorry` as the only warning. There are two small corrections and one format note, none blocking; the two questions for the human reviewers (single-preprint sourcing, the open supplier) stand.

## C01 — The paragraph on the cofactor transformation law stands at the end of Layer 4, not in §3.2

The new paragraph (README lines 379–387, "The unnormalized cofactor `cofactorCoeff k F l` transforms with weight …") follows the Checks of the regular-domain solution comparison, directly after "A zero of W is excluded from the initial-point theorem". A reader of Layer 4 takes it for part of the jet-comparison target, and a reader of §3.2, where the law is stated (lines 216–217) and its weight is checked (line 230), finds no pointer to `cofactorCoeff_slash` or to the remark that the three determinant statements are convention controls.

Moving the paragraph to the end of §3.2 (after its Checks, before §3.3) would make both sections read correctly; nothing in it needs rewording.

## C02 — The description does not mention the new cofactor transformation target

The description says "Suggested.lean fixes native Wronskian transformation and non-vanishing targets and determinant sign/cofactor controls". This head adds an eleventh declaration, `cofactorCoeff_slash`, which is a transformation target and not a determinant control. Text that would be right: "… Wronskian transformation and non-vanishing targets, the transformation law of the last-row cofactor coefficients, and determinant sign/cofactor controls."

## N01 — The three sentences added under the headings of §2.1, §3.1 and §3.2 ("The corresponding native acceptance definitions are `serreIter`.") use a plural for one definition and a phrase ("native acceptance definitions") the README does not otherwise use, and each is followed by two blank lines; "`Suggested.lean` declares this as `serreIter`" would say it. `cofactorOperator_eq_sum` and `cofactorMatrix` are the two Lean names the README never writes; the prototypes row for the last-row convention could name the first.

## Previous findings

The previous report (of `3a25359`) had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: §2.1, §3.1, §3.2 name `serreIter`, `wronskian`, `cofactorOperator`, `cofactorCoeff`; the prototypes table rows read `wronskian_slash`, `wronskian_ne_zero` and `cofactorOperator_component`, `cofactorCoeff_last`. All are declared.
- C02 — repaired: docstrings read "Algebraic Laplace-expansion control", "Algebraic leading-sign control", "Algebraic duplicate-row annihilation"; `cofactorCoeff_slash` states the coefficient law with the hypotheses of `wronskian_slash`.
- N01 — repaired: the docstring's last sentence is gone; `cofactorOperator`, `cofactorOperator_eq_sum` and `cofactorCoeff_last` carry docstrings.
- N02 — repaired: the credit reads "Jin-Cheng Guu, Sol 6.1-assisted roadmap work and Codex drafting/source review, using the credited public texts."
- N03 — repaired: the eight proposed rows are in plain text; line 425 says "The code-font names are declared in Suggested.lean. The other labels are proposed mathematical interfaces."

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| `cofactorCoeff_slash`, weight | general s, l; s=0; s=1, l=0,1; l=s | `Σ_{j=0..s}(k+2j) − (k+2l) = (s+1)k + s(s+1) − k − 2l = s(k+s+1) − 2l`. s=0: 0. s=1: k+2, k. l=s: `s(k+s−1)` | true; l=s agrees with `wronskian_slash` and `cofactorCoeff_last` |
| `cofactorCoeff_slash`, multiplier and sign | s=0; s=1; general | s=0: coefficient is 1, `1∣[0]γ = 1 = det(empty)·1`. s=1, l=0: `−∂_k F₀`, slash `k+2` gives `ρ₀₀·(−∂_k F₀)`. General: each retained column is `ρ(γ)` times itself, one factor `det ρ(γ)`; the constant `(−1)^(s+l)` passes through | true |
| `cofactorCoeff_slash`, hypotheses | holomorphy; independence | Column j needs `serreDerivative_slash_equivariant` (`MDiff F` hypothesis, integer weight) j times: supplied by `hF` and holomorphy of iterates. Linear independence not needed (dependent F: both sides 0 for l=s) | hypotheses sufficient, none missing |
| README paragraph, lines 379–387 | against §3.2 lines 216–217, 230 | weight `s(k+s+1)−2l` in all three places; retained columns `{0,…,s}\{l}`: s of them | consistent (placement: C01) |
| §3.2 Check, s=1 (cited by changed text) | `cofactorCoeff` at s=1 | l=1: `(−1)²·f₁`; l=0: `(−1)¹·∂_k f₁`; sum `f₁∂_k y − (∂_k f₁)y` | equals the Check |

The rows for the other statements stand as in the previous review, of `3a25359`.

Sample targets in the changed passages (2.1, 3.1, 3.2): the change adds no source locator and alters none; the locators of these sections were read in the earlier reviews.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §§2.1, 3.1, 3.2, Layer 4 (changed) | no other roadmap | — | — | their `*Needs:*` lines cite this roadmap's sections, Mathlib and Tau Ceti only |
| §§1.2, 2.2 (unchanged, resolved again) | VectorValuedModularFunctions §1.2 | yes, at its open head | yes: value span U is ρ-stable, `ρ(−I)` acts as `(−1)^k` on U | open supplier, named in the description |
| §2.2 (unchanged, resolved again) | ModularFormsPartII §7.3 | yes, on main | yes, full-group specialization | — |

- Source locators checked against the text: 0 new (the diff adds none).
- Library declarations opened at the pin: 1 (`Derivative.serreDerivative_slash_equivariant`, `{k : ℤ} {F} (hF : MDiff F) {γ : SL(2, ℤ)}`, in `Mathlib/NumberTheory/ModularForms/Derivative.lean`). Neither pinned library declares a cofactor coefficient or an iterated Serre derivative.
- Cross-roadmap citations resolved: 2 (table above).
- Dependency check: `depcheck: 34 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ModularCovariantDifferentialEquations/Suggested.lean`: six `sorry` warnings, nothing else. No `set_option`, no sorried data. The elaborated type of `cofactorCoeff_slash` carries `hF`, `hρ`, `l`, `γ` explicitly; no binder lost.
- One-tactic probe on `cofactorCoeff_slash` (copies outside the folder): `rfl`, `simp [cofactorCoeff]` and `ext τ; simp [cofactorCoeff, hρ]` all fail; not padding.
- Automatic checks: all passed on this head; no change outside the folder. Title and description read against this head (C02).
- Overlap check: read VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms, ModularRepresentationCertificates, ModularFormsPartII; value-span stability is owned by VectorValuedModularFunctions §1.2 and ModularFormsPartII §7.3 and cited here; PrincipalPartsOfVectorValuedModularForms consumes this roadmap's Wronskian; nothing else shared.
- Source independence: changed passages only; 2 passages (the README paragraph on the cofactor law, the docstring of `cofactorCoeff_slash`) compared with 1 source (Gannon2013, Lemma 2.2(b)), none shared; largest share Gannon2013, all source locators; no layer added, removed or reordered, so the contents were not compared again (previous result: independent).
- Research link: Layers 2–3 are the modular Wronskian and its differential equation of Mason (2007) as restated in Gannon (2013), Lemma 2.2, which Gannon uses for the weight bound (42) of §3.4 and the cyclic class of p.21; rests on Gannon's text as read. Mason's paper was not read.

## Not verifiable

- Mason, IJNT 3 (2007) 377–390: not read; the README cites it as background only and rests no statement on it.
- The description's sentence that hosted CI passed for this head was not checked.

## Source issues

- **Misprint** in Gannon2013 at Lemma 2.2(b), equation (16), printed p.8: the source says the leading coefficient of the determinant with the y-row first is the Wronskian; it should be `(−1)^d` times the Wronskian for that row order; affects nothing.

## For the human reviewers

- Sourcing: every source locator is to one preprint (Gannon, arXiv:1310.4458v1). The finite-index-subgroup statements, §3.5 and Layer 4 are derived in the README with no published source; Mason 2007 is cited unread (README, References).
- Supplier: §§1.2 and 2.2 consume VectorValuedModularFunctions §1.2, a roadmap that is itself an open pull request by the same author and is not in the merge order; this roadmap must merge after it.
