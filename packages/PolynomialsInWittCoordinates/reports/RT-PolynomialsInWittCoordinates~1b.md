<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39199#issuecomment-7862294816 -->
Red team round 1 pass b (claude) of ca7a1b9

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Published mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). Maintainers' decision 1 covers what it carries: 1.6, 1.8, 4.4, 4.6, 5.4. Headlines 2.2 (rings with p·1 = 0), 3.1 (every ℤ(p)-algebra) and 5.2–5.3 (finite fields) exceed its hypotheses, with no refereed source cited; none searched for. Field: algebra. Personal: no author name matches. Fit: directly on Tau Ceti's Witt-group Hopf algebra.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 17 passages compared with 1 source (the README's prose and the docstrings against the Lean statements of AAC26), none shared in wording; largest share AAC26, 57 of 57 locators (AH 25, WCP 18, WGR 7, DIE 6, other 1); contents compared with AAC26's four directories: independent (Layers 2, 4 and 5 each draw on three directories; no layer maps to one). DIE/GrpOver.lean could not be read.

**Research link:** the layers are the Witt-coordinate polynomial calculus (coefficient operators, Artin–Hasse factorisation, lift and duality data) that the Alpöge–Anonymous–Claude Lean development (2026), project 11, uses for its abc, Roth and subspace arguments; rests on the AAC26 files read (ExplicitBoundsAssembly/HradNotLt.lean evaluates the weight-one embedding at integer points) and the README's consumers.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean development, and three headlines are stated beyond the hypotheses it carries, with no refereed source. No finding (P1 or P2): every statement, Check and worked example was recomputed and agrees; the one supplier citation holds; every library name looked up is at the pins; the Lean signatures match the README. Three format notes, none blocking. One of the 28 cited source files could not be read in this pass (see `## Not verifiable`).

## Findings

None.

## Small corrections

None.

## Format notes

## N01 — The first Check of 4.3 justifies "group-like" by 4.4, which is proved from 4.3

In the first Check of 4.3 (line 421) the polynomial χ_2(X, ν) is called group-like "by 4.4", while 4.4 lists 4.3 among its needs, so a reader following the pointers goes round a loop. The fact used is the one 4.4 itself derives from 3.2 (the residue-sequence identity applied over A[X, Y]); would "group-like by 3.2 applied over A[X, Y]" serve, with 3.2 marked as used by the Check only?

## N02 — `exists_isLiftDatum` puts E in the universe of K

In `Suggested.lean`, `exists_isLiftDatum` has `(K : Type u)` and `(E : Type u)`, while 4.6 speaks of every K-algebra E. The statement is true for E in any universe, by the one-test-ring bullet of 3.2 that the Conventions already invoke; `(E : Type*)` would state it at the README's generality. Universe levels only.

## N03 — The manifest's count of source files is one too many

The `version_note` of AAC26 in `sources.toml` says the fetched file plus "the other 28 cited files"; the README cites 28 distinct files in all (WCP 3, WGR 2, AH 18, DIE 4, ExplicitBoundsAssembly 1), so "the other 27".

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 (*Needs*, route step 1) | PadicDifferentialEquationsAndRigidCohomology §RD.1.63 | yes, on main: `### RD.1.63 Artin–Hasse integrality` | yes: E_p and its inverse lie in ℤ_p[[X]], for every prime p, constant coefficient 1 | 3.1(i) uses exactly this; p = 2 is covered |
| Layer 3 Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.1.63 | yes | yes | same edge |
| Scope and ownership; Exact supplier contracts | PadicDifferentialEquationsAndRigidCohomology §RD.1.63 | yes | yes | same edge; the contract's wording agrees with the section |

DiophantineApproximationAndTranscendence, QWittVectors, FiniteFlatGroupsAndIntegralPadicHodgeTheory and ReductiveGroups are named only as neighbours ("compares with and does not build on"); all four are on main, none is a supplier, and none is on the list of roadmaps never to cite.

Dependency check (the command of the brief, run on the package README):

```
depcheck: 48 roadmaps, 161 edges, 0 problem(s)
```

No UPWARD or CYCLE line. PadicDifferentialEquationsAndRigidCohomology stands immediately before PolynomialsInWittCoordinates in `merge-order/ORDER.txt`.

Internal build order: every `*Needs:*` line was compared with its statement, route and Checks (29 sections). No target needs a later one; the only forward pointers are the sentence of 2.2 naming 4.3(c′) (a pointer, not a use) and N01.

## The adversarial pass

`Suggested.lean` declarations (38: 27 definitions, 11 theorems), with context. Section variables: `(p : ℕ) [Fact p.Prime] {ι : Type*}`; no other `variable`, no `include`. Every hypothesis a theorem needs is in its own signature (compared with the elaborated types supplied for this pass; I ran no Lean). Four definitions (`wittPoint`, `truncArtinHasse`, `familyValue`, `lowWeightAnn`) do not carry `[Fact p.Prime]`: their bodies do not need primality (`WittVector.mk`, coefficients, `restrictSupport`), so nothing is lost.

| declaration | README | instances tried and values | result |
|---|---|---|---|
| `Coord`, `wittPoint` | Conventions, 1.2 | ι a point, dep = 2: Coord = {(·,0),(·,1)}; `wittPoint X` = (X_0, X_1, 0, …) | matches Γ(dep), generic point |
| `wittComul` | 1.3 | depth 2, p = 2 over ℤ: X_1 ↦ C(X_1) + Y_1 − C(X_0)·Y_0 | = Δ(X_1) = X_1 + Y_1 − X_0Y_0, X in coefficients |
| `coeffOp` | 1.4 | same: D_(ε_0)(X_1) = −X_0, D_(ε_1)(X_1) = 1, D_(2ε_0)(X_1) = 0 | matches Check of 1.4 |
| `wittTranslate` | 1.4 | y = ⟨1⟩ = (1, 0): X_1 ↦ X_1 − X_0 over ℤ, X_1 + X_0 over 𝔽_2 | = P(y ⊕ X) |
| `digitDegree`, `revDigitDegree`, `coordWeight`, `revCoordWeight`, `coordHeight` | 1.2 | p = 3, depth 2, X_0²X_1: 5, 7, 5/3, 7/3, 1/3 | the witness of the Conventions |
| `lowWeight`, `vanishingSubspace` | 1.2, 1.4 | p = 2, depth 2, N = 2: basis 1, X_0, X_0², X_0³, X_1, X_0X_1; depth 1, ω = −1, θ = −1/2: constants | match Checks of 1.2 and 1.9 |
| `isWeightedHomogeneous_wittStructureInt` | 1.1 | Φ = X_0X_1, p = 2, n = 1: three monomials of weight 4 = 2·2; Φ = 1 (m = 0): constants 1, 0, 0, …, weight 0; Φ = 0: empty support | true |
| `digitDegree_add_of_mem_support` | 1.6 | D_(ε_0)(X_1) = −X_0: 1 + 1 = 2; D_(ε_0)(X_0X_1) = X_1 + X_0² over 𝔽_2: 2 + 1 = 3 for both monomials; zero ring: empty support | true |
| `exists_coeffOp_comp` | 1.8 | I = J = ε_0, depth 2, p = 2: n_(2ε_0) = 2, n_(ε_1) = −1, both of digit degree 2; on X_1 both sides −1, on X_0² both sides 2; n L is the coefficient of X^I·Y^J in (X ⊕ Y)^L as typed (`coeffOp J (X^L)` then `coeff I`) | true; support finite also for infinite ι |
| `coeffOp_single_pow`, `coeffOp_single_pow_eq_zero` | 2.2 | p = 2 over 𝔽_2: ∇_0²(X_1) = ∇_0(X_0) = 1, ∇_0²(X_0) = 0, ∇_1² = ∂_1² = 0; p = 3: ∇_0³(X_1) = −2 = 1; over ℚ: ∇_0²(X_0²) = 2 ≠ 0 (hypothesis needed) | true |
| `artinHasseSeries` | 3.1 | recursion m·b_m = Σ b_(m−p^j): p = 2 gives 1, 1, 1, 2/3, 2/3, 7/15; p = 3 gives 1, 1, 1/2, 1/2; `f.subst a` is f(a) at the pin (`(exp A).subst (log A) = 1 + X` in `Mathlib/RingTheory/PowerSeries/Log.lean`) | = exp(Σ X^(p^j)/p^j) |
| `ratImage`, `artinHasse` | 3.1 | coefficient m uses factors k ≤ m, and p^(m+1) > m; p = 2: AH((2, −1, …)) ≡ (1 + 2t + 4t²)(1 − t²) ≡ 1 + 2t + 3t² | = E_2(t)² mod t³ |
| `artinHasse_add` | 3.1(ii) | the value above, [1] ⊕ [1]; t∂_t log of the k-th factor sums to Σ w_m(ξ)·t^(p^m); zero ring trivial | true |
| `truncArtinHasse`, `IsArtinHasseResidueSeq` | 3.2 | p = 2, c = 1, 1, 1, 0: χ_2 = 1 + ξ_0ν + (ξ_0² + ξ_1)ν² + ξ_0ξ_1ν³ mod ν⁴, multiplicative in degrees 1 to 3; c = 1, 1, 0, 0 fails in degree 3 by ξ_0²η_0 + ξ_0η_0²; c = 1, 1, 0, 1 (c′ of 3.3) passes | predicate separates right from wrong |
| `isArtinHasseResidueSeq_residues` | 3.2(a) | residues p = 2: 1, 1, 1, 0, 0, 1; p = 3: 1, 1, 2, 2; c_0 = c_1 = 1 as `ZMod.val` | true |
| `pointElement` | 3.4 | depth 2, p = 2, char 2: ⟨2⟩ = (0, 1), e_c(2) = (1 + X_0² + X_0⁴)(1 + X_1² + X_1⁴) | matches Check |
| `IsGroupLikePoly`, `gradingPiece` | 4.1, 4.3 | depth 1: 1 + νX is group-like iff ν² = 0; `C T * map C T` is T(X)·T(Y) in the two-level ring | matches |
| `familyValue`, `IsGroupLikeFamily`, `familySpan` | 4.1 | K = 𝔽_p, t = (1, e, −e at p): val ≡ 1, group-like family, but 1 + eX − eX^p is not group-like (defect e²(X − X^p)(Y − Y^p)) | matches the Check of 4.2 |
| `depPlus`, `IsLiftDatum` | 4.5 | all depths 0: every clause holds with ϱ the structure map; depth 1, s₀ = 0: (0, t, e_c, ϱ, ν) with ν = t_1, J = 1, f = Σ_(i<p) X^i/i!; the four conjuncts agree clause by clause with 4.5 | matches |
| `exists_eq_prod_truncArtinHasse` | 4.4 | M = 0 (T = 1); dep l = 0 (factor 1, ν = 0); p = 2, depth 2, T_2 on P_<2: ν_0 = ∇_0, ν_1 = D_(2ε_0) − c_2∇_0², coefficient of X_0X_1 is ν_0³ = D_(ε_0+ε_1) | true on these |
| `exists_isLiftDatum` | 4.6 | depth 1, every s₀: ν = n_(s₀), ϱ(X) = ν, J = ∏_(i<s₀) exp_(<p)(−z·n_i) of digit degree ≤ p^(s₀) − 1 ≤ 2p^(s₀), val_t(⟨z⟩)·J = ϱ(e_c(z)) exactly; hypotheses identical to the source theorem | true on these; see Not verifiable |
| `lowWeightAnn`, `IsCoordinateDualityDatum` | 5.1 | N ≤ 0: every field holds trivially; T = ∅, θ ≥ 0: both sides of clause 3 are the whole dual; θ < 0: both 0 | consistent |
| `exists_dualityMap` | 5.2 | Q = true and Q = false; depth 1: π(X^a) = a!·(coefficient at a); p = 2, depth 2, N = 2: g(e_c(2)) = 1 + ∂_1 = τ_⟨2⟩ on P_<2 | true on these |
| `exists_isCoordinateDualityDatum` | 5.3 | p = 2, depth 2, N = 2: π sends 1, X_1, X_1², X_1³, X_0, X_0X_1 to a basis of the dual (six functionals) and X_0², X_0X_1², X_1⁴ to 0 | true on this instance |

README statements, one row each (values computed in this pass; "ok" means both sides agree):

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| Conventions, Witt sign | p = 2: 1 ⊕ 1 | (2, −1) over ℤ (ghost 2² + 2·(−1) = 2), (0, 1) over 𝔽_2 | ok | none |
| 1.1 bounds for general Φ | Φ = X_0 + X_0X_1 (no constant term) | weights of the n-th polynomial lie in [p^n, 2p^n] by the induction of the route | ok | none |
| 1.1 shape of S_n | p = 2, n = 1 | ξ_1 + η_1 − ξ_0η_0; mixed monomial has indices below 1 | ok | none |
| 1.2 API | p = 2, depth 2 | ρ exchanges the two lists of six monomials; d^rev(a) = d(a^ρ) | ok | none |
| 1.3 antipode | p = 2 over ℤ and 𝔽_2 | X_1 ↦ −X_1 − X_0²; (x_0, x_1) ⊕ (x_0, x_1 + x_0²) = 0 | ok | none |
| 1.4(b) | τ_(y⊕y′) = τ_y∘τ_(y′); Δ∘D_I = (D_I ⊗ id)∘Δ | both sides are P(y′ ⊕ y ⊕ X); both are the Z^I-coefficient of P(X ⊕ Y ⊕ Z) | ok | none |
| 1.4 integer points | ⟨3⟩ over ℤ | (3, −3), ghost 9 − 6 = 3 | ok | none |
| 1.5(c) | P = X_0X_1, y = ⟨1⟩ over 𝔽_2 | τ(P) = X_0X_1 + X_0² + X_1 + X_0; values of D_a(P) at ⟨1⟩: 0, 1, 1, 1, 1 | ok | none |
| 1.5 weighted index | `MvPolynomial.weightedIndex` at the pin | infimum of Σ d_j/r_j over nonvanishing Hasse jets, ⊤ at 0; with r = 1 it exceeds θ iff all jets of order ≤ θ vanish | ok | none |
| 1.6(d) | weight forms; P_<N | w_1 of a monomial of D_I(X^b) is w_1(b) − w_1(I) | ok | none |
| 1.7(e) | ω = −1; ⟨3⟩ over 𝔽_2 | X ↦ X + y gains weight 0 > −1; τ_⟨3⟩(X_1) = X_1 + X_0 + 1, τ_⟨1⟩ of it is X_1 | ok | none |
| 1.8(f) | depth 1; depth 2, p = 2 | binom(i + j, i); D_(ε_0)² = 2D_(2ε_0) − D_(ε_1) | ok | none |
| 1.9(g) | k = 0 powers; ω = −1; ℚ with p = 2; ⟨5⟩ | 1 has weight 0; V = K (resp. span{1, X_0} for p = 3, depth 2); τ_⟨2⟩(X) = X + 2; ⟨4⟩ has zero truncation | ok | none |
| Layer 1 Examples | all listed values | D_(ε_0): X_0³ ↦ X_0², X_0X_1 ↦ X_1 + X_0²; D_(2ε_0): X_0³ ↦ X_0, X_0X_1 ↦ X_0 | ok | none |
| 2.1(a) | general p, depth 2 | ∇_0 = ∂_0 − X_0^(p−1)∂_1 (coefficient of Y_0 in S_1 at i = p − 1 is −binom(p, p−1)/p = −1); ∂_0 not invariant | ok | none |
| 2.2(b) route | sign | coefficient of y_1⋯y_p in (Σy_k^p − (Σy_k)^p)/p is −(p−1)! ≡ 1 | ok | none |
| 2.3(c) | ℤ, ghost polynomial; 𝔽_2 | ∇_0(X_0^p + pX_1) = 0 with X_1 to the first power; kernel 𝔽_2[X_0², X_1²] | ok | none |
| 2.4(d) | c = 0, 1/2, 1 over 𝔽_2 | (Q); (X_1, X_0); R | ok | none |
| 2.5(e) | depth 2, y = 2; depth 0 | 4 ≠ 2 over ℤ, 0 = 0 over 𝔽_2; Φ(x_l) = 0 | ok | none |
| 2.6(f) | dep′ = 1, dep = 2 | tw(X_0) = X_0^p, D_(pε_0) ↦ 1, D_(ε_0) ↦ 0; weights p^m·p^(j+1−dep) = p^(j+1−dep′) | ok | none |
| 3.1 (i) to (iv) | p = 2, 3; Teichmüller; Verschiebung; big Witt | values above; AH(Vξ, t) = AH(ξ, t^p); ∏(1 − a_d t^d)^(−1) has t∂_t log = Σ ghost_n t^n, the convention of `TauCeti.BigWitt.truncatedPowerSeriesEquiv` at the pin | ok | none |
| 3.2 API | m ≤ n truncation; p^n-th power; one test ring | factors with k ≥ m are c_0 = 1; (Σ c_i x^i)^(p^n) = c_0 = 1 | ok | none |
| 3.3(b) | p = 2 | c′ = 1, 1, 0, 1 (c′_2 = c_2 + c_1 = 0, c′_3 = c_3 + c_1² = 1); E_2(X)E_2(X²) = 1 + X + 2X² + (5/3)X³; c′_p = c_p + 1 | ok | none |
| 3.4 | depth 1; p = 2, depth 2 | truncated exponentials; value above | ok | none |
| 4.1(a) | depth 1, N = 2 | val_t(y) = 1 + y∂ = τ_y on span{1, X} | ok | none |
| 4.2(b) | K = 𝔽_p | counterexample of the Check recomputed | ok | none |
| 4.3(c), (c′) | T = χ_2(X, ν); ℚ[ν]/(ν²) | T_(ε_0) = ν, T_(ε_1) = ν^p, ν^(p²) = 0; T_(ε_1) = pν ≠ 0 = T_(ε_0)^p | ok | none |
| 4.4(d) route | induction step | linear coefficients of G and T agree (ν_l^(p^j) = T_(ε_(l,j))); U′_I = U_(pI) ∈ A_(p·d(I)) | ok | none |
| 4.6(e) route | step 3 grading; clause 2; clause 3 bound | d^rev(p^e·ε_β) = p^(dep−1−(j−e)); s with d^rev(s) = d^rev(ε_(l,j)), s ≠ ε_(l,j), lives on j′ > j, so ht(s) > j·p^(−j); Σ_(i<s₀)(p^(j+1) − 1)p^i ≤ 2p^(s₀+j) | ok | none |
| 5.2(a) route | (ii) | π(e_c(z)·b) = τ_⟨z⟩*(π(b)), and τ* of the annihilator of 𝔐 ∩ P is the annihilator of τ^(−1)(𝔐) ∩ P | ok | none |
| 5.3(b) route | clauses 1 to 4 | predicates < N, ≥ N, ≤ θ and Σ ω_l w_l/p^(dep(l)−1) ≥ γ in 5.2(i) | ok | none |
| Layer 5 Examples | g(X_0X_1) | D_(2ε_0)D_(ε_0) = D_(3ε_0) + D_(ε_0+ε_1), ∂_1∇_0 = D_(ε_0+ε_1), sum D_(3ε_0) | ok | none |

Headline theorems (README Summary): digit degrees (1.6, 1.8), p-th powers (2.2), Artin–Hasse factorisation (3.1(ii), 3.2(a), 4.4), duality (5.2, 5.3), with 1.1 and 4.6 also listed under Formal statements. All are stated in `Suggested.lean`; 5.4 is named in the module docstring as the conjunction of two stated theorems. No declaration is padding by the one-tactic probe: none follows from a library lemma or restates a definition, and every definition is used by a stated theorem.

Ownership: searched by object ("Artin–Hasse", "Witt coordinate", "digit degree", structure polynomials, lift data, the Lean names) in the roadmaps on main and at the open heads. Artin–Hasse occurs only as integrality (PadicDifferentialEquationsAndRigidCohomology §RD.1.63, cited) and in uses of it; no roadmap states the homomorphism, the operators D_I, the factorisation or the duality. The pinned Tau Ceti has the coordinate Hopf algebra of W_n, its Frobenius and its scheme (three files under `TauCeti/Algebra/AlgebraicGroup/WittGroup/`) and nothing on weighted homogeneity of structure polynomials, invariant derivations of W_n or Artin–Hasse; Mathlib has none of the targets. This roadmap is the owner.

## Verified sound

- Declarations read: 38 of 38 (27 definitions, 11 theorems); elaborated types compared with the README for all 11 theorems and the definitions they use.
- Targets read: all 29 sections (1.1 to 5.4), the Conventions, five Examples blocks, Scope and contracts; every line of both files.
- Checks tested: 64 Check bullets and five Examples blocks recomputed; none false, none vacuous (each names the wrong variant it excludes: coordinatewise addition, unnormalised weights, c = (1, 0, 0, …), c = (1, 1, 0, 0, …), ∂_0 for ∇_0, N > p, K = 𝔽_p).
- Library names: 59 cited declarations (25 Tau Ceti, 34 Mathlib) found at the pins in the files the contracts name (the generic carriers `MvPolynomial`, `MvPolynomial.aeval`, `Bialgebra`, `HopfAlgebra`, `Derivation`, `Module.End` were not looked up); hypotheses read for `rightTranslationAlgHom_apply`, `leftInvariantDerivation_apply`, `comul_leftInvariantDerivation`, `comul_iterate_leftInvariantDerivation`, `eq_leftInvariantDerivation`, `leftInvariantDerivation_apply_of_isGroupLikeElem`, `Derivation.iterate_leibniz_of_natCast_eq_zero`, `Derivation.pPow` (needs `ExpChar`), `TauCeti.WittGroup.iterateFrobenius` (needs `CharP`, as the README says), `MvPolynomial.weightedIndex`, `TauCeti.BigWitt.truncatedPowerSeriesEquiv`, `PowerSeries.subst`, `PowerSeries.expand`, `PowerSeries.rescale`.
- Sibling citations checked: 1 supplier section (three places), exists and states what is used; 4 neighbours exist on main.
- Locators verified: 27 of 28 cited AAC26 files opened at the manifest's commit; the statements behind 1.2, 1.4 to 1.9, 2.1 to 2.4, 3.1, 3.2, 3.4, 4.1 to 4.6 and 5.1 to 5.4 are in the files named. In particular: the residue predicate (AAC26, AH/WittVectorRangeCoeffToZModData.lean, line 21), lift data and duality data (WGR/AffineHeight.lean, lines 49 and 60), the factorisation (AH/DepExpand.lean, line 207), existence of lift data (AH/ExistsLift.lean, line 18), duality over infinite fields (AH/ExistsDep.lean, line 19, AH/EndDep.lean, line 65), the combined form (AH/LiftIdentity.lean, line 15), p-th powers (AH/Submodule.lean, lines 43, 52 and 99). Every "over infinite fields", "over fields" and "this roadmap's" qualifier in the README agrees with the hypotheses read there.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option`, `#eval`, sorry'd data or gap in either file; `additions.json` is empty and the change touches only the package folder.

## Not verifiable

- AAC26, DIE/GrpOver.lean (cited in 2.4, 2.5 and 2.6): the sources service returned no text for this file in this pass, twice; other fetched files import it, so it exists at the commit. The three statements were verified as mathematics, not against the file.
- 4.6 in full generality: the statement has the hypotheses of the source theorem (AH/ExistsLift.lean, line 18) word for word in substance, the route's grading, height and degree computations were recomputed, and depth 0 and depth 1 (every s₀) were worked out; clause 2 in depth ≥ 2 was not recomputed on an instance.
- No Lean was run in this pass: the elaborated types are those supplied for it.
- Ownership against open pull requests was checked through the roadmap search at the indexed heads only; board packages other than this one were not read (PolynomialsInWittCoordinatesPartII exists as a package folder and is named in the README as planned).

Source independence: 17 passages compared with 1 source (the README's prose and the docstrings against the Lean statements of AAC26), none shared in wording; largest share AAC26, 57 of 57 locators (AH 25, WCP 18, WGR 7, DIE 6, other 1); contents compared with AAC26's four directories: independent (Layers 2, 4 and 5 each draw on three directories; no layer maps to one). DIE/GrpOver.lean could not be read.

Research link: the layers are the Witt-coordinate polynomial calculus (coefficient operators, Artin–Hasse factorisation, lift and duality data) that the Alpöge–Anonymous–Claude Lean development (2026), project 11, uses for its abc, Roth and subspace arguments; rests on the AAC26 files read (ExplicitBoundsAssembly/HradNotLt.lean evaluates the weight-one embedding at integer points) and the README's consumers.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). Maintainers' decision 1 covers what it carries: 1.6, 1.8, 4.4, 4.6, 5.4. Headlines 2.2 (rings with p·1 = 0), 3.1 (every ℤ_(p)-algebra) and 5.2–5.3 (finite fields) exceed its hypotheses, with no refereed source cited; none searched for. Field: algebra. Personal: no author name matches. Fit: directly on Tau Ceti's Witt-group Hopf algebra.

## Source issues

- none

## For the human reviewers

- Scope: 2.2, 3.1 and 5.2–5.3 are stated beyond AAC26's hypotheses (the README says so at each) and cite no refereed source; 1.1 and 3.1 are classical statements for which a textbook locator could be added.
- Licence: five definitions of `Suggested.lean` (`truncArtinHasse`, `IsArtinHasseResidueSeq`, `pointElement`, `IsLiftDatum`, `IsCoordinateDualityDatum`) have the bodies of AAC26's WGR/AffineHeight.lean, AH/WittVectorRangeCoeffToZModData.lean and AH/DepExpand.lean under other names; the repository states Apache-2.0.
- Not tested: one of the 28 cited AAC26 files, DIE/GrpOver.lean, could not be read in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ca7a1b933051b74e353fba8864bb2d46c189477f", "job": "RT-PolynomialsInWittCoordinates~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
