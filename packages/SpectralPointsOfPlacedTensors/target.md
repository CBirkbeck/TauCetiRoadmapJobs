Verdict: design
Name: SpectralPointsOfPlacedTensors
Base: none
Owner: none

## Scope

The roadmap puts the legs of tensors at sites of a pseudometric space and studies the geometric calculus that every point of Strassen's asymptotic spectrum of tensors carries once that is done. It rests on no existence hypothesis. Its objects are:

- placed tensors and their grouped tensors;
- prices: nonnegative multiples of log₂ of a spectral point, each with a wire pseudometric and a shared-bit price on every set of parties;
- price systems on a pseudometric space;
- the upper price, the asymptotic cost of buying a placed tensor from networks of wires.

Its main theorems are:

- strict comparison and border restriction over every field;
- the normalisation lemma for prices;
- the rules of the upper price, including the half-perimeter width of a closed path;
- the shared-bit laws (monotonicity, the copying inequality, intersecting submodularity, the triangle bound);
- a characterisation of the first intrinsic volume of finite point sets by five laws;
- the four-point criterion. The crossing of two wires on four parties has cheap exact resolutions over a field K exactly when the wire pseudometric of every spectral point on four parties over K satisfies Gromov's four-point condition.

This is a new roadmap, not a Part II. No roadmap on main, in an open roadmap pull request or among the board packages develops spectral points of tensors as geometric objects. AsymptoticSpectra is the closest. It owns the abstract duality and the tensor instance, and this roadmap builds on it without continuing it: it adds a new kind of object (placed tensors, prices, price systems, wire systems), not further results about AsymptoticSpectra's objects in its own direction.

**What no roadmap owns today.** `roadmaps grep` over main and every open roadmap pull request finds:

- no match for "price system", "upper price", "placed tensor", "crossing tensor", "intersecting submodular" or "moment polytope";
- "quantum functional" and "support functional" (in the tensor sense) only in the list of things AsymptoticSpectra does not treat;
- "subrank" only in AsymptoticSpectra, which owns the abstract asymptotic subrank and lists the asymptotic subrank of tensors as not treated;
- "Positivstellensatz" in the tensor sense only in the same list, where "the Positivstellensätze of Becker and Schwartz, Fritz and Vrana" are excluded.

Board packages: none of the 1667 package folders plans these objects. The two open targets that name them are consumers (see Consumers). The pinned Tau Ceti has the coordinate tensors, restriction, tensor rank, approximate decompositions and border rank (`TauCeti.CoordTensor`, `TauCeti.CoordTensor.restrictLE`, `TauCeti.CoordTensor.tensorRank`, `TauCeti.CoordTensor.HasBorderDecomposition`, `TauCeti.CoordTensor.borderRank`). It also has Strassen preorders and the asymptotic spectrum (`TauCeti.IsStrassenPreorder`, `TauCeti.asympLE`, `TauCeti.asymptoticSpectrum`). It has nothing on prices, wires or placements. Mathlib has `Metric.gromovProduct`, `SeparationQuotient`, `SymmetricPower` and `MvPolynomial.funext`, and nothing on asymptotic spectra.

**Owners that exist and are cited, not restated.**

- AsymptoticSpectra owns:
  - Strassen preorders, the asymptotic preorder and the duality theorem (1.1–1.2);
  - compactness of the spectrum and abstract rank (1.3);
  - `CoordTensor`, direct sum, Kronecker product, restriction, tensor rank and the Strassen preorder of restriction (3.1);
  - flattening ranks as spectral points, and matrix rank as the only spectral point on two parties (3.2);
  - the matrix multiplication tensor `mmTensor F n`, which is the triangle of three wires of level n (3.3).
- BilinearComplexityAndBorderRank owns approximate decompositions and border rank on any nonempty finite set of parties (2.1), the three-party interpolation (2.2) and the tensor W with rank 3 and border rank 2 (2.3).
- IntegralGeometryOfConvexBodies owns:
  - the intrinsic volumes and their independence of the ambient dimension (1.2–1.3), and lower-dimensional bodies (1.4);
  - continuity (2.1) and monotonicity (5.2);
  - V₁ as a multiple of the mean width (5.3), and zonotopes (5.4).
- MeanWidthAndCauchyFormulas owns the real support function (§1.1) and the mean width (§3.1).
- MatroidOptimization owns submodular set functions on a finite type (Conventions, "Set functions"; 4.1), through Tau Ceti `TauCeti.IsSubmodular`.
- SidonSetsAndLinearEquations §4.2 owns Behrend-type sets for convex equations, including x + z = 2y. It is needed only if the design takes the Behrend route for the triangle restriction (see S3 below).
- CATZeroSpaces is cited for two conventions only and is not used: pseudometric rather than metric (Conventions), and the wording of Gromov's four-point condition (§1.3, Examples).

**The supplier sections the filing proposes, (U1)–(U8), and where each goes.** The filing proposes eight new sections in four existing roadmaps. Each new section in a roadmap on main would re-open that roadmap's declared scope. Most of them are short and are first needed here. This brief therefore assigns them as follows, and the design should leave no plan gap unless it finds a reason the brief missed.

- (U1) Grouping legs along a map of finite party types, padding, labels Δ_S(q) and wires E_ab(q): **owned here** (S1 below). AsymptoticSpectra 3.1 works on one fixed party type and has no maps of party sets. Both sibling targets already cite this roadmap's §1 and Notation for grouped tensors.
- (U2) Strict comparison for Strassen preorders: **owned here** (S2), stated for every Strassen preorder in AsymptoticSpectra's sense, with tensors as the instance. AsymptoticSpectra excludes Fritz's Positivstellensatz by name, so adding it there would re-plan that roadmap. The statement is published (see the correction to §2(b) below).
- (U3) The triangle restriction or degeneration: **owned here** (S3). AsymptoticSpectra lists the asymptotic subrank of tensors as not treated.
- (U4) Support functionals and quantum functionals: **not planned here, and §13(c) is deferred**. CVZ23 Corollary 3.31 proves that quantum functionals are spectral points for every number of parties over ℂ. The proof runs through moment polytopes, entanglement polytopes, Kronecker coefficients and the quantum marginal problem, which are far above the pinned libraries, and no roadmap or target plans them. §13(a)–(b) need none of this (see T13).
- (U5) Degeneration of arbitrary tensors: **absorbed into T3**. A degeneration over K[X] of degree h exhibits T as the value at X = 0 of a polynomial curve of restrictions of S (after one party's matrix absorbs X^(−h)). So T lies in the Zariski closure of the restrictions of S over the infinite field K(X), and T3(b) applies. Border rank needs only BilinearComplexityAndBorderRank 2.1 (`IsBorderDecomp`, on the Tau Ceti carrier `CoordTensor.HasBorderDecomposition`). No new section of BilinearComplexityAndBorderRank is needed.
- (U6) Intersecting submodular set functions on the finite subsets of an arbitrary type: **owned here** (S6). This is a definition and three short lemmas.
- (U7) W(S) = V₁(conv S) for finite point sets: **owned here** (S7). It is a definition plus corollaries of IntegralGeometryOfConvexBodies 1.3, 1.4, 2.1, 5.2, 5.3 and MeanWidthAndCauchyFormulas §§1.1, 3.1.
- (U8) Density of triangle support functions: **owned here** (S8).

**Corrections to the filed text.**

- *§2(b) rests on a published theorem.* The filing flags strict comparison as resting on the unrefereed manuscript alone. It does not. Fri21 Corollary 2.18 (final assertion, pp. 9–10) applies to every Strassen preordered semiring in the sense of Fri21 Definition 2.4, which tensors with at least two parties are. It says that if f(Y) > f(X) at every monotone homomorphism, then zX + w ≤ zY + w for some nonzero z, w. The rest is a few lines:
  - since cY is not below 0, the Archimedean axiom gives q with w ≤ q·zY;
  - trading the inequality q times gives c′X ≤ c′Y for the nonzero c′ = q·z·(something nonzero), as in the closing lines of the proof of OAI26 Lemma 2.2;
  - induction gives c′X^m ≤ c′Y^m, and ⟨1⟩ ≤ c′ ≤ ⟨R(c′)⟩ gives X^m ≤ R(c′)·Y^m.

  Fri21 Theorem 2.6 restates the duality form of Strassen's theorem, which goes back to Str88 Corollary 2.6. Str88 Theorem 2.4 is the Stone–Kadison step behind it. So §2(b) is classical, and the target has no exception left.
- *§3(a) is published over every field.* CHNVZ25 Theorem 2.2 and Corollary 2.4 work over an arbitrary field, with the Zariski closure defined by polynomial functions over that field. Every spectral point is an admissible functional in the sense of CHNVZ25 Definition 2.1 and equals its own regularization. §3(b), the descent through profiles from an extension field, is not in CHNVZ25. Its route is complete as filed, and the brief checked it.
- *The triangle bound of §10(d).* Str87 proves the degeneration form, not a restriction. Corollary 6.7 (p. 439) gives ⌈3h²/4⌉ ≤ Q̲(⟨h,h,h⟩), through Lemma 6.5 (pp. 437–438: a combinatorial degeneration from integer weights a_ij + b_jk + c_ki that vanish on a diagonal Φ and are positive off it) and Theorem 6.6 (p. 438, Φ = {i + j + k = q}). With T3(b) this gives F(⟨⌈3h²/4⌉⟩) ≤ F(⟨h,h,h⟩) at every spectral point on three parties, and hence 2δ({a,b,c}) ≤ d(a,b) + d(b,c) + d(c,a), with no Behrend set at all. The filed restriction with Behrend sets (U3) is also elementary and correct as written: kept pairs j − i ∈ B, k − j ∈ B, k − i ∈ 2B force equal steps, each kept triple is determined by any of its pairs, and indices stay below n when i and the step are below ⌊n/3⌋. The design picks one route. The weight route has no supplier beyond T3 and a citable classical source. The Behrend route needs SidonSetsAndLinearEquations §4.2 and gives a genuine restriction.
- *Generality of §11.* The theorem holds in every real inner product space, not only finite-dimensional ones. For finite S ⊆ C every step of the route takes place in the affine span of S: the blow-up at a relative interior point of conv S uses only the directions of that span, and W is computed in any linear isometric copy of the span (S7). The design states this general form, with the finite-dimensional case as a Check.
- *§13(b) needs no support functional.* It is a statement about numbers. The values q on ⟨q⟩ and q^(θ_x + θ_y) on E_xy(q) are matched by a weight vector θ in the probability simplex exactly when the half perimeter of d_F is 1. Strassen's support functionals (Str91 Sections 2–4) are background for a remark only.
- *A Check that cannot stay as filed.* The §12 Check "the least number is 3 or 4" (square terms needed for X₂ over ℚ) is not a definite fact. The design computes the number or drops the Check.

**Boundaries (not in this roadmap).**

- *A later roadmap on spectral points of placed tensors* (unfiled; the filing lists its contents) holds:
  - limits of price systems and invariance under field extension (published as Str88 Theorem 3.10, p. 126; OAI26 Lemma 2.3 is the price form);
  - insertion of a party on a segment, convexity of prices along segments, and the shifted crossing decomposition;
  - geodesic and CAT(0) extensions, the curvature of price spaces and the tensor-free metric theorem;
  - duality between prices and the upper price, and closedness of upper-price sublevels;
  - three-site prices over fields other than ℂ, price systems on the line, and the four-point-defect equivalences on Euclidean spaces.

  §13(c), the three-site price systems over ℂ built from quantum functionals, joins that list until some roadmap owns quantum functionals.
- *Arithmetic prices* (valued fields, number fields, two errors) belong to the open targets ArithmeticTensorPrices and ArithmeticTensorPricesPartII, which consume this one.
- *The existence theorems of the source collection* (OAI26 Theorem 1.1, Theorem 1.2, Parts II–III: spectral flats, Euclidean prices on Hilbert space) are stated nowhere here. This roadmap is independent of whether they hold.
- Not treated either: Strassen's support functionals, quantum functionals, moment polytopes, the laser method, and asymptotic subrank beyond the triangle bound.

**Conventions the design keeps** (as filed):

- K is an arbitrary field unless a target says otherwise. T8 and T9 take K infinite. Nothing here works only over ℂ once §13(c) is deferred.
- Tensors are `CoordTensor` of AsymptoticSpectra 3.1 on a finite type of parties.
- Prices are evaluated on nonzero tensors only; a formal version may give the zero tensor a junk value, following AsymptoticSpectra (Conventions, "Junk values") and BilinearComplexityAndBorderRank (Conventions, "Parties").
- Logarithms are to base 2.
- Sites form a pseudometric space, and points at distance 0 are not identified.
- W is never called mean width: MeanWidthAndCauchyFormulas §3.1 uses that name for a dimension-dependent multiple of V₁.

**Numbering for consumers.** The sibling targets cite this roadmap by its filed numbers: §1, §4, §5, §7, §12, the Notation and (U7). The design keeps a correspondence table from the filed §§1–13 and (U1)–(U8) to its own section ids, so that those designs can cite it.

## Final targets

Ids: T1–T13 are the filed §§1–13, and S1–S8 are the supplier pieces owned here (filed (U1)–(U8); there is no S4 or S5). The filed layers are a reasonable first cut. The design derives its own layers from the dependencies and names them by their mathematics. Two dependencies the filed order hides:

- T8 (symmetric tensors) is used by T9 and rests only on the span lemma of T3. It can sit in the first layer.
- S7 and S8 are convex geometry used only by T11.

Throughout, J is a finite set of at least two parties, X is a pseudometric space, and "spectral point on J over K" means an element of `asymptoticSpectrum` (AsymptoticSpectra 1.2) for restriction on `CoordTensor K J` (3.1).

**S1. Maps of party sets, labels and wires** (filed (U1); proved here).

- *Grouping.* For a map σ : I → J of finite party types and a tensor T on I, the grouped tensor σ_*T on J merges the legs in each fibre into one leg whose index set is the product of theirs, in a fixed order of the fibre, and gives every party outside the image dimension 1. Padding is the injective case.
- *Properties of grouping.* σ_* preserves restriction, Kronecker products and sums of one format, and preserves direct sums up to ≈. Also (τ∘σ)_* ≈ τ_*∘σ_*, and the flattening rank of σ_*T across S equals that of T across σ⁻¹(S).
- *Labels and wires.* For nonempty S ⊆ J, Δ_S(q) carries one q-valued label shared by the parties of S and has dimension 1 elsewhere; E_ab(q) = Δ_(a,b)(q) for a ≠ b. They satisfy:
  - Δ_S(q) ⊗ Δ_S(q′) ≈ Δ_S(qq′);
  - Δ_S(q) ≤ Δ_S(q′) for q ≤ q′;
  - Δ_S′(q) restricts to Δ_S(q) for nonempty S ⊆ S′;
  - a product of wires has flattening rank across a cut equal to the product of the levels of the wires the cut separates;
  - Δ_J(q) is the unit tensor ⟨q⟩;
  - mmTensor F n ≈ E_ab(n) ⊗ E_bc(n) ⊗ E_ca(n) after grouping (AsymptoticSpectra 3.3).
- *Placed tensors.* For a set X of sites, a placed tensor is a tensor T on a finite leg type I with x : I → X. T_x is the grouped tensor on the finite set x(I), padded to any finite S ⊇ x(I). Placed tensors with the same legs, leg dimensions and placement are of one format.

**T1. Restriction calculus and multiplexing** (filed §1; proved here). Over any commutative ring:

- (a) Restriction on a fixed finite party set is a preorder compatible with ⊗ and with grouping. Summing a leg against a fixed vector, and contracting two legs at one party, are restrictions.
- (b) Moving a leg of dimension q from party a to party b gives a restriction of T ⊗ E_ab(q), and conversely.
- (c) A sum of finitely many tensors of one format on a nonempty party set is a restriction of their direct sum.
- (d) Multiplexing. If U₁, …, U_m are tensors of one format on J, each a restriction of T, then U₁ + ⋯ + U_m ≤ T ⊗ Δ_J(m). If the restriction matrices agree at every party outside a nonempty S ⊆ J, then even U₁ + ⋯ + U_m ≤ T ⊗ Δ_S(m).

Source of (d): OAI26lib, context only. (a)–(c) are used throughout OAI26 Section 2.

**S2. Strict comparison** (filed (U2) and §2(b); classical). Let ≤ be a Strassen preorder (AsymptoticSpectra 1.1) and a, b with b not below 0. If φ(a) < φ(b) for every φ in the asymptotic spectrum, there is a natural number k with aⁿ ≤ k·bⁿ for every n ≥ 1.

- Locators: Fri21 Corollary 2.18 (final assertion) with Definition 2.4; Str88 Corollary 2.6 and Theorem 2.4; OAI26 Lemma 2.2 (pp. 9–10) states the tensor case with this conclusion. The route is the correction above.
- The design states the hypothesis exactly as Fri21 needs it. Fri21's semirings satisfy the semiring laws exactly; AsymptoticSpectra's hold up to ≈ and pass to the class semiring `TauCeti.IsStrassenPreorder.Classes`. The design also checks that "nonzero" in Fri21 corresponds to "not below 0" here.

**T2. Spectral points of tensors** (filed §2). For a finite J with at least two parties:

- (a) Every spectral point F on J satisfies 1 ≤ F(T) ≤ R(T) for nonzero T and is constant on ≈-classes. The spectral points on J form a nonempty compact set in the topology of pointwise convergence, and they include the flattening rank across every nonempty proper subset of J. These are AsymptoticSpectra 1.2, 1.3 and 3.2 for restriction.
- (b) If X, Y are nonzero tensors on J with F(X) < F(Y) for every spectral point F on J, then X^⊗m ≤ k·Y^⊗m (k copies in direct sum) for some k ≥ 1 and every m ≥ 1. This is S2 for restriction; nonzero tensors are at least ⟨1⟩ (AsymptoticSpectra 3.1, Archimedean item).

**T3. Zariski closure and border restriction** (filed §3, with (U5) absorbed; proved here, with a classical form of (a)).

- (a) *Fixed format.* Let F be a spectral point on J over K and A a set of tensors of one format with F ≤ b on A. Then F ≤ b on every nonzero tensor of the Zariski closure of A in the coordinate space. The same holds for a price at a fixed placement (T4). Locators: CHNVZ25 Theorem 2.2 and Corollary 2.4; OAI26 Lemma 2.1 (p. 9).
- (b) *Border restriction over an extension.* Let S, T be tensors on J over K and E ⊇ K a field. Suppose T lies in the Zariski closure, over E, of the set of restrictions of S by matrices over E. Then F(T) ≤ F(S) for every spectral point F on J over K. Route (filed): first the span lemma; then expand the n-th power of a restriction by profiles, each profile being a multiset of n entry positions per party. The profile tensors are restrictions of S^⊗n by 0/1 matrices over K, and there are polynomially many in n. Finally, a K-vector in the E-span of K-vectors lies in their K-span.
- (c) *Consequences.*
  - If T is a degeneration of S over K[X] of degree h (matrices over K[X] send S to X^h·T plus higher terms), then F(T) ≤ F(S).
  - F(T) is at most the border rank of T (BilinearComplexityAndBorderRank 2.1, `IsBorderDecomp`). In particular F(W) ≤ 2 for every spectral point on three parties (2.3 there).
  - A combinatorial degeneration in the sense of Str87 Lemma 6.5 is a degeneration.
- Locators for (c): CVZ23 Remark 1.2 (degeneration over an arbitrary field, and asymptotic equivalence with restriction); CVZ19 Theorem 1.1.8.

**T4. Prices and the normalisation lemma** (filed §4; proved here). A *price* on J is a real function H on nonzero tensors on J such that:

- it is monotone under restriction and additive under ⊗;
- it has a sum constant c ≥ 0: H(T + U) ≤ max(H(T), H(U)) + c whenever T, U and T + U are nonzero and of one format.

For nonempty S ⊆ J, δ_H(S) = H(Δ_S(2)) is the shared-bit price of S, and δ_H(J) is the scale. The wire function is d_H(a,b) = δ_H({a,b}) for a ≠ b and 0 on the diagonal, and H(T; x) = H(T_x).

- (a) *Normalisation.* If δ = δ_H(J), then H(Δ_J(q)) = δ·log₂ q. If δ = 0 then H ≡ 0. If δ > 0 then 2^(H/δ), extended by 0 at the zero tensor, is a spectral point on J. Conversely c·log₂ F is a price with sum constant c for every spectral point F and every c ≥ 0.
- (b) *Laws.* For nonempty S ⊆ J:
  - H(Δ_S(q)) = δ_H(S)·log₂ q, and δ_H({a}) = 0;
  - d_H is a pseudometric;
  - diam(S) ≤ δ_H(S) ≤ the d_H-length of any finite tree on parties of J whose vertices include S;
  - transport: |H(T; x) − H(T; y)| ≤ Σ_i d_H(x_i, y_i)·log₂ q_i;
  - a nonzero tensor with all legs at one party has price 0.
- (c) *Subsets.* For S ⊆ J with at least two parties, T ↦ H(T padded to J) is a price on S of scale δ_H(S).
- (d) *Ordinary sums.* For nonzero T₁, …, T_m of one format with legs in S, δ_H(S) > 0 and nonzero sum, H(Σ T_i) ≤ δ_H(S)·log₂ Σ_i 2^(H(T_i)/δ_H(S)) ≤ max_i H(T_i) + δ_H(S)·log₂ m. Cancellation is allowed.

Locators: OAI26 Section 2.2, displays (2.1)–(2.3) and the paragraph on normalisation on subsets (pp. 7–9). (a) in the form with a sum constant is in OAI26lib.

Brief's note on the route of (a): the n + 1 blocks of (T ⊕ U)^⊗n occupy disjoint coordinates. Every partial sum is therefore nonzero, and the sum constant applies along a balanced tree of depth ⌈log₂(n + 1)⌉.

Checks to keep:

- a flattening rank across a nonempty proper cut has the cut pseudometric as wire function, and its log₂ is a price with sum constant 1;
- the average of the log₂ flattening ranks across two cuts has no sum constant;
- the square example (OAI26 Section 1.1, pp. 2–3). The geometric mean of the ranks across the two midlines is √2 on a horizontal and on a vertical binary wire but 3, not 2√2, on their direct sum.

**T5. Price systems** (filed §5; proved here). A price system on X over K consists of:

- a price H_S on S for every finite S ⊆ X with at least two points;
- the zero function on every singleton;

subject to compatibility under padding (H_S′(T padded) = H_S(T) for S ⊆ S′) and H_(a,b)(E_ab(2)) = d(a,b) for a ≠ b. Then:

- (a) The laws of T4(b) and T4(d) hold with the metric of X, with trees having vertices anywhere in X. Legs move at no cost between points at distance 0.
- (b) *Finite models.* c·log₂ F(· padded to J) is a price system on (J, c·d_F). Every price system on a finite X with δ(X) > 0 arises in this way.
- (c) *Constructions.* Rescaling; pull-back along a distance-preserving map (by grouping, S1); restriction to a subset; passage to the metric quotient (Mathlib `SeparationQuotient`).
- (d) Price embeddings, and their composition.

Checks: two points at distance ℓ > 0 carry exactly one price system, ℓ·log₂ of matrix rank (AsymptoticSpectra 3.2); a point carries only the zero system. Locator: OAI26 Section 2.2, the definition of a spectral space (p. 8), which is the same notion over a metric space.

**T6. The slice inequality** (filed §6; proved here). Let u be a party, B and C disjoint finite party sets not containing u, and T a tensor on {u} ∪ B ∪ C. Then T ≤ T^(C→u) ⊗ T^(B→u), by one linear map at u and identities elsewhere. Hence H(T) ≤ H(T^(C→u)) + H(T^(B→u)) for every price and every price system.

The brief checked the route: the slices of the product are column-times-row products of slices of T and span V_B ⊗ V_C, which contains every slice of T. Source: OAI26lib, context only.

**T7. Wire systems and the upper price** (filed §7; proved here). Definitions, all for nonzero placed tensors over any field:

- A wire system in X is a finite family of wires, each with two endpoints in X and a finite alphabet. Its tensor is the product of the E_ab(|A|), and its cost is Σ d(a,b)·log₂|A|.
- An exact supply of cost p is a restriction from such a tensor on a finite site set containing x(I) and the endpoints; auxiliary sites get one-dimensional outputs.
- A short supply of cost p with r bits is a sum of at most 2^r placed tensors of the same format, each with an exact supply of cost p.
- UP(T, x) is the infimum of p ≥ 0 such that for every ε > 0 and all large n, the n-th power has a short supply of cost (p + ε)n with εn bits.
- A width of A ⊆ X is a w ≥ 0 with UP(Δ_S(q)) ≤ w·log₂ q for all nonempty finite S ⊆ A and all q.

Rules (R1)–(R10):

- (R1) Monotone under restriction.
- (R2) Contraction along maps that multiply distances by at most c.
- (R3) Subadditive under ⊗; homogeneous on powers.
- (R4) Rank-one tensors cost 0.
- (R5) A wire costs at most d·log₂ q; so do moving or contracting a leg.
- (R6) Blocks.
- (R7) Multiplexing at a width.
- (R8) Sums, in Kraft and soft-max form.
- (R9) The format bound; every finite set has a width.
- (R10) On two sites, UP(T) = d(a,b)·log₂ rank(T). The lower bound comes from integrating log flattening ranks over the cuts {d(a,·) ≤ r}.

Statement and route as filed. Source: OAI26lib (folder Tensor/Price), context only; (R10) is elementary. Check: E_ab(2) has upper price d(a,b).

**T8. Symmetric tensors** (filed §8; classical, proved here). For |Z| = N and n ≥ 1:

- (a) dim Sym^n(K^Z) = C(n + N − 1, N − 1) ≤ (n + 1)^N.
- (b) For infinite K, Sym^n is spanned by the powers v^⊗n.
- (c) Any element of the span of a set of n-th powers is a combination of at most C(n + N − 1, N − 1) of them.
- (d) For infinite K and c : K → K^Z polynomial with c(z) ∈ A for z ≠ 0, c(0) is in the Zariski closure of A, and c(0)^⊗n is a combination of at most C(n + N − 1, N − 1) powers c(z)^⊗n with z ≠ 0.

Mathlib: `SymmetricPower`, `MvPolynomial.funext`.

**T9. Half-perimeter width of a closed path** (filed §9; proved here). For K infinite and points f₀, …, f_n of X (n ≥ 1) with closed-path length L, the number L/2 is a width of {f₀, …, f_n}. In particular UP(Δ_(a,b)(q)) = d(a,b)·log₂ q (with R10), and three points have width half their perimeter.

The route is as filed (an acceptance indicator with an exact supply, local weights z^E, T8(d), then R3, R8, R6). The brief checked the telescoping identity that turns E into Σ_i (β_i − β₀)² on accepted configurations. Source: OAI26lib, context only.

**S6. Intersecting submodular set functions** (filed (U6); proved here). For f on the finite subsets of an arbitrary type, intersecting submodularity (f(A ∪ B) + f(A ∩ B) ≤ f(A) + f(B) whenever A ∩ B ≠ ∅) is equivalent to diminishing increments: f(A ∪ {z}) − f(A) ≤ f(I ∪ {z}) − f(I) for nonempty I ⊆ A and z ∉ A. It is closed under sums and nonnegative multiples, and every function satisfying `TauCeti.IsSubmodular` satisfies it. Check: the length of the spanned subtree in a finite metric tree is intersecting submodular but not submodular.

**T10. Shared-bit laws** (filed §10; proved here). Let H be a price system on X over any field, with shared-bit price δ and δ(∅) = 0.

- (a) δ is monotone.
- (b) *Copying inequality.* Let I ⊆ X be finite and nonempty, z ∉ I, and T a nonzero placed tensor with a q-dimensional leg at each site of I, vanishing unless these legs carry a common index. Let T′ be T with one more such leg at z carrying a copy of that index. Then H(T′) ≤ H(T) + (δ(I ∪ {z}) − δ(I))·log₂ q.
- (c) δ is intersecting submodular (S6).
- (d) *Triangle bound.* 2δ({a,b,c}) ≤ d(a,b) + d(b,c) + d(c,a). So copying a label from {a,b} to z costs at most (d(a,z) + d(z,b) − d(a,b))/2 per bit.

The same laws hold for one spectral point on a finite party set with its wire pseudometric (T5(b)). The route of (b) is as filed: coefficient extraction with the shared L-label over an infinite extension E, two specialisations by site-local quadratic weights, then T3(b) in place of OAI26's appeal to Lemma 2.3, and a limit over powers. (d) uses S3 with T3.

Locators: OAI26 Proposition 5.2 (pp. 23–24) and the triangle bound after it (pp. 24–25); Str87 Corollary 6.7 for (d). Checks: in a finite metric tree, the spanned-subtree length satisfies (a), (c) and (d) (the last with equality) and fails submodularity on disjoint pairs, as every price system does.

**S3. The triangle bound's tensor input** (filed (U3); classical). There are two routes. Either suffices for T10(d); both work over every field.

- (i) *Degeneration (Str87).* For h ≥ 1, the unit tensor ⟨⌈3h²/4⌉⟩ is a combinatorial degeneration of ⟨h,h,h⟩ = mmTensor F h. The diagonal is Φ = {(i,j,k) : i + j + k = q}, with the weights of Str87 Theorem 6.6 and Lemma 6.5 (pp. 437–438). Hence F(⟨⌈3h²/4⌉⟩) ≤ F(⟨h,h,h⟩) for every spectral point on three parties (T3).
- (ii) *Restriction (Behrend).* For n ≥ 3 and B ⊆ {0, …, ⌊n/3⌋ − 1} free of solutions of x + z = 2y other than x = y = z, ⟨n,n,n⟩ restricts to a unit tensor of size ⌊n/3⌋·|B|. With SidonSetsAndLinearEquations §4.2 that size is n^(2−o(1)).

**S7. The first intrinsic volume of finite point sets** (filed (U7); proved here from suppliers). For a nonempty finite S in a real inner product space, W(S) is V₁ of the convex hull of the image of S under a linear isometry of its span onto some `EuclideanSpace ℝ (Fin d)`. It is independent of the choice (IntegralGeometryOfConvexBodies 1.3). Properties:

- W is monotone (5.2 there) and invariant under affine isometric embeddings;
- W is additive under Minkowski sums of hulls (5.3 there with MeanWidthAndCauchyFormulas §3.1) and Hausdorff continuous (2.1 there);
- W of a segment is its length and W of a triangle is half its perimeter, in every dimension (1.3–1.4 and 5.4 there);
- W is a dimensional constant times the spherical mean of the support function (5.3 there).

The Gaussian formula of OAI26 Section 5.2 is optional, a Check at most.

**S8. Triangle support functions are dense** (filed (U8); classical). The support functions of triangles in ℝ^D, degenerate ones included, span a uniformly dense subspace of C(S^(D−1)). The route is that of OAI26 Lemma 5.4 (p. 26), through Mathlib's Riesz–Markov–Kakutani and Hahn–Banach theorems. The statement traces to Schneider's triangle theorem, as recalled in SS07 pp. 2–3 (with the approximation criterion for support functions on p. 2 and Theorem 2, pp. 3–4).

**T11. The first intrinsic volume from five laws** (filed §11, generalised; proved here). Let E be a real inner product space, C ⊆ E convex, and δ a real function on the finite subsets of E. Suppose δ is monotone and intersecting submodular, and on C satisfies:

- (i) joint convexity: δ({(1 − t)p_k + t·p′_k}) ≤ (1 − t)·δ({p_k}) + t·δ({p′_k}) for every nonempty finite family of pairs in C × C and every t ∈ [0, 1];
- (ii) δ({a,b}) = ‖a − b‖;
- (iii) δ({a,b,c}) ≤ (‖a − b‖ + ‖b − c‖ + ‖c − a‖)/2.

Then δ(S) = W(S) for every nonempty finite S ⊆ C.

The route has seven steps, as filed: hull invariance; blow-up at a relative interior point; subadditivity under Minkowski sums; segments; triangles; density (S8); and the inhomogeneous step 7. Locators: OAI26 Theorem 5.3 (pp. 25–26) for steps 1 and 3–6, for the whole space with homogeneous prices. The convex-set form and steps 2 and 7 are in OAI26lib (file EuclideanPrice.lean states the five laws on a convex patch), context only.

Checks:

- W satisfies the five laws on every convex C.
- The diameter fails intersecting submodularity.
- The equilateral-triangle-with-centre example shows (i) is needed. The brief checked it: the star tree with legs 1/2, 1/2, 1/2 and 1/√3 − 1/2 reproduces all six distances, meets (iii) with equality, and gives 1 + 1/√3 ≈ 1.577 on all four points, where W = 3/2.
- New: intersecting submodularity and (iii) alone give only δ ≤ 2 on the four vertices of a regular tetrahedron of side 1, where W = 6·(π − arccos(1/3))/(2π) ≈ 1.8245. The upper bound therefore genuinely uses (i).

Optional corollary: with T10, a price system on a convex subset of a Euclidean space whose shared-bit price is jointly convex there has δ = W.

**T12. The crossing tensor and the four-point criterion** (filed §12; proved here). Parties 1, 2, 3, 4.

- X_w is the product of the w-bit wires 1–3 and 2–4.
- Y₁ is the product of the binary wires 1–2 and 3–4, and Y₂ that of 2–3 and 4–1.
- A square term of widths (u, v) is a restriction of Y₁^⊗u ⊗ Y₂^⊗v, and its load is u + v.

Statements:

- (a) Over every commutative ring, X_w is a sum of 2^w square terms of load w with entries 0, ±1. This is the w-th power of the binor identity [x₁ = x₃][x₂ = x₄] = [x₁ = x₄][x₂ = x₃] + ε(x₁,x₂)ε(x₃,x₄), which is proved here by evaluating its 16 coordinates; no source is needed.
- (b) The crossing has cheap resolutions over K if for every D ≥ 1 and all large w, X_w is a sum of at most 2^(w/D) square terms of load at most w. This holds if and only if every spectral point F on four parties over K satisfies d_F(1,3) + d_F(2,4) ≤ max(d_F(1,2) + d_F(3,4), d_F(2,3) + d_F(1,4)). Over all relabellings, this says the wire pseudometric of every spectral point on four parties satisfies the four-point condition.

Route as filed; the converse uses T2(b), and the brief checked it. Checks to keep: the flattening-rank count (4^w, 4^w, 1 for X_w; 4^v, 4^u for a square term).

**T13. Three sites** (filed §13(a)–(b); elementary).

- (a) Every pseudometric on three points is a tripod metric with legs the Gromov products (Mathlib `Metric.gromovProduct`), whose sum is the half perimeter s.
- (b) For a spectral point F on three parties over any field, d_F has half perimeter s ≥ 1, because δ_F of the three parties is 1 and T10(d) applies. There is θ in the probability simplex with F(E_xy(q)) = q^(θ_x + θ_y) for all x ≠ y and q exactly when s = 1, and θ is then the vector of Gromov products.

(c) is deferred: see Scope. Check: ⟨n,n,n⟩ is the triangle of three wires of level n (S1).

## Suppliers

All are on main; none appears in the merge order, so the supply direction is settled.

- **AsymptoticSpectra:**
  - Conventions ("Tensors", "Junk values").
  - 1.1: `IsStrassenPreorder`, `asympLE`.
  - 1.2: `asymptoticSpectrum`, `asympLE_iff_forall_mem_asymptoticSpectrum`.
  - 1.3: `isCompact_asymptoticSpectrum`, `abstractRank`.
  - 3.1: `CoordTensor`, `restrictLE`, `tensorRank`, `isStrassenPreorder_restrictLE`, `abstractRank_restrictLE`, Lemma G.
  - 3.2: `flatRank`, `flatRank_mem_asymptoticSpectrum`, `asymptoticSpectrum_restrictLE_fin_two`.
  - 3.3: `mmTensor`.

  Uses: T1–T7, T10, T12, S1–S3.
- **BilinearComplexityAndBorderRank:** Conventions ("Parties"); 2.1 (`IsBorderDecomp`, `borderRank`, `isBorderDecomp_spec`); 2.3 (`wTensor`, `tensorRank_wTensor`). Uses: T3 consequences and Checks.
- **IntegralGeometryOfConvexBodies:** 1.2 (`intrinsicVolume`), 1.3 (`intrinsicVolume_linearIsometry`, `intrinsicVolume_image_affineIsometryEquiv`), 1.4, 2.1, 5.2, 5.3 (`intrinsicVolume_one_eq_meanWidth`), 5.4. Uses: S7, T11.
- **MeanWidthAndCauchyFormulas:** §1.1 (`realSupportFunction`), §3.1 (`meanWidth`). Uses: S7, S8.
- **MatroidOptimization:** Conventions ("Set functions"; `TauCeti.IsSubmodular`). Use: S6, comparison only.
- **SidonSetsAndLinearEquations:** §4.2 (`exists_forall_eq_of_sum_mul_eq`). Use: S3 route (ii) only.
- **CATZeroSpaces:** Conventions ("Pseudometric or metric") and §1.3 Examples, for wording only. CAT(0) geometry is not used.
- **Pinned Tau Ceti:** `TauCeti.CoordTensor` with `restrictLE`, `tensorRank`, `HasBorderDecomposition`, `borderRank`; `TauCeti.IsStrassenPreorder` and `TauCeti.IsStrassenPreorder.Classes`; `TauCeti.asympLE`; `TauCeti.asymptoticSpectrum`; `TauCeti.IsSubmodular`.
- **Pinned Mathlib:** pseudometric spaces and `SeparationQuotient`; `Metric.gromovProduct`; `MvPolynomial.funext`; Lagrange interpolation; `SymmetricPower`; multinomial coefficients; `convexHull`; `EuclideanSpace` and linear isometries; the Riesz–Markov–Kakutani and Hahn–Banach theorems; `Matrix.rank`.

## Consumers

- **ArithmeticTensorPrices** (open target #35956). Its filed text lists as owned elsewhere: placed tensors, prices, price systems, the upper price, the crossing tensor and square terms (this roadmap's §§1, 4, 5, 7, 12). It also takes W from the Notation and (U7).
- **ArithmeticTensorPricesPartII** (open target #35957). It cites all of this roadmap's definitions and results, by filed section number and title.
- The later roadmap on spectral points of placed tensors that the filing describes (curvature, CAT(0) extensions, limits, field transfer, §13(c)). It is not filed yet.
- Existing roadmaps that could cite results here: AsymptoticSpectra (S2 as the strict form of its 1.2; S3 next to its 3.3), BilinearComplexityAndBorderRank (T3(c): border rank bounds every spectral point), IntegralGeometryOfConvexBodies (T11, a characterisation of V₁ of another kind than Hadwiger's 3.3), and MatroidOptimization (shared-bit prices and W as natural intersecting submodular functions that are not submodular).

## Sources

Manifest: `packages/SpectralPointsOfPlacedTensors/sources.toml`. All entries are certified and fetched through the sources service.

- **OAI26.** OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, preprint dated November 24, 2026, from the authors' repository openai/math (Apache-2.0; author-page). Not peer reviewed. Used for:
  - Section 1.1 (pp. 2–3);
  - Section 2.2 with (2.1)–(2.3) (pp. 7–9);
  - Lemmas 2.1, 2.2, 2.3 (pp. 9–11);
  - Proposition 5.2 and the triangle bound (pp. 23–25);
  - Theorem 5.3 (pp. 25–26) and Lemma 5.4 (p. 26).

  Its Parts II–III are not used.
- **OAI26lib.** The formal library in the same repository: lean/OAI/LinearAlgebra/SpectralBooks and lean/OAI/NumberTheory/Transcendence/Tensor. Machine-written; context only. The design writes every route credited to it in full and takes no declaration from it.
- **Str87.** V. Strassen, *Relative bilinear complexity and matrix multiplication*, J. reine angew. Math. 375/376 (1987); GDZ, open-repository. Lemma 6.5 (pp. 437–438), Theorem 6.6 (p. 438), Corollary 6.7 (p. 439).
- **Str88.** V. Strassen, *The asymptotic spectrum of tensors*, J. reine angew. Math. 384 (1988); GDZ. Theorem 2.4 (p. 114), Corollary 2.6 (pp. 114–115), Theorem 3.10 (p. 126, boundary only).
- **Str91.** V. Strassen, *Degeneration and complexity of bilinear maps: some asymptotic spectra*, J. reine angew. Math. 413 (1991); GDZ. Sections 2–4 (support functionals; remark after T13 only).
- **Fri21.** T. Fritz, *A generalization of Strassen's Positivstellensatz*, Comm. Algebra 49 (2021); arXiv:1810.08667v6. Definition 2.4 (p. 6), Theorem 2.6 (p. 7), Corollary 2.18 (pp. 9–10).
- **CHNVZ25.** M. Christandl, K. Hoeberechts, H. Nieuwboer, P. Vrana, J. Zuiddam, *Asymptotic tensor rank is characterized by polynomials*, STOC 2025; arXiv:2411.15789v2. Definition 2.1, Theorem 2.2, Corollary 2.4.
- **CVZ23.** M. Christandl, P. Vrana, J. Zuiddam, *Universal points in the asymptotic spectrum of tensors*, J. Amer. Math. Soc. 36 (2023); arXiv:1709.07851v3. Remarks 1.2–1.3 (pp. 6–7); Corollary 3.31 (deferred §13(c)).
- **CVZ19.** M. Christandl, P. Vrana, J. Zuiddam, *Asymptotic tensor rank of graph tensors: beyond matrix multiplication*, Comput. Complexity 28 (2019); arXiv:1609.07476v2. Theorem 1.1.8; Proposition 3.1.2.
- **SS07.** R. Schneider, F. E. Schuster, *Rotation invariant Minkowski classes of convex bodies*, Mathematika 54 (2007); arXiv:1207.7286v1. pp. 2–3 and Theorem 2.

Cited through the supplier roadmaps, not separately: Wigderson–Zuiddam's survey and Zuiddam's thesis (AsymptoticSpectra), Bläser's survey (BilinearComplexityAndBorderRank), Schneider–Weil (IntegralGeometryOfConvexBodies), and Behrend 1946 (SidonSetsAndLinearEquations §4.2). The service refused Bläser's host (theoryofcomputing.org) and the ILLC eprint host for the thesis; neither is needed, since the suppliers state what is used. Schneider 1996 (*Simple valuations on convex bodies*) is reached through SS07. The binor identity and polarisation of symmetric tensors are proved here and need no source. Nothing is requested from the operator.

## Risks

- **The inhomogeneous step of T11.** Step 7 is the most delicate route in the target and is credited only to the unrefereed formal library. The brief checked its outline:
  - with y = 0 in the relative interior of conv S, every ts with t < 1 is a relative interior point, so steps 2–6 evaluate the local increments there;
  - each increment is taken for a fixed finite configuration, so the o(h) terms need no uniformity;
  - a convex function with right Dini derivative at most W(S) on (0, 1) and value 0 at 0 is at most W(S) at 1.

  The design must still write the step in full. If that proves unworkable, the fallback is to prove T11 for homogeneous δ on a whole Euclidean space (OAI26 Theorem 5.3 for the whole space, published route) and to state the convex-set form only for δ that are positively homogeneous after translation. That narrowing would have to be recorded as a correction.
- **§13(c) is out.** Quantum functionals are far above the pinned libraries and have no owner. Until a roadmap plans them (a target for them would consume AsymptoticSpectra), the three-site price systems over ℂ stay with the later roadmap.
- **Carriers.** `CoordTensor` indexes coordinates by `Fin`, so grouping (S1) needs an order on each fibre. The design must fix one, for example by `Fintype.equivFin` on the fibre, and prove the results up to ≈. A price system is a family of functions on `CoordTensor K S` indexed by finite subsets S of X, linked by padding, so the design needs a workable dependent-type carrier. The upper price quantifies over auxiliary sites and over short supplies of all powers: elementary, but long.
- **Size.** Thirteen filed sections plus six owned supplier pieces; probably six to eight layers. Nothing in it is far above the library once §13(c) is deferred.
- **Sources.**
  - OAI26 and OAI26lib are unrefereed; with the corrections above no target rests on them alone.
  - Str87, Str88 and Str91 were read from GDZ scans through OCR. The locators above were read off the scans' printed page heads.
  - Fri21, CVZ23 and CVZ19 are cited in their arXiv numbering, which was not compared with the journal versions.
- **Consumers' numbering.** Both sibling targets cite this roadmap by filed section numbers, so the correspondence table (Scope) is part of the deliverable.
