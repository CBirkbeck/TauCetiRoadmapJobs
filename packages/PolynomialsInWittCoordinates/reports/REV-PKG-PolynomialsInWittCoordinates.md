<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39199#issuecomment-7860012964 -->
Review (claude) of c198cb4

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Published mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). Maintainers' decision 1 covers what it carries: 1.6, 1.8, 3.2, 4.4, 4.6. Headlines 1.1 (general Φ), 2.2 (rings with p·1 = 0), 3.1 (power series over every ℤ(p)-algebra) and 5.2–5.3 (finite fields) exceed it; no refereed source is cited, and I searched for none. Field: algebra. Fit: directly on Tau Ceti's Witt-group Hopf algebra.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 23 passages compared with 1 source (the README's statements against the Lean declarations of AAC26, which carries no prose or docstrings in the 28 files read), none shared; largest share AAC26, 29 of 29 sections with a source locator; contents compared with AAC26's four directories: independent.

**Research link:** the layers are the Witt-coordinate polynomial calculus of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace): its ArtinHasseExponentials/LiftIdentity.lean is 5.4, and ExplicitBoundsAssembly/HradNotLt.lean evaluates the weight-one embedding at integer points. Rests on the AAC26 files read and the README's consumers.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second Check of 4.4 gives ν_(l,1) = D_(2ε_0) + ∇_0², which is false for the residue sequence c′ of 3.3, and three later passages repeat the value without naming a sequence

   Section 4.4 is stated for an arbitrary Artin–Hasse residue sequence c, and 3.3 exists to say that the predicate does not determine c. The notation χ_n hides c, so a reader of the second Check of 4.4 (README line 436) takes the displayed factorisation of T_2 on P_<2 to hold for every admissible c, and an implementer who tests 4.4 against it with another admissible sequence finds a mismatch.

   The coefficient of X_0² in χ_2(X, ν_0)·χ_2(F X, ν_1) is c_2·ν_0² + ν_1, and it must equal D_(2ε_0); so ν_1 = D_(2ε_0) − c_2·∇_0². For c of 3.2 (c = 1, 1, 1, 0, …) this is the Check's value. For c′ of 3.3 (c′ = 1, 1, 0, 1, …, the README's own Check of 3.3) it is ν_1 = D_(2ε_0), and ∇_0² = ∂_1 ≠ 0 on P_<2 (it sends X_1 to 1). I recomputed both on the basis 1, X_0, X_0², X_0³, X_1, X_0X_1 over 𝔽_2: with c the product with ν_1 = D_(2ε_0) + ∇_0² has coefficient D_I at every X^I; with c′ the same ν_1 gives the wrong coefficients at X_0² and X_0³, and ν_1 = D_(2ε_0) gives the right ones everywhere.

   The smallest change is to name the sequence in the four places: "for c of 3.2" in the second Check of 4.4 (line 436), in the Examples of Layer 4 (line 485), in the third Check of 5.2 (line 539, which already uses e_c(2) for that c) and in the Examples of Layer 5 (line 568). Adding "for c′ of 3.3, ν_(l,1) = D_(2ε_0)" to the Check of 4.4 would turn it into a test that tells the two sequences apart.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean development, and four headlines are stated beyond what it carries, with no refereed source. The package needs one change: a worked Check of 4.4, repeated in three later places, gives a factorisation that holds for the residue sequence of 3.2 but fails for the sequence c′ of 3.3, although the section is stated for every Artin–Hasse residue sequence. Everything else I checked is sound: the file elaborates with `sorry` as its only warning, no sorried theorem closes in one tactic, every headline is stated, and the fifteen sampled targets agree with the source. There are one small correction and two format notes, none blocking.

Source independence: 23 passages compared with 1 source (the README's statements against the Lean declarations of AAC26, which carries no prose or docstrings in the 28 files read), none shared; largest share AAC26, 29 of 29 sections with a source locator; contents compared with AAC26's four directories: independent.

Research link: the layers are the Witt-coordinate polynomial calculus of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace): its ArtinHasseExponentials/LiftIdentity.lean is 5.4, and ExplicitBoundsAssembly/HradNotLt.lean evaluates the weight-one embedding at integer points. Rests on the AAC26 files read and the README's consumers.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the only source is AAC26, an unrefereed Lean development (GitHub repository, 2026, read at the manifest's commit). Maintainers' decision 1 covers what it carries: 1.6, 1.8, 3.2, 4.4, 4.6. Headlines 1.1 (general Φ), 2.2 (rings with p·1 = 0), 3.1 (power series over every ℤ_(p)-algebra) and 5.2–5.3 (finite fields) exceed it; no refereed source is cited, and I searched for none. Field: algebra. Fit: directly on Tau Ceti's Witt-group Hopf algebra.

## C01 — The manifest's note says that no line of the source is reused, but several definition bodies of the Lean file coincide with the source's

The version note of `packages/PolynomialsInWittCoordinates/sources.toml` says "no identifier or line is reused". The first half is true: no declaration name of AAC26 occurs. The second half is not accurate for `packages/PolynomialsInWittCoordinates/Suggested.lean`: the body of `truncArtinHasse` is token for token the body of the source's truncated product (AAC26, ArtinHasseExponentials/WittVectorRangeCoeffToZModData.lean, line 18), and `coeffOp`, `lowWeightAnn`, `familyValue`, `pointElement`, `IsLiftDatum` and `IsCoordinateDualityDatum` follow the source's bodies clause for clause with the same binder names (AAC26, WittCoordinatePolynomials/DepRestrictSupport.lean, lines 57–58 and 81–82; WittGroupRepresentations/AffineHeight.lean, lines 31 and 49–71; ArtinHasseExponentials/DepExpand.lean, lines 251–252).

Most of this is forced by the mathematics (a formula has one Lean form), so I do not count it as copying; the licence question is for the human reviewers below. The note should say what is true, for example "no identifier is reused; the definitions that state the source's formulas and structures have the same shape".

## N01 — The Lean statement of 4.4 quantifies ν over all i, the README over i < M

`exists_eq_prod_truncArtinHasse` asks for ν_(l,i) in the piece of digit degree p^i·ε_l and nilpotent for every i, not only i < M. The two agree (take ν_(l,i) = 0 for i ≥ M), so nothing changes; a clause "for i < M" in the docstring, or `∀ l, ∀ i < M` in the statement, would match the prose.

## N02 — The universe of the residue-sequence predicate is fixed, and the transfer between universes is only described

`IsArtinHasseResidueSeq.{u}` quantifies over rings of one universe, while 4.4 applies it over `A[X, Y]` with ι in another universe, and 4.6 takes K and E in the same universe u. The Conventions explain why nothing is lost. Stating the transfer (the predicate at one universe gives it at every universe) as an API bullet of 3.2 would give the implementer a named target for it.

## Questions for the author

- 1.1 calls the weighted homogeneity "classical" and 3.1 states the Artin–Hasse homomorphism over every ℤ_(p)-algebra; both go beyond what AAC26 carries. Is there a refereed text you would cite for each (the surveys of Witt vectors state both, as far as I recall)? I opened none, so this is a question and not a request.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, Witt addition and weights | p = 2, 3; depth 2 | S_1 = ξ_1 + η_1 − ξ_0η_0 for p = 2; ⟨2⟩ = (2, −1) over ℤ, (0, 1) over 𝔽_2; X_0²X_1 at p = 3: d = 5, d^rev = 7, w_1 = 5/3, w′_1 = 7/3, ht = 1/3 | agree | none |
| 1.1 weighted homogeneity | Φ = X_0X_1, p = 2, n = 1; Φ = 1; Φ = 0; m = 0 | φ_1 = X_(0,0)²X_(1,1) + X_(0,1)X_(1,0)² + 2X_(0,1)X_(1,1), weights 4, 4, 4 = 2·2; Φ = 1 gives (1, 0, …), weight 0; 0 is homogeneous of every weight | true | none |
| 1.4 (b) operators and translations | depth 2, p = 2 over ℤ and 𝔽_2; depth 1 | D_(ε_0)X_1 = −X_0, D_(ε_1)X_1 = 1, D_(2ε_0)X_1 = 0; ⟨3⟩ = (3, −3); τ_⟨1⟩X_1 = X_1 − X_0 (ℤ), X_0 + X_1 (𝔽_2); Δ∘D_I and (D_I ⊗ id)∘Δ both the coefficient of Z^I in P(X ⊕ Y ⊕ Z) | true | none |
| 1.5 (c) expansion | P = X_0X_1 over 𝔽_2, y = ⟨1⟩ | Δ(P) = X_0X_1 + X_0Y_1 + X_0²Y_0 + X_1Y_0 + Y_0Y_1 + X_0Y_0²; values at (1, 0): 0, 1, 1, 1, 1; sum X_0 + X_1 + X_0² + X_0X_1 = (X_0 + 1)(X_1 + X_0) | true | none |
| 1.6 (d) digit-degree law (headline) | D_(ε_0)X_1 for p = 2; zero ring; d(I) not ≤ d(b) | d(−X_0) + d(ε_0) = 1 + 1 = 2 = d(X_1); empty support over the zero ring; D_I(X^b) = 0 | true | none |
| 1.7 (e) translation and weight | ω = −1 in depth 1; ⟨3⟩ over 𝔽_2 | τ_y(X) = X + y has a monomial of (−1)-weight 0 > −1; τ_⟨3⟩X_1 = X_1 + X_0 + 1, τ_⟨1⟩ of it = X_1 | true, ω ≥ 0 needed | none |
| 1.8 (f) composition law (headline) | depth 1; depth 2, p = 2 over ℤ; infinite ι | n = binom(i + j, i); D_(ε_0)² = 2D_(2ε_0) − D_(ε_1): on X_1 both −1, on X_0² both 2; finitely many L with d(L) = d(I) + d(J) for every ι | true; Lean n_L read with X in the coefficients, as in the README | none |
| 2.2 (b) p-th powers (headline) | p = 2, 3 in depth 2; ℚ | ∇_0²X_1 = 1 (p = 2); ∇_0³X_1 = −2 = 1 (p = 3); −(p−1)! ≡ 1; over ℚ, ∇_0²(X_0²) = 2 ≠ 0 | true, p·1 = 0 needed | none |
| 2.3 (c) kernel of ∇_(l,0) | X_0^p + pX_1 over ℤ; 𝔽_2, depth 2; zero ring | ∇_0 = ∂_0 − X_0^(p−1)∂_1 kills it: pX_0^(p−1) − pX_0^(p−1) = 0, yet X_1 has exponent 1; kernel 𝔽_2[X_0², X_1²] | true, p·1 = 0 needed | none |
| 2.4 (d) ideals of derivatives | c < 0, c = 0; J_(1/2)(X_1), J_1(X_1) over 𝔽_2 | J_c = 0; J_0 = (Q); (X_1, X_0) without 1; J_1 ∋ D_(ε_1)X_1 = 1; closure: w_1(L) = w_1(I″) + w_1(I_k) ≤ w_1(I) + c | true | none |
| 2.5 (e) weight-one embedding | depth 2, p = 2, y = 2; a variable of depth 0 | weight p·(1/p) = 1; value 4 over ℤ, 0 over 𝔽_2; Φ(x_l) = 0, homogeneous of every weight | true | none |
| 2.6 (f) twists | dep′ = 1, dep = 2; dep′ = dep | weights p^(dep−dep′)·p^(j+1−dep) = p^(j+1−dep′); D_(pε_0)(X_0^p) = 1; D_(ε_0)(X_0^p) = 0; tw∘Φ_(dep′): exponent p^(dep−dep′)·p^(dep′−1) = p^(dep−1) | true | none |
| 3.1 (a′) Artin–Hasse homomorphism (headline) | p = 2, 3; [1] ⊕ [1] over ℤ_(2); zero ring | b = 1, 1, 1, 2/3, 2/3, 7/15 (p = 2); 1, 1, 1/2, 1/2 (p = 3); E_2(2t)E_2(−t²) = 1 + 2t + 3t² = E_2(t)² mod t³; t∂_t log gives Σ_m w_m(ξ)t^(p^m); Lean product over k ≤ m suffices since p^(m+1) > m | true | none |
| 3.2 (a) residue sequences (headline) | p = 2, n = 2, degrees 2 and 3; c = (1, 1, 0, 0) | c = 1, 1, 1, 0, 0, 1; degree 3 both sides ξ_0ξ_1 + ξ_0η_1 + ξ_0²η_0 + η_0ξ_1 + η_0η_1 + ξ_0η_0²; (1, 1, 0, 0) lacks ξ_0²η_0 + ξ_0η_0² | true | none |
| 3.3 (b) non-uniqueness | p = 2 | c′_m = Σ c_jc_k: c′ = 1, 1, 0, 1; c′_p = c_p + c_0c_1 = c_p + 1; χ′_n(ξ, ν) = χ_n(ξ, ν)·χ_n(Fξ, ν^p) | true | none |
| 3.4 point elements | depth 2, p = 2; z = 0; a variable of depth 0 | χ_2((0, 1), ν) = 1 + ν² + ν⁴; e_c(0) = 1; empty product 1 | true | none |
| 4.3 grading | T = χ_2(X, ν); T = 1 + ν(X_0^p + pX_1) over ℚ[ν]/(ν²) | T_(ε_0) = ν, T_(ε_1) = ν^p, T_(ε_1)^p = 0; T_(ε_1) = pν ≠ 0 = T_(ε_0)^p | true, p·1 = 0 needed | none |
| 4.4 (d) factorisation (headline) | M = 0; a variable of depth 0; depth 1 with M = 1 and with M = 2, p = 2; T_2 on P_<2 with c and with c′ | T = 1; A_w = 0 forces ν = 0; T_i = ν^i/i!; T = (1 + T_1X)(1 + T_2X²) with T_3 = T_1T_2; T_2: ν_1 = D_(2ε_0) + ∇_0² for c, ν_1 = D_(2ε_0) for c′ | theorem true; the Check false for c′ | R01 |
| 4.5 lift data | every depth 0; depth 1, s₀ = 0 | clause 2: 1 − 1 = 0; clause 3: J = e(z); ϱ(e_c(z)) = Σ z^i t_1^i/i! = val_t(⟨z⟩); f = Σ_(i<p) X^i/i! | definition matches the source's four clauses | none |
| 4.6 (e) existence of lift data (headline) | bound of clause 3; clause 2 heights; clause 4 | Σ_(i<s₀)(p^(j+1) − 1)p^i ≤ p^(s₀+j)·p/(p − 1) ≤ 2p^(s₀+j); s ≠ ε_(l,j) with the same d^rev lives on j′ > j, so ht(s) > j·p^(−j); ⟨p^j⟩ = V^j(1), factors k ≥ 1 equal 1 | route consistent | none |
| 5.2 (a) duality map (headline) | depth 1; depth 2, p = 2, N = 2; N ≤ 0; N > p | π(X^a)(Q) = a!·Q_a; g(e_c(2)) = 1 + ∂_1 = τ_⟨2⟩ on P_<2; π sends 1, X_1, X_1², X_1³, X_0, X_0X_1 to Q_1, Q_(X_0), Q_(X_1), Q_(X_0X_1), Q_(X_0²) + Q_(X_1), Q_(X_0³); D_(2ε_0)∇_0 + ∂_1∇_0 = D_(3ε_0) + 2D_(ε_0+ε_1) | true for c of 3.2; finite fields covered through 4.1 | R01 (name c) |
| 5.3 (b) duality data (headline) | p = 2, N = 2; N ≤ 0 | both bases have 6 elements; w′_ω(a) = Σ_l ω_l·d^rev_l(a)/p^(dep(l)−1); P_<N = 0 | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.1.63 | yes, on main, "RD.1.63 Artin–Hasse integrality" | yes: E_p and its inverse lie in ℤ_p[[X]], for every prime p | used for 3.1(i) only |
| Layer 3, Dependencies | PadicDifferentialEquationsAndRigidCohomology §RD.1.63 | yes | yes | same citation |

Dependency check: `depcheck: 47 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line. The supplier is immediately before this roadmap in the merge order.

Overlap check: read PrismaticCohomology, CoalgebraFiltrationsAndChevalley, QWittVectors, AdditivePolynomialsAndWoundUnipotentGroups, ArithmeticInterpolationDeterminants; nothing shared.

## Verified sound

- Elaboration: `packages/PolynomialsInWittCoordinates/Suggested.lean` elaborates at the pins; the only messages are the 11 `sorry` warnings. No `set_option`, no sorried data, no import of a roadmap module, 38 declarations, every one with a docstring.
- One-tactic probe on all 11 sorried theorems (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded, `trivial`): none closes. No padding.
- Headlines of the Summary against the Lean file: digit degrees (`digitDegree_add_of_mem_support`, `exists_coeffOp_comp`), p-th powers (`coeffOp_single_pow`, `coeffOp_single_pow_eq_zero`), Artin–Hasse (`artinHasse_add`, `isArtinHasseResidueSeq_residues`, `exists_eq_prod_truncArtinHasse`), duality (`exists_dualityMap`, `exists_isCoordinateDualityDatum`), with 1.1 and 4.6 as well. All statable, all stated; 5.4 is named in the module docstring as the conjunction.
- Elaborated signatures compared with the README, all 38. Four definitions (`wittPoint`, `truncArtinHasse`, `familyValue`, `lowWeightAnn`) do not keep `[Fact p.Prime]`; their bodies do not use primality and no README statement changes.
- All 38 backticked names the README gives as its own are declared in the Lean file.
- Library names: 25 Tau Ceti and 32 Mathlib declarations opened at the pins in the files the supplier contracts name; all exist. `TauCeti.HopfAlgebra.rightTranslationAlgHom_apply` is (id ⊗ g)∘Δ, as 1.4 uses it; `TauCeti.Bialgebra.comul_leftInvariantDerivation` is the left tensoring of 2.1; `TauCeti.WittGroup.iterateFrobenius` assumes `CharP`, as 4.4 says; `MvPolynomial.hasseDeriv_mul` is in `TauCeti/RingTheory/MvPolynomial/HasseDeriv/Taylor.lean`.
- Duplication by object: neither pinned library has the weighted homogeneity of `wittStructureInt`, an Artin–Hasse series, or the coefficient operators; no roadmap on main or open states the Artin–Hasse homomorphism or the objects of Layers 1, 4 and 5.
- Sample of 15 targets against AAC26, each at its file: 1.1, 1.4, 1.5, 1.7, 2.3, 2.4, 2.5, 2.6, 3.1, 3.2, 3.3, 3.4, 4.5, 4.6, 5.3. Every locator holds the statement, and every "over fields", "over infinite fields" and "this roadmap's" remark matches the source's hypotheses. Also read: the files behind 1.6, 1.8, 2.2, 4.3, 4.4, 5.2 and 5.4.
- The route of 4.6 and the route of 5.2 over every field of characteristic p, step by step (rows above).
- No pull-request number, date, machine path, HTML comment or gap wording in the README, the Lean file or the manifest. `additions.json` is empty and the package adds nothing to a supplier.
- Downstream use: 5.4 (duality data with lift data, the statement of AAC26's LiftIdentity.lean), 6 clauses: infinite field of characteristic p → Lean binders; coordinate duality datum → 5.1 `IsCoordinateDualityDatum`; group-like family for dep⁺ → 4.1 `IsGroupLikeFamily` and 4.5 `depPlus`; cut-off → 1.2 `digitDegree`; lift datum → 4.5 `IsLiftDatum`; existence → 5.3 and 4.6 with 3.2(a). I wrote the statement against the file and derived it in two lines from `exists_isCoordinateDualityDatum`, `exists_isLiftDatum` and `isArtinHasseResidueSeq_residues`; it elaborates with K and E in one universe (N02).
- Downstream use: the weight-one embedding at integer points (2.5, used by the planned consumers), 3 clauses: Φ → 2.5; homogeneity of weight δ → 1.2; value at ⟨y⟩ → 1.3 and Mathlib `WittVector.ghostComponent`. README only, as the Conventions say.

## Not verifiable

- AAC26, DerivativeIdealElimination/GrpOver.lean (2.4, 2.5, 2.6): the sources service could not read the raw file; I read the repository page of the same commit, which the sources cache holds, and checked the three locators there.
- The planned consumers named under Downstream consumers are not in the merge order and, except PolynomialsInWittCoordinatesPartII, not on the board; what they need was not checked beyond the README's own list.
- Automatic checks set aside as false positives: the four declarations reported as having lost `[Fact p.Prime]`; their types do not need it.

## Source issues

- none

## For the human reviewers

- Scope: headlines 1.1, 2.2 (vanishing for operators, rings with p·1 = 0), 3.1(ii) and 5.2–5.3 (finite fields) are stated beyond AAC26's hypotheses; the README proves the extensions by its own routes and cites no refereed source.
- Scope: decision 1 describes the repository as "arithmetic Gaussian geometry and what is built on it"; the source here is its project 11 (abc, Roth, subspace, class groups). Whether the decision reaches it was not settled from the files read.
- Scope: the manifest names Levent Alpöge and Andrew V. Sutherland as the source's authors; the package has no pull request yet, so no author's name was compared.
- Licence: seven definitions of `packages/PolynomialsInWittCoordinates/Suggested.lean` have the bodies and binder names of AAC26 (Apache-2.0, repository AndrewVSutherland/alpoge-anon-claude; files listed in C01) under other declaration names.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c198cb48367d6556032cc30edf77816599f8beba", "job": "REV-PKG-PolynomialsInWittCoordinates", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
