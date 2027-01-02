Verdict: part-ii
Name: ContinuousRankLatticesAndFiltrationsPartVI
Base: ContinuousRankLatticesAndFiltrations
Owner: none

# Continuous rank lattices and their filtrations, Part VI: integrated degrees of arbitrary families, L¹ filtrations and the trace, degrees at an element, the integrated rank distance, mixed moments, and finite-step filtrations of a bounded lattice with their signed Stieltjes measures

Filed as board issue #50375. The filed text (`packages/ContinuousRankLatticesAndFiltrationsPartVI/filed.md`)
is the specification, and the design reads all of it. This brief records why the target is a new
part of the ContinuousRankLatticesAndFiltrations family (CRLF), what the family, the other roadmaps
and the libraries already state and how this part must cite them (C1–C8), three general forms beside
the filed statements (G1–G3), and the risks. The report,
`reports/TARGET-ContinuousRankLatticesAndFiltrationsPartVI.md`, lists every search behind it.

## Scope

### Why `part-ii`

- The base, ContinuousRankLatticesAndFiltrations (main, merge order 6), states its filtration strand
  for square-integrable filtrations 𝔉(L) of a continuous rank lattice L: the integrated degree ID_deg
  only for deg(⊥) = 0 and L² filtrations (opening of its Layer 8, §8.1), the levelwise L¹ bound
  ∫ rd(x_a, y_a) da ≤ val(⊤)^(1/2)·d (§5.2) only as a bound, the rigidity of comparable filtrations
  with equal means only on 𝔉(L) (§8.1(d)), and superadditivity of integrated degrees only for
  finite-step filtrations of a continuous rank lattice with deg(⊥) = 0 (§8.2). Part IV (#7652,
  order 9) extends integrated degrees to arbitrary deg with deg(⊥) = 0, still on 𝔉(L) (§§5.1–5.3).
  Part V (board design, PR #50422 of the board) drops the moment conditions: real filtrations ℛ(K)
  of a complete lattice, their rank measures, direct images and convolution.
- This part continues the same strand in the same direction. It drops the normalisation D(⊥) = 0 and
  every structure on the index family (§1), drops the second moment in favour of the first (L¹
  filtrations, trace, degrees at an element, d₁: §§2–4), adds the mixed-moment and distance
  comparisons that need only first moments (§5), and drops the rank altogether for finite-step
  filtrations of a bounded lattice (§§6–8). Every section cites the base, Parts III–V and states the
  general form of a base or Part IV statement; the filed name follows the family's numbering, and
  Part V's design names this part as its consumer under that name.
- Base: ContinuousRankLatticesAndFiltrations, as for Parts II–V (the family's convention). Part V is
  the nearest supplier but is not yet a roadmap (C2).

### Not a duplicate: what is already stated

Searched by object in the base (main and its open revision #10754), Parts II–IV at their heads,
Part V's submitted design, every roadmap on main and in the open roadmap pull requests, the board's
packages, and the pinned Mathlib and Tau Ceti (report, "Searches"). Each filed section is new at its
own generality, except the clauses marked *cited* below, which the design imports and does not plan
again:

| Filed item | Stated already | Relation |
| --- | --- | --- |
| §1 ID_D(F), D arbitrary, F : ℝ → P arbitrary | CRLF Layer 8 opening, §8.1; CRLF IV §§5.1(a), (c), (d), 5.2(b), for x ∈ 𝔉(L) and deg(⊥) = 0 | general form; agreement theorem in §1(a) |
| §1(b)–(d) for finite-step families of a bounded lattice | MatroidOptimization §4.7 (planned, C3): Λ_h of step maps with its indicator, dilation and shift identities | §1 is the general form; MatroidOptimization §4.7 is the step-map instance |
| §2 L¹ filtrations, trace | nowhere (CRLF §§4.3, 8.1 define m on 𝔉(L) only) | new; tr = m on 𝔉(L) |
| §2(d) rigidity | CRLF §8.1(d), on 𝔉(L) | general form |
| §3 deg_x(U) | CRLF §8.1(b) (M(1_U, x) on 𝔉(L)); CRLF §4.3(e) slice measures | general form on 𝔉¹(L) |
| §4 d₁ | CRLF §5.2 (the L¹ bound on 𝔉(L)); CRLF IV §1.3(a) (as an integral bound) | new as a metric on 𝔉¹(L) |
| §4(d) | GaussianFamiliesOfFlags 2.3, clause (10) (board design): the d₁ bound for maps contracting gaps, on 𝔉(L) | general form (C6) |
| §5(e), the fact on finite measures | StochasticOrders §4.1 (main: stop-loss form of the increasing convex order of integrable probability laws); Tau Ceti `ConvexOn.integral_le_integral_of_integral_max_sub_zero_le`, `ConvexOn.integrable_of_integral_max_sub_zero_le` | probability-law case; the filed form (unequal masses, thresholds r ≥ 0, φ(0) = 0, values in [0, ∞], the moment inequality) is new (C4) |
| §6(a), (b) step maps of a bounded lattice and their sum | MatroidOptimization §4.7 (planned, C3) defines step maps over a linearly ordered field, the sum as the join of the X(a) ⊓ Y(b) over a + b ≥ t, dilations, shifts, commutativity | *cited* for these; the further rules of §6(b)–(f) are new |
| §8(c) superadditivity and additivity | MatroidOptimization §4.7 (planned, C3): superadditivity of Λ_h on step maps of any bounded lattice exactly when h is supermodular, reversed for submodular h | *cited*; the filed form (modular L, deg supermodular on a sublattice P) is an instance through P (G2) |
| §8(c) superadditivity, classical | CRLF §8.2 (finite-step filtrations of a continuous rank lattice, deg(⊥) = 0); Cor18 2.2.10, Lemma 3 (modular lattices of finite length) | special cases |

### No merge

Every open target and design on the board was compared by object (report, "Board"). None plans L¹
filtrations, the trace, degrees at an element, d₁, the comparison of pairs of filtrations, or the
signed Stieltjes measures and cuts of finite-step filtrations:

- DESIGN-ContinuousRankLatticesAndFiltrationsPartV (#50403, submitted as board PR #50422) is this
  part's supplier; its Scope excludes exactly what this part owns ("integrated degrees for arbitrary
  degree functions, filtrations with finite first moment and their trace, the integrated rank
  distance, mixed moments, or finite-step filtrations of bounded lattices with their own sum").
- GaussianFamiliesOfFlags (board design, blocked) works on 𝔉(L) with maps of ratio c; its 2.3
  clause (10) is the L² case of §4(d). A note for its author, not a merge (C6).
- SlopeLawsAndMaximisers I–II (board designs, blocked) treat finite measures on ℝ with stop-loss
  transforms and the order ≤_call (Part I §3(f): the increasing convex order for equal masses), and
  maximisers of degree minus slope times rank (Part II). §5(e)'s fact and §3(d)'s maximality are
  neighbours (C4), not the same statements.
- QuadraticDistanceLattices (board design) has an axiomatic "trace" on lattices with a squared
  distance; SwitchActivationAndDetectionPartII (board design) uses step maps of an arbitrary lattice
  through MatroidOptimization §4.7; PairedComplexesAndTheCapacityDeterminantPartVII, OppositeLengthCategories,
  PointInsertionForFlags and InterpolationByReferenceFlags treat other objects.

### What this part owns

The filed §§1–8, with section ids L.n where n is the filed section number (C1): Layer 1 is 1.1–1.3,
Layer 2 is 2.4–2.5, Layer 3 is 3.6–3.8, and filed §n(x) is L.n(x).

- **Layer 1, integrated degrees, L¹ filtrations and the trace.** 1.1 (filed §1): ID_D(F) for every
  D : P → ℝ and every F : ℝ → P into a bounded poset, with translation, box, dilation, linearity in D,
  comparison and rigidity. 1.2 (§2): 𝔉¹(L), the trace and its rules. 1.3 (§3): deg_x(U), its
  supermodularity, increments, interval filtrations, bounds, the stop-loss identity and
  superadditivity under ∗.
- **Layer 2, distances and mixed moments.** 2.4 (§4): d₁ as the rank distance of tr on 𝔉¹(L), its
  invariances, non-expansion and Lipschitz images. 2.5 (§5): M through degrees, box formula,
  comparison bounds, shift inequalities and moments, and the comparison of two pairs of filtrations
  with the fact on finite measures.
- **Layer 3, finite-step filtrations of a bounded lattice.** 3.6 (§6): the sum and its rules beyond
  MatroidOptimization §4.7, direct images, convolution along a map as a pointwise left Kan extension,
  duals and the modular criteria. 3.7 (§7): law_D(x), law_D(x, y) for every D : L → ℝ, moments,
  positivity, and trace and d₁ for a metric or a positive valuation. 3.8 (§8): cuts, the point-weight
  form, Stieltjes measures through two chains, and the sublattice forms of additivity and
  superadditivity with the Lovász comparison.

### Boundaries

- Not here (family): square-integrable filtrations, d, m, M, convolution on 𝔉(L) and the base's
  integrated degree (base, Parts II and IV); real filtrations, rank measures, reparametrisation, the
  quadrant representation and convolution on ℛ(K) (Part V). Cited, never restated.
- Not here (other owners): superadditivity of Λ_h on step maps of a bounded lattice and the basic
  step-map algebra (MatroidOptimization §4.7, C3); the increasing convex order of probability laws
  (StochasticOrders §4.1); the Lovász extension on the subsets of a finite set (MatroidOptimization
  §4.2, through CRLF IV §5.3).
- Completeness of (𝔉¹(L), d₁) is not filed and not asked; the design does not add it.
- No addition to any supplier: the filing asks none, and none is needed (Suppliers).

### Conventions and decisions for the design

- **C1. Numbering.** Section ids L.n with n the filed section number, letters kept (table in the
  report). Part V is cited at its design's ids, which are its filed numbers (filed §n(x) of Part V is
  its L.n(x): §1 → 1.1, §2 → 1.2, §3 → 1.3, §4 → 1.4, §5 → 2.5, §6 → 2.6, §7 → 2.7, §8 → 3.8,
  §9 → 3.9; checked clause by clause against its design at board PR #50422, report). No consumer
  cites this part yet, so the ids are free, but keeping the filed numbers costs nothing.
- **C2. Part V is a board design.** It has a submitted design (board PR #50422) and no merge-order
  entry or content pull request. This part comes after it in the merge order. At the design stage
  the Part V citations stay signed at its design's ids, with the sequencing shown on a clone that
  carries Part V's design README (the family's board-only-supplier precedent); at the package stage
  they take whatever form the worker's section check accepts for a supplier that is then still
  board-only. Every Part V clause the filing cites was read where it stands in that design and says
  what the filing uses (report, table).
- **C3. MatroidOptimization §4.7 owns the step-map algebra and its superadditivity.**
  HyperfiniteLengthCategoriesPartIV (accepted design, merge order 532) adds to MatroidOptimization
  Layer 4 a section §4.7, "the Lovász extension along chains of a lattice": for a lattice with ⊥ and
  ⊤, no modular law, a linearly ordered field K and h : L → K, step maps, their sum (the join of the
  X(a) ⊓ Y(b) over a + b ≥ t), dilations, shifts, Λ_h(X) = ∫ (h(X(t)) − h(0(t))) dt with its
  indicator, dilation and shift identities, and the theorem that Λ_h(X) + Λ_h(Y) ≤ Λ_h(X + Y) for all
  step maps exactly when h is supermodular (reversed for submodular h, with segment concavity). So:
  - filed §6(a)'s finite-step filtrations and §6(b)'s sum are its step maps and sum at K = ℝ; the
    design identifies them in its Conventions, cites §4.7 for commutativity, shifts and dilations, and
    states only the further rules of §6(b)–(f);
  - Λ_h at K = ℝ is ID_h of 1.1(a), since h(0(t)) = h(⊥) + [t ≤ 0]·(h(⊤) − h(⊥)); §4.7's identities are
    the step-map cases of 1.1(b)–(d);
  - filed §8(c)'s additivity and superadditivity are instances of §4.7 applied in the sublattice P
    (G2); the design does not plan them again, and the filed modular route through the κ inequality
    is not needed.
  §4.7 is not yet written (HLC IV has no package yet). Until it is, *Needs:* lines read
  "MatroidOptimization Layer 4 (its section on the Lovász extension along chains of a lattice)", as
  the brief of SwitchActivationAndDetectionPartII does (its C5); the exact id §4.7 appears in prose.
- **C4. The fact on finite measures in §5(e).** Its probability-law case with all thresholds is
  StochasticOrders §4.1 (stop-loss form, after Shaked–Shanthikumar Thm 4.A.2) and Tau Ceti
  `ConvexOn.integral_le_integral_of_integral_max_sub_zero_le` with
  `ConvexOn.integrable_of_integral_max_sub_zero_le` (convex φ on ℝ, probability laws with finite first
  moment, ordered stop-loss transforms at every t, tangent-line condition on the means). The filed
  fact has unequal masses, thresholds r ≥ 0 only, φ increasing convex on [0, ∞) with φ(0) = 0,
  integrals in [0, ∞], and the moment inequality; it is stated nowhere and stays this part's
  (marked "general statement" as filed). Two routes:
  - the filed one, through φ(u) = φ′₊(0)·u + ∫_(0,∞) max(u − r, 0) dφ′₊(r). This representation is not
    at the pins (searched, report); the design writes it with its route or uses the second route;
  - padding: add the mass difference at 0 to the lighter measure (this changes neither the stop-loss
    values at r ≥ 0 nor ∫ φ), divide by the common mass, extend φ to (−∞, 0) by its tangent line at 0,
    check the transforms at r < 0 from equal masses and ordered means, and apply the two Tau Ceti
    theorems (the second gives integrability under the smaller law when ∫ φ dμ < ∞).
  The moment inequality keeps the filed route (g(r) ≥ g(0) − V·r and u^p = ∫_0^∞ p(p − 1)r^(p−2)·max(u − r, 0) dr).
  SlopeLawsAndMaximisers §3(f) (board) is the equal-mass order on ℝ; prose only.
- **C5. One route to repair.** Filed §5(c), first bullet, assumes only const_a ≤ h (respectively
  only h ≤ const_b) but its route cites the increment bounds of §3(c), stated there under both bounds
  const_a ≤ x ≤ const_b. The lower increment bound needs only const_a ≤ x, and the upper only
  x ≤ const_b (deg_x(T) − deg_x(S) = a·(val(T) − val(S)) + ∫_(t>a) (val(x_t ⊓ T) − val(x_t ⊓ S)) dt, with
  a nonnegative integrand vanishing for t > b). The design states 1.3(c)'s increment bounds one-sided.
- **C6. Neighbours in prose only.** GaussianFamiliesOfFlags (board, no merge-order entry) 2.3 (10) is
  the L² case of 2.4(d); ArakelovDegreesOnArithmeticGaussianGeometriesPartII (#7271) 1.1, the grid
  lemma in a modular lattice with an error e, is at e = 0 and integer levels an instance of 3.8(c);
  HyperfiniteLengthCategoriesPartIV 3.10 compares with §4.7. CRLF Part II (order 589) is not used.
  None of these appears on a *Needs* line.
- **C7. One name, several domains.** x ∗ y on 𝔉(L) (base §7.1), on ℛ(L) (Part V 3.8) and on finite-step
  filtrations of a bounded lattice (3.6 here, MatroidOptimization §4.7); x^op on ℛ(K) (Part V 1.1(e))
  and on finite-step filtrations (3.6(f)); tr and d₁ on 𝔉¹(L) (1.2, 2.4) and on finite-step
  filtrations with a positive valuation (3.7(e)); ID_D here and ID_deg of the base (1.1(a)). Each
  agreement is a stated clause (1.1(a), 3.6(c), 3.7(e)), as filed. The companion Lean file restates
  the definitions it uses with identical bodies (base `degreeIntegral`, `IsJointRankMeasure`, `supConv`;
  Part V's real-filtration predicate), following the base's formal conventions.
- **C8. Lean setting and status.** The collection's files take a complete lattice with a metric and
  a length (the collection's class HasGap, not Tau Ceti's unrelated structure of that name) for §§2–5
  and a bounded lattice for §§6–8; the filed Settings
  paragraph reads the former as continuous rank lattices (CRLF III §§3.1, 4.1). Every section is filed
  T1. The 36 files the Source lines name were read at commit a2bbc6f: none contains sorry, admit or
  an axiom, and the locators checked cover the named declarations (report). Lean status is worded
  "in the files the Source lines name"; the status paragraph's list of items with no Lean proof at
  their own generality (§1, §2(b), §4(d), §6(c), §6(e), parts of §5(d), (e)) is carried over.

## Final targets

Notation: L, L′ continuous rank lattices (CRLF §1.1) with the complete-lattice structure of CRLF
§1.3(d); K a second continuous rank lattice in 2.5(e); ℛ(L) the real filtrations and x_(>a) the right
limits (Part V 1.1); 𝔉(L) the L² filtrations (CRLF §3.1); τ_x the tail (CRLF IV Conventions); μ_x,
ν_(x,y), σ_(x,U) (Part V 2.5); x ∗ y (Part V 3.8); const_c, shift_c, t·x, m, M, I(x, y, r) and d as in
the base; [P] is 1 if P holds and 0 otherwise. Locators are files of the collection (OAI26lib) under
lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD at the filed line ranges; "route only" marks a
statement with no Lean proof at its own generality.

- **1.1 (filed §1). Integrated degrees.** (a) For a bounded poset P, D : P → ℝ and F : ℝ → P, put
  Δ_D = D(⊤) − D(⊥) and I_F(t) = D(F(t)) − D(⊥) − [t ≤ 0]·Δ_D; F is D-integrable when I_F is
  Lebesgue integrable, and ID_D(F) = ∫ I_F. For x ∈ 𝔉(L), x is D-integrable exactly when the base's
  integrated degree of D − D(⊥) converges, with the same value; ID_val = m. (b) ID_D(F(· − c)) =
  ID_D(F) + c·Δ_D, integrability passing both ways. (c) If F = ⊤ on (−∞, a], F = ⊥ on (b, ∞) and
  D∘F is integrable on (a, b], then ID_D(F) = a·Δ_D + ∫_a^b (D(F(t)) − D(⊥)) dt. (d) ID_D(F(·/t)) =
  t·ID_D(F) for t > 0; D ↦ ID_D(F) is linear on the vector space of D for which F is D-integrable.
  (e) If E(⊥) = D(⊥), E(⊤) = D(⊤) and D(F(t)) ≤ E(G(t)) almost everywhere, then ID_D(F) ≤ ID_E(G);
  if D is strictly increasing, F ≤ G are decreasing, F(t) is the greatest lower bound of the F(s),
  s < t, and ID_D(F) = ID_D(G), then F = G. Route only; special cases P2/H/Output.lean,
  P2/Grid/Upgrade.lean.
- **1.2 (filed §2). L¹ filtrations and the trace.** (a) 𝔉¹(L) is the set of x ∈ ℛ(L) with τ_x
  integrable, equivalently val-integrable, equivalently μ_x of finite first moment; tr x = ID_val(x) =
  ∫ s dμ_x(s); 𝔉(L) ⊆ 𝔉¹(L) with tr = m there. (b) 𝔉¹(L) contains the bounded real filtrations and
  everything sandwiched between two of its members, and is closed under ⊓, ⊔, ∗, shift_c and t·x
  (t ≥ 0). (c) tr is increasing and modular, tr(x ∗ y) = tr x + tr y, tr(const_c) = c·val(⊤),
  tr(shift_c x) = tr x + c·val(⊤), tr(t·x) = t·tr x, tr(x^op) = −tr x in L^op ranked by val(⊤) − val,
  tr x − tr y = ∫ (val(x_a) − val(y_a)) da, and the box formula. (d) x ≤ y with tr y ≤ tr x forces
  x = y; val′(x′_a) = c·val(x_a) for all a (c ≥ 0) gives x′ ∈ 𝔉¹(L′) and tr x′ = c·tr x. Locator:
  P2/Score/Defs.lean:68, 72; P2/Score/Trace.lean:20-123 (filed ranges).
- **1.3 (filed §3). The degree at an element.** (a) deg_x(U) = ∫ (val(x_a ⊓ U) − [a ≤ 0]·val(U)) da =
  ID_(val(·⊓U))(x), the trace of a ↦ x_a ⊓ U in [⊥, U], and ∫ s dσ_(x,U)(s); deg_x(⊥) = 0,
  deg_x(⊤) = tr x, and deg_x(U) = M(1_U, x) on 𝔉(L). (b) U ↦ deg_x(U) is supermodular; for x ≤ y and
  S ≤ T, deg_x(T) − deg_x(S) ≤ deg_y(T) − deg_y(S); a ↦ (x_a ⊓ T) ⊔ S is an L¹ filtration of [S, T]
  with trace deg_x(T) − deg_x(S). (c) Shift and dilation rules; for const_a ≤ x ≤ const_b the box
  formula, the increment bounds a·(val(T) − val(S)) ≤ deg_x(T) − deg_x(S) ≤ b·(val(T) − val(S)) for
  S ≤ T (each needing one of the two bounds only, C5), and abs(deg_x(S) − deg_x(T)) ≤
  max(abs(a), abs(b))·rd(S, T). (d) deg_x(x_a) − a·val(x_a) = ∫ max(u − a, 0) dμ_x(u), and
  deg_x(U) − a·val(U) is at most that for every U. (e) deg_x(U) + deg_y(U) ≤ deg_(x∗y)(U). Locator:
  P2/Score/Pairing.lean:15-148 (filed ranges).
- **2.4 (filed §4). The integrated rank distance.** (a) For x, y ∈ 𝔉¹(L), d₁(x, y) = ∫ rd(x_a, y_a) da
  is a metric, equal to tr(x ⊔ y) − tr(x ⊓ y) = I(x, y, 0) + I(y, x, 0) = ∫ abs(s − t) dν_(x,y); it is
  the rank distance of the positive valuation tr; d₁(x, y) = tr y − tr x for x ≤ y; d₁ ≤ val(⊤)^(1/2)·d
  on 𝔉(L). (b) d₁ is shift invariant and d₁(t·x, t·y) = t·d₁(x, y) for t ≥ 0. (c) z ↦ x ⊓ z, x ⊔ z and
  x ∗ z do not increase d₁. (d) For φ : L → L′ as in Part V 1.4(a) with rd′(φ(u), φ(v)) ≤ C·rd(u, v)
  and φ_*x, φ_*y ∈ 𝔉¹(L′) (automatic when φ fixes ⊥ and ⊤): d₁(φ_*x, φ_*y) ≤ C·d₁(x, y), with equality
  when the bound on φ is an equality; val-preserving maps have C = 1. Locator: P2/Score/Defs.lean:77;
  P2/Score/Trace.lean:127-216; P2/Score/Distance.lean:98-100, 124-128; (d) route only.
- **2.5 (filed §5). Mixed moments and comparisons.** (a) For x, y ∈ 𝔉(L), M(x, y) =
  ∫ (deg_x(y_a) − [a ≤ 0]·tr x) da; M(t·x, y) = t·M(x, y) (t ≥ 0), M(const_c, x) = c·m(x). (b) For
  x ∈ 𝔉(L) and const_a ≤ y ≤ const_b, y ∈ 𝔉(L) and M(x, y) = a·tr x + ∫_a^b deg_x(y_t) dt. (c) For
  f ≤ g and h in 𝔉(L): const_a ≤ h gives a·(tr g − tr f) ≤ M(g, h) − M(f, h); h ≤ const_b gives
  M(g, h) − M(f, h) ≤ b·(tr g − tr f); const_0 ≤ h gives M(f, h) ≤ M(g, h); const_(−b) ≤ h ≤ const_b
  gives abs(M(f, h) − M(f′, h)) ≤ b·d₁(f, f′) for all f, f′ ∈ 𝔉(L). (d) For x, y ∈ ℛ(L): x ≤ shift_c(y)
  exactly when s − t ≤ c for ν_(x,y)-almost every (s, t); both x ≤ shift_c y and y ≤ shift_c x exactly
  when abs(s − t) ≤ c almost everywhere; then, for c ≥ 0 and p > q > 0, ∫ abs(s − t)^p dν_(x,y) ≤
  c^(p−q)·∫ abs(s − t)^q dν_(x,y) in [0, ∞]; so d(x, y)² ≤ c·d₁(x, y) on 𝔉(L). (e) For x, y ∈ 𝔉(L) and
  s, t ∈ 𝔉(K) with I(s, t, r) + I(t, s, r) ≤ I(x, y, r) + I(y, x, r) for every r ≥ 0:
  ∫ φ(abs(u − w)) dν_(s,t) ≤ ∫ φ(abs(u − w)) dν_(x,y) in [0, ∞] for every increasing convex
  φ : [0, ∞) → ℝ with φ(0) = 0, so d(s, t) ≤ d(x, y) and d₁(s, t) ≤ d₁(x, y); and
  (d₁(x, y) − d₁(s, t))^p ≤ val_L(⊤)^(p−1)·(A_p − B_p) for p > 1 with A_p finite, A_p and B_p the p-th
  absolute moments of u − w under ν_(x,y) and ν_(s,t). General statement: for finite measures μ, λ on
  [0, ∞) with ∫ max(u − r, 0) dλ ≤ ∫ max(u − r, 0) dμ < ∞ for every r ≥ 0, ∫ φ dλ ≤ ∫ φ dμ for the
  same φ, and (∫ u dμ − ∫ u dλ)^p ≤ μ([0, ∞))^(p−1)·(∫ u^p dμ − ∫ u^p dλ) for p > 1 with ∫ u^p dμ
  finite (C4). Locator: P2/Score/Pairing.lean:169-307; P2/Score/Distance.lean:102-119, 136-152, with
  the restrictions of the status paragraph.
- **3.6 (filed §6). Finite-step filtrations of a bounded lattice.** (a) The step maps ℝ → L of
  MatroidOptimization §4.7 at K = ℝ, with levels, right limits, β(a), and the example built from
  x₁ ⊔ ⋯ ⊔ x_n = ⊤ and weights. (b) Closure under ⊓, ⊔, const_c, shift_c, t·x; the sum
  (x ∗ y)_t = ⋁{x_a ⊓ y_b : a + b ≥ t} as a finite join over pairs of levels; monotonicity, unit,
  x ∗ const_c = shift_c x, const_a ∗ const_b = const_(a+b), (x ∗ y)_t ≤ x_a ⊔ y_b for a + b ≤ t, and
  closure of every sublattice containing ⊥ and the values of x and y (commutativity, shifts and
  dilations cited from §4.7, C3). (c) On a continuous rank lattice, finite-step filtrations lie in
  𝔉(L) and the sum is that of Part V 3.8 and base §7.1. (d) Images along monotone f : L → K fixing ⊥
  and ⊤, with the two inequalities for meet- and join-preserving f and equality for bounded lattice
  homomorphisms. (e) For B : L × M → N increasing in each argument with B(⊤, ⊤) = ⊤ and
  B(u, ⊥) = B(⊥, v) = ⊥: B(x, y)_t = ⋁{B(x_a, y_b) : a + b ≥ t} is a finite-step filtration, the
  pointwise left Kan extension of (a, b) ↦ B(x_a, y_b) along addition, with the three order criteria
  (the last its universal property), monotonicity, shifts, dilations and join preservation. (f) Duals
  x^op with (x^op)^op = x and order reversal; in a modular L the criteria w ≤ (x ∗ y)_t ⟺ w ≤ x_a ⊔ y_b
  for a + b < t, the two criteria for z ≤ x ∗ y and z = x ∗ y, and (x ∗ y)^op = x^op ∗ y^op. Locator:
  P2/SimpleScoreCore.lean, P2/SimpleScore/Levels.lean, P2/SimpleScore/Add.lean (filed ranges); (c) and
  (e) for general B route only.
- **3.7 (filed §7). Signed Stieltjes measures.** (a) For any D : L → ℝ, law_D(x) is the finitely
  supported signed measure with mass D(x_a) − D(x_(>a)) at a, the image under s ↦ −s of the Tau Ceti
  Stieltjes measure of s ↦ D(x_(−s)) − D(⊥); law_D(x, y) has the mixed differences of D on pairs of
  levels. (b) Tails law_D(x)([c, ∞)) = D(x_c) − D(⊥) and law_D(x, y)(Q(a, b)) = D(x_a ⊓ y_b) − D(⊥),
  which determine a finite signed measure; total mass, marginals, swap, diagonal, linearity in D,
  dependence on the values only, shifts, images under f as in 3.6(d). (c) ∫ s dlaw_D(x) = ID_D(x);
  ∫ st dlaw_D(x, y) = ID_g(x) with g(w) = ID_(D(·⊓w))(y); the square expansion. (d) D increasing gives
  law_D(x) ≥ 0; law_D(x, y) ≥ 0 for all x, y exactly when D is increasing and supermodular; g
  supermodular for an isotone valuation D; intervals for modular D. (e) d₁ for a metric ρ on L and its
  comparison; ID_D(x ⊓ y) + ID_D(x ⊔ y) = ID_D(x) + ID_D(y) for modular D; for a positive valuation
  val with val(⊥) = 0 and ρ = rd, the trace rules, the formulas for d₁, non-expansion, invariances and
  bounds, agreeing with 1.2 and 2.4 on a continuous rank lattice. Locator: LawDefs.lean:37-48, 75-77,
  213-219; P2/SimpleScore/Lovasz.lean, Single.lean, Pair.lean, Distance.lean;
  SharedCat/LatticeDefs.lean:14-57 (filed ranges), with the route for the items the filing lists.
- **3.8 (filed §8). Stieltjes measures through two chains.** (a) On the grid G of pairs of levels,
  cuts for A ⊆ G, their lattice operations and homomorphic images, and F(U) for upper sets; in a
  modular L with modular D, cuts are unique and monotone, law_D(x, y)(A) = D(w) − D(⊥) for every cut
  w of A, F is a lattice homomorphism on upper sets, and U ↦ D(F(U)) has the point weights of
  law_D(x, y). (b) For φ : G → ℝ and u with the two bounds: u_c and u_(>c) are cuts, u is determined
  by φ, law_D(u) and law_D(u, v) are images of law_D(x, y); existence by joins; (x ∗ y)_c =
  F({β + γ ≥ c}) and law_D(x ∗ y) is the image under (s, t) ↦ s + t. (c) As filed: additivity for
  modular D, superadditivity for deg supermodular on a sublattice P containing the values of x and y,
  and the Lovász comparison (CRLF IV §5.3) through v(U) = deg(F(U)). Locator:
  P2/SimpleScore/Event.lean, Apply.lean, Submodular.lean (filed ranges).

General forms beside the filed ones (each filed statement stays a final target as filed):

- **G1 (2.4(e)): superadditivity for L¹ filtrations and Lipschitz supermodular degrees.** Let
  deg : L → ℝ be K-Lipschitz for rd and supermodular on L. Then every x ∈ 𝔉¹(L) is deg-integrable
  (abs(I_x(a)) ≤ K·τ_x(a)), and ID_deg(x) + ID_deg(y) ≤ ID_deg(x ∗ y) for x, y ∈ 𝔉¹(L). Filed 1.3(e) is
  deg = val(· ⊓ U), supermodular by CRLF III §2.1(a) and 1-Lipschitz by CRLF III §2.2(f); CRLF §8.2 with
  P = L is the finite-step case. Route: finite-step filtrations are d₁-dense in 𝔉¹(L) (discretise and
  truncate, g∘x of Part V 2.6(a), d₁(x, g∘x) = ∫ abs(s − g(s)) dμ_x by 2.4(a) and Part V 2.6(b),
  dominated convergence with abs(s) + 1); abs(ID_deg(x) − ID_deg(y)) ≤ K·d₁(x, y); ∗ is d₁-continuous
  by 2.4(c) and Part V 3.9(a); the finite-step inequality is CRLF §8.2 after subtracting deg(⊥).
- **G2 (3.8(d)): the sublattice forms without modularity.** Let L be any bounded lattice, x, y
  finite-step filtrations and P ⊆ L a sublattice containing their values. If deg : L → ℝ is
  supermodular on P, then ID_deg(x) + ID_deg(y) ≤ ID_deg(x ∗ y); if D is modular on P, then
  ID_D(x ∗ y) = ID_D(x) + ID_D(y). Route: P contains ⊥, ⊤ and the values of x ∗ y (3.6(b)) and is a
  bounded lattice with the operations of L; apply MatroidOptimization §4.7 in P with h = deg|_P, and
  for modular D both directions (C3). The filed (c), with L modular, is the instance; the Lovász
  comparison of the filed (c) keeps modularity, which F needs.
- **G3 (2.5(f)): the comparison of two pairs on real filtrations.** For x, y ∈ ℛ(L) with
  ∫ rd(x_a, y_a) da < ∞ and s, t ∈ ℛ(K) satisfying the hypothesis of 2.5(e) for every r ≥ 0 (the I
  taken in [0, ∞]), the φ-comparison and the moment inequality of 2.5(e) hold; in particular
  d₁(s, t) ≤ d₁(x, y) for x, y ∈ 𝔉¹(L) and s, t ∈ 𝔉¹(K). Route: the filed one, with
  I(x, y, r) = ∫ max(s − t − r, 0) dν_(x,y) for real filtrations (Part V 2.5(b), rel on [a, ∞) × (−∞, b),
  and Tonelli) and total mass val_L(⊤); only the d-comparison needs 𝔉(L), 𝔉(K).

Statable headlines for `Suggested.lean` (described, not written): 1.1(e) (a bounded poset, Mathlib
`MeasureTheory.Integrable` and the Bochner integral, no roadmap definition); 1.2(d) and 2.4(a) (with
the base's continuous-rank-lattice predicate and Part V's real-filtration predicate restated with
identical bodies); the general statement of 2.5(e) (finite measures on ℝ carried by [0, ∞), in Mathlib
terms); 3.7(d) and 3.8(a) (a bounded lattice, finite-step filtrations as a predicate, the signed
measures by their finite masses); G1. The design chooses; every one is statable at the pins.

## Suppliers

All on main or earlier in the merge order, except Part V and the planned MatroidOptimization §4.7
(C2, C3); none is asked for an addition.

- **ContinuousRankLatticesAndFiltrations** (main, order 6): §1.1 (definitions, modularity, strict
  increase, rel), §1.2 (rd, joint Lipschitz inequality), §1.3(d), (e) (complete-lattice structure,
  intervals), §2.2, §§3.1–3.4 (L² filtrations, finite-step filtrations in 𝔉(L), reparametrisation,
  controlled images), §4.2 (the rectangle step), §§4.3, 4.4 (total mass, symmetry, images), §§5.1–5.3
  (I, d, d², the L¹ bound), §§7.1, 7.2 (convolution, M(x ∗ y, x ∗ y)), §8.1 (layer-cake identities,
  rigidity), §8.2 (superadditivity for finite-step filtrations), Layer 8 opening (ID_deg). Its open
  revision #10754 changes §1.3(d), (e), 8.1(c), 8.3 and adds 8.4–8.5; every id cited here keeps its
  meaning.
- **ContinuousRankLatticesAndFiltrationsPartIII** (#7443, order 7): §2.1(a), (b), (e) (supermodularity
  of val(u ⊓ ·), rules of rel), §2.2(a), (f) (rd = rel + rel, contractions), §§3.1, 3.2 (positive
  valuations, metric lattices, order duals, modularity), §4.1, §6.1(b) (val-preserving maps are
  1-Lipschitz).
- **ContinuousRankLatticesAndFiltrationsPartIV** (#7652, order 9): §1.1(c) (strong measurability of
  decreasing families), §1.2(b), (c) (the squeeze, integrability of τ_x on 𝔉(L)), §5.1 and §5.2(b)
  (the L² cases of 1.1), §5.3 (the Lovász extension on the subsets of a finite set).
- **ContinuousRankLatticesAndFiltrationsPartV** (board design, board PR #50422; no order yet): 1.1(a),
  (c), (e), 1.2(b), (c), 1.4(a), (b), 2.5(a)–(d), 2.6(a)–(d), 3.8(a), (d), 3.9(a), (c) (C1, C2).
- **MatroidOptimization** (main): §4.2 (through CRLF IV §5.3); §4.7 as added by
  HyperfiniteLengthCategoriesPartIV (accepted design, order 532; C3).
- **StochasticOrders** (main): §4.1, the probability-law case of 2.5(e)'s general statement (C4);
  cited in prose.
- **Mathlib** (verified at the pin): `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`,
  `MeasureTheory.lintegral_eq_lintegral_meas_le`, `MeasureTheory.lintegral_prod`,
  `MeasureTheory.Measure.dense_of_ae`, `Antitone.measurable`, `MeasureTheory.Integrable.mono'`,
  `MeasureTheory.Integrable.add`, `MeasureTheory.integral_add`, `MeasureTheory.integral_smul`,
  `MeasureTheory.integral_mono_ae`, `MeasureTheory.integral_eq_zero_iff_of_nonneg_ae`,
  `MeasureTheory.integral_map`, `MeasureTheory.integrable_map_measure`,
  `MeasureTheory.integral_comp_mul_left_Ioi`, `MeasureTheory.integrableOn_Ioi_comp_mul_left_iff`,
  `integral_comp_neg_Iic`, `MeasureTheory.VectorMeasure.ext_of_generateFrom`, `BoundedLatticeHom`,
  `IncidenceAlgebra.moebius_inversion_top`, `IsModularLattice`,
  `CategoryTheory.Functor.pointwiseLeftKanExtensionIsPointwiseLeftKanExtension`,
  `CategoryTheory.Functor.IsLeftKanExtension`.
- **Tau Ceti** (verified at the pin): `BoundedVariationOn.stieltjesMeasure_Ioc`,
  `BoundedVariationOn.eq_stieltjesMeasure_of_apply_Ioc` (3.7(a)); the Hölder interpolation
  `MeasureTheory.eLpNorm_le_mul_eLpNorm_rpow_mul_eLpNorm_rpow_of_ae_le` (2.5(d), with
  g = g₀ = g₁ = abs(s − t), p₀ = q, p₁ = ∞, θ = 1 − q/p, C = 1); for C4
  `ConvexOn.integral_le_integral_of_integral_max_sub_zero_le`,
  `ConvexOn.integrable_of_integral_max_sub_zero_le`, `TauCeti.integral_id_le_of_integral_max_sub_zero_le`.

Merge order: after ContinuousRankLatticesAndFiltrationsPartV and after HyperfiniteLengthCategoriesPartIV
(order 532).

## Consumers

- None on the board or in an open pull request cites this part yet; only Part V's design names it,
  as its consumer.
- Filed future consumers (35 parts of the family, none filed yet), by section: 1.1–1.3 for
  RealizationAndModificationOfArithmeticLatticesPartIV, FlagsInLatticesWithLength,
  SearchAmongHighGaussianLevelsPartIII, SimplexTestsAndComparisonListsPartII and others; 2.4 for
  ContactAndRecoveryOnChartsPartIV, LiftingAndLocalizationOfTransferMatricesPartII and others; 2.5 for
  SearchAmongHighGaussianLevelsPartII, CommonRestrictionAndArithmeticRealizationPartII and others;
  3.6–3.8 for ArithmeticFlagsAndTheTwoFactorTheorem I–II, FiniteCoefficientTransportAndFlagScores
  III–V, FlagPackingAndSimultaneousCollisionsPartII, CellCochainsAndColouredContractionsPartVI and
  MissingOrdersInTateShafarevichGroupsPartIII (the filing's list).
- Board neighbours that may cite it: GaussianFamiliesOfFlags (2.4(d) for its 2.3 (10), C6);
  SwitchActivationAndDetectionPartII (its step-map tallies, beside MatroidOptimization §4.7).

## Sources

- **OAI26lib** — the formal library of github.com/openai/math, folder
  lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD, at commit a2bbc6f (2026-12-31); Apache-2.0;
  machine-written and unrefereed; read as text through the sources service (licence class
  author-page, same key and commit as Part V's manifest), nothing built. All 36 files the Source lines
  name were fetched and read: none contains sorry, admit or an axiom; the locators checked cover
  the named declarations (report). Locators only; no passage is copied.
- **Cor18** — C. Cornut, On Harder–Narasimhan filtrations and their compatibility with tensor
  products, Confluentes Math. 10 (2018), 3–49; arXiv 1703.08047v2 (open repository): 2.2.3 (the sum
  as a join of meets), 2.2.9 (the lattice of ℝ-filtrations), 2.2.10 with Lemma 3 (the superadditive
  extension of a degree function), the classical finite-length case of 3.6(b) and 3.8(c). Same key as
  Parts IV and V.
- Cited through roadmaps, not fetched: Shaked–Shanthikumar, Stochastic Orders, Thm 4.A.2 (through
  StochasticOrders §4.1 and the Tau Ceti file), and the sources of the base and Parts III–V.
- No text is missing: no references request was written.

## Risks

- **Sequencing** (C2, C3). Part V is a submitted design without a merge-order entry, and
  MatroidOptimization §4.7 exists only in HyperfiniteLengthCategoriesPartIV's accepted design. Until
  both are written, the section check reports their citations as unresolved; the design carries
  the citation forms of C2 and C3 and proves sequencing on a clone. If HLC IV's package lands §4.7
  under another id, the citations move with it.
- **Double ownership** (C3, C7). The step maps, their sum and superadditivity must be imported from
  MatroidOptimization §4.7, and ∗, x^op, tr, d₁, ID_D agreed with their other domains by stated
  clauses; a design that defines them afresh or plans §8(c)'s inequality again will be read as a
  second owner.
- **Size.** Eight sections with about forty lettered clauses; the design should keep the filed
  letters and put routine rules in one clause each.
- **One representation absent from the libraries** (C4): the design writes it or uses the padding
  route.
- **Source quality.** The collection is machine-written and was not built; statements are restated
  in the design's own words with routes, and Lean status is worded per C8.
- **Statability.** All headlines are statable at the pins (real filtrations and finite-step
  filtrations as predicates, signed measures through finite masses or Tau Ceti's Stieltjes measure,
  integrals in Mathlib); no foundation far above the library is needed.
