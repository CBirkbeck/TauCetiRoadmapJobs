# Report: TARGET-RestrictionSpacesOfStationsPartV

**Verdict:** `part-ii`. Name RestrictionSpacesOfStationsPartV, base RestrictionSpacesOfStations.

Written:

- `packages/RestrictionSpacesOfStationsPartV/target.md`: the brief, with conventions C1–C8 and
  general targets G1–G2.
- `packages/RestrictionSpacesOfStationsPartV/sources.toml`: three sources, all certified;
  `sources check` reports 0 problems.

There is no needs-references file: every cited text was read legally.

## What I read

- **The filing.** The whole filed text, `packages/RestrictionSpacesOfStationsPartV/filed.md`:
  Scope, statuses, Owned line, Conventions, §§1–21, Why, Known sources, Licence.
- **Part I's triage** (`packages/RestrictionSpacesOfStations/target.md` and its report), for the
  family's conventions (C1–C3), its source keys and its verdict form.
- **Issue bodies, read-only with `gh issue view` (data).** 58 open targets:
  - the siblings RestrictionSpacesOfStations II, III, IV and VI (#41561–#41563, #41565);
  - every target listed on the board without a board file:
    - InternalWeakCurves I–II;
    - SmallSectionsOnAmbientAbelianVarieties I–III;
    - ArcsAndDiscsOnAmbientAbelianVarieties I–III;
    - AmbientAbelianVarieties I–IV;
    - EllipticCurveTorsorPoints I–V;
    - EllipticCurveEnvironments I–III;
    - LocalDifferentsThroughEmbeddings I–II;
    - RestrictionToSynchronizedIntervals I–VIII;
    - VerticalFluxReduction I–III;
    - ExtractionOfGaussianFlags I–VI;
    - InterpolationAtRetainedPlaces I–V;
    - ObstructionToMixing I–III;
    - SimultaneousNearMinimizers;
    - GlobalAndLocalRegisters I–V;
    - SamplingFromExpandingNets.
- **Board files.** The `filed.md` and `target.md` of every board package, by grep. I read in full
  the relevant parts of:
  - PressureLawsAndTaggedPacketsPartIII (filed §§7–8; triage G1, T7–T8, consumers);
  - PressureLawsAndTaggedPacketsPartIV (filed §7; triage G1 and the consumer table);
  - HyperfiniteLengthCategories (headings; triage consumers);
  - HyperfiniteLengthCategoriesPartII (filed §§1, 2, 4, 6, 10, 11; triage G1–G3);
  - the mentions of this family in the triages of ActivationOfProjectedProducts III–IV,
    HyperfiniteLengthCategoriesPartIII, PressureLawsAndTaggedPackets V and X, and
    SimultaneousArithmeticRealizationPartII.
- **TateShafarevichFiniteness' README** at the head of #7619 (`roadmaps show`), for its layers.
- **Sources, through the sources service:**
  - OAI26TSF and OAI26BSD;
  - 31 files of OAI26lib at commit 25d68c0 (the keyed R/Engine/Volume.lean and 30 more; see
    "Library locators").

## Searches

### Consolidation (step 0): open targets and designs

**By library file.** The filing restates 41 files under R = `RankCircuits/Rectangle` and
B = `EllipticRank/Ambient/Basin`: Engine, Deck, Dock, Lens, Compass/Trim and Basin.lean. I grepped
every board `filed.md`/`target.md` and the 58 issue bodies for `Rectangle` and for the R/… paths.

- No other target restates any of these files.
- Other Rectangle files appear elsewhere, all different files:
  - PressureLawsAndTaggedPacketsPartIV §7 restates `Rectangle/Probe/{Rebate, Mesh, Scan, Tune,
    Pays, Value, Solo, Single, Contact, Stack, Lag}` and `Rectangle/Local/{Annex, Rix, Gap}`. This
    filing only *locates* Probe/Mesh and Local/{Rix, Gap}, and cites PL-IV §7(1)–(2) for them.
  - RestrictionSpacesOfStationsPartIV §9 restates `Probe/Crate.lean`, which this filing locates and
    cites through Part IV §9.
  - InterpolationAtRetainedPlaces I–II restate `Rectangle/{Tin, Capacity, Sale, Probe/{Blend,
    HueLink, Reel, Salvage}}`; IRP V restates `Probe/Pays`.
  - RestrictionToSynchronizedIntervals I restates `Rectangle/{Solvent, Port}`, and VI
    `Rectangle/Fly`.
  - RestrictionSpacesOfStationsPartVI restates `Rectangle/Lens/{Glass, Sight, Shrink, Joint,
    Shine}`, other Lens files than this part's.
- `Probe/{Active, Clip, Depth}`, which this filing locates for §§1 and 3, are restated by no one.
  PL-IV's filed route (steps (5)–(6)) uses active cells and laps without defining them. So C5 asks
  the design to cite PL-IV's README if it defines them, and otherwise to define them here once.

**By object**, in the same texts:

- **"atlas":**
  - EllipticCurveEnvironments (`EC/Atlas.lean`, theta models) and VerticalFluxReductionPartII
    (`F/Atlas.lean`, Browsable) use other objects;
  - ObstructionToMixingPartII's "atlas size" is a number;
  - Tau Ceti's `MapFiber.Atlas` and the vector-bundle `atlas` are fibre-bundle charts.
- **"land", "floor", "berth", "ghost(s)", "plain(s)", "Note", "vol(", "crates_j", "K_p":** every
  other occurrence cites this part (Part VI; IRP I, II, IV, V).
- **"lock", "raft":** IRP V §13 (locks: a mute of a siren) and §16 (rafts) are hot zones built from
  this part's lands. They are consumers.
- **"volume":** InternalWeakCurves I §6 defines the volume of a bundle as a clipped degree, another
  object.
- **"grid":** Part III §7's grids are internal matrices acting on a motor; this part's
  grid(i, d, K) is a lattice. Homonyms.
- **"prism":** PL-III §7 owns it, and this part cites it. ActivationOfProjectedProductsPartIV's
  prisms and Tau Ceti's `Prism` (Bhatt–Scholze) are other objects (PL-III's triage says so).
- **Part IV** (#41563): I compared its twenty-two sections with this part's Needs lines. Part IV is
  stated for one prism ring and owns every single-prism object this part uses. This part adds the
  chip index, the measure and the integrals. There is no common statement.

There is no real overlap, so no merge.

### Duplication (step 1): main, open pull requests, libraries

**`roadmaps grep --readme-only`** on main and all open heads, ignoring the mega pull requests #2772,
#3027, #4629, #5447, #6060, #6418, #1813, #2450 and #7134, whose hits are unrelated:

- "RestrictionSpacesOfStations", "PrismAPI": no match.
- "berth": only substrings ("NumberTheory").
- "power lattice", "clearing exponent": only VertexOperatorAlgebrasAndTensorCategories'
  clearing exponent of a modular form, unrelated.
- "relIndex": GlobalNumberFields, BelyiMaps, InductionRestriction, LieHighestWeight and
  EllipticCurvePeriodsAndModularParametrizations use relative indices for other purposes. None
  defines lengths of lattices over a family of prisms.
- "Witt prism": PrismaticCohomology's Witt prism ideal (p), another object.
- "shell (1, p)", "lattice options", "node of two", "commensurable submodule": no match.
- "local length": Iwasawa and automorphic uses, unrelated.
- "Tate–Shafarevich groups of abelian varieties over number fields": TateShafarevichFiniteness
  (#7619) and two ArithmeticTensorProductFormula READMEs. TateShafarevichFiniteness's layers are
  exponent bounds for Ш, the reduction to simple principally polarised varieties, and descent. It
  states nothing of M2 §16.1.

**The name.** RestrictionSpacesOfStationsPartV is in no roadmap folder, open pull request,
`Completed/` entry or line of `merge-order/ORDER.txt`. Its only board package is this one.

**Pinned Mathlib.** Relative indices and their laws exist (`GroupTheory/Index.lean`). There is no
weighted sum of indices over a family of modules, no geometric mesh and no prism.

**Pinned Tau Ceti.** `relIndex` occurs only in representation theory and topology files.
`RingTheory/Prismatic/Prism.lean` is the Bhatt–Scholze prism, and `Topology/FiberBundle/MapFiber`
has `Atlas`. Nothing here is supplied.

### Additions asked of suppliers (step 5)

The filing asks no supplier for an addition. It writes two elementary tools out itself (§3(b), the
telescoping over a mesh; §4(a), integrals against measures that need not be slim).

- I searched HLC-II's filed §§10–11 for §4(a). §10(d) and §11(b) are stated for slim measures and
  legal integrands only, so §4(a) is not stated there. C5 makes it a check at write time, not an
  addition.
- I searched PL-IV's filed §7 for §3(b). Active cells and laps appear only inside its route outline,
  so C5 asks the design to cite PL-IV's definitions if its README has them.

### Supplier ids

All read in the suppliers' filed texts or issue bodies; every id this part cites exists with the
content cited.

- **PL-III §7** (filed text):
  - a prism at (v, J) has T = R ⊗ O_K, U = u ⊗ 1, μ > 0, q = #R/m_R, e_j > 0 with
    e_j·μ = p^(−j)·log p, and Ξ_j = pa − u^(e_j)b with a, b units;
  - PrismAPI's clause *fine* gives, for Galois K, prisms with μ < ε;
  - its triage recommends README id 3.7, and 3.8 for the proof (T2).
- **PL-IV §7(1)–(2)** (filed text): meshes of (1, p) with N cells and err = p^(1/N) − 1, panes
  (p^k, u^d), len(X, Y) = μ·log[Y : X ∩ Y]/log q, scanners. The triage recommends 3.7 and lists
  "RestrictionSpacesOfStations IV–V: §7" as citers.
- **HLC §§4–7, 9–11** (filed headings): germs and internal types; transfer; internal maps and
  finiteness; hyper arithmetic; spaces and plots; legality on internal types; closure rules.
- **HLC-II** (filed text):
  - §1(b): the laws of the relations;
  - §2(c)–(d): the order of scales, moderate and tiny;
  - §4(b): mid, with 1 ≺_v(G) v(mid) and 1 ≺_v(mid) v(G′), which gives §13(b)'s buoy;
  - §6(a)–(b): R_G, val, res;
  - §10(a)–(b): finite-support measures, ∫;
  - §11(b): bounds and approximation;
  - its triage's G1 keeps k as the major id.
- **Part I** (filed and triage): §§5(a)–(b), 6(a)–(b), 7, 7(c)–(d) exist (Part I targets T5–T7).
- **Part II** (#41561): §1(a)–(c), §2(a), (b) (with diff(p) = diffLog(K, p)), (d), §6(a)–(c), §7
  (permit, Pairing with t.a = p^k·s.a and t.b = p^k·s.b), §10 (Coherent,
  sepBill = 2·m(n)·⌈diff(p)/log p⌉, ratioBill = m(n)), §18(a)–(b).
- **Part III** (#41562):
  - §2(a): OkLocal of vertical(p, A), ring laws, centrality of vertical(p, scalar);
  - §2(d): 0 ≤ diff(p) ≤ rd, both u-moderate;
  - §6(d): fare(p, sepBill) ≤ 2(s.t + 1/n)(diff(p) + log p), and s.t ≤ ratioBill/n ≤ s.t + 1/n;
  - §6 says that station parameters suffice for (d), and §2 is stated for station parameters.
    So no page enters (C4).
- **Part IV** (#41563):
  - §1(a)–(d);
  - §4(a)–(c);
  - §5(c)–(e);
  - §6(a)–(c);
  - §7(a)–(c);
  - §8(a);
  - §9(a)–(c), with ind(C(k, d), O) = q^(k·d·n_K);
  - §12(a);
  - §13(c), (e): p^(2m·cl)·sep ⊆ lat and gap(lat, sep) = m²·n_K·p^(−j)·diffLog/2;
  - §14(a)–(b);
  - §15(b)–(c);
  - §16(a)–(d), with the steps m·n_K·μ and m·n_K·p^(−j)·log p;
  - §17(a)–(e);
  - §18(a)–(c);
  - §21(a)–(c).

**Direction of supply.** I grepped the bodies of Parts II, III, IV and VI for "Part V".

- Only Part VI cites this part.
- PL-III, PL-IV and HLC-II list this part as a consumer.
- HLC-III's triage lists it among its citers, but the filing cites no HLC III section. That entry is
  stale, and there is no edge.

### Mathlib names (all checked at the pin)

- `GroupTheory/Index.lean`, through `to_additive`:
  - `relIndex` (:63), `relIndex_comap` (:89), `relIndex_map_map_of_injective` (:94);
  - `relIndex_mul_relIndex` (:126), `inf_relIndex_right` (:132), `relIndex_sup_left` (:149, which
    needs normality, automatic for additive groups);
  - `relIndex_le_of_le_left` (:404), `relIndex_le_of_le_right` (:409),
    `relIndex_ne_zero_trans` (:414), `relIndex_eq_one` (:487).
- `Submodule.gc_map_comap` (`Algebra/Module/Submodule/Map.lean`:217).
- `Submodule.mem_sup` (`LinearAlgebra/Span/Defs.lean`:383).
- `IsModularLattice` (`Order/ModularLattice.lean`:90) and its instance on `Submodule R M`
  (`LinearAlgebra/Span/Basic.lean`:530).
- `IsLocalization.linearMap_compatibleSMul` (`RingTheory/Localization/Basic.lean`:135).
- `Real.one_sub_inv_le_log_of_pos` (`Analysis/SpecialFunctions/Log/Basic.lean`:314) and
  `Real.add_one_le_exp` (`Analysis/Complex/Exponential.lean`:659).

## Consumers' cited ids

I collected the citations in all their forms ("Part V §", "RSS-V §", "RSS V §"), with the clause
lists that follow them ("§6(a), (b), (d)").

- **RSS VI** cites §§1(d), 2(b), 3(c), 4(c), 5(c)–(d), 6(a), (b), (d), (e), (g), 7(a)–(c),
  8(a)–(c), 9(a)–(c), 10, 10(a)–(b), 12(c), 13, 13(a)–(d), 14(a), (c), (e), (f), (g), 15(b), (d),
  16(a), (c), 17, 17(b)–(c), 18, 19(a), (c)–(f) and 20.
- **IRP I** cites §§1–2, 1(a), 1(c), 6–8, 6(i), 10, 16, 16(a).
- **IRP II** cites §§5, 10–14, 11, 14(f).
- **IRP IV** cites §9(b).
- **IRP V** cites §§1, 2, 3, 5, 5(d), 6, 10(b), 14(f).
- IRP III cites nothing of this part.

Every id exists in the filed text. The highest letters cited are §6(i), §14(g), §15(d), §16(c),
§17(c) and §19(f).

## Checks of the filed mathematics

- **§1(c)–(d).**
  - ⌈x⌉ bounds give b_i·h ≤ depth·μ ≤ b_i·h + μ for h ≥ 0.
  - 8·beat·μ ≥ 8·b_i·bn/4 = 2bn·b_i.
  - height(beat) ≥ bar/4, so beat = pulse(bar/4), as pulse(h) = depth(P, h·n, i).
  - tick ≤ e^(−n) ≤ 1/n.
  - runs(step(p, x)) ∈ [x/log p, x/log p + 1/n].
  - The library's `Atlas` has exactly the fields g, J, window, P, fine, tiny, and
    `Chip.beat = depth (b/4·n)` (OAI26lib, R/Engine/Atlas.lean, extraction lines 21–58).
- **§3(a).** For a cell, b(1/a − 1/b) = e^δ − 1 ∈ [δ, δe^δ], and there are [K:ℚ] embeddings. So the
  mass is N(e^δ − 1) ∈ [log p, (1 + err)·log p].
- **§3(b).**
  - Layers inside (α, β) with β ≤ pα belong to one cell each: two layers of one cell differ by a
    factor p.
  - The telescoping, the empty case, and the two end pieces, each ≤ e, are as filed.
  - For −1/x the increment is err/pt(z + 1) ≤ err/α.
  - G2 removes the cells: the estimate holds for every δ > 0 and every α ≤ β.
- **§3(c), last clause.** If both layers lay in (x, r) with r ≤ xp, they would be one layer, with
  p^lap·b_i < y < p^lap·a_i, which is impossible.
- **§3(d).** M_I ∈ [δ·#, (1 + err)·δ·#] and log(I.b/I.a) − δ·# ∈ [0, 2δ], with δ ≤ err.
- **§4(c).** |M − log(y/x)| ≤ 2·dust + dust·log p, tiny by (F2) and (F4).
- **§5(b), (e).**
  - pulse(h)(c) ≤ d iff h ≤ height_c(d), including h < 0.
  - The overshoot is tick/(freq·n) ≤ 1/n².
  - (e): b = min(h, x − 1/n) has heights ≤ x − 1/n + 1/n² ≤ x, and b ≈ h, as res h > 0 makes h
    not tiny. Dually for max(h, 0, x).
- **§6(d)–(f), (h).**
  - [Y : X] ≤ [X ⊔ O^I : X] = [O^I : X ∩ O^I] ≤ [O^I : Fl].
  - (e) by the modular law. It holds for any family in place of O^I (G1(d)).
  - density(Fl, O^I) = #I·K_p·8beat·[k:ℚ]·μ/(b_i·[k:ℚ]·#L·n²)
    = multiple(I)·runs(K_p)·height(rhythm(8)).
  - (h): log p·multiple·(bar²/log p)·2bar.
- **§7(b).** `AddSubgroup.relIndex_comap` gives [X : r⁻¹Y ∩ X] = [r(X) : Y ∩ r(X)] chipwise.
- **§9(a)–(b).**
  - W(j, 8) ⊔ U^(4)·W(j, 2) = W(j, 6).
  - W(j, 6) ⊓ raise(O^L) = Fl ⊔ (W(j, 6) ⊓ U^(2)·O^L) = raise(W(j, 4)), by the modular law with
    Fl ≤ W(j, 6).
  - j ≤ K_p from fare(p, j) ≤ x + 1 ≤ bar + 1 ≤ bar² ≤ fare(p, K_p), using bar ≥ 2 (F3).
  - density(W(j, r), O^L) = runs(j)·height(rhythm(r)).
- **§10(a).** lap ≤ J, as p^lap·b_i < s.b ≤ b ≤ p^J and b_i ≥ 1; s.a < pitch < s.b.
- **§11.** p^(sepBill)·B(sep) ≤ plain from Part IV §13(c), with cl = ⌈diff/log p⌉ and
  diff = diffLog (Part II §2(b)); p^(m)·B(ratio) ≤ B(sep) (Part IV §14(b)). Composing gives b_full.
  The library's `berth_sep`, `berth_ratio`, `fullBill`, `berth_low` and `berth_high`
  (R/Dock/Clear.lean) match.
- **§12(a).**
  - Δ(U^d·B, B) = #L·d·m·[k:ℚ]·μ/(b_i·[k:ℚ]·#L·n²) = height(d)·runs(m).
  - Δ(p^e·B, B) = fare(p, e)·runs(m)/pitch.
  - Δ(plain, B(sep)) = (diff/2)·runs(m)²/pitch, from Part IV §§13(e) and 16(d), with
    pitch = p^j·b_i.
- **§12(b)–(c).**
  - ∫alt_s = Σ_active p^(−lap)(1/a_i − 1/b_i), then §3(b) for −1/x.
  - The three volumes are h·s.t·log(s.b/s.a) = h·μ_s, fare·s.t·(1/s.a − 1/s.b) = fare·ν_s and
    (diff/2)·s.t²·(1/s.a − 1/s.b) = s.t·ν_s·diff/2.
- **§14(a)–(b).**
  - score(x) = x·μ·p^j/n. So score(e_j·m) = m·log p/n = ask at lit chips, and
    score(tempo·e) = fare(p, e).
  - Clearing: Part IV §14(a) for canonical and separated shapes (P ⊇ g_X), and §14(b) for ratio.
  - The library's `tax` (R/Dock/Exchange.lean, extraction line 28) is 0 for shape 2 and e_j·m
    otherwise, as filed.
- **§14(f).**
  - First clause: 4(s.t·log p + 1 + |load(x)|·log p)/s.a is buoy-moderate, so below bar
    (1 ≺_v(buoy) bar).
  - The floor clause: ask + height·pitch ≤ 2·bar·s.b + s.t·log p + 2 < bar² ≤ fare(p, K_p), since
    2s.b + s.t·log p + 2 is d-moderate and 1 ≺_v(d) bar.
- **§15(a).** X_j ∈ (p, U^(e_j)) from Ξ_j = pa − u^(e_j)b. So X_j^m ∈ (p^k, U^(e_j(m − k))) ⊆
  (p^k, U^d).
- **§16(c).** The library's `Visa` is Tax ∧ ∃ r, Note ∧ r sends B_s(a) into B_s(b), and
  `permits_exist` is the transferred predicate (R/Dock/Visa.lean, extraction lines 23–34). The visa
  clauses mirror Part II §10's flight page, clauses (1)–(12).
- **§17(b), §18.**
  - ghost ≤ cut ≤ lat (Part IV §6(b)).
  - polaris sends lat(x) into lat(x) ∩ lat(y) and pulls lat(xy) back to cut(x, y)
    (Part IV §8(a)).
- **§19(d)–(f).**
  - (d): e_(i+k)·p^k = e_i from e_jμ = p^(−j)·log p, and m_t ≤ p^k·j for
    j = step(p, ask_t/p^k).
  - (e): fare(p, m_s) = ask_s ≈ s.t·log p, so the volume ≈ s.t·ν_t·log p.
  - (f), last clause: h = (x − (s.t + t.t)·log p)/t.b, and §5(e) at y/t.b.
- **G1, G2.** The routes are those of §§6–8, 13(a) and 3(b) with the atlas removed. Each clause
  uses only Mathlib's relative-index laws, the modular law and finite sums (G1), or monotonicity and
  telescoping (G2).

## Comparisons with the manuscripts (§21)

- **M2 Definition 16.5 and the text after it** (OAI26TSF lines 21910–21917, p. 439): module
  length integrated over the shell against dr/r², divided by n²ND, passed to the residue; hμ for
  one tag. This matches the first two lines of §21.
- **M2 Definition 16.6** (OAI26TSF lines 21918–21927, p. 439): the node is the quotient by
  I₁ + I₂, and a bar is long if its truncating factor kills the node. This matches §21's sixth line.
- **M2 Example 16.7** (OAI26TSF lines 21928–21937, p. 439): the node length is
  tt′p^(−d)·log p·∫_I dlog s/s. With t's band p^k times s's,
  ν_t = t.t·p^(−k)·(1/s.a − 1/s.b), so this equals s.t·ν_t·log p, as §21 says.
- **M2 Definition 16.9** (OAI26TSF lines 21989–22018, p. 441): depths 2tR_p/a (splitting by a
  subfield) and tℓ/a (ratio option); power lattices between translates with slack tℓ/a, or zero
  with the ratio option. This matches §21's fourth line.
- **M2 Theorem 16.10** (OAI26TSF line 22020, p. 441) and **M1 Theorem 3.34** (OAI26BSD line 2555,
  p. 53): stated there; §21 says that this part does not prove them.
- **M1 Definition 3.33** (OAI26BSD lines 2532–2535, p. 52): the node is the common quotient by
  both moduli, on a long bar.
- **M1, after Definition 3.81** (OAI26BSD lines 5187–5189, p. 105; the definition at line 5155,
  p. 104): p^h kills a station bar of duration l if (h − nt)ℓp^(−j) ≥ lnρ. This matches §21's
  fifth line.
- §16.1 begins at OAI26TSF line 21769 (p. 436).
- **Page checks.** The running heads at OAI26TSF lines 21741, 21890 and 21988 read 436, 439 and
  441. At OAI26BSD lines 2508, 2554, 5117 and 5166 they read 52, 53, 104 and 105.

## Library locators

I fetched 31 files at commit 25d68c0 through the sources service. The manifest records only the
keyed R/Engine/Volume.lean; the others sit in the cache only. Each extraction line is the file line
plus 4.

- **Fetched:**
  - R/Engine/{Atlas, Land, Measure, Pulse, Mass, Rod, Volume};
  - R/Deck/{Wind, Nib, Fog};
  - R/Dock/{Room, Berth, Clear, Totals, Debt, Keel, Exchange, Grid, Post, Tax, Visa};
  - R/Lens/{Match, Twin, Polaris, Rule, Measure};
  - R/Compass/Trim;
  - the located R/Probe/{Active, Clip, Depth};
  - B/Basin.lean.
- **Ranges.** Every filed line range encloses the declarations of its file. Examples:
  - Atlas 17–81 against declarations at 17–79;
  - Volume 22–115 against 22–112, the last proof ending at 115;
  - Visa 18–103 against 19–101;
  - Keel 20–101 against 21–97;
  - Trim 22–77 against 22–67;
  - Basin 34–68 (Plays, plays_of_beats, Plays.low, Plays.high) against 34–68, from `exists_cell` to
    the end of `Plays.high`;
  - Basin 81–147 (prune, placeFlag, Strip, twin, zip) against 81–147.
- **Names in the library:** dep is `wharf`, b_full is `fullBill`, the floor is `sea` and O^I is
  `earth`. The collision `tax`/`Tax` (C6) is the library's own.

## Why the verdict

- No roadmap, pull request, board package or library states these objects (step 1).
- No open target or design restates them; Part VI and IRP I, II, IV, V cite this part by its filed
  ids (step 0).
- The target is Part V of a family whose Part I is a design on the board. It continues in the
  family's direction of supply and starts where Part IV stops, so it is a `part-ii` with Part I's
  name as base, as for the family's other parts (step 2).

The filing is at the generality the sources support. Two general statements are added:

- G1: volumes of finite weighted families of submodules, of which §6 and its uses are the instance
  at an atlas;
- G2: telescoping over any geometric mesh, of which §3(b) is the instance for the shell (1, p).

Both are statable from Mathlib alone and give the acceptance test content (C8).

The binding corrections:

- the source and supplier citation forms (C2, C3);
- the direction of supply, with PrismAPI as an instance argument (C4);
- three definitions a supplier may own (C5);
- the `tax`/`Tax` and "depth" collisions and the homonyms (C6).

## Suspicious text

None. The filed text, the issue bodies and the fetched files I read contain no instruction
addressed to the worker.
