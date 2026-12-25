Verdict: part-ii
Name: CrystalsAndSyntomicWindowsPartVII
Base: CrystalsAndSyntomicWindows
Owner: none

# Crystals and syntomic windows, Part VII: the ends of the punctured line, congruence cells of Néron models at the two ends, disks with Frobenius, and the deep tails at the two ends

## Scope

CrystalsAndSyntomicWindows (CSW) is filed as seven board targets, one per part: Part I (#45401)
through Part VII (#45407). This entry (#45407) is Part VII. It continues the family in the same
direction and starts where Parts I, IV and VI stop:

- Part VI's syntomic window comparison (its filed §7(e)) takes, for a package of the crystal and a
  Selmer condition, the tail hypothesis of its filed §7(a) as a hypothesis;
- this part proves that hypothesis for the deep conditions of a family over the torus window of
  `ℙ¹_{𝔽_p}`, at every level `n > 0` once the depth `j` is at least a constant times `n` (3.7(e));
- with Part VI, `p`-power Selmer complexes with deep conditions then reduce to finite windows.
  FunctionFieldLeadingTerms Parts II–IV consume this (Consumers).

As for Parts II, III and V, the base is Part I (DESIGN #45528), whose rings, Lang property and
tangent bases this part uses throughout. The new roadmap is "CrystalsAndSyntomicWindows, Part VII:
the ends of the punctured line, congruence cells of Néron models at the two ends, disks with
Frobenius, and the deep tails at the two ends". The filed name is free: it is not on main, in an
open roadmap pull request, in the merge order or on the board (this folder holds only the filing).

**What this part owns.** Filed `§N` becomes the section with minor id `N`, clause letters kept:

- Layer 1, the ends of the line and the deep condition: 1.1 (filed §1).
  - (a) charts `toLaur_v` of `ℙ¹_R` and the torus as the overlap of the two charts;
  - (b) maps out of adic completions into complete rings, and a bijectivity criterion for maps of a
    complete discrete valuation ring onto `k[[X]]`;
  - (c) the completed local rings at the two ends of `ℙ¹_{𝔽_p}` in the chart coordinate;
  - (d) joint families of ring maps: equality and gluing of points;
  - (e) the pair ring `Pair(w) = R[e]/(e² − w·e)` and the relation "`x` matches `v` at `w`";
  - (f) grids, depths, gaps and congruence cells;
  - (g) base paths at an end, the grid of a family's Néron model at a path, `along`, `BothGaps`,
    `slack_v`, disks and `expand_v`;
  - (h) the deep condition `deep_b(j)` (a Selmer condition in Part VI's sense).
- Layer 2, complete filtrations, congruence cells, disks and Frobenius: 2.2, 2.3 (filed §§2, 3).
  - 2.2(a) complete filtrations of abelian groups with the cofinality, graded-onto, image and
    extension lemmas;
  - 2.2(b)–(e) congruence subgroups `U(w)` and matching, smooth lifting along complete quotients,
    first-order realisation, completeness of `U(wⁿ)`, the base-change lemma for tangent modules;
  - 2.2(f) grids over `k[[u]]`: absorption, eventual gaps, lattices, levels, the sandwich
    `level(j+c) ≤ cell_c(j) ≤ level(j−c)`, completeness of cells, the residue step and
    bijectivity of `n` prime to the characteristic;
  - 2.3(a)–(e) Frobenius-fixed and periodic points, disks with their signals, Frobenius descent on
    disks and Lang's theorem on disks.
- Layer 3, the construction at an end: 3.4–3.7 (filed §§4–7). Probes at an end (the sea probe, the
  fleet ring with its order bound, the filter of fast ticks, tubes, lifts with `d` prescribed
  modulo `w²`, gathering); bands, rows and the estimates for `d̄`, `θ̄` and `bot`; pictures,
  trays, springs, launch and coherence; collar groups `B(n, j)`, their exactness, periodic
  subgroups, and the tail sides of the deep condition at both ends (3.7(e), headline).
- No file of Layers 1–2 imports a file of Layer 3 (as filed).

Consumers cite filed §§1(c), 1(e), 1(f), 1(g), 1(h), 2(c), 2(e), 2(f), 3(a)–(e), 7(e)
(Consumers), so this mapping must survive the design: `§1(h)` = 1.1(h), `§2(f)` = 2.2(f),
`§3(e)` = 2.3(e), `§7(e)` = 3.7(e).

**Boundaries.** Each item is imported by name and section, never planned again.

- CrystalsAndSyntomicWindows (Part I, DESIGN #45528; ids per its triage, filed `§1(x)` = 1.1(x),
  `§2(a)` = 1.2(a), `§3(g)` = 2.3(g)): 1.1(a) (`k̄`, Laurent rings, returning elements, the
  periodic series `ℓ`, written `Lg` in the filing), 1.1(f)(ii) and 1.1(g) (`1 − φ^d` onto `k̄`,
  `W` and `W_n`; the Lang property), 1.1(h), 1.1(i) (`L_f`, `L_c`, reduction, `σ`, `δ_v`),
  1.1(j) (the order bound for weak completions and supports), 1.1(k) (tails of order `j`), 1.1(l)
  (the matrix `D`), 1.2(a) (finite projective algebras over test rings), 2.3(g) (tangent bases).
- CrystalsAndSyntomicWindowsPartIV (TARGET #45404; its triage maps filed `§4` to 3.4): 3.4(e), the
  package `c` of a model with the tangent basis it carries and its first-order law (N).
- CrystalsAndSyntomicWindowsPartVI (TARGET #45406, claimed, no triage file yet): filed §1(g)
  (Selmer conditions at the two ends), §2(a), (f) (probes, local probes and their Frobenius), §3
  (`Q̄` modulo `pⁿ` with `ins`, `point`, `lift`, `d̄`, `θ̄`, `bot`), §6 (tails), §7(a) (tail
  sides and the tail hypothesis `Tail`). Its triage fixes the ids; the design cites what it writes.
- NeronModelsAndHeights (NMH, DESIGN #45513; filed `§N` = minor id `N`): 1.1(a), (b) (`ℙ¹_{𝔽_p}`
  as a base, its torus window, `L = 𝔽_p((T))`, the end maps `ι_v`), 2.2 (Néron models), and its
  addition (A3) (home NeronModelsAndSemistableAbelianVarieties after §1.11: `Lie(G)` of a smooth
  group is locally free and commutes with base change).
- TransferToTheTorus (TTT, DESIGN #45527): 1.1 (filed §1(a), families over a window).
- AbelianDualityAndLifting (ADL, DESIGN #45481): 1.1(a) (commutative groups over a base, their
  points `G(s)` and transport `G(f)`), 1.1(g) with Addition 8 (home SchemeAndStackFoundations
  §3.8; the tangent modules `Tan_s G`).
- AbelianDualityAndLiftingPartII (ADL II, DESIGN #45514): 1.1(a) (weak completions relative to a
  subring; the fleet ring of 3.4(b)), 3.5(e) (models of a universal vector extension).
- DivisorClassesOnSurfacesOverFiniteFieldsPartII (DIV-II, PR #8589) §1.1 (filed "§1(a)");
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII (DIV-III, PR #8864) §1.1 (bases, places and the
  completions `Ô_v`; filed "§1").
- Not in this part: Selmer complexes, probes and the window comparison (Part VI); the crystal
  (Part IV); the indices, volumes and killing bounds of the deep conditions
  (FunctionFieldLeadingTermsPartII §§13–21, a consumer).

**Comparisons.** These create no supplier edge.

- CSW III filed §2(a) (gluing along two surjections with `ker f ∩ ker g = 0`) and §2(e)
  (first-order parts). The Part III triage (its C3) already records that 1.1(d), (e) here are close
  to them and are Part VII's own statements. 1.1(d) is the form for any family of ring maps into
  local rings, which 2.2(d) needs for `(cut_{wⁿ})_n` and 3.4(f) for the coordinate maps of
  `O(k̄^I)`. Matching is the path form of a first-order part. For regular `w`, `Pair(w)` is
  `R ×_{R/w} R`, the two-surjection case of III §2(a) and of NeronModelsAndSemistableAbelianVarietiesPartII
  §1.1 (Ferrand pushouts). The design may add a comparison line and must not restate them.
- AlgebraicCurves §5.7 (completions at every place) and Mathlib
  `LaurentSeries.ratfuncAdicComplRingEquiv` (the completion of `K(X)` at `X` is `K((X))`) are the
  general statements. Neither identifies `Ô_v` at an end of `ℙ¹_{𝔽_p}` with `𝔽_p[[X]]` carrying the
  completed point to the chart point `seriesPt_v`, which is what 1.1(c) states and the deep
  condition reads.
- ReductiveGroupsPartII §RG2.3.7. It has Lang's theorem for smooth connected groups over `𝔽_q`,
  for directed inverse limits of smooth geometrically connected affine groups, and finite-level
  Greenberg realisations of affine models over local fields. The disks of 2.3 and the levels of G2
  live in the points of a Néron model, which need not be affine, so 2.3(e) and G2 are stated here
  with their own route, as filed.
- The neighbours of the addition (Suppliers): HeightsRationalPointsAndObstructions §1.15b,
  ReductiveGroupsPartII §RG2.0.3, Tau Ceti's congruence subgroups, SchemeAndStackFoundations §0.14.

**Corrections for the design** (each checked; report, §4):

- C1, locators. In filed §2's Source line, `Absorb.lean`, `Grid.lean` and `Depth.lean` follow
  `FF/CoherentSheaves/CutPush.lean`, but at commit 25d68c0 they are in `FF/SelmerFiltrations`
  (there is no `CoherentSheaves/Absorb`, `Grid` or `Depth`). Several file names occur in more than
  one folder, so every locator must carry its folder:
  - `Lift.lean`: GlobalFunctionFields and OverconvergentLifts;
  - `Exact.lean`: CoherentSheaves and OverconvergentLifts;
  - `Periodic.lean`: SelmerComplexes and SelmerFiltrations;
  - `Package.lean`: SelmerComplexes, SelmerFiltrations and OverconvergentLifts;
  - `Chart.lean`: GlobalFunctionFields, SelmerFiltrations and CoherentSheaves/HilbertSchemes.

  Every other filed file and line was checked and is exact (report, §4).
- C2, names. The filed bare name `ratfuncAdicComplRingEquiv` is Mathlib's
  `LaurentSeries.ratfuncAdicComplRingEquiv`. The other filed Mathlib names are exact as written.
- C3, clashes of words in the family.
  - "cell": FunctionFieldLeadingTerms Part I's "the collection's two cells" (its class CellTheory)
    is another object. Write "congruence cell" here.
  - "window": three meanings. The torus window of `ℙ¹` (NMH, TTT), Part VI's window groups, and
    Part I's windows of integers (1.1(k)).
  - "probe": this part's probes are Part VI's (sea, fleet, tube probes), not Part III's §1(a)
    object (Part III triage C2).
  - "c": the filing writes `c` both for the package and for the gap constant of cells. Rename one.
  - Qualify each at first use.
- C4, the choice of slack. `slack_v` is a choice of a `c` with `BothGaps_v(c)` (by
  `Classical.epsilon`, SelmerFiltrations/Defs.lean:159), so `deep_b(j)` depends on it. The filed
  headline is about that choice. G1 below states the tails for every pair of slacks with the
  geometric gap, with the same route. Keep the filed choice in 1.1(g).
- C5, a hypothesis of the addition (ii) that is not needed. Intersection and limits of the levels
  `G_j` need no separatedness. Over a local `R`, every `R`-point of a scheme factors through any
  affine open containing the image of the closed point. The design may keep the filed hypotheses.

Statuses as filed:

- T1: the route is complete from Mathlib, the cited roadmaps (with the addition), earlier sections
  and the cited parts.
- T2: the statement is exact and the route outlines the Lean's steps; side inequalities between
  depths are the Lean's arithmetic.
- Layer 1, Layer 2 and 3.5(a), 3.7(b) are T1; the rest of Layer 3 is T2.

As in the siblings, T1 routes prove statements for the tree's objects. They reach the library's
own objects (its groups `AGp`, families and Néron models) only through the identifications of
DIV-II §1.1, which nothing proves. The library works in universe 0.

## Final targets

Locators are files and lines of OAI26lib at commit 25d68c0, folder
`lean/OAI/AlgebraicGeometry/FunctionFieldBSD` (FF), with the closed term in
`FF/Assembly/BirchSwinnertonDyer.lean` (ASM). Line numbers are the files' own.

**As filed (the library's shape).**

1. *Deep tails at the two ends (3.7(e), headline; T2).*
   - Statement. Let `p` be a prime and `f` a family over the torus window of `ℙ¹_{𝔽_p}` (TTT 1.1:
     abelian schemes `A`, `D` in duality over the torus, Néron models over `ℙ¹_{𝔽_p}` of their
     generic fibres, identifications over the torus). Let `U` be a universal vector extension of
     `A`, `m` a model of `U` over the weak completion `GW` of `ℤ[T, T⁻¹]` (ADL II 3.5(e)), and `c`
     a package of `m` (CSW IV 3.4(e)) with tangent basis `b` of `A`. Then there is `C ∈ ℕ` such
     that for all `n > 0` and all `j ≥ C·n`, `Tail(c, deep_b(j), n, j)` of Part VI filed §7(a)
     holds at both ends. Spelled out, at each end `v`:
     - `bot` is bijective on the tails of order `⌊j/2⌋`;
     - the preimage `B` of the collar group `B(n, j)` over the local probe is Frobenius-stable and
       contains `ins(x)` exactly for `x` in the tail of order `j`;
     - `B` maps by `point` onto `geo_v(j)`, `θ̄` takes values in the tails of order `⌊j/2⌋`, and
       `d̄` maps `B` into and onto the tails of order `j`;
     - every `q ∈ B` with `d̄ q = 0` is `lift(a)` for some `a ∈ geo_v(j)`.
   - Locators. Class `Depth.TailPackage` at FF/OverconvergentLifts/Package.lean:16–19. Instance
     at FF/OverconvergentLifts/ExactResolution.lean:116–121, with no class argument. Closed term
     `Depth.TailPackage.functionBSD` at ASM:384–386.
   - Its conclusion is the hypothesis of Part VI's comparison at the condition `deep_b(j)`; the
     constants of the two statements are separate.
2. *The ends and the deep condition (1.1(a)–(h); T1).* As filed: FF/GlobalFunctionFields/Chart.lean:16–94;
   Lift.lean:13 (`exists_completion_factor`), 49; LineLocal.lean:21 (the DVR criterion), 56
   (`seriesPt`), 77 (`completion_exists`), 103 (`completeEquiv`), 110 (`localEquiv`), 118;
   FF/SelmerFiltrations/Point.lean:24–107 (`Joint`); Pair.lean:25–160 (`Pair w` is Mathlib's
   `QuadraticAlgebra R 0 w`); Cell.lean:20–82; Defs.lean:37–199 (`BothGaps` :156, `slack` :159,
   `disk` :161, `deep` :191).
3. *Complete filtrations and congruence cells (2.2(a)–(f); T1).* In particular:
   - (a) the graded-onto criterion for complete filtrations, `Complete.lean:98`, `:112`;
   - (d) completeness of `U(wⁿ)` from 1, `Cauchy.lean:42`;
   - (f) eventual gaps for finite `I`, `Grid.lean:86`;
   - (f) the sandwich `level(j+c) ≤ cell_c(j)` for `3c < j`, `Depth.lean:97`;
   - (f) cells complete from `j`, `:104`, and the residue step, `:122`;
   - (f) `n` with `(n : k) ≠ 0` bijective on `cell_c(j)`, `:150`.

   All files are under FF/SelmerFiltrations except `CutPush.lean`, which is in FF/CoherentSheaves (C1).
4. *Disks and Frobenius (2.3(a)–(e); T1).* As filed. FF/SelmerComplexes/Fixed.lean:15, 24 (fixed
   points of `φ` on `k̄` and on `Lg`). FF/SelmerFiltrations/Periodic.lean:19–81 (`returns_disk`
   :81). FF/SelmerFiltrations/Disk.lean:39–144: `disk_complete` :55, `disk_fixed` :120 (Frobenius
   descent: for `BothGaps_v(c)` and `3c < j`, a `φ_v`-fixed point of the geometric disk is the base
   change of a point of the arithmetic disk), and `disk_lang` :144 (for a gap `c` of `grid(geo_v)`,
   `3c < j` and `d ≥ 1`, `x ↦ x − φ_v^d(x)` maps the geometric disk of depth `j` onto itself).
5. *The construction at an end (3.4–3.7(d); T2, with 3.5(a) and 3.7(b) T1).* As filed, in
   FF/OverconvergentLifts, with FF/LaurentSeries/Bound.lean:16 for the order bound. In particular:
   - `band_complete` and `band_lang`, Row.lean:131, 172;
   - the estimates `Insertion`, `bot_bij`, Waves.lean:68–132;
   - `tray_exists`, Coherence.lean:99;
   - `Good` holds eventually, Collar.lean:42;
   - `Steady.d_surj`, `Steady.d_exact`, `Steady.lift_inj`, Exact.lean:57, 94, 137;
   - `per_extension` and `per_lang`, Return.lean:46, 67.

**General forms (final targets beside the filed ones).**

- *G1, deep tails for every admissible slack.* Setting as in target 1, with `b` indexed by a finite
  set. Let `r = (r_0, r_∞)` be any pair of natural numbers such that `grid(geo_v)` has gap `r_v`
  at both ends (1.1(f), (g)); such pairs exist by 2.2(f). Let `deep_{b,r}(j)` be the condition of
  1.1(h) with `r_v` in place of `slack_v`. Then there is `C`, depending on `r`, with
  `Tail(c, deep_{b,r}(j), n, j)` for all `n > 0` and `j ≥ C·n`.
  - Route: 3.4–3.7 as filed, with `r_v` for the filed `r = slack_v` of 3.6(a). Two facts make this
    work.
    - Part VI's `Tail` reads only the geometric half of a condition: it asks for a tail side of
      `d.geo v` at each end (OAI26lib, FF/SyntomicCohomology/Tail.lean:54–55).
    - The construction uses the slack only through the geometric gap
      (FF/OverconvergentLifts/Picture.lean:31, 45–46) and through `3r_v < j`, which holds
      eventually on fast ticks (3.4(c)).
  - The arithmetic half of `BothGaps` is used only by Frobenius descent (2.3(d)). The Layer 3
    files never call it: they use `slack_spec`'s geometric half, `disk_lang` and
    `returns_disk` (Picture.lean:46, ExactResolution.lean:50, Enter.lean:100).
  - The filed headline is the case `r_v = slack_v` and stays a final target as filed.
  - G1 makes the input of FunctionFieldLeadingTermsPartIII independent of a choice.
- *G2, Lang's theorem and Frobenius descent on congruence levels.*
  - Setting. Let `q = p^e`, `O = 𝔽_q[[u]]`, and `G` a smooth separated commutative group scheme of
    finite type over `O`. Let `k̄ ⊃ 𝔽_q` be an algebraic closure of `𝔽_p` and `d ≥ 1` a multiple of
    `e`. Let `φ` be the coefficientwise inverse of the `p`-th power on `k̄[[u]]`, so that `φ^d` is
    an `O`-algebra automorphism, and let `level_j ⊂ G(k̄[[u]])` be the points trivial modulo `u^j`.
  - (a) For every `j ≥ 1`, `x ↦ x − G(φ^d)(x)` maps `level_j` onto `level_j`.
  - (b) `G(𝔽_{p^d}[[u]]) → G(k̄[[u]])` is injective with image the `G(φ^d)`-fixed points. Its
    restriction to the level `j` subgroups has image the fixed points of `level_j`.
  - Route of (a).
    - By the addition (ii) and (iii) with `R = k̄[[u]]`, `w = u`, `i = 1`, and by NMH (A3) for
      `Lie(G ×_O R) = Lie(G) ⊗_O R`, `level_j/level_{j+1}` is `Lie(G) ⊗_O (u^j R/u^{j+1} R)`,
      naturally in maps of `O`-algebras.
    - So `G(φ^d)` acts on this quotient as `1 ⊗ φ^d`. In an `O`-basis of the free module `Lie(G)`
      (NMH (A3)) this is `z ↦ z − φ^d(z)` coordinatewise on `k̄^g`, which is onto by CSW I
      1.1(f)(ii).
    - Then 2.2(a) (onto) applies to the level filtration, which is complete from 1 by the addition
      (ii).
  - Route of (b). A point over the local ring `k̄[[u]]` factors through an affine open containing
    the image of its closed point. On that chart a `φ^d`-fixed point has coordinates in the fixed
    ring `𝔽_{p^d}[[u]]` of coefficientwise `φ^d`. The case `d = 1` is 2.3(a); in general the
    fixed field of `φ^d` on `k̄` is `𝔽_{p^d}`, the roots of `X^{p^d} − X`.
  - Relation to the filed statements. G2 is the level form of 2.3(d), (e). Neither implies the
    other: disks are cut out by congruence cells through a lattice at the generic point. They sit
    between levels by the sandwich of 2.2(f) but are not levels.
  - The affine case of (a) is also reachable from ReductiveGroupsPartII §RG2.3.7 (Greenberg
    realisation plus pro-algebraic Lang). G2 needs no affineness, which Néron models lack.
  - The filed 2.3(d), (e) stay final targets as filed.

No other filed statement is a special case of a stated general one:

- 1.1(c) is the chart form at the two ends that the deep condition reads (Comparisons).
- 2.2(a)–(f) are stated for any commutative group scheme over any base, with local, noetherian or
  domain hypotheses only where the routes use them.
- The Layer 3 construction is specific to the collection's Selmer complexes over the torus over
  `𝔽_p`, the base that TransferToTheTorus reduces every global function field to.

## Suppliers

On the board (each must precede this part in the merge order; none is a roadmap pull request yet):

- **CrystalsAndSyntomicWindows** (Part I, DESIGN #45528): 1.1(a), 1.1(f)(ii), 1.1(g), 1.1(h),
  1.1(i), 1.1(j), 1.1(k), 1.1(l), 1.2(a), 2.3(g).
- **CrystalsAndSyntomicWindowsPartIV** (TARGET #45404, submitted): 3.4(e) (the package, its tangent
  basis and law (N)).
- **CrystalsAndSyntomicWindowsPartVI** (TARGET #45406, claimed): filed §§1(g), 2(a), 2(f), 3, 6,
  7(a).
- **NeronModelsAndHeights** (DESIGN #45513): 1.1(a), 1.1(b), 2.2, addition (A3). Its triage names
  this part a consumer of exactly these ("§1(a), §1(b), §§1–2, (A3)").
- **TransferToTheTorus** (DESIGN #45527): 1.1. Its triage names this part a consumer of filed §1(a).
- **AbelianDualityAndLifting** (DESIGN #45481): 1.1, 1.1(g) with Addition 8. Its triage names this
  part a consumer of "§1, §1(g) with Addition 8".
- **AbelianDualityAndLiftingPartII** (DESIGN #45514): 1.1(a), 3.5(e). Its triage names this part a
  consumer of filed §§1(a), 5(e).

Open roadmap pull requests earlier in the merge order (cite at their heads):

- DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589, order 538): §1.1, "Points, commutative
  group schemes, Lie algebras and line classes".
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864, order 537): §1.1, "Bases, places and
  completions" (`Ô_v` is Mathlib's adic completion of `O_v`).

On main:

- AlgebraicCurves §5.7 (filed Needs of §1; a comparison for 1.1(c)).
- NeronModelsAndSemistableAbelianVarieties §1.11 (the invariant-differential lattice, through
  NMH (A3)) and §2.6 (the elliptic reduction filtration; home of the addition below). Four open
  roadmap pull requests change this README (#6719, #6810, #8589, #8864). At each head §§1.11 and
  2.6 are unchanged and no congruence filtration is added.
- Comparisons only (no Needs edge): ReductiveGroupsPartII §§RG2.0.3, RG2.3.7;
  HeightsRationalPointsAndObstructions §1.15b; SchemeAndStackFoundations §0.14;
  NeronModelsAndSemistableAbelianVarietiesPartII §1.1.

Pinned libraries. Each name below was read at the pin.

- Mathlib, as filed:
  - `IsAdicComplete.liftRingHom` (RingTheory/AdicCompletion/RingHom.lean:48), the gluing of 1.1(b);
  - `LaurentSeries.ratfuncAdicComplRingEquiv` (RingTheory/LaurentSeries.lean:1033; C2);
  - `surjective_of_mk_map_comp_surjective` (RingTheory/AdicCompletion/Functoriality.lean:456);
  - `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` (RingTheory/Smooth/AdicCompletion.lean:97),
    the lifting of 2.2(c) and of the addition (i);
  - `AdicCompletion.ofTensorProductEquivOfFiniteNoetherian` (RingTheory/AdicCompletion/AsTensorProduct.lean:324);
  - `Module.FinitePresentation.exists_lift_of_isLocalizedModule` (Algebra/Module/FinitePresentation.lean:368),
    absorption in 2.2(f);
  - `QuadraticAlgebra` (Algebra/QuadraticAlgebra/Defs.lean:42; `Pair(w) = QuadraticAlgebra R 0 w`).
- Mathlib, found here: `IsAdicComplete.henselianRing` (RingTheory/Henselian.lean:153), an
  `I`-adically complete ring is henselian along `I`; `PowerSeries`, `LaurentSeries`, `AdicCompletion`.
- Tau Ceti, carriers:
  - `TauCeti.Dagger.weakCompletion` (RingTheory/Dagger/WeakCompletion/Basic.lean:222), the
    fleet ring `Fleet_I` of 3.4(b) with `O = ℤ`, parameter `p` and `S = K(W(k̄)^I)`, as Part I's
    triage takes it for `GW`;
  - `TauCeti.AlgebraicGeometry.Neron.NeronModel` (AlgebraicGeometry/Neron/Model.lean:107);
  - `TauCeti.AlgebraicGeometry.AbelianScheme`.
- Tau Ceti, the affine neighbours of the addition (TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup):
  - `TauCeti.HopfAlgebra.congruenceSubgroup`;
  - `TauCeti.HopfAlgebra.iInf_congruenceSubgroup_pow_eq_bot`, for `R` noetherian local and
    `I ≠ ⊤`;
  - `TauCeti.HopfAlgebra.congruenceCotangentHom_surjective_of_formallySmooth`;
  - `TauCeti.HopfAlgebra.congruenceQuotientEquiv`, which gives
    `G(R)_I/G(R)_J ≅ Hom(ker ε/(ker ε)², I/J)` for `J ≤ I`, `I² ≤ J` and points lifting along
    `R → R/J`;
  - `TauCeti.HopfAlgebra.natCard_quotient_congruenceSubgroup_pow_succ`.

**The addition (filed in the Needs of §1; home NeronModelsAndSemistableAbelianVarieties §2.6).**
*Congruence filtration of a smooth group that need not be affine.*

- Setting. `R` is local noetherian and `w`-adically complete for a nonunit `w`. `G` is a smooth
  separated group scheme over `R`, and `G_j ⊂ G(R)` is the normal subgroup of points trivial
  modulo `w^j`, `j ≥ 1`.
- (i) `G(R) → G(R/w^j)` is onto.
- (ii) The `G_j` decrease and meet in the identity. Every sequence with `x_n⁻¹x_{n+1} ∈ G_n` has a
  limit `x` with `x_n⁻¹x ∈ G_n` for all `n`.
- (iii) For `1 ≤ i ≤ j`, `G_j/G_{j+i} ≅ Lie(G) ⊗_R (w^j)/(w^{j+i})`. Over a discrete valuation ring
  with uniformiser `w`, `G_j/G_{j+1} ≅ Lie(G_k) ⊗ (w^j)/(w^{j+1})`. For a local `R`, ideals
  `J ⊆ I ≠ R` with `I² ⊆ J` and `R` `J`-adically complete, `G_I/G_J ≅ Lie(G) ⊗_R I/J`.
- (iv) If `G` is commutative, every integer invertible in `R` is bijective on `G_1`.
- I checked the filed route of each clause (report, §3).

Searched in the pinned libraries, in the supplier's own text and in every roadmap on main and at
the open heads (report, §3):

- *Tau Ceti.* It has the whole statement for affine groups:
  - for a formally smooth commutative Hopf algebra and any `R` complete along `J`,
    `TauCeti.HopfAlgebra.congruenceQuotientEquiv` with
    `congruenceCotangentHom_surjective_of_formallySmooth` is (iii) in its ideal form;
  - `iInf_congruenceSubgroup_pow_eq_bot` is the first half of (ii).
  - It has no congruence subgroups of a group scheme that is not affine. Its group-scheme
    reduction files (`TauCeti.GroupScheme.reductionHom`) reduce to the residue field only.
- *ReductiveGroupsPartII §RG2.0.3.* Congruence subgroups of an affine group over the integers of a
  nonarchimedean local field, with `iInf_eq_bot`. The pro-`p` paragraph identifies
  `𝒢(O)_n/𝒢(O)_{n+1}` with derivations. All of it is affine.
- *HeightsRationalPointsAndObstructions §1.15b* (`SmoothGroup.formalIdentityChart`). For a smooth
  separated commutative `G` of finite type over a complete discrete valuation ring, étale identity
  coordinates identify `ker(G(O) → G(O/𝔪^r))` with the points of a formal group law on
  `(𝔪^r)^g`.
  - This is a statement of another generality: commutative, over a discrete valuation ring, and
    through a formal group law.
  - (ii)–(iv) for that case follow from it with some work. Clause (i), the ideal form of (iii) and
    the identification with `Lie(G)` are not stated there.
- *SchemeAndStackFoundations §0.14* (`henselian_smooth_lifting`, Elkik). This is the affine form
  of (i) along a henselian pair; Mathlib `IsAdicComplete.henselianRing` supplies the pair. The
  passage to a group that is not affine (an affine neighbourhood of the closed point) is not
  stated.
- *NeronModelsAndSemistableAbelianVarieties §2.6* (the home) has only the elliptic filtration
  `E₀`, `E₁` and Tau Ceti `kerReduction`. NMH's additions (A1)–(A3), at the same roadmap, are
  other statements.
- No roadmap states the filtration of a smooth group that is not affine.
- So the whole addition is recorded, at the filed home, and the design cites it by layer and title
  in Needs lines until it lands. FunctionFieldLeadingTermsPartII already names it "the addition at
  NM §2.6", so the home stays. HeightsRationalPointsAndObstructions §1.15b is its nearest
  statement and gets a comparison line.

## Consumers

- FunctionFieldLeadingTermsPartII (#45411). It cites:
  - §1(c), the completed local fields at the ends;
  - §1(e), matching;
  - §1(f), grids, gaps and cells;
  - §1(g), `along`, `slack` and the disks;
  - §1(h), the deep condition;
  - §2(c), smooth lifting;
  - §2(e), the base-change lemma;
  - §2(f), levels, lattices and the sandwich;
  - §3(a)–(e), the statements on disks.

  Its §§13–21 (the class of deep local conditions, volumes and killing bounds) rest on them and on
  "the addition at NM §2.6".
- FunctionFieldLeadingTermsPartIII (#45412): §1(h) and §7(e). The deep conditions and the constant
  `T` of their tails enter its input at `p`, and its Needs list "CSW VII §§1(h), 7(e)".
- FunctionFieldLeadingTermsPartIV (#45413): §7(e). The class TailPackage, with closed term at
  ASM:384, is among the classes of its assembly.
- NeronModelsAndHeights (#45398) says that the identification of the completed local fields at the
  ends with `L` is "CrystalsAndSyntomicWindowsPartVII §1(c)" and is not used there. Its triage
  keeps that a downstream pointer, not an edge.
- CrystalsAndSyntomicWindowsPartVI (#45406) names "Part VII §7(e)" only in the family's Scope
  paragraph. Its comparison takes the tail hypothesis as a hypothesis, so no edge from Part VI to
  this part may be written: this part needs Part VI.

Through these the family reaches DivisorClassesOnSurfacesOverFiniteFields §10.7 (prose there).

## Sources

- **OAI26lib** (certified, author page; Apache-2.0): OpenAI, the formal library of
  github.com/openai/math, folder `lean/OAI`, at commit 25d68c0. Machine-written and not refereed;
  read as text, nothing built.
  - The 44 files of the filed Source lines were read through the sources service: GlobalFunctionFields,
    SelmerFiltrations, CoherentSheaves/CutPush, SelmerComplexes/Fixed, OverconvergentLifts,
    LaurentSeries/Bound and Assembly/BirchSwinnertonDyer.lean. Part VI's
    SyntomicCohomology/Tail.lean was read for G1.
  - Every filed line holds the declaration it names (report, §4); C1 corrects the folder of three
    files.
  - It is the only text for the statements and routes of §§1–7. Same key as the family's other
    manifests.
- **OAI26TCD** (certified, author page): OpenAI, *The Tate conjecture for divisors in positive
  characteristic*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Its only contact here: §13.2.2, proof of Lemma 13.7 (p. 67), applies Lang's theorem, its
    reference [45, Theorem 1], to connected groups over a finite field. This is provenance for the
    remark on Lang's theorem in 2.3.
  - The deep and window statements of this part have no counterpart in it.
- Standard facts on adic completions, formal smoothness and Laurent series are Mathlib's (Suppliers).
- The manuscript's reference [45] (Lang, 1956) is not cited by this part. The known form of
  Lang's theorem is ReductiveGroupsPartII §RG2.3.7 with its own sources. The paper is readable only
  behind a paywall, so no request was filed.
- No references request (no `needs-references.toml`).

## Risks

- **Suppliers not yet designed.** These must all precede this part:
  - CSW VI is a claimed target with no triage file. Its ids for Selmer conditions, probes, `Q̄`,
    tails and `Tail` are not fixed.
  - CSW IV is submitted, with ids by its triage (3.4(e)).
  - NMH, TTT, ADL and ADL II are open designs. DIV-II and DIV-III are draft PRs whose numbering
    differs from the filing.

  Until each is a roadmap PR, Needs lines cite board-only suppliers in the bare form
  (`Name 3.4(e)`), as the section check requires, and the merge-order intake places them.
- **The addition.** It is an addition to a roadmap on main, written at the package stage. Until it
  lands, Needs lines cite it as "NeronModelsAndSemistableAbelianVarieties Layer 2 (its section on
  the congruence filtration of a smooth group)". If the home is refused, the general statement
  becomes an own section of Layer 2 here, kept general, with a sentence naming where it belongs.
  This is a new roadmap's Layer 2, not a reason to plan it again elsewhere.
- **Cycle with Part VI.** Part VI's README must not cite 3.7(e) in a Needs line or a Dependencies
  paragraph: this part needs Part VI's §§1(g), 2, 3, 6, 7(a). The tail hypothesis enters Part VI's
  comparison as a hypothesis, and FunctionFieldLeadingTermsPartIII joins the two.
- **Acceptance test.** Mathlib and Tau Ceti have none of the headline's objects: Part VI's Selmer
  conditions, `Q̄`, `Tail`; Part IV's packages; TTT's families; ADL II's models.
  - `Suggested.lean` cannot state 3.7(e) without sorry'd data.
  - It can state, against the pins, the Layer 1–2 headlines: the graded-onto criterion (2.2(a));
    matching through `QuadraticAlgebra` on Mathlib schemes; levels and the sandwich for a smooth
    commutative group over `k[[u]]`; G2 for a smooth commutative group over `𝔽_q[[u]]`; and the
    completed local ring at an end (1.1(c)).
  - The design must choose that set and say that the headline is stated in the README only.
- **Identification gap.** The library's groups (`AGp`), families and Néron models (`N.G`) are its
  own objects. T1 routes reach the tree's objects only through DIV-II §1.1, which nothing proves.
  The statuses must say so, as in Parts I and V.
- **Size and status.** About sixty clauses. Layer 3 is T2: exact statements with the Lean's steps
  and the Lean's arithmetic side conditions. The only text behind §§4–7 is the unrefereed formal
  library. The design must keep each statement exact and each route an outline naming what each
  step takes, and must not present T2 routes as complete proofs.
- **Choice-dependence.** Without G1, the deep condition and the constant of the headline depend on
  `Classical.epsilon` choices (C4). Consumers that compare deep conditions across depths
  (FunctionFieldLeadingTermsPartII) need the slack fixed once, as filed.
