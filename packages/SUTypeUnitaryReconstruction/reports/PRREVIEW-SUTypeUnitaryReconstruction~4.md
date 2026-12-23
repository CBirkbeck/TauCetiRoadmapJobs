# Review of SUTypeUnitaryReconstruction (pull request #6723 at fcf7469)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the step that 1.1 adds to show a unit-circle parameter is a root of unity rests on a bound for *-representations of the Hecke tower that TypeAHeckeAlgebras §3.7, the section cited for it, does not state; §3.7 as it stands gives the same conclusion in 1.2 from the trace, so moving two sentences repairs it. The previous finding (the deprecated import) is repaired, and so are all seven earlier corrections but the one this finding continues; no statement of the README or of `Suggested.lean` was found false, and the README's new reading of the twist exponent printed in Jordans' Theorems 6.7 and 7.7 is right. There are three small corrections and one format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## R01 (P2) — 1.1 proves that a unit-circle parameter is a root of unity from a bound on *-representations of the tower that TypeAHeckeAlgebras §3.7 does not state

An implementer of 1.1 cannot finish it from its Needs line. The passage (lines 154–160) reads "Wenzl's bound on the length of the tower of such representations at unit-circle parameters that are not roots of unity (TypeAHeckeAlgebras §3.7) excludes this". That bound is Wenzl's Proposition 2.9 as Jordans uses it in Lemma 5.7: at `Q = e^(2πiβ)`, not a root of unity, a *-representation of `H_n(Q)` for large n is a direct sum of the two scalar ones. TypeAHeckeAlgebras §3.7 states something else: for `|q| = 1`, `Q ≠ ±1`, the Ocneanu trace with parameter z is positive exactly when η is 0 or 1, or `Q = e^(±2πi/l)` and `η = a_k(Q)`; its last bullet says the other unit-circle parameters "carry only the two scalar Markov states". Every clause there is about a positive Markov trace; Proposition 2.9 appears only as the source of that classification, and no other section of TypeAHeckeAlgebras states a result on *-representations without a trace. In 1.1 there is no trace yet: it is built in 1.2 from θ, and 1.2 needs 1.1.

The smallest repair uses §3.7 as it is and needs no new target. Delete the root-of-unity sentence from 1.1 (keep the provisional range and the *-representation θ with the regime's involution) and drop §3.7 from its Needs line. In 1.2, after the pulled-back trace is shown to be a positive Markov trace for the unit-circle involution, say: `tr(a₁)` is neither 0 nor 1, because the categorical trace is faithful and a is neither 0 nor the identity, so by TypeAHeckeAlgebras §3.7 a unit-circle parameter is `Q = e^(±2πi/l)` with Wenzl parameter `a_(−k)(Q)`, 2 ≤ k ≤ l − 2; then continue with the existing sentence on the quotients. The words "a root of unity by 1.1" in 1.2 go. The alternative is to state the bound on *-representations as a section (at the end of Layer 3 of TypeAHeckeAlgebras, or here) and cite that.

## C01 — The open endpoint `α < 2π/3` in 1.1 needs γ ≠ 1, which the cited proof does not give

1.1 states γ∈(0,1] and then `Q = e^(iα)` with `0<α<2π/3` (lines 146–148). At γ = 1 the parameter is `e^(2πi/3)`, so the stated range asserts γ ≠ 1. Jordans' Lemma 5.5 states the open interval, but its proof writes γ with α in the half-closed interval `(0, 2π/3]`. The claim is true and short: γ = 1 forces `a⊗id = id⊗a` on X³, hence `a⊗a = a⊗id_(X²)` on X⁴, whose ranges are `X_(1²)⊗X_(1²)` and `X_(1²)⊗X²`; these differ by the nonzero object `X_(1²)⊗X_(2)`. Either add "γ<1" with this reason, or write the range as `0<α≤2π/3` (1.2 removes the unit-circle case in any event).

## C02 — The docstring calls all three theorems consequences of the quadratic relation; the third holds by unfolding the two definitions

`jordansGenerator_eq_sub_smul_exteriorProjection` closes by `simp [exteriorProjection, jordansGenerator, h]` on a probe copy, with no use of `TauCeti.TypeAHeckeAlgebra.T_mul_self`; the other two do not close that way. It is kept as a sanity check, which is fine; the module docstring (lines 13–14) would be accurate if it said that the first two follow from the quadratic relation and the third from the definitions when `1 + μ² ≠ 0`.

## C03 — `metadata.toml` lacks `core = true`

The roadmap classifies C*-tensor categories (operator algebras and tensor categories: analysis and algebra), and its suppliers CategoricalOperatorAlgebras and QuantumGroups, with the same topic `math.OA`, carry the key. Without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## N01 — Chari–Pressley is cited in 0.2 without an entry under References

The Sources paragraph of 0.2 (lines 134–136) names "Chari–Pressley §10.1"; the reference list has no such entry. Add it (V. Chari and A. Pressley, *A Guide to Quantum Groups*, Cambridge University Press, 1994), or say "as cited at the opening of [J] §4".

## Verified sound

Earlier findings, at this head:

- R01 (deprecated import): repaired. Line 1 is `import Mathlib.Basic.Complex.Basic`; the file elaborates with the three `sorry` warnings alone.
- C01 (theorems ask nothing): repaired. The docstrings mark them as sanity checks and cite `TauCeti.TypeAHeckeAlgebra.T_mul_self`, `TauCeti.InfiniteTypeAHeckeAlgebra.isIdempotentElem_wenzlProjection` and `…smul_T_eq_smul_one_sub_wenzlProjection_sub`, all present at the pin; the contract "From TypeAHeckeAlgebras" cites them too.
- C02 (unused hypothesis): repaired. `exteriorProjection_idempotent` has no hypothesis; the inversion formula, which needs `1 + μ² ≠ 0`, is a separate statement.
- C03 (docstring on missing carriers): repaired. "What the classification (§2.2), braiding (§3.1) and recognition (§3.2) theorems lack at the pins is narrower: the based fusion semiring of SU(d) …"; Conventions and the contract name the pinned classes.
- C04 (model of SU(d)-type): repaired. 0.2: "Prove that for every μ∈(0,1] this model, with V as fundamental object, is of SU(d)-type in the sense of 0.1"; 2.1 adds the twists.
- C05 (parameter excluded before the trace exists): partly. 1.1 now builds θ at the provisional parameter with the involution of the regime and 1.2 proves Q∈(0,1]; the root-of-unity step added to 1.1 is R01.
- C06 (numbered locators): repaired; all 44 numbered statements of the arXiv v2 TeX were listed in order and each number the README cites names the statement it is cited for.
- C07 ("source receipt"): repaired; the clause is gone.
- N01–N04: repaired (no process text; namespace `TauCetiRoadmap.SUTypeUnitaryReconstruction`; the README names `jordansGenerator` and `exteriorProjection`; Mathlib names on the Needs lines; the associator direction and the exponent remark are in 2.1 and 2.2).
- The earlier report's source issue on Theorems 6.7 and 7.7 was wrong: the TeX of arXiv v2 has the exponent `\overline{\omega_C}` in both, and a plain-text extraction drops the bar. The README's sentence "it agrees with the ω̄=ω⁻¹ printed in [J] Theorems 6.7 and 7.7, whereas [J] Theorem 7.11 prints ω" is correct.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: g=μT, a=(Q−g)/(1+Q) | general μ; unit-circle μ | g²=(Q−1)g+Q; a=1 on g=−1, 0 on g=Q; unit circle: g*=Q⁻¹(g−Q+1), a*=(1−Q⁻¹g)/(1+Q⁻¹)=a | holds | none |
| 0.1 grading, Hom vanishing | m≢n mod d | Jor14 Lemma 2.13: no common simple unless \|λ\|≡n; Definition 2.9 is the SU(d)-type definition | agrees | none |
| 0.2 operator g | d=2, μ=1/2 | block [[−3/4,1/2],[1/2,0]]: trace −3/4, det −1/4, eigenvalues 1/4, −1; matches Jor14 Notation 4.1 case by case | holds | none |
| 0.2 S, s | d=2, μ=1/2 | S=e₂⊗e₁−2e₁⊗e₂; S†S=5=[2]_(1/Q)!; gS=−S; [2]_Q!=5/4≠5 | holds | none |
| 0.2 model is of SU(d)-type | μ=1; μ<1 | Jor14 opening of §4 asserts it via Chari–Pressley §10.1; README makes it a target through GenericQuantumGroupTensorCategories §0.2 and 0.1 | stated | N01 |
| 1.1 three-strand relation, γ range | real Q; Q=e^(iα); γ=1 | γ=Q/(1+Q)²≤1/4 for Q>0; =1/(4cos²(α/2))∈(1/4,1) for 0<α<2π/3; γ=1 ⇔ α=2π/3, excluded by a⊗a≠a⊗id | holds | C01 |
| 1.1 unit-circle ⇒ root of unity | supplier §3.7 read | §3.7: positive Ocneanu trace iff η∈{0,1} or Q=e^(±2πi/l), η=a_k; no statement on *-representations without a trace | route unsupported | R01 |
| 1.2 tr(g₁)=Q^d/[d]_Q | general d; d=2 | tr(a)=(Q[d]−Q^d)/((1+Q)[d])=Q[d−1]/((1+Q)[d])=a_(−d)(Q); d=2: Q/(1+Q)²; tr(T₁)=μ^d/(μ^(d−1)+…+μ^(1−d))=q^N/[N] of supplier §2.4 | agrees | none |
| 1.2 kernel for n>d | supplier §3.6 | η_W=a_(−d): at most d rows in Wenzl's convention; Jor14 Remark 5.11: ideal of B_(d+1) | agrees | none |
| 2.1 τ_J(C^ζ)=ζ⁻¹τ_J(C) | reassociation X⊗X^d→X^d⊗X | only α⁻¹ at (1,d−1,1) contributes: ζ^(−carry_d(1,d−1))=ζ⁻¹; Jor14 Prop. 6.4 gives ρ⁻¹μ^(d+1)ω | holds | none |
| 2.1 φ_ζ | NY13 §4.2 | same generator ζ^(ω_n(a,b)c) with ω_n the carry; Proposition A.3 gives H³(ℤ/n,𝕋)≅ℤ/n | agrees | none |
| 2.2 C≃Rep(SU_μ(d))^(ω⁻¹) | ζ=ω⁻¹; C^ω | τ_J(Rep^(ω⁻¹))=ωμ^(d+1); C^ω has phase ω⁻¹ω=1; TeX of Theorems 6.7, 7.7: exponent ω̄ | holds, as printed | none |
| 3.1 braiding iff ω²=1 | ω=±1; μ<1 | δ^d=(ωμ^(d+1))⁻¹ (Jor14 Notation 6.5); adjoint of (6.9) has ω̄, equal to ω iff ω=±1; eigenvalues δQ, −δ of unequal modulus; NY13 Remark 4.4 iff | holds | none |
| 3.2 six relations | d=2, ω=1, model; general ω in Rep^(ω⁻¹) | (s†⊗1)(1⊗s)e₁=−(2/5)e₁=(−μ)⁻¹/[2]_(1/Q); both (7.5) and (7.6) pick up ζ⁻¹=ω; F(S)=√5·ν keeps S†S=5 | holds; 7.11's printed ^ω and [d]_q! corrected rightly | none |
| 4.1 ζ=∏tᵢ^(−i) | t=(ζ⁻¹,1,…,1) | NY13 Proposition 4.1: Θ(τ)=∏τᵢ^(−i); first coordinate gives every ζ | holds | none |
| Worked controls 1–2 | d=2, μ=1/2 | a=(4/5)[[1,−1/2],[−1/2,1/4]]=[[4/5,−2/5],[−2/5,1/5]], a²=a; μ³=1/8 | holds | none |
| Worked control 5 | μ<1 | μ^(d−1)+…+μ^(1−d)>d by pairing x+x⁻¹>2 | holds | none |
| `jordansGenerator_quadratic` | general μ | (g+1)(g−Q)=g²−(Q−1)g−Q=0; `simp` with the definition does not close it | true | none |
| `exteriorProjection_idempotent` | μ=i | (1+μ²)⁻¹=0 in Lean, a=0, 0·0=0; otherwise a²=a from the quadratic | true | none |
| `jordansGenerator_eq_sub_smul_exteriorProjection` | μ=i; 1+μ²≠0 | μ=i: right side −1, left iT; with h: closes by `simp` on the definitions | true | C02 |

Supplier citations of the sections (the roadmap is new; every section is in the change):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.1, 0.2, 2.1, 2.2, 3.2 | CategoricalOperatorAlgebras §§CA1a, CA2a | yes, on main | yes: dagger C*-categories, sums, unitary splittings (CA1a); monoidal dagger structure, unitary functors, standard conjugates and traces (CA2a) | pinned classes exist |
| 1.1, 1.2 | CategoricalOperatorAlgebras §CA2a | yes | yes: standard solutions, End(X^n) as *-algebras, the standard trace | |
| 0.1 | SchurWeyl §§8.1–8.3 | yes (RepresentationTheory/SchurWeyl) | yes: simultaneous decomposition, Schur-functor comparisons | |
| 0.1 | GenericQuantumGroupTensorCategories §0.2 | yes | yes: highest weights, characters, tensor multiplicity spaces | used for the labels at μ<1 |
| 0.2 | GenericQuantumGroupTensorCategories §§0.1–0.2 | yes | yes: generic type-1 models and their transport | |
| 3.1 | GenericQuantumGroupTensorCategories §1.1 | yes | yes: the locally finite R action | |
| 0.2, 1.2, 2.1 | TypeAHeckeAlgebras §§1.1–1.3 | yes | yes: carrier, split semisimplicity, branching | |
| 1.1, 3.2 | TypeAHeckeAlgebras §1.1 | yes | yes: carrier, relations, universal property | |
| 0.2, 1.2 | TypeAHeckeAlgebras §2.4 | yes | yes: Jimbo weighted trace, z=q^N/[N] | |
| 1.2, 3.2 | TypeAHeckeAlgebras §§2.1–2.2 | yes | yes: Ocneanu trace, finite radicals | |
| 2.1 | TypeAHeckeAlgebras §2.2 | yes | yes: finite trace radicals | |
| 1.1, 1.2 | TypeAHeckeAlgebras §3.1 | yes | yes: the two involutions, Tᵢ*=Tᵢ and Tᵢ*=Tᵢ⁻¹ | |
| 1.1 | TypeAHeckeAlgebras §3.7 | yes | no: it classifies positive Markov traces, not *-representations of the tower | R01 |
| 1.2 | TypeAHeckeAlgebras §§3.6–3.7 | yes | yes: positive Markov traces at real and unit-circle parameters, row support, alcove quotients | |
| 0.2 | QuantumGroups §§2.1–2.2, 3.1–3.3, 4.1–4.2 | yes | yes: unitary corepresentations, Hopf *-core, duals, compact type, completions | |
| 4.1 | QuantumGroups §§4.1–4.2, 6.1–6.3 | yes | yes: reconstruction from a fiber functor, uniqueness | |

Dependency check: `depcheck: 91 roadmaps, 373 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Sign check of the Needs lines: 0 problems. All suppliers are on main.

Overlap check: read SLTypeTensorReconstruction, TypeAFusionReconstruction, TypeAHeckeAlgebras, QuantumGroups; nothing shared. SLTypeTensorReconstruction (open) cites this roadmap's §§0.2, 2.1, 2.2, 3.1, 4.1 as supplier and says its cocycle is the one 2.1 states: owner of the C*-case and of φ_ζ is this roadmap. TypeAFusionReconstruction (open) owns the truncated rings only. QuantumGroups has the compact real form in rank one only (its §8.6), as 0.2 says.

Downstream use: classification (2.2; Summary), 8 clauses: C*-tensor category → CategoricalOperatorAlgebras §§CA1a, CA2a, pinned `TauCeti.CStarCategory`, `TauCeti.DaggerMonoidalCategory`; rigid with standard solutions → §CA2a; based semiring and marking → 0.1; μ → 1.1 and 1.2 (through R01's step); ω → 2.1; Rep(SU_μ(d)) of SU(d)-type → 0.2; twist → 2.1; unitary monoidal equivalence → 2.2.
Downstream use: braiding criterion (3.1), 4 clauses: SU(d)-type category → 0.1; ω → 2.1; braiding → Mathlib `BraidedCategory`; necessity → 2.2 and NY13 Remark 4.4.
Downstream use: recognition (3.2), 5 clauses: ambient category → §§CA1a, CA2a; six relations → 1.1, 2.1, TypeAHeckeAlgebras §§1.1, 2.1–2.2; generated subcategory → 3.2 itself; functor from the twisted model → 0.2, 2.1, 2.2; uniqueness → §CA2a. Not written in Lean: the twisted model and the SU(d) semiring are absent at the pins, as the module docstring says.

- Source locators checked against the text: 34 (Jor14, arXiv v2 TeX and PDF text: 26; NY13, arXiv v2: 8).
- Library declarations opened at the pin: 12 (`TauCeti.TypeAHeckeAlgebra.T_mul_self`, `TauCeti.InfiniteTypeAHeckeAlgebra.isIdempotentElem_wenzlProjection`, `…smul_T_eq_smul_one_sub_wenzlProjection_sub`, `TauCeti.CStarCategory`, `TauCeti.DaggerCategory`, `TauCeti.IsUnitary`, `TauCeti.HasUnitarySplittings`, `TauCeti.DaggerMonoidalCategory`, `CategoryTheory.Functor.IsUnitaryMonoidal`, `TauCeti.DaggerTensorFunctor`, `TauCeti.SplitK0`, `TauCeti.KnotTheory.jimboGenerator`); Mathlib `groupCohomology.inhomogeneousCochains` and the module `Mathlib.Basic.Complex.Basic` exist.
- Cross-roadmap citations resolved: 16 rows above, 5 roadmaps, all on main.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else. `#check` of the three theorems compared with the README and docstrings: no binder lost.
- One-tactic probe: `simp` with the definitions closes the third theorem only (C02).
- Automatic checks: all passed at this head; no change outside the folder.
- Pull request text: "nine numbered sections", "three admitted sanity checks", the import line and the untouched generated files agree with the head.
- Filed text: none found.

Source independence: 14 passages compared with 2 sources, none shared; largest share Jor14, which carries the locators of 8 of the 9 Sources paragraphs; contents compared with Jor14 §§1–7: independent (its §3 is absent, its §§2, 6 and 7 are each divided among two or three sections, and the order 1.1→1.2→2.1→2.2→3.1, 3.2 is the one the Needs lines force).
Research link: Layers 1–3 are the C*-form of the Kazhdan–Wenzl classification and the embedding theorem of Jordans (2014); Layer 4 is the twisted SU_q(n) of Neshveyev–Yamashita (2015); Etingof–Gelaki–Nikshych–Ostrik (2015), §8.27.5, records the classification. Rests on the sources read.
Scope: mainstream mathematics — Jordans, Internat. J. Math. 25 (2014) no. 9, 1450081; Neshveyev–Yamashita, J. Math. Soc. Japan 67 (2015) 637–662; Etingof et al., Tensor Categories, AMS 2015, §8.27.5. Venues read from the arXiv records' journal references and the book; the pull request's author is no author of a cited source; lowest rung is the library's Hecke algebra and C*-category classes.

## Filed text

Filed text: none found.

## Not verifiable

- [KW] Kazhdan–Wenzl (1993): not read; Theorem 4.1 and Propositions 4.2 and 5.2 were checked only as Jordans restates them, which is how the README consumes them.
- Wenzl, Invent. Math. 92 (1988), Proposition 2.9: not read; taken as Jordans' Lemma 5.7 and TypeAHeckeAlgebras §3.7 describe it.
- [FH] §15 and Chari–Pressley §10.1: not opened.
- The published version of [J]: not read; numbering and formulas were checked on arXiv v2, the version the README says it cites.
- LeanSearch near-matches for the five declarations: the service returned an error; the library was searched by object instead.

## Source issues

- **Misprint** in Jor14 at Definition 2.8, p. 4: the source says the sum of two classes is the class of the second object added to itself; it should be the class of U⊕V; affects nothing.
- **Misprint** in Jor14 at §4, the computation after (4.2), p. 11: the source says the norm of S equals [d]_(1/q)!; it should be the square of the norm, as the line before it computes; affects nothing.
- **Gap** in Jor14 at Lemma 5.5, p. 17: the source says the unit-circle parameter has angle strictly below 2π/3; its proof gives the half-closed interval including 2π/3, so γ≠1 is not shown; it should exclude γ=1 or close the interval; affects nothing.
- **Misprint** in Jor14 at Lemma 7.4, p. 23: the source says the tensor power X^⊗n is contained in the exterior simple X_{1^n}; it should be X_{1^n} ⊂ X^⊗n; affects nothing.
- **Gap** in Jor14 at Lemma 7.4, proof, p. 23: the source says the product of the two adjacent projections p_n⊗ι and ι⊗p_n is the projection p_(n+1); it should be the projection onto the intersection of their ranges, since the product is not idempotent already for q=1, n=2; affects the proof.
- **Error** in Jor14 at Remark 7.10 and Theorem 7.11, p. 25: the source says the category with determinant phase ω is the twist by ω; it should be the twist by the conjugate of ω, as Theorems 6.7 and 7.7 print and Proposition 6.4 forces; affects a stated result.
- **Error** in Jor14 at Theorem 7.11, p. 25: the source says the functor sends S to the square root of [d]_q! times ν; it should be the square root of [d]_(1/q)!, since S*S=[d]_(1/q)! by (4.4) and ν*ν=1; affects a stated result.

## For the human reviewers

- none
