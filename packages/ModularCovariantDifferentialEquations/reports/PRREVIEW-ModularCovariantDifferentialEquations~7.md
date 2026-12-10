# Review of ModularCovariantDifferentialEquations (pull request #5007 at ceb5ddf)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, which had no finding, and this round read the pull request's title and description against the head. Every sentence of the description that describes the roadmap or `Suggested.lean` is true of this head (the cofactor weight `s(k+s+1)-2l` and the Wronskian weight are recomputed below). There is one small correction, not blocking: the description names two roadmap suppliers and leaves out the third. The two questions for the human reviewers stand.

## C01 — The description lists the roadmap's suppliers but does not name QSeriesPartitionsAndMockModularForms, which supplies the carrier

A reader of the description learns that VectorValuedModularFunctions and ModularFormsPartII §7.3 are suppliers and that "Native scalar derivatives, Laurent interfaces and complex ordinary/regular-singular ODE suppliers retain their scopes", and would conclude that those two are the only roadmaps consumed. The README takes its weakly holomorphic vector forms and their cusp expansions from QSeriesPartitionsAndMockModularForms §§8.1 and 8.4a: in the Conventions (line 21), in the `*Needs:*` lines of §§1.1, 1.2, 1.3 and 2.2 (lines 65, 87, 124, 171) and in the second row of the ownership table (line 391). Both sections exist on main under those numbers.

A clause in the second paragraph would do, for example: "QSeriesPartitionsAndMockModularForms §§8.1, 8.4a supplies the vector-valued carrier and its semisimple cusp expansions."

## Previous findings

The previous report (of `ceb5ddf`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Description: `cofactorCoeff_slash` has weight `s(k+s+1)-2l` and determinant multiplier (README §3.2, Lean signature) | general s, l; s=1, l=0; l=s; s=2, k=0, l=1 | Retained columns `{0..s}\{l}`: `(s+1)k+s(s+1)−(k+2l)=s(k+s+1)−2l`. s=1,l=0: coefficient `−∂_k f₁`, weight k+2 = formula. l=s: `s(k+s−1)`. s=2,k=0,l=1: columns 0,2, weight 4 = 2·3−2 | true; Lean exponent `s*(k+s+1) − 2*l` agrees |
| Description: "native Wronskian transformation … targets" (`wronskian_slash`, README §3.1) | general s; s=0, 1, 2 | `Σ_(j<s)(k+2j)=sk+s(s−1)=s(k+s−1)`. s=0: W=1, weight 0, det of empty matrix 1. s=1: weight k. s=2,k=0: `f₁∂f₂−f₂∂f₁`, weight 2 | true |
| Description: "under the explicit actual-function holomorphy and slash hypotheses" | hypotheses of `cofactorCoeff_slash` against `wronskian_slash` | both carry `hF : ∀ i, MDifferentiable … (F i)` and `hρ : (F i)∣[k]γ = Σ_j ρ(γ)_ij F_j`; rows transform by ρ(γ), so the s×s minor picks up `det ρ(γ)` once | true; same hypotheses as the README says |
| Description: "Cofactor expansion, leading coefficient and duplicate-row identities are convention controls" | s=1 | `cofactorCoeff 0 = −∂_k f₁`, `cofactorCoeff 1 = f₁ = W`; sum `f₁∂_k y−(∂_k f₁)y`; at y=f₁ it is 0 | the three declarations `cofactorOperator_eq_sum`, `cofactorCoeff_last`, `cofactorOperator_component` are as described |

The rows for the other statements stand as in the previous review, of `ceb5ddf`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| description, second paragraph (§§1.2, 2.2 of the README) | VectorValuedModularFunctions §1.2 | yes, at its open head: "1.2 Central compatibility on the value span" | yes: U is ρ-stable and `ρ(-I)` acts on U by `(-1)^k` | a new roadmap in an open pull request; named in the description as a dependency |
| description, second paragraph (§2.2) | ModularFormsPartII §7.3 | yes, on main: "7.3 Vector-valued modular forms" | yes, as the narrower full-group specialization | — |
| README Conventions, §§1.1–1.3, 2.2 (not named in the description: C01) | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, on main | yes: carriers and cusp expansions | — |

- The description, sentence by sentence: 9 descriptive sentences read against the README and `TauCetiRoadmap/ModularCovariantDifferentialEquations/Suggested.lean`; none contradicted; one omission (C01). The title agrees with the README's. The description says the pull request adds the roadmap, which is so (552 lines added, none removed, the folder is not on main). It has no summary block.
- The description's statement that hosted CI passed for this head: the linked run reports head `ceb5ddf`, completed, success.
- Source locators checked against the text: 0 (no passage changed; the locators stand as the earlier reviews verified them).
- Library declarations opened at the pin: `Derivative.serreDerivative_slash_equivariant` in `Mathlib/NumberTheory/ModularForms/Derivative.lean` (integral weight k, `MDiff F`, any γ in SL(2, ℤ): the hypothesis `hF` of the two slash targets is what it needs); `le_radius_ofScalars_of_regularSingular`, `regularSingular_solution`, `regularSingular_log_solution`, `existsUnique_regularSingular_log_coeff` in `TauCeti/Analysis/ODE/Complex/RegularSingularPoint.lean` (the "regular-singular ODE suppliers" of the description exist).
- Cross-roadmap citations resolved: 3 (table above); PrincipalPartsOfVectorValuedModularForms §2.5, named in §3.5 as a distinct recurrence, exists at its open head and that roadmap cites this one's §§2.2, 3.1 and Layer 4 as a consumer.
- Dependency check: `depcheck: 33 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ModularCovariantDifferentialEquations/Suggested.lean`: six `sorry` warnings, nothing else; no `set_option`, no sorried data. Automatic checks: all passed on this head; no change outside the folder.
- Overlap check: read VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms, ModularFormsPartII; value-span stability is owned by VectorValuedModularFunctions §1.2 and ModularFormsPartII §7.3 and cited here; PrincipalPartsOfVectorValuedModularForms consumes this roadmap's value span, Wronskian and Layer 4; nothing else shared. No open pull request changes this folder or drops an id it cites.
- Source independence: changed passages only; 0 passages compared with 0 sources (the folder did not change); largest share Gannon2013, all source locators; no layer added, removed or reordered, so the contents were not compared again (previous result: independent).
- Research link: Layers 2–3 are the modular Wronskian and its differential equation of Mason (2007) as restated in Gannon (2013), Lemma 2.2, which Gannon uses for the weight bound (42) of §3.4 and the cyclic class of p.21; rests on Gannon's text as read. Mason's paper was not read.

## Not verifiable

- Mason, IJNT 3 (2007) 377–390: not read; the README cites it as background only and rests no statement on it.
- The description's "Repairs review 7573948692": the review it names was not opened; the sentence describes no content of the roadmap.

## Source issues

- none

## For the human reviewers

- Sourcing: every source locator is to one preprint (Gannon, arXiv:1310.4458v1). The finite-index-subgroup statements, §3.5 and Layer 4 are derived in the README with no published source; Mason 2007 is cited unread (README, References).
- Supplier: §§1.2 and 2.2 consume VectorValuedModularFunctions §1.2, a roadmap that is itself an open pull request by the same author and is not in the merge order; this roadmap must merge after it.
