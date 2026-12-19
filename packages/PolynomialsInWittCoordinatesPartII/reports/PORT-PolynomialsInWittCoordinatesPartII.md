# Port of PolynomialsInWittCoordinatesPartII to the roadmap repository

- Branch: `roadmap/polynomials-in-witt-coordinates-part-ii`, created from main at d7b5e2d.
- Head commit: `ed11d4f98` "PolynomialsInWittCoordinatesPartII: roadmap (README, Suggested.lean, metadata)".
- Folder: `TauCetiRoadmap/PolynomialsInWittCoordinatesPartII/` (`README.md`, 960 lines; `Suggested.lean`, 191 lines; `metadata.toml`). Nothing outside the folder changes.

This run repairs the failure of the previous one. That run committed `00104301b` on a branch from 1b5808e. It cited the base roadmap PolynomialsInWittCoordinates 64 times on `*Needs:*` lines, and the gate refused it with `section-needs=64` (`UNRESOLVED … PolynomialsInWittCoordinates §x: no roadmap has that name`). The base is still not on main, not in an open pull request and has no port job. Its latest package head on the board is ca7a1b9, where Layers 1 and 2 are word for word those of c198cb4. I reset the branch to d7b5e2d (`git checkout -B`), restored the previous folder from `00104301b` and repaired it as follows.

## The repair: the base's Layers 1 and 2 are stated here

Since the base is not in the repository, I applied the brief's rule for a supplier that is not on main: "state the statement in this roadmap, in a section of its own, with a sentence saying in which roadmap and layer it belongs". Every cited base section is §§1.1–1.9 or §§2.1–2.6, so the README now has two new layers:

- **Layer 1: Weighted Witt-coordinate rings, translation and its coefficient operators**, §§1.1–1.9.
- **Layer 2: Invariant derivations, p-th powers, the weight-one embedding and twists**, §§2.1–2.6.

Both keep the base's section numbers, headings and lettering. Each opens with "This layer belongs in PolynomialsInWittCoordinates Layer 1 (2), whose section numbers it keeps, and is stated here for Layers 6 to 11." Because the numbers are kept, every former citation `PolynomialsInWittCoordinates §x` in Layers 6–11 became the own citation `§x` with the same id, and no statement of Layers 6–11 changed.

The text is the base package's accepted and red-teamed text (ca7a1b9), with these changes:

- **Left out** (used only by the base's Layers 3–5, never here): reversed weights w′_ω, heights, reversed digit degrees, the reversal ρ and the spaces P_<N. That removes clauses from 1.2, 1.6 and 1.7, one Check of 1.2, and the P_<N part of the Layer 1 Examples. The Examples were rewritten on R = 𝔽_2[X_0, X_1], and every value was recomputed.
- **Removed pointers**: 2.2's pointer to the base's 4.3(c′), and the base's Lean names (`isWeightedHomogeneous_wittStructureInt`, `digitDegree_add_of_mem_support`, `exists_coeffOp_comp`, `coeffOp_single_pow`, `coeffOp_single_pow_eq_zero`, `digitDegree`, `lowWeight`, …), none of which this roadmap declares. The Lean names this file does declare now stand in the sections that define them: `Coord` and `coordWeight` (1.2), `wittPoint` and `wittComul` (1.3), `coeffOp`, `wittTranslate` and `vanishingSubspace` (1.4), `derivativeIdeal` (2.4), `weightOneEmbedding` (2.5).
- **Conventions**: the base's standing data, ring, weights, monomial spans, points and the signs-with-witnesses item were merged into this roadmap's Conventions. Layers 1 and 2 work over a commutative ring K and any ι; ι is finite and K a field from Layer 6 on.
- **Rest of the README**: the Summary, "How to read the build", Scope and ownership, and Exact supplier contracts were updated to match. The `### From TauCetiRoadmap.PolynomialsInWittCoordinates` contract is gone. Its Mathlib and Tau Ceti inputs are now listed under From Mathlib and From Tau Ceti with files; each name was checked at the pins (below).
- **Scope and ownership** says that Layers 1 and 2 belong in PolynomialsInWittCoordinates Layers 1 and 2 and keep its numbers. It also lists what that roadmap adds and builds on them, none of it used here, and keeps the sentence on 6.1 and 11.3.

The only remaining mentions of PolynomialsInWittCoordinates are in prose: the overview, the numbering sentence of "How to read the build", the two layer openings and Scope and ownership. None is on a `*Needs:*` line or in a Dependencies paragraph, so the roadmap has no supplier outside main, Mathlib and Tau Ceti.

## Build

`lake build TauCetiRoadmap.PolynomialsInWittCoordinatesPartII.Suggested`:

    Build completed successfully (4160 jobs).

5 warnings, all `declaration uses `sorry`` (lines 120, 136, 150, 164 and 178: the five headline theorems). No other message.

## Gate

    gate PolynomialsInWittCoordinatesPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

## Dependency check

    depcheck: 49 roadmaps, 171 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Sections check

    sections: 0 finding(s) against d7b5e2d03116 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

PolynomialsInWittCoordinatesPartII builds the polynomial calculus of R(dep), the ring of polynomials in the Witt coordinates X_(l,j) of a product of truncated Witt groups, with X_(l,j) of weight p^(j+1−dep(l)). The calculus consists of the Hopf structure of the group law, the coefficient operators D_I read off P(X ⊕ Y), translations, invariant derivations and their p-th powers, ideals of derivatives J_c(Q), the weight-one embedding Φ (x_l ↦ X_(l,0)^(p^(dep(l)−1))) and Frobenius twists between depths. On it the roadmap proves two results over every field of characteristic p. The first is elimination into ideals of derivatives: a nonzero Q, homogeneous of weight at most N, has a nonzero form h in ordinary variables, of bounded degree, with Φ(h) ∈ J_c(Q). This holds qualitatively in every depth with the bound Λ(s, N), through a Wronskian-type determinant and Frobenius twists. It holds explicitly for mixed depths at most m + 1 with κ(r, m, N) = (r(m + 1) + 2)·N·(rm)!·(N + 1)^(rm), through graded Noether normalisation with rational choices, division by weighted-monic systems, a resultant step, an eliminant, few generators of an ideal up to powers and a radical step with weights. The second is a zero estimate on integer boxes: for p > B(d, n, M), a polynomial of weight at most Mθ that vanishes to order θ at every point of {0, …, B(d, n, M)}^d is zero. Its general form allows integer polynomials substituted into the coordinates. These are the polynomial-method inputs of the effective abc, Roth–Ridout and subspace applications in the Alpöge–Anonymous–Claude Lean development, stated in the roadmap's own words and over every field of characteristic p, where the source carries some of them only over infinite or algebraically closed fields. Layers 1 and 2 state the part of the Witt-coordinate calculus of the planned roadmap PolynomialsInWittCoordinates that these results use, with that roadmap's section numbers, so that this roadmap rests only on main, Mathlib and Tau Ceti.

## Roadmaps this one depends on that are still pull requests

None. The suppliers are on main: IntegralClosureOfIdealsAndReductionsPartII (§8.3) and IntegralClosureOfIdealsAndReductions (its Conventions, cited in prose in 8.9). PolynomialsInWittCoordinates is no longer a supplier (above).

## What moved from the Lean file to the README

Nothing. The file still states exactly the five headlines (6.4, 10.2, 10.3, 11.2, 11.4) with the definitions they need. Their bodies and signatures are unchanged. The changes are:

- the module docstring and the declaration docstrings now cite the README's own sections ("README 1.2", "README 2.4", …) instead of PolynomialsInWittCoordinates;
- the section comments follow README order: Conventions (the three bounds), Layer 1 (`Coord`, `coordWeight`, `wittPoint`, `wittComul`, `coeffOp`, `wittTranslate`, `vanishingSubspace`), Layer 2 (`derivativeIdeal`, `weightOneEmbedding`), then Layers 6, 10 and 11. The bounds block moved ahead of the carrier, and `coordWeight` moved next to `Coord`.

Imports are unchanged: five Mathlib modules and no Tau Ceti module. No `set_option`, no sorry'd data, no examples.

The headline theorems of the base's Layers 1 and 2 (the digit-degree law, the composition law, the p-th power identity) are not added to `Suggested.lean`. Here they are lemmas on the routes to the five headlines, not what this roadmap is built to reach. Their Lean statements belong to the base's file.

**Elaborated signatures, checked mechanically.** I appended `#check @name` for all 17 declarations to the module, built it once and restored the file; the committed file has no `#check`. Each elaborated type matches its README statement:

- The five theorems carry `(p : ℕ) [Fact (Nat.Prime p)]`, `[CharP K p]`, `[Field K]` and their own hypotheses: `[Fintype ι]` or `[Finite ι]`, `1 ≤ dep l`, `Fintype.card ι = r`, the box `0 ≤ ω i ∧ ω i ≤ B`, `T.indicator 1`, `e₀ * N ≤ M * θ`, `0 < θ`, `1 ≤ N`.
- `coordWeight`, `wittPoint` and `weightOneEmbedding` have no `Fact p.Prime`. Their bodies use no ring structure on Witt vectors, and README 1.2, 1.3 and 2.5 assume no primality for them. This is the one "looks dropped" lead of the signatures list, and it is not a defect.

Nothing changed in the types.

## Supplier replacements and duplication removals

- **Supplier replacement**: the 64 citations of PolynomialsInWittCoordinates §§1.1–1.9 and 2.1–2.6 are replaced by this roadmap's own Layers 1 and 2 (above). No other supplier changed.
- **Removals**: none from Layers 6–11 or the Conventions. From the restated base text, the items listed under "Left out" above.
- **Duplication sweep, by object.** I searched main at d7b5e2d and the open roadmap pull requests (`roadmaps grep`, index 2026-12-19T08:53Z; the 51 heads listed for this job included) for the new objects. Queries: Witt coordinates, `coordinateHopfAlgebra`, invariant derivations (`leftInvariantDerivation`), weighted homogeneity or isobaricity of Witt structure polynomials, `rightTranslationAlgHom`, digit degree, the weight-one embedding, Frobenius twists between depths.
  - No roadmap states the Witt-coordinate polynomial calculus. The hits are other objects: the Witt coordinates of p-adic Hodge theory (AInfCohomology, PrismaticCohomology, FiniteFlatGroupsAndIntegralPadicHodgeTheory and its Part II §0.4 "Logarithmic Witt coordinates on a PD kernel"), big Witt vectors (HabiroRings, QWittVectors), the coordinate Hopf algebras of GL_n, SL_n and Sp, and the Lie-group `LeftInvariantDerivation`.
  - At the pins, Mathlib's `RingTheory/WittVector` and Tau Ceti have no weighted homogeneity of `wittStructureInt` (no `IsWeightedHomogeneous` in either Witt directory).
  - Tau Ceti's `TauCeti.WittGroup.iterateFrobenius` is the endomorphism X_i ↦ X_i^(p^m) of one W_n. The twists of 2.6 between different depths, their D_I law and their compatibility with J_c are not in the library. I added a Check comparing them.
  - Layers 6–11 are unchanged from the previous sweep: nothing found elsewhere (GroebnerEliminationAndBezout, ZeroDimensionalIdeals, ArithmeticInterpolationDeterminants, GroebnerGeometry, IntegralClosureOfIdealsAndReductions and its Part II, CharacterSumsOverFiniteFields and DiophantineApproximationAndTranscendence state different objects).
- **Ownership**: no other roadmap on main or in the open pull requests owns these objects. No declaration of `Suggested.lean` reuses a fully qualified name of another roadmap. The base package's own `Suggested.lean` is not in the repository.
- **Supplier additions**: none (`additions.json` empty). The base is not on main, so nothing can be added to it.
- **Library names**: every Mathlib and Tau Ceti name of the new layers was found at the pins (Tau Ceti f98bd9c, Mathlib 9a422c5), in the files the contracts give:
  - Tau Ceti: `TauCeti.WittGroup.coordinateHopfAlgebra`, `TauCeti.WittGroup.coordinateHopfAlgebra_comul_X` and `TauCeti.WittGroup.pointsMulEquiv` in WittGroup/Basic.lean; `TauCeti.WittGroup.iterateFrobenius` and `TauCeti.WittGroup.iterateFrobenius_hom_X` (under `[CharP R p]`) in WittGroup/Frobenius.lean; `TruncatedWittVector.algHomEquiv`; `TauCeti.Bialgebra.TensorProduct.includeLeft` and `includeRight`; `TauCeti.AffineGroup.Product.pointsMulEquiv`; `TauCeti.HopfAlgebra.rightTranslationAlgHom`, `rightTranslationAlgHom_apply` and `rightTranslationAlgAut`; `TauCeti.Bialgebra.leftInvariantDerivation`, `leftInvariantDerivation_apply`, `comul_leftInvariantDerivation`, `comul_iterate_leftInvariantDerivation` and `eq_leftInvariantDerivation`; `TauCeti.Bialgebra.CounitAlgebra`; `Derivation.iterate_leibniz_of_natCast_eq_zero` and `Derivation.pPow`; `MvPolynomial.hasseDeriv`, `MvPolynomial.hasseDeriv_mul`, `MvPolynomial.eval_add_eq_finsum_hasseDeriv` and `MvPolynomial.weightedIndex` (defined as the infimum over nonvanishing Hasse jets of Σ d_j/r_j, which is what the Check of 1.5 uses).
  - Mathlib: `wittStructureInt`, `wittStructureInt_prop`, `wittPolynomial`, `WittVector.wittAdd`, `MvPolynomial.IsWeightedHomogeneous`, `MvPolynomial.restrictSupport`, `MvPolynomial.pderiv`, `MvPolynomial.IsHomogeneous`, `WittVector.verschiebung`, `WittVector.verschiebung_frobenius` (`[CharP R p]`), `WittVector.teichmuller`, `WittVector.ghostComponent`, `WittVector.frobenius`, `WittVector.coeff_frobenius_charP`, `WittVector.iterate_frobenius_coeff`, `WittVector.truncate`, `ZMod.wilsons_lemma`, `ZMod.pow_card`, `Bialgebra`, `HopfAlgebra` and `Derivation`.

## Fixes made in the port (upstream reading)

1. The repair above. Every supplier citation now resolves in the repository. The overview no longer calls the base the provider of "every object used here"; it says this roadmap is the base's second part and states the calculus it uses in Layers 1 and 2.
2. 1.1 named its homogeneous input polynomial Φ, the letter of the weight-one embedding of 2.5. It is renamed Ψ.
3. 1.2 gained the Check that its finiteness clause needs ι finite (infinitely many X_(l,0) of weight 1 when ι is infinite and every depth is 1). The degenerate Check now reads "R(dep) = K and 0 is the only exponent vector" in place of the P_<N statement.
4. 2.2's locator now says that the statement over every ring with p·1 = 0, and the vanishing at the top coordinate for the operators, are this roadmap's. The source has the step over infinite fields of characteristic p, and the vanishing only for coefficients of group-like polynomials.
5. 2.6 gained two Checks:
   - in one variable over a ring of characteristic p, tw is the truncation's Hopf map followed by Tau Ceti `TauCeti.WittGroup.iterateFrobenius`;
   - the shift X_(l,j) ↦ X_(l,j+k) also preserves weights, and the D_I law and tw∘Φ = Φ exclude it (D_(ε_1)(X_1) = 1, X_0^p ≠ X_1). This is the plausible wrong model of the twist.
6. 1.5 and 1.8 name on their `*Needs:*` lines the Tau Ceti declarations their Checks use.
7. The Layer 1 and Layer 2 `### Dependencies` say which section needs what. The base's Layer 2 block cited "Layer 1" whole.
8. "Forms" in the Conventions: Φ(h) is homogeneous of weight δ for every form h (2.5 has no depth hypothesis), so the clause "when every depth is at least 1" is dropped.
9. The previous run's fixes stay:
   - review C01: the 7.8, 7.10 and 8.9 locators say where the statement is sharper than the source;
   - review N02: the Layer 11 Example says "weight at most 1";
   - 8.9's *Needs:* holds no remark;
   - the Dependencies of Layers 6, 7, 9, 10 and 11 cite sections, not whole layers;
   - `metadata.toml` has `topic = "math.NT"` and `core = true` (commutative algebra and number theory, core areas).

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.2, 8.9 | IntegralClosureOfIdealsAndReductionsPartII §8.3 | yes, on main (README line 747) | yes | Graded Noether normalisation, degree-one parameters for infinite k when A is generated in degree one, m = dim A. |
| 8.9 (prose only) | IntegralClosureOfIdealsAndReductions, Conventions | yes, on main (Conventions, line 48) | yes | J ⊆ I with I^(n+1) ⊆ J·I^n. |

## Adversarial mathematics pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, bounds Λ, κ, B | Λ(1,3); Λ(2,2); κ(1,1,1); κ(r,0,N); κ(0,m,N); B(1,1,M); B(1,2,1); B(d,0,M) | 3·4 = 12; 2 → 6 → 42; (2+2)·1·1!·2 = 8; (r+2)N; 2N; 0!·(2M+1); 1!·5² = 25; (0∸1)!·1⁰ = 1 | agree with README and Lean bodies | none |
| Conventions, integer weight | X_0²X_1, depth 2, p = 3 | ‖·‖ = 2 + 3 = 5, w_1 = 2/3 + 1 = 5/3 = 5/p^m | true | none |
| Conventions, J_c vs Tau Ceti `Ideal.derivativeIdeal` | depth 1, 1 ≤ c < 2 | J_c(Q) = (Q, ∂_iQ); derivativeIdeal((Q)) = (Q) ⊔ span D((Q)) = (Q, ∂_iQ) since D(fQ) = fDQ + QDf | true | none |
| 1.1 weighted homogeneity of structure polynomials | p = 2, S_1; Ψ = X_0X_1, n = 1, p = 2; Ψ = 1; S_n(ξ, 0) | S_1 = ξ_1 + η_1 − ξ_0η_0, weights 2, 2 and 1 + 1 = 2; ghost (a_0² + 2a_1)(b_0² + 2b_1) − (a_0b_0)² halved = a_1b_0² + a_0²b_1 + 2a_1b_1, weights 4, 4, 4; Ψ = 1 gives the coordinates (1, 0, 0, …) of the integer 1, weight 0; S_1(ξ, 0) = ξ_1 + 0 − 0 = ξ_1 | true; ordinary degrees 1 and 2 show the weights p^i are needed | the polynomial Φ of the statement renamed Ψ (Φ is the weight-one embedding) |
| 1.2 weights and digit degrees | X_0²X_1, depth 2, p = 3; ι infinite, every depth 1; ι empty | d = 2·1 + 1·3 = 5, w_1 = 2/3 + 1 = 5/3; every X_(l,0) has weight p^(0+1−1) = 1, so infinitely many exponent vectors of weight 1; R(dep) = K, only a = 0 | true; the finiteness clause needs ι finite | Check on infinite ι added; reversed weights, heights and P_<N left out (only PolynomialsInWittCoordinates' duality uses them) |
| 1.3 points and the Hopf structure | depth 2, p = 2, over ℤ: antipode; over 𝔽_2: x ⊕ S(x); depth 1 | negative has ghost components −x_0 and −(x_0² + 2x_1), so n_0 = −x_0 and n_0² + 2n_1 = −x_0² − 2x_1 gives n_1 = −x_1 − x_0²; over 𝔽_2 the coordinate 1 of the sum is x_1 + (x_1 + x_0²) + x_0·x_0 = 2x_1 + 2x_0² = 0; Δ(X_0) = X_0 + Y_0 | true | none |
| 1.4 D_I, translations, vanishing subspaces | depth 2, p = 2, over ℤ: D_(ε_0), D_(ε_1), D_(2ε_0) of X_1; ⟨1⟩, ⟨2⟩, ⟨3⟩; coordinatewise addition | −X_0, 1, 0; ghost (1, 1) gives (1, 0), (2, 4 + 2a = 2) gives (2, −1), (3, 9 + 2a = 3) gives (3, −3); τ_⟨1⟩(X_1) = X_1 − X_0, against X_1 for coordinatewise addition | true; the Witt sign is pinned | none |
| 1.5 expansion of a translate | 𝔽_2, depth 2, P = X_0X_1, y = ⟨1⟩ = (1, 0); depth 1 with Tau Ceti `MvPolynomial.weightedIndex` | τ(P) = (X_0 + 1)(X_1 + X_0) = X_0X_1 + X_0² + X_1 + X_0; D_(ε_0)P = X_1 + X_0², D_(ε_1)P = X_0, D_(2ε_0)P = X_0, D_(ε_0+ε_1)P = 1, all 1 at (1, 0), P(⟨1⟩) = 0, matching the coefficients 1, 1, 1, 1, 0; with r = 1 the index is the least \|d\| with (∂^d P)(a) ≠ 0, and exceeds θ exactly when every jet of order ≤ θ vanishes | true | Needs line names the Tau Ceti declarations of its Check |
| 1.6 digit-degree law | depth 2, p = 2, D_(ε_0)(X_1) = −X_0; depth 1 | d(X_0) + d(ε_0) = 1 + 1 = 2 = d(X_1); an operator with D_(ε_0)(X_1) = 1 gives 0 + 1 ≠ 2; D_k(X^b) = binom(b, k)X^(b−k) = 0 for k > b | true | the P_<N clause left out |
| 1.7 translation does not raise weight | depth 1, ω = −1; 𝔽_2, depth 2, ⟨3⟩ then ⟨1⟩ | τ_y(X) = X + y has the monomial 1 of (−1)-weight 0 > −1; τ_⟨3⟩(X_1) = X_1 + X_0 + 1 and τ_⟨1⟩ of it is X_1 + X_0 + X_0 + 1 + 1 = X_1 | true; ω ≥ 0 needed | the P_<N clause and its inverse left out; Needs 1.5, 1.6 |
| 1.8 Leibniz rule and composition law | depth 2, p = 2, over ℤ, D_(ε_0)² against 2D_(2ε_0) − D_(ε_1) on X_1 and X_0²; depth 1 | X_1: −X_0 ↦ −1 against 2·0 − 1 = −1; X_0²: 2X_0 ↦ 2 against 2·1 − 0 = 2; D_i∘D_j = binom(i + j, i)D_(i+j) | true | none |
| 1.9 products, ideals, congruent points | X⁰ under the strict rule; V_⟨0⟩(−1, −1/2) in depth 1 and in depth 2, p = 3; ℚ, p = 2, τ_⟨2⟩; 𝔽_2, depth 2, ⟨5⟩ | 1 has weight 0, neither < 0 nor > 0; in depth 1 only the constants (X has weight −1 ≤ −1/2), not an ideal; in depth 2 X_0 has −1/3 > −1/2 and X_0² has −2/3, so span{1, X_0}; τ_⟨2⟩(X) = X + 2 ≠ X; 5 ≡ 1 mod 4 | true; k ≥ 1, ω ≥ 0 and p·1 = 0 needed | none |
| 2.1 invariant derivations | depth 2, any p; p = 2 over ℤ, ∂_0 | coefficient of Y_0 in (X_0^p + Y_0^p − (X_0 + Y_0)^p)/p is −X_0^(p−1), so ∇_0 = ∂_0 − X_0^(p−1)∂_1; (id ⊗ ∂_0)Δ(X_1) = −X_0 ⊗ 1, Δ(∂_0X_1) = 0 | true | none |
| 2.2 p-th powers | 𝔽_2 and 𝔽_3, depth 2; depth 1; ℚ, p = 2 | ∇_0²(X_1) = ∇_0(X_0) = 1, ∇_0²(X_0) = 0, so ∇_0² = ∂_1; for p = 3, ∇_0(X_1) = −X_0², ∇_0²(X_1) = −2X_0, ∇_0³(X_1) = −2 = 1; depth 1, ∂^p(X^n) = p!·binom(n, p)X^(n−p) = 0; over ℚ, ∇_0²(X_0²) = 2 while ∇_0²(X_0) = 0, not a derivation | true; p·1 = 0 needed | the pointer to PolynomialsInWittCoordinates' Layer 4 left out; the locator now says the statement over rings with p·1 = 0 is this roadmap's |
| 2.3 kernel of ∇_(l,0) | ℤ, depth 2, X_0^p + pX_1; 𝔽_2, depth 2 | ∇_0 gives pX_0^(p−1) − pX_0^(p−1) = 0 with X_1 to the first power; squares are killed in characteristic 2 | true; p·1 = 0 needed | none |
| 2.4 ideals of derivatives | J_0(Q); 𝔽_2, depth 2, J_(1/2)(X_1), J_1(X_1); c < 0 | w_1(I) ≤ 0 forces I = 0, J_0(Q) = (Q); I ∈ {0, ε_0}: (X_1, X_0), and D_(ε_1)X_1 = 1 has weight 1 > 1/2; J_1 ∋ 1; no I, J_c = 0 | true | Lean name `derivativeIdeal` stated at the section |
| 2.5 weight-one embedding | depth 2; ℤ, p = 2, y = 2; depth 0 | X_0^p has weight p·p^(−1) = 1; X_0² at ⟨2⟩ = (2, −1) is 4 ≠ 2, over 𝔽_2 both 0; Φ(x_l) = 0 | true; p·1 = 0 and dep ≥ 1 needed for the value formula | Lean name `weightOneEmbedding` stated at the section |
| 2.6 Frobenius twists | 𝔽_p, dep′ = 1, dep = 2; dep′ = dep; the shift X_0 ↦ X_1; Tau Ceti `TauCeti.WittGroup.iterateFrobenius` | D_(pε_0)(X_0^p) = 1 = tw(D_(ε_0)X_0), D_(ε_0)(X_0^p) = pX_0^(p−1) = 0; tw = id; the shift has weight 1 = p^(0+1−1) like X_0 but D_(ε_1)(X_1) = 1 ≠ 0 and Φ_2(x) = X_0^p ≠ X_1; F^k after the inclusion sends X_j to X_j^(p^k) (`TauCeti.WittGroup.iterateFrobenius_hom_X`) | true | two Checks added (library comparison; the weight-preserving shift as a wrong model) |
| 6.1 twists | dep′ = 1, dep = 2, Q = X_0 over 𝔽_p; c = 1/2 and c = 1 | D_(kε_0)(X_0^p) = binom(p,k)X_0^(p−k) = 0 for 0 < k < p; w_1(pε_0) = 1 in depth 2 = w_1(ε_0) in depth 1; X_1 not in the image | true | none |
| 6.2 determinant | Q = X_1; Q = X_1² over 𝔽_3; Q = X_1^p | det[[0,1],[−X_0^(p−1),0]] = X_0^(p−1), weight 1 − 1/p = 2 − (1 + 1/p); det[[0,0,1],[0,X_0²,0],[2X_0⁴,2X_0,0]] = −2X_0⁶ = X_0⁶, weight 2 = 6 − 4; ∇_0(X_1^p) = 0 | true; γ < p needed | none |
| 6.3 lowering the depth | Q₁ = X_0⁶ over 𝔽_3; Q₁ = X_0^(p−1) | ∇_0(X_0⁶) = 6X_0⁵ = 0, k = 0, Q′ = X_0² of weight 2; ∇_0^(p−1)(X_0^(p−1)) = (p−1)! = −1, Q′ = −1 of weight 0; k·p^(1−dep) < 1 | true | none |
| 6.4 qualitative elimination (headline) | all depths 1; ι empty; Q = X_1³, s = 1, p > 12; Example X_1² over 𝔽_3; depth 0 | h = Q, δ = γ ≤ N ≤ Λ; R = K, h = 1; D_(2ε_1)(X_1³) = 3X_1, D_(3ε_0)(X_1³) ≡ −X_0^(3p−3) mod X_1, Φ(x³) = X_0^(3p) ∈ J_2, 1 ∉ J_2; J_1(X_1²): D_(ε_0) = X_0²X_1, D_(2ε_0) = X_0X_1 + X_0⁴, D_(3ε_0) = 2X_0³, D_(ε_1) = 2X_1, so J_1 = (X_1, X_0³); Λ(s−1, N(N+1)) = Λ(s, N); Λ + 1 ≤ (N+1)^(2^s) | true; dep ≥ 1 needed | none |
| 7.1 orders along an ideal | θ < 0; depth 1, q = (X); S = {(l,1)}; product rule | empty condition; X^(⌊θ⌋+1) divides F; D_(ε_0)(X_1) = −X_0^(p−1) ∉ K[X_1]; w(I′) + w(I″) ≤ s + t forces w(I′) ≤ s or w(I″) ≤ t | true | none |
| 7.2 supports and extreme weights | ℤ/4ℤ, (2X+1)²; R = 0; F = X + X², G = 1 + X | (2X+1)² = 1, top weight 0 ≠ 2; every polynomial divides 0; FG = X + 2X² + X³, bottom 1 = 1 + 0, top 3 = 2 + 1 | true; domain and R ≠ 0 needed | none |
| 7.3 expansion off S | S = Γ; S = ∅ in depth 1; p = 2, S = {(l,0)} | identity; Taylor expansion; S_1(X, (0, Z_1)) = X_1 + Z_1 − X_0·0, coefficient of Z_1 = D_(ε_1)(X_1) = 1 | true | none |
| 7.4 coefficients in one variable | Q = X_1X_2 + X_2, b = ε_2, y = ⟨zε_1⟩ | c_b(Q) = X + 1; c_b(τQ) = X + z + 1 = τ_⟨z⟩(X+1) | true | none |
| 7.5 multiplicity transfer | ρ = 0; char 0, Q = X², c = 0, δ = 1, q = (X) | 1 ∈ J^0, 1 ∉ q; J_1(X²) = (X², 2X) ⊆ q; Hasse derivatives of X^(2ρ) of order k ≤ ρ are multiples of X^(2ρ−k), 2ρ − k ≥ 1 | true; ρ ≥ 1 needed | none |
| 7.6 factor statement | P constant; P = X²(X+1), p = 2, θ ∈ [3/2, 2); q = (X²), p = 5, P = X², θ = 1/2 | ord_q(P) = 0 > θ contradicts 0 ≤ pθ; D_1P = 3X² + 2X = X² ∈ (X), D_2P = X + 1 ∉ (X), G = X of order > 1/2; X ∉ (X²) | true; q prime needed | none |
| 7.7 irreducibles over perfect fields | X^p − u over 𝔽_p(u); X_1 over 𝔽_2, depth 2 | ∂(X^p − u) = 0; ∇_0(X_1) = X_0 ≠ 0, ∂_0X_1 = 0 | true; perfectness needed | none |
| 7.8 extracting a form | G = X_0^(p+1), R(1,2); G = X^(p+1)Y^(p−1) + X^(p−1)Y^(p+1), p odd; r = 0 | D_(ε_0)G = (p+1)X_0^p = Φ(x), δ = (p+1)/p − 1/p = 1; binom(p+1, p−1) = p(p+1)/2 ≡ 0, D_I G = X^p; I = (1,0) gives an exponent p − 2 not divisible by p; w_1(I) = 0 for r = 0 | true; maximality needed | C01 locator |
| 7.9 descent | L = K; 𝔽_p ⊆ 𝔽_(p²), Q = X_1(X_1 − X_2) | λ = id; λ(αh) = λ(α)h, λ(α) ≠ 0 | true | none |
| 7.10 graded membership | X_0^(p−1) ∈ J_(1/p)(X_1); c < 0; Q = X_1 + X_0 | A = −1 of weight (p−1)/p − 1 + 1/p = 0; empty sum; J_0(Q) = (Q) ∌ X_1 | true; Q homogeneous needed | C01 locator |
| 8.1 transcendence count | σ = ∅ | t, t² dependent through Y − X²; trdeg L[σ][t] = #σ + 1 | true | none |
| 8.2 normalisation with rational choices | V = 0; A = L[x], V = K + Kx; K = L = 𝔽_2, A = 𝔽_2[X,Y]/(XY(X+Y)) | G = L, s = 0; L + Lx ⊆ Lx + L; A/(v) ⊇ 𝔽_2[Y] infinite for v ∈ {X, Y, X + Y}, so A_(n+1) ≠ vA_n for every n | true; K infinite needed | none |
| 8.4 division | G = Z² + 3Z + 1 over ℤ; u = (1,2), a = (2,1); G = (Z_1 − Z_2, Z_2 − Z_1) | Z³ ≡ −3Z² − Z ≡ 8Z + 3; standard monomials 1, Z_1, Z_2² ≡ Z_1² ≡ Z_1; lower term of weight 1 = g, quotient B[Z] | true; strict inequality needed | none |
| 8.5 weights on coefficients | F = Z_v^(a_v) | remainder Z_v^(a_v) − G_v of weight ≤ g | true | none |
| 8.6 resultant step | F = X_y − X_v, G = X_y; F = X_y², G = X_y; y ∉ S | X_v = G − F; (X_y², X_y) = (X_y) meets K[S∖{y}] only in 0; G ≠ 0 itself | true; irreducibility needed | none |
| 8.7 weighted-monic systems exist | φ = ∅; σ = φ = {v}, Θ(X) = X + Z, U = K, a = g = 1 | M = t·f₀; t ∈ (t, Z + t·h), leading coefficient 1 | true | none |
| 8.8 eliminant | φ = ∅; w = (1,3), δ = 6; Layer 8 Example | n_δ = 1; 7 + 4 + 1 = 12; columns (tX_v, t), (−t²X_u, tX_v), N = t²X_v² + t³X_u, leading coefficient X_u of weight 1 ≤ γ·a = 2; M^(∏a) = Norm(q)·N gives lc(N) dividing lc(M)^(∏a) | true | none |
| 8.9 few generators | σ = ∅; J = 0; J = (X², XY, Y²) | g_0 ∈ {0, 1}, s = 0; J^1 = 0 = (0)·R; X³Y = X²·XY, X²Y² = X²·Y², XY³ = Y²·XY, so J² = (X², Y²)·J | true | C01 locator |
| 9.1 power statement | S = Γ; weights (1,3) bound 6; weights (1,3,9) bound 9 | k = 0, ρ = 1; 12 ≥ 36/6 = 6; 23 ≥ 729/162 = 4.5; ∏a_v = (γ+1)^k p^(mk)/∏p^(j(v)) ≤ k!μ^kρ | true | none |
| 9.2 one-coordinate drop | y ∉ S; R(1,2), Q = X_1, δ = 1, μ = 2, S = Γ | trivial; 0!·2¹ ≤ p, J_2(X_1) ∋ −X_0^(p−1); weight γk!μ^kρ < k!μ^(k+1)δρ ≤ pρδ; w_1(a)/p ≥ p^(j(y)−m−1) ≥ p^(−m) | true | none |
| 9.3 bounded eliminant | m = 0; r = 0; Layer 9 Example | P = Q, ρ = 1; K; J_3(X_1) ∋ 1, weight 0 ≤ 2; k!μ^(k+1) ≤ (rm−1)!μ^(rm) ≤ p for k ≤ rm − 1 | true | none |
| 10.1 radical with weights | J = (X), P = X², ρ = 2, c = 1; ρ = 1 | G = X of weight 1 ≤ 3; ρi ≥ (#σ+2)ℓ − ρ + 1 ≥ s + (#σ+1)(ℓ−1) + 1 since ℓ = p^(s+ρ) ≥ s + ρ; G = P | true | none |
| 10.2 explicit, one depth (headline) | m = 0; r = 0; N = 0; γ ≤ 2rm+1+r; Example Q = X_1, Q = X_0^p, r = m = N = 1 | κ(r,0,N) = (r+2)N ≥ γ; κ(0,m,N) = 2N, h = 1; Q constant, h = 1, δ = 0; 1 ∈ J; (rm)!(N+1)^(rm) ≤ κ needs N ≥ 1; (r(m+1)+2)·p^mN(rm)!(N+1)^(rm) = p^mκ; κ(1,1,1) = 8 so p ≥ 11, D_(ε_1)X_1 = 1, Φ(x) = X_0^p | true | none |
| 10.3 explicit, mixed depths (headline) | dep constant m + 1; dep constant 1, m ≥ 1; N = 0 | tw = id; δ = γ ≤ N ≤ 2N ≤ κ; Φ_(m+1)(h) = tw(Φ_dep h) ∈ J(tw Q) ∩ im tw = tw(J(Q)) | true | none |
| 11.1 one variable | θ = 0, B = 0; B = 2p − 1, P = (X^p − X)², θ = 3/2 | constant with zero constant term; weight 2p ≤ (2p−1)·3/2, (X − i)² divides P at every integer, P ≠ 0; (B+1)(⌊p^mθ⌋+1) > p^mBθ | true; B < p needed | none |
| 11.2 zero estimate on integer boxes (headline) | n = 0; M = 0; d = 0; depth 1, d variables; p ≤ 3; Example X_0^p − X_0 | constant, monomial 1 of weight 0 ≤ θ; one box point; B(1,n,dM) = (n−1)!(2ndM+1)^n = B(d,n,M); μδ ≥ iMθ + iθ/(2m+2) − μ ≥ γ + 1 for iθ/(2m+2) ≥ μ + 2; Tau Ceti count (B+1)(⌊θ⌋+1) > (2dM+2)θ > Mθ; B ≥ 3 once ndM ≥ 1; weight ≤ 1, θ < 1/p forces M > p and (4M+1)² > p | true | N02 wording |
| 11.3 substitution | Ξ_l = y_l, dep = 1; dep = n; Ξ = y², d = n = dep = 1 | ψ(X_(l,0)) = X_(l,0)^(p^(n−1)) = Φ; identity; ψ(X_0) = X_0², e₀ = 2; p^k·p^j·p^(1−n) = p^(j+1−dep(l)) for k = n − dep(l) | true | none |
| 11.4 general form (headline) | θ′ < 0; N < 0; Ξ_l = y_l, dep = n, θ′ = 0; Ξ_l = y_l, dep ≤ n | V(1_T, θ′) everything; Q = 0 (no monomial of weight ≤ N < 0); Q(⟨z⟩) = 0 and Q = 0 by 11.2; ψ_Ξ is the twist, injective | true | none |
| Lean context (all five theorems) | elaborated types via `#check @` | `Fact p.Prime`, `CharP K p`, `Field K`, `Fintype ι`/`Finite ι` present; box, indicator and real casts as in README | true | none |

The rows for the Conventions and Layers 6–11 are the computations of the previous run of this port. Those statements are unchanged; only their citations of the base became citations of this roadmap's own sections, with the same ids. The rows for Layers 1 and 2 are new in this run.

## Unresolved

- **Reconciliation with the base when it is ported.** PolynomialsInWittCoordinates (an accepted board package, head ca7a1b9, line 135 of the merge order) states the same §§1.1–1.9 and 2.1–2.6, with reversed weights and P_<N in addition. Whichever reaches main second must cite the other rather than restate:
  - If this roadmap merges first, the base's port must cite PolynomialsInWittCoordinatesPartII Layers 1 and 2 for those sections, or add only what it adds (reversed weights, heights, P_<N) as new sections. The record rule then keeps Layers 1 and 2 here.
  - If the base merges first, this pull request should drop its Layers 1 and 2 before merging and cite PolynomialsInWittCoordinates §§1.1–1.9 and 2.1–2.6 again, as the previous run did. Only these two layers, the Conventions and the citations change; Layers 6–11 are untouched.

  This is the worker's or a human's decision. The port job of the base should be told.
- Downstream consumers names roadmaps "planned under these names" that exist nowhere yet (RankDimensionComparisonAndPrimeVanishing and its Parts, EffectiveAbcInequalities, PrimeVanishingOverNumberFields and its Part II, EffectiveRothRidoutAndSubspaceTheorems and its Part II). The package review accepted this wording. It creates no supplier edge.
- Carried over from the package reviews for the human reviewers:
  - Scope: the only source, AAC26, is an unrefereed Lean development. Several statements are this roadmap's generalisations, and the README says so at each: the forms over every field of characteristic p, the explicit Λ, 10.3, and, from the base's layers, 1.1 in weighted form, 2.2 over rings with p·1 = 0, 2.3 and 2.4 over rings.
  - Licence: the bodies of `explicitEliminationBound` and `zeroEstimateBound`, and the binder order of 10.2 and 11.4, agree with AAC26's FactorialCondition.lean (Apache-2.0).
- Ownership was checked against main and the open roadmap pull requests through the repository search; no board package other than the base was read.
- No suspicious instruction was found in any text read.


Pull request: #7273 (roadmap/polynomials-in-witt-coordinates-part-ii at ed11d4f)
