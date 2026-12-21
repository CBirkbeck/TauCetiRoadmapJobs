# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #7632 at 0139ccf)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 105 changed lines since `1871f3a`. The change adds one subsection to the source appendix, "Thin-adapter batch migration charter", and nothing else; every claim it makes about the maintained Lean_VOA source, about Tau Ceti's declarations and about Frenkel's Bourbaki exposé was checked against those texts, and the product, derivative and mode conventions it states were recomputed. There is no finding. One small correction (two Tau Ceti declarations called native are not in the pinned Tau Ceti) and one format note do not block; a licence question and a credit line are left for a human.

## C01 — The coefficient dictionary called native is not in the pinned Tau Ceti

In the fourth paragraph of the new subsection (README line 3409), "The native `TauCeti.VertexCoefficientComparison.toNativeFields` and `regularCoefficientsEquivNativeFields` preserve each exponent coefficient" names two declarations that a reader working at the roadmap's pinned Tau Ceti (`f98bd9c`) cannot open: that commit has no namespace `VertexCoefficientComparison` and no directory `TauCeti/Algebra/Vertex/Comparison/`. They exist on Tau Ceti's main branch at `234714a` (the commit the pull request's description names), in `TauCeti/Algebra/Vertex/Comparison/Fields.lean`, and what the paragraph says of them is true there: `ncoeff_toNativeFields` reads mode n at exponent −n−1, `coeff_toNativeFields` preserves each coefficient, `IsRegular` quantifies the bound over the state and the vector, and the predicate needs only a commutative semiring and additive monoids while the equivalence needs a commutative ring and an additive group.

The other native declaration of the subsection, `VertexOperator.ncoeff_nthProduct_apply_eq_finsum`, is at the pin. The smallest repair is to give the Tau Ceti commit and file for the two names, as the appendix already does for the Lean_VOA source ("Tau Ceti at `234714a`, `TauCeti/Algebra/Vertex/Comparison/Fields.lean`").

## N01 — A pull-request number and procedural wording in the new subsection

The first paragraph (README line 3389) says "Extend the accepted translation baseline from roadmap PR #6434": a reader of the README a year on cannot tell what that baseline is. Naming what is meant (the appendix's subsection "Maintained-source interfaces on the canonical roadmap") would do. The closing paragraphs on owners, receipts, "public delivery and upstream acceptance" are working procedure rather than mathematics; they could live in the pull request or the issue instead, at the author's choice.

## Previous findings

- The previous review of this folder read another pull request (#6434 at `b0040f5`). Its one remark, C01, concerned that pull request's description and does not apply here. It had no finding.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Integer-product block: source `VOA.Fld.mode_prod_iterate` and native `ncoeff_nthProduct_apply_eq_finsum` have matching formulas with a scalar/sign dictionary | ℓ = −1, i = 2; ℓ = 2, i = 3; ℓ = −2 sign | source `gBinom(−1,2) = (−1)(−2)/2 = 1`, native `Ring.choose (−1) 2 = 1`; both 0 at (2,3); `(−1:ℂ)^(−2) = 1 = negOnePow(−2)` | agree term by term: `(−1)^i·C(ℓ,i)·(a_(ℓ−i) b_(N+i) x − (−1)^ℓ b_(ℓ+N−i) a_i x)` | none |
| "Neither endpoint requires mutual locality or Jacobi" | both signatures opened | source binders: `a b : Fld M`, `ell N : ℤ`, `x : M`; native: `A B : VertexOperator R V`, `n r : ℤ`, `v : V`; no further hypothesis | true | none |
| Negative branch: source inverse factorial times iterated derivative, native Hasse derivative; over ℂ `(1/k!)∂ᵏ` is Hasse derivative k | k = 0, 1, 2 (ℓ = −1, −2, −3) | source `prod ℓ = (k!)⁻¹·nprod(∂ᵏa, b)`, k = `(−ℓ−1).toNat`; native `normalOrder (hasseDeriv k A) B`; pin has `∂ᵏ = k!·hasseDeriv k`; k = 2: ½∂² both sides | true | none |
| Product contract `Φ_M(prod ℓ a b) = nthProduct ℓ (Φ_M a) (Φ_M b)` for a mode-preserving Φ_M | ℓ = −1; general ℓ through the two mode formulas | ℓ = −1: both sides the normal product `:ab:`; general ℓ: every mode of both sides given by the same finite sum once Φ_M preserves modes | consistent; stated as a theorem to prove, not as proved | none |
| "the full import closure of that file contains 19 source modules … `LocalSystemBare` reaches `LocalSystem`, then `FieldOps`, which imports `Reconstruction`" | transitive `VOA.*` imports of `VOA/Maintained/Foundations/Core/FieldProductIterate.lean` at `72b113f` | 19 modules, the file included; chain LocalSystemBare → LocalSystem → FieldOps → {Dong, Reconstruction, Identities, Locality} | true | none |
| `VOA/Core/FieldProductIterate.lean` forwards to the maintained file | the file at `72b113f` | one import line, of `VOA.Maintained.Foundations.Core.FieldProductIterate`, and a comment | true | none |
| Coefficient/mode dictionary: mode n at exponent −n−1, bound depends on state and vector, predicate weaker than the equivalence | Tau Ceti at the pin and at `234714a` | pin: absent; `234714a`: `(toNativeFields Y h a)[[n]] = Y a (−n−1)`; `IsRegular`: ∀ a b, ∃ N; semiring/monoid against ring/group | true at `234714a`, not at the pin | C01 |
| Frenkel §2.4, p. 875-08: first sum over m ≤ −Δ, equal to n < 0 under n = m+Δ−1 | Δ = 1; Δ = 2 | field `Σ φ_j z^(−j−Δ)`, so n = j+Δ−1; Δ = 1: m ≤ −1 ⇔ n ≤ −1; Δ = 2: m ≤ −2 ⇔ n = m+1 ≤ −1 | true; Frenkel875 lines 298–313 | none |
| Frenkel §2.1, pp. 875-03–04: pointwise truncation may replace the finite graded pieces | the remark after Remark 2.2 | source: enough that A_n·v = 0 for n large; finite dimension and grading not needed | true; Frenkel875 lines 151–154 | none |
| Frenkel §3.4, p. 875-13: module graded by ℤ₊ with a rational product/iterate expansion law, not an all-integer Jacobi record | the module definition | source: M = ⊕_{n≥0} M_n; product is the expansion of an element of `M[[z,w]][z⁻¹,w⁻¹,(z−w)⁻¹]` and equals the iterate | true; Frenkel875 lines 548–557 | none |
| Maintained `VOA.WeakModule` "stores its state-field map, vacuum law, pointwise truncation and all-integer module Jacobi law over a source `VertexOperatorAlgebra`" | the structure at `72b113f` | fields `YM`, `vacuum_YM`, `truncation` (∀ u x, ∃ N), `jacobi` (∀ ℓ m n : ℤ); parameter `W : VertexOperatorAlgebra 𝒱` | true | none |

- Source locators checked against the text: 3 of 3 in the change (Frenkel §2.1 pp. 875-03–04, §2.4 p. 875-08, §3.4 p. 875-13, in arXiv:math/0007054v4, whose pages carry those printed numbers). The README flags no locator as unverified; the eight seeded targets lie in untouched text the change does not affect.
- Library declarations opened at the pin: `VertexOperator.nthProduct` and `ncoeff_nthProduct_apply_eq_finsum` (`TauCeti/Algebra/Vertex/NthProduct.lean`), `iterate_derivative_eq_factorial_smul_hasseDeriv` (`TauCeti/Algebra/Vertex/HasseDeriv.lean`), `comp_ncoeff_nthProduct`; two names absent at the pin (C01).
- External source files opened at `72b113f`: the forwarding file, `FieldProductIterate`, `LocalSystemBare`, `LocalSystem`, `FieldOps`, `FieldCombinatorics`, `Modules/Modules/WeakModule`, and the imports of all 19 modules.
- Cross-roadmap citations resolved: none in the changed section (it cites no other roadmap), so no citation table is due.
- Record comparison: 11 layers at the merge base, none removed, retitled or added; no heading or Lean declaration removed; 105 insertions, 0 deletions, README only; no file changed outside the folder.
- Dependency check: `depcheck: 62 roadmaps, 222 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 1871f3adfe78`.
- Elaboration of `Suggested.lean`: no message; the file is unchanged and declares nothing, so no signature comparison or one-tactic probe applied. `metadata.toml` has `core = true`.
- Pull request text: title and description read against the head; "Existing mathematical target sections and Suggested.lean are unchanged" and "Add a focused thin-adapter charter to the existing maintained-source appendix" hold; nothing removed is left unstated.

Overlap check: read TensorGroupActionsAndEquivariantization, AffineLieAlgebraTensorCategories, FiniteTypeAVOARealization, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; nothing shared (no other roadmap, open or on main, names the adapter, the two endpoints or the coefficient dictionary). The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 6 passages compared with 3 sources (Frenkel's exposé at three places, and the docstrings of the Lean_VOA endpoint, of its weak-module record and of Tau Ceti's regularity predicate), none shared beyond a formula; largest share of the change's locators Frenkel875, 3 of 3; contents not compared (no layer added, removed or reordered).

Research link: the roadmap plans Zhu's modularity of characters, the Huang–Lepowsky–Zhang logarithmic tensor category theory and Huang's rigidity and modular tensor category theorem for rational C₂-cofinite vertex operator algebras; this change concerns porting the field calculus (Layers 0–1) they rest on. Rests on the README's statement of purpose and its sources Hua95, Hua95TensorIV.

Scope: mainstream mathematics — the change adds no target; its one new source is Frenkel, Séminaire Bourbaki exposé 875 (1999–2000), read on arXiv with the seminar's heading. Headline sources as before: Huang, Commun. Contemp. Math. 10 (2008); Zhu, J. Amer. Math. Soc. 9 (1996), venues verified earlier in publisher records.

## Not verifiable

- The description's reports of its own validation runs (the upstream section and fingerprint checkers under Python 3.9): not reproducible from the pull request; the same two checks, run for this review, report no problem.

## Source issues

- none

## For the human reviewers

- Licence: the new subsection directs porting proof blocks from `jcguu95/Lean_VOA` (Apache-2.0 per the README; a fork of Popov–Rastelli's repository owned by the pull request's author) into Tau Ceti; whether that fits the project's licence is yours to read.
- The new subsection ends with a contributor credit in the README that carries a personal e-mail address and names two AI tools (README lines 3486–3488); whether the README is the place for it is yours to decide.
