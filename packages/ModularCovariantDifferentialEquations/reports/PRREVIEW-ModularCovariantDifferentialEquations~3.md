# Review of ModularCovariantDifferentialEquations (pull request #5007 at 3a25359)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new defect. `Suggested.lean` now states the Wronskian's weight and multiplier, its non-vanishing and the last-row cofactor annihilator; it elaborates with `sorry` as the only warning, and I recomputed each statement for s = 0, 1, 2. The ρ-stability of the value span is now consumed from VectorValuedModularFunctions §1.2 and ModularFormsPartII §7.3. There are two small corrections and three format notes, none blocking; one question on sourcing and one on the open supplier are left to the human reviewers.

## C01 — The README and the Lean file use different names for the same results

A reader cannot match a prose statement to its formal one: none of the ten names declared in `Suggested.lean` occurs in the README, and the prototypes table (lines 395–404) names the Wronskian law `wronskian_effective_weight` and the annihilator `cofactor_annihilator`, which the Lean file states as `wronskian_slash` with `wronskian_ne_zero`, and as `cofactorOperator_component` with `cofactorCoeff_last`. The sentence after the table (line 406) says the Lean file "fixes the native Wronskian and cofactor headline signatures" without saying which rows those are.

Use the Lean names in those two rows (and mention `serreIter`, `wronskian`, `cofactorOperator`, `cofactorCoeff` where §2.1, §3.1 and §3.2 define the objects); the other eight rows are proposals and would be written in prose (N03).

## C02 — The three cofactor theorems are determinant algebra; the part of §3.2 that asks for work is not stated

`cofactorOperator_eq_sum` is the Laplace expansion along the last row (Mathlib `Matrix.det_succ_row` after unfolding `Fin.lastCases`), `cofactorCoeff_last` unfolds to `(−1)^(2s) = 1` and `Fin.succAbove (Fin.last s) = Fin.castSucc`, and `cofactorOperator_component` closed in my probe by `funext τ` followed by `exact Matrix.det_zero_of_row_eq …` with the two rows `i.castSucc` and `Fin.last s`. None uses the Serre derivative, holomorphy or the representation, so as acceptance tests they fix the sign convention and nothing else.

They are worth keeping as the convention's pin; saying so in their docstrings would be enough. If you want §3.2 tested, the statement with content is the transformation law of the coefficients, which is statable with the same hypotheses as `wronskian_slash`: `cofactorCoeff k F l ∣[s(k+s+1) − 2l] γ = det ρ(γ) · cofactorCoeff k F l` (the columns `j ≠ l` of `0,…,s` contribute `Σ(k+2j) − (k+2l) = s(k+s+1) − 2l`; at `l = s` this is `s(k+s−1)`).

## N01 — The module docstring of `Suggested.lean` ends "No claim of target elaboration or completed proofs accompanies this draft": the file does elaborate at the pins, and the sentence is process wording; drop it. `cofactorOperator`, `cofactorOperator_eq_sum` and `cofactorCoeff_last` have no docstring.

## N02 — The last line of the README ("the original Sol 6.1 roadmap campaign, and current Codex drafting/source review") is tied to a moment; keep the credit and word it timelessly (for instance without "current" and "campaign").

## N03 — The ten names of the prototypes table are still in code font although `Suggested.lean` declares none of them, so a reader cannot tell a proposed name from a declared one; write the proposals in prose (see C01 for the two rows that have Lean counterparts).

## Previous findings

- R01 — repaired: `Suggested.lean` states `wronskian_slash`, `wronskian_ne_zero`, `cofactorOperator_eq_sum`, `cofactorCoeff_last`, `cofactorOperator_component` on `Derivative.serreDerivative`; its docstring names the bundled weak-form map of §1.3 as lacking its carrier.
- R02 — repaired: §2.2 (line 160) reads "Consume ρ-stability and central compatibility from VectorValuedModularFunctions §1.2 for finite-index Γ. ModularFormsPartII §7.3 already owns the narrower full-group … specialization"; the supplier table and the description name both.
- C01 — repaired: the summary (line 10) names the use, the lower bound of Gannon Lemma 3.2(c), equation (42), and the cyclic class of p.21; both read at the locator.
- C02 — repaired: §§1.3, 3.3, 3.4, 3.5 name `Complex.hasSum_deriv_of_summable_norm`, `Complex.differentiableOn_tsum_of_summable_norm`, `TauCeti.UpperHalfPlane.laurentQExpansion_div`, two removable-singularity theorems and the two logarithmic Frobenius theorems; all seven exist at the pins with the hypotheses described.
- N01 — not repaired: the table's names are still in code font and undeclared (N03 above).
- N02 — partly repaired: the three quoted phrases are gone; a new dated credit line stands at the end of the README (N02 above).
- N03 — repaired: the two ModularFormsPartII rows read "(ownership boundary, no prerequisite edge)".

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| `serreIter` | j = 0, 1, 2 | weights applied: none, k, k+2; cast `((k+2j : ℤ) : ℂ)` matches `serreDerivative_slash_equivariant {k : ℤ}` | iterate j has weight k+2j |
| `wronskian_slash` | s = 0, 1, 2; trivial Γ | s=0: `1 ∣[0] γ = 1`, empty det 1. s=1: weight k, `F ∣[k] γ = ρ₀₀F` is `hρ`. s=2: k+(k+2) = 2(k+1). General `Σ_{j<s}(k+2j) = s(k+s−1)` | true; README convention `F(γτ)=(cτ+d)^kρ(γ)F(τ)` gives `F∣[k]γ = ρ(γ)F`, as in `hρ` |
| `wronskian_ne_zero` | s = 0; s = 1; F = (1, τ), k = 0; F = (E₄, E₄) | s=0: W = 1 ≠ 0. s=1: W = F ≠ 0. (1, τ): `det[[1,0],[τ,(2πi)⁻¹]] = (2πi)⁻¹`. (E₄,E₄): dependent, W = 0, hypothesis fails | true; "≠ 0" is "not identically zero" on `ℍ → ℂ` |
| `cofactorOperator_eq_sum` | s = 1 | `det[[f,∂f],[y,∂y]] = f∂y − (∂f)y`; sum: `(−1)^1(∂f)·y + (−1)^2 f·∂y` | equal; agrees with the Check of §3.2 |
| `cofactorCoeff_last` | general s | sign `(−1)^(2s) = 1`; `succAbove (last s) t = castSucc t`, value t | equals `wronskian k F` |
| `cofactorOperator_component` | s = 0; s ≥ 1 | s=0: no i. s≥1: rows `i.castSucc` and `last s` coincide; probe closes with `Matrix.det_zero_of_row_eq` | true (C02) |
| §2.2 closure under `∂_k` (changed sentence) | U finite-dimensional | U closed, so limits of difference quotients lie in U; `E₂(τ)F(τ) ∈ U` pointwise | true |
| Summary, use in Gannon Lemma 3.2(c) | read at the locator | proof of (c) applies Lemma 2.2(a) to a nonzero form of irreducible ρ, Wronskian of weight `d(w+d−1)`, giving the lower bound of (42) | supported (Gannon2013 lines 769–793; cyclic class lines 926–929, printed p.21) |

The rows of the previous review for untouched statements stand as in the previous review, of `43f2184`.

- Source locators checked against the text: 2 new (Gannon §3.4, Lemma 3.2(c) and equation (42), printed pp.17–18; the cyclic class, printed p.21).
- Library declarations opened at the pin: 9 (`Complex.hasSum_deriv_of_summable_norm`, `Complex.differentiableOn_tsum_of_summable_norm` in `Mathlib/Analysis/Complex/LocallyUniformLimit.lean`; `Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt`, `Complex.differentiableOn_update_limUnder_of_bddAbove` in `Mathlib/Analysis/Complex/RemovableSingularity.lean`; `TauCeti.UpperHalfPlane.laurentQExpansion_div` in `TauCeti/NumberTheory/ModularForms/QExpansion/Laurent.lean`; `TauCeti.regularSingular_log_solution`, `TauCeti.existsUnique_regularSingular_log_coeff` in `TauCeti/Analysis/ODE/Complex/RegularSingularPoint.lean`; `Derivative.serreDerivative_slash_equivariant`; `Matrix.det_zero_of_row_eq`). The Tau Ceti link in References is at the pinned commit.
- Cross-roadmap citations resolved: VectorValuedModularFunctions §1.2 at its open head (finite-index Γ, value span ρ-stable, `ρ(−I)|_U = (−1)^k`); ModularFormsPartII §7.3 on main (API bullet on the ρ-stable span, the `(1,0,0)` example with §7.13).
- Dependency check: `depcheck: 34 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ModularCovariantDifferentialEquations/Suggested.lean`: five `sorry` warnings, nothing else. No `set_option`, no sorried data. Elaborated types of all ten declarations compared with the README statements: no binder lost, nothing changed.
- One-tactic probe (copy outside the folder): `simp` with the definitions and `rfl` close none of the five theorems; `cofactorOperator_component` closes with `funext` and one library lemma (C02). No other roadmap's Lean file and neither pinned library states a Wronskian of Serre-derivative iterates (the Tau Ceti Wronskians are of function fields and isogenies).
- Automatic checks: one hit, a table name in code font that the Lean file does not declare; real, and a matter of form (N03). Pull request title and description agree with this head; no change outside the folder.
- Overlap check: read VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms, ModularRepresentationCertificates, ModularFormsPartII; the value span's ρ-stability is owned by VectorValuedModularFunctions §1.2 (finite index) and ModularFormsPartII §7.3 (full group) and cited here; nothing else shared.
- Source independence: changed passages only; 2 passages compared with 1 source (Gannon2013), none shared; largest share Gannon2013, all source locators; the diff adds, removes or reorders no layer, so the contents were not compared again (previous result: independent).
- Research link: Layers 2–3 are the modular Wronskian and its differential equation of Mason (2007) as restated in Gannon (2013), Lemma 2.2, which Gannon uses for the weight bound (42) of §3.4 and the cyclic class of p.21; rests on Gannon's text as read. Mason's paper was not read.

## Not verifiable

- Mason, IJNT 3 (2007) 377–390: not read; the README cites it as background only and rests no statement on it.
- The description's sentence that hosted CI passed for this head was not checked.

## Source issues

- **Misprint** in Gannon2013 at Lemma 2.2(b), equation (16), printed p.8: the source says the leading coefficient of the determinant with the y-row first is the Wronskian; it should be `(−1)^d` times the Wronskian for that row order; affects nothing.

## For the human reviewers

- Sourcing: every source locator is to one preprint (Gannon, arXiv:1310.4458v1). The finite-index-subgroup statements, §3.5 and Layer 4 are derived in the README with no published source; Mason 2007 is cited unread (README, References).
- Supplier: §§1.2 and 2.2 now consume VectorValuedModularFunctions §1.2, a roadmap that is itself an open draft pull request by the same author and is not in the merge order; this roadmap must merge after it.
