Verdict: part-ii
Name: ArithmeticTensorPricesPartII
Base: ArithmeticTensorPrices
Owner: none

# ArithmeticTensorPrices, Part II: convexity in the placement, residue prices, implications among the arithmetic predicates, two-error duality on four sites, wire geometry of prices, and existence of arithmetic geometric prices

Filed as board issue #35957. The base, ArithmeticTensorPrices, is the board design #36376 (submission pull request #36445, head 77279de, under its second review, #36511). Its own "Scope and ownership" section lists, as planned for this Part II, every topic below except V1 and V2: wires from grids of triangle labels, the multiplicity obstruction, transitivity and duality of ⪯₂, the crossing rule against modular prices on four sites, block discounts on more than two points, convexity and translation invariance of geometric prices, implications among the predicates of its Layers 11 and 12, residue prices and field change. It leaves the existence claims to no roadmap. This Part II starts where the base stops: the base constructs no geometric price and no sample beyond the cut prices, and this roadmap proves that geometric prices with the arithmetic predicates exist.

## Numbering used in this brief

Targets here are T1–T18 (the filed §§1–18) and V1, V2 (the filed supplier sections (V1), (V2), which no roadmap owns and which become targets here). The filed text cites the base and SpectralPointsOfPlacedTensors by their filed section numbers. This brief cites their design numbers. The base keeps the full correspondence in its `design/plan.json`, in the `what` field of its ArithmeticTensorPricesPartII consumer record. The citations used here translate as follows.

- **ArithmeticTensorPrices (AP).** §1 → 1.1–1.4 (transference); §2(a) → 3.3 (rank under two errors); §3(a)–(e) → 2.1, 2.2, 2.3, GlobalNumberFields Layer 6 (via 2.5), 2.4; §4 → 1.5 (mesh separation); §6 → 6.1–6.2 (tables, trimming); §7(a) → 4.1 (⪯₂); §7(b) → 4.2 (modular prices); §8 → 5.1–5.3 (the two-error crossing rule; §8(a) → 5.2(a), §8(c) → 5.3(c)); §9 → 7.1–7.3 (block discounts); §10(a), (b), (c) → 8.3, 8.4, 8.5 (flexible, local, geometric prices); §11(a) → 9.1, §11(b)–(d) → 9.2, §11(e) → 9.3 (laws); §13 → 11.1–11.3 (archimedean obstruction, height inequality); §14 → 12.1–12.2 (samples, product formula); §15 → 12.3 (places without a close sample).
- **SpectralPointsOfPlacedTensors (SP).** Notation → Conventions and 1.1–1.3; §2 → 2.1–2.2 (strict comparison); §4 → 4.1–4.4 (prices, normalisation lemma); §5 → 5.1–5.3 (price systems); §7 → 6.1–6.4 (wire systems, upper price UP); §8 → 3.1 (span lemma); §9 → 6.5 (half-perimeter width); §12 → 9.1–9.2 (crossing tensor, four-point criterion); W → 8.1 (V₁).

Notation follows the base. V₁(S) is the first intrinsic volume of the hull of a finite S ⊂ ℝ² (SP 8.1); the filed text writes W(S). "Width function W" is the base's notion (AP 8.4). Wire systems are written 𝒱, as in AP 7.1. Prices are in bits. T6–T8 keep the natural-unit constants of their source, with H_e = (ln 2)·H. A geometric price H over a number field has the obstruction at natural rates if it has the archimedean obstruction of AP 11.1 at rates (log₂ e, log₂ e). The archimedean obstruction at all rates implies it.

## Scope

This roadmap owns the following.

- **Local prices in the placement:** joint convexity, translation invariance and subadditivity of geometric prices, and residue prices (T1–T2).
- **Implications among the arithmetic predicates** of AP 11.1 and 12.1 for one price over a number field: obstruction ⇒ height inequality; height inequality + upper-price bound ⇒ product formula; subfields and algebraic extensions; placewise choice; one-sided prices and residue recovery; means of samples (T3–T8).
- **The two-error comparison on many sites:** transitivity and duality of ⪯₂ with modular prices; the two-error crossing rule against modular prices and against spectral points on four parties (T9–T10).
- **Grids of triangle labels and the conditional robust two-error bound:** wires from grids of triangle labels; the block obstruction implies a robust two-error bound (T11–T12).
- **Wire geometry of prices:** Busemann convexity and the crossing inequality for wire pseudometrics of prices (V1); the tensor-free metric theorem, with its Kirszbraun-type extension clause (V2).
- **Existence:** failure of the two-error crossing rule (T13); non-tree modular prices, Euclidean modular prices on finite subsets of ℝ², and the block obstruction (T14); the unconditional robust bound and a multiplicity obstruction (T15); a height obstruction (T16); arithmetic geometric prices (T17); spectral points with non-tree wire pseudometrics, and no cheap resolutions of the crossing over subfields of ℂ (T18).

**Boundaries.**

- *Not restated:* everything the base and SpectralPointsOfPlacedTensors own; Strassen's duality theorem (AsymptoticSpectra 1.2); the CN inequality, Busemann convexity in CAT(0) spaces and the CAT(0) characterisation of inner product spaces (CATZeroSpaces 1.1, 2.1, 6.2); places, the product formula and strong approximation (GlobalNumberFields Layers 0 and 6, SubspaceTheorem 0.1–0.2).
- *Not in this roadmap:*
  - prices of tensors over a number field defined by integral dual tests, which appear only inside the route of T16;
  - the one-step transfer criterion and the sharp entropy form of the two-error bound (ATG Theorem 8.1 is such a form, conditional and not stated);
  - point counts of adelic balls;
  - archimedean local functionals and pressures of graded arrays;
  - tree decompositions under the crossing rule;
  - insertion of a party on a segment and the curvature of price spaces beyond V1–V2, with geodesic and CAT(0) extensions of price systems. These belong to the continuation that SpectralPointsOfPlacedTensors announces under "Not in this roadmap". That continuation will cite V1 and V2 from here instead of restating them.
- *No overlap:* the base proves the archimedean obstruction, the height inequality and the product formula only on matrices, diagonal tensors and cut prices (AP 11.2–11.3, 12.2), and constructs no geometric price. Here they are related to each other for every price, and realised by one geometric price over every number field.

## Final targets

Each target gives the statement, its hypotheses and its locator. The library is OAI26lib: the repository openai/math, folder lean/OAI, at commit d8a83e9. Module paths below are under lean/OAI/NumberTheory unless they say otherwise. The filed target records, for each library-backed target, how deeply its route was followed ("in full", "at head level", "as a statement"). The design must carry that record into the README, and must check every translation between the library's definitions and those of the base.

### Local prices in the placement

**T1. Joint convexity and translation invariance.** Let F be a local price for an absolute value v at a width function W on a set X (AP 8.4), T a nonzero tensor, t ∈ [0, 1], and x, y, z placements of the legs of T in X. Suppose that for every leg i of dimension at least 2, W({x_i, z_i}) = t·W({x_i, y_i}) and W({z_i, y_i}) = (1 − t)·W({x_i, y_i}).
- (a) *Joint convexity:* F(T; z) ≤ (1 − t)F(T; x) + tF(T; y). Hence a local price on ℝ² at V₁ is convex in the placement.
- (b) *Translation invariance:* a local price on ℝ² at V₁ satisfies F(T; x + c) = F(T; x) for every c ∈ ℝ².
- (c) *Subadditivity:* a geometric price H (AP 8.5) satisfies H(T; x + y) ≤ H(T; x) + H(T; y).

Locator: ExtendedRiemannHypothesis/Price/Joint (Split.lean, Convex.lean), for every local price on an arbitrary site set. (c) is elementary from (a) and homogeneity.

Generality: (a) is stated for arbitrary (X, W, v), as the library proves it. Its route (one moving leg, then a coupling of all legs) uses only that W of a pair scales along the motion. So the design should check whether (b) holds for local prices at V₁ on every real inner product space (SP 8.1 defines V₁ there), and state it so if it does. ℝ² is the case the later targets use.

**T2. Residue prices.** Let v be a nonarchimedean absolute value on a field A and F a local price for v on ℝ² at V₁. Let R be a commutative ring, ι : R → A a ring homomorphism with v(ι(r)) ≤ 1 for all r, and j : R → k a surjection onto a field with j(r) = 0 exactly when v(ι(r)) < 1.
- (a) There is a geometric price J over k with J(j(T); x) ≤ F(ι(T); x) for every tensor T over R and every placement x. J is the limit of F(ι(T); a·x)/a as a decreases to 0.
- (b) Suppose a geometric price H over A satisfies the product formula (AP 12.1) at an embedding ι : K → A of a number field. Then every surjection ρ of O_K onto a field k admits a geometric price J over k with J(ρ(T); x) ≤ H(ι(T); x) for every tensor T over O_K.

Locator: ExtendedRiemannHypothesis/Price/Tangent.lean, Residue.lean. Needs T1(a), AP 8.3–8.5, 9.1–9.2, 12.1.

### Implications among the arithmetic predicates

**T3. Obstruction ⇒ height inequality.** Let H be a geometric price over a number field K. If H has the obstruction at natural rates, it satisfies the height inequality (AP 11.1). Locator: ExtendedRiemannHypothesis/Price/Height/Obstruction.lean. Needs AP 2.1, 2.3, 2.5, 9.2, 11.1.

Generality: AP 11.1 states both predicates for any flexible price for the trivial absolute value on any set of sites. The route uses only gluing by small scalars, the sum bound at a width and splitting of tensor powers. So the design states T3 for local prices for the trivial absolute value of K at any width function on any set of sites, if the route bears it, and checks whether any fixed positive rates can replace the natural ones. The geometric case is an instance.

**T4. Height inequality and upper-price bound ⇒ product formula.** Let K ⊆ ℂ be a number field and H a geometric price over K that satisfies the height inequality and H(T) ≤ UP(T) for every placed tensor T over K (SP 6.1). Then H satisfies the product formula at the identity of K. Locator: ExtendedRiemannHypothesis/Price/Envelope. Needs SP 6.1–6.4, AP 8.3–8.5, 9.2, 11.1, 12.1.

Generality: the design checks whether the hypothesis can use the upper price over K itself (SP 6.1 over any field), which is weaker than the upper price over ℂ. If it can, the embedding K ⊆ ℂ is dropped.

**T5. Subfields and algebraic extensions.**
- (a) Suppose a geometric price H over a field A satisfies the product formula at an embedding ι : F → A of a number field. Then it satisfies it at ι∘κ for every embedding κ : K → F of a number field.
- (b) Suppose every number field K ⊆ ℂ containing i carries a geometric price with the product formula at the identity. Then every field A of characteristic 0 algebraic over ℚ carries one geometric price with the product formula at every embedding of a number field into A. The limit is not claimed to keep the obstruction or the height inequality.

Locator: ExtendedRiemannHypothesis/Price/Descent.lean; Global.lean (`ColdPrice.exists_pf`, read). Needs AP 2.2, 12.1; SubspaceTheorem 0.2; Mathlib `Ultrafilter`.

Generality: (a) is stated, like AP 12.1, for local prices for the trivial absolute value of A at any width function on any set of sites. For (b) the same holds if the ultralimit keeps the local law at a fixed (X, W); the bound of AP 9.3(a) supplies the compactness.

**T6. Placewise choice (natural units).** Let H be a geometric price over a number field K with the obstruction at natural rates. Let T be a tensor over K with index set X and legs at the points of a nonempty finite S ⊂ ℝ². Let ζ, h, p be reals and (a_v) reals indexed by the places of K, almost all zero, with:
- 0 < ζ ≤ 1, ζh ≥ 16 and ln #X ≤ ζh/8;
- Σ_v n_v a_v ≤ −ζh/2.

Suppose every entry of T has absolute value at most e^(10h) at every infinite place and at most 1 at every finite place. Suppose also that at every place v some tensor Y_v of the format of T has H_e(Y_v) ≤ p and (T − Y_v)_x of v-size at most e^(a_v) for all x. Then H_e(T) ≤ p + 300(V₁(S) + 1)/ζ.

Locator: ABC/HeightPrice/Menu.lean. Needs T3, AP 2.1–2.5, 9.2, 11.1. The constants are those the library proves and must be kept or re-proved. Generality as for T3.

**T7. One-sided prices and residue recovery (natural units).**

*One-sided price.* A one-sided price over a field k is a set of pairs (T, b), read "T is affordable at budget b", with T a tensor over k placed in ℝ² and b real. It satisfies:
- affordability at b implies affordability at every b′ ≥ b;
- the zero tensor is affordable at every budget, and the scalar 1 at budget 0;
- if T is affordable at b and U at c, then T ⊗ U is affordable at b + c;
- a k-restriction of a tensor affordable at b is affordable at b;
- a sum of m tensors of one format with legs in S, each affordable at b, is affordable at b + V₁(S)·ln m;
- the wire E_ab(q) is affordable at ‖a − b‖·ln q.

*Midpoint rule.* A one-sided price has the midpoint rule for (w, N) when the following holds for every T with at most N entries. If T is affordable at u in a placement x and at u′ in a placement y, and both placements lie in a set S with V₁(S) ≤ w, then T is affordable at (u + u′ + V₁(S)·ln 2)/2 in the placement (x + y)/2.

*Residue recovery.* A geometric price H over a number field K has residue recovery when the following holds. Take a tensor T over O_K, placed in ℝ², with index set X; a real w; and an integer D ≥ 0. Then for every large prime p and every ring homomorphism red : O_K → 𝔽_p, some one-sided price over 𝔽_p satisfies:
- (mid) it has the midpoint rule for (w, p^D);
- (reduce) for every tensor U over O_K, H_e(U) ≤ c implies that red(U) is affordable at c;
- (recover) if red(T) ⊗ E_ab(q) is affordable at c, with a, b and the legs of T in a set S where V₁(S) ≤ w and #X·q² ≤ p^D, then H_e(T) + ‖a − b‖·ln q ≤ c + V₁(S)·ln 2 + 1.

*Theorem.* A geometric price with the product formula at the identity of K has residue recovery.

Locator: ABC/Cost/UpperDefs.lean, UpperRecovery.lean, UpperLift.lean. Needs T1(a), AP 9.2, 12.1, 12.3.

**T8. Means of samples (natural units).**
- (a) *Minimax lemma for means.* Let 𝒮 be a set of bounded real functions on a set Ω. Suppose 0 ∈ 𝒮, every f, g ∈ 𝒮 admit some h ∈ 𝒮 with h ≤ f + g, and sup f ≥ 0 for every f ∈ 𝒮. Then some mean M on Ω has M(f) ≥ 0 for every f ∈ 𝒮. A mean is a positive linear functional on bounded functions with M(1) = 1.
- (b) *Gauss extension.* Let A be a field of characteristic 0, and B the field of fractions of the polynomial ring over A in variables X_(s,m), s ∈ ℝ, m ∈ ℕ. There are injections m_J : J → ℕ, one for each finite set J, such that the following holds. Let P be a local price on ℝ² at V₁ over A, for an absolute value v whose logarithms on A^× are dense in ℝ. Then P extends to a local price on ℝ² over B, for an absolute value extending v with value e^(−s) at X_(s,m), which agrees with P on tensors over A and satisfies the *coefficient bound*. The coefficient bound says: for a finite set J and reals w_j (j ∈ J), take a placed tensor with legs in a finite S ⊂ ℝ² whose entries are polynomials over A in the variables X_(w_j, m_J(j)), with at most N monomials in all. Then the coefficient tensor of the monomial Π_j X_(w_j, m_J(j))^(d_j) costs at most Σ_j d_j·w_j + V₁(S)·ln N more than the tensor.
- (c) *Mean formula.* Let A be an algebraically closed field of characteristic 0, algebraic over ℚ, with a geometric price H that has the product formula at every embedding of a number field. Let K be a number field and i : K → A an embedding. Then there are:
  - a local price P₀ on ℝ² over B, for an absolute value trivial on A with value e^(−s) at X_(s,m);
  - for every finite place v of K and every t > 0, a compact space Ω_(v,t) of local prices on ℝ² over B, for absolute values that equal the t-th power of the v-adic absolute value on K (through i) and take the same values on the variables, together with a mean M_(v,t) on Ω_(v,t).

  These satisfy:
  - P₀ and every P ∈ Ω_(v,t) satisfy the coefficient bound of (b);
  - every P ∈ Ω_(v,t) is at most P₀ on tensors over A with algebraic-integer entries, and P₀ is positively homogeneous on those tensors;
  - P ↦ P(T) is continuous on Ω_(v,t);
  - the mean formula. Let T be a nonzero placed tensor over A with algebraic-integer entries, and c(σ), for σ : K → ℂ, reals with Σ_x abs(τ(T_x)) ≤ e^(c(τ∘i)) for every embedding τ : A → ℂ. Then for every finite set V of finite places of K and every t > 0, Σ_(v∈V) n_v·M_(v,t)[P₀(T) − P(T)] ≤ (t/[K:ℚ])·Σ_σ c(σ).

Locator: (a) elementary, from Mathlib `riesz_extension` / `exists_extension_of_le_sublinear` (Analysis/Convex/Cone/Extension.lean); (b), (c) Beal/Mean/Solve.lean and Beal/Gauss (Lift.lean, Core.lean, MeanFormula.lean, ConstantTensors.lean). ACT Theorem A.1 (3) (p. 6) is a manuscript analogue with probability measures, not used. Needs T1, T5, AP 2.1–2.2, 8.3–8.4, 9.2, 12.1.

Generality: the design checks whether (b) needs characteristic 0 or only an infinite field. Possible carriers are the Gauss norms of Mathlib (`Polynomial.gaussNorm`, `MvPowerSeries.gaussNorm`) and Tau Ceti (`AddMonoidAlgebra.gaussNorm`, multiplicative by `AddMonoidAlgebra.gaussNorm_mul`).

### The two-error comparison on many sites

**T9. The two-error comparison.** Let J be a finite set of at least two parties.
- (a) ⪯₂ (AP 4.1) is transitive.
- (b) *Duality:* for nonzero tensors X, Y on J with entries 0 and 1, X ⪯₂ Y if and only if H(X) ≤ H(Y) for every modular price H on J (AP 4.2).

Locator: (a) elementary (the base leaves it open, AP 4.1); (b) Transcendence/Tensor/Tropical (Separation.lean, Trajectory.lean), with the identification of the library's simulations and functionals with ⪯₂ and modular prices elementary. FritzVS2 Theorem 2.4 (p. 10) is a published duality of the same shape: test homomorphisms to the nonnegative reals and the tropical reals against x^n ≤ u^⌊εn⌋·y^n. It is a lead for the separation step, which the design may use or replace. Needs AP 3.1, 4.1–4.2; SP 4.1–4.2.

**T10. The two-error crossing rule on four parties.** Take parties 1–4 and X_w, Y₁, Y₂ as in SP 9.1.
- (b) If every modular price on four parties has a wire pseudometric satisfying the four-point condition, the two-error crossing rule (AP 5.1) holds.
- (c) If every spectral point on four parties over ℚ has a wire pseudometric satisfying the four-point condition, the two-error crossing rule holds.

Locator: (b) Transcendence/Tensor/Tropical/Crossing.lean; (c) is elementary. It follows the "if" direction of SP 9.2 at one fixed k and m, adds the height bookkeeping of tensor powers and ends with AP 5.3(c). Needs T9, SP 2.2, 4.3, 9.1–9.2, AP 4.1–4.2, 5.1–5.3, AsymptoticSpectra 1.2, 3.1.

The filed (a) is the converse of (b): if the rule holds, every modular price on four parties is tree-like. T13 refutes its hypothesis, so it is vacuous in the finished roadmap. It becomes a remark, or a Check of the definitions, and not a target.

### Grids of triangle labels and the robust two-error bound

**T11. Wires from grids of triangle labels.** A *hypergraph tensor* in ℝ² is a placed tensor over ℂ that is, up to reindexing, a finite tensor product (possibly empty) of wires E_ab(q) and triangle labels. A triangle label is one q-valued index shared by three points a, b, c of ℝ², which may coincide. The entries of a hypergraph tensor are 0 and 1. Its *nominal price* is the sum of ‖a − b‖·log₂ q over its wires and of half the perimeter of the triangle abc times log₂ q over its labels. For every hypergraph tensor Y with index set I and nominal price w, and every ε > 0, there is a wire system 𝒱 in ℝ² with the following property. For all large R there are:
- finite sets U, H with H ≠ ∅ and #U = R·#H;
- similarities φ_u (u ∈ U) of ratio 1/R;
- a relation between I^U and the index set of V^⊗H, where V is the tensor of 𝒱.

These satisfy:
- *price:* the relation's 0/1 tensor, with the legs of the u-th input factor placed by φ_u and those of V^⊗H at the endpoints of the copies of 𝒱, has upper price at most (cost(𝒱) − w + ε)·#H;
- *support:* an output index lies in the support of V^⊗H exactly when it is related to an input in the support of Y^⊗U;
- *separation:* no output is related to two distinct inputs that, at every u, either agree or both lie in the support of Y.

Locator: Transcendence/Tensor/Robust (AmplifierSpec.lean, Spec.lean). Needs SP 6.1–6.5. Check (filed): for R = 1, …, 6 the linear system of one grid (3R² equations, 2R² + 2R − 1 unknowns) has full column rank, and each pair (cell, side) lies on exactly one line.

**T12. Block obstruction ⇒ robust two-error bound.** The block obstruction holds in ℝ² if every wire system 𝒱 in ℝ² and every δ > 0 admit an integer p ≥ 0 and η > 0 for which (𝒱, δ, p, η) has no block discount (AP 7.1). Assume it holds. Take a hypergraph tensor Y with index set I and nominal price w, integers u, v ≥ 0, and reals g > 0 and h ≥ 0 with u·h < v·g. Then for all large n there are no complex tensors Z, D on I^n such that:
- UP(Z) ≤ (w − g)n or Z = 0, and UP(D) ≤ (w + h)n;
- 2^(un)·Z is integral and D has entries in 2^(vn) times the integers;
- Σ_x abs(Y^⊗n(x) − Z(x) − D(x)) ≤ 2^(−n).

The design fixes ℤ or ℤ[i] for "integral", consistently with P-closeness (AP 3.1).

Locator: Transcendence/Tensor/Robust (BlockSpec.lean, Final.lean). ATG Theorem 8.1 (p. 27) is a sharper bound conditional on a modular spectral flat; it is not stated. Needs T11, SP 6.1, AP 3.3, 6.1–6.2, 7.1–7.3. Check (filed): for w = 0 the statement says that 1 is not within 2^(−n) of 2^(vn)ℤ. For a matrix at two points it follows from AP 3.3 with an explicit threshold.

### Wire geometry of prices

**V1. Wire laws.** For every price H on a finite set J (SP 4.1), the wire pseudometric d satisfies:
- *Busemann convexity:* if d(a, z) = t·d(a, b), d(z, b) = (1 − t)d(a, b), and likewise z′ for a′, b′, then d(z, z′) ≤ (1 − t)d(a, a′) + t·d(b, b′);
- *the crossing inequality:* for reals t, u > 0 and δ with abs(δ) < t² + u², and parties x, y, z, w, p, p′, m, m′, t·d(x, y) + u·d(z, w) is at most the larger of
  - t(d(x, p) + d(y, p′)) + u(d(z, p) + d(w, p′)) + √(t² + u² + δ)·d(p, p′), and
  - t(d(x, m) + d(y, m′)) + u(d(w, m) + d(z, m′)) + √(t² + u² − δ)·d(m, m′).

Euclidean distances satisfy the crossing inequality and ℓ¹ distances do not: on the corners of a square it fails for the ℓ¹ metric. Locator: Transcendence/Tensor/WireGeometry, for prices over ℂ. The derivation of the two laws from the shifted crossing decomposition was followed in full, the decomposition at head level, and its integral identity only as a statement.

Generality: lean/OAI/LinearAlgebra/SpectralBooks/Theorem.lean gives the shifted crossing factorizations over every field (`Fermion.asymptoticFactorizations`), and with them CAT(0) and norm rigidity for spectral spaces over any field (`SpectralPlacementPrices.catZero`, `SpectralPlacementPrices.normRigidity`). So the design states V1 for prices over every field, if the deduction from those factorizations is field-independent. Prices over ℂ, and their restrictions to subfields of ℂ, are what T14 and T16 use. OAI26 Theorems 3.1 and 4.3 (announced in its Section 1.3, pp. 3–4) are the manuscript form; it is not used. Needs SP 1.2, 4.1–4.4, 5.1.

**V2. The tensor-free metric theorem.** Let 𝒞 be a class of pseudometrics on finite sets with these properties:
- closed in each space of matrices;
- stable under pull-back along maps of finite sets and under positive scaling;
- allows a point to be inserted at any fraction of a segment;
- its members satisfy the two laws of V1.

Then:
- (a) if some member violates the four-point condition, every finite subset of ℝ² with the Euclidean distance lies in 𝒞;
- (b) *Kirszbraun-type extension:* a member on I that is dominated by s times the Euclidean distance of a placement of I in ℝ² extends to a member on any larger finite placed set, with the same domination, and keeps side constraints stable under these operations.

Locator: Transcendence/Tensor/WireGeometry (followed in full). The route realises 𝒞 in a geodesic Busemann-convex space, then shows that flat sectors are Euclidean through the crossing inequality and the parallelogram law. Needs CATZeroSpaces 1.1, 2.1, 6.2; Mathlib `InnerProductSpace.ofNorm` (the Jordan–von Neumann theorem), `Ultrafilter`; Tau Ceti `TauCeti.IsCATZeroSpace`.

### Existence

**T13. Failure of the two-error crossing rule.** There are integers A ≥ 0 and D ≥ 1 such that, for every integer C ≥ 0, X_w is not (Aw)-close to any sum of at most 2^⌊w/D⌋ terms of height C at width w and load at most w, for infinitely many w. This is the negation of the rule as AP 5.1 defines it.

The order of the quantifiers and the height clause matter. For each fixed w, one term of unbounded height suffices (AP 5.2(a)). For D = 1 the exact resolution of SP 9.1 satisfies the rule.

Locator: Transcendence/Tensor/Diagonal (PatchCrossing.lean, Final.lean: `NoCrossing.assemblyStep`), assembled in ExtendedRiemannHypothesis/Price/TensorHeight.lean (private `noCrossing`). About 30 % of the 24,100-line proof was followed. Its constants reach about 10^5000, and some side conditions are decided by kernel evaluation. Needs AP 3.1, 5.1–5.3; SP 9.1.

**T14. Non-tree modular prices, finite subsets of ℝ², the block obstruction.**
- (a) Some modular price on four parties has a wire pseudometric that violates the four-point condition.
- (b) Every finite S ⊂ ℝ² with at least two points carries a modular price whose wire pseudometric is the Euclidean distance.
- (c) The block obstruction holds in ℝ².

Locator: Transcendence/Tensor/Tropical (Laws.lean, Crossing.lean, Block.lean). Needs T9, T10(b), T13, V1, V2, AP 7.1–7.3. The passage from the Gaussian-integer errors of AP 7.1 to integer errors is elementary.

**T15. The robust two-error bound and a multiplicity obstruction.**
- (a) The conclusion of T12 holds unconditionally.
- (b) Multiplicity obstruction: the filed §15(b). Take Y with nominal price w on a point set of width 100 (SP 6.1), B ≥ 100 with #I ≤ 2^B, reals 0 < g ≤ d and 1 ≤ d ≤ h with UP ≤ w + h on the format, and 0 ≤ θ ≤ 1/2 with 2dθ + 400√θ ≤ g/2. Then for large n some integral f on I^n has entries at most 2^(10⁶·B·(h/g)·n) and pairs nonzero with Y^⊗n. Moreover t ↦ Σ_x f(x)·(a + tb)^⊗n(x) vanishes to order greater than θn at t = 0 for all algebraic-integer a, b of house at most 2^B with UP(σa) ≤ w − g and UP(σb) ≤ w + d for every embedding σ of ℚ̄ into ℂ.

Locator: Transcendence/Tensor/Dual (Spec.lean, Multiplicity.lean). Needs T12, T14(c), SP 3.1, 6.1, AP 1.1–1.5.

**T16. A height obstruction.** For every number field K ⊆ ℂ there is a geometric price H over ℂ with the following property. Let T be a nonzero integral tensor over K placed in ℝ², a_σ reals indexed by the embeddings σ : K → ℂ, and b and δ > 0 reals with Σ_σ (a_σ + b) < 0. Then it is false that, for all large n, both of the following hold:
- for every σ some E over K has H(T^⊗n − E) ≤ n(H(T) − δ) and the Euclidean norm of σ(E) at most 2^(n·a_σ);
- some E over K has H(T^⊗n − E) ≤ n(H(T) − δ) and 2^(−k)·E integral at every place above 2, for an integer k with 2^(−k) ≤ 2^(nb).

Locator: Transcendence/Schanuel/TensorHeight/Obstruction.lean and Transcendence/Schanuel/ThermalPrice/Height.lean, with Transcendence/Schanuel/TensorPrice and Transcendence/Schanuel/Cube; assembled as `Price.Height.heightObstruction` in ExtendedRiemannHypothesis/Price/TensorHeight.lean. The library proves it for K containing i, and the general K follows through K(i). ACT Lemma A.6 (p. 12) is a manuscript estimate of this kind, not used. Needs T14, T15, V1, V2, AP 1.5, 2.1–2.5.

Check (filed): with all legs at one point, the statement is the product formula for one nonzero entry.

**T17. Arithmetic geometric prices.**
- (a) For every number field K and every embedding of K into ℂ there is a geometric price over K with the obstruction at natural rates and H ≤ UP.
- (b) For every number field K and every embedding of K into ℂ, one geometric price H over K has all of the following together: the obstruction at natural rates, the height inequality, H ≤ UP, the product formula at the identity, placewise choice as in T6, and residue recovery (T7).
- (c) Every field A of characteristic 0 algebraic over ℚ carries one geometric price with the product formula at every embedding of a number field into A. For algebraically closed A, the conclusion of T8(c) holds. Neither the obstruction nor the height inequality is claimed for this price.

Locator: ExtendedRiemannHypothesis/Price/HeightProfile.lean and Global.lean (`Price.localProductFormula`, `ColdPrice.exists_pf`), ABC/HeightPrice/Close.lean, ABC/Cost/Main.lean. (a) is elementary from T16 and AP 9.3; (b) from (a) and T3, T4, T6, T7; (c) from (b), T5(b) and T8(c). ACT Theorem A.1 (p. 6) claims functionals of this kind in a measure form, not used.

Check (filed): take V = e₁⊗e₁⊗e₂ + e₁⊗e₂⊗e₁ + e₂⊗e₁⊗e₁ on three points. Then ((e₁ + εe₂)^⊗3 − e₁^⊗3)/ε is equivalent to ⟨2⟩ and within O(ε) of V, so the obstruction at natural rates forces H(V) ≤ H(⟨2⟩).

**T18. Spectral points with non-tree wire pseudometrics.**
- (a) Some spectral point on four parties over ℚ has a wire pseudometric that violates the four-point condition.
- (b) There is a price system on ℝ² over ℂ (SP 5.1) whose wire pseudometric is the Euclidean distance and whose shared-bit price is V₁. On the corners of a unit square it gives a spectral point on four parties over ℂ whose wire pseudometric is half the Euclidean distance. Restricted to any subfield of ℂ, it is a spectral point over that subfield with the same wire pseudometric.
- (c) Added here, elementary: the crossing tensor has no cheap resolutions (SP 9.2) over any subfield of ℂ.

Routes: (a) from T13 and T10(c); (b) from T16 and AP 9.3(b)–(c); (c) from (b), or from (a) over ℚ, together with SP 9.2 and AP 9.3(d).

Generality: OAI26 Theorem 1.1 (p. 2) claims (b) over every field and on every real Hilbert space, and its Theorem 1.2 (p. 3) claims spectral flats of every dimension over every field. The manuscript is unrefereed. The route of T16 carries the price to every field of characteristic 0. The design states (b) and (c) over every field of characteristic 0 if that transfer is followed. If the library's SpectralBooks folder proves OAI26 Theorem 1.2, they hold over every field, and the design checks this before fixing the field.

Needs T10, T13, T16; SP 2.2, 4.1–4.4, 5.1, 9.2; AP 9.3.

## Suppliers

All suppliers come before this roadmap in the merge order or are on main.

- **ArithmeticTensorPrices** (the base; board design #36376, pull request #36445; not yet in `merge-order/ORDER.txt`):
  - transference and mesh separation, 1.1–1.5;
  - places and heights, 2.1–2.5;
  - two errors, 3.1–3.3;
  - ⪯₂ and modular prices, 4.1–4.2;
  - the crossing rule, 5.1–5.3;
  - tables, 6.1–6.2;
  - block discounts, 7.1–7.3;
  - flexible, local and geometric prices, 8.1–8.5;
  - laws, 9.1–9.3;
  - forced values, 10.2;
  - predicates, 11.1;
  - samples, 12.1–12.3.
- **SpectralPointsOfPlacedTensors** (board package, pull request #36530; `merge-order/ORDER.txt` line 491):
  - placed tensors, labels, wires and the restriction calculus, 1.1–1.4;
  - strict comparison, 2.1–2.2;
  - the span lemma, 3.1;
  - prices and the normalisation lemma, 4.1–4.4;
  - price systems, 5.1–5.3;
  - wire systems, UP and half-perimeter widths, 6.1–6.5;
  - shared-bit prices, Layer 7;
  - V₁, 8.1;
  - the crossing tensor and the four-point criterion, 9.1–9.2.
- **AsymptoticSpectra** (main): Strassen preorders 1.1, the duality theorem 1.2, compactness 1.3, restriction and tensor rank 3.1, flattening ranks 3.2.
- **CATZeroSpaces** (main): the CN inequality 1.1, Busemann convexity 2.1, normed spaces 6.2 (for V2).
- **GlobalNumberFields** (Completed): Layer 0 (places, the product formula) and Layer 6 (strong approximation), through the base.
- **SubspaceTheorem** (main): 0.1–0.2 (absolute values above a place, the local extension formula), for T5(a).
- **DiophantineApproximationAndTranscendence** (main): 2.5, the `normAbs` adapter, through the base.
- **Mathlib:**
  - `riesz_extension` and `exists_extension_of_le_sublinear` (T8(a));
  - `InnerProductSpace.ofNorm` (V2);
  - `Ultrafilter` (T5(b), V2);
  - `Polynomial.gaussNorm` and `MvPowerSeries.gaussNorm` (T8(b));
  - the number-field Minkowski bound used by AP 2.3.
- **Tau Ceti:**
  - `TauCeti.CoordTensor` and `TauCeti.asymptoticSpectrum` (the base's carriers);
  - `TauCeti.softMaximum`;
  - `AddMonoidAlgebra.gaussNorm` with `AddMonoidAlgebra.gaussNorm_mul`;
  - `TauCeti.IsCATZeroSpace` and `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`.

## Consumers

- **Later roadmaps on one arithmetic price:** the filed text says they consume T3–T8 and T13–T18. None is filed yet.
- **The continuation of SpectralPointsOfPlacedTensors** announced there under "Not in this roadmap" (insertion of a party, curvature of price spaces, CAT(0) extensions). It cites V1 and V2 from here.
- **Existing roadmaps that could cite this one** (nothing is edited there):
  - AsymptoticSpectra 1.2 and Layer 3: T10(c) and T18;
  - SpectralPointsOfPlacedTensors 9.2: T18(c), which settles which side of the four-point criterion holds over subfields of ℂ;
  - the base, AP 9.3(d) and Layers 11–12: T17 makes its statements about geometric prices non-vacuous;
  - CATZeroSpaces after 6.2: V2;
  - GlobalNumberFields Layer 0: T3–T5 and T17, which reduce to the product formula on tensors with all legs at one point.

## Sources

| id | work | locators | licence / status | used for |
|---|---|---|---|---|
| OAI26lib | OpenAI, formal library, openai/math folder lean/OAI, commit d8a83e9 | module paths per target above; Global.lean fetched | author-page (Apache-2.0), certified | routes of T1–T18, V1, V2 |
| ATG | OpenAI, *Arithmetic tensor geometry*, preprint, 11 Dec 2026 | Theorem 8.1 (p. 27) | author-page, certified | T12 (sharper form, not stated) |
| ACT | OpenAI, *Adelic comparison for tensors and Hodge filtrations*, preprint, 11 Dec 2026 | Theorem A.1 (3) (p. 6); Lemma A.6 (p. 12) | author-page, certified | analogues for T8, T16, T17 |
| OAI26 | OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, preprint, 24 Nov 2026 | Theorem 1.1 (p. 2); Theorem 1.2 (p. 3); Theorems 3.1, 4.3 (Section 1.3, pp. 3–4) | author-page, certified | analogues for T18, V1, V2 |
| FritzVS2 | T. Fritz, *Abstract Vergleichsstellensätze for preordered semifields and semirings II*, arXiv:2112.05949v5 | Theorem 2.4 (p. 10) | open-repository, certified | lead for T9(b) |

All entries are recorded in `packages/ArithmeticTensorPricesPartII/sources.toml`. The preprints are unrefereed and support no statement. The library is machine-written and unrefereed. It supports the routes to the depth each target records.

The classical facts the filed text names are in the pinned libraries, so no classical text is needed:
- the M. Riesz extension and Hahn–Banach theorems: Mathlib `riesz_extension`, `exists_extension_of_le_sublinear`;
- the Jordan–von Neumann theorem: Mathlib `InnerProductSpace.ofNorm`;
- Strassen's duality theorem: through AsymptoticSpectra 1.2.

Every text needed could be read legally, and no needs-references request was written.

## Risks

- **The roadmap rests on a machine-written library.** Every existence target (T13–T18, V1, V2), and most implications, rely for their proofs on OAI26lib. That library is unrefereed and was followed only partly; for T13, about 30 % of 24,100 lines was read. Lean's kernel accepted it, according to the filer. But each target needs an "elementary translation" from the library's definitions to those of the base and of SP: complex restriction matrices against dyadic heights, the library's price structures (for instance `ColdPrice`) against AP 8.4–8.5, and Gaussian-integer against integer errors. The design must state and check each translation. A wrong identification would make a target unsupported, even though the library compiles.
- **Size.** The cited folders are large. Transcendence/Tensor has 157 files and about 1.8 MB, of which Transcendence/Tensor/Diagonal has 75 files and about 0.9 MB. Transcendence/Schanuel has 880 files and about 7.2 MB, of which T16 uses a part. ExtendedRiemannHypothesis/Price has 60 files and about 0.34 MB, ABC/Cost 46 files and about 0.21 MB, and lean/OAI/LinearAlgebra/SpectralBooks 840 files and about 3.7 MB. The library is built on Lean v4.34.1 with its own carriers; the pinned toolchain is v4.37.0-rc1, and the carriers are Tau Ceti's `CoordTensor`. Layers T13–T16 sit far above the present libraries. `Suggested.lean` will be able to state only some headlines. Candidates are T8(a), V2, T9 and T13 on `CoordTensor` with simple definitions; T13–T18 need the base's definitions.
- **The base and SP are not merged.** The base's design is under its second review (#36511), and SP's package is under review (#36530). Their section numbers may still change. The numbering table above must be re-checked against the then-current `design/plan.json` of both before the design cites them. This roadmap must merge after both.
- **Ownership boundary with the announced SP continuation.** V1 and V2 are owned here because no roadmap states them and T14 and T16 need them. The SP continuation must cite them, not restate them. SP also lists limits of price systems and invariance under field extension as unowned. The compactness and field-transfer steps of T5(b), T16 and T18 need forms of them, which the design states here.
- **Constants and units.** T6, T13 and T15(b) carry the library's explicit constants. T6–T8 are in natural units, against bits elsewhere. The design must keep the constants exactly or re-prove them, and convert units consistently with the base's Conventions.
- **Vacuity.** The filed T10(a) is vacuous once T13 holds, and is demoted to a remark. The conditional T12 is discharged by T14(c), so it is not vacuous. No other target is conditional on a hypothesis this roadmap refutes.
- **No refereed source for the main results.** Apart from the classical tools in Mathlib and the lead FritzVS2, every result here has only the library and unrefereed manuscripts as sources. Reviewers who want a published locator for each statement will find none for T13–T18.
