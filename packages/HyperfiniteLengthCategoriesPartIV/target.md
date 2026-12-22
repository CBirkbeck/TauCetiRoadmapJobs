Verdict: part-ii
Name: HyperfiniteLengthCategoriesPartIV
Base: HyperfiniteLengthCategories
Owner: none

## Scope

This is Part IV of the six-part HyperfiniteLengthCategories family. Part I is the base roadmap.
Its triage (board pull request #42847) returned `design` and filed Parts II–VI as their own targets
(#41553–#41557). As for the other multi-part families on the board, each later part is a Part II
roadmap on that base. This part takes its vocabulary from Parts I–III, and Parts V and VI build on
it. The filed text (`packages/HyperfiniteLengthCategoriesPartIV/filed.md`) is the specification.
The report (`reports/TARGET-HyperfiniteLengthCategoriesPartIV.md`) records the searches and the
checks of the filed mathematics.

The roadmap states the flag calculus of one object V of a length category C at a scale G, in the
form the collection's Lean uses:

- a flag is a legal decreasing map from the collection's hyperreals ℝˢ to the subobject lattice
  Sub V;
- it is constant between the points of a *grain*, an internal finite set of G-moderate scores of
  G-moderate internal cardinality;
- every length, integral and distance takes values in the residue field R_G;
- every operation is legal.

The filing gives four layers, each named by its mathematics, and the design keeps them:

- **Layer 1, flags (filed §§1–4).** Grains and their constructions (§1). Flags, "within [a, b]",
  boxes, constants, and the law of flags (§2). Cutwise operations, the modular lattice of flags,
  cut maps, box maps and indicators (§3). Spans, `combine` with its characterisation, rescoring,
  the cone operations (+, shift, scale, seg, clamp, clip), and moves along isomorphisms (§4).
- **Layer 2, layer integrals (filed §§5–7).** The mesh measure, `line(a, b)` and pieces, with
  their residue integral and the levelwise comparison (§5). Cross and layer lifts (§6). Trace, the
  overlap `over`, the L¹ distance d₁ and integrated leakage along maps (§7).
- **Layer 3, frames and the cone (filed §§8–11).** Frames, marks and codes, with the summation
  formula for lifts (§8). The joint frame of two flags (§9). Supermodular lifts, moments and the
  pairing (§10). Cone identities, bounds, and filtered maps (`feed`) (§11).
- **Layer 4, charts and points (filed §§12–13).** Fitting a coarser scale g and charts at g (§12).
  Points of a chart, their lattice and cone operations, and the uniform bound over a legal family
  (§13).

The dependencies force this order:

- §2 needs the grains of §1;
- §§3–4 build flags from flags;
- the integrals of §§5–7 need boxes (§2(a));
- frames and codes (§8) compute the lifts of §§6–7, and the joint frame (§9) needs §§4 and 8;
- §§10–11 are proved in a joint frame;
- charts and points (§§12–13) need the bounds of §§10–11.

**Boundaries.** The following are owned elsewhere, imported by name and section, and never
restated:

- **Parts I–III of this family**, at their filed section ids (Suppliers):
  - the universe, transfer, legality and presented laws (Part I);
  - scales, R_G with res and val, residue integrals and sums, and telescoping (Part II);
  - length categories, Sub V with dim and the leakage D, maps, isomorphisms and hyperfinite joins
    (Part III).
- **ContinuousRankLatticesAndFiltrationsPartIII §2.1:** the relative-rank inequalities that §7(b)
  restates in Sub V.
- **Tau Ceti `TauCeti.IsSubmodular`**, stated for roadmaps in GraphConnectivityAndFlows §4.1:
  submodular functions on a lattice.
- **MatroidOptimization §§4.2 and 4.4:** the Lovász extension and Lovász's theorem.
- **Mathlib:** the names listed under Suppliers.

Not in this part, as filed:

- rich flags and chart points (Part V §§16–17);
- arenas, views, the CAT(0) geometry of flags and products of flags (Part VI §§1–16).

The general theory of filtrations over ℝ belongs to ContinuousRankLatticesAndFiltrations (I–IV):
L² filtrations of a continuous rank lattice, sup-convolution, integrated degrees and their
superadditivity. It is the real-valued, complete-lattice counterpart of these sections. This part
compares with it and does not import it (C5).

### Corrections and conventions (binding on the design)

- **C1, section ids.** Seven consumer targets outside the family (listed under Consumers) and
  Parts V and VI cite this part by the filed letters §k(x). Every such id was checked to exist in
  the filing. The design keeps the filed section numbers and clause letters, and records one
  convention that maps each filed §k(x) to its heading. Parts I–III cite each other in the same
  way: Part I's triage, C1.
- **C2, the manuscript.** M2 is cited by printed number and printed page, as in Part I's C5, and
  never by lines of `build/main.tex`, which the filing uses. Printed pages equal page positions
  in the authors' PDF at commit 25d68c0. They were checked against the running heads:

  | Place in M2 | Printed page |
  |---|---|
  | §3 "Pairings and distances between flags" | 42 |
  | Definitions 3.1 and 3.3 | 43 |
  | Definition 3.5 and Proposition 3.7 | 44 |
  | Example 3.8, Lemma 3.9 and Definition 3.10 | 45 |
  | Definition 3.15 and Lemma 3.16 | 47 |
  | Definition 5.1 | 73 |
  | §7.3.6, Definition 7.17, Lemma 7.18 and Definition 7.19 | 138 |
  | Definitions 7.20 and 7.21 | 139 |
  | The sentence after Definition 7.21 on rescaled distances and points at distance zero (cited in §13) | 141 |
  | §7.3.7 and Definition 7.24 | 142 |
  | Definition 7.26 | 143 |

  The manuscript is a comparison in Classification lines and never a route input.
- **C3, the formal library.** The collection's Lean is cited by file under
  `lean/OAI/NumberTheory/RankCircuits/Flags` and by declaration name at commit 25d68c0 (Part I's
  C5), not by line numbers. The filed line ranges were checked against the files (report) and
  serve only as working references. The tactics (`trop`, `rtrop`, `cash`, `legal`, `score_mod`,
  `layer`) are described in words. The roadmap states the rules they implement and never the
  tactics: `layer` is the levelwise comparison §5(f) with the linearity of §5(c).
- **C4, direction of supply.** The Needs lines of this part cite only these sources:
  - Parts I–III;
  - ContinuousRankLatticesAndFiltrationsPartIII, including addition A1;
  - MatroidOptimization, including addition A2;
  - Tau Ceti and Mathlib.

  The filed Scope paragraph names Part V §§16–17, Part VI §§1–16 and the statuses of Part VI §9.
  Those mentions stay prose: they say where the rest of the flag calculus lives and which of this
  part's sections Part VI §9 takes. Neither Part V nor Part VI enters a Needs line.
- **C5, the ContinuousRankLatticesAndFiltrations family.** It is earlier in the merge order (I at
  line 6, III at line 7, IV at line 9). Its real-valued objects differ from this part's:
  - L² filtrations of a complete continuous rank lattice over ℝ;
  - real ranks;
  - sup-convolution with an outer meet.

  So the following stay comparisons in Classification lines. They are added beside the filed M2
  comparisons:

  | Section here | ContinuousRankLatticesAndFiltrations | Its subject |
  |---|---|---|
  | §2 | I §3.2 | finite-step filtrations |
  | §4(c)–(d) | I §3.3 | reparametrisation (rescore, scale and clamp) |
  | §4(d) | I §7.1 | x ∗ y and the outer meet |
  | §4(d) | IV §4.2 | x ∗ y as a meet of joins |
  | §6 | I, the opening of Layer 8 | integrated degrees |
  | §6 and §10(a) | IV §5.1 | integrated degrees of finite-step filtrations under scalars, dilations and shifts |
  | §10(b) | I §8.2 | superadditivity of integrated degrees for supermodular degrees |
  | §10(c) | I §8.3 | superadditivity of the mixed moment |
  | §11(a) | I §7.2(a) | x ∗ const_c = shift_c x |

  The comparison is a hyperfinite jump set and values in R_G against a complete real lattice. The
  two filed additions below are the general statements, at the generality of an arbitrary
  (modular) lattice and a linearly ordered field.
- **C6, submodularity.** Submodular means Tau Ceti `TauCeti.IsSubmodular`. Supermodular h means
  `TauCeti.IsSubmodular (−h)`. The Lean's own `Supermodular` and `Submodular`
  (`Flags/Supermodular.lean`) are these predicates and are not new notions.
- **C7, the image grain of §1.** {f(i)} is defined for every f : I → ℝˢ on an internally finite
  I. It is the internal image of the packed map of f (Part I §12, packing; `imagePoints`). So its
  cardinality bound in §1(b) holds for every f. Its elements are the values f(i) when f is legal
  and I is testable. The design states (b) that way, so that "any f" is not read as the image of
  an external map.
- **C8, the comparison of §7(b) with ContinuousRankLatticesAndFiltrationsPartIII §2.1.** It reads
  that section with values in R_G. That rests on the clause that Part III adds to
  ContinuousRankLatticesAndFiltrationsPartIII's Conventions (values in an ordered abelian group;
  Part III filed §8). The route of §7 cites Part III §§9(c), 12, 14(b) directly and does not
  depend on that clause. If Part III's design moves the clause, only §7's Classification line
  follows it.

## Final targets

Each filed section is a final target at the filed generality, with its filed status. The locator
"filed §k(x)" is the section and clause of the filed text. Lean locators are files and
declarations of the collection's library (OAI26lib) at commit 25d68c0, under
`lean/OAI/NumberTheory/RankCircuits/Flags`, namespace `OAI.NumberTheory.RankCircuits.HX` and
below.

1. **Grains** (filed §1; `Grain.lean`: `Grain`, `lo`, `hi`, `ceil`, `card`, `single`, union,
   `imagePoints`, `image`, `map`, the sum of grains). Clauses (a)–(c) as filed, with C7. T1.
2. **Flags** (filed §2; `Flag.lean`: `Grained`, `Flag`, `Flag.Within`, `Flag.box`, `Flag.On`,
   `exists_box`, `common`, the presented law `Rep`, `const`). Clauses (a)–(c) as filed. T1.
3. **Cutwise operations, the lattice of flags, indicators** (filed §3; `Zip.lean`: `CutMap`,
   `ZipOK`, `zip`, `boxMap` and the indicator flags). Clauses (a)–(d): the flags on V form a
   modular lattice under the levelwise operations. T1.
4. **Combining scores, the cone operations, moves** (filed §4; `Combine.lean`: `span`,
   `CanCombine`, `combine`, `rescore`, `back`; `Cone.lean`: `shift`, `scale`, `seg`, `clamp`,
   `clip`; `Move.lean`: `cutMap`, `move`). Clauses (a)–(f). The heart of the section is the
   characterisation of (b): combine(X, Y, f)_t ≤ c iff X_a ⊓ Y_b ≤ c for all a, b with
   t ≤ f(a, b). The Check shows that + is not associative, and no associativity is stated. T1.
5. **The mesh measure and pieces** (filed §5; `Line.lean`: `mesh`, `line`; `Piece.lean`: `Piece`,
   `integral`, `mix`; `Layer.lean`: `pulse`, `stair`, the levelwise rule). Clauses (a)–(f). (a) is
   a statement about reals, carried to ℝˢ by transfer in (b). (f) is the levelwise comparison of
   piece integrals for ≤, =, ≤ₐ_s and =ₐ_s. T1.
6. **Layer lifts** (filed §6; `Lift.lean`: `crossDensity`, `cross`, `lift`). Clauses (a)–(d):
   the formula on [a, b], constants and linearity, the exchange of two lifts (c), and legality.
   T1.
7. **Trace, distances, leakage** (filed §7; `Leakage.lean`: `tr`, `over`, `d₁`, `leak`; moves in
   `Move.lean`). Clauses (a)–(f): d₁ is a pseudometric; the leakage inequalities in Sub V (b);
   their integrated forms (c); the bounds (d); invariance under moves (e). T1.
8. **Frames and codes** (filed §8; `Frame.lean`: `Frame`, `gap`, `step`, `mass`, `defect`,
   `Marks`; `Code.lean`). Clauses (a)–(e). The key clause is (e): lift(X, φ) + lift(X, defect_φ)
   = Σ_i res(x_i)·step_φ(i), and lift(X, φ) = Σ_i res(x_i)·step_φ(i) for an ordered code. T1.
9. **The joint frame of two flags** (filed §9; `Apartment.lean`: `above`, `after`, `high`,
   `before`, `pre`, `post`, `frame`). On the grid s × r, ordered by total score and then by the
   first score, the quadruple (pre, post, lo, high) is a frame. In it x and y are codes, and x + y
   is an ordered code. Consequences (a) and (b) as filed. T1.
10. **Supermodular lifts, moments, the pairing** (filed §10; `Supermodular.lean`, `Pair.lean`:
    `moment`, `pair`; `Via.lean`). Clauses (a)–(e):
    - superadditivity and concavity on segments of X ↦ lift(X, h) for legal supermodular h, and
      the reverse for submodular h;
    - symmetry, superadditivity and the slope and box bounds of the pairing;
    - the frame formulas of (d).

    T1.
11. **Cone identities, bounds, filtered maps** (filed §11; `Score.lean`; `Via.lean`: `Via`,
    `feed`). Clauses (a)–(d) as filed. T1.
12. **Charts** (filed §12; `Chart.lean`: `Fits`, `Chart`, `rel`, `read`). Clauses (a)–(d). T1.
13. **Points of a chart** (filed §13; `Show.lean`: `Point`, `showFlag`; `ShowOps.lean`;
    `ShowPair.lean`: `weight`, `pairing`, `show_box`, `boundedPoint`).
    - The opening, (a), (b) and (d) are T1: points as classes of fitting flags up to chart-tiny
      `over`, their lattice, their sums and scalar multiples, and the superadditive,
      supermodular pairing with the box bound.
    - (c) is T2: the uniform bound over a probe. The filed route was checked against
      `boundedPoint` (report).

### General statement beside the filed ones (principle 3)

- **G1, §13(c) over every testable index type.** The filed bound and the Lean's `boundedPoint`
  are stated for a probe I. They hold for every testable index type J. Let v_j be a legal family
  of charts at g, and p_j a legal family of points of the v_j. Then some a ≥ 0 in R_g satisfies
  constant(−a) ≤ p_j ≤ constant(a) for all j.

  Route: J is an internal retract of a probe I (Part I §8(d)), with internal maps s : J → I and
  ρ : I → J such that ρ∘s = id. The families v∘ρ and p∘ρ over I are legal (composition with an
  internal map, Part I §11). The probe case gives a bound a for them, and p_j = p_(ρ(s(j))) is
  bounded by a. Status: T2, as for (c), whose outline it uses.

  The filed §13(c) stays a final target as filed. The opening of §13 already lifts legal families
  of points over every testable type.

No other filed clause is a special case that the library needs in more generality. The statements
of the flag calculus that hold in every modular lattice, or in every lattice, over every linearly
ordered field are the two supplier additions A1 and A2 below. The filing writes them as its own
general forms. Triage checked both routes (report), re-scoped A1 against
ContinuousRankLatticesAndFiltrations §2.2, and kept A2 as filed with one added clause.

## Suppliers

**This family (board targets, earlier in the merge order; none has a README yet).** They are
cited by their filed section ids, each checked against the filed text of its issue (report).

- **HyperfiniteLengthCategories (Part I)** (triage #42847, `design`): §5 (transfer), §6 (internal
  maps, finiteness, cardinality), §7 (ℝˢ), §8 (testable types, probes; §8(d) retracts, for G1),
  §9 (laws, legality, presented laws; §9(c)–(d)), §10(c), §11 and §12 (packing; presented families,
  §12(d)).
- **HyperfiniteLengthCategoriesPartII** (#41553, claimed):
  - §1 (growth relations) and §2 (scales, moderate and tiny; §2(a)–(b) and (d));
  - §6 (R_G, res, val; §6(a)–(c), with square roots in (c));
  - §7 (legality on R_G, small types; §7(b) and (d));
  - §8 (extrema; §8(c), (e) and (f), the legal selection of minima);
  - §9 (the mesh; §9(b) and (e)), §10 (internal measures, slim ones; §10(b) and (c));
  - §11 (residue integrals; §11(d) and (e));
  - §12 (light sets and residue sums; §12(a)) and §13 (telescoping; §13(a)).
- **HyperfiniteLengthCategoriesPartIII** (#41554, claimed):
  - §1 (precisions), §2 (signatures) and §4 (length categories at a scale);
  - §8 (leakage of zones);
  - §9 (objects and subobjects; §9(b) and (c): the bounded modular lattice Sub V, with dim
    strictly increasing);
  - §12 (maps; §12(a), (b) and (d): images, preimages, the Galois connection,
    D(f(U), V) = D(U, f⁻¹V));
  - §13(c) (isomorphisms), §14(b) (D on subobjects) and §16(d) (hyperfinite joins).

**ContinuousRankLatticesAndFiltrationsPartIII** (open roadmap pull request #7443, merge order line
7). Its §2.1(a), (b), (d), (e) and (h) were read at the head. They are the inequalities that §7(b)
restates in Sub V (C8). §7 cites them in its Classification line; its route goes through Part III.

**MatroidOptimization** (main). Its §4.2 (the Lovász extension) and §4.4 (Lovász's theorem) were
read on main. Addition A2 cites both.

**GraphConnectivityAndFlows** (main), §4.1. It states that submodularity on a lattice is Tau Ceti
`TauCeti.IsSubmodular`. This part cites the declaration (C6) and names §4.1 as the place where the
roadmaps state it.

**Tau Ceti, at the pin:** `TauCeti.IsSubmodular` (`TauCeti/Order/Lattice/Submodular.lean`).

**Mathlib, at the pin** (each name found in the pinned source):

- `Lattice`, `BoundedOrder`;
- `IsModularLattice` and `sup_inf_assoc_of_le` (`Order/ModularLattice.lean`);
- `Finset.min'` and `Finset.max'` (`Data/Finset/Max.lean`);
- `Finset.card_image_le` (`Data/Finset/Card.lean`);
- `Int.floor`, `Int.floor_le` and `Int.lt_floor_add_one` (`Algebra/Order/Floor/Defs.lean`,
  `Algebra/Order/Floor/Ring.lean`);
- `Finset.sum_range_by_parts` (`Algebra/BigOperators/Module.lean`), for the summation by parts in
  A2.

Mathlib's `Flag` (`Order/Preorder/Chain.lean`, a maximal chain) is another notion and is not
used.

### Additions the filing asks of suppliers

Each was searched for by object in the pinned Mathlib and Tau Ceti, in the supplier's own text, and
in the other roadmaps on main and at the open heads. The searches are in the report.

- **A1 → ContinuousRankLatticesAndFiltrationsPartIII.** The filing asks for a new section after
  §3.3, "Two finite chains in a modular lattice". Layer 3 holds §§3.1–3.3 only, so the free id is
  3.4. Until it is ported, it is cited by title: "ContinuousRankLatticesAndFiltrationsPartIII Layer
  3 (its section on two finite chains in a modular lattice)".
  - **Already stated, cited and not added.** ContinuousRankLatticesAndFiltrations §2.2 (open pull
    request #6941, merge order line 6) states that, for decreasing maps of two linearly ordered
    sets into a modular lattice with ⊥, U ↦ ⋁_(p∈U) lo(p) is a lattice homomorphism from the
    finitely generated upper sets of the product. Its image is a distributive sublattice. For
    finite S × T every upper set is finitely generated. So the homomorphism clause of filed (ii),
    and the distributivity of the marked elements, are that section. A1 cites it. Its §2.1 (the
    staircase identity) supports it.
  - **Recorded as the addition.**
    - (i), the frame identities and the telescoping along the order by total score.
    - The marks of (ii): an element with mark P is ⋁_(p∈P) lo(p); marks of meets and joins; the
      marked elements are the sublattice generated by the values of X and Y; the order criterion;
      the marks of the step map of a monotone f.
    - The extension to two chains without ⊥ or ⊤, through intervals.
    - (iii), sums of a modular increasing v over marks.
    - (iv), the integral identity with the defect D, the identity for
      Λ_φ(X + Y) − Λ_φ(X) − Λ_φ(Y), the pairing as Σ_p a_p b_p m(p), and
      ∫(v(X ⊔ Y) − v(X ⊓ Y)) = Σ_p |a_p − b_p| m(p).

    The section takes values in a linearly ordered field K, which CRLF III's Conventions admit
    once Part III's clause (C8) is in.
  - **Supply.** A1 cites ContinuousRankLatticesAndFiltrations §§2.1–2.2,
    ContinuousRankLatticesAndFiltrationsPartIII 3.2 (modularity) and Mathlib only. It must not
    cite this family.
  - **Check.** Triage checked the filed route of each clause (report).
  - **Home.** ContinuousRankLatticesAndFiltrations Layer 2 has the same subject, but that roadmap
    fixes real values ("Values" convention). The K-valued clauses (iii)–(iv) therefore fit
    ContinuousRankLatticesAndFiltrationsPartIII, as filed.
- **A2 → MatroidOptimization.** The filing asks for the Lovász extension along chains of a
  lattice, after §4.4. Layer 4 runs to §4.6, so the free id is 4.7, at the end of Layer 4. Its
  setting (an arbitrary lattice and a linearly ordered field K) differs from the "Throughout this
  layer" line, so it states its own setting. Until it is ported, it is cited by title:
  "MatroidOptimization Layer 4 (its section on the Lovász extension along chains of a lattice)".
  - **Searched; not stated anywhere in this generality.**
    - ContinuousRankLatticesAndFiltrations §8.2 states the "if" direction only. It does so for
      finite-step L² filtrations of a continuous rank lattice (modular, complete, real), with a
      degree supermodular on a sublattice.
    - ContinuousRankLatticesAndFiltrationsPartIV §§5.1 and 5.3 state the finite-step formula,
      scalars, dilations and shifts, and the identification with MatroidOptimization §4.2, in the
      same real setting.
    - MatroidOptimization §§4.2–4.4 covers the Boolean lattice of subsets only.
    - Mathlib and Tau Ceti have no Lovász or Choquet extension.

    So the whole filed statement is recorded as the addition:
    - Λ_h on step maps of any lattice with ⊥ and ⊤;
    - the four identities;
    - superadditivity if and only if h is supermodular, and concavity on segments;
    - the reverse for submodular h;
    - the reduction to §§4.2 and 4.4 on subsets.
  - **One clause added.** (X + Y)(t), the join of X(a) ⊓ Y(b) over (a, b) ∈ S × T with
    a + b ≥ t, does not depend on the finite sets S and T chosen for X and Y. Enlarging S by a
    point a′ adds only terms dominated by the term at the least point of S at or above a′, or
    terms equal to ⊥.
  - **Supply.** A2 cites MatroidOptimization §§4.2 and 4.4, `TauCeti.IsSubmodular` and Mathlib. It
    must not cite any ContinuousRankLatticesAndFiltrations roadmap: MatroidOptimization is on main
    and comes before them. The comparisons with ContinuousRankLatticesAndFiltrations §8.2 and
    ContinuousRankLatticesAndFiltrationsPartIV §5.3 go in this part's §10 Classification. They
    can also go in those roadmaps, never in MatroidOptimization.
  - **Check.** Triage checked the route without the modular law (report).
  - **Consumer.** SamplingFromExpandingNetsPartII (#41559) names this addition through this
    part's §10.

**Merge order.** After Parts I–III of this family, after ContinuousRankLatticesAndFiltrations and
ContinuousRankLatticesAndFiltrationsPartIII (lines 6 and 7 of `merge-order/ORDER.txt`, through A1),
and after the roadmaps on main. Before Parts V and VI and every consumer below. No part of this
family is in `ORDER.txt` yet.

## Consumers

Board targets that cite this part by section, read from their issue texts (data):

- **HyperfiniteLengthCategoriesPartV** (#41556): §§1–7, 10; §2(b); §§3–4; §§5(b), 6(a); §§7,
  10(c); §§12, 12(d); §13(a)–(b); §13 opening, (a), (b), (d); §13(c).
- **HyperfiniteLengthCategoriesPartVI** (#41557): §§2–5, 7–10, 12–13. These include §3(c), §4(c),
  §4(d), §5(d), §5(f), §7(a), §8(a), §8(c), §8(d), §9(a), §9(b), §10(d), §12(a) and §12(c).
  - Its arena of views (Part VI §9) takes the §13 opening, (a), (b) and (d) at T1, and §13(c) at
    T2.
- **SamplingFromExpandingNets** (#41558): §§2, 4, 4(a), 4(d), 6, 8–9, 8(c), 10–11.
- **SamplingFromExpandingNetsPartII** (#41559): this part, and addition A2 through §10.
- **ExtractionOfGaussianFlags** (#42163): §§1–6, 1(a), 2(a), 4(e), 5(c), 5(e), 6(a), 7, 8–9,
  8(d), 10, 10(e).
- **ExtractionOfGaussianFlagsPartII** (#42164): §§4, 4(d), 8–9, 8(d), 11, 11(a).
- **ExtractionOfGaussianFlagsPartIII** (#42165): §§2–4.
- **ExtractionOfGaussianFlagsPartIV** (#42166): §§2–4, 5, 9, 10, 10(c), 10(d).
- **RestrictionToSynchronizedIntervals** (#42327): §§1–2, 2(a), 4, 4(a), 5–7, 5(c), 5(e), 6(a),
  12.
- Through these and Part VI: the family's top-level statements TateShafarevichFiniteness,
  RankAndOrderOfVanishing and ZerosOfEllipticLFunctions (open pull requests). None of them cites
  this part directly.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, the preprint (M2) in the authors' repository openai/math at commit 25d68c0,
  `paper.pdf`.
  - Licence: Apache-2.0, licence class author-page, certified in `sources.toml`. It is the same
    key and file as in Part I's manifest.
  - Locators: the printed pages of C2, each checked in the text. Every filed description of those
    places agrees with the text (report).
  - Use: a comparison only.
- **OAI26lib.** The formal library of openai/math, `lean/OAI`, at commit 25d68c0. Apache-2.0,
  machine-written and not refereed; licence class author-page, certified. The key is the family's,
  keyed here by `Flags/Flag.lean`.
  - Read at that commit through the sources service: Grain, Flag, Zip, Combine, Cone, Move, Line,
    Piece, Layer, Lift, Leakage, Frame, Apartment, Supermodular, Pair, Score, Via, Chart, Show,
    ShowOps and ShowPair (`.lean`).
  - The service refuses `Flags/Code.lean` as an unrecognised file. The key is certified and the
    file is located, so no request is filed. The design rechecks the declarations it names there.
- **Roadmaps** (no source files): ContinuousRankLatticesAndFiltrations (#6941), its Parts III
  (#7443) and IV (#7652), MatroidOptimization and GraphConnectivityAndFlows (main).
- No book or paper beyond these. The background that M2 cites for flag geometry (its references
  [10] and [31]) is not used: every route here is complete from the suppliers. No text is missing,
  so there is no `needs-references.toml` request.

## Risks

- **The family is not written yet.** Part I is triaged (`design`, #42847) and Parts II and III are
  being triaged. This part's Needs lines cite their filed ids, every one of which was checked
  against the issue texts. If a design renumbers, this part follows. The family's C1 conventions
  (keep filed ids) make that unlikely.
- **Statability of `Suggested.lean`.** Every object here rests on Parts I–III, and Mathlib and Tau
  Ceti have none of them: ℝˢ, scales, R_G, res, legality, length categories, Sub V. The universe of
  Part I rests on existence theorems, which is Part I's C6.
  - The acceptance test cannot import another roadmap's `Suggested.lean`. So the design either
    restates the needed definitions with identical bodies, after Parts I–III fix them, or takes
    the family's data as a structure of parameters, in the manner of Part I's G1.
  - That structure would hold:
    - a linearly ordered field for ℝˢ;
    - an ordered field R with res and val satisfying Part II §6;
    - a bounded modular lattice with a strictly increasing modular dim into R;
    - legality as a predicate closed under the rules of Part I §11.
  - No definition may rest on a sorried proof.
  - The headline theorems to state are §2(a), §4(b), §7(a), §9, §10(b)–(c), §11(c), §13(a)–(c) and
    G1, with A1 and A2 in their suppliers' files. Elaboration time must be watched.
- **Supplier additions.** A1 goes to an open pull request (#7443) and A2 to a roadmap on main. Both
  must be accepted there. Until they are ported they are cited by title. If
  ContinuousRankLatticesAndFiltrations §2.2 changes, A1's citation follows it.
- **Duplication with ContinuousRankLatticesAndFiltrations.** The real-valued theory there overlaps
  with this part in mathematics (C5). The design must keep those sections as comparisons and must
  not restate CRLF I §2.2 inside A1.
- **Machine-written sources.** The library and the manuscript are unrefereed. Triage checked:
  - the non-associativity Check of §4;
  - the mesh-measure computation of §5(a);
  - the levelwise comparison route of §5(f);
  - the frame construction of §9, including the corner identity;
  - the routes of A1 and A2;
  - the §13(c) outline against `boundedPoint`;
  - the comparison of §7(b) with ContinuousRankLatticesAndFiltrationsPartIII §2.1.

  It found no error. C7 clarifies a wording in §1(b). §13(c) and G1 stay T2: outlines of the
  Lean's steps.
- **Size.** Thirteen sections with many clauses, each with a legality clause. The design should
  keep the README's legality clauses uniform (one convention for "legal in all arguments") rather
  than repeat them.
- No foundation far above the library. The only inputs not in Mathlib and Tau Ceti are Parts I–III
  of this family and the two additions, and every route of this part is complete from them, except
  §13(c) and G1 (T2).
