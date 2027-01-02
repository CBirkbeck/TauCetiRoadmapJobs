Verdict: part-ii
Name: ContinuousRankLatticesAndFiltrationsPartV
Base: ContinuousRankLatticesAndFiltrations
Owner: none

# Continuous rank lattices and their filtrations, Part V: real filtrations of complete lattices without moment conditions — order, duality, levelwise operations, direct images, rank measures, the quadrant representation and convolution

Filed as board issue #50362. The filed text (`packages/ContinuousRankLatticesAndFiltrationsPartV/filed.md`)
is the specification, and the design reads all of it. This brief records why the target is a new
part of the ContinuousRankLatticesAndFiltrations family (CRLF), what the family already states and
how this part must cite it (C1–C8), two general forms beside the filed ones (G1, G2), and the
risks. The report, `reports/TARGET-ContinuousRankLatticesAndFiltrationsPartV.md`, lists every search
behind it.

## Scope

### Why `part-ii`

- The base, ContinuousRankLatticesAndFiltrations (on main, merge order 6), states its filtration
  strand only for square-integrable (L²) filtrations 𝔉(L) of a continuous rank lattice L: conditions
  (1)–(6) of CRLF §3.1, with the moment conditions (5)–(6). Its Parts III (open pull request #7443,
  order 7) and IV (#7652, order 9) add metric lattices, monotone nets, one-sided limits and the
  meet-of-joins formula, again for 𝔉(L) or for L itself. Part II (#7002, order 589) is the CAT(0)
  cone of 𝔉(L).
- This part drops the moment conditions and, where the mathematics allows, the rank: it states
  real filtrations ℛ(K) of an arbitrary complete lattice K (conditions (1)–(4) of CRLF §3.1 read in
  K), their order, reindexing, regularisation and duality, levelwise lattice operations under
  sequential distributive laws, direct images, the rank measures of real filtrations of L, the
  quadrant representation, and the convolution x ∗ y on ℛ(K). It continues the base's filtration
  strand in the same direction and starts where the L² condition stops. The filed name already
  follows the family's numbering, and the filed Part VI (#50375) cites it by that name.
- It is not a Part II of Part IV alone: it cites the base (§§1–4, 7), Part III and Part IV side by
  side, and the base is the roadmap whose notions it generalises.

### Not a duplicate: what the family already states

Searched by object in the base (main and its open revision #10754), Parts II–IV at their heads, the
board's packages and open targets, and the pinned Mathlib and Tau Ceti (report, "Searches"). Each
filed section is new at its own generality; the family states these special cases, which the
design cites and does not restate:

| Filed item | Stated already | Relation |
| --- | --- | --- |
| §1(a) real filtrations | CRLF §3.1, conditions (1)–(4), inside 𝔉(L) | ℛ(K) drops (5)–(6) and the rank; 𝔉(L) ⊆ ℛ(L) |
| §1(b) shift, dilation, constants | CRLF §§3.2, 3.3(b), for 𝔉(L) | general reindexing by order automorphisms of ℝ |
| §1(e), §9(b) duality x ↦ x^op | nowhere (CRLF §3.3 Checks and CRLF IV Scope exclude opposite filtrations) | new |
| §2 levelwise ⊓, ⊔ | CRLF IV §2.3(d), (e), for integrable families in L and for 𝔉(L) | general K with the sequential laws |
| §3 rank-distance limits | CRLF IV §1.1(a), (b), for decreasing families of L | the characterisation of ℛ(L) is new |
| §4 direct images | CRLF §3.4, CRLF III §6.1, CRLF II §8.2, for 𝔉(L) and maps of controlled rank | general monotone maps with sequential continuity, with the converse |
| §5 rank measures | CRLF §§4.1–4.3, for 𝔉(L); CRLF §4.1 is the general survival-function theorem | ℛ(L); the L² hypothesis is unused |
| §6 reparametrisation | CRLF §§3.3, 4.4, for 𝔉(L) and φ of linear growth | every increasing φ, no growth condition |
| §7(a) finite unions of quadrants | CRLF §2.2 (the lattice homomorphism on finitely generated upper sets) | cited, applied with P = Q = ℝ |
| §7(b) closure 𝒰 and isometry e | nowhere | new |
| §8 convolution | CRLF §7.1 (definition and measure on 𝔉(L)); CRLF IV §§4.2–4.3 (meet-of-joins, extremal properties on 𝔉(L)) | ℛ(K), K complete modular with the sequential laws |
| §9(d) opposed pairs | CRLF II §9.1(a), (c), (d), for 𝔉(L), through measures | ℛ(K), by lattice theory alone |

### No merge

Every open target and design on the board was compared by object (report, "Board"). None plans
real filtrations of a complete lattice, their duality, the sequential laws, the quadrant closure or
convolution on ℛ(K):

- ContinuousRankLatticesAndFiltrationsPartVI (#50375, filed after this one) is a continuation. It
  owns integrated degrees for arbitrary D, L¹ filtrations and their trace, d₁, mixed moments and the
  finite-step filtrations of bounded lattices with their own sum, and it cites this part by filed
  section. Shared only as consumer and supplier.
- GaussianFamiliesOfFlags (board design, blocked) works on 𝔉(L): maps of rank lattices with
  contraction factors and their induced maps on L² filtrations, supports, products and scores. Its
  2.3 (cuts, equivariance, functoriality of f_*) and 2.5(3), 2.7 (f_* and ∗) are L² cases of §§4(c)
  and 9(c) here. A note for its author, not a merge: it should cite this part's §§4(c), 9(c) for the
  statements that need no integrability (C7).
- PairedComplexesAndTheCapacityDeterminantPartVII (#50369) defines, in its §12, systems of
  decreasing left-continuous real filtrations of subobject lattices W(A) with five conditions tied
  to its stocks. It is a structure built on filtrations, not their theory; it may cite §1(a).
- OppositeLengthCategories, QuadraticDistanceLattices, SlopeLawsAndMaximisers and
  LatticeSystemsWithRealScalingAndPlaces (order 8; its Layer 6 is one closed system of filtrations
  of a module of finite length) treat other objects.

### What this part owns

The filed §§1–9, with section ids L.n where n is the filed section number (C1):

- **Layer 1, real filtrations without moment conditions.** 1.1 (filed §1): ℛ(K), order, right
  limits, the spectral-family form, reindexing by increasing bijections of ℝ (shifts, dilations,
  constants, boundedness), the regularisations and the comparison test, left regularisation as a
  closure operator, duality onto K^op. 1.2 (§2): levelwise meets and joins, LeftOrdContinuous form,
  the sequential upper and lower laws, ℛ(K) as a lattice, 𝔉(L) as a sublattice of ℛ(L). 1.3 (§3):
  ℛ(L) through rank-distance limits, one-sided limits and the rank profile. 1.4 (§4): direct images
  φ_*, their criterion and converse, the topological criterion and its instances, the rules.
- **Layer 2, laws.** 2.5 (§5): the rank measure μ_x and joint rank measure ν_(x,y) of real
  filtrations of L, the properties of CRLF §4.3 for them, scaling of laws, tail criteria. 2.6 (§6):
  reparametrisation φ∘x for every increasing φ as a pointwise left Kan extension (Galois connection
  form), image laws, instances, laws of duals. 2.7 (§7): the quadrant representation E and its
  isometric closure e on 𝒰, with upper sets and the monotone-class description.
- **Layer 3, convolution.** 3.8 (§8): x ∗ y = ⨅_(a+b<c) (x_a ⊔ y_b) on decreasing maps into a
  complete lattice, its relation to the inf-join and sup-meet convolutions M and N and to h, the
  boundary form f ⋆ g over a semigroup, membership in ℛ(K), the two inclusions, least, greatest and
  unique, right limits, the law of x ∗ y on L, and the staircase bound in complete modular lattices.
  3.9 (§9): commutativity, monotonicity, constants, shifts, dilations, bounds, duality, direct
  images, and the opposed pairs of weight 0.

### Boundaries

- Not here (filed): integrated degrees, L¹ filtrations, d₁, mixed moments and finite-step
  filtrations of bounded lattices (Part VI); square-integrable filtrations, d, moments, integrated
  degrees (base, Parts II and IV), cited, never restated.
- Not here (family): the CAT(0) cone of 𝔉(L) and the canonical filtration (Part II); shift lattices
  and the sorting inequality (Part IV, LatticeSystemsWithRealScalingAndPlaces); metric lattices,
  isotone valuations and val-preserving maps (Part III).
- The base's bivariate survival-function theorem (CRLF §4.1) and two-chain meet formula (CRLF §2.2)
  are cited, not restated.
- No addition to any supplier: the filing asks none, and none is needed (Suppliers).

### Conventions and decisions for the design

- **C1. Numbering.** Section ids L.n with n the filed section number (1.1–1.4, 2.5–2.7, 3.8–3.9),
  letters kept: filed §n(x) is L.n(x). Part VI (#50375) cites "ContinuousRankLatticesAndFiltrationsPartV
  §n(x)" throughout, among them §§1(a), (c), (e), 2(c), 4(a), (b), 5(a)–(d), 6(c), (d), 8, 8(a),
  (d), 9(a), (c). The design publishes the filed→design table in its report and keeps every letter.
- **C2. One name, two domains.** The base's Lean file defines `supConv x y c = ⨅_(c′<c) ⨆_b
  (x_b ⊓ y_(c′−b))` and `IsJointRankMeasure val x y ν` for arbitrary functions x, y : ℝ → L. So:
  - 2.5(a) is `∃! ν, IsJointRankMeasure val x y ν` for real filtrations, with the base's predicate
    restated identically; ν_(x,y) on ℛ(L) is then the base's measure on 𝔉(L) by uniqueness.
  - This part's x ∗ y (filed §8(a), the meet over a + b < c of x_a ⊔ y_b) gets its own Lean name.
    The base's `supConv` is filed §8(a)'s h (the left regularisation of N), so 3.8(a) states h ≤ x ∗ y
    in every complete K and h = x ∗ y for K modular; on 𝔉(L) this is the agreement with CRLF §7.1
    that the filing asks for, and CRLF IV §4.2 is its L² case. No second body under the name
    `supConv`.
  - Part VI §6 defines a third ∗ on finite-step filtrations of bounded lattices and proves the
    agreement there (filed Notation).
- **C3. A cited Tau Ceti name is absent.** `TauCeti.tendsto_measure_symmDiff_iUnion_of_monotone`
  (filed §7 Route and Needs) is not in the pinned Tau Ceti (searched by name and by the symmetric
  difference with monotone unions; report). For A_n increasing to A under a finite ν,
  ν(A △ A_n) = ν(A) − ν(A_n) → 0 is Mathlib `MeasureTheory.tendsto_measure_iUnion_atTop`; the
  decreasing case is `MeasureTheory.tendsto_measure_iInter_atTop`. The design cites these.
- **C4. Carriers for 2.7(b).** The Borel sets of ℝ² modulo ν-null sets with distance ν(A △ A′) are
  the separation quotient of Tau Ceti `TauCeti.FiniteMeasuredSets ν`
  (`TauCeti.FiniteMeasuredSets.instGeneralizedBooleanAlgebraSeparationQuotient`,
  `TauCeti.FiniteMeasuredSets.dist_mk_mk`, `TauCeti.FiniteMeasuredSets.mk_le_mk_iff`), as in the
  base's §1.4(b). The extension of the 1-Lipschitz E to the closure is Tau Ceti
  `HolderOnWith.exists_eqOn_holderOnWith_closure` (root namespace, exponent 1, complete target),
  verified at the pin.
- **C5. Lean setting of the source.** The collection's files take `[CompleteLattice L]
  [MetricSpace L] [LengthLattice L] [CompleteSpace L]` (packaged as `HasGap L`) wherever a rank
  enters: a complete lattice with a positive valuation and complete rank distance, which is a
  continuous rank lattice by CRLF III §4.1 (the filed Settings). Real filtrations themselves
  (`Score L` in P2/FlagsCore.lean) need only `[CompleteLattice L]`: left-continuity, join ⊤, meet ⊥,
  with decreasingness derived. The companion Lean file follows the base's conventions
  (`IsContinuousRankLattice val` on a lattice with its complete-lattice structure) and states
  real filtrations as a predicate on functions ℝ → K.
- **C6. Statuses.** Every section is filed T1. The status paragraph lists the items with no Lean
  proof at their own generality; the design carries that list and words Lean status as "in the
  files the Source lines name" (the collection's Lean was read, not built). The 26 files the Source
  lines name were read at commit a2bbc6f: none contains `sorry`, `admit` or an axiom.
- **C7. Prose-only neighbours.** CRLF Part II (order 589) and GaussianFamiliesOfFlags (no merge
  order) come after this part. They appear in prose only (Scope, Downstream consumers), never on a
  *Needs* line. 3.9(d) names CRLF II §9.1 as its L² case measured by ν; 1.4 and 3.9(c) name CRLF II
  §8.2 and GaussianFamiliesOfFlags 2.3, 2.5, 2.7 as L² cases.
- **C8. One route to repair.** In filed §8(a), modular case, the staircase step with u_i = x_(a_(i−1))
  and w_i = y_(c−a_i) needs (x ∗ y)_c ≤ x_(a_i) ⊔ y_(c−a_i), which holds because x ∗ y = M under the
  lower law (stated earlier in §8(a)); the design writes that step, or shifts w_i to y_(c−δ−a_i) and
  uses the plain upper inclusion. The bound N_(c−2δ) is then valid either way.

## Final targets

Notation: K, K′ complete lattices; L, L′ continuous rank lattices with the complete-lattice
structure of CRLF §1.3(d); ℛ(K) the real filtrations (maps x : ℝ → K with x_a = ⨅_(b<a) x_b for
every a, ⨆_a x_a = ⊤, ⨅_a x_a = ⊥), ordered levelwise; x_(>a) = ⨆_(b>a) x_b. The sequential upper
law: b ⊓ ⨆_n d_n = ⨆_n (b ⊓ d_n) for increasing sequences; the lower law dually. Locators are files
of the collection (OAI26lib), under lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD, at their filed
line ranges; a locator names a Lean proof of the statement as the filing restricts it.

- **1.1 (filed §1).** (a) ℛ(K) is a partial order, and x ↦ (t ↦ x_(−t)) is a bijection onto spectral
  families. (c) For x, y ∈ ℛ(K), x ≤ y, x_(>a) ≤ y_(>a) for all a, and x_b ≤ y_a for all a < b are
  equivalent; right and left regularisation are inverse order isomorphisms between right- and
  left-continuous decreasing maps. (d) s ↦ s̃, s̃_a = ⨅_(b<a) s_b, is a closure operator on decreasing
  maps ℝ → K with the left-continuous maps as closed elements, and s̃ is the least real filtration
  above s when ⨆ s = ⊤ and ⨅ s = ⊥. (e) x ↦ x^op, x^op_a = x_(>−a) in K^op, is an order-reversing
  bijection ℛ(K) → ℛ(K^op) with (x^op)^op = x, (const_c)^op = const_(−c), and the affine rule for
  x∘e⁻¹. (b) x ↦ x∘h is an order automorphism of ℛ(K) for every increasing bijection h of ℝ, with
  the shift, dilation, constant and boundedness rules. The forms for posets and linear orders
  stated in (b), (c), (e). Locator: P2/FlagsCore.lean:9-359 (filed line ranges per item).
- **1.2 (filed §2).** (a) Suprema of LeftOrdContinuous maps are LeftOrdContinuous; pointwise meets of
  left-continuous maps ℝ → K are left-continuous. (b) Under the upper law, x ⊓ y ∈ ℛ(K) is the meet
  in ℛ(K) with (x ⊓ y)_(>a) = x_(>a) ⊓ y_(>a); under the lower law, x ⊔ y ∈ ℛ(K) is the join; under
  both, ℛ(K) is a lattice, K^op satisfies both, and (x ⊓ y)^op = x^op ⊔ y^op, (x ⊔ y)^op = x^op ⊓ y^op.
  (c) 𝔉(L) is a sublattice of ℛ(L). Locator: P2/Score/Levels.lean:260-328, 106-108 (for L).
- **1.3 (filed §3).** s : ℝ → L decreasing lies in ℛ(L) exactly when s_b → s_a as b ↑ a, s_a → ⊤ at
  −∞ and s_a → ⊥ at +∞, for rd; for x ∈ ℛ(L), x_b → x_(>a) as b ↓ a and x_(>b) → x_a as b ↑ a, and
  a ↦ val(x_a) is decreasing, left-continuous, with limits val(⊤), 0 and right limit val(x_(>a)).
  Locator: P2/Score/Levels.lean:20-90.
- **1.4 (filed §4).** (a) For φ : K → K′ monotone with φ(⊥) = ⊥, φ(⊤) = ⊤: φ_* maps ℛ(K) into
  ℛ(K′) with (φ_*x)_(>a) = φ(x_(>a)) for all x exactly when φ preserves joins of increasing and
  meets of decreasing sequences. (b) With Hausdorff topologies in which monotone nets converge to
  their bounds, continuous monotone maps preserve directed joins and codirected meets; instances:
  rank-distance-continuous maps of continuous rank lattices, val-preserving maps, maps of
  controlled rank fixing ⊥ and ⊤, interval maps u ↦ (u ⊓ a) ⊔ b. (c) The rules: functoriality,
  constants, 1_S, shifts, dilations, reindexing, boundedness, and meets and joins under binary
  meet or join preservation. Locator: P2/Score/Levels.lean:121-258; P2/Score/Add.lean:289-295.
- **2.5 (filed §5).** (a) For x, y ∈ ℛ(L) there is exactly one finite Borel measure ν_(x,y) on ℝ²
  with ν_(x,y)(Q(a, b)) = val(x_a ⊓ y_b), and μ_x with μ_x([a, ∞)) = val(x_a) is its first marginal;
  on 𝔉(L) these are the measures of CRLF §4.2. (b) CRLF §4.3(a)–(e) hold on ℛ(L). (c) If
  val′(x′_a) = c·val(x_a) for all a then μ_(x′) = c·μ_x. (d) μ_x((a, ∞)) = val(x_(>a)), and the tail
  criteria for const_a ≤ x and x ≤ const_a. Locator: P2/Score/Defs.lean:28-64,
  P2/Score/LawBase/LawBase.lean:32-264, P2/Score/LawCore.lean:14-36, P2/Score/Laws.lean:24-176.
- **2.6 (filed §6).** (a) For every increasing φ : ℝ → ℝ and x ∈ ℛ(K), φ∘x, with (φ∘x)_a the join of
  the x_b over a ≤ φ(b), lies in ℛ(K), and φ∘x ≤ z exactly when x ≤ z∘φ for decreasing z (the
  pointwise left Kan extension along φ, stated in its Galois-connection form); id∘x = x and
  ψ∘(φ∘x) = (ψ∘φ)∘x. (b) ν_(φ∘x, ψ∘y) = (φ × ψ)_* ν_(x,y) on ℛ(L). (c) The instances for const_c,
  shift_c, t·x (t ≥ 0), x ⊔ const_c and x ⊓ const_c. (d) The joint law of x^op, y^op in ℛ(L^op) is
  the image of ν_(x,y) under negation. Locator: P2/Score/Laws.lean:54-111, P2/Score/Grid.lean:62-335
  (filed ranges).
- **2.7 (filed §7).** (a) E on finite unions of quadrants is a lattice homomorphism into L with
  val∘E = ν_(x,y) (CRLF §2.2). (b) E extends uniquely to an isometry e of the ν-closure 𝒰 of 𝒬 into
  (L, rd), preserving countable unions and intersections, with e(ℝ²) = ⊤, e({s ≥ a}) = x_a,
  e({t ≥ b}) = y_b and ν(A ∖ A′) = rel(e(A), e(A′)); 𝒰 contains every ν-null-measurable upper set of
  ℝ² and is, up to null sets, the monotone class generated by 𝒬. Locator: P2/Score/Event.lean:20-343.
- **3.8 (filed §8).** (a) For decreasing x, y : ℝ → K: x ∗ y is the left regularisation of M, with
  the criterion, the bounds and N ≤ h ≤ x ∗ y; under the lower law and y left-continuous, x ∗ y = M;
  under both laws x ∗ y ∈ ℛ(K); for K modular x ∗ y = h (the base's convolution on 𝔉(L)); the facts
  on C and h in every complete K; the boundary form f ⋆ g over a semigroup. (b) For K complete
  modular with both laws and x, y ∈ ℛ(K): x_a ⊓ y_b ≤ (x ∗ y)_(a+b) ≤ x_a ⊔ y_b, x ∗ y is the least
  left-continuous z with the lower inclusion and the greatest z with the upper one, and the only
  element of ℛ(K) with both. (c) (x ∗ y)_(>r) = ⨆_(a+b>r) (x_a ⊓ y_b). (d) On L,
  val(x_a ⊓ (x ∗ y)_c) = ν_(x,y)({s ≥ a, s + t ≥ c}), so μ_(x∗y) and ν_(x, x∗y) are the images of
  ν_(x,y) under (s, t) ↦ s + t and (s, t) ↦ (s, s + t). (e) The staircase bound in complete modular
  lattices and x ∗ y = h for decreasing x, y taking the value ⊤, with no sequential law. Locator:
  P2/Score/Add.lean:18-196; P2/Score/Grid.lean:62-338 (filed ranges); P3/Jets/Comparison.lean:23-45;
  P3/Jets/Capture.lean:69-96; P2/Homogeneous/Ticket.lean:58-84.
- **3.9 (filed §9).** (a) Commutativity, monotonicity, x ∗ const_c = shift_c x for left-continuous x,
  shifts, dilations for every real t, bounds; under both laws ℛ(K) is a commutative magma with unit
  const_0. (b) (x ∗ y)^op = x^op ∗ y^op in ℛ(K^op). (c) φ((x ∗ y)_c) ≤ (u ∗ v)_c for φ preserving
  binary joins and u, v dominating φ_*x, φ_*y; the meet and join identities for φ as in 1.4(a).
  (d) x ∗ y = const_0 exactly when x_(>a) and y_(−a) are complements for every a. Locator:
  P2/Score/Add.lean:171-287; P2/Score/Path.lean:126-156.

General forms beside the filed ones (the filed statements stay final targets as filed):

- **G1 (1.4(c), last sentence).** The identities φ_*(x ⊓ y) = φ_*x ⊓ φ_*y (φ preserving binary meets)
  and φ_*(x ⊔ y) = φ_*x ⊔ φ_*y (φ preserving binary joins) hold when K and K′ satisfy the sequential
  upper and lower laws of 1.2(b), not only when they are upper and lower continuous. The route is
  the filed one: by 1.2(b) the levelwise operations are the meet and join of ℛ(K) and ℛ(K′). The
  filed form is the instance for upper and lower continuous lattices. This matches the hypotheses
  of 1.2, 3.8 and 3.9, which are all sequential.
- **G2 (1.3(a) and the two limits of 1.3(b)).** Let K carry a Hausdorff topology in which increasing
  nets converge to their joins and decreasing nets to their meets (the setting of 1.4(b)). Then a
  decreasing s : ℝ → K lies in ℛ(K) exactly when s_b → s_a as b ↑ a, s_a → ⊤ at −∞ and s_a → ⊥ at
  +∞, and for x ∈ ℛ(K), x_b → x_(>a) as b ↓ a and x_(>b) → x_a as b ↑ a. The route is the filed one
  with CRLF III §4.2(a) replaced by the hypothesis on nets and uniqueness of limits; L with rd is the
  instance (CRLF III §4.2(a)), and the rank profile stays on L.

Checks the design should carry (not targets): for a bounded modular lattice X of finite length,
ℛ(X) is Cornut's set of ℝ-filtrations, the levelwise lattice is his (Cor18, 2.2.1, 2.2.9), N is
left-continuous, so x ∗ y is his sum, the join of meets (Cor18, 2.2.3), his functoriality is 1.4
(2.2.5) and his opposed filtrations are 3.9(d) (2.2.6); the subgroups of ℤ are an upper continuous
complete lattice (Mathlib `DirectedOn.inf_sSup_eq`, compactly generated) where the lower law fails
(⨅_n (3ℤ + 2ⁿℤ) = ℤ ≠ 3ℤ) and levelwise joins of real filtrations need not be left-continuous: with
x equal to ℤ on (−∞, 0], to 2ⁿℤ on (1 − 1/n, 1 − 1/(n+1)] and to 0 on [1, ∞), and y equal to ℤ on
(−∞, 0], to 3ℤ on (0, 1] and to 0 after, (x ⊔ y)_1 = 3ℤ while the meet of the earlier values is ℤ;
for a lattice with a Tau Ceti `TauCeti.RankDegree` and a ≤ b, μ ↦ `thresholdPiece` is decreasing
(`TauCeti.RankDegree.thresholdPiece_antitone`) and, read through a Harder–Narasimhan series
(`TauCeti.RankDegree.IsHNSeries.isThresholdPiece_iff`), left-continuous with values b and a at −∞
and +∞, so it is a real filtration of [a, b].

## Suppliers

All on main or earlier in the merge order; none is asked for an addition.

- **ContinuousRankLatticesAndFiltrations** (main, order 6): §1.1 (definitions, modularity, rel),
  §1.2(b), (c) (rd, the joint Lipschitz inequality), §1.3(a)–(e) (directed joins and their values,
  completeness, the complete-lattice structure and both distributive laws, intervals), §2.1 (the
  staircase identity), §2.2 (meets of joins of two chains), §§3.1–3.4 (L² filtrations, constants,
  reparametrisation, images of controlled rank), §4.1 (survival functions), §§4.2–4.4 (ν, properties,
  images), §7.1 (convolution on 𝔉(L)). Its open revision #10754 generalises §1.3(d), (e) and
  Layer 8 and keeps every id cited here.
- **ContinuousRankLatticesAndFiltrationsPartIII** (#7443, order 7): §2.2(f), (g), (h), (l) (1-Lipschitz
  val, convergence through val, contractions, intervals), §3.1(c) (order duals), §4.1 (metric
  lattices with complete metric are the real-valued lattices), §4.2(a), (b) (monotone nets, the
  convergence classes), §6.1(a), (b) (val-preserving maps).
- **ContinuousRankLatticesAndFiltrationsPartIV** (#7652, order 9): §1.1(a), (b) (one-sided limits of
  decreasing families), §2.3(e) (closure of 𝔉(L) under levelwise operations), §§4.2–4.3 (meet-of-joins
  formula, extremal properties, join-preserving maps), as the L² cases of 3.8 and 3.9(c).
- **Mathlib** (verified at the pin): `OrderIso.arrowCongr`, `LeftOrdContinuous`,
  `MeasureTheory.Measure.ext_of_Ici`, `MeasureTheory.tendsto_measure_iUnion_atTop`,
  `MeasureTheory.tendsto_measure_iInter_atTop` (C3), `MeasureTheory.Measure.map`,
  `CategoryTheory.Functor.pointwiseLeftKanExtensionIsPointwiseLeftKanExtension`,
  `CategoryTheory.Functor.IsLeftKanExtension`, `GaloisConnection.compose`,
  `GaloisConnection.l_unique`, `DenseRange.induction_on`, `IsClosed.mem_of_tendsto`,
  `MeasurableSet.exists_isCompact_sdiff_lt`, `ClosureOperator.IsClosed.closure_le_iff`,
  `le_iInf_iff`, `iSup_le_iff`, `Monotone.map_iInf_le`; for Checks `DirectedOn.inf_sSup_eq`.
- **Tau Ceti** (verified at the pin): `HolderOnWith.exists_eqOn_holderOnWith_closure`;
  `TauCeti.FiniteMeasuredSets` with the three names of C4; for a Check
  `TauCeti.RankDegree.thresholdPiece_antitone`. Not present: the filed
  `TauCeti.tendsto_measure_symmDiff_iUnion_of_monotone` (C3).

Merge order: after ContinuousRankLatticesAndFiltrationsPartIV (order 9), and before
ContinuousRankLatticesAndFiltrationsPartVI.

## Consumers

- **ContinuousRankLatticesAndFiltrationsPartVI** (board target #50375): builds on §§1, 2, 4, 5, 6, 8
  and 9, at the filed numbers of C1.
- **ContinuousRankLatticesAndFiltrationsPartII** (#7002, order 589): its §9.1 is the L² case of
  3.9(d), and parts of its §8.2 are L² cases of 1.4 and 3.9(c); it may cite them.
- **GaussianFamiliesOfFlags** (board design, blocked): 2.3, 2.5(3), 2.7 (C7).
- **PairedComplexesAndTheCapacityDeterminantPartVII** (board target #50369): §12 may cite 1.1(a).
- Filed future consumers, not yet on the board or in any pull request: FlagsInLatticesWithLength
  (§§1, 7), TensorCompatibleDegreesAndLimitsOfBundlesPartIII §12, CommonRestrictionAndArithmeticRealizationPartII
  §§1, 4, PrimeGraphsAndEnergyOfDigitReadings (and Part IV), SearchAmongHighGaussianLevelsPartIII,
  LatticeRealizationsRelationsAndJetsPartII, LocalValuesEnginesAndTheFullGrid (Parts IV, V, VII),
  LocalCostsAndTestsForSharpPairsPartII and the others the filing lists (37 parts in all).

## Sources

- **OAI26lib** — the formal library of github.com/openai/math, folder
  lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD, at commit a2bbc6f (2026-12-31); Apache-2.0;
  machine-written and unrefereed; read as text through the sources service (licence class
  author-page, as for the family's other manifests), nothing built. All 26 files the Source lines
  name were fetched and read (listed in the manifest locator). The filed line ranges were checked
  on P2/FlagsCore.lean, P2/Score/Add.lean, P2/Score/Path.lean and P2/Score/Event.lean: each range
  covers the named declarations. Locators only; no passage is copied. The folder is absent at the
  commit 25d68c0 that the family's other manifests use.
- **Cor18** — C. Cornut, On Harder–Narasimhan filtrations and their compatibility with tensor
  products, Confluentes Math. 10 (2018), 3–49; arXiv 1703.08047v2 (open repository), 2.2.1, 2.2.3,
  2.2.5, 2.2.6, 2.2.9: the classical finite-length case (ℝ-filtrations, right limits, the sum as a
  join of meets, functoriality, opposed filtrations, the levelwise lattice). Same key as Part IV's
  manifest.
- The base's and Parts III–IV's own sources (AAC26, LSABC26, Li21, Loc10) are cited through those
  roadmaps and are not needed here. No text is missing: no references request was written.

## Risks

- **Filed numbering** (C1). Part VI cites filed sections and letters; a design that renumbers
  without the table orphans those citations.
- **Double naming** (C2). ∗ and ν_(x,y) are extended from 𝔉(L) to ℛ(L); the design must state the
  agreement theorems and reuse the base's `IsJointRankMeasure` and `supConv` bodies, or a reviewer
  will read two owners. If the base is first revised to state CRLF §§4.2–4.4 without the L²
  hypothesis (as #10754 does for §1.3 and Layer 8), 2.5 must cite that revision instead of
  restating it.
- **Open suppliers.** Parts III and IV are open pull requests; until they merge, the section check
  reports their citations as unresolved, and the citations must be signed.
- **A missing library name** (C3), replaced by two Mathlib lemmas.
- **Source quality.** The collection is machine-written and was not built; every statement here is
  restated in the design's own words with its route, and Lean status is worded per C6.
- **Statability.** All headlines are statable at the pin: real filtrations as a predicate on
  functions, ν by ∃!, 𝒰 inside the separation quotient of `TauCeti.FiniteMeasuredSets ν`, the Kan
  extension by its Galois-connection form. No foundation far above the library is needed.
