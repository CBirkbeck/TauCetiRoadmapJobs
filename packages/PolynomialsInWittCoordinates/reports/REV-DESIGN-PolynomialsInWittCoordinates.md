<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39107#issuecomment-7857472581 -->
Review (claude) of e6efcb3

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Published and personal mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). The maintainers' decision 1 covers what it carries, but 2.2, 3.1 and 5.2–5.3 are stated beyond its hypotheses (rings with p·1 = 0, ℤ(p)-algebras, every field of characteristic p) with no refereed source cited; I searched for none. Field: algebra. Fit: rests directly on Tau Ceti's Witt-group Hopf algebra.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 22 passages compared with 1 source (the Lean statements of AAC26 against the README's prose), none shared; largest share AAC26, 29 of 29 sections with a source locator; contents compared with AAC26's four directories: independent.

**Research link:** the layers are the Witt-coordinate polynomial calculus that the Alpöge–Anonymous–Claude Lean development (2026), project 11, uses in its abc, Roth and subspace arguments (its ExplicitBoundsAssembly/HradNotLt.lean applies the weight-one embedding at integer points); rests on the README's consumers and the AAC26 files read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 1.9 the clause "a k-th power multiplies the bound by k" is false for the strict bounds when k = 0.

   The clause stands among the statements 1.9 asks to be proved, directly after the list of five kinds of bound (≤, <, ≥, >, homogeneous), so an implementer reads it for all five. In depth 1 with one variable, P = X has 1-weight < 2, but P⁰ = 1 has the single monomial 1 of weight 0, which is not < 0·2 = 0; the same P has weight > 1/2 and P⁰ does not have weight > 0. For ≤, ≥ and homogeneity the clause holds for every k (the monomial 1 has weight 0 = k·γ at k = 0), and for < and > it holds for k ≥ 1 by induction from the product rules of the same bullet. AAC26 states the power rule for ≤, ≥ and homogeneity only (WCP/MvPolynomialIffAeval.lean, `powMemDep`, `powMemDep_5`, `powMemDep_2`).

   The smallest change: "A k-th power multiplies the bound by k, for ≤, ≥ and homogeneity with every k ≥ 0 and for < and > with k ≥ 1." On the instance above the repaired clause no longer applies at k = 0, and at k = 1, 2 it gives weight < 2 and < 4 for X and X², which is right.

2. **F02** (P2) The first Check of 3.4 is false for the sequences c that 3.4 allows.

   Section 3.4 defines e_c(z) "for c with c_0 = 1", and its first Check then asserts, with no further hypothesis, that in depth 1 and characteristic p one has e_c(z) = ∏_l Σ_(i<p) (z_l·X_l)^i/i!. For c = (1, 0, 0, …), which has c_0 = 1, the definition gives χ_1(⟨z⟩, X) = Σ_(i<p) c_i·(z·X)^i = 1, so e_c(z) = 1, while the right side at z = 1 is 1 + X + … . The formula holds exactly when c_i·i! ≡ 1 modulo p for i < p. That is true for the sequence of 3.2 (its first Check) and for every Artin–Hasse residue sequence: multiplicativity of χ_1 for ν^p = 0 gives c_m·binom(m, i) = c_i·c_(m−i) for m < p, and with c_1 = 1 this forces c_m = 1/m!. The second Check of 3.4 does say "c of 3.2"; the first does not.

   The smallest change: begin the first Check with "For an Artin–Hasse residue sequence c, in depth 1 and characteristic p: …". On c = (1, 0, 0, …) the repaired Check no longer applies, since that sequence has c_1 = 0.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean development, and three headline statements are stated beyond the hypotheses it carries. The design is mathematically sound almost everywhere: every Check and worked example I recomputed agrees with its theorem, all 15 sampled source locators hold, every cited library declaration exists at the pins and the one supplier section states what is used. Two sentences are false as written (the power clause of 1.9 at exponent 0 for strict bounds, and the first Check of 3.4 for a general sequence c), each repaired by a few words, so changes are needed. There are four small corrections and three format notes, none blocking.

## C01 — The locator of the digit-degree law in 1.6 names a file that holds only its consequences.

1.6 cites AAC26 WCP/MvPolynomialIffAeval.lean and WGR/ExistsLift.lean. The law itself (every monomial X^a of D_I(Q) comes from a monomial X^b of Q with d(b) = d(a) + d(I)) is `addIdentity_12` in WCP/PderivEqZero.lean; MvPolynomialIffAeval.lean has the weight forms derived from it (`depMembership`, `depMembership_10`, `depMembership_14`) and ExistsLift.lean the statements on P_<N. A reader who opens the two cited files does not find the first sentence of 1.6. Add WCP/PderivEqZero.lean to the locator.

## C02 — The convention on primed letters does not describe (c′) of 4.3.

The Conventions say that a primed letter "marks a statement placed before the one with the same letter". That fits (a′) of 3.1, which precedes (a) of 3.2, but (c′) of 4.3 follows (c) in the same section and is derived from it. Say instead that a primed letter marks a statement added next to the one with the same letter.

## C03 — Sections 4.5 and 5.1 have no *Needs:* line, and the one of 2.2 omits two library inputs of its route.

4.5 uses the reversed weights and heights of 1.2 and Span_t and val_t of 4.1; 5.1 uses 1.2, the vanishing subspaces of 1.4 and Mathlib `Module.Dual` and `Submodule.dualAnnihilator` (it names them in its text). The route of 2.2 uses the Verschiebung and Teichmüller vectors (Mathlib `WittVector.verschiebung`, `WittVector.teichmuller`), which its *Needs:* line does not list. The layer-level Dependencies cover all of this, so no order is wrong; the per-target lines are what an implementer and the tools read.

## C04 — 4.3 credits to this roadmap a generality the source already has.

The locator of 4.3 says that AAC26 AH/Submodule.lean works "over K-algebras for a field K" and that "the statements over every commutative ring are this roadmap's". In that file the identity D_I(T) = T_I·T (`algebraMapIdentity_36`) and the two p-th power identities (`coeffIdentity_40`, `coeffEqZero_16`) are stated for every commutative ring A (with p·1 = 0 in A for the latter two), and the grading lemma takes a commutative ring K. What is this roadmap's own in 4.3 is (c′) over rings with p·1 = 0, where the source assumes an infinite field of characteristic p (`finsuppIdentity_21`). The same sentence in the `version_note` of the manifest is accurate for 2.3, 2.4, 3.1 and 5.2 and too broad for 4.3.

## N01 — The pinned Tau Ceti has `TauCeti.WittGroup.iterateFrobenius` (TauCeti/Algebra/AlgebraicGroup/WittGroup/Frobenius.lean), the Hopf endomorphism X_i ↦ X_i^(p^m) of the coordinate algebra of W_n in characteristic p. It is the one-variable case of the substitution F^i X_l of 4.4 and of the twist of 2.6 with dep′ = dep before the identity; the supplier contracts would be the place to mention it.

## N02 — The plan lists "K a field" among the hypotheses of 4.5, while the README defines lift data with K as in the Conventions (a commutative ring). The source has a field. Either is fine; the two files would say the same.

## N03 — AAC26 is cited by file only. The files are short (at most about 440 lines), so the locators can be checked, but a declaration name beside the file (as in C01 and C04 above) would let a reader land on the statement at once. Offered, not required: the Conventions say that no identifier of the source is used in statements, which a locator would not change.

## Questions for the author

- 3.1 (the Artin–Hasse exponential as a homomorphism from W(A) for every ℤ_(p)-algebra A) and 2.2 (the p-th powers of the invariant derivations of W_n) are classical statements. Is there a textbook or journal source you would cite for them beside AAC26? I did not open one, so I ask instead of naming it.
- The route of 4.6 cites six AAC26 files; I checked the statement (AH/ExistsLift.lean, `exists_liftImpl`) and recomputed the bookkeeping of the five steps, but did not open AH/EvalEqZero.lean, AH/DepShift.lean, AH/Shift.lean, AH/InrGt.lean and AH/AffineHeightCondition.lean. Do the shifted pieces of step 3 correspond to a named construction there?

## Verified sound

**Principles.** No route-specific shortcut (statements are over commutative rings wherever the proofs allow; the infinite-field hypothesis is kept only in 4.2, 4.6 and 5.4, where the Check of 4.2 shows it is needed for 4.2). No re-planned roadmap. One supplier, earlier in the order. No algorithm, no copied passage. The design has no Lean file, so there is no elaboration to report: this lane does not elaborate, and nothing was elaborated.

**Dependency check.** Output of the gate on the design README:

    candidate: PolynomialsInWittCoordinates is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)
    depcheck: 47 roadmaps, 154 edges, 0 problem(s)

No UPWARD or CYCLE line. No gap, no "must provide" line, no supplier addition (`gaps` of the plan is empty).

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.1.63 | yes, on main (`### RD.1.63 Artin–Hasse integrality`) | yes | the lemma gives E_p and its inverse in ℤ_p[[X]] for every prime p; 3.1(i) uses exactly the integrality of E_p |

The Layer 3 Dependencies paragraph and the supplier contract repeat the same citation, in the form with the roadmap's full name and `§`.

**Library declarations opened at the pins** (Mathlib 9a422c5, Tau Ceti f98bd9c, the pins of the plan and of the content repository). Mathlib, 29 names, all found in the files the contracts give: `wittStructureInt`, `wittStructureInt_prop` (StructurePolynomial.lean), `wittPolynomial`, `WittVector.wittAdd` (Defs.lean), `WittVector.ghostComponent`, `WittVector.map` (Basic.lean), `TruncatedWittVector`, `WittVector.truncate` (Truncated.lean), `WittVector.frobenius`, `WittVector.coeff_frobenius_charP` (Frobenius.lean), `WittVector.verschiebung`, `WittVector.verschiebung_frobenius` (Identities.lean; it assumes `CharP R p`, as the contract says), `WittVector.teichmuller`, `MvPolynomial.restrictSupport`, `MvPolynomial.IsWeightedHomogeneous`, `MvPolynomial.IsHomogeneous`, `Finsupp.weight`, `MvPolynomial.expand`, `MvPolynomial.pderiv`, `MvPolynomial.funext` (over an infinite integral domain, as the contract says), `MvPolynomial.aeval`, `IsGroupLikeElem` (RingTheory/Coalgebra/GroupLike.lean), `Module.Dual`, `Submodule.dualAnnihilator`, `LinearMap.dualMap` (LinearAlgebra/Dual/Defs.lean), `PowerSeries.exp`, `PowerSeries.derivative`, `ZMod.wilsons_lemma`, `ZMod.pow_card`. Tau Ceti, 24 names, all found: `TauCeti.WittGroup.coordinateHopfAlgebra`, `coordinateHopfAlgebra_comul_X`, `pointsMulEquiv` (WittGroup/Basic.lean, over `[CommRing R]` and `[Fact p.Prime]`), `TruncatedWittVector.algHomEquiv`, `TauCeti.Bialgebra.TensorProduct.includeLeft` and `includeRight`, `TauCeti.AffineGroup.Product.pointsMulEquiv`, `TauCeti.HopfAlgebra.rightTranslationAlgHom`, `rightTranslationAlgHom_apply` (it applies the point to the second tensor factor, which is P(X ⊕ y), as 1.4 says), `rightTranslationAlgAut`, `TauCeti.Bialgebra.leftInvariantDerivation`, `leftInvariantDerivation_apply`, `comul_leftInvariantDerivation` (the form (id ⊗ D)∘Δ, as 2.1 says), `comul_iterate_leftInvariantDerivation`, `eq_leftInvariantDerivation`, `TauCeti.Bialgebra.CounitAlgebra`, `leftInvariantDerivation_apply_of_isGroupLikeElem`, `Derivation.iterate_leibniz_of_natCast_eq_zero` (hypothesis `(p : A) = 0`, the zero ring allowed), `Derivation.pPow`, `MvPolynomial.hasseDeriv`, `MvPolynomial.eval_add_eq_finsum_hasseDeriv`, `MvPolynomial.hasseDeriv_mul`, `MvPolynomial.weightedIndex` (an infimum in ℝ≥0∞ of reciprocal-weighted orders of nonzero Hasse jets, which is what the Check of 1.5 uses), `TauCeti.BigWitt.truncatedPowerSeriesEquiv` (a ↦ ∏ (1 − a_d X^d)⁻¹, the convention of the last Check of 3.1). The README has no backticked name of its own; proposed names are in the plan only.

**Sources: the seeded sample.** The author flagged no locator as unverified. I read 22 of the 28 AAC26 files the README cites, at the manifest's commit, among them every file cited by the 15 sampled targets; none contains `sorry`. Result for the sample, with the declaration that carries the statement:

- 1.5: WCP/PderivEqZero.lean `depIdentity_14`, `aevalIdentity_10`, `constantCoeffEqCoeff`; WCP/MvPolynomialIffAeval.lean `depEqZero_2`. Holds, K a commutative ring.
- 1.6: weight forms in MvPolynomialIffAeval.lean, P_<N in WGR/ExistsLift.lean (`depMembership_34`, `valueEqZero_780`); the law itself in PderivEqZero.lean (C01).
- 1.7: PderivEqZero.lean `existsSupport` (d(a) ≤ d(b), equality where y_l = 0); MvPolynomialIffAeval.lean `depMembership_16` (ω ≥ 0). Holds.
- 1.9: MvPolynomialIffAeval.lean `mulMemDep` and its four variants, `mulMemDep_5` (ideal, ω ≥ 0), `depIdentity_11` (truncations at ω_l ≠ 0); PderivEqZero.lean `depIdentity_27`, `wittVectorIdentity_5` (congruent integers, `CharP`). Holds.
- 2.2: AH/Submodule.lean `finsuppIdentity_21`, for every s, K an infinite field with `CharP K p`, as the README says. Holds.
- 2.3: PderivEqZero.lean `finsuppIdentity_18`, `finsuppEqElimInr`, `pderivEqZero_5`; DIE/PderivEqZero.lean `pDivisibility` (a field with `CharP`). Holds; the ring form is the README's, and its route is correct.
- 2.4: DIE/IdealDep.lean `idealDep`; DIE/Comp.lean `idealDepBound`, `qMemIdealDep`, `idealDepMembership`, `powMemIdealDep`; DIE/GrpOver.lean `idealDepBound_2`. Holds, over fields as the README says.
- 3.1: AH/RangeCoeff.lean `rangeCoeffIdentity_2` (multiplicativity modulo ν^(p^n) = 0 after a ring map from ℤ_p); AH/Isomorphic.lean (uniqueness of a solution of the logarithmic-derivative equation in characteristic zero without zero divisors); AH/DecreasingBy.lean `powIdentity_137` (integrality). Holds as described.
- 3.2: AH/WittVectorRangeCoeffToZModData.lean, the product, the predicate (c_0 = c_1 = 1, multiplicativity for p·1 = 0 and ν^(p^n) = 0) and `existsPowIdentityPadicInt`. Holds word for word in content.
- 3.4: AH/DepExpand.lean `depInProof_23`; AH/Gen.lean `constantCoeffEqOne`, `genEqDep`. Holds.
- 4.2: AH/Submodule.lean `commuteInProof_6`, `injectiveIdentity_3`; WGR/ExistsLift.lean `pEqQ_14`, `mulEqSupport`; `[Field K] [Infinite K]`. Holds.
- 4.3: AH/Submodule.lean (see C04 for the generality). Holds.
- 4.4: AH/DepExpand.lean `DepConstantCoeffDepData.appIdentity_2`: a field K with `CharP K p`, a commutative K-algebra A, the cut-off p^M ≤ d_l(I), ν_(l,i) in the piece of p^i·ε_l, ν^(p^dep(l)) = 0. Holds.
- 5.2: AH/EndDep.lean `submoduleEqDep` (`[CharP K p] [Infinite K]`, N ≤ p, both clauses as in the README); AH/Gen.lean; AH/DepRestrictSupportEqSpan.lean. Holds; the extension to finite fields is checked below.
- 5.4: AH/LiftIdentity.lean `liftIdentity_5`. Holds, with the same hypotheses.

Outside the sample I also compared the two structures of WGR/AffineHeight.lean with 4.5 and 5.1 clause by clause (they agree, including the strict inequality of heights in clause 2 and the range N ≤ p), 4.6 with AH/ExistsLift.lean and 5.3 with AH/ExistsDep.lean (they agree), the definitions of WCP/DepRestrictSupport.lean with 1.2 and 1.4 (the weight p^(j+1)/p^dep, D_I as the coefficient in the second variable, τ_y as evaluation at y ⊕ X, the strict inequality in V_y), and 2.5 and 2.6 with DIE/GrpOver.lean and ExplicitBoundsAssembly/HradNotLt.lean.

**Adversarial pass.** Values computed on each side; p = 2 and depth 2 unless said otherwise.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, weights | p = 3, depth 2, X_0²X_1 | d = 2 + 3 = 5; d^rev = 6 + 1 = 7; w_1 = 2/3 + 1 = 5/3; w′_1 = 2 + 1/3 = 7/3; ht = 1/3 | agrees | none |
| Conventions, sign of ⊕ | integer 2 | (2, −1) over ℤ: ghost 2² + 2·(−1) = 2; (0, 1) over 𝔽_2 | agrees | none |
| 1.1 | Φ = X_0X_1, n = 1; Φ = 1 | 2φ_1 = (x_0² + 2x_1)(y_0² + 2y_1) − x_0²y_0², so φ_1 = x_0²y_1 + x_1y_0² + 2x_1y_1, weights 4, 4, 4 = 2·2; Φ = 1 gives (1, 0, …), weight 0 | agrees | none |
| 1.5 (c) | P = X_0X_1 over 𝔽_2, y = ⟨1⟩ = (1, 0) | Δ(P) = (X_0 + Y_0)(X_1 + Y_1 + X_0Y_0); D_(ε_0)P = X_1 + X_0², D_(ε_1)P = X_0, D_(2ε_0)P = X_0, D_(ε_0+ε_1)P = 1; values at y: 1, 1, 1, 1; τ_y P = X_0X_1 + X_0² + X_1 + X_0 | both sides equal | none |
| 1.5 Check, depth 1 | zero polynomial; θ < 0 | weighted index of 0 is ⊤ > θ and 0 ∈ V; for θ < 0 both sides hold for every P | agrees | none |
| 1.6 (d) | D_(ε_0)(X_1) over ℤ; w_1(I) ≥ N | −X_0: d = 1, 1 + 1 = 2 = d(X_1); a monomial of D_I(X^b) would have weight < 0 | agrees | none |
| 1.7 (e) | ω = −1 in depth 1; 𝔽_2 | τ_y(X) = X + y has the monomial 1 of weight 0 > −1; −(1, 0) = (1, 1), τ_⟨3⟩(X_1) = X_1 + X_0 + 1, τ_⟨1⟩ of it = X_1 + 2X_0 + 2 = X_1 | agrees; ω ≥ 0 needed | none |
| 1.8 (f) | D_(ε_0)² over ℤ | n = 2 at 2ε_0 from (X_0 + Y_0)², n = −1 at ε_1 from S_1; on X_1: −1 = 0 − 1; on X_0²: 2 = 2 − 0 | agrees | none |
| 1.9 (g), products | k = 0, strict bounds, depth 1, P = X, γ = 2 | P⁰ = 1 has weight 0, not < 0; for ≤, ≥, = the value 0 = 0·γ is right | false at k = 0 for < and > | R01 |
| 1.9 (g), ideals and points | ω = −1; ℚ with p = 2, depth 1; 𝔽_2 | V_⟨0⟩(−1, −1/2) = constants, not an ideal; τ_⟨2⟩(X) = X + 2 ≠ X over ℚ; ⟨4⟩ = (0, 0, 1, …) has zero truncation to length 2 | agrees; both hypotheses needed | none |
| 1.9 (g), third clause | negative ω | τ_u preserves d_l at every l with ω_l ≠ 0, so preserves w_ω of each monomial for every real ω, and is bijective | holds without ω ≥ 0, as stated | none |
| 2.1 | depth 2, any p; ∂_0 | coefficient of η_0 in S_1 is −ξ_0^(p−1), so ∇_0 = ∂_0 − X_0^(p−1)∂_1; (id ⊗ ∂_0)Δ(X_1) = −X_0 ⊗ 1 ≠ 0 = Δ(∂_0X_1) | agrees | none |
| 2.2 (b) | p = 2, 3; ℚ | p = 2: ∇_0²(X_1) = ∇_0(X_0) = 1; p = 3: ∇_0 X_1 = −X_0², ∇_0² X_1 = −2X_0, ∇_0³X_1 = −2 = 1; general: coefficient of y_1⋯y_p in (Σy_k^p − (Σy_k)^p)/p is −(p−1)! ≡ 1; over ℚ, ∇_0²(X_0²) = 2 with ∇_0²(X_0) = 0 | agrees; p·1 = 0 needed | none |
| 2.3 (c) | X_0^p + pX_1 over ℤ; 𝔽_2 | ∇_0 gives pX_0^(p−1) − X_0^(p−1)·p = 0 with X_1 to the first power; kernel over 𝔽_2 is 𝔽_2[X_0², X_1²] | agrees; p·1 = 0 needed | none |
| 2.4 (d) | c < 0, c = 0, k = 0; 𝔽_2 | no I has w_1(I) < 0, so J_c = 0; J_0(Q) = (Q); ∇^0 Q = Q ∈ J_0; J_(1/2)(X_1) = (X_1, X_0) ∌ 1, J_1(X_1) ∋ D_(ε_1)X_1 = 1 | agrees | none |
| 2.5, 2.6 | depth 0; y = 2; dep′ = 1 | Φ(x_l) = 0; Φ(x)(⟨2⟩) = 4 ≠ 2 over ℤ, 0 = 0 over 𝔽_2; weight of tw(X_(l,j)): p^(dep−dep′)·p^(j+1−dep) = p^(j+1−dep′); D_(pε_0)(X_0^p) = 1 | agrees | none |
| 3.1 (a′) | p = 2, 3 | b = 1, 1, 1, 2/3, 2/3, 7/15 from m·b_m = Σ b_i[m − i a power of p]; p = 3: 1, 1, 1/2, 1/2; E_2(2t)·E_2(−t²) ≡ (1 + 2t + 4t²)(1 − t²) ≡ 1 + 2t + 3t² ≡ (1 + t + t²)²; coordinatewise sum gives 1 + 2t + 4t² | agrees; excludes coordinatewise addition | none |
| 3.1, logarithmic derivative | general | factor k contributes Σ_j p^k ξ_k^(p^j) t^(p^(k+j)); the sum over k is Σ_m w_m(ξ) t^(p^m) | (iv) holds | none |
| 3.2 (a) | p = 2, modulo ν⁴ | c = 1, 1, 1, 0, 0, 1; χ_2 = 1 + ξ_0ν + (ξ_0² + ξ_1)ν² + ξ_0ξ_1ν³; degree 3 of both sides: ξ_0ξ_1 + ξ_0η_1 + η_0ξ_1 + η_0η_1 + ξ_0²η_0 + ξ_0η_0²; for 1, 1, 0, 0 the right side lacks the last two | agrees | none |
| 3.3 (b) | p = 2 | c′_p = c_p·c_0 + c_0·c_1 = c_p + 1; E_2(X)E_2(X²) = 1 + X + 2X² + (5/3)X³, so c′ = 1, 1, 0, 1 | agrees | none |
| 3.4 | c = (1, 0, 0, …), depth 1; c of 3.2, z = 2 | e_c(z) = 1 ≠ Σ (zX)^i/i!; χ_2((0, 1), ν) = 1 + ν² + ν⁴ | first Check false for general c; second agrees | R02 |
| 4.1 (a) | depth 1, N = 2; 1 + νX | τ_y = 1 + y∂ on span{1, X}; (1 + νX)(1 + νY) − (1 + ν(X + Y)) = ν²XY | agrees | none |
| 4.2 (b) | K = 𝔽_p, t = (1, e, −e at p) | val_t(y) = 1 + (y − y^p)e = 1; T(X)T(Y) − T(X + Y) = e²(X − X^p)(Y − Y^p) ≠ 0 | infinite field needed | none |
| 4.3 (c), (c′) | T = T_2 on P_<2, s = 1, 2; ℚ[ν]/(ν²) | T_(ε_0)² = ∇_0² = ∂_1 = T_(ε_1); D_(2ε_0)² = 0 = D_(2ε_1) on P_<2; T = 1 + ν(X_0^p + pX_1) has T_(ε_1) = pν ≠ 0 = T_(ε_0)^p | agrees; p·1 = 0 needed | none |
| 4.4 (d) | T = T_2 on P_<2 over 𝔽_2, M = 2 | ν_0 = ∇_0; coefficient of X_0²: ν_0² + ν_1 = D_(2ε_0), so ν_1 = D_(2ε_0) + ∂_1 (X_0² ↦ 1, X_0³ ↦ X_0, X_1 ↦ 1, X_0X_1 ↦ X_0 + X_0 = 0); X_0X_1: ν_0³ = D_(ε_0)D_(ε_1) = D_(ε_0+ε_1); X_0³: ν_0ν_1 = D_(3ε_0) + 2D_(ε_0+ε_1) = D_(3ε_0); X_1: ν_0² = D_(ε_1) | all six coefficients of T recovered | none |
| 4.4, depth 1 | one variable | T_iT_j = binom(i + j, i)T_(i+j), so T = ∏_i exp_(<p)(ν_i X^(p^i)) with ν_i = T_(p^i), ν_i^p = 0 | agrees | none |
| 4.5, 4.6 | depth 0; depth 1 with s₀ = 0 | clause 2 reads 1 − 1 = 0, clause 3 holds with J = e(z); ϱ(e_c(z)) = Σ z^i t_1^i/i! = val_t(⟨z⟩), f = Σ_(i<p) X^i/i!; bound of clause 3: Σ_(i<s₀)(p^(j+1) − 1)p^i ≤ p^(s₀+j+1)/(p − 1) ≤ 2p^(s₀+j) | agrees | none |
| 5.2 (a), finite fields | K = 𝔽_2, N = 2 | g(X_0) = D_(2ε_0) + ∂_1, g(X_1) = ∇_0; images of 1, X_1, X_1², X_1³, X_0, X_0X_1: the functionals at 1, X_0, X_1, X_0X_1, X_0² + X_1, X_0³, a basis of the 6-dimensional dual; X_0², X_0X_1², X_1⁴ ↦ 0; g(e_c(2)) = 1 + ∂_1 = τ_⟨2⟩ on P_<2 | (i) and (ii) hold over 𝔽_2, where 4.2 is not available | none |
| 5.2, N > p | depth 1 | π(X^p) = p!·(functional) = 0 with X^p ∈ P_<N | N ≤ p needed | none |
| 5.3 (b) | N ≤ 0; dimensions at N = 2 | P_<N = 0, kernel = R = span{w′_1 ≥ N}; both monomial sets have 6 elements | agrees | none |
| 5.4 (c) | every depth 0 | π_N: K → K* an isomorphism for 0 < N ≤ p | agrees | none |

The proof route of 5.2 over an arbitrary field of characteristic p, which is the design's main statement beyond the source, was followed step by step: 4.1 gives the group-like polynomial T_N without points; T_I = 0 once d_l(I) ≥ p^dep(l) because then w_1(I) ≥ p ≥ N; 4.4 applies over the commutative algebra generated by the D_I; the coefficient T_I is an integer combination of products ∏ ν_(l,i)^(s_(l,i)) with Σ_i p^i s_(l,i) = d_l(I), which are the g(X^a) with d^rev(a) = d(I). The route of 4.6 was followed clause by clause; its inputs are 3.2, 3.4, 4.2, 4.3, 4.4 and the definitions, and none is derived from the target.

**Definitions determine their object.** The Artin–Hasse residue predicate does not fix c, and 3.3 says so and proves it (c′ ≠ c at index p), so Layers 4 and 5 quantify over c. Lift data and coordinate duality data are existence interfaces by design. The direction of the reversal in g is pinned by the Layer 5 example (g(X_1) = ∇_0, not g(X_0)). Reading D_I in the first variable instead of the second, or translating on the other side, gives the same operators because ⊕ is commutative.

**Duplication audit.** Searched the pinned libraries and all roadmaps (main and open heads) by object: digit degrees and Witt-coordinate polynomial rings (no match), weighted homogeneity of `wittStructureInt` (not in Mathlib or Tau Ceti), the Artin–Hasse exponential (no declaration in either library; among roadmaps only the integrality lemma §RD.1.63 and uses of it), the coordinate Hopf algebra of W_n (Tau Ceti's, cited, not restated), invariant derivations and p-th powers (Tau Ceti's general theory, cited; the Witt-group identities are new), group-like polynomials on Witt groups (no match). Nothing is restated. The overlap facts list no shared pull request, no dropped id and no second copy; the folder is not on main. The planned consumers named in the README are neither on main, nor open pull requests, nor packages; the README says "planned" and gives them no ownership of anything this roadmap needs.

Overlap check: read QWittVectors, ArithmeticInterpolationDeterminants, PrismaticCohomology, CoalgebraFiltrationsAndChevalley; the big Witt power-series comparison is owned by QWittVectors §1.4a (and realised by Tau Ceti), and 3.1 only compares with it in a Check; nothing else shared.

**Completeness and style.** Every theorem has its hypotheses in the sentence and a locator; every layer has Examples and Dependencies; the Checks are true except the one of R02 and each tests something (most carry a negative control). The layers are the roadmap's own: Layer 2 draws on three of the source's four directories and Layers 4 and 5 on two each. No LaTeX delimiters, no process words, no machine path, no pull-request number.

**Headline theorems, for the package stage.** The four headlines of the Summary are 1.6 with 1.8, 2.2, 3.1(ii) with 4.4, and 5.2 with 5.3. Each is stated in the layers with the hypotheses of the Summary. All carriers are Mathlib's or Tau Ceti's plus a few definitions with real bodies (weights, D_I as a coefficient of an evaluation, χ_n as a finite product), so the package stage should expect all four to be statable.

Downstream use: 5.4 (coordinate duality data with lift data, taken from the plan's consumers), 7 clauses: infinite field of characteristic p → Mathlib; R(dep), P_<N, w′, ht → 1.2; V_⟨z⟩ and integer points → 1.4 and Conventions; Ann_N and the four conditions → 5.1; group-like family for dep⁺ and its cut-off → 4.1, 4.5; lift datum → 4.5; existence → 3.2, 4.6, 5.3.

Downstream use: 2.2 (p-th powers of invariant derivations), 3 clauses: ∇_β → 2.1 on 1.3 and 1.4; p·1 = 0 in K → hypothesis; the identity → 2.2 with Tau Ceti `Derivation.pPow` and `eq_leftInvariantDerivation`.

Downstream use: 2.5 with 1.9 (values of the weight-one embedding at integer points, and congruent points), 4 clauses: Φ → 2.5; ⟨y⟩ → Conventions and Mathlib's integer cast into `WittVector`; dep(l) ≥ 1 and p·1 = 0 → hypotheses; τ_⟨z⟩ = τ_⟨z′⟩ → 1.9.

Source independence: 22 passages compared with 1 source (the Lean statements of AAC26 against the README's prose), none shared; largest share AAC26, 29 of 29 sections with a source locator; contents compared with AAC26's four directories: independent.

Research link: the layers are the Witt-coordinate polynomial calculus that the Alpöge–Anonymous–Claude Lean development (2026), project 11, uses in its abc, Roth and subspace arguments (its ExplicitBoundsAssembly/HradNotLt.lean applies the weight-one embedding at integer points); rests on the README's consumers and the AAC26 files read.

Scope: POSSIBLY OUT OF SCOPE — published and personal mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). The maintainers' decision 1 covers what it carries, but 2.2, 3.1 and 5.2–5.3 are stated beyond its hypotheses (rings with p·1 = 0, ℤ_(p)-algebras, every field of characteristic p) with no refereed source cited; I searched for none. Field: algebra. Fit: rests directly on Tau Ceti's Witt-group Hopf algebra.

## Not verifiable

- Six of the 28 AAC26 files the README cites were not opened (none is cited by a sampled target alone): AH/Conj.lean (2.1) and AH/EvalEqZero.lean, AH/DepShift.lean, AH/Shift.lean, AH/InrGt.lean and AH/AffineHeightCondition.lean (4.6). The statements they are cited for were checked mathematically, and 4.6 against AH/ExistsLift.lean, not against those files.
- Nothing was elaborated: the design has no Lean file and this lane does not elaborate.
- Ownership against open pull requests was checked through the search over their READMEs at their heads, not by reading each of the 49 listed pull requests in full.

## Source issues

- none

## For the human reviewers

- Scope: headlines 2.2, 3.1 and 5.2–5.3 are more general than AAC26 states them (infinite fields of characteristic p; ℤ_p-algebras modulo a power of the variable); the README proves the extensions itself and cites no refereed source.
- Scope: decision 1 names the repository as "arithmetic Gaussian geometry and what is built on it"; the source here is its project 11 (abc, Roth, subspace, class groups). Whether the decision covers that project was not settled from the files read.
- Scope: the manifest gives the source's authors as Levent Alpöge and Andrew V. Sutherland; the design is not yet a pull request with a named author, so no comparison of names was made.
- Licence: the manifest records AAC26 as Apache-2.0 from the repository's NOTICE; I did not read the licence file. Definitions 4.5 and 5.1 restate in prose, field for field, two Lean structures of WittGroupRepresentations/AffineHeight.lean.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e6efcb3247723e4b38d145f3137542bf3c206fba", "job": "REV-DESIGN-PolynomialsInWittCoordinates", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
