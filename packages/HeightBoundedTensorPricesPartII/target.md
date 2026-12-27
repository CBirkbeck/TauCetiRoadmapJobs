Verdict: part-ii
Name: HeightBoundedTensorPricesPartII
Base: HeightBoundedTensorPrices
Owner: none

## Scope

HeightBoundedTensorPrices, Part II: scaled spectral prices, Gaussian widths of cold prices on convex sets, the signs of a cube, the geometry of a cold price near a Euclidean flat, duality between price ceilings of cube tensors and cold prices on more sites, and the capacity of a tile.

This is the second part of the family that HeightBoundedTensorPrices opens (board design DESIGN-HeightBoundedTensorPrices, #47898, from target #46176). Its triage (`packages/HeightBoundedTensorPrices/target.md`) excludes this part's contents in its Scope and names this part's consumers. This part starts where Part I's Layer 2 stops. Part I plans cold prices with their radius bound, joint convexity and limits (its 2.4) and placed-tensor classes Pl_K(S) (its 3.5(a)). This part proves the lower bound on uniform price ceilings of cube tensors that the part on growth by a tripod (HeightBoundedTensorPricesPartIII, target #46368) needs for (S2) and the almanac statement.

**Numbering (binding).** Keep the filed section numbers as minor ids and keep every clause letter, as Part I's brief does:
- Layer 1 (filed §§1–2): 1.1, 1.2;
- Layer 2 (filed §§3–4): 2.3, 2.4;
- Layer 3 (filed §§5–6): 3.5, 3.6.

The label (ME) stays a clause label of 3.5. The siblings cite this part by the filed labels:
- Part III (#46368) cites §2(d), §5 (to say its own bill is another function), §5(ME), §6(f) (eight times) and "Notation and conventions";
- Part IV (#46404) cites §1(d).

The Conventions must say that "§n(x)" is clause (x) of the section with minor id n. Headings must be `### k.n`. Part I is cited the same way: §2(g) = 1.2(g), §3(g) = 2.3(g), §3(i) = 2.3(i), §4(x) = 2.4(x) and §5(x) = 3.5(x) of HeightBoundedTensorPrices. New clauses (the general statements below) take letters not used in their section.

**This part owns:**
- *1.1:* scaled spectral prices on classes Pl_K(S). The passage from a cold price to one (a), and outside number fields to a dual-test price (b). Widths of a cold price on finite subsets of isometric images of convex Euclidean sets (c), with the whole-space case (d).
- *1.2:* the half-way inequality for Gaussian widths (a), additivity over finite Minkowski sums (b), the sign inequality of a cube (c), cube tensors, the layout Λ(o, g; C, D) and price ceilings (d), and ceilings under pull-back (e).
- *2.3:* the CN inequality and simultaneous insertion read for cold prices (a), (b). Reshetnyak's quadruple inequality for the pair distance of a cold price, without geodesics (c). Rigidity of a quadratic bound along a flat (d). Adjoining an apex to a flat, with its widths (e).
- *2.4:* minimal widths for a flat and their existence (a), the midpoint identity (b), the projection onto a finite-dimensional flat (c), diminishing increments read for cold prices (d), the gain inequality (e) and the cost inequality for a cube (f).
- *3.5:* the resource Γ(C, D), spots, the bill, the multiplicative extension (ME), powers of the resource (a), contraction (b), extension of a spot (c), spots and cold prices (d), and finite duality (e).
- *3.6:* the bound on new sites (a), duality on finite subsets (b) and on any set (c), the zero ceiling (d), restriction of scalars (e) and the capacity of a tile (f).

**It does not own:**
- *Part I.* Layouts read through cold prices, the classes Pl_K(S) with x ≥ y, f_*, line(x, y) and their tills (Part I 3.5(a), (e1)), the radius bound (2.4(b)), joint convexity and its consequences (2.4(c), (c1)), limits of crude and cold prices (2.4(d)–(e)), the seed (2.3(i)), the almanac statement (3.5(d)) and the board statement (1.2(g)). The seed, the almanac statement and the board stay in Part I, as filed.
- *Part III.* The deduction of the almanac statement and of (S2) from 3.6(f).
- *Part IV.* The use of 1.1(d) for exact widths.
- *Supplier objects, cited and not re-planned:*
  - the Gaussian width and its laws: ArithmeticTensorProductFormula 1.1, 1.3(a);
  - V₁ with Minkowski additivity: SpectralPointsOfPlacedTensors 8.1;
  - price systems and the shared-bit laws: SpectralPointsOfPlacedTensors 5.1, 7.1–7.4;
  - the five-law characterisation: SpectralPointsOfPlacedTensors 8.3;
  - the shared-bit price on convex sets for price systems: PlanarPricesInPositiveCharacteristic 5.2;
  - price systems as dual-test prices outside number fields: PlanarPricesInPositiveCharacteristic 1.3;
  - local prices for the trivial absolute value and price systems, in both directions: ArithmeticTensorPrices 9.3(b), and 9.4 at PR #7654;
  - crude prices, folding, the dictionary with prices, pull-backs, limits, insertion and the CN inequality: ArithmeticTensorProductFormulaPartII 3.1–3.5, 4.1, 4.3, 4.4, 4.6;
  - the width on a whole flat: ArithmeticTensorProductFormulaPartII 9.2(b);
  - the common eigenvector lemma: ArithmeticTensorProductFormulaPartIII 8.1;
  - diminishing increments of widths: ArithmeticTensorProductFormulaPartX 3.5(v);
  - Reshetnyak's inequality in CAT(0) spaces: CATZeroSpaces 1.3;
  - dual-test prices: ArithmeticTensorPricesPartII 8.4.

**Corollary sections.**
- 1.1(d) is ArithmeticTensorProductFormulaPartII 9.2(b) at the trivial absolute value, through 3.5(v) there. Keep the label, because Part IV cites it, and mark it as an application with no route of its own.
- 1.1(c) should be routed as an application:
  - Q = P∘f on C is a cold price with Euclidean pair distances (ArithmeticTensorProductFormulaPartII 4.1(a));
  - ArithmeticTensorPrices 9.3(b) makes its values in bits a price system on C with shared-bit price w_Q (through ArithmeticTensorProductFormulaPartII 3.2(b), 3.5(v));
  - PlanarPricesInPositiveCharacteristic 5.2 gives w_Q = V₁ there, and ArithmeticTensorProductFormula 1.3(a) gives V₁ = w.

  The filed route re-derives the joint convexity of PlanarPricesInPositiveCharacteristic 5.1/5.2 through Part I 2.4(c1). That is a second plan of a supplier's route, and the filing itself names PlanarPricesInPositiveCharacteristic 5.2 as the general statement. Keep the filed route only as a remark.
- 1.2(b) is an application of SpectralPointsOfPlacedTensors 8.1 (with Mathlib `Set.mem_finsetSum`).

## Final targets

Statuses follow the filing. T1 means the route is complete from Mathlib, the cited sections and earlier sections; "T1 given X" names the T2 supplier sections on the route. OAI26lib locators are paths under lean/OAI/NumberTheory, with TPM = BSD/RADCOM/C02/TPM, and declaration names. M3 = OAI26RHE, cited by printed number and page.

Notation used below:
- E_m = ℝ^(m²) (Mathlib `EuclideanSpace ℝ (Fin (m^2))`), N = 2^(m²), and u_σ = σ/m for σ ∈ {±1}^(m²);
- w is the Gaussian width of ArithmeticTensorProductFormula 1.1;
- a cold price on S over K is, as in Part I's Notation, a crude price of charge 0 with the flag on for the trivial absolute value of K (ArithmeticTensorProductFormulaPartII 3.3(c)), with width w_P and pair distance d_P;
- a flat for P is f : E → S with d_P(f(x), f(y)) = ‖x − y‖.

1. **The capacity of a tile (filed §6(f), 3.6(f); headline; T1 given ArithmeticTensorProductFormulaPartII 4.3(e), 4.4(d), 4.6(c) and Part I 2.4(d)–(e)).**
   - Setting:
     - K is a field of characteristic 0, S a set, m ≥ 1, P a cold price on S over K and f : E_m → S a flat for P;
     - o = f(0) and g(σ) = f(u_σ).
   - Hypothesis. For a real c and a natural l₀, every natural l ≥ l₀ satisfies the following, for all finite C, D with #C = 2^(lN), #D = 2^(lm) and all v = (v_σ : C × D → K):

     P(Λ(o, g; C, D), T_v) ≤ l·c.

     Here Λ(o, g; C, D) = atom_o(C) × Λ_g(D), and T_v(c, δ) = Π_σ v_σ(c, δ_σ) is the tensor Σ_c e_c ⊗ ⊗_σ v_σ(c, ·).
   - Conclusion: m·N·log 2 ≤ c.
   - Sharpness: c = m·N·log 2 meets the hypothesis for every P and every flat. Move the N leaves, each of log-size l·m·log 2, to o at distance 1 (Part I 2.4(b)).
   - Locators:
     - OAI26lib TPM/Fabric.lean (loom, fabric, Cap, Capacity: `∀ K [Field K] [CharZero K] …`);
     - OAI26lib TPM/Capacity.lean (capacity, which restricts along `Rat.castHom K`);
     - M3 Section 3.3.5, (3.15)–(3.16), pp. 162–166, compared difference by difference as filed.
   - 3.6(f) is no capacity of ArithmeticTensorProductFormulaPartX 3.5 (Hit) and no capacity of potential theory.
2. **Duality between ceilings and cold prices (filed §§5(ME), 5(e), 6(c); T1, (e) and (c) given ArithmeticTensorProductFormulaPartIII 8.1 and ArithmeticTensorProductFormulaPartII 3.4(iii), 3.5(v)).**
   - **(ME), the multiplicative extension.** Let S and T be sets and h : S → T. Let q be a spot on S with constant B: a map Pl_ℚ(S) → ℝ with q ≥ 0, q(0) = 0 and q(1) = 1, multiplicative, monotone for ≥, and with q([T + U]_L) ≤ B·q([T]_L) + B·q([U]_L). Let R be a relation between Pl_ℚ(T) and ℝ such that:
     - R(z, a) implies a > 0;
     - R is closed under products;
     - R(h_*x, q(x)) holds for x ≠ 0;
     - R(z, a) and z ≥ h_*y imply q(y) ≤ a.

     Then some spot r on T has r∘h_* = q and r(z) ≤ a whenever R(z, a).
   - **3.5(e), finite duality.** Let S be finite, P a cold price over ℚ on S, a, b naturals and c real, with k·c a ceiling at (o, g) in sizes (k·a, k·b) for every natural k, zero included. Then some cold price Q on S ⊔ I has d_Q = d_P on old pairs and

     bill(Q; a, b) = (a·w_Q({o} ∪ I) + b·Σ_i d_Q(g(i), i))·log 2 ≤ c.
   - **3.6(c).** The same for any set S, if a > 0.
   - Locators:
     - OAI26lib EllipticRank/Star/Capacity/Cone.lean (Spot, Top, g, extend) and Spot.lean;
     - TPM/Resource.lean (resource, resource_pow, resource_contract, quoteIce, bill, resource_bill, finite_dual);
     - TPM/Capacity.lean (bill_pull, bound, finite_trial, dual, cap_zero);
     - M3 (3.16), p. 162, whose proof argues by spectral points, countability of the field and a completion (compared).
3. **The cost inequality for a cube (filed §4(f), 2.4(f); T1 given ArithmeticTensorProductFormulaPartII 4.4(d), 4.6(c) and Part I 2.4(d)–(e)).**
   - Statement: for m ≥ 1, a cold price P over ℚ on S, a flat f : E_m → S and sites (y_σ):

     m·N ≤ N·w_P({f(0)} ∪ {y_σ}) + m·Σ_σ d_P(f(u_σ), y_σ).
   - On the way:
     - (a) every cold price for which f is a flat lies above one with minimal widths for f (Zorn's lemma, Part I 2.4(d)–(e));
     - (b) the midpoint identity for minimal widths;
     - (c) the projection: every y has v with d(f(x), y)² = ‖x − v‖² + d(f(v), y)² for all x, if E is finite-dimensional;
     - (e) the gain inequality 2·(w_P(t ∪ {f(v)}) − w_P(t)) ≤ w_P(f(s) ∪ {f(v)}) − w_P(f(s)).
   - Locators:
     - OAI26lib TPM/Tangent.lean (Plane, Tight, tighten, Tight.reverse, Tight.project, dimin, gain, cube_cost);
     - M3 (3.17)–(3.18), pp. 163–164: a different inequality, compared as filed.
4. **The sign inequality and Gaussian widths (filed §2(a)–(c), 1.2; T1).**
   - (a) For nonempty finite s ⊂ E and 2p = a + b:

     w(s ∪ {p, a}) + w(s ∪ {p, b}) + w(s) ≤ w(s ∪ {a}) + w(s ∪ {b}) + w(s ∪ {p}).
   - (b) w(Σ_i s_i) = Σ_i w(s_i) for finitely many nonempty finite s_i.
   - (c) For K any field, P a cold price on S over K, f : E_m → S a flat, finite s ⊂ E_m and v_σ ∈ s:

     2m·Σ_σ ⟨u_σ, v_σ⟩ ≤ N·w_P(f(s)).
   - Locators: OAI26lib TPM/Polar.lean (width_half, minkowski, width_sum, Box, Sign, dir, norm_dir, cube); M3 Section 3.3.5, the vertex example after (3.18), p. 164.
5. **Adjoining an apex (filed §3(c)–(e), 2.3; T1 given ArithmeticTensorProductFormulaPartII 4.4(d), 4.6(c)).** P is a cold price over ℚ and d = d_P.
   - (c) Reshetnyak's quadruple inequality for d, without geodesics on S:

     d(A, y)² + d(x, B)² ≤ d(A, B)² + d(x, y)² + 2·d(A, x)·d(y, B).
   - (d) For a flat f : E → S, if d(f(x), Y)² ≤ ‖x − v‖² + r for all x, with equality at one point, then equality holds everywhere.
   - (e) If f is a flat and d(f(x), Y)² = ‖x − v‖² + h² with h ≠ 0, then for every nonempty finite s ⊂ E:

     w_P(f(s)) = w(low(s)) and w_P({Y} ∪ f(s)) = w({(v, h)} ∪ low(s)).
   - Locators:
     - OAI26lib TPM/Prism.lean (cat, quad, stewart, between_flat, snug, low, chord, chord.near, chord.rigid, prism);
     - Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, which assumes geodesics and is compared only;
     - M3 Section 3.3.5, inside the proof of (3.18), pp. 164–165.
6. **Scaled spectral prices and widths on convex sets (filed §1, 1.1).**
   - (a) A price p at W for the trivial absolute value gives the scaled spectral price ρ_p = p/log 2 on classes. Its widths are W(g(I)) for nonempty families and its distances W({a, b}). This is an application of ArithmeticTensorPrices 9.3(b) and ArithmeticTensorProductFormulaPartII 3.2(b).
   - (b) Outside number fields ρ_p is a dual-test price (PlanarPricesInPositiveCharacteristic 1.3).
   - (c) T1. For P a cold price over any field, C ⊆ E convex and f with d_P(f(x), f(y)) = ‖x − y‖ on C: w_P(f(s)) = w(s) for every nonempty finite s ⊆ C.
   - (d) The case C = E, f = id, which is cited (see Scope).
   - Locators:
     - OAI26lib ExtendedRiemannHypothesis/SpectralPrice/TensorPrice.lean (quoteVal, quoteVal_isRates, toRates, toTensorPrice);
     - ExtendedRiemannHypothesis/TensorRate/Basic.lean (IsRates, Rates);
     - TPM/Gaussian.lean (asRates, gaussian, gaussian_full);
     - M3 Definition 3.4 (p. 114), and the paragraph on the Gaussian width inside a convex Euclidean set (p. 163).
7. **Generality G1: every field (argued at triage; the design re-checks 3.5 over K).**
   - Statement: 2.3, 2.4, 3.5 from the definition of a spot on, and 3.6(a)–(d) hold with ℚ replaced by any field K (spots on Pl_K, cold prices over K). Hence the capacity of a tile, item 1, holds for **every** field K, of any characteristic.
   - Route:
     - The filed Checks of §§3–4 already say that their routes use ℚ nowhere: ArithmeticTensorProductFormulaPartII Layer 4 and the route of ArithmeticTensorProductFormulaPartX 3.5(v) (ArithmeticTensorPrices 9.3(b), SpectralPointsOfPlacedTensors 7.1–7.3) are stated over every field.
     - The route of (ME) uses only the following: Pl_K(T) is a commutative monoid with zero and no zero divisors (Part I 3.5(e1)); every array is a sum of scalar multiples of basis vectors, each a restriction of 1; linearity of pure kernels; and ArithmeticTensorProductFormulaPartIII 8.1 for any commutative monoid.
     - 3.5(b) is filed over every field. 3.5(d) uses ArithmeticTensorProductFormulaPartII 3.4(iii), 3.5(v), 4.1(a), stated over every field.
     - Item 1 then follows over K directly, or through 3.6(e) along the prime field of K.
   - Support in the source: M3 (3.16) takes a functional over any trivially valued field.
   - The filed statements (characteristic 0, ℚ in §§3–5) stay final targets as filed.
8. **Generality G2: Reshetnyak's inequality and rigidity for every member of a class (new clause of 2.3; T1 given ArithmeticTensorProductFormulaPartV 1.2(i)–(ii)).**
   - Statement: let 𝒞 be a class of pseudometrics as in ArithmeticTensorPricesPartII 6.2, with members on any set as in ArithmeticTensorProductFormulaPartV 1.1. Every member satisfies the inequality of 2.3(c) at every four points, and the rigidity of 2.3(d) along every flat.
   - Route: the filed route of 2.3(c), on the finite pull-back to {A, x, y, B}:
     - insert p at fraction t between y and A, and then q at fraction t between B and x, one point at a time by the class's insertion; the second insertion keeps the first point's distances;
     - apply the CN inequality ArithmeticTensorProductFormulaPartV 1.2(ii) three times.
   - The price case follows: the tables of pair distances of prices form such a class (route of ArithmeticTensorProductFormulaPartII 4.6).
   - ArithmeticTensorProductFormulaPartV 1.2(iii) states only the weaker quadrilateral inequality. The general statement belongs with ArithmeticTensorProductFormulaPartV 1.2 (tools of a class), which does not state it. It is stated here in that generality, as an own-section gap record (see Suppliers).
9. **Generality G3: every dimension and all sizes (new clauses of 1.2, 2.4 and 3.6; T1 as items 1, 3 and 4).** Let n ≥ 1, N = 2^n and u_σ = σ/√n for σ ∈ {±1}^n.
   - (a) For every finite s ⊂ ℝ^n and every choice v_σ ∈ s:

     2·Σ_σ ⟨σ, v_σ⟩ ≤ N·w(s).

     This is a statement about Gaussian widths alone. With 1.1(c), it gives 1.2(c) for flats ℝ^n → S, and the filed 1.2(c) is the case n = m². Equality holds for s = {u_σ}.
   - (b) The cost inequality in ℝ^n: √n·N ≤ N·w_P({f(0)} ∪ {y_σ}) + √n·Σ_σ d_P(f(u_σ), y_σ).
   - (c) For naturals a > 0 and b, if l·c is a ceiling at (f(0), σ ↦ f(u_σ)) in sizes (l·a, l·b) for all large l, then

     min(a·√n, b·N)·log 2 ≤ c.

     Route: from 3.6(c) and (b), since a·w + b·Σd ≥ min(a/N, b/√n)·(N·w + √n·Σd). For n = m², a = N and b = m this is item 1.
   - Support in the source: M3 (3.15)–(3.18) take any dimension n, vertices ±1/√n and any positive integers a, b. The filed choice (n, a, b) = (m², N, m) fixes the leaf ratio 1/m.

The other clauses (1.2(d), (e), 2.3(a), (b), 2.4(d), 3.5(a)–(d), 3.6(a), (b), (d), (e)) are supporting statements with the filed statuses, not headlines.

## Suppliers

All supplier roadmaps lie earlier in ORDER.txt. The exception is the base, a board design not yet in the order. The latest supplier is ArithmeticTensorProductFormulaPartX (line 597). The filing's labels convert as follows; each was checked at the head named.

- **HeightBoundedTensorPrices (board design #47898, blocked; triage brief `packages/HeightBoundedTensorPrices/target.md`).** Cite it as "plans": it has no README yet (Risks).
  - Notation and conventions: cold prices, layouts, d_P, P∘f, E ×₂ ℝ.
  - 2.4(b): radius bound and transport of legs.
  - 2.4(c1): widths are jointly convex; used by 2.4(b) here.
  - 2.4(d)–(e): limits of crude and cold prices; used by 2.4(a) and 3.6(c).
  - 3.5(a): Pl_K(S), x ≥ y, f_*, line(x, y).
  - 3.5(e1): entries of classes, no zero divisors.
  - Prose only: 1.2(g), 2.3(g), 2.3(i), 3.5(d).
  - Part I names the capacity of a tile only in prose. That must stay so, or it makes a cycle.
- **ArithmeticTensorProductFormula (PR #7719).**
  - Layer 1 = "§1": 1.1 (w, which is √(2π) times the Gaussian width of LowRankRandomizedAndTensorApproximation 3.1) and 1.3(a) (w = V₁ and its laws), filed "§1(a)".
  - 2.2(b): atoms, filed "§2(b)".
- **ArithmeticTensorProductFormulaPartII (PR #7877).** Its Conventions say that §k(x) is Layer k, clause (x).
  - §3(a) = 3.1(a); §3(b) = 3.2(b); §3(c) = 3.3(c); §3(ii) = 3.3(ii); §3(iii) = 3.4(iii); §3(v) = 3.5(v).
  - §4(a) = 4.1(a); §4(c) = 4.6(c), the CN inequality for prices; §4(d) = 4.4(d), insertion; §4(e) = 4.3(e).
  - §9(b) = 9.2(b).
- **ArithmeticTensorProductFormulaPartIII (PR #7833).** 8.1, the common eigenvector lemma (`exists_isDominated_monoidHom`). Its clause on growth is not used.
- **ArithmeticTensorProductFormulaPartV (PR #8409), for G2 only.** 1.1 (members on any set) and 1.2(i)–(ii). 1.2(iii), the quadrilateral inequality, is a comparison.
- **ArithmeticTensorProductFormulaPartX (PR #8408).** Its Conventions map §9 = 3.5–3.8.
  - Filed "§9(v)" = 3.5(v): diminishing increments, used by 2.4(d).
  - Filed "§9 (definition)" = 3.5, Hit: comparison.
  - Filed "§9(iv)" = 3.5(iv), whose route step 1 extends a functional by ArithmeticTensorProductFormulaPartIII 8.1 without stating (ME): comparison.
  - 3.6–3.7 (cubes with an apex, pillars): comparisons with 2.3(e) and 2.4.
- **ArithmeticTensorPrices (main; PR #7654 adds 9.4).**
  - 9.2(b) (labels and wires); 9.3(a), 9.3(b) (local prices for the trivial absolute value give price systems).
  - 9.4 at PR #7654: price systems as local prices.
  - **Stale filed pointer, already stated.** The filed "addition to SpectralPointsOfPlacedTensors §1.4 written in a Needs line of PlanarPricesInPositiveCharacteristic" (on at least two sites, the sum of a block family and its direct sum restrict to each other) is step 3 of the route of ArithmeticTensorPrices 9.4 at PR #7654. Its other direction is SpectralPointsOfPlacedTensors 1.4(c). No such addition or Needs line stands in PlanarPricesInPositiveCharacteristic at #7654. Cite ArithmeticTensorPrices 9.4 (PR #7654); this is a citation, not an addition.
- **ArithmeticTensorPricesPartII (PR #6991).**
  - 8.4: dual-test prices, the definition.
  - 6.2: classes of pseudometrics, for G2.
  - 5.2(ii) (the extension principle) and 1.1 (through Part I 2.4(c)): comparisons.
- **SpectralPointsOfPlacedTensors (PR #6836).**
  - Conventions (spectral points, price systems in bits).
  - 1.1, 1.3, 1.4: grouping, placed tensors, restriction calculus.
  - 4.1, 4.2: prices, normalisation.
  - 5.1: price systems.
  - 7.1–7.4: shared-bit laws.
  - 8.1: V₁, Minkowski additivity.
  - 8.3: five laws.
- **PlanarPricesInPositiveCharacteristic (PR #7654).**
  - 1.3: price systems are dual-test prices outside number fields.
  - 5.1, 5.2: joint convexity, and V₁ as the shared-bit price on convex sets; the route of 1.1(c).
- **CATZeroSpaces (main).** 1.3, Reshetnyak (Sturm, Prop 2.4), and Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, which needs geodesics.
- **LowRankRandomizedAndTensorApproximation (main).** 3.1, the Gaussian width (normalisation only).
- **Mathlib, checked at the pin.**
  - `Set.mem_finsetSum` (the additive form of `Set.mem_finsetProd`), `PiLp.inner_apply`, `EuclideanSpace`;
  - `convexJoin`, `mem_convexJoin`, `Convex.convexJoin`, `dist_sq_mul_dist_add_dist_sq_mul_dist`, `norm_add_sq_real`;
  - `zorn_le_nonempty₀`, `Ultrafilter.of`, `Ultrafilter.of_le`;
  - `FiniteDimensional.proper_real`, `isCompact_closedBall`, `IsCompact.exists_isMinOn`, `real_inner_le_norm`;
  - `ProbabilityTheory.stdGaussian`.
- **Tau Ceti, checked at the pin.** `TauCeti.asymptoticSpectrum`, `TauCeti.intrinsicVolume`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`. There is no Gaussian width and no carrier for layouts, crude prices or classes of placed tensors.
- **Additions.** The filing asks no supplier for an addition; its one pointer is already stated (above). G2's general statement is an own-section gap record: its home, ArithmeticTensorProductFormulaPartV 1.2, is an open pull request whose tools stop at the quadrilateral inequality.

## Consumers

- **HeightBoundedTensorPricesPartIII (target #46368).**
  - Its §2 (the lower bound for the target) takes 3.6(f) in its clause (d), for the lower bound 12·log 2 on certificates.
  - It uses the layout and cube tensor of 1.2(d) and this part's Notation.
  - It names 3.5 only to say that its own bill is another function.
  - Its §5(d) (the almanac statement of Part I 3.5(d)) and §8(c) (the product with a tripod, (S2)) rest on 3.6(f).
- **HeightBoundedTensorPricesPartIV (target #46404).** Its §7 (the parity argument, (S5)) uses 1.1(d) in the route of its clause (c): widths of a cold price on E with Euclidean distances.
- **The unfiled last part of the family** (board and table statements), through Parts III and IV.
- **Likely further away:** the collection's rank programme, RankAndOrderOfVanishing (PR #7620). Its assembly lives in the same BSD/RADCOM folder of OAI26lib, where Join/Part03.lean takes the closed term of 3.6(f) (filed Source line of §6).

## Sources

- **OAI26RHE (M3).** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition. Repository openai/math at commit 25d68c0, paper.pdf.
  - Apache-2.0, author-page, certified; fetched, with the same sha256 as Part I's key. Machine-written and unrefereed. Printed pages equal page positions.
  - Locators:
    - Definition 3.4 (p. 114);
    - Section 3.3.5 (pp. 162–166): (3.15) and (3.16) on p. 162; the paragraph on the Gaussian width inside a convex Euclidean set and (3.17) on p. 163; (3.18) on p. 164, with the vertex example after it;
    - the four-point inequality cited to [Sturm] in Section 2 (p. 25).
  - Comparisons only.
- **OAI26lib.** The collection's Lean library, at the same repository and commit, under lean/OAI/NumberTheory; author-page, certified.
  - Read at triage, as text: TPM/{Gaussian, Polar, Fabric, Prism, Tangent, Resource, Capacity}.lean, EllipticRank/Star/Capacity/{Cone, Spot}.lean and ExtendedRiemannHypothesis/SpectralPrice/TensorPrice.lean.
  - The other files of the filing's Source lines are cited at their declarations.
- **Sturm 2003** (Contemp. Math. 338, Prop. 2.4) is reached through CATZeroSpaces 1.3, which states the inequality with that locator. The design needs no text of it.
- Recorded in `packages/HeightBoundedTensorPricesPartII/sources.toml` (two keys, 0 problems at `sources check`). No text is missing; no references request.

## Risks

- **A board-only base.**
  - Part I is a blocked board design with no README. Every Part I citation stays unresolved until it lands.
  - Part I's brief fixes the ids 1.1, 1.2, 2.3, 2.4 and 3.5 with the filed letters. Re-check them against its design when it exists.
  - Write "Part I plans …", not present-tense ownership.
  - Part I objects (cold prices, Pl_K(S), limits) have no Lean carrier. A roadmap file imports no other.
- **Open-PR suppliers.** Every supplier except ArithmeticTensorPrices, CATZeroSpaces and LowRankRandomizedAndTensorApproximation is an open pull request, and their numbering can move. ArithmeticTensorPrices 9.4 exists only at PR #7654. Re-check the clause maps above at design time.
- **Re-planning risk.** The design must not re-derive:
  - PlanarPricesInPositiveCharacteristic 5.2 (in 1.1(c));
  - ArithmeticTensorProductFormulaPartII 9.2(b) (1.1(d));
  - SpectralPointsOfPlacedTensors 8.1 (1.2(b)).

  The definition of a scaled spectral price is the classes form of a price system (SpectralPointsOfPlacedTensors 5.1). State the dictionary (through ArithmeticTensorPrices 9.3(b)/9.4 and grouping, SpectralPointsOfPlacedTensors 1.1/1.3) rather than a parallel theory.
- **(ME) and ArithmeticTensorProductFormulaPartX 3.5(iv).** The same extension mechanism appears unstated inside the route of ArithmeticTensorProductFormulaPartX 3.5(iv). That roadmap is earlier and cannot cite this one, so (ME) is owned here and compared there only.
- **The generalities (G1–G3).** They are argued from the filed routes, not from the Lean, which works over ℚ, in dimension m² and at sizes (N, m). The design must re-read §5's route over a general field before asserting G1, and may give G1 status "T1, route written here".
- **Status chain.**
  - 3.6(f) rests on T2 sections of ArithmeticTensorProductFormulaPartII (4.3(e), 4.4(d), 4.6(c)), and 4.6(c) rests in turn on ArithmeticTensorProductFormulaPartIII 6.1(a), which is T2 there.
  - The manuscript and the library are machine-written and unrefereed.
- **Suggested.lean.**
  - Statable on the pins alone: 1.2(a), (b) and G3(a), with `gaussianWidth` restated from ArithmeticTensorProductFormula 1.1 over `ProbabilityTheory.stdGaussian`.
  - The headline 3.6(f), the duality and the cost inequality need the price vocabulary restated under this roadmap's name. Copy the names ArithmeticTensorProductFormulaPartX uses: `IsLayout`, `prodData`, `IsSupportedIn`, `IsPureKernel`, `IsBlockFamily`, `mapData`, `powData`, `PriceFn`, `softMax`, `logCharge`, `IsPrice`. Then state cold prices as prices at a width function for the trivial absolute value, and cube tensors.
  - Scaled spectral prices and (ME) need Pl_K(S), a Part I object. They may stay README-only, as PressureLawsAndTaggedPacketsPartII chose for its objects.
- **Words with other meanings.** These go in a table in the design:
  - spot: polygon spots of PlanarPricesInPositiveCharacteristic 2.3;
  - bill: bills of devices of ArithmeticTensorProductFormulaPartII 6.2, and Part III's own bill(b, c; n, d, a);
  - capacity: Hit of ArithmeticTensorProductFormulaPartX 3.5;
  - flat: a dual-test price with Euclidean wires in ArithmeticTensorProductFormulaPartIII 2.1, and the "three flats" of ArithmeticTensorProductFormulaPartX's Conventions;
  - apex and pillar: ArithmeticTensorProductFormulaPartX 3.7;
  - cube: cube exclusion of ArithmeticTensorProductFormulaPartV 1.1;
  - price system: SpectralPointsOfPlacedTensors 5.1, against scaled spectral price;
  - ceiling, tile.
