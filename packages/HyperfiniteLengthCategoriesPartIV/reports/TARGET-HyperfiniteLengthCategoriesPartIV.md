# Triage report: TARGET-HyperfiniteLengthCategoriesPartIV (board issue #41555)

**Verdict: `part-ii`**, on the base HyperfiniteLengthCategories (Part I). The family is six board
targets (#41552–#41557). Part I's triage (board pull request #42847) returned `design`, and each
later part is a Part II roadmap on that base. This follows the convention of the other multi-part
families on the board, among them SimultaneousArithmeticRealization, ActivationOfProjectedProducts
and PressureLawsAndTaggedPackets.

This part states the flag calculus of an object of a length category at a scale, in the
collection's own form, as filed:

- §§1–13, in four layers;
- one general form beside the filed sections, G1 (§13(c) over every testable index);
- eight binding corrections and conventions, C1–C8;
- the two supplier additions the filing writes: A1 is re-scoped against
  ContinuousRankLatticesAndFiltrations §2.2, and A2 is kept as filed with one clause added.

Deliverable: `packages/HyperfiniteLengthCategoriesPartIV/target.md`.

## Searches

Each search was by mathematical object as well as by name.

### Roadmaps on main and at the open roadmap pull request heads

Searched with `roadmaps grep -i --readme-only`.

- **"length categor".** Every hit uses the classical abelian-category sense (every object of finite
  length): RealizationAndSimpleMindedCollections, VectorBundlesAndIsocrystals, BGGCategoryO,
  SmoothRepresentationsOfLocalGroups, GeometryOfNumbersAndQuadraticArithmetic and others. None is
  a length category at a scale with lengths in a residue field.
- **"residue field at a scale" and "integrated leakage".** No match.
- **"joint frame", "grain" and "step map".** Unrelated hits only: bar-joint frameworks, adjoint
  frames, coarse-graining, germ–grain processes.
- **"Lovász extension", "finite-step filtration" and "two finite chains".** These found the
  ContinuousRankLatticesAndFiltrations family (#6941, #7002, #7443, #7652) and
  MatroidOptimization. I read them in full in the relevant layers; see "Overlap with
  ContinuousRankLatticesAndFiltrations" below.
- **The name.** No roadmap, pull request or package is named HyperfiniteLengthCategoriesPartIV.

### Open roadmap pull requests

The job's list of 82 has no nonstandard or hyperfinite roadmap. The family's top-level
statements (TateShafarevichFiniteness, RankAndOrderOfVanishing, ZerosOfEllipticLFunctions) do not
cite this part.

### Board packages

- I listed `packages/`, read the packages index (no package is under review) and grepped every
  `packages/*/*.md` for the family name. Only this package's `filed.md` matched.
- No package adds to ContinuousRankLatticesAndFiltrationsPartIII after its §3.3, or to
  MatroidOptimization Layer 4. I grepped every `target.md` and `additions.json` that names either
  roadmap: DimensionModulesAndDefinableSubspaces (I, II), LatticeSystemsAtAPlaceAndIntegralStructures,
  LogVolumesOfLabelledMatricesAndTheirModelsPartII and SpectralPointsOfPlacedTensors. They cite
  §§2.1–4.1 of the former, and the latter only for comparison.

### Board issues (read-only, as data)

- `gh issue view` of the five sibling targets.
- `gh search issues` for "HyperfiniteLengthCategories". That gave 46 open targets, whose bodies
  were saved to scratch and grepped for "HLC-IV", "HLC IV" and "HyperfiniteLengthCategoriesPartIV".
- The consumers and the sections each cites are listed in `target.md`. Every cited id exists in
  the filing.

### Pinned Mathlib

- **No flag calculus or Lovász extension.** Mathlib's `Flag` (`Order/Preorder/Chain.lean`) is a
  maximal chain, another notion. There is no Lovász or Choquet extension (grep "lovasz",
  "choquet").
- **Present at the pin:**
  - `IsModularLattice` and `sup_inf_assoc_of_le` (`Order/ModularLattice.lean` 90, 163);
  - `Finset.max'` (`Data/Finset/Max.lean` 134), with `min'` as its dual through `to_dual`;
  - `Finset.card_image_le` (`Data/Finset/Card.lean` 233);
  - `Int.floor` and `Int.floor_le` (`Algebra/Order/Floor/Defs.lean` 256, 307), and
    `Int.lt_floor_add_one` (`Algebra/Order/Floor/Ring.lean` 128);
  - `Finset.sum_range_by_parts` (`Algebra/BigOperators/Module.lean` 60).
- The brief gives no Lean command, so the names were checked in the source, not by elaboration.

### Pinned Tau Ceti

- `TauCeti.IsSubmodular` (`TauCeti/Order/Lattice/Submodular.lean` 56), with the inequality
  f(a ⊔ b) + f(a ⊓ b) ≤ f a + f b, read there.
- No filtration or flag calculus on lattices. The "Filtration" hits are in representation theory
  and algebraic topology; the "lovasz" hits are the local lemma and the Lovász theta function.

### Merge order

- ContinuousRankLatticesAndFiltrations is line 6 of `merge-order/ORDER.txt`, its Part III line 7
  and its Part IV line 9.
- No part of the HyperfiniteLengthCategories family is listed yet.
- MatroidOptimization and GraphConnectivityAndFlows are on main.

## Consolidation and verdict

- **Not a merge.** No open target or design plans flags of an object of a length category at a
  scale.
  - The siblings split the flag calculus by section: this part §§1–13, Part V §§16–17 (rich flags
    and chart points), Part VI §§1–16 (arenas, views, geometry, products). Their filings cite
    this part by section, as a supplier.
  - ExtractionOfGaussianFlags (I–IV), SamplingFromExpandingNets (I–II) and
    RestrictionToSynchronizedIntervals (I) use these flags and cite this part as owner. They plan
    none of its sections: for example, EGF II's flag addition is cited as "HLC IV §4(d)".
  - NonstandardExtensionsAndTransfer and ValuationsOfOrderedFields supply Parts I and II, not this
    part.
- **Not a duplicate.** The objects are the collection's:
  - hyperreal scores on an internal finite grain;
  - lengths in R_G;
  - legality.

  No roadmap or library states them. The closest theory, ContinuousRankLatticesAndFiltrations, is
  the real-valued, complete-lattice counterpart (next section).
- **Part II.** The part continues the family in the same direction: it consumes Parts I–III and
  supplies Parts V and VI. Its suggested name fits the family and is free.

## Overlap with ContinuousRankLatticesAndFiltrations (read at the open heads)

**CRLF I (#6941).**

- Layer 2, "Two decreasing chains in a modular lattice":
  - §2.1 is the staircase identity;
  - §2.2 says that, for decreasing x : P → L and y : Q → L on linear orders, in a modular L with ⊥,
    U ↦ ⋁_(p∈U) x(p₁) ⊓ y(p₂) is a lattice homomorphism on finitely generated upper sets, with a
    distributive image.

  That is the homomorphism and distributivity clause of the filed addition to CRLF III (filed §9,
  clause (ii)). A1 therefore cites it and does not restate it.
- §3.2 (finite-step filtrations), §3.3 (reparametrisation, which covers shift, dilation,
  truncation and discretisation), §7.1–7.2 (sup-convolution with the outer meet, and
  x ∗ const_c = shift_c x), the opening of Layer 8 (integrated degrees), §8.2 (superadditivity of
  integrated degrees for a degree supermodular on a sublattice, finite-step filtrations, by a grid
  ordered by total score) and §8.3 (the mixed moment).
  - These are the real-valued counterparts of §§2, 4, 6 and 10 here.
  - They hold in a complete continuous rank lattice over ℝ. Sub V here has lengths in R_G, scores
    in ℝˢ, and no completeness. So they are comparisons (C5), not imports.

**CRLF IV (#7652).**

- §4.2: x ∗ y as a meet of joins.
- §5.1: the finite-step formula of the integrated degree, scalars, dilations and shifts, for
  every degree vanishing at ⊥.
- §5.3: on the subsets of a finite set, x^X ∗ x^Y = x^(X+Y), and the integrated degree is the
  Lovász extension of MatroidOptimization §4.2.

This is the same setting as CRLF I, so these are comparisons too.

**CRLF III (#7443).**

- §2.1(a)–(h) were read: the relative-rank inequalities (C8).
- Layer 3 has §§3.1–3.3 only, so the free id for A1 is 3.4.

**MatroidOptimization (main).**

- §4.2 (Lovász extension, with its rules for indicators, dilations and constants) and §4.4
  (convexity iff submodular) were read.
- Layer 4 runs to §4.6, so A2 takes §4.7.

**Result for A2.** No roadmap states superadditivity of the step integral Λ_h for an arbitrary
lattice without the modular law, over an arbitrary linearly ordered field, with the converse. The
whole filed statement is therefore the addition. One clause is added: X + Y does not depend on the
chosen jump sets.

## Checks of the filed mathematics

The filed text is the specification and was read whole. Each route below was redone by hand.

1. **§4 Check (non-associativity).** For three lines u, v, w in a plane:
   - 1_u + 1_v has cut u ⊔ v = ⊤ on (0, 1] and u ⊓ v = ⊥ on (1, 2], so it is const_1;
   - (1_u + 1_v) + 1_w is shift(1_w, 1), with cut w on (1, 2];
   - 1_u + (1_v + 1_w) is shift(1_u, 1), with cut u there.

   This agrees with M2 Example 3.8, p. 45.
2. **§5(a), the mesh measure.**
   - The points are i·e with ⌊a/e⌋ < i ≤ ⌊b/e⌋. Since x − e < e⌊x/e⌋ ≤ x and max(·, 0) is
     1-Lipschitz, the mass is within e of max(b − a, 0).
   - The reflection i ↦ m − i, with m = ⌊a/e⌋ + ⌊b/e⌋ + 1, gives Σ ie = (count)·m/2, and
     me/2 ∈ ((a + b)/2 − e/2, (a + b)/2 + e/2].
   - The residue of ∫ t is max(res b − res a, 0)·(res a + res b)/2, through Part II §11(d).
3. **§5(f).** With d ≺_s 1 and B = d^(−1/2):
   - B ≻_s 1 and B·d = d^(1/2) ≺_s 1;
   - the pulse on (−c, c], with c = min(b, val B), has integral 2·res(c)·d ≤ 2B·d ≺_s 1;
   - support points outside (−c, c] have |y| ≥ val B, so the approximate branch of the hypothesis
     fails there and F ≤ H holds there.
4. **§9, the joint frame.**
   - q ≻ p forces x_q > x_p or y_q > y_p, so pre_p ≤ high_p.
   - The modular law gives post_p ⊓ high_p = pre_p ⊔ (lo_p ⊓ high_p).
   - The corner identity (a ⊓ b) ⊓ (u ⊔ v) = (u ⊓ b) ⊔ (a ⊓ v), for u ≤ a and v ≤ b, follows from
     two applications of the modular law. It puts lo_p ⊓ high_p below pre_p, using grid points of
     larger total score.
   - Telescoping uses the listing p₁ ≻ ⋯ ≻ p_N, with post(p_k) = pre(p_(k+1)), the join of all
     lo equal to ⊤ (the term at (lo s, lo r)) and the empty join ⊥.
   - The Lean's `frame` and `pre_le_high` in `Flags/Apartment.lean` agree with this.
5. **A1, the addition to CRLF III.**
   - The join formula: c_k = c ⊓ post(p_k) gains lo(p_k) for p_k ∈ P (modular law) and is
     unchanged otherwise (c ≤ hi(p_k)).
   - The marked elements form the sublattice generated by the values of X and Y. ⊥ is a value of
     X.
   - The order criterion, the sums (iii) for a modular v, and (iv):
     - the defect D(c) is the gap of φ at (pre p, post p ⊓ c), which vanishes when each such pair
       is comparable;
     - that holds when post(p) ≤ Z(z_p), because for t > z_p the cut Z(t) lies below hi(p);
     - for Z = X + Y it holds because q ⪰ p has the larger total score.
   - The integrand of the pairing identity factors as
     Σ_p m(p)([t ≤ a_p] − [t ≤ 0])([u ≤ b_p] − [u ≤ 0]).
   - Correct. Clause (ii)'s homomorphism and distributivity are CRLF I §2.2.
6. **A2, the addition to MatroidOptimization.** No step uses the modular law.
   - (Z + E)(t) = Z(t) ⊔ (b ⊓ Z(t − w)) needs only that Z is decreasing and is a step map.
   - Supermodularity at the pair Z(t), b ⊓ Z(t − w), whose meet is b ⊓ Z(t), gives the one-step
     inequality. The integral of h(b ⊓ Z(t − w)) − h(b ⊓ Z(t)) is w(h(b) − h(⊥)) = Λ_h(E).
   - For the induction, Y = Y′ + E when b ≤ Y′(τ). Then b ⊓ (X + Y′)(t − w) = b ⊓ X(t − w − τ),
     since it lies between b ⊓ X(t − w − τ) ⊓ Y′(τ) and b ⊓ X(t − w − τ).
   - The induction starts at a constant, where Λ_h(X + c) = Λ_h(X) + c(h(⊤) − h(⊥)).
   - "Only if" uses 1_a + 1_b, which is a ⊔ b on (0, 1] and a ⊓ b on (1, 2] in any lattice.
   - The subset case: X_w + X_u = X_(w+u). Positive homogeneity with subadditivity gives the
     convexity of MatroidOptimization §4.4.
   - Correct.
   - The clause added in `target.md` (X + Y does not depend on the jump sets) fills a gap: the
     filed text defines X + Y through chosen S and T. The same holds for the grains in §4(b), which
     the filing states.
7. **§7(b) against CRLF III §2.1.**
   - The first inequality of §7(b) is §2.1(h) for (x, z; y, w), after the modular identity for x
     and z.
   - At x = z it is §2.1(a) with u = x.
   - This confirms the filed Classification.
8. **§13(c) against `boundedPoint`** (`Flags/ShowPair.lean`).
   - The Lean minimises a price over the mesh by a legal choice, which is Part II §8(f).
   - It uses `capMesh` surjectivity onto [0, res v(G)], which is Part II §9(e).
   - It bounds the clip radius at g-moderate size and finds a chart-tiny d₁, then takes a common
     g-moderate bound, which is Part II §8(c).
   - The case G ≤ g uses the common box of §2(b).
   - The filed outline matches. Status T2 is kept.
9. **§1(b)** (C7). `imagePoints f` is defined through the packing of f (`opack`). Its cardinality
   bound holds for every f (`card_imagePoints`), and its membership statement needs f legal on a
   testable type (`mem_imagePoints`). The filed "any f" is correct in that reading, and C7 asks
   the design to say so.
10. **Lean line locators.** Every filed `F/<File>.lean:a–b` range was checked against the fetched
    file, where extraction line = file line + 4. Each range starts at the declaration the section
    names (for example `Grained` at `Flag.lean:25`, `above` at `Apartment.lean:25`, `weight` at
    `ShowPair.lean:25`, the `layer` syntax at `Layer.lean:179`), and each end lies inside its file.
    `Code.lean` could not be fetched (Sources). C3 still cites declarations, not lines.
11. **Cited sections of Parts I–III.** The section headings and the clause letters that this part
    cites were read in the issue texts of #41553 and #41554, and in Part I's triage. All exist:
    - Part II: §§1, 2(a)–(d), 6(a)–(c), 7(b) and (d), 8(c), (e) and (f) (the latter with the legal
      selection of minima), 9(b) and (e), 10(b) and (c), 11(d) and (e), 12(a), 13(a);
    - Part III: §§1, 2, 4, 8, 9(b) and (c), 12(a), (b) and (d), 13(c), 14(b), 16(d);
    - Part I: §§5–11, 12(d), 8(d).

    No error was found in the filed mathematics.

## Manuscript locators (OAI26TSF)

M2 is cited by printed number and page (C2).

**Pages and their witnesses.** Printed pages equal page positions; the running heads were checked
at pp. 43, 73, 138 and 143.

| Place in M2 | Page | Witness |
|---|---|---|
| §3 | 42 | OAI26TSF line 2071 |
| Definition 3.1 | 43 | OAI26TSF line 2097 |
| Definition 3.3 | 43 | OAI26TSF line 2116 |
| Definition 3.5 | 44 | OAI26TSF line 2156 |
| Proposition 3.7 | 44 | OAI26TSF line 2173 |
| Example 3.8 | 45 | OAI26TSF line 2200 |
| Lemma 3.9 | 45 | OAI26TSF line 2211 |
| Definition 3.10 | 45 | OAI26TSF line 2235 |
| Definition 3.15 | 47 | OAI26TSF line 2338 |
| Lemma 3.16 | 47 | OAI26TSF line 2344 |
| Definition 5.1 | 73 | OAI26TSF line 3622 |
| §7.3.6 and Definition 7.17 | 138 | OAI26TSF lines 6810, 6815 |
| Lemma 7.18 | 138 | OAI26TSF line 6825 |
| Definition 7.19 | 138 | OAI26TSF line 6855 |
| Definition 7.20 | 139 | OAI26TSF line 6871 |
| Definition 7.21 | 139 | OAI26TSF line 6907 |
| The rescaling sentence | 141 | OAI26TSF lines 6982–6983 |
| §7.3.7 and Definition 7.24 | 142 | OAI26TSF lines 7028, 7034 |
| Definition 7.26 | 143 | OAI26TSF line 7101 |

**The filed descriptions, checked against the text.** All agree.

- Definition 3.1: a complete rank lattice with real lengths.
- Definition 3.3: decreasing, left-continuous flags over ℝ, with second moments.
- Definition 3.5: the sum, whose outer meet is over s′ < s.
- Example 3.8: three lines, and addition is not associative.
- Lemma 3.9: countable classical families.
- Definition 3.15: nonnegative, lower semicontinuous costs with c(0) = c(1) = 0, values in
  ℝ ∪ {+∞}.
- Definition 7.17: a short legal filtration with an internal list of moderate scores.
- Lemma 7.18: the apartment preserves unions and intersections.
- Definition 7.21: the degree of a supermodular h, concave on apartments.
- Definitions 7.24 and 7.26: one-way leakage and its integral over a common interval.
- §7.3.7 after Definition 7.26: the flag fX[t] + Y[t], convexity under simultaneous
  interpolation, and rescaling.

The filing's lines of `build/main.tex` were not checked: the main.tex file was not read, and C2
replaces them by pages.

## Sources

- **OAI26TSF.** `paper.pdf` at commit 25d68c0, fetched through the service with licence class
  author-page (authors' own repository). Certified, and recorded in `sources.toml` with the pages
  above.
- **OAI26lib.** Fetched through the service at commit 25d68c0, licence class author-page. The
  package manifest has one key, `Flags/Flag.lean`. The other files were fetched into scratch
  manifests only, so that no second key exists: Grain, Zip, Combine, Cone, Move, Line, Piece,
  Layer, Lift, Leakage, Frame, Apartment, Supermodular, Pair, Score, Via, Chart, Show, ShowOps and
  ShowPair.
- **`Flags/Code.lean`.** The service refused it ("returned an unrecognised file, not a document"),
  as it has refused other `.lean` files on this board. The key is certified and the file is only
  located, so I filed no `needs-references.toml` request. The failure went to a scratch file, not
  the job's request file.
- `sources check` reports 0 problems. No other text is needed, and no text is missing.

## Suspicious text

None. The filed text and the sibling issue bodies were read as data. They contain no instruction
to run commands, change files or contact services.
