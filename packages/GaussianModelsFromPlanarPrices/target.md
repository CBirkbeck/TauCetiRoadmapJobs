Verdict: design
Name: GaussianModelsFromPlanarPrices
Base: none
Owner: none

# Gaussian models from planar prices: labelled tensors and flats, joint convexity in the placement, Liouville flat certificates, planar tensor families and the Gaussian pair limit

This target was filed as board issue #37050, together with its Part II, GaussianModelsFromPlanarPricesPartII (#37051, filed §§13–22). The filed text works in the normal form of the AAC26 development: labelled tensors, tensor valuations and flats. It translates that form into the placed tensors, prices and price systems of three other roadmaps:
- SpectralPointsOfPlacedTensors (SP);
- ArithmeticTensorPrices (AP);
- ArithmeticTensorPricesPartII (P2).

**Why design.** No roadmap on main, in an open pull request or on the board plans any of these objects: tensor valuations, flats, Liouville flat certificates, leg valuations, weighted type-class values, planar tensor families, or the uniform dyadic encoding of partition paths (report). SP, AP and P2 own placed tensors and prices. This target imports them by section and adds a theory they do not contain:
- a dictionary between the two normal forms;
- joint convexity of every price system in the placement. P2 lists insertion of a party and curvature of price spaces for SP's price systems as outside its scope;
- certificates;
- the planar machinery behind the Gaussian pair limit.

It continues none of the three in its own direction, and its Part II is a consumer, not a merge. So the verdict is `design`, under the filed name.

## Numbering used in this brief

- **Targets.** T1–T12 are the filed §§1–12, with the filed parts (a), (b), …. The status words T1, T2 and T3 are as filed (Final targets, "Throughout"). Where a decision below changes a status, the target says so.
- **Consumers cite the filed numbers.** The Part II cites this roadmap by bare filed section numbers (Consumers). So the design README keeps a table from filed § to design section under "Numbering used by the consumers", and the package keeps it.
- **Suppliers are cited by their design numbers.** The filed text cites its suppliers by the section numbers of the targets they were planned from. The design translates them as follows:

| Filed citation | Supplier section, design numbering |
| --- | --- |
| SP Notation: placed and grouped tensors, formats, mutual restriction ≈, labels Δ_S(q), wires E_ab(q), four-point condition | SP Conventions, 1.1–1.3, 9.2 |
| SP §1: the restriction calculus | SP 1.4 |
| SP (U1): grouping | SP 1.1 |
| SP §3(b), (U5): degenerations | SP 3.4 |
| SP §4: prices | SP 4.1 |
| SP §4(a), (c): normalisation, prices vanish at scale 0 | SP 4.2 |
| SP §4(b): label law, diameter and tree bounds, transport | SP 4.3 |
| SP §4(d): subsets and ordinary sums | SP 4.4 |
| SP §5, §5(a), §5(ii): price systems | SP 5.1 |
| SP §5(c): rescaling and pull-back | SP 5.3(a), (b) |
| SP §10(a)–(b): monotonicity (and copying) | SP 7.2 |
| SP §10(c): intersecting submodularity | SP 7.3 |
| SP §10(d): the triangle bound | SP 7.4 |
| SP §11: the five laws characterise W | SP 8.3 |
| SP (U7): W of finite point sets | SP 8.1 |
| AP §7 (comparison only): the two-error comparison | AP 4.1–4.2 |
| AP §10(a): flexible prices | AP 8.3 |
| AP §10(b): local prices, the exact direct-sum law | AP 8.4 (block families 8.2) |
| AP §10(c): geometric prices | AP 8.5 |
| AP §11(e): a local price for the trivial absolute value as a price system; shared-bit price V₁ | AP 9.3(b), (c) |
| AP §13: the height inequality | AP 11.1 (predicates), 11.2–11.3 |
| P2 §1, §1(a) (comparison only): joint convexity and translation invariance of local prices | P2 1.1–1.2 |
| P2 §13 (comparison only): failure of the two-error crossing rule | P2 8.1 |
| P2 §14 (comparison only): non-tree modular functionals | P2 8.2 |
| P2 §17(b): arithmetic geometric prices | P2 9.2(b) |
| not filed; used by G6 | P2 6.1 (wire laws), 6.2 (tensor-free metric theorem, route step 2) |
| EntropyProfilesAndGaussianModels §§1–2: binary alphabet, partitions, π_I, paths, filtrations, H_I (renamings are not used here) | EPGM 1.1, 1.2, 3.1, 4.1, 4.3 |

## Scope

The roadmap owns the following theory. Its tensors are over ℚ unless G1–G3 widen the setting.

- **The dictionary (T1–T3).**
  - Labelled tensors (T; y) with their operations: rational and integer restriction by per-leg matrices, Kronecker products, powers, equality tensors Δ_S(M), polynomial degenerations with integer coefficients, and grouping along maps of leg sets.
  - Labelled tensors are SP's placed tensors.
  - Tensor valuations, their shared bit and their pair distance. A tensor valuation is ln 2 times an SP price system, extended by 0 at zero tensors.
  - The SP laws, translated into natural units.
  - Flats, positive homogeneity, the topology of pointwise convergence, and compactness.
  - Geometric prices over ℚ give positively homogeneous flats.
  - The integral form of W in the plane.
- **Flats in the placement (T4–T5).**
  - An extension theorem: a tensor valuation extends to new points below a convex combination of its pull-backs.
  - The curvature (CN) inequality for pair distances.
  - Joint convexity of every tensor valuation in the placement, and translation invariance of flats.
  - The shared bit of every flat is W.
- **Liouville flat certificates (T6–T8).**
  - S-adic approximations and the definition of a certificate.
  - Near-minimality.
  - A certificate built from a geometric price over ℚ with the height inequality.
  - Existence of a certificate.
- **Leg valuations and planar tensor families (T9–T10).**
  - Leg valuations and weighted type-class values Ψ_φ.
  - Placed weighted tensors, their values Φ_F and exponential values e_G.
  - Local restriction, planar tensor families and their operations (products, assemblies, contractions).
  - The monotonicity, sum, block, copying, log-convexity and symmetry laws.
- **Partition paths and the pair limit (T11–T12).**
  - Uniform dyadic samples and the counts λ_j.
  - The family of a path and product families.
  - The comparison of λ_j with 2^j·H_I.
  - The product decomposition of the samples along a chain of partitions.
  - The exact value of a pair contraction of product families.
  - The Gaussian pair limit exp(‖ξ − ζ‖²/2).

**Generality and route decisions.**

- **G1. The dictionary over any field.** T1–T2 are stated over every field K, as SP is. "Integral", integer restrictions and polynomial degenerations with integer coefficients use the image of ℤ in K (and of ℤ[X] in K[X]). Flats and everything after them (T3–T12) are over ℚ, as filed. ℚ is the only instance used downstream, and T3(b) and T8 need it.
- **G2. T4 stays over ℚ.** The only proof of T4(c) is the source's, and it works over ℚ. The metric inputs of T4(d), P2 6.1–6.2, hold over every field. So (c) is the only input that ties T4 to ℚ. If the design finds a field-free argument for (c), it states T4 over every field.
- **G3. Flats on a real inner product space.** For a real inner product space E, an E-flat is a tensor valuation over ℚ on E whose pair distance is the distance of E. The following are stated for every E:
  - T3(a), (c), and (d) for similarities of E;
  - T4(b);
  - T5, through SP 8.3 with C = E.

  A flat is an E-flat for E = ℝ², written `EuclideanSpace ℝ (Fin 2)` in Lean. T3(b), T3(e), the mirror flat and T6–T12 stay in ℝ². The Part II needs only ℝ².
- **G4. Near-minimality without the clause.** T7 holds for every pair (K, F) with clauses (i)–(iv) of T6. The Liouville clause (v) is not used (locator LSG/FlatHG.lean).
- **G5. Existence of a certificate through T8.** T8 together with P2 9.2(b) at the number field ℚ gives the theorem of T6 by a complete route.
  - The design places the existence theorem after T8, as a corollary, and keeps the definitions of T6 before T7.
  - The source's four-cycle chain becomes a comparison and is not planned. Its step (1) has the shape of P2 8.1. Planning its steps (2)–(3) would re-plan the two-error machinery of AP 4.1 and P2 Layer 5.
  - The theorem's status changes from T3 to "T1 given P2 9.2(b)".
- **G6. A route for T4(d).** Take the class 𝒞 of pseudometrics on nonempty finite sets I that are pair distances of tensor valuations on I. It meets every hypothesis of P2 6.2:
  - **closed:** values are bounded by the diameter through transport (T2(b)), so Tychonoff's theorem applies as in T3(c);
  - **stable under pull-back:** T2(c);
  - **stable under positive scaling:** every axiom is positively homogeneous in val;
  - **insertion at any fraction:** T4(c) with Ω of two points and Z a single new point. The triangle inequality turns the two upper bounds into equalities;
  - **the two wire laws:** P2 6.1 for each H_S, through T2(a).

  Route step 2 of P2 6.2 then gives the CN inequality for every member. Restricting val to {x, c, v, z} gives T4(d). The AAC26 metric class (Q/WittVectorsAndTensors/TensorValuationMetrics/Spec.lean) uses the same argument. The CN inequality is part of P2's route, not a stated conclusion of P2 6.2 (Risks). With it, (d) is T1 given (c), and (a) is T1 given (c), by the filed route.
- **G7. A direct route for T12(a).**
  - The grouped tensor of the pair contraction of two product families is, up to bijections of the letter sets at each site, the grouped tensor of the juxtaposition over r of the four-leg equality tensors with alphabet {0, …, n_r − 1}. These sit at p₀, p_r, p₀′ + (0, s), p′_r + (0, s). The reason: the leg at p₀ with alphabet ∏_r {0, …, n_r − 1} groups like q legs at p₀.
  - Then T2(a), T1(b), (mul) after padding, T5 and T9(b) (Ψ_φ(T, 0) = val(T)) evaluate it.
  - No local restriction is needed. T12(a) becomes T1 and does not use T10.
- **G8. T3(e) via SP 8.1.** SP 8.1 gives W(S) = c₂·∫h_S dσ, with σ the uniform probability measure on the circle and c₂ = 2κ₂/κ₁ = π. That is the filed (1/2)∫_0^(2π) h(e(θ)) dθ.
  - SP 8.1 also gives the values on segments and triangles.
  - For a hull with interior, half the perimeter comes from IntegralGeometryOfConvexBodies 1.4 (the surface area in dimension 2), or from Cauchy's formula, MeanWidthAndCauchyFormulas 4.3.
- **G9. Pull-backs and similarities via SP 5.3.**
  - T2(c) is SP 5.3(b) applied to Q with the pseudometric f*d, along which f is distance-preserving by construction.
  - T3(d) is SP 5.3(b) followed by SP 5.3(a).
- **G10. Statuses after G2–G9.**

| Target | Status |
| --- | --- |
| T1, T2, T3 | T1 |
| T4(c) | T3: the one hard statement owned here (Risks) |
| T4(d) | T1 given (c), P2 6.1 and P2 6.2 route step 2 (G6) |
| T4(a) | T1 given (c) and (d) |
| T4(b) | T1 given (a) |
| T5 | T1 given T4(b) |
| T6 definitions; T6 theorem | definitions; T1 given T8 and P2 9.2(b) (G5) |
| T7, T8 | T1 |
| T9 | T1, except (d) T3 |
| T10 | (c), (g), (h) and the constant part of (b) T1; (a), the product part of (b), (d), (e), (f) T3 |
| T11 | (a) T1; (b), (c) T2 (LargeDeviations 6.1 for (b)) |
| T12 | T1 (G7) |

**Not in this roadmap.**
- The limit functional of a flat, its realisation, ℓ-adically smoothed values, the product-formula inequality, the sandwich theorem, prime functionals and the binary Gaussian model. They are in GaussianModelsFromPlanarPricesPartII (§§13–22).
- The finite-test functionals of the source development. Neither part states them.
- The source's four-cycle chain to a certificate (G5). Its counterparts AP 4.1 and P2 8.1–8.2 are named for comparison only, and no equivalence is asserted.
- Insertion and curvature for SP's price systems over fields other than ℚ (G2).

## Final targets

Throughout:
- **Units.** Logarithms are natural. A tensor valuation is ln 2 times a price, and its shared bit δ and pair distance d are SP's bit-valued quantities. The factor ln 2 therefore appears where a law involves val (for example the soft maximum in T2(b)).
- **Families.** A family is a map y : V → P from a finite, possibly empty, set; y|_S is its restriction to S ⊆ V.
- **The plane.** ℝ² carries the Euclidean norm, and e(θ) = (cos θ, sin θ). For a finite family y in ℝ²:
  - W(y) = (1/2)∫_0^(2π) max_v ⟨y_v, e(θ)⟩ dθ when V is nonempty;
  - W(y) = 0 when V is empty.

  On nonempty sets this agrees with SP's W of the set of points (T3(e)).
- **Partial objects.** Infima, suprema and limits are asserted to exist under the stated hypotheses. No statement depends on their values elsewhere.
- **Status words** (as filed):
  - T1: the written route is complete from Mathlib, the cited roadmaps and earlier targets;
  - T2: the route is the source's, outlined, with the difficulty named;
  - T3: the only proof is the source's, at the file named.

**Locators** are files of AAC26 under projects/11-abc-roth-subspace-class-groups/src/, with these abbreviations:
- TV = P/Framework/TensorValuations;
- LSG = TV/LabelSpaceGeometry;
- PT = P/Framework/GaussianModelRealization/PlanarTensorFamilies;
- FE = P/Framework/GaussianModelRealization/FlatEvaluations;
- PP = P/Framework/GaussianModelRealization/PartitionPaths;
- PV = P/Framework/FlatPrimeFunctionals/PadicTensorValuations;
- CH = P/Framework/FlatPrimeFunctionals/ConvexHullPerimeters;
- TVM = Q/WittVectorsAndTensors/TensorValuationMetrics.

### Layer 1 (filed): the dictionary

**T1. Labelled tensors** (filed §1; T1; G1).

A labelled tensor over a set P, with coefficients in a field K, is (V, X, T, y):
- V is a finite set of legs, possibly empty;
- X_v is a finite alphabet for each leg v;
- T : ∏_v X_v → K is the tensor (an element of K when V is empty);
- y : V → P gives the labels.

The following operations act on tensors with a common leg set V:
- **Restriction.** S is a restriction of T by matrices A_v over K if S(x) = Σ_z ∏_v A_v(x_v, z_v)·T(z). It is an integer restriction when the entries lie in the image of ℤ.
- **Kronecker product.** S ⊗ T has alphabets X′_v × X_v and value S(x′)·T(x).
- **Power.** T^⊗n has alphabets X_v^n and value ∏_(i<n) T(x(i)). T^⊗0 is the value 1 on one-letter alphabets.
- **Equality tensor.** For S ⊆ V and a finite set M, Δ_S(M) has alphabet M at every leg and value 1 when the legs of S carry one common letter, 0 otherwise. Δ_S(2) means M = {0, 1}.
- **Integral tensors.** T is integral when its values lie in the image of ℤ.
- **Polynomial degeneration.** S is a polynomial degeneration of T of degree e with integer coefficients if matrices A_v over ℤ[X] make Σ_z ∏_v A_v(x_v, z_v)·T(z) have coefficient S(x) at X^e and coefficient 0 at X^i for every i < e.
- **Grouping.** Grouping along h : V → V′ gives h_*T on legs V′. Every leg carries a letter of ∏_(v∈V) X_v, and the value is T(x), where x_v is the v-th component of the letter at leg h(v). The other components are not read.

Statements:
- (a) (T; y) is the placed tensor of SP 1.3 over K with legs V and placement y. Its grouped tensor T_y lives on the label set y(V). Legs keep their identity, and several legs may share a label.
- (b)
  - If S is a (rational or integer) restriction of T, then S_y is a restriction of T_y by one matrix per site: the Kronecker product of the matrices of the legs there.
  - (S ⊗ T)_y ≈ S_y ⊗ T_y.
  - For V and M nonempty, the grouping of (Δ_V(M); y) is ≈ the label Δ_(y(V))(card M).
  - For T ≠ 0 and y′ : V′ → P, (h_*T)_(y′) ≈ T_(y′∘h) padded by one-dimensional legs to y′(V′).
  - A polynomial degeneration with integer coefficients gives a degeneration of the grouped tensors (SP 3.4).

Route:
- (a) is a definition.
- (b) Grouping preserves restrictions, Kronecker products and ordinary sums (SP 1.1). An unread component is a tensor factor of all-ones vectors on a nonempty alphabet (T ≠ 0). A coordinate covector removes it and an all-ones column re-inserts it, so the two tensors restrict to each other (SP 1.4). The same argument identifies the grouped equality tensor with the label, and the two groupings of a Kronecker product up to the order of letters.

Needs: SP Conventions, 1.1–1.4, 3.4. Locators: TV/LabelledTensors/LabelledTensor.lean; PV/GNonnegSSup.lean.

**T2. Tensor valuations and price systems** (filed §2; T1; G1, G9).

A tensor valuation on a set P (over K) is a real function val on labelled tensors over P. For tensors on a common leg set V and labels y : V → P it satisfies:
- (zero) val(0; y) = 0;
- (mono) val(S; y) ≤ val(T; y) if S ≠ 0 is a restriction of T;
- (mul) val(S ⊗ T; y) = val(S; y) + val(T; y) for S, T ≠ 0;
- (group) val(h_*T; y′) = val(T; y′∘h) for h : V → V′, y′ : V′ → P and T ≠ 0;
- (sum) val(S + T; y) ≤ max(val(S; y), val(T; y)) + val(Δ_V(2); y) when S and T are of one format and S, T and S + T are all nonzero;
- (const) val(T; y) = 0 if all labels are equal, in particular if V is empty.

Two quantities are derived from val:
- the shared bit δ(y) = val(Δ_V(2); y)/ln 2;
- the pair distance d(p, q), the shared bit of the two-point family (p, q).

Statements:
- **(a) The dictionary.**
  - d is a pseudometric.
  - Let S ⊆ P be finite with at least two points. Put H_S(T) = val(T; id_S)/ln 2 on nonzero tensors with one leg at each point of S, and take the zero function on single points. Then (H_S) is a price system on (P, d) over K (SP 5.1) whose shared-bit price is δ.
  - Conversely, let H be a price system on a pseudometric space (P, d) over K. Put val(T; y) = (ln 2)·H(T; y) for T ≠ 0 and V nonempty (the price of the grouped tensor), and val = 0 when V is empty or T = 0. This is a tensor valuation with pair distance d.
  - The two constructions are mutually inverse.
- **(b) Laws.**
  - val ≥ 0.
  - val(T^⊗n; y) = n·val(T; y), and val(cT; y) = val(T; y) for c ≠ 0.
  - val(T ⊗ Δ_S(M); y) = val(T; y) + δ(y|_S)·log card M for T ≠ 0, S ⊆ V and M nonempty.
  - δ(y) depends only on the set of labels. As a function of finite sets it is:
    - monotone and intersecting submodular;
    - at least the diameter;
    - at most the length of every finite tree in P whose vertices include the set;
    - bounded by 2δ(a, b, c) ≤ d(a, b) + d(b, c) + d(c, a).
  - *Transport:* abs(val(T; y) − val(T; y′)) ≤ Σ_v d(y_v, y′_v)·log card X_v for T ≠ 0.
  - *Ordinary sums:* let T_1, …, T_n be nonzero of one format with Σ_i T_i ≠ 0 and δ(y) > 0. Then val(Σ_i T_i; y) ≤ δ(y)·log Σ_i exp(val(T_i; y)/δ(y)) ≤ max_i val(T_i; y) + δ(y)·log n.
  - *Degenerations:* val(S; y) ≤ val(T; y) if S ≠ 0 is a polynomial degeneration of T with integer coefficients.
- **(c) Pull-back.** For any map f : Q → P, (T; y) ↦ val(T; f∘y) is a tensor valuation on Q with pair distance d(f(·), f(·)).

Route:
- **(a)**
  - A nonzero tensor on a nonempty leg set restricts to the one-letter tensor with value 1, and that tensor is ≈ its Kronecker square. So (mono) and (mul) give it value 0, and val ≥ 0 follows.
  - Hence the constant of (sum) is ≥ 0, and H_S is a price (SP 4.1). Padding is grouping along an inclusion (T1(b)).
  - H_(a,b)(E_ab(2)) = d(a, b).
  - Conversely, each axiom is a law of SP for grouped tensors:
    - (mono) and (mul) by SP 4.1;
    - (group) because prices depend only on grouped tensors up to ≈ and padding (SP 5.1);
    - (sum) by SP 4.4 with two terms, both sides being 0 when δ = 0 (SP 4.2);
    - (const) because all legs then sit at one site, where a price system is 0 (SP 5.1).
- **(b)**
  - Powers follow from (mul), and scalars from (mono) in both directions.
  - The rest is SP 4.2, 4.3, 4.4, 5.1, 7.2(a), 7.3, 7.4 and 3.4, read through (a), with log₂ turned into log by the factor ln 2.
  - Δ_S(M) is ≈ the label Δ_(y(S))(card M), with all-ones directions at the other legs.
- **(c)** is SP 5.3(b) for Q with the pseudometric f*d (G9).

Differences of normal form:
- Zero tensors have value 0 here. SP leaves them out, and AP 8.3–8.5 gives them −∞.
- The sum constant is the shared bit of the labels in use.

Needs: T1; SP 3.4, 4.1–4.4, 5.1, 5.3, 7.2–7.4. Locators: TV/LabelledTensors/LabelledTensor.lean; LSG/ComapSubmodule.lean; TV/LabelledTensors/MulLeAdd.lean.

**T3. Flats and geometric prices** (filed §3; T1; G3, G8, G9).

Definitions, for a real inner product space E (G3):
- An E-flat is a tensor valuation over ℚ on E whose pair distance is the distance of E. A flat is an E-flat for E = ℝ².
- It is positively homogeneous if F(T; t·y) = t·F(T; y) for all t ≥ 0.
- E-flats carry the topology of pointwise convergence on all labelled tensors over E.
- G ≤ F means G(x) ≤ F(x) for every labelled tensor x.

Statements:
- (a) By T2(a), E-flats are ln 2 times the price systems on E (with its distance) over ℚ, extended by 0 at zero tensors. Positive homogeneity is that of AP 8.5, where t > 0; the case t = 0 is (const).
- (b) Let H be a geometric price over ℚ (AP 8.5). Put F = (ln 2)·H on nonzero tensors and 0 on zero tensors. Then F is a positively homogeneous flat with δ(y) = W(y).
- (c) The space of E-flats is compact and Hausdorff, and every evaluation F ↦ F(x) is continuous.
- (d) Let f : E → E satisfy ‖f(p) − f(q)‖ = c·‖p − q‖ with c > 0. Then (T; y) ↦ F(T; f∘y)/c is an E-flat, and it is positively homogeneous if F is and f is linear.
  - In particular the mirror flat F′(T; y) = F(T; ȳ), with ȳ_v the reflection of y_v in the first coordinate axis of ℝ², is a flat. It is positively homogeneous when F is.
- (e) For a nonempty finite family y in ℝ², W(y) is SP's W (8.1) of its set of points, that is, V₁ of the convex hull:
  - half the perimeter when the hull has interior;
  - the length of a segment;
  - 0 for a point.

Route:
- (a) The definitions and T2(a).
- (b) By AP 9.3(b), (c), H on finite sets of at least two points is a price system on ℝ² over ℚ. Its wire pseudometric is the Euclidean distance and its shared-bit price is V₁ = W. Then apply (a) and (e).
- (c)
  - Evaluations are continuous by definition, and they separate flats.
  - By transport (T2(b)) from the placement with every leg at y_(v₀), where the value is 0, every value F(T; y) lies in [0, Σ_v ‖y_v − y_(v₀)‖·log card X_v]. This interval does not depend on F.
  - Each axiom is a closed condition on finitely many values. So the E-flats form a closed subset of a product of compact intervals (Tychonoff's theorem).
- (d) SP 5.3(b) along f gives the pseudometric c·‖p − q‖, and SP 5.3(a) divides by c (G9). A linear f commutes with scaling.
- (e) G8: the integral formula of SP 8.1 with d = 2 and c₂ = π. Segments and triangles are in SP 8.1. For hulls with interior, 2V₁ is the perimeter (IntegralGeometryOfConvexBodies 1.4, or MeanWidthAndCauchyFormulas 4.3). For a point, the mean of ⟨p, e(θ)⟩ over a period is 0.

Needs: T2; AP 8.5, 9.3; SP 5.3, 8.1; IntegralGeometryOfConvexBodies 1.4; MeanWidthAndCauchyFormulas 4.3; Mathlib Tychonoff. Locators: LSG/FlatAndLiouvilleCertificate.lean; LSG/FlatHG.lean; CH/ExistsFlat.lean.

### Layer 2 (filed): flats in the placement

**T4. Joint convexity in the placement** (filed §4; over ℚ, G2; statuses (c) T3, (d) T1 given (c) (G6), (a) T1 given (c), (d), (b) T1 given (a)).

Let val be a tensor valuation on a set P with pair distance d.

- **(a) Joint convexity.** Let T be a tensor on legs V, r ∈ [0, 1], and y, y′, z : V → P with, at every leg v:
  - d(y_v, z_v) = r·d(y_v, y′_v);
  - d(z_v, y′_v) = (1 − r)·d(y_v, y′_v).

  Then val(T; z) ≤ (1 − r)·val(T; y) + r·val(T; y′).
- **(b) E-flats.** For an E-flat F and every tensor T on V, y ↦ F(T; y) is convex on E^V. Also F(T; y + c) = F(T; y) for every c ∈ E, where y + c is the translated family.
- **(c) Extension.** Let Ω be a finite set with weights w_ω ≥ 0 summing to 1, Z a set, and σ_ω : Z → P maps. Then there is a tensor valuation G on P ⊔ Z with two properties:
  - its restriction to P is val;
  - G ≤ Σ_ω w_ω·val_ω, where val_ω is val pulled back along id ⊔ σ_ω (T2(c)).
- **(d) Curvature (CN) inequality.** Let x, c, v ∈ P and r ∈ [0, 1] with d(x, c) = r·d(x, v) and d(c, v) = (1 − r)·d(x, v). Then for every z ∈ P:

  d(c, z)² ≤ (1 − r)·d(x, z)² + r·d(v, z)² − r(1 − r)·d(x, v)².

Route:
- **(c)** The source's proof has two steps:
  - an extension theorem for multiplicative monotone functionals below a majorant on finite label sets;
  - an ultralimit over the finite subsets of Z.

  It is not outlined in the filed text. The design names where the difficulty lies (Risks). No Tau Ceti roadmap supplies it: AsymptoticSpectra has the duality theorem only.
- **(d)** G6: the pair distances of tensor valuations on finite sets form a class meeting the hypotheses of P2 6.2. Route step 2 of P2 6.2 gives the CN inequality for every member. Restrict val to {x, c, v, z} along the inclusion (T2(c)).
- **(a)**
  - Apply (c) with Z = V, weights 1 − r and r, and σ = y, y′.
  - Write v* for the new point of Z belonging to the leg v. The two-leg equality tensor bounds the G-distances from v* to y_v and to y′_v by r·D and (1 − r)·D, with D = d(y_v, y′_v). The triangle inequality makes both bounds equalities.
  - (d) for G, with v* as the middle point and z_v as the fourth point, gives d_G(v*, z_v)² ≤ (1 − r)r²D² + r(1 − r)²D² − r(1 − r)D² = 0.
  - Transport (T2(b)) moves the legs between points at distance 0 for free. So val(T; z) = G(T; new points) ≤ (1 − r)·val(T; y) + r·val(T; y′).
- **(b)**
  - For z = (1 − r)y + r·y′ in E, the hypothesis of (a) holds.
  - For fixed T and y, c ↦ F(T; y + c) is convex. Transport to the placement with every leg at c bounds it above by Σ_v ‖y_v‖·log card X_v.
  - A convex function on a real vector space that is bounded above is constant on every line, hence constant.

Comparison: P2 1.1–1.2 state (a)–(b) for local prices at their width, in particular for geometric prices, by another route. P2 lists insertion and curvature for SP's price systems as outside its scope, and (c)–(d) are that material.

Needs: T2, T3; P2 6.1, 6.2; Mathlib `ConvexOn`, `Ultrafilter`. Locators: LSG/EvalLePow.lean; LSG/ComapComapSubmoduleInlToRightData.lean; LSG/TensorValuationSpec.lean; TVM/Spec.lean; TVM/CommIcc.lean; LSG/FlatHG.lean.

**T5. The shared bit of a flat** (filed §5; T1 given T4(b); G3).

For every E-flat F, every finite family y : V → E and every finite nonempty M:
- F(Δ_V(M); y) = W(y(V))·log card M, with W the W of SP 8.1 and W(∅) = 0;
- equivalently, δ(y) = W(y(V)).

In ℝ², W is the integral of the conventions (T3(e)).

Route:
- By T2(b), F(Δ_V(M); y) = δ(y)·log card M. Both sides vanish when V is empty.
- On finite subsets of E, δ has these properties:
  - it is monotone and intersecting submodular (T2(b));
  - it equals the distance on pairs;
  - on triples it is at most half the perimeter;
  - it is jointly convex. This is T4(b) applied to Δ_K(2) on a finite leg set K.
- SP 8.3 with C = E then gives δ = W.

The source instead argues in the plane: hull monotonicity, closed polygons, zonotopes and difference bodies. That route is a comparison. For a geometric price the statement is T3(b) and does not need T4.

Needs: T2–T4; SP 8.1, 8.3. Locators: LSG/VleftIdentity.lean; LSG/ConvexHullLeSum.lean; PT/ProductSubmodules.lean; PV/Pattern.lean.

### Layer 3 (filed): Liouville flat certificates

**T6. Liouville flat certificates** (filed §6; definitions; the existence theorem T1 given T8 and P2 9.2(b), placed after T8, G5).

**S-adic approximations.** Let F be a flat, x = (T; y) a labelled tensor, S a finite set of primes, and s, B, c real. F has S-adic approximations of x with parameters (s, B, c) if, for infinitely many m, there are integers b_p ≥ 0 and tensors y_p (p ∈ S) in the format of T^⊗m with the following properties.
- For every p ∈ S:
  - y_p is integral;
  - abs(y_p(z)) ≤ e^(Bm) at every index z;
  - every value of T^⊗m − y_p lies in p^(b_p)ℤ;
  - F(y_p; y) ≤ s·m whenever y_p ≠ 0, where y_p carries the labels of x.
- Separately, and also when S is empty (the empty product being 1), abs(T^⊗m(z))·e^(cm) ≤ ∏_(p∈S) p^(b_p) at every index z.

**Certificates.** A Liouville flat certificate (the readable edition's name; no attribution is meant) is a pair (K, F) with:
- (i) K a closed set of flats;
- (ii) every member of K positively homogeneous;
- (iii) F ∈ K;
- (iv) minimality: G ∈ K and G ≤ F imply G = F;
- (v) the Liouville clause, stated next.

The Liouville clause: for every finite list L of labelled tensors whose labels have norm ≤ 1, and all δ, κ > 0, there is a real C with the following property. Suppose:
- x = (T; y) is integral and nonzero, with labels of norm ≤ 1;
- N ≥ 1 is real, and the support of T lies in a box ∏_v A_v (A_v ⊆ X_v) with Σ_v log card A_v ≤ N;
- S is a finite set of primes, and v, s, B are real;
- v ≤ G(x) for every G ∈ K with G(l) ≤ F(l) + δ for all l ∈ L;
- F has S-adic approximations of x with parameters (s, B, C·N).

Then v − κN ≤ max(s, 0).

**Theorem.** A Liouville flat certificate exists.

Route (G5):
- T8 shows that ({F}, F) is a certificate for F from a geometric price over ℚ with the height inequality.
- P2 9.2(b) at the number field ℚ supplies such a price.

Comparison (not planned): the source's chain has four steps:
1. a lower bound for the dyadic four-cycle tensor against contractions of {0, ±1} tables, which has the shape of P2 8.1;
2. a tensor valuation on four labels, monotone for the two-error comparison, that violates the four-point condition (AP 4.1, P2 8.2);
3. a flat with the same monotonicity;
4. the closed set of homogeneous flats with that monotonicity, with a Zorn-minimal F (T3(c)).

No equivalence between the two forms is asserted.

Needs: T3, T8; P2 9.2(b). Locators: LSG/FlatAndLiouvilleCertificate.lean; TV/DyadicCycleApproximation/DyadicCycleLowerBound.lean, DyadicFourCycleTable.lean, MemConst.lean; TV/LiouvilleFlats/EuclideanSpaceSingle.lean, GetIntegral.lean, NonemptyLiouvilleFlatCertificate.lean; LSG/FlatHG.lean (comparison).

**T7. Near-minimality** (filed §7; T1; G4).

Let (K, F) satisfy clauses (i)–(iv) of T6. For a finite list L of labelled tensors with labels of norm ≤ 1 and δ > 0, put N(L, δ) = {G ∈ K : G(l) ≤ F(l) + δ for all l ∈ L}.
- (a) Each N(L, δ) is compact and contains F. Also N(L ⊔ L′, min(δ, δ′)) ⊆ N(L, δ) ∩ N(L′, δ′).
- (b) For every labelled tensor x and every ε > 0 there are L and δ with F(x) − ε ≤ G(x) for every G ∈ N(L, δ).

Route:
- (a) These are closed subsets of the compact space of flats (T3(c)).
- (b)
  - Let G lie in every N(L, δ). Then G ≤ F on labelled tensors with labels of norm ≤ 1.
  - Scaling the labels of any (T; y) by 1/(1 + Σ_v ‖y_v‖), and using homogeneity of G and F, gives G ≤ F everywhere. Minimality then gives G = F.
  - So the compact set {G ∈ K : G(x) ≤ F(x) − ε} misses the intersection of the closed, downward directed family (a), and therefore misses one member.

The Part II (§20) uses this as the only way minimality enters.

Needs: T3, T6. Locator: LSG/FlatHG.lean.

**T8. A certificate from an arithmetic geometric price** (filed §8; T1; G5).

Let H be a geometric price over ℚ (AP 8.5) that satisfies the height inequality (AP 11.1). Put F = (ln 2)·H on nonzero tensors and F = 0 on zero tensors. Then:
- F is a positively homogeneous flat;
- ({F}, F) is a Liouville flat certificate whose clause holds with C = 1 for all L, δ, κ.

By P2 9.2(b) for the number field ℚ, such an H exists. This gives the theorem of T6. The implication is not part of the source development.

Route:
- **Certificate fields.**
  - F is a positively homogeneous flat by T3(b).
  - {F} is closed (T3(c)), and clauses (ii)–(iv) are immediate.
- **Reduction.**
  - For the clause with C = 1, take G = F: then v ≤ F(x), so it is enough to show s ≥ F(x). Suppose s < F(x).
  - If S is empty, the separate condition fails for every m ≥ 1, since T^⊗m has a nonzero integer value. So S is nonempty.
- **Exponents.**
  - Let M ≥ 1 be the largest abs(T(z)). At an index where abs(T^⊗m) = M^m, the separate condition gives Σ_p b_p·log p ≥ m(log M + N).
  - Replace each b_p by min(b_p, ⌈m(log M + N)/log p⌉). The congruences survive, the sum stays ≥ m(log M + N), and b_p·log p/m stays bounded.
  - Along a subsequence, b_p·log p/m → r_p, with Σ_p r_p ≥ log M + N.
- **Height inequality.**
  - Fix η > 0. For large m, the y_p have H-value at most m(H(x) − δ′), with δ′ = (F(x) − s)/ln 2 > 0. Their p-adic distance to T^⊗m is at most p^(−b_p) ≤ 2^(m·a_p), with a_p = −(r_p − η)/ln 2.
  - The height inequality over ℚ (n_p = 1; arch is log₂ of the Euclidean norm of the values) gives Σ_p (r_p − η) ≤ log ‖T‖ ≤ log M + N/2. The last step holds because T has at most e^N nonzero values.
  - Hence N ≤ 2·card(S)·η for every η > 0, contradicting N ≥ 1.

Units: AP counts in bits and gives zero tensors the value −∞. The translation is T2(a).

Needs: T3, T6; AP 8.5, 9.3, 11.1; P2 9.2(b). Locator: LSG/FlatAndLiouvilleCertificate.lean (the clause).

### Layer 4 (filed): leg valuations, planar tensor families and partition paths

**T9. Leg valuations and weighted type-class values** (filed §9; T1, except (d) T3).

Fix a finite leg set V. A leg valuation on V is φ = (val, w, (w_S)_(S⊆V)), where:
- val is a real function on tensors on V over all finite alphabets;
- w is real, and w_S ∈ [0, w] for each S ⊆ V.

It satisfies:
- (mono) val(S) ≤ val(T) if S ≠ 0 is an integer restriction of T;
- (sub) val(S ⊗ T) ≤ val(S) + val(T) for S, T ≠ 0;
- (pow) val(T^⊗n) = n·val(T) for T ≠ 0 and n ∈ ℕ;
- (sum) val(Σ_(i∈ι) T_i) ≤ s + w·log card ι for a finite family of one format with Σ_i T_i ≠ 0 and val(T_i) ≤ s whenever T_i ≠ 0;
- (deg) val(S) ≤ val(T) if S ≠ 0 is a polynomial degeneration of T with integer coefficients;
- (eq) val(T ⊗ Δ_S(M)) = val(T) + w_S·log card M for T ≠ 0, S ⊆ V and M finite and nonempty.

**Type classes.** For n ≥ 1 and letter counts τ = (τ_v : X_v → ℕ), T^⊗n|τ keeps the values of T^⊗n at the words whose letters at each leg v occur with counts τ_v, and is 0 elsewhere.

**Weighted type-class value.** For weights wt_v : X_v → ℝ and T ≠ 0, Ψ_φ(T, wt) is the supremum, over n ≥ 1 and τ with T^⊗n|τ ≠ 0, of

[val(T^⊗n|τ) + Σ_v Σ_a wt_v(a)·τ_v(a)]/n.

Statements:
- (a) For a tensor valuation on P and y : V → P, the triple (T ↦ val(T; y), δ(y), (δ(y|_S))_S) is a leg valuation.
- (b) For T ≠ 0:
  - Ψ_φ(T, wt) is finite;
  - val(T^⊗n|τ) + Σ_v Σ_a wt_v(a)·τ_v(a) ≤ n·Ψ_φ(T, wt) whenever T^⊗n|τ ≠ 0;
  - Ψ_φ(T, 0) = val(T).
- (c) If Σ_v wt_v(x_v) ≤ Σ_v wt′_v(x_v) + c at every x with T(x) ≠ 0, then Ψ_φ(T, wt) ≤ Ψ_φ(T, wt′) + c.
- (d) Let S ≠ 0 be an integer restriction of T by matrices A_v, or a polynomial degeneration of T with integer coefficients A_v. Suppose Σ_v ws_v(x_v) ≤ Σ_v wt_v(z_v) whenever T(z) ≠ 0 and every A_v(x_v, z_v) ≠ 0. Then Ψ_φ(S, ws) ≤ Ψ_φ(T, wt).

**Placed weighted tensors.** A placed weighted tensor a = (T; y, wt, c) is a tensor T on legs V with positions y : V → ℝ², weights wt and a real constant c. For a flat F and T ≠ 0:
- its value is Φ_F(a) = Ψ_φ(T, wt) + c, with φ the leg valuation of F at y from (a);
- for G > 0, its exponential value is e_G(a) = exp(Φ_F(a)/G).

For T = 0, e_G(a) = 0.

Route:
- (a) T2(b) gives every clause. (sub) and (pow) come from (mul), since the one-letter tensor has value 0. For (sum), drop the zero terms; all values vanish when δ(y) = 0 (SP 4.2).
- (b)
  - T^⊗n|τ is an integer restriction of T^⊗n by diagonal 0/1 matrices. This bounds the expression by n·(val(T) + Σ_v max wt_v).
  - Conversely, T^⊗n is the sum of at most (n + 1)^(Σ_v card X_v) type-class parts. So n·val(T) ≤ max_τ val(T^⊗n|τ) + w·Σ_v card X_v·log(n + 1). Divide by n and let n → ∞.
- (c) Compare letter by letter at a word of the support.
- (d) is the source's.

Needs: T1–T3; SP 4.2. Locators: PV/GNonnegSSup.lean; PV/PolynomialGNonneg.lean; PT/ProductSubmodules3.lean.

**T10. Planar tensor families and contraction** (filed §10; (c), (g), (h) and the constant part of (b) T1; (a), the product part of (b), (d), (e), (f) T3).

Weights add over legs: wt(x) = Σ_v wt_v(x_v).

**Local restriction.** A local restriction a ≼₁ b of placed weighted tensors consists of:
- a finite set of places with positions;
- an assignment of every leg of a and of b to a place at the leg's own position;
- rational coefficients A_ζ(x, x′) at each place ζ, depending only on the letters of the legs assigned to ζ.

They must satisfy:
- a.T(x) = Σ_(x′) ∏_ζ A_ζ(x, x′)·b.T(x′);
- wt_a(x) + c_a ≤ wt_b(x′) + c_b whenever b.T(x′) ≠ 0 and every A_ζ(x, x′) ≠ 0.

≼ is the reflexive transitive closure of ≼₁. A local degeneration of degree e takes coefficients in ℚ[X], with the coefficient condition of T1.

**Planar tensor families.** A planar tensor family over a finite index set A is a family (T_α)_(α∈A) of tensors on common legs, with common positions, weights and constant. The operations are:
- raising the constant;
- scaling positions, weights and constant by t;
- reflecting the positions in the first axis;
- reindexing;
- the trivial family over A: one leg at the origin with alphabet A, T_α the indicator of α, and weights and constant 0;
- the product of families over A and B: a family over A × B with juxtaposed legs, multiplied tensors, the weights of both factors, and the sum of the constants;
- the assembly over ι × A of families a_i (i ∈ ι) over A, described next.

The assembly has the following structure:
- a new leg at the origin records i, with weight c(a_i) at i;
- every leg of every a_j gets an extra blank letter of weight 0;
- the tensor at (i, α) is (a_i)_α on the legs of a_i when the new leg carries i, no leg of a_i is blank and all legs of the a_j (j ≠ i) are blank; otherwise it is 0;
- the constant is 0.

Local restriction of families uses the same coefficients for every index, and every position of the smaller family must be 0 or a position of the larger. Families related both ways are equivalent.

**Contraction.** For families t over B and u over A, a rational B × A matrix k and s ∈ ℝ, the contraction is the following placed weighted tensor:
- the legs of t and of u side by side, those of t translated by (0, s);
- the tensor Σ_(β,α) k_βα·t_β(x)·u_α(x′);
- the weights kept and the constants added.

Two special cases are used:
- The contraction at height s of rows b_k (k ∈ κ) and columns a_i (i ∈ ι) over one A, with a rational κ × ι matrix m, is that of the two assemblies with k((k, β), (i, α)) = [β = α]·m_ki, its constant lowered by s·log card A.
- The pair contraction of t and u over one A uses k = [β = α], with constant lowered by s·log card A.

When A is empty, either tensor is 0.

For a flat F and G > 0:
- (a) If a ≼ b, or a is a local degeneration of b, then e_G(a) ≤ e_G(b), and Φ_F(a) ≤ Φ_F(b) when a.T ≠ 0.
- (b) The exponential value of the juxtaposition of two placed weighted tensors is the product of theirs. Raising the constant by c multiplies e_G by e^(c/G).
- (c) For M finite and nonempty, Φ_F(Δ_V(M); y, 0, 0) = W(y)·log card M.
- (d) *Sum bound:* if W(y) ≤ G, then e_G(T_1 + ⋯ + T_n; y, wt, c) ≤ Σ_i e_G(T_i; y, wt, c).
- (e) *Block bound:* let S be a set of legs and c_v : X_v → C maps to a finite nonempty set with c_u(x_u) = c_v(x_v) for u, v ∈ S wherever T(x) ≠ 0. Let v₀ ∈ S and 0 < G ≤ W(y|_S). Then Σ_(γ∈C) e_G(T restricted to c_(v₀)(x_(v₀)) = γ) ≤ e_G(T), with the other data fixed.
- (f) *Copying:* in the setting of (e), without the bound on G, add legs at positions q_j (j ∈ Q) with alphabet C and weight 0, which must carry the letter c_(v₀)(x_(v₀)). This multiplies e_G by at most exp((W(y|_S, q) − W(y|_S))·log card C/G).
- (g) *Log-convexity:* for θ ∈ [0, 1], e_G at positions (1 − θ)y + θy′, weights (1 − θ)wt + θwt′ and constant (1 − θ)c + θc′ is at most e_G(y, wt, c)^(1−θ)·e_G(y′, wt′, c′)^θ.
- (h) *Symmetries:*
  - Φ_F is unchanged by translating all positions (T ≠ 0);
  - if F is positively homogeneous, scaling by t ≥ 0 multiplies Φ_F by t, so for t > 0, e_(tG) of the scaled tensor equals e_G of the original;
  - Φ_(F′)(a) = Φ_F(reflected a) for the mirror flat (T3(d)).

Route:
- (c) is T9(b) with T5.
- (g) Ψ is a supremum of functions jointly convex in (y, wt): convex in y by T4(b), linear in wt. Then exponentiate.
- (h) uses T4(b), homogeneity at each T^⊗n|τ, and the definition of F′.
- The constant part of (b) is the definition.
- The rest is the source's:
  - (a) applies T9(d) place by place;
  - (d) uses the soft-maximum form of the ordinary-sum law for type classes, valid when W(y) ≤ G;
  - (e) uses the equality-tensor law at legs where the colour is visible.
- The product part of (b) may have a short route: the type classes of a juxtaposition are products, and T9(b) at common multiples of n applies. If so, the design writes it and records T1.

Needs: T3–T5, T9. Locators: PT/ProductSubmodules3.lean; PT/ExpMulReflTransGen.lean; PT/ProductSubmodules.lean.

**T11. Uniform dyadic samples and the family of a path** (filed §11; (a) T1; (b), (c) T2).

The alphabet is binary (EPGM 1.1). Partitions, π_I, H_I (in nats), paths and finitely supported filtrations are those of EPGM 1.2, 3.1, 4.1 and 4.3.

Definitions:
- **Uniform dyadic samples.** For a finite set I of coordinates and j ≥ 0, a uniform dyadic sample is a sequence ω of length 2^j of points of {0, 1}^I in which every point occurs equally often. There is none when j < card I.
- **The counts λ_j.** For a partition Y, [ω]_Y is the sequence whose i-th term is the set of points b of the cube such that ω_i and b, extended by 0, are Y-equivalent. For j ≥ card I, λ_j(Y) is the log of the number of distinct [ω]_Y.
- **The cost c_j.** Put w_j = (2/2^j)^(1/2). For j ≥ card I and a path x, c_j(x) = (w_j/2)·∫_0^∞ λ_j(x_t) dt wherever the integral exists. It exists for every finitely supported filtration.
- **Jump sets.** A path x jumps only at a finite set E of positive reals if x_s = x_t whenever 0 < s ≤ t and no e ∈ E has s ≤ e < t.
- **The family of x at stage j.** It is defined for x jumping only at finite sets, with E(x) the least such set:
  - its index set is the set of samples;
  - it has one leg at the origin, with alphabet the samples;
  - for each e ∈ E(x), it has a leg at (e·w_j, 0) with alphabet the sequences of length 2^j of subsets of the cube;
  - T_ω is the indicator of the letters (ω; [ω]_(x_e) for e ∈ E(x));
  - the weights are 0 and the constant is −c_j(x).
- **Product families.** For integers n_r ≥ 1 (r < q), points p₀, p_r and a real c, the product family over ∏_r {0, …, n_r − 1} has:
  - a leg at p₀ carrying ω, and a leg at p_r carrying ω_r;
  - T_ω the indicator of these letters;
  - weights 0 and constant c.

Statements:
- (a) Every finitely supported filtration jumps only at a finite set of positive reals, and the intersection E(x) of all such sets is one of them.
- (b) For every finite I there is C with abs(λ_j(Y) − 2^j·H_I(Y)) ≤ C(j + 1) for every partition Y and every j ≥ card I.
- (c) Let j ≥ card I and let Y_0 ≤ Y_1 ≤ ⋯ ≤ Y_q = ⊤ be partitions with Y_0 ≤ π_I. Then there are integers n_0, …, n_(q−1) ≥ 1 and a bijection e from the samples onto ∏_r {0, …, n_r − 1} such that:
  - log n_r = λ_j(Y_r) − λ_j(Y_(r+1));
  - for every m, [ω]_(Y_m) = [ω′]_(Y_m) if and only if e(ω)_r = e(ω′)_r for all r ≥ m.

Route:
- (a) The positive suprema of the finitely many level sets form such a set, by monotonicity and left continuity. Any such set contains every positive time at which x changes.
- (b), (c) follow the source:
  - The symmetric group on the 2^j positions acts transitively on the samples and preserves the fibres of every map ω ↦ [ω]_Y.
  - The set of values of [ω]_Y is a type class: every class of Y on the cube occurs with a fixed frequency.
  - For (b), its log-size is 2^j·H_I(Y) up to O(j), by the method of types (LargeDeviations 6.1). The design writes this identification and may record T1 for (b).

Needs: EPGM 1.1, 1.2, 3.1, 4.1, 4.3; T10; LargeDeviations 6.1. Locators: PP/UniformDyadicSamples.lean; PT/UltrafilterRec.lean; FE/SumEqSubmodule.lean.

**T12. Exact evaluation and the pair limit** (filed §12; T1, G7).

- (a) Let n_r ≥ 1 (r < q) be integers, p₀, p₀′, p_r, p′_r points, and c, c′, s reals. Take the pair contraction at height s of the product family (n, p₀′, p′, c′) as rows and the product family (n, p₀, p, c) as columns. For every flat F, its Φ_F is

  c′ + c + Σ_r (W(p₀, p_r, p₀′ + (0, s), p′_r + (0, s)) − s)·log n_r.
- (b) Let n_r(j) ≥ 1 (r < q, j ∈ ℕ) with log n_r(j)/2^j → e_r > 0. For ξ ∈ ℝ^q, let P_j(ξ) be the product family for n(j) with:
  - p₀ = (−w_j^(1/2), 0) and p_r = (w_j·ξ_r/e_r^(1/2), 0);
  - constant −(w_j/2)·Σ_r (ξ_r/e_r^(1/2))·log n_r(j) − (w_j^(1/2)/2)·Σ_r log n_r(j).

  Then for all ξ, ζ ∈ ℝ^q, e_1 of the pair contraction at height 1 of P_j(ζ) (rows) and P_j(ξ) (columns) tends to exp(‖ξ − ζ‖²/2).

Route:
- (a) G7. The contraction tensor is the indicator that the letters at p₀, p₀′ + (0, s), p_r and p′_r + (0, s) agree componentwise. Grouped on sites, it is the juxtaposition over r of the four-leg equality tensors with alphabet {0, …, n_r − 1}. Then:
  - T2(a) and T1(b) give val as the price of that grouped tensor;
  - padding and (mul) split it over r;
  - T5 gives each factor the value W(four points)·log n_r;
  - T9(b) gives Φ_F = val + constant, and the constant is c + c′ − s·Σ_r log n_r.
- (b) Apply (a) with s = 1.
  - For large j, w_j·ξ_r/e_r^(1/2) ≥ −w_j^(1/2), and likewise for ζ. So the four points span a trapezoid with parallel sides of lengths a_r + w_j^(1/2) and b_r + w_j^(1/2) at heights 0 and 1, where a_r = w_j·ξ_r/e_r^(1/2) and b_r = w_j·ζ_r/e_r^(1/2).
  - By T3(e), W = (a_r + b_r + 2w_j^(1/2) + 1 + (1 + Δ_r²)^(1/2))/2 with Δ_r = a_r − b_r.
  - The constants cancel every term except Σ_r ((1 + Δ_r²)^(1/2) − 1)/2·log n_r(j). Since w_j² = 2/2^j and log n_r(j)/2^j → e_r, this tends to Σ_r (ξ_r − ζ_r)²/2.

Status note: T1 as a route, resting on T5 and so on T4(c) (T3). For the certificate of T8, T5 holds by T3(b) alone (Risks).

Needs: T1–T3, T5, T9, T11. Locators: FE/SumEqSubmodule.lean; FE/TagCondition.lean; FE/ExpNonnegRangeCons.lean.

## Suppliers

This roadmap is not in the merge order. It goes after its last supplier, EntropyProfilesAndGaussianModels (merge order 500).

- **SpectralPointsOfPlacedTensors** (merge order 496; roadmap pull request #6836, open): Conventions, 1.1–1.4, 3.4, 4.1–4.4, 5.1, 5.3(a)–(b), 7.2(a), 7.3, 7.4, 8.1, 8.3; 9.2 for the four-point condition (comparison).
- **ArithmeticTensorPrices** (merge order 497; on main): 8.3, 8.4, 8.5, 9.3(b)–(c), 11.1. AP 4.1–4.2 and 8.1 are for comparison only.
- **ArithmeticTensorPricesPartII** (merge order 498; roadmap pull request #6991, open):
  - 6.1, the wire laws over every field;
  - 6.2, through its route step 2 (G6, Risks);
  - 9.2(b), an arithmetic geometric price over ℚ with the height inequality.

  P2 1.1–1.2, 8.1, 8.2 and 8.4(c) are for comparison only.
- **EntropyProfilesAndGaussianModels** (merge order 500; roadmap pull request #7099, draft): 1.1, 1.2, 3.1, 4.1, 4.3, used in T11.
- **IntegralGeometryOfConvexBodies** (on main): 1.4 (the surface area in dimension 2), for T3(e). Also 5.3, through SP 8.1.
- **MeanWidthAndCauchyFormulas** (on main): 4.3, Cauchy's perimeter formula, as an alternative in T3(e). Also 3.3, through SP 8.1.
- **LargeDeviations** (on main): 6.1, the method of types, for T11(b).
- **CATZeroSpaces** (on main): 1.1 gives the name and form of the CN inequality of T4(d), as in P2 6.2.
- **Mathlib:** matrices over ℚ and ℤ[X] (`Matrix`, `Polynomial`), `ConvexOn`, `Ultrafilter`, Tychonoff (`isCompact_univ_pi`), `EuclideanSpace ℝ (Fin 2)`, `intervalIntegral`, `Real.log`. Zorn's lemma is needed only by the source's chain, which G5 does not plan.
- **Tau Ceti**, through SP: `CoordTensor`, and `TauCeti.intrinsicVolume` behind SP's `firstIntrinsicVolume`.
- **Not used:** AsymptoticSpectra. Its duality theorem does not give the extension below a majorant of T4(c). EntropyProfilesAndGaussianModelsPartII is a supplier of the Part II, not of this roadmap.

## Consumers

The consumers cite the filed numbers. The design's table must cover each number listed here.

- **GaussianModelsFromPlanarPricesPartII** (#37051) cites §§1–12 by bare number. Explicitly it uses:
  - §2(b) (decompositions do not raise values) and §3(d) (the mirror flat);
  - §5 (the shared bit is W) and §6 (certificates);
  - §7(a), (b) (near-minimality, in its §20) and §8;
  - §9 and §9(a) (leg valuations of a flat);
  - §10(a), (d), (e), (g), (h) (monotonicity, sum and block bounds, log-convexity, scaling);
  - §11(c) (the product decomposition of samples) and §12(b) (the pair limit, for its Euclidean Gaussian functionals).
- **ArithmeticGaussianGeometriesPartII** (#37072) cites §§6 and 8 in its §8, for the existence of an arithmetic Gaussian geometry. It needs a certificate in the sense of §6, which it records as status T3, and it notes that §8 builds one from an arithmetic geometric price.
- **RankDimensionComparisonAndPrimeVanishingPartIII** (#37240) cites §6 as the root input of its chain of links, at status T3.
- **Status change for these consumers.** Under G5 the existence theorem of §6 becomes "T1 given P2 9.2(b)". The two consumers' status lines for that link can be updated when their designs are written. The definition of a certificate is unchanged.
- **Indirectly**, through the binary model that the Part II builds (its §22): the other targets of the family that need a binary model, for example ArithmeticGaussianGeometries (#37071), the Arakelov-degree, filtered-binary-form and prime-power targets (#37110, #37111, #37138, #37139, #37161, #37162). They do not cite this target (report).
- **Could not cite it**, because they come earlier in the merge order:
  - SP 8.3, whose hypothesis (i) T4(b) supplies for every price system on ℝ² over ℚ. This roadmap records the consequence as T5.
  - P2 1.1, the local-price form of T4(a).

  A later continuation of SP on insertion and curvature, which P2 lists as outside its scope, could cite T4(c)–(d).

## Sources

- **AAC26.** The readable edition of the Alpöge–Anonymous–Claude Lean proofs: GitHub repository AndrewVSutherland/alpoge-anon-claude, folder projects/11-abc-roth-subspace-class-groups/src/, at commit 91ea0fd (still the head on 2026-12-17).
  - Licence: Apache-2.0. The NOTICE names Levent Alpöge for the original release and Andrew V. Sutherland for the edition.
  - Licence class author-page (the edition author's own repository). Recorded in sources.toml under the family's key AAC26; the fetched file is LSG/FlatAndLiouvilleCertificate.lean.
  - All 28 files the filed text cites exist at that commit (tree listing).
  - All 28 were read through the sources service at that commit. 27 came as raw files. FE/SumEqSubmodule.lean was read as its github.com page, because the raw file was refused as an unrecognised file type. None contains sorry or an axiom.
  - For G6, two further files were read: TVM/Spec.lean and TVM/CommIcc.lean.
  - The files are listed at each target above.
  - AAC26 is cited for definitions and proof routes. It is machine-written and unrefereed, and its identifiers are not reused as Lean names (Risks).
- **No classical source is needed.** Tychonoff's theorem, Zorn's lemma, ultrafilters and convexity come from Mathlib. W, the method of types and the CN inequality come from roadmaps on main or earlier in the merge order, which cite their own sources.
- **Nothing was requested.** No text is missing.

## Risks

- **T4(c) is the one hard statement owned here, with only the source's proof.**
  - T4(a), (b), (d), T5, T10(c), (g), (h) and T12 rest on it.
  - The difficulty is an extension theorem for multiplicative monotone functionals below a majorant on finite label sets. In the source this is a construction with exponential polynomial matrices over ℚ, followed by an ultralimit over finite subsets.
  - The design should outline the extension step if it can (status T2), naming where the difficulty lies.
  - *Mitigation:* the chain to the Part II's binary model also has a complete route that avoids T4(c), for the certificate of T8. There F comes from a geometric price, so T4(a)–(b) for F are P2 1.1–1.2, and T5 for F is T3(b). The design should record that route next to T5, T10 and T12. Stating those targets for general flats is still the library statement.
- **The CN inequality is in P2's route, not in its statement.** P2 6.2 states (a) and (b). The CN inequality for members of 𝒞 is proved in its route step 2, which P2 writes in full.
  - The design asks P2 for an addition, for example a part (c) of 6.2: "every member of 𝒞 satisfies the CN inequality".
  - Until the addition lands, T4(d) cites that route step by name and stays T1 only in that weaker sense.
  - The source's own argument (TVM/Spec.lean) is the fallback reference.
- **P2 9.2(b) is a machine-written result.** Its route rests on theorems of OAI26lib (machine-written, unrefereed), as P2 states. Through G5, the existence theorem of T6 inherits this. The filed text accepts the same dependence through the source's chain.
- **A long chain of unmerged suppliers.** SP (#6836), P2 (#6991) and EPGM (#7099) are open pull requests, and their numbers may move. The design re-checks every supplier number with `roadmaps overlaps` and the board branches.
- **Matching T8 with AP 11.1.** The design checks the quantifiers of AP 11.1's height inequality (rates, places, the precision 2^(m·a_p)) against the S-adic approximations of T6. The arithmetic of T8 was checked against the filed route; the exact form of the predicate is the design's to match.
- **Units and zero conventions.**
  - Here: nats, and zero tensors have value 0.
  - SP: bits, and zero tensors are left out.
  - AP: bits, and zero tensors have value −∞.

  Every transfer through T2(a) and T3(b) carries the factor ln 2 and the zero case. T8 is where all three meet.
- **T2- and T3-status parts in Layer 4.** These are T9(d), T10(a), the product part of T10(b), T10(d)–(f), and T11(b)–(c). The design names the difficulty for each part, and writes the routes suggested above for the product part of T10(b) and for T11(b) if they go through.
- **Lean statability.**
  - SP's Lean file states price systems over a field on a pseudometric space, labels, padding, the shared-bit price and W (`firstIntrinsicVolume`, `eq_firstIntrinsicVolume`). It does not state the grouping of legs along maps, which is not in Mathlib or Tau Ceti either.
  - So labelled tensors with grouping would be defined in this package: a structure in `Type 1` over all finite alphabets, as in the source. Alternatively, the package can state in SP's site form.
  - Likely headlines:
    - T5 in SP's vocabulary: every price system over ℚ on `EuclideanSpace ℝ (Fin 2)` has shared-bit price `firstIntrinsicVolume`;
    - T3(c), compactness;
    - T7;
    - the existence of a certificate, through T8.
  - T10–T12 need the planar families and may not be statable at reasonable cost.
- **AAC26 identifiers.** They must not be reused as Lean names. Examples: LabelledTensor, TensorValuation, Flat, IsPositivelyHomogeneous, Vleft, HasSAdicApproximations, LiouvilleFlatCertificate, applyTensorMaps, IsRationalTensorRestriction, tensorKroneckerProduct, tensorPower, equalityTensor, SupportBoxLogCardLE. The filed licence paragraph promises this for the machine-made ones, and the sibling packages follow the rule.
- **Size.** Twelve targets. T10 alone has many definitions and eight parts. The design may split T10 (definitions and operations; the bounds) and T6 (definitions; existence after T8), keeping the filed→design table.
