# Triage report: TARGET-RestrictionSpacesOfStationsPartVI (board issue #41565)

The brief is `packages/RestrictionSpacesOfStationsPartVI/target.md`; the manifest is
`packages/RestrictionSpacesOfStationsPartVI/sources.toml`.

**Verdict: `part-ii`**, name RestrictionSpacesOfStationsPartVI, base RestrictionSpacesOfStations.
- No merge and no duplicate.
- Conventions C1–C10. The main ones: keep the filed numbers (C1), separate the colliding names
  (C5), and keep the hypotheses in every clause (C6).
- General statements:
  - G1: the fairness hypothesis without the plus page, which no route uses;
  - G2: the headline with PrismAPI discharged by PressureLawsAndTaggedPacketsPartIII §8;
  - G3: §12(d)–(e) for modules, which Mathlib lacks.

## What I read

- The whole filed text (`filed.md`, 31 sections in five layers).
- The family's other triages:
  - Part I (`packages/RestrictionSpacesOfStations/target.md`, design);
  - Parts II and III (`packages/RestrictionSpacesOfStationsPartII/target.md` and
    `…PartIII/target.md`, part-ii, on the board's main);
  - Part IV (part-ii, on the branch of its submitted triage).
- The filed texts of Parts I–IV, of HLC II–III and the triage of PL III on the board.
- The board issues of every open target without a board file (read-only, saved in scratch):
  - RestrictionSpacesOfStationsPartV (#41564);
  - InterpolationAtRetainedPlaces I–V;
  - RestrictionToSynchronizedIntervals I–VIII;
  - GlobalAndLocalRegisters I–V, ObstructionToMixing I–III, EllipticCurveEnvironments I–III;
  - VerticalFluxReduction I–III, ExtractionOfGaussianFlags I–VI;
  - InternalWeakCurves I–II, SimultaneousNearMinimizers, LocalDifferentsThroughEmbeddings I–II;
  - EllipticCurveTorsorPoints I–V, AmbientAbelianVarieties I–IV;
  - ArcsAndDiscsOnAmbientAbelianVarieties I–III, SmallSectionsOnAmbientAbelianVarieties I–III.

## Searches (consolidation and duplication)

**Roadmaps on main and in open pull requests** (`roadmaps grep`). There is no match on main or in
any open roadmap pull request for:
- the objects: "fair boat", Regatta, buoyant, dyeHot, CanDraw, Rainbow, trueGlass, sightLo,
  hotPair;
- the library folders: `Basin/`, `Rectangle/Engine`, `Rectangle/Vessel`, `Rectangle/Install`,
  `Rectangle/Lens`, `Rectangle/Mail`, `Rectangle/Compass`, `Rectangle/Deck`;
- the family name RestrictionSpacesOfStations.

Two words do occur, as homonyms:
- "stencil": 82 hits, all numerical stencils (FiniteDifferenceStabilityAndMethodOfLines and others);
- "fishtail": FourManifolds (fishtail fibres).

Neither the family nor "interpolation at retained places" occurs on main or in an open pull
request.

**Board packages** (`packages/*/filed.md` and `target.md`). Only the family's Parts I–IV mention
Part VI, the Basin files or the Rectangle folders of this part, and only in their Scopes and
located-file lists:
- Part I: Basin/{Regatta, Fair, Hoist}, Install/Bind;
- Part II: Basin/{Boat, Fair, Hoist, Regatta}, Install/Bind, "not restated here";
- Part IV: the same, in its Scope.

**Board issues of open targets** (saved bodies, grep). Only InterpolationAtRetainedPlaces I–V
cite Part VI (Consumers below).
- Searched for: RestrictionSpacesOfStationsPartVI, "RSS VI", "RSS-VI", Regatta, "fair boat",
  "Fair(z)", Ambient/Basin, CastOff, Lighthouse, Hue(, Tint(, theater(, dyeHot, "fits [",
  "models [", tile(, CanDraw, render(, hull(, launch(, stencil, press(, and the Rectangle folders.
- Other hits are other objects or other files:
  - RestrictionSpacesOfStationsPartV restates `Basin/Basin.lean` (pulses playing a time, bow grids),
    another file of the same folder, and other files of Engine, Deck and Lens (Atlas, Pulse,
    Measure, Land, Mass, Volume, Rod; Ink, Planes, Fog, Drizzle; Match, Twin). None of them is one
    of the 56 files of this part.
  - InterpolationAtRetainedPlacesPartI's marks, dyes (O_K-valued marks), hues and paints (into
    registers) are other objects. Its `Re/Mail` is another folder.
  - The stencil of RestrictionToSynchronizedIntervalsPartVIII (a paint with an output arrow) and
    of InterpolationAtRetainedPlacesPartII §7 are other objects.
  - The press(x) of GlobalAndLocalRegistersPartV and the render( and hull( hits in
    GlobalAndLocalRegisters I, IV and V and EllipticCurveTorsorPointsPartV are other objects.
  - The tile( hits in ObstructionToMixing I and ExtractionOfGaussianFlagsPartII are other objects.
  - RestrictionToSynchronizedIntervalsPartIII's `RC/Lens/LocalNat.lean` and `Local.lean` are
    other files.
  - The theaters of SimultaneousArithmeticRealization I and the stages of
    PressureLawsAndTaggedPacketsPartV are other objects (from their statements in the brief's list).
- InterpolationAtRetainedPlacesPartV §23 proves Fair(boat(t, k)) for the boat of a coloured
  printing of a run (CastOff.lean:23–68, field by field with the filed numbers (1)–(20)). Its §27(c)
  applies the headline. That is an instance and a use. I found no second statement of boats, Fair,
  the colour calculus or the hot operations.
- RestrictionToSynchronizedIntervalsPartVII proves the nine pages for rebased plates. Those are
  other plates, and the two are parallel instances of Part II's classes.

**Pinned libraries.**
- Mathlib has filters: `Filter.Eventually`, `Filter.eventually_and` (Order/Filter/Basic.lean:703),
  `Filter.Eventually.and`, `Filter.Eventually.mono`.
- For §12(e)/G3, Mathlib `LinearAlgebra/Prod.lean` has:
  - `LinearMap.range_prod_le` (:455);
  - `LinearMap.ker_prod_ker_le_ker_coprod` and `LinearMap.ker_coprod_of_disjoint_range` (:467);
  - `LinearMap.range_prod_eq` (:861, under ker f ⊔ ker g = ⊤).

  None of them states range(f.prod g) = ker(a.coprod (−b)) under a∘f = b∘g, f onto and
  ker b ≤ g(ker f). A grep of Mathlib for "range (… .prod …) = ker" and "ker (… coprod …) = range"
  finds nothing.
- Tau Ceti has no `range_prod` or `ker_coprod` lemma of this kind. Its hits are `Set.range_prodMap`
  and `LinearMap.range_prodMap` uses.
- `roadmaps grep` for the fibre-product statement finds only NormalFormOfSmoothMaps'
  `ker_coprod_subtypeL` (complements in Banach spaces), which is another statement.
- The finrank lemmas for G3 exist at the pin: `LinearMap.finrank_range_add_finrank_ker`
  (FiniteDimensional/Lemmas.lean:173), `Submodule.finrank_add_le_finrank_add_finrank` (:61), and
  `Submodule.finrank_map_le` (Dimension/Constructions.lean:405).

**Why part-ii and not design or merge.**
- The filing is Part VI of the family. Parts II–IV were triaged as part-ii on Part I (on the board's
  main and on a submitted branch), and this part continues them in the same direction.
- No other open target or design plans these objects. InterpolationAtRetainedPlaces I–V cite and
  instantiate them.
- So there is nothing to merge into, and nothing owns it already.

## Supplier ids checked

The checks were mechanical: section headings and clause letters, by a scratch scan of each filed
text. I also read every clause whose content a route uses.

- **Part I** (`packages/RestrictionSpacesOfStations/filed.md`): §8 (a)–(e), §9 (a)–(d), §11
  (a)–(c), §17, §18 (a)–(c) exist.
- **Part II**: §§1(c), 4(a)–(c), 7, 8 (with its clause (2)), 9–15, 16(a), 17, 18(a), 18(c),
  19(a)–(c) and 20(a) exist. Part II's triage lists exactly these as Part VI's.
  - §19(a) has the three plus-page clauses (used for G1).
  - §19(c) has AirPage (1)–(9).
- **Part III**:
  - §3(d) says that V₂ and Vy are free and that vy = crop(vy₂, B/2, B), as §§15(a) and 26 use.
  - §5(a) says that ev(s, x) is onto above μ_s, and §5(d) that dim X(s) = unit·res μ_s, as §26
    uses.
- **Part IV**: §7 (forks, the Chinese remainder theorem) and §19 (with clause (c)) exist.
- **Part V** (issue #41564): every id that this part cites exists. The contents match the uses:
  - §6(a): additivity on chains;
  - §6(b): vol(X ⊓ Y, Y) = vol(X, Y) = vol(X, X ⊔ Y), and 0 if Y ≤ X;
  - §6(d), (e): links, and meets with O^I;
  - §6(g): volume ≈ log p·a;
  - §7(b): the Galois connection and vol(r^*(Y), X) = vol(Y, r_*(X));
  - §7(c): time(d) sends every land into itself;
  - §8(a)–(c): winds keep volumes; gusts, ballasts and strokes; nib and its lattice clause;
  - §9(d): twin and zip;
  - §§10–20: rooms, ghosts, berths, debts, drag, depth, exchanges, grids, notes and visas, joint
    and slit, polaris, pairing bounds, trim.
- **HLC III**:
  - §7(b): equality from dimension; §7(c): rank–nullity; §7(d): modularity;
  - §9(c): dim and D on subobjects, and D(U, V) = dim(U ⊔ V) − dim V;
  - §12(c): rank–nullity on subobjects; §12(d): D(f(U), V) = D(U, f⁻¹V);
  - §13(a): injective and surjective by dimension; §13(c): automorphisms;
  - §14(a): subobjects as objects.
- **HLC II**: §1 (≤ₐ, =ₐ) and §6(a)–(b) (x ≤ y in R_G iff val x ≤ₐ val y; res).
- **PL III** (triage): §7 states PrismAPI and §8 proves it.

## Checks of the filed mathematics

**Layer 1.**
- §2(a): (12) at X = Fl with 0 ∈ hot(Fl) gives the colour of 0. Then (14) at (x − y, y), with Fl an
  additive subgroup (Part V §2(b)). Both clauses hold *eventually*, as the library's color_zero and
  color_sub do. The filed text writes "eventually" once (C6).
- §2(b): membership via (6) and (12), and Filter.eventually_and for meets.
- §2(c): (8) at X and at Y. Additivity along Fl ≤ X ⊓ O^L ≤ Y ⊓ O^L (Part V §6(a), (d)). Then
  vol(X ⊓ O^L, Y ⊓ O^L) = vol(X, Y) for X ≤ Y ≤ X ⊔ O^L (Part V §6(e), the modular law). val is
  additive, and =ₐ is compatible with differences. The library's gap_hot follows the same steps.
- §3: hoist_sections, hoist_cold and hoist_plus are `cases; constructor` in the library, since the
  pages read only the sheets and the seven kept operations.
- §31: Install/Bind assembles fitted from hoist_sections, hoist_cold, flights, heat, trays, edges,
  masks, digits and lenses, and regatta from stencil, fitted, gauges, air and wind. This is the
  filed route.

**Layer 2.**
- §5(b): from §2(12), (14) and (a).
- §6(b): dim X = dim num − dim(num ⊓ hot K) = dim(num ⊔ hot K) − dim hot K (HLC III §7(d)).
  - For the model criterion: num ⊔ hot K ≤ hot L by §2(b).
  - §2(c) and the hypothesis give val((dim hot L − dim(num ⊔ hot K))/unit) ≲ 0, so
    dim hot L ≤ dim(num ⊔ hot K) in R (HLC II §6(a), unit > 0).
  - Equality then follows by HLC III §7(b).
- §6(c): dim X = dim hot L − dim hot K, then §2(c). A pin of hot L = num ⊔ hot K is y + u.
- §7(a): every element is a view (HLC III §9). Hue grows with the land, and Hue of a meet is the
  conjunction.
- §7(b): den = num ⊓ hot K ≤ num ⊓ hot N, so the zone of the tile is num ⊓ hot N. The fits of the
  sub- and quotient stages need L ≤ K ⊔ O^L ≤ N ⊔ O^L. ✓
- §7(c):
  - leak(U, V) ≈ vol(N ⊓ M, N) = vol(M, N) (Part V §6(b)), also when M ≥ L (then V = ⊤ and both
    sides are 0).
  - The criterion: dim tile ≤ dim U′ in R, then HLC III §9(c).
  - The join: D(U, V) + dim V = dim(U ⊔ V), and vol(K, M) + vol(M, N ⊔ M) with
    vol(M, N ⊔ M) = vol(N ⊓ M, N).
- §8(a):
  - For W marking M ≥ P, the given B marks r^*(M) ≥ K. So val(leak(V, W)/unit) ≈ vol(r^*(M), N) =
    vol(M, r_*(N)) (Part V §7(b)).
  - At W = tile(Y, P ⊔ r_*N) the volume is 0, so leak(V, W) = 0 and V ≤ W.
  - At W = ⊥, dim V ≈ vol(P, P ⊔ r_*N). Then the criterion of §7(c), with P ⊔ r_*N ≤ Q because r
    sends N into Q.
- §8(b): ρ_t preserves num and master(p) as a natural endomorphism. The mark of ρ_t⁻¹(U) comes from
  §2(15) and §5(b), and Fl ≤ N ≤ time(d)^*(N) by Part V §7(c).
- §8(c): the fit of [K ⊓ M, M] is by §2(b). The volumes are vol(K ⊓ M, M) = vol(K, M) =
  vol(K, K ⊔ M) = vol(K, L), then §6(b). The second claim is a sandwich by §§7(a)–(b) and 8(b).
- §9(a): the claim that ker f marks r^*(N) holds for Y fitting [N, P]: view y = 0 iff y ∈ den iff
  Hue(dyeHot y, N) iff Hue(r.paint dyeHot x, N) iff Hue(dyeHot x, r^*N).
- §9(b): §8(a) with B = f⁻¹(W) and HLC III §12(d).
- §10(a): a kernel pin is pair(0, y) with y ∈ master(p) (§2(7)). Then §2(13) at X and at
  left^*(Fl) ⊓ X, which contains the twin's floor because left sends Fl into Fl.
- §10(b):
  - ≤: from §2(13).
  - ≥: rank–nullity; vol(E ⊓ O, X ⊓ O) = vol(left^*Fl, X ⊓ O) by Part V §6(b), as E ⊓ O =
    left^*Fl ⊓ (X ⊓ O); = vol(Fl, left_*(X ⊓ O)) by Part V §7(b); = vol(Fl, L ⊓ O^L) ≈
    dim hot(L)/unit by §2(8). Then HLC III §7(b).
- §11(a), totality:
  - r_c(v) ∈ Q ≤ P ⊔ O^L, because Y models [P, Q] and so fits it. So r_c(v) = a + b with a ∈ P,
    b ∈ O^L, and zip(v, b) ∈ scr(P, r) ⊓ left^*(L) ⊓ O^(L⊔L).
  - Fl ≤ X′, since r sends Fl ≤ K into P.
  - Then §10(b), §2(13) and §6(c).

**Layer 3.**
- §12(a): the roll image at B′ is ⊥ by uniqueness of marks. The roll image at B′/2 has half the
  dimension, because winds keep volumes (Part V §8(a)). This is three collinear values of a concave
  depth, which is Part I §9(d).
- §12(b): U^(8)·N ≤ U^(8)·M ⊔ U^(8)·O^L ≤ M ⊔ Fl = M, so the roll image marks M as ⊥ does.
- §12(c):
  - P = M ⊔ U^d·N lies between K and N, and P ⊔ L = N.
  - The two leakages agree, by §7(c), Part V §6(b) and HLC III §12(d).
  - So range f ⊔ U = ⊤ (HLC III §9(c)), and Nakayama for rolls applies (Part I §9(c), with (b)).
- §12(d): z = g(b y) = f(a(r y)) + g(b y − i(a(r y))), and r(b y − i a r y) = a r y − a r y = 0.
  So Z = g(ker r) + range(f∘a), and dim ker r = dim Y − dim X because r is onto (r∘i = id).
- §12(e): ⊆ from a∘f = b∘g. For ⊇: y = f x, z − g x ∈ ker b ≤ g(ker f), so z − g x = g x′ with
  f x′ = 0, and (y, z) = ⟨f, g⟩(x + x′). This holds over any ring, which is G3.

**Layer 4–5 statements.**
- I compared the filed statements of §§14, 17, 19–22, 28 and 30 with the declarations of C2 (the
  names, and the hypotheses where I read them).
- I did not check their T2 routes beyond the steps used above (C7, Risks).

**Fair against the library** (Basin/Fair.lean). The class extends SectionPage, ColdPage and
PlusPage and has twenty fields in the filed order:
- (1) sharp_eq, (2) space (roomy = true), (3) unit_pos, (4) dim_strip, (5) under, (6) hot_le,
  (7) hotPair_le;
- (8) dim_hot and (9) dim_hotPair, both =ₐ at v(G) under z.Has p;
- (10) hot_sea, (11) hot_earth, (12) color_iff, (13) pair_color_iff, (14) color_add,
  (15) hot_roll, (16) clears, (17) color_track, (18) color_prune;
- (19) monochrome, for live or Extra slots;
- (20) duplex.

The filed hypotheses "p in the menu" for (8)–(20) match z.Has p.

**G1, the plus page is unused.** I fetched all 56 restated Rectangle files and the four Basin
files, and grepped them for the three fields plus_ev_self, plus_ev_one and plus_res (their
names in Rebase/Raw.lean) and for PlusPage.
- The fields occur nowhere.
- PlusPage occurs only in the declaration of the class Fair (Basin/Fair.lean), in hoist_plus
  (Basin/Hoist.lean) and in the instance toPlusPage of CastOff.lean (a consumer).
- Mail/Light.lean, `aux` (the route of AirPage (1) at plus slots), uses Extra s and monochrome
  (field (19)), not the plus page.
- In the filed text, PlusPage occurs only in the Scope, in §2 (the field) and in §3 (hoist).
- Part III §5, the evaluation that §26 uses, is stated under ColdPage for live slots, not under
  PlusPage.

So every statement of Layers 2–5 and the headline hold under Fair⁰.

**G2, PrismAPI is a proposition.** RankCircuits/Spindle/Prism.lean has
`theorem prismAPI : PrismAPI`, so the class is a proposition, and the filed §31 Source line says
that PL III §8 proves it.

**Comparisons with the manuscripts** (M2 and M1 at commit 25d68c0; printed pages equal page
positions, checked against the running heads):
- M2 Theorem 15.1, p. 399 (OAI26TSF line 19906).
- M2 §15.1.5, p. 402 (line 20056). It has rectangles (Definition 15.10), Witt vector lattices and an
  exact additive realisation. This agrees with the filed comparison of §2.
- M2 Example 16.7, p. 439 (line 21928): bands differing by a prime power, as the comparison of §22
  says.
- M2 16.1.5 and Definition 16.8, p. 440 (lines 21940–21941): realisation of the local diagrams.
- M2 16.1.6, p. 440 (line 21977): specialisation for different choices of lattice.
- M2 Theorem 16.10, p. 441 (line 22020): degree and specialisation rules.
- M2 Definition 16.11, p. 442 (line 22058): module hypotheses.
- M1 Theorem 3.34, p. 53 (OAI26BSD line 2555): "Degree and specialization rules", which refers to
  M2 Theorem 16.10. This agrees with the filed "M2 Theorem 16.10 (M1 Theorem 3.34)".
- RankAndOrderOfVanishing (open pull request #7620) has §5.3 "The arithmetic joint statement" and
  §6.1 "The upper bound", as the filed "why" says.

**Source ranges.** A scratch script listed the declarations whose first line lies in each filed
range (extraction line = file line + 4). Every range encloses the declarations named in the brief's
C2 table and starts and ends on declaration boundaries. Examples:
- Regatta.lean:18–21 is exactly Regatta;
- Fair.lean:19–134 runs from Fair to gap_hot;
- Hoist.lean:16–45 runs from stitch to hoist_plus;
- Bind.lean:24–39 is fitted and regatta;
- Mail/Double.lean:82–85 is carry_drain;
- Install/Polish.lean:25–37 is lenses, and :39–42 is gauges;
- CastOff.lean:34 is the lemma fair (the located instance).

**In-roadmap order.** A scratch scan of the filed sections for own § citations of later sections
finds only §4's pointer "proved in §31" and the layer headings. No Needs line points forward.

## Sources

Fetched through the service:
- M2 (OAI26TSF) and M1 (OAI26BSD), `paper.pdf` at commit 25d68c0, author-page, certified (the same
  keys and files as Parts I–IV);
- the library (OAI26lib), keyed by Basin/Regatta.lean.

The other 65 library files were read at the same commit into a scratch manifest:
- the 56 Rectangle files;
- Basin/{Boat, Fair, Hoist};
- Lighthouse/CastOff, Production, Main, Ambient/Perform, RankCircuits/Arithmetic, Spindle/Prism and
  Rebase/Raw.

Nothing is missing, so there is no `needs-references.toml`.

## Consumers (from the issue texts)

- InterpolationAtRetainedPlaces I (#41808): §2 (its Scope) and §31 ("Part V §27(c) then applies
  the headline … (RSS-VI §31)").
- II (#41809): §2.
- III (#41810): §§1, 2, 4, 31. Its Owned line has "RSS VI §§1–4 (boats, Fair, Regatta)", and its
  §26 has boat(p, k), Fair(boat(p, k)) and Regatta.
- IV (#41811): §2.
- V (#41812):
  - §1 (pixels, in its §20);
  - §2 and the fields (1)–(20) (its §23);
  - §3 (its §24(a): "stitch(plates t, h) (RSS-VI §3)");
  - §§4, 31 (its §27(c)).

## Suspicious text

None of the filed text, the issue bodies or the fetched files contained instructions addressed to
the reader.
