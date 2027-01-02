Verdict: design
Name: SwitchesAndEquationsPreservingIntersectionLengths
Base: none
Owner: none

# Switches and equations preserving intersection lengths, Part I: boxes with volume on a set of coordinates, lattice-valued boards, shift bounds, models of presentations, and mesh and cubical subdivisions

## Scope

This is a new roadmap, Part I of the family SwitchesAndEquationsPreservingIntersectionLengths. The
filing names later parts of the family (PartII, PartV, PartVI, PartVII) and other families that use
this part. None of them is on main, in an open roadmap pull request or on the board (report,
"Searches"). The filed text (`packages/SwitchesAndEquationsPreservingIntersectionLengths/filed.md`)
is the specification. The report
(`reports/TARGET-SwitchesAndEquationsPreservingIntersectionLengths.md`) records the searches and the
checks of the filed mathematics.

**Why `design`.** No roadmap on main, no open roadmap pull request, no board package and nothing in
the pinned Mathlib or Tau Ceti states any of the following:

- volume on a finite set D of coordinates for boxes of real intervals indexed by an arbitrary type,
  with clamping and splitting of boxes;
- the uniqueness of nonnegative, translation-invariant functions on boxes that are additive under
  splitting along D;
- gauges (a ring acting on a lattice with a modular size), boards (lattice-valued functions on boxes
  with size ρ·vol_D that separate boxes split by a coordinate hyperplane), and their splitting,
  meeting and covering laws;
- shift bounds of ring elements with respect to a board, frozen boards, models of presentations, unit
  certificates and point letters;
- mesh tilings and cubical subdivisions of board values.

**Not a merge and not a Part II.** No open target or design plans these objects (report, "Board").
The board's other "boards" (HeightBoundedTensorPrices, boards on a deck over a number field) and
"gauges" (OperatorCostsGaugesAndLogVolume Part II, upper-real-valued norms on reduced abelian
sheaves) are different objects that share only the word. ContinuousRankLatticesAndFiltrationsPartV
and PartVI treat real filtrations of complete lattices and integrated degrees, not boards. This part
continues no roadmap: it cites ContinuousRankLatticesAndFiltrationsPartIII and
IntervalArithmeticAndVerifiedEnclosures as suppliers and extends neither.

**What this part owns.** Seven layers, as filed. Recommended ids: the minor id is the filed § number,
so that the later family parts can cite "§N" unchanged: 1.1–1.3, 2.4–2.5, 3.6–3.10, 4.11–4.12,
5.13–5.15, 6.16–6.19, 7.20. Lettered items keep their filed letters, so filed §8(c) is 3.8(c).

- **Layer 1 (filed §§1–3), boxes, intervals and volume on a set of coordinates.** Boxes as families
  of nonempty closed real intervals indexed by any type d, with the sidewise order and sum, updates,
  mixes and point boxes (1.1); vol_D and vol with their factorisations (1.2); the lower and upper
  parts at a cut, the clamp, and additivity of vol_D under splitting (1.3).
- **Layer 2 (filed §§4–5), additive functions on boxes and valuations on lattices.** Cauchy's
  equation on the half-line under a one-sided local bound, and uniqueness of nonnegative
  translation-invariant split-additive functions on boxes (2.4). Strictly monotone modular
  valuations on an ideal of a lattice with ⊥: subadditivity, additivity and rigidity on
  supremum-independent families, modularity (2.5).
- **Layer 3 (filed §§6–10), gauges and boards.** Gauges (3.6); separation by a coordinate
  hyperplane and boards (3.7); splitting and the meet formula (3.8); sizes of disjoint joins and
  covering by volume (3.9); covering by the interior of a box (3.10).
- **Layer 4 (filed §§11–12), shift bounds and freezing.** Degree bounds on a filtration (a general
  statement) and its instance, shift bounds of ring elements (4.11); frozen boards (4.12).
- **Layer 5 (filed §§13–15), presentations, models and unit certificates.** Presentations and
  restriction to letters supported in D (5.13); models on D and frozen models (5.14); unit
  certificates and point letters (5.15).
- **Layer 6 (filed §§16–19), meshes and cubical subdivisions.** Box filtrations on commutative
  ℚ-algebras and translation systems at a mesh (6.16); mesh tiles, windows and the tiling of a board
  value (6.17); cubical subdivision of translated axis-aligned cubes in the coordinate subspace of D
  (6.18); inner parallel bodies and inner margins (6.19).
- **Layer 7 (filed §20), axes and order intervals** on coordinates I × Option K (7.20).

**Boundaries.**

- Interval sums as sets of sums, and monotonicity of interval addition for inclusion, are Tau Ceti
  (`NonemptyInterval.coe_add`, `NonemptyInterval.add_mem_add`, `NonemptyInterval.add_le_add`) and
  IntervalArithmeticAndVerifiedEnclosures §1.1. Filed §1(c)(iii) and the compatibility clause of the
  §1 addition cite them and are not re-proved. The rest of the §1 addition is a supplier addition
  (Suppliers, A1).
- Isotone and positive valuations, their subadditivity, disjoint additivity, rigidity and the
  modularity they force are ContinuousRankLatticesAndFiltrationsPartIII §§2.3, 3.1, 3.2 (open pull
  request #7443). 2.5 applies them to the ideal F of finite elements, which is a sublattice with ⊥,
  and does not restate them. The rigidity criterion for supremum-independent families is a supplier
  addition (Suppliers, A2).
- The monotone case of Cauchy's equation is Tau Ceti `Monotone.apply_eq_mul_of_map_add`. It is
  exactly the instance that the collection's Lean proves (g ≥ 0 and additive on [0, ∞) makes g
  monotone there). 2.4 cites it and owns only the general form under a one-sided local bound.
- Lebesgue measure, its translation invariance, `BoxIntegral` splitting and partitions, `ZSpan.floor`
  and Hadwiger-type characterisations (IntegralGeometryOfConvexBodies §§3.2–3.3, valuations on
  convex bodies) are comparisons only. Nothing in this part consumes them.
- The switches and equations of the family title, and the end goal
  LeadingTermsOfLFunctionsOfAbelianVarieties, are in later parts. This part states no clause of them.

**Constraints for the design.**

- **C1, ids and the filed § map.** Minor id = filed § number, as above. The README publishes the map,
  because the family's later parts cite "§N".
- **C2, layer names.** Filed Layer 2 is headed "General statements". That heading names a status,
  not mathematics. Name the layer by its content (for example "additive functions on boxes and
  valuations on lattices"). Filed 6.16 (box filtrations on rings, translation systems) is used by
  6.17 only for the location a/N. The design may keep it in Layer 6 or give it a layer of its own,
  named by its mathematics. It must not move it after a user.
- **C3, no statement twice.** Cite and do not restate the Tau Ceti, Mathlib and CRLF III statements
  listed under Suppliers. In particular: filed §1(c)(iii) is `NonemptyInterval.coe_add`; the finite
  subadditivity and the disjoint additivity of 2.5 are CRLF III §2.3(b), (d); rigidity under
  inclusion is CRLF III §3.1(a); modularity is CRLF III §3.2; additivity on supremum-independent
  families is Tau Ceti `Finset.SupIndep.map_finset_sup`; the nonnegative instance of filed §4(b) is
  `Monotone.apply_eq_mul_of_map_add`; filed §20(b)'s sum rule is Tau Ceti
  `Set.Icc_add_Icc_of_semilatticeSup`.
- **C4, comparisons and names.** The filing's comparison lists `MeasureTheory.Pi.isAddLeftInvariant_volume`.
  No declaration has that name at the pin: the translation invariance of volume on a product is an
  anonymous `to_additive` instance in `Mathlib/MeasureTheory/Constructions/Pi.lean`. Cite it by
  file, or cite `MeasureTheory.measure_preimage_add` alone. Every other name in the filing resolves
  at the pins (report, "Names").
- **C5, conventions.** Keep the filed conventions explicit and state each rule with its hypotheses:
  the segment convention [a, b] = [a, max(a, b)]; a/N = 0 for N = 0; empty joins ⊥, empty sums 0,
  empty products 1; the size μ constrained only at finite elements; "separated by a coordinate
  hyperplane" weak, with degenerate sides allowed. The Lean carrier of a box is `d → NonemptyInterval ℝ`
  with Mathlib's inclusion order and pointwise sum. Its point set is Tau Ceti `TauCeti.box`.
- **C6, generality.** G1–G3 under Final targets are final targets beside the filed statements. The
  filed forms stay, as instances.
- **C7, acceptance test.** `Suggested.lean` states the headlines of the Final targets with `sorry`.
  It needs only simple definitions: boxes as `d → NonemptyInterval ℝ`, vol_D as a finite product of
  lengths, the clamp, gauges and boards as structures with Prop axioms, shift bounds as a Prop,
  presentations as a structure, unit certificates as an inductive predicate, tiles and cubes as
  explicit boxes. There is no sorry'd data and no `set_option`. Every object is statable against the
  pins (report, "Statability").
- **C8, locators.** The filing's Source lines give file:line ranges in the collection. In the README
  they become the file and declaration name (for example "P2/Ops/Split.lean, the declaration
  mass_mix"), never line ranges. The general forms of filed §4(b), §5(a) (the two statements on
  independent families) and §11(b), and the additions and comparisons, have no collection proof. The
  README says so at each.

## Final targets

d is any type of coordinates, D and T finite sets of coordinates, A a ring (not necessarily
commutative), L a lattice with least element ⊥. Notation is the filing's. Locators are to OAI26lib,
files under lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P2/Ops (abbreviated Ops/), by declaration.
All routes are T1 as filed.

1. **Volume on D and its splitting** (1.2(b)–(c), 1.3(c); Ops/Box.lean volOn, volOn_mono,
   volOn_pos, volOn_factor, volOn_split, volOn_mix, vol_mix; Ops/Split.lean volOn_parts,
   volOn_split_put). vol_D(B) = ∏_{i∈D} |B_i| is ≥ 0, depends only on the D-sides, is monotone under
   inclusion of D-sides and translation invariant, and is positive iff every D-side has positive
   length. For T ⊆ D, vol_D(mix_T(A, B)) = vol_T(A)·vol_{D∖T}(B). For i ∈ D and r ∈ ℝ,
   vol_D(B↓(i, r)) + vol_D(B↑(i, r)) = vol_D(B). If s⁺ = t⁻, then
   vol_D(B[i↦s⊔t]) = vol_D(B[i↦s]) + vol_D(B[i↦t]).
2. **Cauchy's equation under a one-sided bound** (2.4(b), general statement; no collection proof of
   the general form). Let g be real on [0, ∞) with g(x + y) = g(x) + g(y) for x, y ≥ 0, bounded
   below on some [a, b] with 0 ≤ a < b. Then g(x) = x·g(1) for x ≥ 0. The instance with g ≥ 0 (the
   collection's Ops/Split.lean mass_linear) is Tau Ceti `Monotone.apply_eq_mul_of_map_add`.
3. **Uniqueness of translation-invariant content on boxes** (2.4(c)–(d); Ops/Split.lean
   mass_interval, mass_mix, mass_eq). Let f be a real function on boxes indexed by d with f ≥ 0,
   f(B + e_i({a})) = f(B), and f(B[i↦s⊔t]) = f(B[i↦s]) + f(B[i↦t]) whenever s⁺ = t⁻, for all
   i ∈ D. Then f(B) = f(mix_D(□(1), B))·vol_D(B) for every box B. If f depends only on the D-sides,
   then f = f(□(1))·vol_D. Headline.
4. **Valuations on an ideal of a lattice** (2.5; Ops/Board.lean size_mono, eq_of_size,
   size_sup_le, fin_sup₀, size_sup₀_le; Ops/Split.lean size_disjoint, inf_sup_eq,
   inf_sup_disjoint). Let F ⊆ L be an ideal and μ : L → ℝ with μ(⊥) = 0, strictly monotone on F and
   modular on F. For a finite family (x_j) in F with x_j ⊓ ⊔_{k≠j} x_k = ⊥ for all j,
   μ(⊔_j x_j) = Σ_j μ(x_j). If moreover every x_j ≤ y ∈ F and μ(y) ≤ Σ_j μ(x_j), then
   y = ⊔_j x_j. F is modular, and for x, y ∈ F with x ⊓ y = ⊥ and z, t ≤ x,
   z ⊓ (t ⊔ y) = z ⊓ t. Headline: the rigidity criterion (no collection proof in the general form).
5. **Gauges** (3.6; Ops/Board.lean Gauge, push_mono, push_bot, pushUnit, size_push, push_inf,
   push_le_push_iff, push_sum). In a gauge over A on L: a·⊥ = ⊥ and x ↦ a·x is monotone. For a unit
   a, x ↦ a·x is an order automorphism of L with inverse x ↦ a⁻¹·x, preserving ⊓ and μ at finite
   elements. (Σ_j a_j)·x ≤ ⊔_j a_j·x for every finite family. Definitions and T1.
6. **Boards and the meet formula** (3.7–3.8; Ops/Cubes.lean Apart and its lemmas, W_apart;
   Ops/Board.lean Board, W_mono, W_congr, W_eq_bot_of_volume; Ops/Split.lean W_split, W_low_high,
   W_inf_sup, W_inf, W_inf_sup_distrib, W_partition, W_disjoint_sup). For a board on D with values W:
   - W(B[i↦s⊔t]) = W(B[i↦s]) ⊔ W(B[i↦t]) for i ∈ D and s⁺ = t⁻;
   - W(B↓(i, r)) ⊔ W(B↑(i, r)) = W(B);
   - for every finite family (C_j), W(B) ⊓ ⊔_j W(C_j) = ⊔_j W(C_j⇂B), with the consequences
     W(B) ⊓ W(C) = W(C⇂B) and distributivity of W(B) ⊓ · over joins of values.

   Headline: the meet formula.
7. **Covering by volume** (3.9; Ops/Split.lean size_sup_W, W_cover_volume). For a finite family of
   boxes whose values are pairwise disjoint, μ(⊔_j W(C_j)) = ρ·Σ_j vol_D(C_j). If moreover
   W(C_j) ≤ W(B) for all j and vol_D(B) ≤ Σ_j vol_D(C_j), then W(B) = ⊔_j W(C_j). Headline.
8. **Covering by the interior** (3.10; Ops/OpsCover.lean W_avoid_one, W_avoid, W_cover_open,
   W_cover). If every x ∈ ℝ^d with B_i⁻ < x_i < B_i⁺ for all i ∈ D has some j with x_i ∈ E_{j,i}
   for all i ∈ D, then W(B) ≤ ⊔_j W(E_j). The same holds when every point of B lies in some E_j.
   Headline.
9. **Shift bounds** (4.11; Ops/Board.lean Bounds, bounds_zero, bounds_one, Bounds.mono, Bounds.mul,
   Bounds.add, Bounds.neg, Bounds.push_point, Bounds.push_eq; Ops/OpsCover.lean Board.Bounds.clip,
   Board.Bounds.inv, Board.Bounds.zpow).
   - The degree rules for monotone maps on a filtration F : P → M (general statement, no collection
     proof).
   - Their instance for shifts: 0 has every shift, 1 has shift 0, and shifts are monotone, add under
     products and are kept by sums and negatives.
   - A unit u with shift pt(x) satisfies u·W(B) = W(B + pt(x)) for every B. Then u⁻¹ has shift pt(−x)
     and uⁿ has shift pt(n·x) for every n ∈ ℤ.
   - An element with shifts B and C has shift B⇂C.

   Headline: the unit translation.
10. **Freezing** (4.12; Ops/Board.lean freeze, Bounds.freeze). For T ⊆ D and a box F,
    B ↦ W(mix_T(B, F)) with density ρ·vol_{D∖T}(F) is a board on T with the same gauge. A shift C
    with C_i = {0} off T is kept. Headline.
11. **Models and unit certificates** (5.13–5.15; Ops/Presentation.lean Presentation, Live, EqLive,
    Relates, mask, mask_eq_self, mask_rel; Ops/Board.lean Model, eval_eq, commute, the model freeze;
    Ops/Axis.lean UnitCert, UnitCert.eval, Points, live_point, isUnit_point, push_point).
    - A model of P on D frozen on T ⊆ D at F is a model of P on T.
    - In a model on D with homomorphism φ : ℚ[P] → A, every polynomial with a unit certificate on
      T ⊆ D maps to a unit of A.
    - For a system of point letters, i ∈ D and a ∈ ℝ, φ(λ(i, a)) is a unit and
      φ(λ(i, a))·W(B) = W(B + e_i({a})) for every box B.

    Headlines: the unit and translation statements.
12. **Box filtrations and translation systems** (6.16; Ops/Cells.lean Filtration and its Has lemmas,
    Step, zHom, unit, isUnit). A box filtration on a commutative ℚ-algebra is an increasing
    multiplicative filtration indexed by boxes with F_B ∩ F_C ⊆ F_{B⇂C}. A translation system at mesh N
    is a homomorphism from ℤ^d to the multiplicative monoid with values invertible, z(a)⁻¹ = z(−a).
    Definitions and T1.
13. **Tiling of a board value** (6.17(e); Ops/Cells.lean W_tiles, W_tile_sep, W_window). For finite
    d, a board on all of d and N > 0: W(B) = ⊔_{a∈R_N(B)} W(B⇂Tile_N(a)); distinct tiles have
    disjoint values, for any N; and W(Tile_N(0) + ⊡_N(m)) ≤ ⊔_{a∈Adr_m} W(Tile_N(a)). Headline, as
    filed (see G1).
14. **Cubical subdivision** (6.18(c); Ops/Cubes.lean patch, corner, tile_le, separated, W_children,
    W_tiled). For a board on D, n ∈ ℕ, s ≥ 0 and x ∈ ℝ^d,
    W(Q_D(ns, x)) = ⊔_{v : D → {0,…,n−1}} W(Q_D(s, v·s + x)). Headline.
15. **Inner parallel bodies** (6.19; Ops/Cubes.lean trimBox, Inside, inside_trimBox, tends_trimBox,
    Inside.apart, Inside.interior). Statements (1)–(5) of filed §19(b), with the erosion and
    dilation comparisons of §19(a) as comparisons. T1.
16. **Axes and order intervals** (7.20; Ops/Axis.lean Coord, axes, axis, charge, onAxis, rows,
    volOn_axes, volOn_axis, vol_rows). For finite K and S, vol_{axes S}(B) = ∏_{j∈S} vol(B(j, ·)), and
    vol(c(h, w)) = max(h, 0)·∏_k max(w(k), 0). T1.

**Generality: final targets beside the filed ones.**

- **G1, tiling on a finite set of coordinates of any type** (generalises 13; the collection proves
  only the case Fintype d, D = univ). Let d be any type, D finite, a board on D and N > 0. For
  a : D → ℤ let T_a(B) be B with side B_i⇂I_N(a_i) at i ∈ D and B_i off D. Then
  W(B) = ⊔_{a∈∏_{i∈D} R_N(B_i)} W(T_a(B)). Boxes whose D-sides are distinct mesh cells have disjoint
  values. The window bound holds with Tile_N(0) + ⊡_N(m) replaced by its D-part and Adr_m by
  {a : D → ℤ, |a_i| ≤ m}. Why: boards live on finite D inside arbitrary d. Frozen boards (4.12) are
  boards on T ⊆ D, and 6.18 is already stated for any D. The route is the filed one (10(b) with
  coordinates off D unconstrained, 3.7(c) congruence in the D-sides).
- **G2, presentations over any commutative coefficient ring** (generalises 11). Replace ℚ[P] by
  k[P] for a commutative ring k, with restriction by Tau Ceti `MvPolynomial.restrictVars k`. Then
  5.13(b)–(c), 5.14(a)–(b) and 5.15(b), (d) hold verbatim for ring homomorphisms φ : k[P] → A. Why:
  a ring homomorphism ℚ[P] → A exists only when every nonzero integer is invertible in A. Over
  ℤ[P], models exist in every ring. No step of the routes uses ℚ. The filed ℚ forms are the
  instance k = ℚ.
- **G3, uniqueness of content under a lower bound** (generalises 3). In 2.4(c)–(d) replace f ≥ 0
  by: f is bounded below. The conclusions are unchanged. Why: the route passes through 2.4(b),
  which already needs only a one-sided bound on an interval, and x ↦ f(B[i↦[0, x]]) is additive
  and bounded below on [0, 1]. The filing marks §4 a general statement. The nonnegative form stays
  as filed.

## Suppliers

- **IntervalArithmeticAndVerifiedEnclosures** (main), §1.1 (endpoint rules; `TauCeti.box`, interval
  sums as sets of sums). Cited by 1.1. **Addition A1 to §1.1.** The collection's real cases are, in
  Ops/Box.lean, its anonymous `IsOrderedCancelAddMonoid (NonemptyInterval ℝ)` instance and
  length_mono. The requested general forms:
  - over an ordered cancellative commutative monoid, r + s ⊆ r + t implies s ⊆ t for nonempty closed
    intervals;
  - over an ordered abelian group, s ⊆ t implies |s| ≤ |t|;
  - over a linearly ordered abelian group, s⁺ = t⁻ implies |s ⊔ t| = |s| + |t|.

  The compatibility clause of the filed request (s ⊆ t ⇒ s + r ⊆ t + r) is already Tau Ceti
  `NonemptyInterval.add_le_add`, under weaker hypotheses: it is cited, not added. Mathlib has the
  `CommMonoid` structure on `NonemptyInterval` but no ordered or cancellative instance for inclusion,
  no length monotonicity and no hull length. IntervalArithmetic's conventions fix real endpoints.
  If that roadmap declines the general forms, the real forms are the addition and this part keeps
  the general forms in 1.1 (Risks).
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443; ORDER.txt position 7, far
  earlier than any new roadmap): §2.3(a), (b), (d); §3.1(a); §3.2 (the strict-increase case on an
  interval). Cited by 2.5 on the sublattice F. **Addition A2 to §3.1.** For a positive valuation μ
  with μ(⊥) = 0 on a lattice with ⊥, a finite supremum-independent family (x_j) below y with
  μ(y) ≤ Σ_j μ(x_j) has y = ⊔_j x_j. Its parts are stated: additivity on the family is Tau Ceti
  `Finset.SupIndep.map_finset_sup` with §2.3(d), and rigidity under inclusion is §3.1(a). The
  criterion itself is stated nowhere in CRLF III or the libraries, so it is the whole addition.
- **Tau Ceti** (pinned): `TauCeti.box`; `NonemptyInterval.coe_add`, `NonemptyInterval.add_mem_add`,
  `NonemptyInterval.add_le_add` (TauCeti/Algebra/Order/Interval/Pointwise.lean);
  `Set.Icc_add_Icc_of_semilatticeSup`; `Finset.SupIndep.map_finset_sup` (TauCeti/Order/Disjoint.lean);
  `Monotone.apply_eq_mul_of_map_add` (TauCeti/Basic/NNReal/MonotoneAdditive.lean);
  `MvPolynomial.restrictVars` (TauCeti/Algebra/MvPolynomial/Supported.lean).
- **Mathlib** (pinned): `NonemptyInterval` with its order, sum, `length`, `length_add`, `map`, `pure`;
  `Set.projIcc`; `Finset` products and suprema; `Finset.le_prod_of_submultiplicative`;
  `Finset.apply_sup_le_sum`; `sup_inf_assoc_of_le`; `OrderIso.ofHomInv`; `Int.floor` and its Galois
  connection; `Fintype.piFinset`; `MvPolynomial.hom_congr_vars`; `Commute.isUnit_mul_iff`;
  `AddChar.val_isUnit`; `SetLike.GradedMonoid`; `tendsto_finsetProd`; `Equiv.curry`. Comparisons
  only: `Real.volume_Icc_pi`, `MeasureTheory.measure_preimage_add`, the Pi invariance instance (C4),
  `BoxIntegral.Box.splitLower`, `BoxIntegral.BoxAdditiveMap.map_split_add`,
  `BoxIntegral.unitPartition.box`, `BoxIntegral.Prepartition.splitMany`, `ZSpan.floor`,
  `Set.disjoint_pi`, `Set.image_update_Icc`.

## Consumers

- Later parts of this family, named in the filing and not yet filed:
  SwitchesAndEquationsPreservingIntersectionLengthsPartII, PartV, PartVI and PartVII.
- Other families of the same collection, named in the filing and not yet filed:
  SectionTestsAndAssemblyOfRigidOperatorPresentationsPartIII and PartVII,
  WideningAndDisplayOfScalarFramesPartIV, FlagsInLatticesWithLengthPartIV. The filing counts 17 users
  in all. None has a board target, package, open pull request or roadmap (checked).
- The end goal named by the filing, LeadingTermsOfLFunctionsOfAbelianVarieties, exists nowhere yet
  and is named only.
- General users: anything that needs finitely additive, translation-invariant content on boxes
  without measure theory, or lattice-valued set functions with a modular size (G1–G3 are stated for
  them).

## Sources

- **OAI26lib** (recorded in `packages/SwitchesAndEquationsPreservingIntersectionLengths/sources.toml`,
  licence class author-page, certified): the Lean files of openai/math at commit a2bbc6f (Apache
  2.0), folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P2/Ops. The files read are Box.lean
  (the key), OpsCover.lean, Split.lean, Board.lean, Cubes.lean, Presentation.lean, Axis.lean and
  Cells.lean. They were read as text and not built. The folder is absent from the older commit
  25d68c0 that other packages cite. The key OAI26lib is the one the collection's other packages use.
- The filing cites no manuscript, and none is needed. Every filed route is T1 and complete from the
  stated sections, the cited owners and the Lean. The general forms without collection proof (filed
  §4(b), §5(a) on independent families, §11(b)) carry full routes in the filing, checked in the
  report. No text is missing. `needs-references.toml` is not written.

## Risks

- **Supplier in a pull request.** ContinuousRankLatticesAndFiltrationsPartIII is open (#7443). If its
  ids move, 2.5's citations and A2 move with them. Until it merges, the section check reports its
  citations as unresolved (sequencing, not a defect).
- **Home of A1.** IntervalArithmeticAndVerifiedEnclosures works only with real endpoints, by its
  conventions. It may accept only the real forms of A1. The design then plans the general
  ordered-monoid forms in 1.1 itself, as general statements, and records that decision.
- **Carrier of boxes.** The sidewise order on `d → NonemptyInterval ℝ` is Mathlib's inclusion order.
  Mathlib has no `IsOrderedCancelAddMonoid` instance for it. The filed statement that boxes form
  an ordered cancellative commutative monoid is therefore A1 plus a Pi instance. The design must not
  assume the instance at the pin.
- **Machine-written, unrefereed source.** The collection is raw research data. Every filed
  statement was checked by hand on its route (report, "Mathematical checks"). None was found false,
  but the design re-derives each route rather than relying on the Lean.
- **No foundations above the library.** Every object is elementary and statable against the pins.
  No risk of a missing foundation.
