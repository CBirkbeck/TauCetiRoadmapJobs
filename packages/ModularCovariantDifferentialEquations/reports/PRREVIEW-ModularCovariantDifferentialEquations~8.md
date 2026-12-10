# Review of ModularCovariantDifferentialEquations (pull request #5007 at ceb5ddf)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, which had no finding, and this round read the pull request's title and description as they now stand against the head. Every sentence of the description that describes the roadmap, its suppliers or `Suggested.lean` is true of this head, and the one small correction of the previous review (the supplier QSeriesPartitionsAndMockModularForms was not named) is repaired. There are no findings, no small corrections and no format notes; the two points for the human reviewers stand.

## Previous findings

The previous report (of `ceb5ddf`) had no finding. Its one small correction:

- C01 — repaired: the description now reads "QSeriesPartitionsAndMockModularForms §§8.1, 8.4a supplies the vector-valued carrier and semisimple cusp expansions", which is what the README's Conventions and ownership table say.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Description: `cofactorCoeff_slash` has weight `s(k+s+1)-2l` and determinant multiplier (README §3.2, Lean signature) | general s, l; s=1, l=0; l=s; s=2, k=0, l=1 | Columns `{0..s}\{l}`: `(s+1)k+s(s+1)−(k+2l)=s(k+s+1)−2l`. s=1,l=0: `−∂_k f₁`, weight k+2. l=s: `s(k+s−1)`. s=2,k=0,l=1: 4=2·3−2 | true; Lean exponent `s*(k+s+1) − 2*l` agrees |
| Description: "native Wronskian transformation and non-vanishing targets" (`wronskian_slash`, `wronskian_ne_zero`, README §3.1) | s=0, 1, 2 | `Σ_(j<s)(k+2j)=s(k+s−1)`. s=0: W=1, weight 0, empty det 1, and 1≠0. s=1: W=f₁, weight k. s=2,k=0: `f₁∂f₂−f₂∂f₁`, weight 2 | true; both declared with `hF`, and `hρ` or `LinearIndependent` |
| Description: "under the explicit actual-function holomorphy and slash hypotheses" | signature of `cofactorCoeff_slash` | carries `hF : ∀ i, MDifferentiable … (F i)` and `hρ : (F i)∣[k]γ = Σ_j ρ(γ)_ij F_j`; the s×s minor has rows multiplied by ρ(γ), so `det ρ(γ)` occurs once | true |
| Description: "Cofactor expansion, leading coefficient and duplicate-row identities are convention controls" | s=1 | `cofactorCoeff 0 = −∂_k f₁`, `cofactorCoeff 1 = f₁ = W`; operator `f₁∂_k y−(∂_k f₁)y`, 0 at y=f₁ | the three declarations are as described; README §3.2 says the same |
| Description: "Formal recurrence or finite-prefix agreement does not prove global prescribed modular transformation laws" | README Layer 4 Check; §3.5 | a solution plus a high q-power shares a finite prefix and is no solution (Layer 4 Check); §3.5 is stated as not proving the global transformation laws | agrees with the README |

The rows for the other statements stand as in the previous review, of `ceb5ddf`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| description, second paragraph (README Conventions, §§1.1–1.3, 2.2) | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, on main: "8.1 real-analytic modular spaces", "8.4a Fourier expansion with general parabolic monodromy" | yes: the spaces `A_k(Γ,ρ)` with weakly holomorphic subspaces and transported cusp slashes; the finite-order (diagonalizable) case of the expansion | the README uses the integral-weight, holomorphic, semisimple specialization |
| description, second paragraph (README §§1.2, 2.2) | VectorValuedModularFunctions §1.2 | yes, at its open head: "1.2 Central compatibility on the value span" | yes: U is ρ-stable and `ρ(-I)` acts on U by `(-1)^k` | a new roadmap in an open pull request, named in the description as a dependency |
| description, second paragraph (README §2.2) | ModularFormsPartII §7.3 | yes, on main: "7.3 Vector-valued modular forms" | yes, as the narrower full-group specialization | — |

- The description, sentence by sentence: 10 descriptive sentences read against the README and `TauCetiRoadmap/ModularCovariantDifferentialEquations/Suggested.lean`; none contradicted, nothing a reader must know left out. The title agrees with the README's subject. The pull request adds the roadmap (552 lines added, none removed; the folder is not on main), as the description says; the three suppliers of the README are all named. It has no summary block.
- The description's statement that hosted CI passed for this head: the linked run reports head `ceb5ddf`, completed, success.
- Source locators checked against the text: 0 (no passage changed; the locators stand as the earlier reviews verified them).
- Library declarations opened at the pin: `Derivative.serreDerivative_slash_equivariant` in `Mathlib/NumberTheory/ModularForms/Derivative.lean` (integral k, `MDiff F`, any γ in SL(2, ℤ): what `hF` of the two slash targets feeds).
- Cross-roadmap citations resolved: 3 (table above); PrincipalPartsOfVectorValuedModularForms §2.5, named in §3.5 as a distinct recurrence, exists at its open head.
- Dependency check: `depcheck: 31 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ModularCovariantDifferentialEquations/Suggested.lean`: six `sorry` warnings, nothing else; no `set_option`, no sorried data. Automatic checks: all passed on this head; no change outside the folder.
- Overlap check: read VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms, ModularFormsPartII; value-span stability is owned by VectorValuedModularFunctions §1.2 and ModularFormsPartII §7.3 and cited here; PrincipalPartsOfVectorValuedModularForms consumes this roadmap's §§2.2, 3.1 and Layer 4; nothing else shared. No open pull request changes this folder or drops an id it cites.
- Source independence: changed passages only; 0 passages compared with 0 sources (the folder did not change); largest share Gannon2013, all source locators; no layer added, removed or reordered, so the contents were not compared again (previous result: independent).
- Research link: Layers 2–3 are the modular Wronskian and its differential equation of Mason (2007) as restated in Gannon (2013), Lemma 2.2, which Gannon uses for the weight bound (42) of §3.4 and the cyclic class of p.21; rests on Gannon's text as read. Mason's paper was not read.

## Not verifiable

- Mason, IJNT 3 (2007) 377–390: not read; the README cites it as background only and rests no statement on it.
- The description's sentence on who selected the scope and how the text was drafted: a credit, not checkable against the files; it agrees with the README's closing line.

## Source issues

- none

## For the human reviewers

- Sourcing: every source locator is to one preprint (Gannon, arXiv:1310.4458v1). The finite-index-subgroup statements, §3.5 and Layer 4 are derived in the README with no published source; Mason 2007 is cited unread (README, References).
- Supplier: §§1.2 and 2.2 consume VectorValuedModularFunctions §1.2, a roadmap that is itself an open pull request by the same author and is not in the merge order; this roadmap must merge after it.
