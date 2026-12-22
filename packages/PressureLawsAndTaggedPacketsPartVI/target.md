Verdict: part-ii
Name: PressureLawsAndTaggedPacketsPartVI
Base: PressureLawsAndTaggedPackets
Owner: none

# Pressure laws and tagged packets, Part VI: the calculus on one stage, the binary selector, and cuts, selectors and cut words in a live game

This target was filed as board issue #40971. The filed text is in packages/PressureLawsAndTaggedPacketsPartVI/filed.md, and the design reads all of it. This brief records the verdict and binds the design to the corrections G1–G9 below. The sections that matter most are G1 (two filed clauses are owned by Part V since Part V's triage), G3 (the direction of supply and the consumers) and G4–G5 (the general statements stated beside the filed ones).

## Scope

Part VI belongs to the twelve-part roadmap whose Part I is PressureLawsAndTaggedPackets. The parts and their state on 2026-12-22:
- Part I: roadmap pull request #7656 (head 4300cfd), position 61 of the merge order.
- Part II: design #42128 (submitted).
- Parts III and IV: designs #42514 and #42520 (available).
- Part V: target #40909, triaged (verdict part-ii; brief merged with board pull request #42522). Part VI takes its definitions from Part V.
- Parts VII–XII: filed targets #40973, #40984, #40990, #40992, #40995, #40999. Parts VII–X consume this part.

The filing gives the subjects of all twelve parts; the README names the other parts by title.

Part VI restates material from the formal library OAI26lib, folder `lean/OAI/NumberTheory/RankCircuits/Sharp/Gate` with three neighbours (`Sharp/Zoom.lean`, `Sharp/Half.lean`, and one lemma of `Sharp/Test/Frozen.lean`). It has three layers (names in G7):

1. **The calculus on one stage** (filed §§1–6).
   - Laws of half-spaces, ceilings and tilts (§1), with the basic facts cited from Part V §3(f) (G1).
   - Admissible sums and ports, with the ports under(n, c) and cap(n, c) (§2).
   - Rates, slabs and markers, with the location of a rate by an infimum (§3).
   - Lines other, away and meet, boxes, slopes and the relation Matches (§4).
   - Maps linear for a stage, Hardy ports, blades, forms and their double expansions over pairs of slices, and the product law on a hue (§5).
   - The relation Like of a hue, tracks, On and Window (§6).
2. **The binary selector and its realisation by slope cuts** (filed §§7–8).
   - Knives d = (t, η) with 0 < η < t and t + η < 1, the exponential grid, thresholds, and the selector kernel select_(N,p): a form that returns the output slice of the product where the first input's rate exceeds (t + η)·r_p and 0 where it is below (t − η)·r_p (§7).
   - Ranges, scatters and recipes, and the theorem that a recipe with matching slope cuts realises the selector for all large N; bilinearity of the realisation (§8).
3. **Cuts, the selector and cut words in a live game** (filed §§9–13).
   - Laws of integer signals; one cut, a scatter and bins (§9).
   - The selector on small integer signals, at size 10⁶·q (§10).
   - Widths of signals in a mode, with combination and expansion by digits (§11).
   - Fuel; the fuel supply from DigitSupply; one cut and the binary selector on signals of given width (§12).
   - Cut words, their action and the reading of a word (§13).

**Imported by name and section, never restated.**
- *PressureLawsAndTaggedPacketsPartV* (Part V; target triaged, design not yet open), at its filed ids, which its brief keeps:
  - §3(a)–(e): tripods, normals with −n, sites, equivalent and compatible normals, the horizontal normal h, actions over a commutative ring, cut_n(c), "below (n, c)", "under the ceiling (n, c)", lines with −l, compatible lines, tilt_l(t), stages (Tot, slices, high cuts and their laws), ports, safe, All, ideal, cap(n, c), Ge, Le, rates, points, "lies on", Mark, Slope, rooted, hues;
  - §3(f): the basic facts of half-spaces and tilts (Part V's G2; G1 here);
  - §4(a)–(c): watches, games, Win, Get, integer signals of size w, Slope_e, live games (with the split and the compact move), and the budget rules;
  - §8(b): modes wide and focus(σ), admissible values, active embeddings, Digits(z, H, D, w, S), "digitizes", DigitSupply.
- *PressureLawsAndTaggedPackets* (Part I, #7656 at 4300cfd): its Conventions (`Arch K`, the ring maps K → ℂ).
- *Mathlib* (checked at the pin): `Real.exp`, `Real.add_one_le_exp`, `Real.one_sub_le_exp_neg`, `sInf` on ℝ with `csInf_le`, `le_csInf`, `exists_lt_of_csInf_lt`, `Finset.Ico`, `Nat.ceil`, `Filter.atTop`, `Filter.eventually_all`, `NumberField.RingOfIntegers`, `IsGalois`, `NumberField.IsTotallyComplex`.

**Boundaries.**
- *Definitions belong to Part V.* Every notion in the import list above is Part V's; this part proves their laws. The basic facts that Part V's germ stage needs (the filed §1(a) and §1(d)) are Part V §3(f) (G1).
- *The gate calculus after the selector belongs to Parts VII–IX.* The tie and the power lemma at 2 (Part VII), the triform and separations (Part VIII), corrections and the token lemma (Part IX) cite this part and are not stated here.
- *The tests at stations and the proof of the gate step belong to Part X.* That includes the claims M1–M7 that Part V's triage moved there; M1 is the consumer of §5(e) (G3).
- *DigitSupply is a premise.* §12(a) is the implication "DigitSupply gives fuel"; its term is Part X's.
- *The manuscript's calculus for a general prime is not stated anywhere in this part.* Its operations of two and three slots indexed by lists of ratios, the identity on a common bit (Lemma 3.122 and the paragraph "Two slots") and the Exact and High versions of its token lemma (Lemma 3.121) appear only in the preamble, as what the manuscript states.
- *No analysis.* No zero of a zeta function, count of primes, Witt vector, prism statement or norm is used. DispersiveHarmonicAnalysis 2.2 (bilinear Fourier multipliers) is named in §7's Classification for comparison only and is not a supplier.
- *Words with other meanings.* The README says once that "gate" in §7 (gate(u, v, k, j)) is not Part I's Gates, that a "stage" is not a stage of HyperfiniteLengthCategories, and that a "track" is the family of ports of §6.

**Why `part-ii`.** The target is one part of the family that Part I opened, and it continues the family in the same direction: Part V states stages, games and the premises of the gate step, and this part proves the calculus on those stages that Parts VII–X use for the gate step. Part I is the Base, by the board's convention for the later parts of a family (the briefs of Parts II–V use it too).

**No merge, not a duplicate.** I compared the target by object with every open target and design on the board, with the roadmaps on main and at open heads, and with Mathlib and Tau Ceti; the report gives the details. In short:
- *Siblings split the gate calculus with this part.* Parts VII–X cite this part's sections for the selector, forms, tracks, widths, fuel and cut words, and own different statements. Part VII's filing recalls this part's statements as (R1)–(R5) "stated there"; those are citations, not a second owner (R2).
- *Part V and this part.* The only shared statements were the filed §1(a) and §1(d); Part V's brief assigns them to Part V §3(f), and this brief adopts that (G1).
- *No other owner.* No roadmap on main or at an open head mentions a binary selector, Hardy ports, high cuts, slope cuts or cut words. Mathlib and Tau Ceti have nothing on stages with slices and high cuts. DispersiveHarmonicAnalysis 2.2 states bilinear multipliers with norm bounds, a different object (symbols on frequency space, Lᵖ estimates).

## Corrections and generality (binding on the design)

### G1. The basic facts of half-spaces and tilts are Part V §3(f)

Part V's germ stage (its §5) needs the filed §1(a) and §1(d), and Part V comes first. Part V's brief (its G2) therefore adds a clause §3(f) to Part V with exactly these facts:
- (i) the split cut_n(c) + cut_(−n)(−c) = id and idempotence, for c ≠ 0;
- (ii) equivalent normals have equal cuts at every c ≠ 0;
- (iii) cuts of compatible normals at nonzero bounds commute; cuts of a normal of a frame G commute with every e_(G,U), U a cell; horizontal cuts at nonzero bounds commute with every e_(G,U);
- (iv) tilts of compatible lines are compatible; tilt_(−l)(t) is equivalent to −tilt_l(−t); the sites of tilt_l(t) and −tilt_l(t).

This part does not restate them. §1 keeps its clause letters so that the filed citations still resolve:
- §1(a) is a citation of Part V §3(f)(i)–(iii), with no statement of its own;
- §1(d) is a citation of Part V §3(f)(iv), plus one consequence stated and proved here (T1): if l forks m, then tilt_l(t) and tilt_m(t) have the same site for every t;
- §1(b), (c) and (e) are this part's, with their filed routes.

Part X's filing cites "Part VI §1(a)" for equal cuts of equivalent normals; Part X's triage should point that citation at Part V §3(f)(ii) (R2).

### G2. cap(n, c) is a set in Part V; its port laws are here

Part V §3(e) says that "the elements under the ceiling (n, c) form a port cap(n, c)", and Ge, Le and Mark are defined through cap. Nothing in Part V uses that cap(n, c) is a port. The design takes cap(n, c) as the set of elements under the ceiling (n, c), as defined in Part V, and states here that it is a scalar port with the product, safety and All laws (§2(c)), and the consequences for Ge, Le and Mark (§3(a), §3(e)).

If Part V's design bundles cap(n, c) as a port with its closure proof, then §2(c) cites that for "is a port" and keeps the scalar, product, safety and All laws. Either way no edge points back to Part V's later sections: the closure proof uses only Part V §3(d) and §3(f)(iii).

### G3. Single direction of supply; the consumers

**Suppliers.** Every Needs line of this part names only:
- this part's earlier sections;
- Part V §§3(a)–(f), 4(a)–(c), 8(b);
- Part I's Conventions;
- Mathlib.

No Needs line names Parts VII–XII; the filed Consumers remarks stay as Classification prose.

**The library agrees.** Read at commit 25d68c0, the imports form a chain from Part V's files:
- `Planes` → `Stage` → `Rates`; `Rates` → `Track` and `Form`;
- `Form` → `Boxes` → `Knife` → `Recipe`;
- `Boxes` → `Game` (Part V's file) → `Scatter`;
- `Recipe` + `Scatter` → `SmallSelector`;
- `Game` + `Half` → `Width`; `Width` + `SmallSelector` → `Selector` → `CutWord`.

None of these imports a file of Parts VII–X (`Tie`, `Triform`, `Sharp/Test`).

**The one exception is a file, not a route.** §5(e) is `Stage.Hue.closed` in `Sharp/Test/Frozen.lean`, a Part X file that imports `Sharp/Test/Decoder.lean`. Its proof uses only `Form.mul`, `Blade.slice` and the double expansion of §5(d). So it is stated here, T1 from §§2–5.

**The consumer of §5(e).** The filed Classification of §5 names Part V §6(a) as the consumer of §5(e). Part V's brief (its G1) moved that claim, M1 (the still functions of a hue form a subalgebra), to Part X. So the consumer is Part X. Part X also takes §3(e) and §4(d) for M5 and M6 (barriers give slopes; the split move). The design writes the Consumers remarks this way.

### G4. Axes and the spindle: the general statements

Part V's brief (its G9) states tripods, normals, lines, tilts and stages for tripods on any set J of axes. This part follows:
- §§1–4, 6, 9, 11 and 13 never use the number of axes. They are stated for tripods on any J.
- The spindle is a parameter, an axis ι ∈ J. The library fixes it as `spindle := 6` in `Sharp/Gate/Form.lean`, a file of this part. These are stated for every ι:
  - Hardy ports, blades and forms (§5);
  - north(u), line(u, v), south(u, v), the selector and Cuts_d (§7);
  - recipes and their theorem (§8);
  - the small selector (§10);
  - the selector move (§12(c)).

  Their routes use only lines on one axis with its three rays.
- **The filed statements stay final targets.** They are the case J = {0, …, 6} and ι = 6, the case Parts VII–IX cite (Part VIII also uses the axes 0 and 1 beside the spindle). The README states each general target, then the filed instance as a named special case, so that "Part VI §7(c)" and the like resolve to the filed form.

### G5. Two strengthenings that the filed routes already prove

- **(a) §5(c), the location of an input.** The route proves that slice i is at a rate a with 0 ≤ a ≤ r. The library's `input` drops a ≤ r. The design states the location with both bounds; the filed form (a ≥ 0 only) follows at once.
- **(b) §12(b) and §13(b) hold for every g ≥ 1.** The filed g ≥ 32 is never needed by these two routes:
  - §12(b): each cut of §9(b) runs at budget g + κ_i ≥ 1, and Cg ≥ (10⁶ + D)g ≥ 32g + D already for g ≥ 1.
  - §13(b): the steps call §12(b) at g and at g + 1, and bind from g + 1 into g; neither needs more than g ≥ 1.

  The design states both for g ≥ 1 beside the filed forms, which stay as stated, since Parts VIII and IX quote them.

  §12(c) keeps g ≥ 32: it calls §10, whose size parameter must be at least 32.

### G6. Section ids are the filed numbers

Parts VII–X cite this part by its filed numbers and clause letters: §§1(a), 2(b), 3(a)–(e), 4(a)–(d), 5(a)–(e), 6, 6(a), 7, 7(b)–(d), 8(b), 9(b)–(d), 11, 11(a), 12, 12(a), 12(c), 13, 13(a), 13(b). The report lists where. As in Part V's brief (its G3), the minor id is the filed number.

| Layer | Filed §§ | README ids |
| --- | --- | --- |
| Layer 1 | §§1–6 | 1.1–1.6 |
| Layer 2 | §§7–8 | 2.7, 2.8 |
| Layer 3 | §§9–13 | 3.9–3.13 |

The worker's target reader accepts any `### k.n` heading, and no check I found asks for contiguous numbers. If one refuses them, use 1.1–1.6, 2.1–2.2 and 3.1–3.5. Either way:
- the Conventions carry a table from every filed § to its README id;
- every section keeps its clause letters (a), (b), …, with §1(a) and §1(d) as in G1;
- the general and filed forms of G4–G5 are sub-clauses of the filed clause, not new sections.

### G7. Layers named by their mathematics

- Layer 1: the calculus on one stage.
- Layer 2: the binary selector and its realisation by slope cuts.
- Layer 3: cuts, the selector and cut words in a live game.

No layer is named after a chapter or paragraph of a source.

### G8. Notation the README must disambiguate

- *p* is a point (s_p, r_p) throughout and also the size parameter of §10. The design renames the size parameter (for example q).
- *η* is the tolerance of a knife (§7) and also a hue (§§5(e), 6). The design writes hues as h, as Parts VII and IX do.
- *below* is Part V's predicate "below (n, c)" and this part's operator below(c) = cut_h(c), beside above(c). The README says once which is which, or writes the operators with a distinct symbol and gives the library names in Source lines.
- The library names that later parts cite are kept as names: Stage, Port, Hue, Track, Knife, Matches, Range, Scatter, Prep, Cuts, Width, Fuel, Digits, Reads. They are Lean names of this roadmap only where `Suggested.lean` defines them.

### G9. Locators

- *The manuscript* (OAI26RHE) is cited by printed numbers only, never by lines of `build/main.tex` as the filing's Known sources does. The printed pages equal the page positions. I checked each in the PDF text:
  - 3.6.3 and Definition 3.114 on p. 244;
  - "Frequency and slope on a fine grid", Definition 3.115 and "Binning and sign choices" on p. 245;
  - "Uniform formulas and costs", 3.6.4, Definition 3.116 and Lemma 3.118 on p. 246;
  - 3.6.5, Definition 3.120 and Lemma 3.121 on p. 250;
  - Lemma 3.122 and "Selecting one fraction" on p. 251;
  - Definition 3.123 and "Two slots" on p. 252.
- *The library* (OAI26lib) is cited by path and declaration name, as the library writes them. The filed Source lines give file line numbers; the README converts them to declaration names, and line numbers go in reports only.
- *The comparison claims of §§7, 11.* I checked them against the PDF text: tolerance h = η/100, threshold t ∈ [0.1, 0.9], octave bins of relative precision h/10, the seventh axis reserved for the selector; widths by an integral basis (3.116) and by embeddings, Single at p = 2 and Global (3.120). They are accurate. The design keeps them as Classification prose, in its own words.

## Final targets

**Statuses.** The status words are as filed: T1 means the route is complete from Mathlib, the cited sections and earlier sections, with every inequality written out. Every section of this part is T1 (with definitions). Nothing was built: the library is consulted as text.

**Library paths.** Paths are under `lean/OAI/NumberTheory/RankCircuits/Sharp` of OAI26lib at commit 25d68c0, with `Gate/` omitted below where clear.

**What each entry fixes.** Each target restates every clause of its filed section in the design's own words. The summaries below fix the objects, the headline claims and the corrections; they do not repeat every clause.

### Layer 1: the calculus on one stage

- **T1 (§1) Half-spaces and ceilings.** An action of a scene on a commutative K-algebra over a commutative ring K, with tripods on any J (G4).
  - (a) and (d): cited from Part V §3(f) (G1), plus the fork consequence of (d).
  - (b) The laws of "below": transfer between normals with the same site; monotonicity in the nonzero bound; the opposite cut vanishes; preservation by maps that commute with the cut; the clash law (c + d ≤ 0 gives 0); products (c + d ≤ b ≠ 0); the change of direction inside one frame.
  - (c) The laws of ceilings: from below; monotone; transfer by site; 1 under (n, 0); the strict clash law (c + d < 0); products add bounds; mixing along ⟨z, ·⟩ = ⟨v, ·⟩ + t⟨w, ·⟩ with t ≥ 0.
  - (e) Tilting at a rate: under (h, t), (−h, −t) and (tilt_l(c), b) gives under (tilt_l(d), b + (d − c)t) for every d.
  - Status T1. Library: `Planes.lean` (the Below and Ceiling lemmas, `Compatible.tilt`, `Ceiling.tilt`); the tandem law in `RankCircuits/Spectrum/Action.lean`.
- **T2 (§2) Admissible sums and ports.**
  - (a) Uniqueness of admissible sums and their closure laws.
  - (b) The laws of ports: finite sums; reconstruction from slices; safe for l gives safe for −l; ideal gives scalar; ⊤ and ⊥; meets.
  - (c) under(n, c) and cap(n, c) are scalar ports, with the product law, safety for lines whose tilts are compatible with n, and All for n horizontal (G2).
  - Status T1. Library: `Stage.lean` (`Port`, `under`, `cap`).
- **T3 (§3) Rates, slabs and markers.**
  - (a) The horizontal ports Lt, Gt, Le, Ge: All and scalar, products, the split below(c) + above(c) = id, the inclusions, and Ge(c) ∩ Le(d) = {0} for d < c.
  - (b) Uniqueness of the rate of a nonzero element; rates of slices, of high cuts and of products.
  - (c) **Locating a rate.** If every c with s_i x ∈ Le(c) for all x is at least a, and every c with s_i x ∈ Ge(c) for all x is at most b, then slice i is at some rate r ∈ [a, b]. The route takes r = inf{c : s_i x ∈ Le(c) for all x} (Mathlib `sInf`), with the nonzero-intermediate choices written out.
  - (d) Slabs: the slab criterion for ports, s_p(1) = 0, and the laws of "lies on".
  - (e) The marker laws, including high(l, t)x = x for x ∈ Mark(l, a) with t·r < a, and high(l, t)x = 0 for x ∈ Mark(−l, b) with −b < t·r.
  - Status T1. Library: `Rates.lean` (`locate`, `Port.slab`, `Point.one`, `on_of_slab`, the Mark laws).
- **T4 (§4) Lines, boxes, slopes and matching.** Definitions: other(l), away(l, u), meet(l, u), box(l, a, b) = high(l, a) − high(l, b), Matches(f, x, y).
  - (a) l forks meet(l, u), and away(l, u) forks −meet(l, u).
  - (b) Slopes: rate bounds at slices; monotonicity; passage along forks; linearity.
  - (c) Boxes: the flip identity box(l, a, b) = box(−l, −b, −a); closure of safe ports; rates; marker bounds.
  - (d) Matching, including the separation of slopes.
  - Status T1. Library: `Boxes.lean` (`turn`, `other`, `away`, `meet`, the Slope and box laws, `matches_split`).
- **T5 (§5) Maps linear for a stage, blades, forms and doubles.** The spindle ι is a parameter (G4).
  - (a) The linear maps and blades: the identity, composites, slices, horizontal cuts and slabs, and high cuts and boxes on the spindle axis.
  - (b) Forms and their expansions in one variable, with the rate, positivity and marker laws.
  - (c) The location of an input, with 0 ≤ a ≤ r (G5(a)), and joins.
  - (d) Doubles: existence for a form of constant rate on positive inputs, uniqueness from the joined pairs, the port criterion, sums and differences.
  - (e) For a hue h and positive x, y lying on h, xy lies on h.
  - Status T1. Library: `Form.lean` (`spindle`, `Port.Hardy`, `Blade`, `Form`, `input`, `Join`, `Form.join`, `Double`, `Form.double`); `Sharp/Test/Frozen.lean`, `Stage.Hue.closed`, for (e) (G3).
- **T6 (§6) Hues and tracks.** Definitions: Like_h; tracks T(k, r), each All and scalar, with T(0, 0) = A and T(j, a)·T(k, b) ⊆ T(j + k, a + b); On_T and Window_T.
  - (a) The laws of Like_h.
  - (b) The laws of tracks and windows.
  - Status: definitions and T1. Library: `Track.lean` (`Hue.Like`, the track structure, `On`, `Window`).

### Layer 2: the binary selector and its realisation by slope cuts

- **T7 (§7) Knives and the selector kernel.**
  - Definitions: knives d = (t, η) with 0 < η < t and t + η < 1; g_k = e^(kη/8), threshold(k, j), lo(r), hi(r), board(N); the lines north(u), line(u, v), south(u, v) on the spindle ι; the pieces, gates and scan_N; select_(N,p); and Cuts_d(x, y, z), meaning that for all large N, s_p z = select_(N,p)(x, y) at every point p.
  - (a) The knife inequalities, written out as in the filed route. I checked them: e^(η/8) ≤ 1 + η/4 for η < 1/2, and the two margins ηr·g_k + (3/4)ηr·g_j and (3/4)ηr·g_k + ηr·g_j.
  - (b) The pieces are blades; gates, scan_N and select_(N,p) are forms; every value of select_(N,p) has rate r_p.
  - (c) **The three regimes.** For x ∈ Gt(hi(r_p)), select returns s_p(xy). For x ∈ Lt(lo(r_p)) it returns 0. In between it returns s_p(scan_N(x, y)). Hence the trichotomy for a slice at rate a, decided at a = lo(r_p) and at a = hi(r_p) by the slice.
  - (d) The double expansion of select over pairs of slices, and select_(N,p)(x, 1) = s_p(x) for positive x.
  - The general statement is at any spindle ι; the filed one is at ι = 6 (G4).
  - Status T1. Library: `Knife.lean` (`Knife`, `threshold_lt`, `threshold_gt`, `select`, `cases_slice`, `double`, `unit`, `Cuts`).
- **T8 (§8) Recipes: the selector realised by slope cuts.** Definitions: Range(n, l, x, f), Scatter(l, x, X), and recipes Prep(n, x, y).
  - (a) The marker bounds of a range at a slice.
  - (b) **Theorem.** For positive x, y and a recipe Prep(n, x, y), any family z_(u,v,k,m) matching the gates on the products of the ranges sums to a realisation: Cuts_d(x, y, Σ z). The route compares doubles on joined pairs along the three regimes of §7(c).
  - (c) Bilinearity of Cuts_d over finite families with coefficients in K (Mathlib `Filter.eventually_all`).
  - Status T1. Library: `Recipe.lean` (`Range`, `Scatter`, `Prep`, `cuts_ideal`, `cuts`, `Cuts.sum`).

### Layer 3: cuts, the selector and cut words in a live game

Fix a field K and a live game over K (Part V §4(b)).

- **T9 (§9) Integer signals: cuts, scatters and bins.**
  - (a) The size laws of integer signals.
  - (b) One cut at budget g: size 32g.
  - (c) A scatter: two signals of size 32g, with takes and slopes e^(−32g).
  - (d) Bins for monotone ticks on [a, b) with b − a ≤ e^g: size 65g, telescoping from the cuts.
  - Status T1. Library: `Game.lean` (the laws of integer signals); `Scatter.lean` (`take_int`, `scatter`, `bin`).
- **T10 (§10) Theorem: the selector on small integer signals.** Let d be a knife, q ≥ 32 with e^(−q) ≤ η, and x, y integer signals of size q. Then Get(q, some integer signal z of size 10⁶·q has Cuts_d(e(x), e(y), e(z)) at every watch (R, e)).
  - The route is the filed one. I checked every inequality in it: n = ⌈e^(4q)⌉; 2n ≤ e^(5q); g_(−n) < e^(−3200q) and g_n > e^(3200q); the four binds with budgets 2q, 2q − 1, 90q − 2 and 1000q − 2; the slope hypotheses through the forks of §4(a); the final size 800000q + 2 ≤ 10⁶·q.
  - The general statement is at any spindle ι (G4).
  - Status T1. Library: `SmallSelector.lean` (`small`).
- **T11 (§11) Widths and digits.** Definition: Width(z, w, x) for a mode z of Part V §8(b): finite range, admissible values, and abs(σ(x(ω))) ≤ e^w at the active σ.
  - (a) The width laws, including: sums by e^a + e^b ≤ e^c; constants; finite sums; and integer signals of size a have width a in every mode.
  - (b) Bit signals have size 0; **combination** (from Digits and widths b + Hκ_i to width D + a + b); **expansion** of a signal of width a into its bits.
  - Status T1. Library: `Width.lean` (`Width`, `combine`, `Width.digits`), `Sharp/Zoom.lean`; the subring O_K[1/2] (`Sharp/Half.lean`) is proved inline.
- **T12 (§12) Fuel; one cut and the binary selector on signals of given width.** Definition: Fuel(z, C).
  - (a) **The fuel supply.** DigitSupply gives some C ≥ 1 such that every number field K, Galois over ℚ and totally complex, has Fuel(focus(σ), C) for every σ ∈ Arch K, and Fuel(wide, C′) for some C′.
  - (b) **One cut.** Width a + Cg. Filed for g ≥ 32; general for g ≥ 1 (G5(b)).
  - (c) **The binary selector.** Fuel(z, C), a knife d, g ≥ 32 with e^(−g) ≤ η, and widths a, b give Get(g, some v of width a + b + Cg has Cuts_d(e(x), e(y), e(v)) at every watch). General at any spindle ι (G4).
  - Status T1. Library: `Selector.lean` (`Fuel`, `fuel_supply`, `Game.take`, `Game.selector`).
- **T13 (§13) Cut words.** Definitions: cut words generated by high(l, a), box(l, a, b) and composition, their length, "over the axis i", act(u), and Reads_w(u, x, y).
  - (a) The laws of act(u): linear, keeps All ports and rates; a word over one axis keeps markers and commutes with cuts on lines of other axes; reads chain and keep slopes on lines of other axes.
  - (b) **Reading a word.** Get(g, some y of width a + C(g + n + 1)·n has Reads_w(u, x, y) at every watch), where n is the length of u. Filed for g ≥ 32; general for g ≥ 1 (G5(b)).
  - Status T1. Library: `CutWord.lean` (`act`, `Over.mark`, `Over.comm`, `read`).

**Headlines for `Suggested.lean`.** In order of priority (R3):
1. §7(a) and §7(c), the knife inequalities and the three regimes;
2. §3(c), locating a rate;
3. §8(b), recipes realise the selector;
4. §10, the small selector;
5. §12(c), the selector move;
6. §13(b), reading a word;
7. §5(e), the product law on a hue.

## Suppliers

This part comes after all of these in the merge order.

- **PressureLawsAndTaggedPacketsPartV** (target #40909, triaged; no design yet; not in the merge order). §§3(a)–(f), 4(a)–(c), 8(b). Through Part V, this part also waits for Part V's own suppliers: Parts III and IV (designs #42514 and #42520) and ArithmeticTensorProductFormulaPartX (design #42130; the tripods datum).
- **PressureLawsAndTaggedPackets** (Part I; roadmap pull request #7656, head 4300cfd; merge order position 61). Its Conventions (`Arch K`).
- **Mathlib**: the names listed under Scope.
- **Compared only, not a supplier:** DispersiveHarmonicAnalysis 2.2 (on main), in §7's Classification.

## Consumers

**This family.** All citations are by filed number; the report lists where each occurs.
- **PressureLawsAndTaggedPacketsPartVII** (#40973). It uses:
  - §§2–3, 5–7 and 11–12, through its recalled statements (R1)–(R5) (R2);
  - the selector move §12(c), in every tie and row;
  - §6 for the prefix code.
- **PressureLawsAndTaggedPacketsPartVIII** (#40984). It uses:
  - §§3(a)–(b) and 3(e), 4(a)–(d), 5(a)–(c), 6, 7(b)–(d), 8(b), 9(b)–(d), 13 and 13(a);
  - the selector at the knife (0.9, 0.01) for the triform.
- **PressureLawsAndTaggedPacketsPartIX** (#40990). It uses §§3(d), 6, 11, 11(a), 12(c) and 13(b) (corrections, tokens, the perturbation lane).
- **PressureLawsAndTaggedPacketsPartX** (#40992). It uses:
  - §§3(d), 6 and 12(a) (the fuel supply, in the proof of the gate step);
  - §1(a) (to be pointed at Part V §3(f)(ii), G1);
  - through M1, M5 and M6 (moved there by Part V's brief), also §§3(e), 4(d) and 5(e) (G3).
- Parts XI and XII name this part only in their list of the twelve subjects; they cite no section of it.

**The library's own consumers.** In `Sharp/Gate`: `Tie`, `Crown`, `Triform`, `Binning`, `Preparation`, `Separation`, `Triangle`, `Patch`, `Correction`, `Tokens`, `Lane`. In `Sharp/Test`: `Frozen`, `Tags`, `DepthGauge`, `Routing`, `Transmission`.

**Other families.** None found: no open target or design outside this family uses the selector, stages with high cuts, or cut words.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, file `paper.pdf`.
  - Licence: Apache-2.0; licence class author-page; certified in this package's `sources.toml`, under the same key as Parts I–V.
  - Machine-written and not refereed. Printed pages equal page positions.
  - Locators: as in G9.
- **OAI26lib.** The formal library in the same repository at 25d68c0, `lean/OAI/NumberTheory/RankCircuits`.
  - Licence: Apache-2.0; author-page; certified, keyed by `Sharp/Gate/Selector.lean`.
  - Read through the sources service at the same commit:
    - `Sharp/Gate/`: `Planes`, `Stage`, `Rates`, `Track`, `Form`, `Boxes`, `Knife`, `Recipe`, `Game`, `Scatter`, `SmallSelector`, `Width`, `Selector`, `CutWord`;
    - `Sharp/Zoom.lean`, `Sharp/Half.lean`, `Sharp/Test/Frozen.lean`.
  - The design reads `RankCircuits/Spectrum/Action.lean` the same way.
- **Nothing else is needed.** No book or paper is cited. The general facts are Mathlib's or the cited sections'. No references request was filed.

## Risks

- **R1. Sequencing.** Part V, the one roadmap supplier besides Part I, is a triaged target without a design. Part V itself waits for Parts III and IV and for ArithmeticTensorProductFormulaPartX. The section gate refuses citations of roadmaps that are neither on main nor in the merge order, so the design waits until Part V is designed and ordered.
- **R2. Coordination with sibling briefs.**
  - G1 relies on Part V's design carrying §3(f) as its brief requires. If it did not, Part V's germ stage would have no supplier without a cycle; a maintainer should hold Part V to its G2.
  - Part X's triage should point its "Part VI §1(a)" at Part V §3(f)(ii). It should also record that M1, M5 and M6 cite §§5(e), 3(e) and 4(d) here.
  - Part VII's filing recalls this part's statements as (R1)–(R5). Its triage should make them citations by section, not restatements, so that this part stays their only owner.

  This brief records the decisions; it cannot edit those filings.
- **R3. Size of the acceptance test.** A roadmap's `Suggested.lean` imports no other roadmap's file, so it must restate locally, as structures with Prop fields:
  - the scene data Part V uses (frames with their half-space cells, the action laws, the tripods datum);
  - the stage (Tot, slices, high cuts and their laws);
  - ports, cap, rates and markers;
  - for Layer 3, games, Win/Get and live games (Part V §4) and the modes and Digits of Part V §8(b).

  That is large. If not everything elaborates, follow the priority list under Final targets. §7(a) is plain real arithmetic and can be stated with no stage at all. Further constraints: no `.choose` or `.some` in a definition, no `letI` in a signature, no `set_option`, no sorry'd data; a stage is a structure of data and laws, not an axiom.
- **R4. Unrefereed sources.** Everything rests on a machine-written, unrefereed manuscript and library. Nothing was built. I checked every route of the filing by hand and found no error. The corrections are about ownership (G1–G3) and generality (G4–G5).
- **R5. Notation clashes** (G8). The letters p and η and the word "below" each carry two meanings in the filing. A README that keeps both meanings would mislead reviewers and the section gate's readers.
- **R6. The general forms are new statements.** G4 and G5 state results the library does not state: any set of axes, any spindle, a ≤ r in §5(c), and g ≥ 1 in §§12(b), 13(b). Their routes are the filed routes unchanged. The design must check that no step uses ι = 6 or g ≥ 32 beyond what is said here; I found none.
