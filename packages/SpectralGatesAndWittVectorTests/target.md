Verdict: design
Name: SpectralGatesAndWittVectorTests
Base: none
Owner: none

## Scope

This is Part I of the family SpectralGatesAndWittVectorTests. The filing (board issue #50385) names
later Parts II, V and VII. PlacedFormatsAndFrequencyMeasuresPartIII (#50383) and
GrowthBoundsAndRankEstimatesForDepthMatrices (#50401) also name a Part VI. None of these later parts
has a board target, a design or a pull request yet. The name is free: no roadmap on main, no open
pull request and no board package uses it.

The roadmap restates the collection's folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/H/Gates
(eleven files). It owns three layers, numbered as filed.

- **Layer 1, spectral rings and the operations built from them (filed §§1–9).**
  - lines (an axis in {0,…,6} and an oriented tripod line), charts, tones and sums of tones on a
    chart;
  - spectral data on a commutative ring: a liveness relation between tones, charts and elements,
    additive low-pass cutoffs lo_t, and additive upper slope cuts up_{ℓ,a,δ}. The spectral axioms
    and lower and upper slope bounds come with them;
  - band projections Π_I = lo_b − lo_a with their support bounds, and the interval calculus of a
    chain of idempotents;
  - zones Z_ℓ[a, b] and T-short elements, cut pairs, integer telescoping, slicings along slope grids,
    sign splittings and paired lines;
  - Ω-invariant subgroups, the operator subrings E_A, the subgroups Λ_A of two-variable maps, their
    support bounds and the commutation of E_A with band projections.
- **Layer 2, purchases, shops, clocks and boosting (filed §§10–14).**
  - purchases for an upper set of (cost, claim) pairs on any set X, with sequential composition and
    finite parallel composition;
  - tests (spectral rings with a ring homomorphism from W) and shops: a size predicate, a base
    β ≥ 1000, an upper set of costs and sets of tests, and the splitting axiom;
  - clocks M_{i+1} = M_i^100 with fees and runs, widths and clocked splittings;
  - offers and the boosting theorem for shops with digits.
- **Layer 3, the selector (filed §§15–18).**
  - knobs, cues and the selector kernel, with its membership in Λ_6 and its support bounds;
  - the pair formula and the same-line relation;
  - the run of the selector on a clock;
  - selector offers, including the headline §18(c).

**Not a duplicate.** No roadmap on main, open pull request, board package or pinned library owns
any of these objects. The search was by object: spectral rings, liveness of tones, low-pass
cutoffs, slope cuts, cut pairs, zones, shops, tickets and purchases, upper sets of costs, clocks,
offers, boosting by digits, knobs, selectors, and citations of the Gates folder. The hits are name
collisions only; the report lists them, and the Risks give the comparisons the design must state.

**Not a merge.** I compared the target by object with every open target and design on the board.
- PlacedFormatsAndFrequencyMeasuresPartII (#50463, design submitted on board PR #50483) is a
  supplier. It is the only board item whose objects this roadmap uses.
- No other item plans spectral data, purchases or selectors. The nearest, all different objects:
  - the pointwise selector of GrowthBoundsAndRankEstimatesForDepthMatrices §5 (board design #50401;
    a choice function
    for countably tested requirements);
  - the tolls, fees and frames of splittings of BandsAndRealizationOfWideSystems (board design
    #50404; monotone
    self-maps of ℝ, restricted products, splittings of short complexes);
  - the graded radial systems "over at least seven axes" of RadialInterpolationAndSimplexCohomology
    (#50384, qf-pp-definable subgroups and exchange operators).

### Ids

Keep the filed numbering: filed §n is section k.n of the layer k that holds it, with every clause
letter kept.
- Layer 1: 1.1–1.9.
- Layer 2: 2.10–2.14.
- Layer 3: 3.15–3.18.

The family's later parts will cite this Part by its filed § with letters. Their filings are not on
the board yet, so the filed numbers must not move. The Conventions must say that "§n(x)" is clause
(x) of the section with minor id n. New clauses take the next free letter.

### Generality (final targets beside the filed ones)

The filed statements stay final targets as filed. The routes use only two features of the seven
axes: the axis map, with its injectivity on charts and the disjointness of its image from a set of
axes, and one distinguished axis in Layer 3. Only filed §8 uses the three legs of the tripod.
- **G1.** State the definitions and results of Layers 1 and 2 for lines whose axes lie in an
  arbitrary type 𝒜, with the oriented tripod lines of the supplier as the second datum. State Layer
  3 for any distinguished axis a₀ ∈ 𝒜. The filed case is 𝒜 = {0,…,6} and a₀ = 6. The proofs are
  unchanged: the collection's files use the number 7 only as the type of axes (the axis field of a
  line and the sets of axes of Ink.lean), and the number 6 only in the definition of the selector
  axis.
- The general facts the filing already states in full generality stay general statements: filed
  §3(c) (chains of idempotents E_sE_t = E_{min(s,t)} in any ring), §6 (telescoping over [m, n) ⊂ ℤ in
  any additive commutative group), §14(c) (the rate inequality), §14(d) (subsemigroups of an additive
  monoid) and §18(d) (kernels of additive maps into germs).

No narrower hypothesis (good primes, a chosen model) appears in the filing.

## Final targets

Statuses and locators follow the filing. OAI26lib paths are relative to
lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/H/Gates at commit 0364b3e. I checked the filed line
ranges of Spectrum, Bin, Boost, Selector and Knob/SelectorBoost against that commit: each falls on
the declarations it names.

1. **Headline: selector offers (3.18(c), filed §18(c); T2).**
   - Data:
     - W is a commutative ring with a shop structure that has digits (2.11(b), 2.14(a)), with base
       β ≥ 1000;
     - k = (t, h) is a knob: 1/3 ≤ t ≤ 4/5 and 0 < h ≤ 1/10000;
     - N ≥ β with 1/N ≤ h, and reals B, C ≥ 1;
     - x ∈ W is B-small and y ∈ W is C-small.
   - Statement: there is an offer at N of width B·C·N^(e₂) for the property "t(z) selects
     (t(x), t(y))" (3.15(f)). That is, the predicate on sets U of tests "some (B·C·N^(e₂))-small
     z ∈ W has t(z) selecting (t(x), t(y)) for every t ∈ U" can be bought at cost 1/N.
   - The exponent: e₂ = e₁ + e(e₁), e₁ = e₀ + e(e₀) and e₀ = 100^14, with e(c) the boost exponent of
     2.14(e). The exponent is one natural number, independent of W, k, N, B, C, x and y.
   - In Suggested.lean, state the headline with an existential exponent quantified before W
     (∃ e₂ : ℕ, ∀ W …), or give e(c) explicitly. The collection defines e(c) through a choice.
   - Locator: Knob/SelectorBoost.lean (headExp, exponent, offer).
2. **Head offer and boost in y (3.18(b); T2).**
   - For N ≥ β and 1/N ≤ h: if x and y are β-small, there is an offer at N of width N^(e₀). This holds
     for every shop, with or without digits.
   - With digits: if x is β-small and y is C-small with C ≥ 1, there is an offer of width
     C·N^(e₁).
   - Locator: Knob/SelectorBoost.lean (offer_head, offer_right).
3. **Running the selector on a clock (3.17(d); T2).** Let M be a clock for the shop, d a stage with
   1/M_d ≤ h, and x, y fitting widths B, C at stage d (2.13(a)). A run d → d+14 yields z fitting B·C
   at stage d+14 such that t(z) selects (t(x), t(y)) on every bought test t. Locator:
   Knob/SelectorRun.lean.
4. **Support bounds of the selector kernel (3.15(g); T2).**
   - Setting: a spectral ring, a chart L with ι(L) disjoint from {6}, a knob, a band I and a cue.
   - Every tone L-live for kernel(I, c, x, y) is a sum on L of a tone u L-live for x and a tone w
     L-live for y, with r(u) ≥ a(mid I).
   - Every tone L-live for xy − kernel(I, c, x, y) is such a sum with r(u) ≤ b(mid I).
   - The filing supplies this to the later parts of the family.
   - Locator: Selector.lean (kernel_live, sub_kernel_live).
5. **Boosting by digit expansion (2.14(e); T2).**
   - Data: W has digits; P is closed (2.14(d)); c ∈ ℕ; N ≥ β; F ≥ 0.
   - Hypothesis: for every M ≥ N and every β-small x there is an offer of width F·M^c at M for
     P(x, ·, ·).
   - Conclusion: for every B ≥ 1 and every B-small x there is an offer of width B·F·N^(c+e(c)) at N.
     The exponent e(c) depends only on c.
   - Locator: Boost.lean (Digits, Offers, Rates, Closed, scale_aux, bump, scale).
6. **Clocked splittings (2.13(c)–(e); T2).** Let x fit B at stage i and let i < j. There are runs
   i → j that buy each of the following on every bought test:
   - cut pairs at (ℓ, a, M_j) with pieces fitting B at j;
   - slicings at (ℓ, g, n, M_j), for 0 < n ≤ M_i;
   - signed splittings at (ℓ, M_j).
   Locator: Clock.lean, Sign.lean.
7. **Operator rings and product maps (1.9(e), (f); T2).**
   - Every element of E_A maps each Ω-invariant subgroup into itself.
   - If I·J ⊆ K for Ω-invariant subgroups, every element of Λ_A maps I × J into K.
   - Under the spectral axioms, for ι(L) disjoint from A:
     - f ∈ E_A keeps L-liveness: a tone L-live for f(x) is L-live for x;
     - a tone L-live for Φ(x, y), Φ ∈ Λ_A, is a sum on L of tones live for x and for y;
     - Π_I ∘ f = f ∘ Π_I for every band I and every f ∈ E_A.
   - Locator: Ink.lean.
8. **The calculus of Layer 1 (1.3(b)–(d), 1.4(b)–(d), 1.5(b)–(d), 1.7(b), (d)–(f), 1.8(d), (e);
   T2).** These are the support bounds of band projections, the closure of zones under ring
   operations, cut pairs and their band identity up_{ℓ,a,δ}(Π_I x) = Π_I y for 0 < δ < a(I)/T, the sum
   and zone properties of slicings, and the band identities of sign splittings. Locators:
   Spectrum.lean, Shop.lean, Bin.lean, Sign.lean.
9. **Purchases (2.10(b), (c); T1).** Sequential composition, and the finite parallel purchase at cost
   Σ β_i, for any upper set on ℝ × 𝒫(X). Locator: Shop.lean (Ticket, Buys, bind, finset).
10. **General statements.**
    - Filed §6: Σ_{m ≤ i < n} (y(i) − y(i+1)) = y(m) − y(n) for m ≤ n in ℤ, in any additive
      commutative group. Locator: Bin.lean (telescope).
    - The general forms of filed §3(c), §14(c), §14(d) and §18(d), as filed.
11. **G1.** Targets 1–9 for an arbitrary type 𝒜 of axes, with a distinguished axis a₀ in Layer 3.

## Suppliers

**Mathlib** (each name checked at the pin):
- `Set.InjOn`, `Set.injOn_empty`, `Set.injOn_insert`, `Set.disjoint_left`;
- `Subgroup.div_mem`, `Subgroup.prod_mem` (additive forms), `mul_one_sub`, `Commute.sub_left`,
  `Commute.sub_right`;
- `Finset.sum_insert`, `Finset.Ico`, `Finset.prod_subset`;
- `Set.mul_subset_iff`, `Subgroup.pi`, `Subgroup.mem_pi`, `Subring.closure`, `Subring.closure_le`,
  `Subgroup.closure`, `Subgroup.closure_le`, `MonoidHom.map_closure`, `Subring.centralizer`;
- `IsUpperSet`, `Algebra`, `RingHom.toAlgebra`;
- `monotone_nat_of_le_succ`, `pow_le_pow_right₀`, `le_self_pow₀`;
- `Real.conjExponent`, `Real.HolderConjugate.conjExponent`, `AddSubsemigroup`;
- `Filter.curry`, `Filter.eventually_curry_iff`, `Nat.cofinite_eq_atTop`;
- `Real.add_one_le_exp`, `Real.exp_bound_div_one_sub_of_interval`;
- `MonoidHom.ker`, `Filter.Germ.coeMulHom`.

Nearest owners of the general statement of filed §6:
- `Finset.sum_Ico_sub`, the additive form of `Finset.prod_Ico_div`, covers ℕ indices only, with the
  opposite sign;
- `Finset.sum_Ico_int_sub`, the additive form of `Finset.prod_Ico_int_div`, covers the symmetric
  intervals [−b, b) ⊂ ℤ only.

Neither pinned library has the identity for arbitrary [m, n) ⊂ ℤ, so it stays a general statement
in place, as filed.

**Tau Ceti:**
- `Submodule.endPreserving` (LinearAlgebra/End/Preserving), taken with both scalar rings ℤ;
- `TauCeti.exists_one_lt_pow_mul_lt` (Topology/Algebra/Order/Field).

**PlacedFormatsAndFrequencyMeasuresPartII.** This is a board design: target #50463, design on board
PR #50483 at head ec3e744. It is not in the merge order and has no content pull request. Its
submitted design keeps the filed ids and lists SpectralGatesAndWittVectorTests among its
consumers. What this roadmap uses from it:
- 1.1(b), oriented lines. An oriented line is a pair of distinct legs (i⁺, i⁻), with positive leg
  i⁺, negative leg i⁻ and reversal (i⁻, i⁺). The collection's `TLine` is this pair, and every file of
  the Gates folder uses only these data.
  - 1.1(b) recalls ArithmeticTensorProductFormulaPartX §3.1 (line_(δ,δ′), PR #8408, merge order
    614), which is the owner. Cite that section directly wherever the supply rules refuse a
    citation of a board-only roadmap.
  - The selector line ℓ₀ of filed §15(c) has "default second datum". In the collection that is the
    oriented line with positive leg 0 and negative leg 1 (the Inhabited instance in H/Placement.lean).
    The design must name it.
- 2.4, open intervals (a, b) of the positive half-line, which the filing calls bands, with
  sub-intervals (filed §3(c)).
- Not used, although the filing cites them: 1.2, the horizontal coordinate (filed §8 Needs) and the
  pairs (filed §16 Needs, "pairs of bands"). Sign.lean and Knob/SelectorPair.lean use neither. The
  design should drop these two citations, or name the step that uses them.

**Additions.** The filing writes none, and none is needed. Every general fact without an owner is
stated in place as a general statement.

## Consumers

All consumers are planned: none has a board target, a design or a pull request.
- SpectralGatesAndWittVectorTestsPartII, PartV and PartVII, named by this filing. PartVI is named
  by the filings of PlacedFormatsAndFrequencyMeasuresPartIII and
  GrowthBoundsAndRankEstimatesForDepthMatrices.
- DisplacementLawsAndPencilPricesPartIII.
- SignalsAndDigitEstimatesAtFinitePlacesPartIII and PartV.
- TaggedStocksAndPacketsOverNumberFieldsPartIII and PartIV.

The filing says they buy selecting elements under a cost budget and use the support bounds of the
selector kernel (3.15(g)). The family serves LeadingTermsOfLFunctionsOfAbelianVarieties, whose
conclusion is stated given named inputs.

## Sources

- **OAI26lib** (recorded in `sources.toml`; author-page, Apache-2.0, certified): openai/math at
  commit 0364b3e, folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/H/Gates. Files by section:
  - Spectrum.lean: §§1–4;
  - Ink.lean: §§1, 9;
  - Shop.lean: §§5, 10, 11;
  - Bin.lean: §§6, 7, 11;
  - Sign.lean: §§8, 9, 13;
  - Clock.lean: §§12, 13;
  - Boost.lean: §14;
  - Selector.lean: §15;
  - Knob/SelectorPair.lean: §16;
  - Knob/SelectorRun.lean: §17;
  - Knob/SelectorBoost.lean: §18;
  - the supplier files H/Placement.lean (`TLine`) and H/HBand.lean (`Band`).

  All were read through the sources service. Cite by path and declaration name.
- **OAI26RHE** (recorded; author-page, Apache-2.0, certified; comparison only): the manuscript in
  which these constructions appear in prose.
  - Section 3.6.3, with Definition 3.113 (signals and actions whose costs add) and Definition 3.114
    (frames of tripod lines, horizontal frequency and marker coordinates, commuting additive
    projections for half-spaces), p. 244.
  - Lemma 3.122 (binary and ternary operations on signals), p. 251.
  - "Selecting one fraction" and Definition 3.123 (selector for one slot), pp. 251–252. It reserves
    the seventh axis for the selector and keeps the part of a product above slope tX + (1 − t)Y.
  - A design may add a comparison section from these. No statement rests on them.
- No text is missing, so there is no `needs-references.toml`.

## Risks

- **Supplier order.** PlacedFormatsAndFrequencyMeasuresPartII is board-only (not in ORDER.txt, no
  content PR).
  - This roadmap must follow it in the merge order. Until it has a pull request, the package checks
    refuse signed citations of it on *Needs* lines.
  - Cite ArithmeticTensorProductFormulaPartX §3.1 (in the merge order) for oriented lines. Cite
    PlacedFormatsAndFrequencyMeasuresPartII 2.4 for bands in the form the section checks accept for
    a board-only supplier.
  - Alternatively, state the one-line notion of a band (0 < a < b) in the Conventions, with a
    Comparison to 2.4.
- **Open against closed intervals.** PlacedFormatsAndFrequencyMeasuresPartII 2.4 reads a band's
  range as the open interval (a, b). The support bounds here are closed (a ≤ r ≤ b, filed §3(b)).
  Only the endpoints are used. The design must say so, and must not route through the range.
- **Vacuous instances.**
  - An empty upper set of costs makes every predicate buyable at every cost, so every offer, and
    the headline, holds trivially for such a shop. The zero ring is a spectral ring in which no tone
    is live.
  - The design's Checks should show that the notions are not all vacuous. Examples:
    - the full upper set, where buying P needs a set satisfying P;
    - a frequency-zero spectral ring on any commutative ring: a tone is L-live for x exactly when
      x ≠ 0, ι is injective on L, r = 0 and every slope at a line of L is 0; lo_t = id for t ≥ 0 and
      0 for t < 0; up_{ℓ,a,δ} = 0 for δ > 0 and id for δ ≤ 0. I checked every axis of filed §2(b)
      for it.
  - This Part gives no model of a shop with digits. Its headline is a theorem about every such
    shop. Models are the business of the later parts.
- **The boost exponent.** The collection defines e(c) through choices (a choice of rates and of a
  power of 2 above 4m^c).
  - Suggested.lean must not state a sorry'd number.
  - Use an existential exponent quantified before the shop, or write e(c) explicitly: from r^c ≤ 3/2
    and 1/r + 1/m ≤ 1, take e(c) with 2^(e(c)) > 4m^c.
- **Universes.** Tests take spectral rings in one fixed universe (the collection uses Type), so
  that the tests of W form a set. Suggested.lean should keep W and the test rings in Type.
- **Size of Suggested.lean.** The headline needs the definitions of all three layers: spectral
  data and axioms, cut pairs, slicings, sign cuts, the kernel and Selects, tickets, shops, digits
  and offers. These are simple definitions (no sorry'd data), but many. The design should put in
  Suggested.lean only those the stated targets use.
- **Comparisons to state (same theme, other objects).**
  - Cell projection systems, PlacedFormatsAndFrequencyMeasuresPartII 4.9 (the collection's prisms).
    These are projections indexed by cells, with partition additivity and support of products
    through sums of cells, and no liveness relation. Here the data are a liveness relation with
    cutoffs and slope cuts along lines. Neither is derived from the other, and no route passes
    through 4.9.
  - "Gates", "digits" and "fees" in PressureLawsAndTaggedPacketsPartX (SH/Gates.lean, GateStep,
    DigitSupply) and BandsAndRealizationOfWideSystems (fees, frames of splittings). Other folders,
    other objects.
  - "Cut pair" in ShortGRH/SecondMomentsOfPoincareSeries §3.3 (pairs of Bessel functions).
  - "Ticket" in PressureLawsAndTaggedPackets (ticket prices of desks).
  - "Selector" in GrowthBoundsAndRankEstimatesForDepthMatrices §5 (board design #50401).
  - PlacedFormatsAndFrequencyMeasuresPartII reserves "band" for band algebras and says "open
    interval of the positive half-line". This roadmap keeps the filed "band" and says so in its
    Conventions.
- **Foundations.** None is missing. Everything rests on Mathlib's rings, subgroups, closures,
  filters, germs and real exponentials, and on the supplier's oriented lines and intervals.
