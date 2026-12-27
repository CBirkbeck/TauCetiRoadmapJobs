Verdict: part-ii
Name: PointInsertionForFlagsPartVI
Base: PointInsertionForFlags
Owner: none

# Point insertion for flags, Part VI: minima of maxima of convex costs over stocked families; ratios of functions drawn from two systems of spaces on torsion grids, with interpolation of theta sections; divisors, covering and prices over number fields and internal station fields

This is board issue #46660. The filed text (`packages/PointInsertionForFlagsPartVI/filed.md`) is the
specification, and the design reads all of it. This brief gives the verdict and binds the design to
the corrections and conventions C1–C10 below and to the general targets G1–G3. The report
(`reports/TARGET-PointInsertionForFlagsPartVI.md`) records the searches and the checks.

What triage checked:
- Every filed route of §§1–9, clause by clause, against the cited clauses of the suppliers at their
  current designs, briefs or pull-request heads (C2). Each route goes through, and no filed statement
  is false as written.
- Every `file:line` locator of the ten restated library files, of the eighteen files located for the
  routes and of the seven files located for the uses. Each names the declaration the filing says.
- None of those files contains `sorry`, `admit`, `axiom` or `native_decide`.
- The Mathlib and Tau Ceti declarations the filing names exist at the pins.
- Six citations point to the wrong place or say more than the supplier does (C3). Several *Needs*
  lines omit definitions their statements use (C4). Two of the filed statements carry a hypothesis
  that a supplier already discharges, and three are special cases of statements of the same proof
  (G1–G3).

## Scope

The roadmap PointInsertionForFlags is filed as six parts, and each part is its own board target:

| Part | Roadmap | Board | Relation to this part |
| --- | --- | --- | --- |
| I | PointInsertionForFlags | design #47886 (blocked); brief `packages/PointInsertionForFlags/target.md` | the Base; no clause of it is used here |
| II | PointInsertionForFlagsPartII | design #47887 (blocked) | none |
| III | PointInsertionForFlagsPartIII | design #47930 (blocked) | none |
| IV | PointInsertionForFlagsPartIV | design #47946 (blocked) | none |
| V | PointInsertionForFlagsPartV | #46406, triage submitted (board PR #47980) | none |
| VI | this roadmap | #46660 | — |
| later | stations, the action of functions on torsion grids on flags, and the two height inequalities | not filed | consumers (closing section, "Uses") |

**Why `part-ii`.** The six targets share one Scope paragraph, and this one is its sixth part, the
opening of the roadmap's material on adelic divisors.
- It continues the roadmap PointInsertionForFlags in its own direction: the later parts that prove
  the two inequalities on heights of flags with a point inserted apply its minima, ratios, prices and
  divisors (filed §10, "Uses").
- It starts where Parts I–V stop. None of them has convexity along an operation, stable families, a
  boxed minimum, ratios drawn from two systems of spaces, coloured ratios, a price bound for the
  matrix of a spectrum, divisors of an internal field, or the Bézout identity with two costs.
- It uses no clause of Parts I–V, and they use none of it. So the Base is a matter of naming and of
  the family's order, not a supply edge: no *Needs* line here names Parts I–V (C4).
- The family's precedent takes Part I as the Base of every later part. Parts II–V were triaged that
  way, and Part I's brief asks it of Parts II–VI. SimultaneousTranslatedFlags did the same for its
  parts that state no flag.

**Not a merge.** I compared the target with every open target and design on the board, by object and
by the library files each restates (the report lists the 43 targets read in full). None plans the
same theory.
- *SimultaneousTranslatedFlags* I–VI own spaces on a set, containment up to a factor, cells, spans,
  pencils, readings, tests on a job, the shifted ζ-value, "read with denominators and numerators",
  weil and adelic(k). This part builds ratios drawn from two systems of spaces, coloured ratios and
  their two spans on top of them, and restates none of them. STF IV, V and VI restate none of the
  files restated here (report). STF III (#46405, brief on board main) clears the matrices of a spectrum. Its brief
  names this part a neighbour, and its new clause 1.3(e) (its G1) is the general lemma that this
  part's price bound 3.7(a) instantiates. That is a citation, not an overlap.
- *EllipticCurveEnvironmentsPartVIII* (#46817), *EllipticCurveEnvironmentsPartIX* (#46987) and
  *LiftedTorsionGridInterpolationPartIII* (#46830) cite this part by section: they are consumers.
- *HyperfiniteLengthCategoriesPartV* owns rewards, penalties, stocked families and minima of
  penalty-like payoffs over them (3.13(c)). *HyperfiniteLengthCategoriesPartII* 3.8(f) and
  *HyperfiniteLengthCategoriesPartVI* 1.3(c) give legal minima over testable and covered domains.
  *RestrictionToSynchronizedIntervals* (#9486) owns losses, box stock and the proximal point of a
  loss (2.4–2.6). *MinimalCostLifts* (board brief) owns envelopes, the minimum of a loss plus a
  squared distance. This part's §§1–3 build the crossing lemma, the minimum of the maximum of two
  convex functions, stable families and their join, and the boxed minimum of a maximum, on top of
  those. They are new objects.
- *LocalDifferentsThroughEmbeddings* (#9539) owns divisors, covering, bills, the adelic cost, the
  class of place data and its proof, and the small element (3.7, 3.8). This part transfers the
  divisors to internal station fields and adds the splitting and the Bézout identity with two costs.
  RestrictionSpacesOfStations (#9131) owns rowHt, clearing and rowPrice (1.1, 1.2) and internal
  station fields (1.5). Neither has a divisor of an internal field, a pair (a, 1 − a) of prescribed
  costs or a Bézout identity with cost bounds.
- *SmoothedRampStates* V–VI (energy minimisers on binary trees), *PresentationsOfRampStates* (losses
  of sets of automorphisms) and *CalibrationOfShiftedHeightPartII* (its Assembly/Coupon file) share
  words only.

**Not a duplicate.** No roadmap on main or in an open roadmap pull request, no board package and
neither pinned library states:
- convexity along an arbitrary operation over R_G, the crossing lemma on the mesh, or the minimum of
  the maximum of two such functions from minimisers of their blends;
- bending, cost and stable families, or the join of a cost and a stable family;
- the boxed minimum of max(L − r, d(·, y)²);
- ratios drawn from two systems of spaces, the fibre-indicator cover c*F(C) ≤ span_φ(χ_x), the
  interpolation of theta sections at the lifts of max(d, 0) + 1 points for every integer d, or the
  separation of variables in R(d, z; x)·R(e, w; y);
- coloured ratios, the column cover, the atlas and the two spans;
- the bound deg A + adelicCost K + 2·log den on rowPrice of the matrix of a spectrum;
- divisors of an internal station field with degree, positive part and covering;
- the splitting into x and 1 − x with prescribed costs, or the Bézout identity with two costs.

`roadmaps grep` on main and every open head found no match for "boxed minim", "colou?red ratio",
"internal divisor", "interpolation of theta" or "price bound" in this sense. The other phrases
matched only unrelated uses (report, "Searches"). Mathlib has `ConvexOn.sup` and Sion's minimax
theorem, Tau Ceti `TauCeti.ConvexAlong` and `TauCeti.ArakelovDivisor`: comparisons, not owners
(C3, C4).

**What this part owns.** Nine filed mathematical sections, the closing account, and G1–G3. The three
filed groups do not depend on one another; inside each, the dependencies force the filed order
(1.2 uses 1.1, 1.3 uses 1.2; 2.6 uses 2.4; 3.9 uses 3.8). §7 uses only divisors, covering and
clearing, the objects of §§8–9, and nothing of §§4–6. The recommended layers, each named by its
mathematics:
- **Layer 1, minima of maxima of convex costs over stocked families** (1.1–1.3).
  - 1.1 (filed §1): convexity along an operation w; the crossing (a); the minimum of the maximum of
    two convex functions (b); **G1** as 1.1(c).
  - 1.2 (filed §2): legal minima, bending, costs, stable families, blends; (a)–(e); the join (f).
  - 1.3 (filed §3): the boxed points B_a(V) with the segment operation (a); **headline (b), the boxed
    minimum**.
- **Layer 2, ratios of functions drawn from two systems of spaces, on torsion grids** (2.4–2.6).
  - 2.4 (filed §4): drawn ratios and φ-spans; (a)–(d); fibre indicators (e); monomials (f).
  - 2.5 (filed §5): interpolation of theta sections (a); separation of variables (b), (c).
  - 2.6 (filed §6): Z(s), coloured ratios, col, dew, the atlas; (a)–(e); **headline (f), the two
    spans**; **G2** as 2.6(g).
- **Layer 3, divisors, covering and prices over number fields and internal station fields**
  (3.7–3.9).
  - 3.7 (filed §7): **headline (a), the price bound**; the uniform form (b).
  - 3.8 (filed §8): Div(k), deg, D⁺, prin, arch, covering, apart; (a)–(d); the small element (e),
    given the class; **G3** as 3.8(f).
  - 3.9 (filed §9): toll, "lies under a pair"; (a); two apart divisors (b) and **headline (c), the
    Bézout identity with two costs**, given the class; **G3** as 3.9(d)–(g).
- **Closing section (filed §10):** the manuscript's account and what applies this part. It sits
  outside the layers and has no status (C9).

The Summary keeps the filed order of headlines: 1.3(b), 2.6(f), 3.7(a), 3.9(c). If the design keeps
§7 with §§4–6 as the filing groups it, the ids are 2.7 and 3.8–3.9 instead; the minor ids, and so
every consumer citation, are the same either way.

**Boundaries.**
- *Imported by name and section, never restated:* the supplier sections of C2.
- *Not in this part, as filed:* every statement on flags or on their heights; the construction of
  stations; the action of functions on torsion grids on flags; the two height inequalities; the
  manuscript's approximation of a divisor of degree zero; uniqueness of the boxed minimum.
- *Located, not restated:* MW/Stage/Coach, MW/Stage/Ship, MW/Stage/CRT, MW/Rotor/Koszul and
  MW/Cabinet/{Quiet, Ratio, Table}, in the closing section only.

### Corrections and conventions (binding on the design)

- **C1, section ids.**
  - The minor id is the filed number, and every filed clause letter and definition number is kept:

    | filed | id | layer |
    | --- | --- | --- |
    | §1, Definition, (a), (b) | 1.1 | Layer 1, minima of maxima of convex costs over stocked families |
    | §2, Definitions (1)–(5), (a)–(f) | 1.2 | Layer 1 |
    | §3, (a), (b) | 1.3 | Layer 1 |
    | §4, Definitions (1), (2), (a)–(f) | 2.4 | Layer 2, ratios of functions drawn from two systems of spaces, on torsion grids |
    | §5, (a)–(c) | 2.5 | Layer 2 |
    | §6, Definitions (1)–(5), (a)–(f) | 2.6 | Layer 2 |
    | §7, (a), (b) | 3.7 | Layer 3, divisors, covering and prices over number fields and internal station fields |
    | §8, Definitions (1), (2), (a)–(e) | 3.8 | Layer 3 |
    | §9, Definitions (1), (2), (a)–(c) | 3.9 | Layer 3 |
    | §10 | closing section "Relation to the manuscript" | none |

  - The Conventions say once that filed §N(x) is clause (x) of the section with minor id N, and that
    "§N, Definition (k)" keeps its number.
  - Consumers cite filed numbers (Consumers): ECE VIII §5(c); ECE IX §4, Definitions (1), (2),
    (a)–(f), §6(a); LGI III §4, Definition (1), §6, Definitions (1), (2). These ids keep every one of
    them valid.
  - New clauses take the next free letter of their section: G1 is 1.1(c); G2 is 2.6(g); G3 is 3.8(f)
    and 3.9(d)–(g). No consumer cites these letters.
- **C2, the suppliers' ids.** The filing cites its suppliers by the family's short numbers. Write
  these ids, each read at the supplier's current design, brief or pull-request head (report,
  "Checks"):

  | Filed | Id at the supplier |
  | --- | --- |
  | HyperfiniteLengthCategories §§5, 6(a), (c), 8(a)–(c), 9(c), (d), 10(a), (b) | HyperfiniteLengthCategories 2.5, 3.6(a), (c), 3.8(a)–(c), 4.9(c), (d), 4.10(a), (b) |
  | HyperfiniteLengthCategoriesPartII §§1(a), 2, 6, 7(a)–(c), 9(b) | HyperfiniteLengthCategoriesPartII 1.1(a), 1.2, 2.6, 2.7(a)–(c), 3.9(b) |
  | HyperfiniteLengthCategoriesPartV §§5(c), 7(a), (b), 8(b), 10(e), 11(a), 12(b), 13(a)–(c) | HyperfiniteLengthCategoriesPartV 2.5(c), 2.7(a), (b), 2.8(b), 2.10(e), 3.11(a), 3.12(b), 3.13(a)–(c) |
  | HyperfiniteLengthCategoriesPartVI §§1, 2, 5(b), (e), 6(d) | HyperfiniteLengthCategoriesPartVI 1.1 (axiom (R)), 1.2, 2.5(b), (e), 2.6(d) |
  | RestrictionToSynchronizedIntervals §§1(c), 4, 5(b), 6(a), 10(c) | RestrictionToSynchronizedIntervals 1.1(c), 2.4, 2.5(b), 2.6(a), 3.10(c) (open PR #9486) |
  | SimultaneousTranslatedFlags §§1, 2(a)–(e), 3(a), 4(a), (d), (e), 5(a), 7(a), 9(a), 13(a)–(c) | SimultaneousTranslatedFlags 1.1, 1.2(a)–(e), 1.3(a), 1.4(a), (d), (e), 1.5(a), 1.7(a), 1.9(a), 2.13(a)–(c) (brief, C1 there) |
  | SimultaneousTranslatedFlagsPartIII §3(a), (c) | SimultaneousTranslatedFlagsPartIII 1.3(a), (c); its G1 is 1.3(e) (brief on board main) |
  | EllipticCurveEnvironments §§1, 1(c), 5, 6(b), 7(b), 13(c); "the lift P̃" | EllipticCurveEnvironments 1.1, 1.1(c), 2.5, 2.6(b), 2.7(b), 4.13(c); the lift is in its Conventions, "Points and the torus" (open PR #9292) |
  | EllipticCurveEnvironmentsPartII §4 opening and (d) | EllipticCurveEnvironmentsPartII 1.4 (the sampling map of its opening; (d) for comparison only) |
  | EllipticCurveEnvironmentsPartVII §4(a) | EllipticCurveEnvironmentsPartVII 4.4(a) (brief) |
  | LocalDifferentsThroughEmbeddings §§5(c), 7(a)–(e), 8(a), (b), (d) | LocalDifferentsThroughEmbeddings 3.5(c), 3.7(a)–(e), 3.8(a), (b), (d) (open PR #9539); and 3.7(f), 3.8(f), (g) per C3 |
  | RestrictionSpacesOfStations §§1(a), (b), 2(a), (b), 5(a) | RestrictionSpacesOfStations 1.1(a), (b), 1.2(a), (b), 1.5(a) (open PR #9131) |
  | MinimalCostLifts §2(a), (d) | MinimalCostLifts 2.2(a), (d) (brief, C1 there): comparison only |
  | CATZeroSpaces §3.4; ArakelovGeometryAndAbelianHeights §1.7; ArithmeticTensorPrices §§2.3, 2.5; GlobalFields §3.3 | the same ids, on main: comparisons only |

  - The board-only designs (HyperfiniteLengthCategories I, II, V, VI) number §N as L.N; their
    Conventions say so. The briefs of SimultaneousTranslatedFlags I and III, EllipticCurveEnvironmentsPartVII
    and MinimalCostLifts bind their designs to the ids above. If a design renumbers, follow it.
  - A supplier with no content pull request at packaging is cited in the form the package stage asks
    for (Risks, R1).
- **C3, citations that point to the wrong place.**
  - *The instance of the class.* The filing says the class of place data is proved "in the
    collection's Lean development (LocalDifferentsThroughEmbeddings §8 Remark)". At #9539 that is
    LocalDifferentsThroughEmbeddings 3.8(g), a T1 clause of the roadmap ("The class holds",
    `placeAPI`), not its Remark. Cite 3.8(g).
  - *The small element needs no class.* The route of 3.7(a) applies LocalDifferentsThroughEmbeddings
    §8(d) "with the proved instance of the class". 3.8(d) there is T1 without the class (its route is
    ArithmeticTensorPrices §2.3). Cite 3.8(d) alone. The same fact gives G3's 3.8(f).
  - *The Arakelov comparison.* "The Remark of LocalDifferentsThroughEmbeddings §7" is its 3.7(f)
    ("Arakelov divisors (argued here)"): the order-reversing bijection with classical degree
    −[K : ℚ]·deg.
  - *Statement 1 from ArithmeticTensorPrices.* "The Route and Remark of LocalDifferentsThroughEmbeddings
    §8" is the route of its 3.8(f) (ArithmeticTensorPrices §2.5 at a − arch(log 2), and §2.3 when the
    first output is 0) and item 1 of the route of 3.8(g). The two thresholds of the filed Comparison
    of 3.9 are those of that route.
  - *The comparison of 1.3.* "MinimalCostLifts §2(a), (d) and its addition to CATZeroSpaces §3.4" is
    wrong in its second half. MinimalCostLifts' addition is a new section at the end of CATZeroSpaces
    Layer 3, after RestrictionToSynchronizedIntervals' own addition there (MinimalCostLifts brief,
    C6); CATZeroSpaces §3.4 on main is barycentres in complete spaces, the case L = 0. Cite the
    addition by roadmap, layer and title ("Envelope of a penalised point, values in an ordered
    field"), never by number. Add RestrictionToSynchronizedIntervals 2.6(c) (the proximal point at
    unary weights, the minimiser of L + d(·, y)²/2 over box stock), an in-PR home of the same
    comparison.
  - *Internal Galois number fields.* RestrictionSpacesOfStations 1.5 calls them internal station
    fields (a station field is a Galois number field). Use that name, with the filed one once as a
    gloss. home(x) there is ★logHouse(x), the logarithmic house; the library's `home` is ★ of its
    `Square.house`, which is the logarithmic house too.
  - *Library name of a comparison.* The strong approximation of the Comparison of 3.9 is
    `TauCeti.GlobalNumberFields.exists_forall_algebraMap_mem_and_forall_norm_le_one`.
- **C4, *Needs* lines, and the direction of supply.**
  - A *Needs* line cites only earlier sections of this part; HyperfiniteLengthCategories I, II, V and
    VI; RestrictionToSynchronizedIntervals; SimultaneousTranslatedFlags I and III;
    EllipticCurveEnvironments I, II and VII; LocalDifferentsThroughEmbeddings;
    RestrictionSpacesOfStations; Mathlib and Tau Ceti.
  - *Never on a Needs line:* Parts I–V of this roadmap, its later parts, EllipticCurveEnvironmentsPartVIII,
    EllipticCurveEnvironmentsPartIX, LiftedTorsionGridInterpolationPartIII, ZerosOfEllipticLFunctions
    and RankAndOrderOfVanishing.
  - *Comparisons only, never Needs:* MinimalCostLifts 2.2 and its CATZeroSpaces addition;
    CATZeroSpaces §3.4; RestrictionToSynchronizedIntervals 2.5, 2.6(c); HyperfiniteLengthCategoriesPartII
    3.8(f) and HyperfiniteLengthCategoriesPartVI 1.3(c) (legal minima over testable and covered
    domains); EllipticCurveEnvironmentsPartII 1.4(d); LocalDifferentsThroughEmbeddings 3.7(f);
    ArakelovGeometryAndAbelianHeights §1.7; ArithmeticTensorPrices §§2.3, 2.5; GlobalFields §3.3;
    Mathlib `ConvexOn`, `ConvexOn.add`, `ConvexOn.sup`, `Sion.exists_isSaddlePointOn`; Tau Ceti
    `TauCeti.ConvexAlong`, `TauCeti.moreauYosida`, `TauCeti.moreauYosidaResolvent`,
    `TauCeti.ArakelovDivisor` with its `degree` and `principal`, and the strong approximation of C3;
    the manuscript.
  - *Corrections to the filed Needs lines* (definitions their statements use):
    - 1.2 adds HyperfiniteLengthCategoriesPartV 2.5(c) (rewards and penalties, in Definition (3)) and
      3.12(a) (rich families, in Definition (3)).
    - 2.5 adds the Conventions of EllipticCurveEnvironments (the lift P̃).
    - 2.6 adds SimultaneousTranslatedFlags 1.1, 1.2(c) (cells, in Definition (1)) and 1.3(a)
      (pencils and their labels, which tests are), and EllipticCurveEnvironments 1.1(b) (the grids
      G_n) and 2.5 (the periodic ζ and S(d, z)).
    - 3.7 adds LocalDifferentsThroughEmbeddings 3.5(c) (ht), 3.7(a) (divisors) and 3.8(a)
      (adelicCost), and drops "with the proved instance of the class" (C3).
    - 3.8 cites LocalDifferentsThroughEmbeddings 3.8(g) for the instance (C3).
    - 3.9 cites LocalDifferentsThroughEmbeddings 3.8(f), (g) in place of "its Route and Remark", and
      3.7(a)–(c), 3.8(a), (b).
  - Composites of legal maps are legal by the closure rules of HyperfiniteLengthCategories 4.11; the
    routes of 1.2(e) and 1.3(b) use them, so those *Needs* lines may name 4.11 beside 4.9(d).
  - No supplier names this part except as a consumer (the briefs of SimultaneousTranslatedFlags and
    EllipticCurveEnvironmentsPartVII), as a neighbour (SimultaneousTranslatedFlagsPartIII) or for a
    comparison (MinimalCostLifts). There is no cycle.
- **C5, standing hypotheses and the class of place data.**
  - Box stock (RestrictionToSynchronizedIntervals 2.6(a)) is a hypothesis of 1.3(b) only.
    RestrictionToSynchronizedIntervals 3.10(c) proves it for the views of a category with full stock
    at a scale g < G; say so where 1.3(b) is stated.
  - The class of place data (LocalDifferentsThroughEmbeddings 3.8(b)) is a hypothesis of 3.8(e),
    3.9(b) and 3.9(c), as filed, each marked "given the class of place data", and of no other filed
    item. LocalDifferentsThroughEmbeddings 3.8(g) proves it. G3 states the three without it, as new
    clauses. No statement may discharge the hypothesis silently.
  - 3.7 takes no class hypothesis: its route uses only LocalDifferentsThroughEmbeddings 3.8(d).
  - In the library the class is an instance argument (`PlaceAPI`) and the proof is `placeAPI`. In the
    README they are a hypothesis and a citation.
- **C6, one symbol, one meaning.** The filing reuses letters and words that its suppliers fix, and
  letters across its three groups. The Conventions rename every clash below once, with letters that
  collide with no supplier's.
  - *Renamed by the suppliers' briefs; follow their designs.* SimultaneousTranslatedFlags (C3, C4
    there): the shifted ζ-value δ(P) of its 1.7(a) is renamed (Δ(P) in its brief), the auxiliary
    point is b_J (EllipticCurveEnvironments 4.13(c)), the set of pairs P_n is renamed, and a
    "multiplier" of U ⊑ V is a *nowhere-zero factor* (containment up to a factor).
    SimultaneousTranslatedFlagsPartIII: the spectrum gets a new letter and its denominator is den;
    write den for the filed q of 3.7.
  - *δ.* Keep δ_i for the dial of HyperfiniteLengthCategoriesPartII 3.9(b), dial(i) = res(i/H), in
    1.1–1.2. The value used in 2.6(a), (d) and Definition (4) is SimultaneousTranslatedFlags' renamed
    shifted ζ-value.
  - *w.* The operation w : R_G × α × α → α of 1.1–1.2 is not the mesh weight w(i) = i/H of
    HyperfiniteLengthCategoriesPartII 3.9(b); write i/H for the weights.
  - *H.* The horizon H; the route of 1.2(f) names a family H_j = c_j·g_(u(j)) + k_j. Rename the family.
  - *Letters reused across the groups.* d (a legal family in 1.1(a), the arena distance in 1.3, a
    degree in 2.5–2.6, an exponent in 2.4); s (a finite set of points of T² in 2.5(a), a family into
    G_D in 2.6, the spectrum in 3.7); T (a testable type in the selection of 1.2(e), theta data in
    2.5–2.6, a divisor in 3.9(c)); F (F(C), a function of two variables in 2.5(b), a divisor in 3.9);
    E (an environment, a divisor in 3.9(b)); J (an index type in 1.2, a job in 2.6); K (a field, and
    the set with 0 and 1 of 2.4(e), (f)); k (a cost family in 1.2, an index in 1.1(b), the level of a
    job, the internal station field in 3.8–3.9); c (a coefficient family in 1.2, the colouring c :
    X → C, an element of K in the route of 3.7); u (a function in 2.4–2.7, an internal map in 1.2); A
    (an arena, the atlas A(m), a divisor in 3.7); X, Y (sets, and the divisors of the splitting); Z
    (the space Z(s), and Z = F − D + T in the route of 3.9(c)). Keep each letter for one meaning in
    the README.
  - *Words with another meaning in a supplier or a sibling.* Each gets one Conventions sentence:
    - *cost* (1.2: a family that bends and is penalty-like) is not the library's `Cost` (which is
      covering, 3.8), not adelicCost, not the cost of a label (Part III), and not the "two costs" of
      3.9, which are covering divisors;
    - *stable* (1.2) is not the stable update of RestrictionToSynchronizedIntervals 2.5(c);
    - *blend* (1.2, Definition (5)) is not blend(μ, r) of HyperfiniteLengthCategoriesPartV 2.9;
    - *legal minimum* (1.2, Definition (1)) agrees with the legal minimisers of
      HyperfiniteLengthCategoriesPartII 3.8(f) and HyperfiniteLengthCategoriesPartVI 1.3(c) where both
      apply;
    - *convex along w* (1.1) is not `TauCeti.ConvexAlong` (m-convexity along a curve with fixed
      endpoints); for w = seg it is the convexity of RestrictionToSynchronizedIntervals 2.4;
    - *atlas* (2.6, Definition (5)) is not the atlas of the manuscript's Definition 7.33;
    - *toll* (3.9) is arch(log 2), not a toll of other roadmaps;
    - *Div(k)* (3.8) is written "divisors of k"; the library calls it `Tariff`, which is not the
      tariff of RestrictionToSynchronizedIntervals 2.5(a);
    - *home*, *weil*, *adelic(k)* are those of RestrictionSpacesOfStations 1.5 and
      SimultaneousTranslatedFlags 2.13(b); the library's `logHt` is weil and `hurdle` is adelic(k).
  - Declarations of `Suggested.lean` take names that collide with no supplier's name.
- **C7, statuses and routes.** Keep the filed statuses:
  - 1.1, 1.2, 2.4, 2.6, 3.8, 3.9: definitions; every lettered clause T1;
  - 1.3: (a) definition; (b) T1;
  - 2.5, 3.7: T1;
  - 3.8(e), 3.9(b), (c): T1 given the class of place data;
  - G1–G3: T1, written here (routes under Final targets);
  - the closing section: comparison, no status.

  Keep every displayed inequality of the routes; triage re-derived each (report). Keep the filed
  Checks and the filed Comparisons, with the homes of C3. "Written here" means the routes, the
  Checks, the Comparisons, G1–G3 and the closing section.
- **C8, the general targets G1–G3** (principle 3), stated under Final targets.
- **C9, the closing section.**
  - Write the filed comparisons in the author's words, at the printed numbers and pages of C10. Never
    write the filed "l." numbers: they are lines of the filer's own text of the PDF, not pages.
  - Keep the filed point of each comparison: what the manuscript states, and how the item here
    differs (exact covering against allowances; threshold adelic(k) against the manuscript's
    (2 + log ρ)/n; one clearing element for a whole covered function; a Bézout identity of nonzero
    scalars with no pencil and no division level; interpolation at any max(d, 0) + 1 torus points
    with no isomorphism asserted; a maximum minimised on one box with no uniqueness).
  - The paragraph "Uses in the roadmap" names the later parts' uses in prose: 1.3(b) after
    projection; the laws of 3.8 with 3.8(e); 3.9(b) for two apart divisors and 3.9(c) for two
    families of scalars covered by one divisor; 3.7(a); 2.5(b); 2.6(e) with 2.4(f). These later
    parts are not filed and never appear on a *Needs* line.
- **C10, citations of the sources, and the acceptance test.**
  - *The manuscript* (OAI26BSD, M1, December 19 edition) is cited by printed number and printed page.
    In this edition printed pages equal page positions:

    | Item | Printed page |
    | --- | --- |
    | Lemma 3.19 (the Bézout coefficients) | 38, argument to 40 |
    | Definition 3.20 and Lemma 3.21 | 40 |
    | Definition 3.84 with (3.11) | 112 |
    | Theorem 7.29 with (7.7) | 452 |
    | §7.5.2 with Definition 7.33, the small element and the clearing that follow it | 453 |
    | §7.5.3 | 454 |
    | Definition 7.36 and the argument after it | 455–456 |
    | the paragraph on disjoint supports in §7.5.7 (two scalars of sum one) | 463 |
    | the use of the Bézout identities of Lemma 3.19 in §7.5.8 | 464 |
    | (7.8) | 465 |
    | §§7.5.2–7.5.12 | 453–475 |

  - *The formal library* (OAI26lib, commit 25d68c0, lean/OAI/NumberTheory/RankCircuits) is cited by
    file and declaration name, never by line. The filed Source lines become these names, all
    checked:
    - 1.1: Rich/Minimax (JConv, crossing, segment_min; the private boundary, ratio, mix_le);
      NSA/MaxRange (MeshIndex) and NSA/Horizon (horizonN) for the mesh.
    - 1.2: Rich/Stable (Minimum, Bend, Cost, Stable, Bend.both, Bend.affine, Bend.pull, Cost.pull,
      Cost.affine, Cost.stable, Stable.minimum, blend, the private selection via, Bend.mix,
      Cost.join); Rich/Optimization (Reward.which_max, PenaltyOn, Stocked.min).
    - 1.3: Rich/Epi (bseg, Loss.epi_min); Rich/Box (BoxStock, stocked_box); Flags/Loss (Convex);
      Flags/Curvature (d_seg_diag_sq_gap); NSA/Solo (Probe.solo).
    - 2.4: Spectral/Coupons (Draw, zero_zero, pullback, mono, mul); Spectral/Stacks (sheets,
      patches, pull_le_sheets, overlays, sheets_overlays, cell_pow_le_sheets, cell_pair_le_sheets);
      Spectral/Codes, Spectral/Monomials and Spectral/Series for SimultaneousTranslatedFlags 1.2.
    - 2.5: Spectral/Separate (interpolate, separate_two, the private separate_aux, separate).
    - 2.6: Spectral/Color (dewCell, ColoredDraw, dewCell_eq, ColoredDraw.unary, Test.draw_smul,
      Pages, column, dewPair, atlas, dewPair_le, column_cover, ColoredDraw.reads); Spectral/Fund
      (ReadsWith); Spectral/Drop (drop, incl_drop); Spectral/Test (Test, reads).
    - 3.7: Spectral/Price (price_bound, price_uniform); Freeze/SpectrumWard (rowHt_spec,
      den_smul_int); Grid/Adelic (adelicCost_nonneg); Place/API (adelicCost, PlaceAPI);
      Place/Complete (placeAPI).
    - 3.8: MW/Stage/Tariff (tariffSpace, Tariff, deg, posD, prin, arch, Cost, Apart, logHt, hurdle,
      their laws, cost_prin, prin_one, prin_inv, cost_arch, small); Square/Fields (Whole, home);
      Grid/Adelic (weil, adelic).
    - 3.9: MW/Stage/Split (the private splits, toll, toll_nn, crt, Covers, koszul).
    - Closing section: MW/Stage/Coach, MW/Stage/Ship, MW/Stage/CRT, MW/Rotor/Koszul and
      MW/Cabinet/{Quiet, Ratio, Table}, by file.
    - Do not copy the library's `set_option` lines.
  - *Pinned declarations,* by name, not by line: Mathlib `Finset.exists_min_image`,
    `Infinite.exists_subset_card_eq`, `LinearMap.exists_leftInverse_of_injective`, `Set.indicator`,
    `Submodule.mul_induction_on'`, `Submodule.span_mul_span`, `Submodule.idemSemiring`,
    `Submodule.mapHom`, `NumberField.house`, `posPart_nonneg`, `le_posPart`, `posPart_sub_negPart`,
    `NumberField.absLogHeight₁`, `Height.zero_le_logHeight₁`, `Height.logHeight₁_inv`,
    `Height.logHeight₁_mul_le`; Tau Ceti `NumberField.absLogHeight₁_eq_div`; and the comparisons of
    C4.
  - The manuscript and the library are machine-written and unrefereed. They are locators and
    comparisons, never route inputs.
  - *The acceptance test.*
    - *Statable now:* G1 (1.1(c)), against Mathlib's linearly ordered fields only. `Suggested.lean`
      states it with `sorry`, importing only the Mathlib modules it needs. 2.4(e) (fibre indicators)
      is also statable against Mathlib (`Set.indicator`, `Submodule.span`, and c*F(C) as the range
      of `LinearMap.funLeft` along c) and may join it.
    - *Statable once a supplier is on main:* the number-field clauses 3.9(d)–(f) of G3, against the
      divisors, absolute values and log root discriminant of LocalDifferentsThroughEmbeddings'
      `Suggested` module (`IsDivisor`, `Place.abs`, `rootDiscrLog`, `adelicCost`), if that roadmap
      (#9539) is merged when the design writes; otherwise list them in the module docstring as not
      yet statable.
    - *Not statable at the pins:* 1.1(a), (b), 1.2, 1.3(b), 2.5, 2.6, 3.7, 3.8, 3.9(a)–(c), (g). They
      need R_G, legality, arenas, theta sections, tests on a job, spectra, rowPrice or internal
      station fields; none of these is in Mathlib or Tau Ceti, and none of their roadmaps is on
      main. List them in the module docstring.
    - No sorried data and no `set_option`.

## Final targets

Each filed section is a final target at the filed generality, with its filed status. Locators:
`filed §k(x)` is a section and clause of the filed text, and library locators are files of OAI26lib
under RankCircuits (C10). The four headlines and G1–G3 are stated in full.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| 1.1 | §1, Definition, (a), (b) | convexity along w; the crossing on the mesh (a); the minimum of the maximum of two convex functions (b); **G1 (c)** | definition; (a)–(c) T1 | Rich/Minimax |
| 1.2 | §2, Definitions (1)–(5), (a)–(f) | legal minima, bending, costs, stable families, blends; closure (a), (b); costs are stable (c); stable families have legal minima (d); blends to maxima (e); the join (f) | definitions; (a)–(f) T1 | Rich/Stable |
| 1.3 | §3, (a), (b) | B_a(V) and w_a; **H1 (b)** | (a) definition; (b) T1 | Rich/Epi |
| 2.4 | §4, Definitions (1), (2), (a)–(f) | drawn ratios, φ-spans; (0, 0) and cells (a); pullback (b); enlarging (c); products (d); fibre indicators (e); spans of products and monomials (f) | definitions; (a)–(f) T1 | Spectral/Coupons, Spectral/Stacks |
| 2.5 | §5, (a)–(c) | interpolation of theta sections for every d ∈ ℤ (a); two variables (b); several variables (c) | T1 | Spectral/Separate |
| 2.6 | §6, Definitions (1)–(5), (a)–(f) | Z(s), coloured ratios, col, dew, the atlas; Z(s) as a cell (a); one axis (b); multiples (c); dew spans (d); the column cover (e); **H2 (f)**; **G2 (g)** | definitions; (a)–(g) T1 | Spectral/Color |
| 3.7 | §7, (a), (b) | **H3 (a)**; the uniform form #Ω·t + adelicCost K + 2·log den (b) | T1 | Spectral/Price |
| 3.8 | §8, Definitions (1), (2), (a)–(e) | divisors of k with deg, D⁺, prin, arch, covering, apart; the ordered group (a); the laws (b); covering (c); arch(r) (d); the small element (e), given the class; **G3 (f)** | definitions; (a)–(d), (f) T1; (e) T1 given the class | MW/Stage/Tariff |
| 3.9 | §9, Definitions (1), (2), (a)–(c) | toll, "lies under the pair"; 0 ≤ toll (a); two apart divisors (b) and **H4 (c)**, given the class; **G3 (d)–(g)** | definitions; (a), (d)–(g) T1; (b), (c) T1 given the class | MW/Stage/Split |
| — | §10 | the manuscript's account (C9, C10) and the later parts' uses | comparison | located files only |

**H1 — the boxed minimum (filed §3(b), item 1.3(b)).**
- *Hypotheses.* A is an arena at a scale g (HyperfiniteLengthCategoriesPartVI 1.1) with box stock
  (RestrictionToSynchronizedIntervals 2.6(a)); V is an object of A; L is a loss on V
  (RestrictionToSynchronizedIntervals 2.4); y is a point of V; r, a ∈ R_g with a ≥ 0.
- *Conclusion.* Some point x of V with box a satisfies
  max(L(x) − r, d(x, y)²) ≤ max(L(z) − r, d(z, y)²) for every point z of V with box a.
- y need not have box a, r has either sign, and nothing is said on uniqueness.
- *Status.* T1. *Locator.* Rich/Epi (bseg, Loss.epi_min).

**H2 — the two spans (filed §6(f), item 2.6(f)).**
- *Setting.* E is an environment and J a job of E (EllipticCurveEnvironments 4.13(c)), with field K,
  ι : K → ℂ, T = T_E and D = ℓ^k; X is a finite set, C a set, c : X → C and s, t : X → G_D.
- *Hypotheses.* u : X → K is a coloured ratio of type (p, q, m, n) for (c, s, t): for some z, w ∈ ℝ²,
  ι∘u is drawn (2.4) from R(p, z; s̃)·R(q, w; t̃)·c*F(C) over Z(s) + Z(t) with exponents (m, n).
  τ, η, τ′, η′ are tests on J (SimultaneousTranslatedFlags 1.5(a)) with [z_η] ≠ [z_τ],
  [z_η′] ≠ [z_τ′], and h, h′ ∈ ℕ with p ≤ 2h and q ≤ 2h′.
- *Conclusion.* The one-member family u is read with denominators A(m) and numerators A(n), for
  φ = ι (SimultaneousTranslatedFlags 1.9(a)), where A(m) is the atlas of Definition (5). Nothing is
  asked of C.
- *Status.* T1. *Locator.* Spectral/Color (atlas, column_cover, ColoredDraw.reads).

**H3 — the price bound (filed §7(a), item 3.7(a)).**
- *Hypotheses.* K is a number field (in the library, of the lowest universe); L a finite set with an
  enumeration and decidable equality; Ω a set; a spectrum of K on L over Ω
  (EllipticCurveEnvironmentsPartVII 4.4(a)) with matrices mat(u) and denominator den ≥ 1;
  u : Ω → K; A ≥ 0 a divisor of K (LocalDifferentsThroughEmbeddings 3.7(a)) that covers u(x) for
  every x ∈ Ω.
- *Conclusion.* rowPrice(mat(u)) ≤ deg A + adelicCost K + 2·log den
  (RestrictionSpacesOfStations 1.2).
- No class hypothesis (C5). The route may cite SimultaneousTranslatedFlagsPartIII 1.3(e) (its G1) at
  a = c, which gives the bound 2·log den + r with r = deg A + adelicCost K in one step, in place of
  its 1.3(a), (c).
- *Status.* T1. *Locator.* Spectral/Price (price_bound).

**H4 — the Bézout identity with two costs (filed §9(c), item 3.9(c)).**
- *Hypotheses.* k is an internal station field (RestrictionSpacesOfStations 1.5); D, T, F are
  divisors of k with 0 ≤ T, 0 ≤ F and adelic(k) + 2·deg D ≤ deg F; a, b ∈ K_k are nonzero and both
  covered by D, and D − T lies under the pair (a, b): D − T ≤ prin(a) ⊔ prin(b). The class of place
  data holds.
- *Conclusion.* There are x, y ∈ K_k with ax + by = 1 such that F − D + T + toll covers x and covers
  y, where toll = arch(log 2). No sign is asked of D.
- *Status.* T1 given the class; unconditional by G3(g). *Locator.* MW/Stage/Split (koszul).

**The other filed sections** are owned as statements of the roadmap at the ids of C1, with their
filed hypotheses, statuses and library locators.

### The general statements beside the filed ones (principle 3)

**G1, item 1.1(c): the segment minimum over any linearly ordered field.**
- *Why.* The route of 1.1(b) uses nothing of R_G but its ordered-field arithmetic, and nothing of the
  mesh but two facts: the dial takes values in [0, 1] and every value of [0, 1], and the crossing
  (a) holds for i ↦ f(x_i) − g(x_i). Legality enters only through (a). The filed 1.1(b) is the case
  K = R_G, index type the mesh and δ the dial, with (a) supplying the crossing.
- *Statement.* Let K be a linearly ordered field, α a type, w : K × α × α → α any map, and f, g :
  α → K convex along w (f(w(t, x, y)) ≤ (1 − t)f(x) + t·f(y) for 0 ≤ t ≤ 1). Let M be a type and
  δ : M → K with 0 ≤ δ_i ≤ 1 for every i and with every t ∈ [0, 1] equal to some δ_k. Let x : M → α
  with δ_i·f(x_i) + (1 − δ_i)·g(x_i) ≤ δ_i·f(y) + (1 − δ_i)·g(y) for all i and y. Suppose that
  d_i = f(x_i) − g(x_i) satisfies one of: (i) d_i ≤ 0 and δ_i = 0 for some i; (ii) d_i ≥ 0 and
  δ_i = 1 for some i; (iii) d_i ≥ 0 ≥ d_j and δ_i = δ_j for some i, j. Then there are i, j, k ∈ M
  such that p = w(δ_k, x_i, x_j) has max(f(p), g(p)) ≤ max(f(z), g(z)) for every z ∈ α.
- *Route.* The filed route of 1.1(b), case by case; in case (i) take k = i, so δ_k = 0, and in case
  (ii) k = i, so δ_k = 1.
- *Check.* For M = [0, 1] ⊆ ℝ and δ the identity, the alternative (i)–(iii) is the intermediate value
  alternative for d on [0, 1]: it holds when d is continuous. G1 then gives, from minimisers of all
  the blends λf + (1 − λ)g, a minimiser of max(f, g) at a point w(t, x_i, x_j). This is the content
  that the filed Comparison with Sion's theorem describes, with no topology on α.
- *Acceptance test.* G1 is statable against Mathlib alone and is the theorem of `Suggested.lean`
  (C10).

**G2, item 2.6(g): the two spans for pencils of any theta data.**
- *Why.* The routes of 2.6(e), (f) use the job only through its tests, which are pencils reading
  ι∘read∘s at s̃ (SimultaneousTranslatedFlags 1.5(a)), and through the fact that Z(s) is a cell
  (2.6(a)). Neither the environment nor the ζ-shift enters the argument.
- *Statement.* Let T be theta data, K a field with a ring map ι : K → ℂ, X a finite set, C a set,
  c : X → C, x, y : X → ℝ² and g, g′ : X → K. Let π, ρ be pencils of T with [z_ρ] ≠ [z_π] reading
  ι∘e and ι∘e′ at x, and π′, ρ′ pencils with [z_ρ′] ≠ [z_π′] reading ι∘f and ι∘f′ at y
  (SimultaneousTranslatedFlags 1.4(d)), with e, e′, f, f′ : X → K; let h, h′, p, q, m, n ∈ ℕ with
  p ≤ 2h and q ≤ 2h′. If ι∘u is drawn from R(p, z; x)·R(q, w; y)·c*F(C) over cell(ι∘g) + cell(ι∘g′)
  with exponents (m, n), for some z, w ∈ ℝ², then u is read with denominators A′(m) and numerators
  A′(n), for φ = ι, where A′(m) is the family of the products e^i·e′^ε·f^j·f′^ε′·χ_ξ·g^a·g′^b over
  i ≤ h, j ≤ h′, ε, ε′ ∈ {0, 1}, ξ ∈ X and a + b ≤ m (χ_ξ the K-valued fibre indicators of c).
- *Route.* The filed routes of 2.6(d)–(f), with SimultaneousTranslatedFlags 1.4(e) applied to the
  pencils directly and 2.4(f) to g, g′.
- *Instance.* The filed 2.6(f) is the case x = s̃, y = t̃, π, ρ, π′, ρ′ the pencils of τ, η, τ′, η′
  (which read ι∘read∘s at s̃ and ι∘read∘t at t̃), and g, g′ the renamed shifted ζ-values at s and t
  (2.6(a)).

**G3, items 3.8(f) and 3.9(d)–(g): the unconditional forms, and the forms over every number field.**
- *Why.* The class of place data enters 3.8(e) and 3.9(b), (c) only through LocalDifferentsThroughEmbeddings
  3.8(d) and through statement 1 of the class (approximation). 3.8(d) is T1 without the class, and
  3.8(f) there proves approximation, unconditionally, at the threshold
  c_K = log[K : ℚ] + R_K + log 2, which is at most adelicCost K (100(1 + L)² ≥ L + log 2 for L ≥ 0).
  The splitting of the filed route is a statement about one number field and is applied only through
  transfer; the filing states it inside a route.
- **3.8(f).** For an internal station field k and a divisor D of k with adelic(k) ≤ deg D, some
  x ≠ 0 in K_k is covered by D. *Route:* transfer (HyperfiniteLengthCategories 2.5) of
  LocalDifferentsThroughEmbeddings 3.8(d).
- **3.9(d), splitting.** For every number field K and divisors X, Y, Λ of K with X ⊔ Y ≥ 0, Λ ≤ X,
  Λ ≤ Y and c_K ≤ deg Λ, some x ∈ K has X + arch(log 2) covering x and Y + arch(log 2) covering
  1 − x. *Route:* the filed splitting, with LocalDifferentsThroughEmbeddings 3.8(f) in place of
  statement 1 of the class (centres 0 where Y ≥ 0 and 1 elsewhere: finitely supported and equal at
  places with equal absolute values, LocalDifferentsThroughEmbeddings 3.7(a)).
- **3.9(e).** For every number field K and divisors D, E, F ≥ 0 of K with D ⊓ E ≤ 0 and
  c_K + deg D + deg E ≤ deg F, some a ∈ K has F − D + arch(log 2) covering a and
  F − E + arch(log 2) covering 1 − a. *Route:* (d) at X = F − D, Y = F − E, Λ = F − D − E.
- **3.9(f).** For every number field K and divisors D, T, F of K with 0 ≤ T, 0 ≤ F and
  c_K + 2·deg D ≤ deg F, and nonzero a, b ∈ K covered by D with D − T ≤ prin(a) ⊔ prin(b), there
  are x, y ∈ K with ax + by = 1 such that F − D + T + arch(log 2) covers x and y. *Route:* (d) at
  X = Z + prin(a), Y = Z + prin(b), Λ = Z − D + prin(a) + prin(b), Z = F − D + T, as in the filed
  route of 3.9(c).
- **3.9(g).** 3.9(b) and 3.9(c) hold without the class of place data. *Route:* transfer of (e) and
  (f), as ★c_K ≤ adelic(k).
- *Status.* T1. The filed 3.8(e), 3.9(b), (c) stay as filed, given the class (C5).

## Suppliers

| Supplier | Where | Used for |
| --- | --- | --- |
| HyperfiniteLengthCategories | accepted design, merge order 530 | transfer (2.5); internal maps and finiteness (3.6); the horizon, probes, testable types (3.8); laws and legality (4.9–4.11) |
| HyperfiniteLengthCategoriesPartII | accepted design, merge order 528 | orders of magnitude (1.1); scales, moderate and tiny (1.2); R_G and res (2.6); legal residue families (2.7); the mesh and the dial (3.9(b)) |
| HyperfiniteLengthCategoriesPartV | accepted design, merge order 533 | rewards, penalties, global and two-way families (2.5(c), 2.7, 2.8(b)); selection (2.10(e)); petit and rich families (3.11(a), 3.12); stocked families, penalty-like payoffs and their minima (3.13) |
| HyperfiniteLengthCategoriesPartVI | accepted design, merge order 534 | arenas and axiom (R) (1.1); seg, d, box (1.2); seg(y, y, t) = y and boxes under seg (2.5(b), (e)); the diagonal inequality (2.6(d)) |
| RestrictionToSynchronizedIntervals | open PR #9486, merge order 644 | two-way squared distances of rich families (1.1(c)); losses (2.4); box stock (2.6(a)); box stock of views (3.10(c)); comparisons 2.5, 2.6(c) |
| SimultaneousTranslatedFlags | brief; design #47923 (blocked); not in the merge order | spaces, pullbacks, ⊑, cells, spans, P_n (1.1, 1.2); pencils (1.3(a)); R(d, z; x) and readings (1.4(a), (d), (e)); tests (1.5(a)); the shifted ζ-value (1.7(a)); read with denominators and numerators (1.9(a)); adelicCost ≥ 0, weil, adelic(k) and their laws (2.13(a)–(c)) |
| SimultaneousTranslatedFlagsPartIII | brief on board main; no design yet | rows and integrality of the matrices of a spectrum (1.3(a), (c)); the clearing lemma 1.3(e) |
| EllipticCurveEnvironments | open PR #9292, merge order 93 | the lift P̃ (Conventions); grids and the infinite torus (1.1(b), (c)); theta data, ζ, S(d, z) (2.5); x ↦ f(ax) (2.6(b)); vanishing at more than d points (2.7(b)); environments and jobs (4.13(c)) |
| EllipticCurveEnvironmentsPartII | accepted design, merge order 173 | the sampling map (1.4, opening); 1.4(d) for comparison |
| EllipticCurveEnvironmentsPartVII | brief; design #47832 (blocked) | spectra, mat(u) and den (4.4(a)) |
| LocalDifferentsThroughEmbeddings | open PR #9539, merge order 638 | ht (3.5(c)); divisors, deg, prin, arch, covering, bills (3.7(a)–(e)); adelicCost, the class, the small element, approximation at c_K, the class proved (3.8(a), (b), (d), (f), (g)); 3.7(f) for comparison |
| RestrictionSpacesOfStations | open PR #9131, merge order 625 | logHouse and rowHt (1.1(a), (b)); clearing and rowPrice (1.2(a), (b)); internal station fields, home, dg, rd (1.5(a)) |
| Mathlib, Tau Ceti | the pins | the declarations of C10; comparisons of C4 |

**Additions asked of suppliers:** none. The filing writes no addition, and triage found none needed:
every supplier clause the routes use is stated where C2 points, read at the supplier's text.

## Consumers

- **EllipticCurveEnvironmentsPartVIII** (#46817): 2.5(c), the separation of variables, for its
  slices.
- **EllipticCurveEnvironmentsPartIX** (#46987): 2.4, Definitions (1), (2) and (a)–(f), and 2.6(a),
  with the coloured ratios of 2.6.
- **LiftedTorsionGridInterpolationPartIII** (#46830): 2.4, Definition (1), and 2.6, Definitions (1),
  (2) (its bottle produces a coloured ratio).
- **The later parts of this roadmap** (not filed): 1.3(b), 2.4(f), 2.5(b), 2.6(e), 3.7(a), the laws
  of 3.8 with 3.8(e), 3.9(b) and 3.9(c) (filed §10, "Uses").
- *Not consumers:* Parts I–V of this roadmap. SimultaneousTranslatedFlagsPartIII names this part as a
  neighbour; MinimalCostLifts names it for comparisons only.

## Sources

| Key | Work | Locators | Where read | Licence |
| --- | --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, December 19, 2026 edition (M1) | the table of C10 | openai/math at commit 25d68c0, preprints/…/paper.pdf, through the sources service | author-page, certified |
| OAI26lib | OpenAI, the formal library of the same repository, lean/OAI | the files and declarations of C10 | raw files at commit 25d68c0, through the sources service (each file in a scratch manifest, one key) | author-page, certified |

- Mathlib and Tau Ceti at the pins, by declaration name.
- No book or paper beyond these is cited, and none is needed: the routes are written here, and the
  standard facts (finite minima, left inverses, Sion's theorem, positive parts) are Mathlib's.
- Nothing is asked of the operator: `needs-references.toml` is not written.

## Risks

- **R1, suppliers not on main (sequencing).**
  - HyperfiniteLengthCategories I, II, V and VI and EllipticCurveEnvironmentsPartII are accepted
    designs with no content PR. SimultaneousTranslatedFlags and EllipticCurveEnvironmentsPartVII are
    blocked designs, and SimultaneousTranslatedFlagsPartIII is a brief; none of the three is in the
    merge order.
  - Until each is a content PR, section checks report its ids as UNRESOLVED. That is sequencing, not
    a defect. At packaging, use one citation form per supplier (signed or bare), never both.
  - Hold the package until the suppliers are PRs, and re-read their ids then (C2).
- **R2, the suppliers' renames.** SimultaneousTranslatedFlags renames δ(P), P_n and "multiplier";
  SimultaneousTranslatedFlagsPartIII renames its spectrum. This part follows their designs (C6). If
  a design picks a letter this part uses for something else, rename here.
- **R3, the class of place data.** G3 rests on LocalDifferentsThroughEmbeddings 3.8(d), (f) and (g),
  all T1 at #9539. If that roadmap's review weakens 3.8(f) or (g), G3's thresholds or its 3.9(g) move
  with it; the filed forms, given the class, stand regardless.
- **R4, the acceptance test.** Only G1 (and 2.4(e)) can be stated at the pins today. The headlines
  need four families of carriers that exist in neither library (C10). The module docstring must say
  which statements are not yet statable and why.
- **R5, the edition.** The filing is against the December 19 edition of M1 and the library at commit
  25d68c0. The manifest pins both, so the locators stay valid for them.
- **R6, letters.** The three groups and their suppliers reuse more than a dozen letters (C6). A
  missed clash gives a statement that reads correctly in its own section and wrongly beside another;
  the Conventions table is the safeguard.
