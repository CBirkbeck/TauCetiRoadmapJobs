Verdict: part-ii
Name: ActivationOfProjectedProductsPartII
Base: ActivationOfProjectedProducts
Owner: none

## Scope

This is Part II of the five-part roadmap whose Part I is ActivationOfProjectedProducts. The
filed text, read whole by the design, is `packages/ActivationOfProjectedProductsPartII/filed.md`.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | ActivationOfProjectedProducts | target #41530, claimed; no triage file yet |
| II | this roadmap | target #41536 |
| III | ActivationOfProjectedProductsPartIII | target #41537, available |
| IV | ActivationOfProjectedProductsPartIV | target #41538, available |
| V | ActivationOfProjectedProductsPartV | target #41539, available |

The family restates the source collection's formal proof (OAI26lib) of the *activation
inequality*: a lower bound, through the entropy at a foot of a trace, for sums of sector
projections of products of signals with values in ℤ/2^k and ℤ/2. Its manuscript counterpart is
Proposition 8.43 with Assumption 8.62 of OAI26TSF.

**Why `part-ii`.** The target is one part of the family that Part I opens, and it continues
Part I in the same direction. It reads signals in Part I's letter supply (environments, charts,
traces, feet, entropy at a foot). On them it builds:
- the sector-type calculus of signals;
- the angular projection;
- activation problems and their certificates;
- the activation inequality, as a predicate on a studio.

Parts III–V prove that predicate for studios with a bank arena at the prime 2, under WAPI. Part I
is the Base by the board's convention for the later parts of a family (as for the
PressureLawsAndTaggedPackets and ArithmeticTensorProductFormula parts).

**No merge, no duplicate.** I compared the target by object with every open target and design
on the board and with main and the open roadmap pull requests. The objects compared were:
- booths, solo prices and offers on a station;
- sector types of a map on a station;
- copying at a width price, the rise and the pivot;
- studios, typed signals, realms, transparency and agreement;
- sound free deductions;
- polyhedral cones in a normed space, Fourier–Motzkin elimination, hulls of sectors and the
  sandwich;
- splits, slices and split pads;
- pieces, paths and the angular projection with its algebra;
- refinement, partitions and the triple crossing;
- activation problems, scalar and matrix certificates, chunks, fleets and knots;
- the activation inequality and the bridge to fresh pads.

Findings:
- *PressureLawsAndTaggedPacketsPartIV* (design #42520) owns reels, stations, labs and kits
  (filed §2), sectors and their mass (§10) and fresh sector desks (§11). Its triage says in so
  many words that the library's sector-type calculus (`EllipticRank/ANG`) is **not** restated
  there. It lists this target among its consumers (§§1, 2, 3(a), 10, 11). No overlap.
- *SimultaneousArithmeticRealization I–V* (#41546, #41548–#41551) cite this part (§§1–2, 6, 14,
  15; Part III cites §§1–16) and restate other ANG files: Haze, Shade, Dye, DyeTheorem, Paint,
  Spill and Raw/Short. Those files build on the calculus here, so these parts are consumers.
- *ObstructionToMixing I–III* (#41706–#41708) cite §14 and §14(e) (knots) and do not restate
  them. They are consumers.
- *InterpolationAtRetainedPlaces III–V* (#41810–#41812) cite §§2–3 (types on stations) and
  §3(d). They are consumers.
- *Parts III–V of this family* cite §§1–3, 6, 8–16 by filed number. Part I cites only §15(c), in
  its Scope.
- *SimultaneousFeasibilityOfPrices I–IV* and *GlobalAndLocalRegisters* cite only Part I. Their
  addition to ConvexAnalysisAndDuality §1.4 (separation from the open negative orthant) is
  another statement than the two additions here.
- *Main and the open heads.* `roadmaps grep` finds no typed signals, angular projection, booths,
  realms, activation problems or certificates of this kind.
  - "Angular projection" in GeometricTopology is a covering of the circle, a homonym.
  - The elimination of a polyhedral cone appears only:
    - inside Minkowski–Weyl (ScatteringDiagrams §1.1, consumed by ConvexAnalysisAndDuality 1.3);
    - as the *rational* finite-dimensional adapter of TensorProductCombinatorics §1.3.
- *Tau Ceti.*
  - `PointedCone.fg_iff_dualFG` (Minkowski–Weyl for cones, finite dimension) and the sign cells
    of a real affine arrangement (`TauCeti.Convex.signCell`, `weakSignCell`, `isOpen_signCell`,
    `closure_signCell`, `iUnion_signCell`, `signCell_disjoint`) are tools for the two additions
    (G5).
  - The affine Farkas lemma `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq` is a
    second route to the sandwich (G6).
  - None of them states the elimination for an infinite-dimensional factor, the cut of a convex
    body, or anything of the sector-type calculus.

**What this part owns.** Four layers, in the filed order, which the dependencies force:

1. **Booth prices, sector types, copying and the pivot on stations** (filed §§1–5).
   - Booths and their price `q_b`, solo prices, offers and knowledge (§1).
   - Sector types `Type_x(K, f)` and their transport along isomorphisms and products of reels
     (§2).
   - Copying at a width price, capacity, and `H_x(f) ≤ mass(K)·rangeLog f` (§3).
   - Gaussian bounds on the rise (§4).
   - The pivot (§5).
2. **Studios, typed signals and sound free deductions** (filed §§6–9).
   - Studios, the environment `E.lex`, galleries, and `Typed(K, f)` with its closure properties
     and the pad stations (§6).
   - The vertical comparison and enabled split declarations (§7).
   - Realms with six rules, transparency and agreement `≡` (§8).
   - Soundness: what every realm with `Y` has may be appended to `Y` for free (§9).
3. **Polyhedral cones and the angular projection** (filed §§10–13).
   - Polyhedral cones in a real normed space, hulls of sectors, the sandwich (§10).
   - Splits, slices and splices (§11).
   - Pieces, paths and the angular projection `proj_J` with its algebra up to `≡` (§12).
   - Refinement, products, partitions and the triple crossing (§13).
4. **Activation problems, certificates and the activation inequality** (filed §§14–16).
   - Problems, ranges, scalar and matrix certificates, chunks and fleets, knots and tangents
     (§14).
   - The activation inequality as a predicate on a studio (§15).
   - Cheap signals, open stations, beams and outputs: the bridge from typed inputs to fresh pads
     (§16).

§17 compares with the manuscript, one line per item. It states no target and stays at the end
of Layer 4 as a comparison.

Two additions to **ConvexAnalysisAndDuality** (main) are planned here and owned by that roadmap
once applied (G5):
- A1, Fourier–Motzkin elimination with a finite-dimensional factor;
- A2, the cut of a convex body by finitely many hyperplanes.

**Imported by name and section, never restated.** Filed citations, with the ids they map to
(G2 has the full table):
- *ActivationOfProjectedProducts (Part I)* (target #41530, filed numbering):
  - §1: environments, roots, declarations, Ω, first names, split pads;
  - §2: charts, legal and sound charts, "eventually along charts", support, based tests, Enabled;
  - §§4–5: chart prices, renamings of contexts, leads;
  - §6: traces, bills, the filter far;
  - §7: feet;
  - §8: appending at a fee, live, the Lipschitz rule;
  - §9: start traces;
  - §10: steps;
  - §11: the entropy `H_τ` and its laws;
  - §12: permutations of roots, seats.
- *PressureLawsAndTaggedPackets (Part I)*, pull request #7656:
  - 1.1: scenes, apartments, `site_F`;
  - 1.6–1.8: reads, tests, contexts, `Q_c`, `ent_c`, the flow laws;
  - 1.9: desks and `H_x`;
  - 2.1: the world rules and WAPI, named only;
  - Conventions: `rangeLog`.
- *PressureLawsAndTaggedPacketsPartII* (design #42128): filed §§2–3 — configurations, records,
  holding, good, `Mix_t`, costs and their laws, among them copy.
- *PressureLawsAndTaggedPacketsPartIV* (design #42520):
  - filed §1: the flow calculus;
  - §2: clocks, the horizon, reels, prices at a flavour, stations, labs, kits;
  - §3(a): the flow laws for the setup of every kit;
  - §10: sectors, cones, faces, normals, ω, mass, Λ, (d) the tilted Gaussian identity, (e) the
    width limit, (f) charts and Riesz vectors;
  - §11: fresh sector stations.
- *ArithmeticTensorProductFormula*, pull request #7719: 1.1 (the width `w`) and 1.3(a)
  (`w({x, y}) = ‖x − y‖`).
- *ArithmeticTensorProductFormulaPartX* (design #42130): filed §5 — sites, core(r), apartments.
- *Mathlib*, each checked at the pin: `ProbabilityTheory.stdGaussian`, Bochner integrals,
  `parallelogram_law_with_norm`, `Convex.closure_interior_eq_closure_of_nonempty_interior`,
  `Module.finBasis`.

**Boundaries.**
- *The proof of the activation inequality is not here.* §15(c) is a definition. Parts III–V
  prove it for studios whose costs carry, at an embedding of the field into ℂ_2, an arena that is
  a bank, under WAPI (Part V §14(d)). No theorem of this part takes WAPI, PrismAPI or an estate.
- *The laws of labs, reels and stations are not owned here* (G3). Neither are the facts on fresh
  sector stations, unless PressureLawsAndTaggedPacketsPartIV declines them (G4).
- *Other ANG files are other parts' matter.* Haze, Shade, Dye, Paint and Spill are
  SimultaneousArithmeticRealization III. Banks, prisms, beacons and the radar are Part IV.
  Repetition, light and calls are Part V. The hydro engine is Part III.
- *The manuscript's §§8.3.4–8.3.5* (costs of projections at finite depths, small integer
  representatives) are not in this part (filed §17(12)).

## Corrections and generality (binding on the design)

**G1. Section ids, and a mapping table.** Many open targets cite this part by its filed numbers:

| Citer | Filed sections cited |
| --- | --- |
| ActivationOfProjectedProducts I (#41530) | §15(c) (Scope only) |
| ActivationOfProjectedProducts III (#41537) | §14(d), §15(c) |
| ActivationOfProjectedProducts IV (#41538) | §14(a), (c), (d), (e); §15(b), (c) |
| ActivationOfProjectedProducts V (#41539) | §§1(a), (c), 2(a), 3, 6(a)–(c), 8, 9, 10 (the addition), 11(a), 12(b), (d), 13(a), (c), 14(a), (c), 15, 15(c), 16(b), (e) |
| SimultaneousArithmeticRealization I (#41546) | §§1–2, 6, 6(a), 14(a), (c), (e), 15(b), (c) |
| SimultaneousArithmeticRealization II, V (#41548, #41551) | §15, §15(c) |
| SimultaneousArithmeticRealization III (#41549) | §§1–16; §15 inside its "house" |
| SimultaneousArithmeticRealization IV (#41550) | §§1, 6 |
| ObstructionToMixing I–III (#41706–#41708) | §14, 14(a), (c), (e), 15(b) |
| InterpolationAtRetainedPlaces III–V (#41810–#41812) | §§2, 2(b), (c), 3, 3(d) |

Recommended scheme, as in the triages of PressureLawsAndTaggedPacketsPartII and PartIV: the
minor id is the filed number.
- §§1–5 become 1.1–1.5.
- §§6–9 become 2.6–2.9.
- §§10–13 become 3.10–3.13.
- §§14–16 become 4.14–4.16, and the comparison §17 becomes 4.17 with no target.

If a check refuses ids that are not contiguous, use 1.1–1.5, 2.1–2.4, 3.1–3.4 and 4.1–4.4.
Either way, Conventions carries a table from every filed § to its README id, and the filed clause
letters are kept.

**G2. Supplier citations, mapped.**

| Filed citation | Id to cite |
| --- | --- |
| PL §1(a) (scenes) | PressureLawsAndTaggedPackets 1.1 |
| PL §2 (tests, exact tests, contexts, `Q_c`, `ent_c`) | PressureLawsAndTaggedPackets 1.6–1.7 (flow laws 1.8) |
| PL §3(a) (`H_x`) | PressureLawsAndTaggedPackets 1.9 |
| PL §4 (WAPI) | PressureLawsAndTaggedPackets 2.1 (named in the Scope only) |
| `rangeLog` | PressureLawsAndTaggedPackets, Conventions |
| PL-II §§2–3 | PressureLawsAndTaggedPacketsPartII, recommended ids 1.2–1.3 (its G1) |
| PL-IV §§1, 2, 3(a), 10(a)–(f), 11 | PressureLawsAndTaggedPacketsPartIV, recommended ids 1.1, 2.2, 2.3(a), 5.10, 5.11 (its G1) |
| ATPF §1 (width `w`) | ArithmeticTensorProductFormula 1.1 |
| ATPF §1(a) (`w({0, m}) = ‖m‖`) | ArithmeticTensorProductFormula 1.3(a) |
| ATPF-X §5 (sites, core, apartments) | ArithmeticTensorProductFormulaPartX filed §5; see below |
| Part I §n | ActivationOfProjectedProducts, by the ids its design adopts |

Notes on the table.
- *Sites.* `here(p)` and `core(r)` are already PressureLawsAndTaggedPackets 1.1 objects:
  `core(r) = site_F(r, 0)` for every frame, since an apartment sends 0 to 0. The design may cite
  1.1 for them. ATPF-X §5 is then reached only through PressureLawsAndTaggedPacketsPartII's
  `Mix_t`.
- *The width limit.* PL-IV §10(e) is T1 only given PressureLawsAndTaggedPacketsPartIV's addition
  A2 to LowRankRandomizedAndTensorApproximation §3.1. §3(a) here inherits that.

**G3. Laws of labs, reels and stations: cited, not owned.** The routes of §§1(a)–(b), 2(c), 3(d),
6(b)–(c), 7(a)–(b) and 16(c) are T2. Each step names a law of a lab, a reel or a station by its
file:
- `DeskTheory/` Lab, Meter, Clock, Roll, Push, Run, Flight, ReelIso, ReelProduct, Pi, Chase,
  Family, Capital, Kit, Symmetry, Crown and Ray;
- `EllipticRank/LEX/Rename.lean`.

They are laws of PressureLawsAndTaggedPacketsPartIV §2's objects. ActivationOfProjectedProducts
Part I §§2(a), 3 rests on the same files. So:
- *If PressureLawsAndTaggedPacketsPartIV's accepted design states them* (its G4 already makes
  §2 exact definitions), cite those ids.
- *Otherwise* keep them as named steps of T2 routes, with path and declaration. Do not state them
  as targets of this part. Record in the report that a "calculus of reels" clause in
  PressureLawsAndTaggedPacketsPartIV §2 would serve Parts I–II of this family and
  SimultaneousArithmeticRealization alike.

The lab laws (base, prod, pull, mono, free, convex, anchor, exact, shallow, diff) are fields of
the structure of labs (`DeskTheory/Lab.lean`). They are therefore part of PL-IV §2's definition,
not theorems.

**G4. Fresh sector stations at full generality (§6(c)).** §6(c) needs three facts on the fresh
sector station for **all** costs, with no kit, no estate and no WAPI:
- the record of the identity at the site of each normal has cold price 0;
- `e = weight(normals K)·log#A`, hence `= mass(K)·log#A` by PL-IV §10(f);
- the height is 0.

The library proves them so (`DeskTheory/Crown.lean`, `DeskTheory/Flight.lean`,
`DeskTheory/Ray.lean`). PressureLawsAndTaggedPacketsPartIV §11 states the desk form, under WAPI
for a kit with an estate (and §11′ without WAPI). Its §3(c) route passes through the same crown
facts. So:
- The general statement belongs in PressureLawsAndTaggedPacketsPartIV §11, which owns the
  station. The design asks for it there, through the worker's report to that design (#42520,
  still available), and cites it.
- If that design declines, §6(c) states the three facts as its own T2 clause, with the desk form
  of PL-IV §11 named as its special case. Do not state them twice.

**G5. The two additions to ConvexAnalysisAndDuality, in general form, with one owner each.**

*A1, elimination.* Let A be a real vector space, B a finite-dimensional one, and `F_1, …, F_n`
linear forms on A × B. Then `{x : ∃ y, (x, y) ∈ {F_i ≤ 0 for all i}}` is cut out by finitely many
forms `G_j(·, 0)`. Each `G_j` is a nonnegative combination of the `F_i` vanishing on {0} × B, and
is continuous when the `F_i` are.
- Corollaries: in finite dimension, images under linear maps and sums of polyhedral cones are
  polyhedral cones.
- Route: eliminate one coordinate of B at a time; the step for one coordinate is the filed §10(a)
  route.
- *Owner.* A1 owns the elimination. §10(a) **cites** A1 and does not prove it again: the
  normed-space form for continuous forms, and the sweep `{x : ∃ t, x + t·a ∈ s}`, are A1 with
  B = ℝ.
- *Known.* The finite-dimensional corollaries are also composable from Tau Ceti
  `PointedCone.fg_iff_dualFG` with Mathlib `Submodule.FG.map`; the README says so. The new
  content of A1 is a factor A of any dimension.
- *Compared.* TensorProductCombinatorics §1.3 (the rational finite adapter) and ScatteringDiagrams
  §1.1 (Minkowski–Weyl).

*A2, cuts of a convex body by hyperplanes.* As filed, for a closed convex `P` with nonempty
interior in a finite-dimensional space and non-constant affine `g_1, …, g_m`.
- Interiors of the pieces `P_ε` are given by strict inequalities inside the interior of P.
- Distinct pieces have disjoint interiors.
- The pieces with interior cover P.
- Each piece lies on one side of every hyperplane, and the pieces are polyhedra when P is.
- *Known.* The case P = V is Tau Ceti's sign cells (`TauCeti.Convex.signCell`,
  `iUnion_signCell`, `isOpen_signCell`, `closure_signCell`, `signCell_disjoint`). The README
  routes A2 through them plus Mathlib
  `Convex.closure_interior_eq_closure_of_nonempty_interior`.
- *Compared.* TuttePolynomialAndArrangements 3.1 (regions of an arrangement). Part V of this
  family applies A2 (its §7).

*Placement and citation.* Both are general statements for a main roadmap, so they are gap units.
- Place them as new sections at the end of ConvexAnalysisAndDuality Layer 1, after 1.4. The
  filing says "§1.3", but neither is Minkowski–Weyl.
- On *Needs:* lines, cite them in the layer form ("ConvexAnalysisAndDuality Layer 1, the section
  this roadmap adds on Fourier–Motzkin elimination"), exact ids elsewhere.
- When `f∘dir` is not constant, §11(a)'s trichotomy is A2 with m = 1, `g_1 = f∘dir` and P = K.
  The README says so; §11(a)'s own route stays, since it is complete from Mathlib.

**G6. The sandwich in its natural generality.** §10(c)–(d) are stated for sectors and faces on
Mom. The route uses only three things:
- A1;
- polyhedrality of the cones;
- a linear form (here `p_∗`) positive on the nonzero points of cone X and cone Y.

The design may state (c) for polyhedral cones X, Y, Z of a finite-dimensional real space with such
a form, keeping the sector form as its case. Tau Ceti's affine Farkas lemma
(`Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq`) is a second route in coordinates,
named under Known.

**G7. Choices in the library's definitions.** `Suggested.lean` may contain no `.choose` and no
sorry'd data, and the README must state what the choices are. The library makes three:
- `origin(x)` uses a choice of a sector on which x is typed;
- the split pad uses a chosen first name (Part I §1(d));
- `slice` picks an inhabitant of a three-case type.

So:
- define `trim(t, K, x)` for an explicit sector K;
- state `proj_J(x)` for any sector K on which x is typed, as `trim(faces J, K, x)`;
- make independence of K up to `≡` a clause of §12(d), already in the filed text ("if x is typed
  on K, proj_J(x) … agrees with" the path trimmed from K).

The ordered list of faces of J is a parameter of J. It is the library's `k.faces.toList`, so the
order is also a choice: the projection is independent of it up to `≡`, by the same clause. State
that.

**G8. Generality of the alphabets.**
- §§11–13 hold for ℤ/m, any m ≥ 1, and the design keeps that.
- §16(d)–(e) (beams and outputs) use ℤ/2^k and ℤ/2 only through the types. The routes cited
  (§§12(d), 13(b)) hold for any ℤ/m and any map of the multiplier alphabet into ℤ/m. The design
  states them at that generality where no step needs `m = 2^k`.
- §15 stays at the prime 2 exactly as filed (ℤ/2^k inputs, ℤ/2 multipliers, `b ≤ 1/2`, factors
  `1 − (b − a)·2k` and `2k + 1/a`): Parts III–V prove exactly this. The manuscript's
  Proposition 8.43 is stated for any prime, with `b < 1` and other constants; it is a comparison
  in §17(9), not a target. No general-prime predicate is invented here.

**G9. Homonyms, said once in the README.**
- *Projection.* The angular projection `proj_J` is not the Witt projection `proj_(G,U)` of
  PressureLawsAndTaggedPackets 1.9 (Vanish).
- *Studio.* A studio here is not the "Studio" of PressureLawsAndTaggedPacketsPartXII (its triage
  says so).
- *Booth.* A booth is not the booth of the hall of InterpolationAtRetainedPlacesPartIII.
- *Blocks, Ready, certificates.* The blocks of a certificate (§14(c)) are not the blocks of a job
  of Part IV §5, and Ready (§15(b)) is not Part IV §14's Ready of a coast; Part IV says both.
  Certificates here are not the balance certificates of ArithmeticTensorProductFormulaPartIV.
- *Pivot.* The pivot (§5) is not the pivot steps of Part III's hydro engine.
- *Rig.* The rig of a context is not a rig of SamplingFromExpandingNets or of Part IV.

**G10. Locators.**
- OAI26TSF is cited by printed number and page, never by lines of `build/main.tex`, which the
  filing uses throughout. The pages are printed page numbers, checked against the running heads:
  - §8.3 begins on p. 184; 8.3.1 p. 185; 8.3.2 p. 187; 8.3.3 p. 189;
  - Definition 8.24 p. 186; Definition 8.25 p. 187; Definitions 8.26–8.28 p. 189;
  - the triple crossing lemma pp. 190–191;
  - 8.3.4 p. 191; 8.3.5 p. 192;
  - Definitions 8.41–8.42 and Proposition 8.43 p. 203;
  - Definition 8.61 and Assumption 8.62 p. 222;
  - §14.2 and Theorem 14.1 p. 387.
- OAI26lib is cited by path and declaration. Line numbers go in reports only.
- Library identifiers are written in plain type, never as Lean names of this roadmap.

## Final targets

Notation and status words are as filed:
- T1: complete route;
- T2: exact statement, with the library's steps in order.

Paths are under `lean/OAI/NumberTheory/EllipticRank` (OAI26lib at commit 25d68c0). Each item
restates every clause of the filed section in the design's own words, with the corrections above.
The summaries below fix hypotheses and objects; they are not full clause lists.

### Layer 1: booth prices, sector types, copying and the pivot

- **§1 Booths, solo prices and offers.**
  - *Setting.* C costs over (S, K), K any number field; a station x on α; a mode v (cold or a
    finite place); a lab of C at v's flavour; a test t at v's ports.
  - *Definitions.* `q_b(u)` is the horizon limit of the lab's cost at height 0 of the reel's shot
    plus the pull-backs of u and of t's manifest, with t's tape, less the charge. Further:
    `tap(f, p) = record(here(p), f)`, `solo_x(f, p) = price_cold(tap(f, p))`, `Offer_b(u; w; c)`
    and `Knows_b(u; f, p)`.
  - *Clauses.*
    - (a): the limit exists; monotone, free on held records, convex under `Mix_t`; the cold
      bound; the probe-free and cold cases; the identity with the lab's price of the reel. T2.
    - (b): `price_cold(0) = 0`, `solo ≥ 0`, homogeneity, and the push and booth inequalities
      with `solo_x(f, r)`. Reel laws T2; the booth inequality T1.
    - (c): the offer calculus, as filed. T1.
  - Library: `ANG/Raw/Price.lean` (Booth, q, plain, tendsto, cold_bound, mono, free, convex,
    pay_vertical), `ANG/Raw/Solo.lean`, `ANG/Raw/Offer.lean`.
- **§2 Sector types on stations.**
  - `Type_x(K, f)`: `solo_x(f, p) = 0` for every face p with `p ≤ 0` on K.
  - (a) transport of offers along `q ≤ p` on K; knowledge at faces ≤ 0; the cold-booth
    characterisation. T1.
  - (b) closure under monotonicity in K, functions, sums and finite tuples. T1.
  - (c) invariance under isomorphisms of reels, products and finite products, renamings of
    contexts, and desks of a rig. T2 (G3).
  - Library: `ANG/Raw/Type.lean` (Hue, Offer.move, Hue.make, by_pi), `ANG/Raw/Product.lean`.
- **§3 Copying and capacity (T1; H = ent_c on a rig T2).**
  - (a) Let `solo = 0` at every face of K, `U ⊆ V` finite sets of faces with U nonempty, p ∈ V,
    and f known at U over u in the cold booth. Then the cold booth offers `tap(f, p)` at
    `(∫_K (h_V − h_U)(dir s) dω(s))·rangeLog f`.
  - (b) `solo_x(f, p) ≤ rise_K(p)·rangeLog f`.
  - (c) `Type_x(K, f)` iff `solo = 0` at the faces of K.
  - (d) `H_x(f) = solo_x(f, e_∗)` and `rise_K(e_∗) = mass(K)`, so `Type_x(K, f)` gives
    `H_x(f) ≤ mass(K)·rangeLog f`. On a rig, `H = ent_c`.
  - Library: `ANG/Raw/Copy.lean` (offer_copy, Offer.close, offer_sharp, rise, solo_le_rise,
    Hue.of_faces, vert_solo, Hue.capacity).
- **§4 Bounds on the rise (T1).**
  - (a) `0 ≤ rise_K(f) ≤ 2‖f̂‖`.
  - (b) If `f ≤ 0` on K then `‖f̂‖·rise_K(f + g) ≤ 2‖ĝ‖²` for every face g.
  - Check as filed. I re-derived both: the pointwise inequality
    `max(A + B, 0) ≤ |A + B| + |A − B| + 2A` for A ≤ 0 holds in both sign cases, and
    `√(2π)∫|⟨m, z⟩| dγ = 2‖m‖`.
  - Library: `ANG/Raw/Rise.lean` (rise_le, rise_quadratic).
- **§5 The pivot (T1).**
  - (a) convexity of offers in the point.
  - (b) offers at an infimum price.
  - (c) Let f, g into an abelian group have types K and L, and r ≠ 0 a face with `r ≤ 0` on K
    and `r ≥ 0` on L. If `f + g` is known at p over u, so is f.
  - Library: `ANG/Raw/Pivot.lean` (Offer.mix, discount, small, tilted, pivot).

### Layer 2: studios, typed signals and sound free deductions

- **§6 Studios and typed signals.**
  - *Definitions.*
    - A studio E on ι: a number field, a scene, costs, a kit, a chart a on ι, and D, Z > 0.
    - Kinds (m, L, R).
    - `E.lex`, the environment of Part I §1(a), with ℤ/m alphabets, pad station the product of
      the fresh sector stations on L and R, and residual `x − p₁ − p₂`.
    - `gallery(c)`.
    - `Typed(K, f)`: supported on all roots, and of type K on `gallery(c)` in all large sound
      charts.
  - (b) closure properties, spots, seats and permutations of roots. T1, with T2 isomorphisms of
    reels.
  - (c) fresh and pad stations: types, `e`, height 0, and `mass(K) ≤ mass(L) + mass(R)` for a
    split. T2 for the station facts (G4).
  - Library: `ANG/Studio.lean` (Studio, Kind, lex, gallery, Typed), `ANG/Typed.lean`,
    `ANG/Pads.lean`, `ANG/Perm.lean`.
- **§7 Vertical comparison and enabled splits.**
  - (a) taps on the vertical axis. The clause `d ≤ 0` is T2.
  - (b) the comparison of `Q_c` with and without X, when every booth on the rig knows X's reads
    from Y's. T2.
  - (c) If `x : Ω_E → ℤ/m` is typed on K and (L, R) splits K, the kind (m, L, R) is enabled at x.
    T1: all four clauses of legality, recovery by the pivot.
  - Library: `ANG/Vertical.lean` (vertical), `ANG/Enable.lean` (recover, Split.enabled).
- **§8 Realms, transparency and agreement (definitions; T1).**
  - Realms with the rules ground, move, down, read, pivot and declaration.
  - Held signals, transparency, and `≡` as an equivalence compatible with sums, finite sums and
    additive maps.
  - Library: `ANG/Realm.lean`.
- **§9 Soundness of free deductions (T2).** For a trace τ of `E.lex` and exact tests X, Y: if
  every realm that has Y has X, then X may be appended to Y at fee 0 in τ. Library:
  `ANG/May.lean` (Sound.Holds, realm, has, compare, may).

### Layer 3: polyhedral cones and the angular projection

- **§10 Polyhedral cones, hulls and the sandwich (T1).**
  - (a) In a real normed space: half-spaces, intersections and continuous preimages; the sweep
    along a vector; projection along a finite-dimensional factor (from A1, G5). The cone of a
    sector is polyhedral.
  - (b) The hull of two sectors: a sector, the least one containing both; its cone is the sum of
    the cones; interior points are sums of interior points; sides are kept.
  - (c) *Sandwich.* For sectors X, Y, Z and faces a, b, c with `c(p + q) ≤ a(p) + b(q)` on the
    admissible pairs at vertical 1, some face f lies below a on X, below b on Y and above c on Z.
  - (d) The disjoint case of (c).
  - Additions A1 and A2 (G5).
  - Library: `ANG/Polyhedron.lean` (PolyCone, sweep, proj, sector), `ANG/Hull.lean` (hull,
    hull_interior), `ANG/Balance.lean` (balance, across).
- **§11 Splits, slices and splices (T1).**
  - (a) For a sector K and a face f, exactly one holds: K ⊆ side(f); f ≠ 0 and K ⊆ side(−f); or
    a split exists.
  - (b) For x into ℤ/m typed on K and a split (L, R): the split pad, `L(x)` typed on L, `R(x)` on
    R, and `x ≡ L(x) + R(x)`.
  - (c) A typed signal held at every vertical profile is held at every profile.
  - Library: `ANG/Slice.lean` (Split, Slice, slice), `ANG/Splice.lean` (cases, holds_residual,
    Typed.everywhere, Split.agree).
- **§12 Pieces, paths and the angular projection (T1).**
  - (a) Half, pieces and paths, with their closure laws.
  - (b) Colorful signals.
  - (c) `trim` and `proj_J` (G7).
  - (d) For colorful x, y into ℤ/m:
    - a path along J's faces leads from x to `proj_J(x)`, which is typed on J and held wherever
      x is;
    - additivity up to `≡`, and compatibility with additive maps `ℤ/m → ℤ/n`;
    - `proj_J(x) ≡ x` for x typed on J;
    - transparency when K and J have disjoint interiors.
  - Library: `ANG/Path.lean`, `ANG/Projection.lean` (Colorful, trim, origin, proj),
    `ANG/Algebra.lean`.
- **§13 Refinement, products and partitions (T1).**
  - (a) Refinement along facing sectors.
  - (b) Products: holding `proj_J(x·y)` at Q, from the sandwich; transparency when the other
    factor's sector misses J, or when no interior pair sums into the interior of J.
  - (c) Partitions by apart families: `x ≡ Σ proj_(R_i)(x)`; nesting; the pair and **triple
    crossing** forms.
  - (d) Commutation with permutations of roots.
  - Library: `ANG/Refine.lean` (Facing, Typed.refine), `ANG/Product.lean`, `ANG/Crossing.lean`
    (Apart, proj_cover, proj_nested, resolution, product_cover, triple_cover), `ANG/Perm.lean`,
    `ANG/Core.lean`.

### Layer 4: activation problems, certificates and the activation inequality

- **§14 Activation problems and certificates.**
  - Definitions (a)–(d), as filed:
    - problems and ranges;
    - scalar certificates and their validity at M;
    - matrix certificates (grouping, specification, blocks, boxes, the injectivity clause);
    - claims, chunks, wet rates and fleets.
  - (e) Knots `knot_i = (i + 1/2)w/n − w/2` and tangents `2cz − c²`: bound, cover, separation,
    uniqueness, and the unique maximiser. T1. I re-derived them, including the vacuous cases
    w ≤ 0.
  - Library: `Apex/ACT/Cert.lean` (Problem, Range, Spec, Block, Cert, Activates),
    `Apex/ACT/Hop.lean`, `Apex/Shape.lean` (Wet), `Apex/ACT/Knot.lean`.
- **§15 The activation inequality (definitions).**
  - (a) `slot`, `output`, `xCap`, `yCap`.
  - (b) `Ready(A, k, a, b, M, c)`.
  - (c) *E satisfies the activation inequality* if, for all A, k, a, b, M, c, finite R and I, a
    trace τ of `E.lex`, a foot G of τ, and f, g live at G with inputs typed on `s_X` and
    multipliers on `s_Y`, Ready and `#I·k ≤ M` give
    `(1 − (b − a)·2k)·#R·#I·k·c·D/Z ≤ H_τ(G, output(f, g)) + (2k + 1/a)·(xCap + yCap − H_τ(G, (f, g)))`.
  - Check as filed (no edges): it needs §16(a), (c) and Part I §11(c).
  - Library: `Apex/Spirit.lean` (Problem.slot, Drum.output, Drum.xCap, Drum.yCap, Drum.Ready,
    Drum.val, Spirit). I read the file: the predicate is exactly the filed one.
  - The proof is Part V §14(d) under WAPI, for studios with a bank at an embedding into ℂ_2.
    This part states that in its Scope only, as a forward pointer, never on a *Needs:* line.
- **§16 From typed inputs to fresh pads and projected outputs (T1; product laws of (c) T2).**
  - (a) Cheap signals, and the bound `H_τ ≤ κ`.
  - (b) Agreement and appending.
  - (c) Open stations; input and multiplier pads open at xCap and yCap; cheapness of typed
    inputs.
  - (d) Beams `proj_J(x·ȳ)`.
  - (e) Outputs: typed, additive, live, held at c under the range, and appendable for free or for
    the fee `δ·xCap`.
  - Library: `Gate/Drum/Copy.lean` (Cheap, H, pi, typed), `Gate/Drum/Form.lean` (agreed_at,
    proj_live), `Gate/Drum/Space.lean` (OpenAir, xPad, fuel, xPad_open, fuel_open, XTyped, cheap,
    xPad_typed), `Gate/Drum/Beam.lean`, `Gate/Drum/Path.lean` (slot_paths, output_typed,
    output_add, output_live, output_held, output_may, output_may_fee).
- **§17 Comparison with the manuscript** (no target). One line per item, as filed, with printed
  pages (G10).

## Suppliers

In the order of supply; this part must come after all of them.

- **ConvexAnalysisAndDuality** (main): additions A1 and A2 at the end of Layer 1 (G5); 1.4 and 2.4
  compared only.
- **TensorProductCombinatorics** 1.3 and **ScatteringDiagrams** 1.1 (main): compared only.
- **LowRankRandomizedAndTensorApproximation** 3.1 (main): only through PressureLawsAndTaggedPacketsPartIV's
  addition A2 (the width limit of PL-IV §10(e)).
- **PressureLawsAndTaggedPackets** (Part I; pull request #7656; merge order 61): 1.1, 1.6–1.9,
  2.1 (named only), Conventions.
- **ArithmeticTensorProductFormula** (#7719; order 522): 1.1, 1.3(a).
- **PressureLawsAndTaggedPacketsPartII** (design #42128, submitted; **not in the order**, R1):
  filed §§2–3.
- **PressureLawsAndTaggedPacketsPartIV** (design #42520, available; **not in the order**, R1):
  filed §§1, 2, 3(a), 10, 11.
- **ArithmeticTensorProductFormulaPartX** (design #42130, available; **not in the order**, R1):
  filed §5, possibly only through PL-II (G2).
- **ActivationOfProjectedProducts** (Part I; target #41530, claimed; **not in the order**, R1):
  filed §§1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12.
- **Mathlib and Tau Ceti:** the names under Scope; Tau Ceti `PointedCone.fg_iff_dualFG`, the sign
  cells (`TauCeti.Convex.signCell` and its lemmas) and the affine Farkas lemma, as Known lines.

No supplier cites this part, so there is no cycle. PressureLawsAndTaggedPacketsPartIV names the ANG
calculus only to exclude it. The forward pointer to Part V §14(d) is Scope prose only.

## Consumers

- **This family.**
  - Part III (#41537): §14(d).
  - Part IV (#41538): §§14(a), (c), (d), (e), 15(b), (c).
  - Part V (#41539): Layers 1–4 throughout, and addition A2 (its §7).
  - Part I mentions §15(c) in its Scope.
- **SimultaneousArithmeticRealization I–V** (#41546, #41548–#41551):
  - §§1–2, 6, 14, 15 (I);
  - §15 (II, V);
  - §§1–16 (III), whose "house" takes §15 as a hypothesis;
  - §§1, 6 (IV).
- **ObstructionToMixing I–III** (#41706–#41708): §14, §14(e), §15(b).
- **InterpolationAtRetainedPlaces III–V** (#41810–#41812): §§2–3, 3(d).
- **Through the activation inequality:** the collection's assemblies for RankAndOrderOfVanishing,
  ZerosOfEllipticLFunctions and TateShafarevichFiniteness (the filing's "Why it matters"). Those
  roadmaps cite this family only through the parts above.
- **Through A1 and A2:** any roadmap eliminating variables from real linear inequalities or
  cutting a convex body by hyperplanes.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, `paper.pdf` of its folder.
  - Licence: Apache-2.0; licence class author-page; certified in `sources.toml`. The key is the one
    other board packages use for this work.
  - Machine-written and not refereed. Printed pages equal page positions.
  - Locators, checked in the PDF text: as in G10.
- **OAI26lib.** The formal library in the same repository at 25d68c0.
  - Licence: Apache-2.0; author-page; certified, keyed by `EllipticRank/Apex/Spirit.lean`.
  - Read through the sources service at the same commit: `ANG/Projection.lean`,
    `ANG/Raw/Pivot.lean`, `ANG/Raw/Type.lean`, `ANG/Raw/Copy.lean`, `ANG/Studio.lean`,
    `ANG/Realm.lean`, `ANG/May.lean`, `ANG/Slice.lean`, `ANG/Polyhedron.lean`, `ANG/Balance.lean`,
    `Apex/ACT/Cert.lean`, `Apex/ACT/Knot.lean`.
  - The declarations I checked are where the filing puts them:
    - Studio, Kind, lex, gallery, Typed;
    - Colorful, trim, origin, proj;
    - PolyCone and sweep;
    - Problem, Range, Spec, Block, Cert;
    - knot, tangent and its lemmas;
    - the whole of Spirit.lean.
  - The design reads the other files that the routes name in the same way.
- **The tree.** The roadmaps under Suppliers, read on main or at the heads named. No book or paper
  is needed: the standard facts are Mathlib, Tau Ceti or those roadmaps' sections.
- **No references request was filed;** every text was readable.

## Risks

- **R1. Sequencing.** Four suppliers are neither in the merge order nor in a pull request:
  - ActivationOfProjectedProducts Part I, a claimed target with no triage yet;
  - PressureLawsAndTaggedPacketsPartII, a submitted design;
  - PressureLawsAndTaggedPacketsPartIV, an available design;
  - ArithmeticTensorProductFormulaPartX, an available design. Its §§6(b) and 12 rest on ATPF IX,
    though its §§1–5, all that is needed here, do not. PressureLawsAndTaggedPacketsPartII waits
    on it (its R1), so the wait may be long unless a maintainer has its Layers 1–2 designed first.

  The section gate refuses citations of such roadmaps. So this design waits until they are
  accepted and in the order, then maps every filed citation to their README ids (G2). Re-planning
  their objects here would duplicate ownership, so it is not an option.
- **R2. Part I's ids are unknown.** This part cites Part I by filed section and clause throughout
  (§§1(a), (c), (d), (i), 2(a)–(c), (iii), 4(h), 5, 6(b), (i), 7, 8 (Definitions, (c), (f)), 9,
  11(c), 12(a)–(c)). Part I's triage and design must keep those numbers recoverable, as G1 does
  here. The report says so for Part I's triage.
- **R3. Ownership requests to designs still open.** G3 (reel laws) and G4 (fresh stations in
  general form) ask PressureLawsAndTaggedPacketsPartIV's design for statements. If it declines,
  the fallbacks of G3–G4 apply. Neither request is a merge.
- **R4. Two packages adding to ConvexAnalysisAndDuality Layer 1.** A1 and A2 here, and
  SimultaneousFeasibilityOfPrices I's addition to 1.4 (separation from the open negative
  orthant). Ids of sections "added at the end of Layer 1" can collide. The design uses the layer
  form on *Needs:* lines and checks the next free id when the units are written.
- **R5. The acceptance test.**
  - Most carriers come from suppliers that are not yet roadmaps: reels, labs, kits, configurations
    and costs, and Part I's environments and traces. PressureLawsAndTaggedPackets declares such
    carriers "not statable at the pins", and the same holds here for §§1–3, 5–9, 11(b)–(c), 12,
    13, 15, 16.
  - Priority for `Suggested.lean`:
    1. A1 and A2, and §10(a)–(d) for polyhedral cones in a normed space; Mathlib only.
    2. §14(e), the knots and tangents; reals only.
    3. §4, with the angular measure, Riesz vectors and `rise` defined locally.
    4. §11(a), with sectors defined locally.
    5. §14(a)–(d) as local definitions, with §15(c) if Part I's traces and feet can be written
       locally at reasonable size.
  - No sorry'd data, no `set_option`, and no `.choose` in a definition (G7).
- **R6. Unrefereed source; T2 statuses.** Everything rests on a machine-written, unrefereed
  manuscript and library, and nothing was built. §§1(a), 2(c), 6(c), 7(a)–(b), 9 and 16(c) are T2
  over the DeskTheory files; the rest are complete routes.
- **R7. Open suppliers may move.** PressureLawsAndTaggedPackets (#7656) and
  ArithmeticTensorProductFormula (#7719) are open pull requests. The design re-checks every cited
  id against their heads.
