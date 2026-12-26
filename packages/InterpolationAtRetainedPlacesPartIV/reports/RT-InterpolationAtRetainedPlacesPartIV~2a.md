<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46713#issuecomment-8101405179 -->
Red team round 2 pass a (claude) of 3622c67

Verdict: accepted

**Source independence:** 28 sections compared with 2 sources by word sequences (the README against the 45 restated files of OAI26lib and the text of OAI26TSF: 9 shared eight-word sequences, all formulas or the manuscript's title) and 16 statement headers read side by side, none shared; largest share OAI26lib, all 28 Locators lines; contents compared with OAI26lib (folders Sections and Blues, 45 files grouped many to one into 26 sections in the order the Needs lines force) and OAI26TSF §§15.1–15.2: independent.

**Research link:** Sections and cold slots are two contracts of the hall from which InterpolationAtRetainedPlacesPartV proves interpolation at all retained places (OAI26TSF Theorem 15.1; OpenAI, 2026), which the collection applies to zeros and ranks of elliptic L-functions and to Tate–Shafarevich groups. Rests on the README Summary and OAI26TSF §15.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for OAI26lib (openai/math, lean/OAI, commit 25d68c0) and OAI26TSF (OpenAI Math Release preprint, 2026), both unrefereed. Field: mathematics. No cited author matches the pull request's author. Lowest rung far above the pins.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; three small corrections, none blocking. The six small corrections of round 1 are repaired at this head and the repair introduced no error. I read every line of the README (1141 lines), of `Suggested.lean` and of the filed text again, resolved the 244 `*Needs:*` citations at the current heads and designs, matched the 320 library names of the Locators lines in their 45 files, compared the statement headers of 16 library files with the README, and recomputed the Checks.

## Round 1: each earlier remark at this head

Round 1 raised no finding. Its small corrections, format note and question:

- **Pass a, C01 (the integer box is §2.7): repaired.** Conventions, line 46: "Box(w, x) of 1.1 is not the integer box of InterpolationAtRetainedPlaces §2.7". The package of that roadmap now open on the board keeps the heading "2.7 Boxes of integers" (its headings equal those of its design).
- **Pass a, C02 (two Needs lines): repaired.** 2.7, line 326: "InterpolationAtRetainedPlacesPartII 1.9; InterpolationAtRetainedPlacesPartII 2.11; InterpolationAtRetainedPlacesPartII 5.28"; that §2.11 opens with "k = logUnit(n)·rolls (1.9, 1.1) and W = k·log 2/n". 2.10, line 409: "RestrictionSpacesOfStationsPartII §1.2; RestrictionSpacesOfStationsPartII §1.4". The Layer 2 Dependencies carry both.
- **Pass b, C01 (six Needs lines): repaired.** 2.10 and 5.20 end with "HyperfiniteLengthCategories 4.11" (its (b): a definition by cases whose condition and branches are plots is a plot); 0.27, 2.9 and 5.24 carry "HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only)"; 3.13 carries "PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5 (for the Checks only)", and the section check reads the four at the open head.
- **Pass b, C02 (two homonym entries): repaired.** Line 51: "RestrictionSpacesOfStationsPartVI (clip, as in its clipHull, not the clips of 2.5; …) and HyperfiniteLengthCategoriesPartV (clips)". The open head of the first has clipHull 34 times and "clips" nowhere; the design of the second has "clamps and clips with petit moderate bounds" (its clause on rich flags). The entry "bench" is gone.
- **Pass b, C03 (six conclusions against five clauses): repaired.** 5.26, line 904: "InterpolationAtRetainedPlacesPartIII §5.25(b) numbers these conclusions in five clauses: (1) and (2) together are its clause 1, and (3)–(6) are its clauses 2–5." That roadmap's own Check calls the cart-zone clause "clause 4 of Colored", which is (5) here: 4 + 1 = 5.
- **Pass b, C04 (the opening of 0.27): repaired.** Line 64: "The identity arrow of A carries Y into Y ⊔ T, and both Y ⊓ T and ⊥ into T, so it descends from Y/(Y ⊓ T) to (Y ⊔ T)/T and, for all Y and T, from Y to (Y ⊔ T)/T". At Y = T a line of K² the map Y → Y/Y is defined and is the zero map (dimensions 1 and 0), which is what the second Check uses; (c) still asks Y ⊓ T = ⊥.
- **Pass a, N01 (the unsigned citations of six suppliers): settled, and the reason still holds.** HyperfiniteLengthCategories and InterpolationAtRetainedPlaces with their Parts II and III are still neither on main nor in an open pull request of the roadmap repository (none of the six names is in the list of open pull requests; InterpolationAtRetainedPlaces has a package under review on the board, with the headings of its design). I do not raise it again.
- **Pass b, question (the internal sum): answered.** 4.18, line 644, and 5.22(b), line 785, cite "the hyperfinite sum over all of I (HyperfiniteLengthCategoriesPartII §4.10(b))", which defines hsum_s f = ∫f d count(s); the library's hypotheses read `u ≤ hsum (fun i => (s i).mu)` (OAI26lib Bl/Mortal.lean, washed; Bl/AllCast.lean, reach_only).

No repair introduced an error: the rows of the table below for the changed text were recomputed, and the thirteen citations the repair added are in the citation table, each found and stating what is used.

## C01 — Legality, small index types and WAPI are used in several sections whose Needs lines do not cite the sections that define them.

A reader who schedules 3.13 from its `*Needs:*` line does not learn where three notions of its clauses (d) and (e) come from; the supplier roadmaps are cited elsewhere in the README, so no edge between roadmaps is lost and no cycle arises.

In 3.13(d) (line 489) the index I is G-small, the tickets k_i and the pins a_i are legal, and the families g_i are legal. G-small types are HyperfiniteLengthCategoriesPartII §2.7 ("Legal residue families; small types"); legal elements and legality on internal types are HyperfiniteLengthCategories §§4.9 and 4.10; tickets are InterpolationAtRetainedPlacesPartII §5.29. The Needs line of 3.13 (line 500) lists none of the three, and no earlier section it needs does (3.12 is standard and cites none). The supplier contract for §2.7 names 4.18 and 5.22 only.

The same holds for the word "legal" wherever it is a hypothesis or a conclusion and not a definition by cases: 2.8(c) ("which is legal"), 4.18 and 5.22 ("a legal family"), 5.23(a) ("It is legal"). The README cites HyperfiniteLengthCategories §4.11, the closure rules, in 2.9, 2.10 and 5.20, and §§4.9–4.10, which define the notion, nowhere.

WAPI is a hypothesis of 5.19(c), 5.21 and 5.23 ("With WAPI", "Let WAPI hold"), whose Needs lines do not list PressureLawsAndTaggedPackets §2.1, while the contract line of that section says "(4.15, 4.18, 5.20–5.26)".

The smallest change: add HyperfiniteLengthCategoriesPartII 2.7, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategories 4.10 and InterpolationAtRetainedPlacesPartII 5.29 to the Needs line of 3.13 and to the Layer 3 Dependencies; add a contract line for HyperfiniteLengthCategories §§4.9–4.10 ("legal elements and legal families") and cite it where "legal" is first used as a hypothesis (3.13); and either add PressureLawsAndTaggedPackets §2.1 to the Needs lines of 5.19, 5.21 and 5.23 or make the contract line read "(4.15, 4.18, 5.19–5.26)" with the three Needs lines following it.

## C02 — Clause 3.13(e) does not name the index type of its family.

Clause (e) (line 491) reads "Legal g_i with ZeroCue(g_i) for every i give eventually Off(d, g_i) for every i", with no word on what i ranges over. Its route is "(a) for the tuple of the g_i", which needs the g_i to form one arrow, and (d) just before it takes I G-small. The library's statement has that hypothesis: off_all stands under `variable {I : NSA.Obj.{0}} [z.G.Small I]` (OAI26lib Bl/Chorale.lean). A filter is closed under finite intersections only, so the clause read for an arbitrary index set is not what the route proves. Write "For a G-small I and legal g_i : R_b → R with ZeroCue(g_i) for every i: eventually Off(d, g_i) for every i". At I with one element this is the second clause of (a), as it should be.

## C03 — The Downstream consumers call the object of InterpolationAtRetainedPlacesPartIII §5.26(c) a hall, and that roadmap calls it Ledger and uses "hall" for another object.

In the Downstream consumers (line 952), InterpolationAtRetainedPlacesPartIII "states the contracts Span and Guard … and the hall that records them (its §5.26(c))". A reader who opens that clause finds "*Ledger*, under WAPI, means: Regatta … and, for every run with OffBook, Span(run), Guard(run) and Launch(run)"; in that roadmap the hall is "the whole object of the performance's pair register that the mill sees" (its Summary and its §2.6). InterpolationAtRetainedPlacesPartV says so in its own Conventions ("a *hall* … is the record of the contracts of its §5.26(c), which it writes Ledger"). Write "and the record of the contracts, Ledger (its §5.26(c)), which InterpolationAtRetainedPlacesPartV calls a hall"; the Summary's "fields of its hall", said of InterpolationAtRetainedPlacesPartV, is right as it stands.

## Questions for the author

- none

## Statements and Checks recomputed

`Suggested.lean` declares nothing (its namespace is empty; one import, one module docstring), so there is no declaration row and no variable or instance context to record. The README targets:

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.27 opening and (a)–(c) | K²: Y ≠ T lines; Y = T; T = ⊥; Y ≤ T | dim((Y⊔T)/T) = 2 − 1 = 1 = 1 − 0; Y = T: source Y/Y and target Y/Y both 0, and Y → Y/Y is 1 → 0, not injective; T = ⊥: identity; Y ≤ T: 0 = dim Y − dim Y | true; the descent holds for all Y, T, bijectivity of (c) needs Y ⊓ T = ⊥ | none |
| 1.1(a) | u = w = 0 with coordinates 1, 1; u = −1 | 1 + 1 = 2 ≤ e ≈ 2.718 and 2 > e⁰ = 1; an integer of absolute value ≤ e^(−1) ≈ 0.368 is 0 | true | none |
| 1.1(b) and its Checks | k = 2: c = −1 at w = 0; c = ±2 at w = log 2; k = 0 | 2·1 = 2 < 4, residue 3 ↦ −1 as −2 ∈ (−4, 4]; 2·2 = 4 = 2^k and 2 ≡ −2 mod 4, so equality fails; k = 0: 2e^w < 1 forces c = 0 | true; strictness needed | none |
| 1.3(a), (b) and Checks | m = 55, u = w = 0, k = 12 and 11; m = 2 | log 55 ≈ 4.0073 ≥ 4; 4.0073 + 4 = 8.0073 ≤ 12·0.6931 = 8.3178; 11·0.6931 = 7.6246 < 8.0073; values x + 55y in [−56, 56] distinct; 1 + 2·0 = −1 + 2·1 | true | none |
| 1.3(d) | radii w₁ = n(span_f − fold), w₂ = n(span_g − fold) + u | max(w₁, w₂) + 1 ≤ nW + 1, and 1.1(c) at radius nW + 1 gives #T·(nW + 3)/n = #T·(W + 3/n) | equals the stated cap | none |
| 1.3(f) | the three inequalities | nx − 10 + 4 ≤ log m − 6; ≤ k·log 2 − 6; ny + log m − 10 + 4 ≤ k·log 2 + 1 − 6 = k·log 2 − 5 | hypotheses of (e) hold | none |
| 2.5(a)–(c), Check | (0, x, m = 1); 12·master + 4 < rolls ≤ 2·widthTape | unit·0 + unit·res x ≤ dim(⊥ ⊔ axis x); 6·master + 2 < widthTape; fader^10 ≥ 2^10 = 1024 ≥ 10 | true | none |
| 2.6(g) and Check | w = min(x, logSize m); Size(x + y) | y + logSize m ≤ master + master + 1 ≤ widthTape; join inside axis(x + y) of dimension unit·(res x + res y) | true, with equality in the Check | none |
| 2.7(b), Check | n = 3; rolls in place of rolls − 1 | L = ⌊3/0.6931⌋ = ⌊4.328⌋ = 4; 3 ≤ 4·0.6931 + 1 = 3.7726; with rolls: 1 ≤ 1/n, false for n ≥ 2 | true | none |
| 2.8(b), (c), Checks | (y, bar − y, bar); Pass(x, x, 2·1) | unit·res y + unit·res(bar − y) = unit·B; meet has dimension ≤ 0; ht(2·1) = log 2/n tiny, so x + log 2/n ≲ x and not ≤ x; x + ht A ≤ x + 1 < bar | true | none |
| 2.9, Check | K², Y = ⟨e₁⟩; T = ⟨e₂⟩ and ⟨e₁ + e₂⟩ | (a, b) ↦ (a, 0); (a, b) = (a − b)e₁ + b(e₁ + e₂) ↦ (a − b, 0) | true; depends on T | none |
| 2.10(b), Check | m = 1 | logSize 1 = 0, x ≈ 0, dim V(x) = 0, dim V(y) = dim V(w) | true | none |
| 2.11(a) | clamp of x = −1, bar + 1 | axis(0) of dimension 0; axis(bar) of dimension unit·B | fields (2), (3) hold | none |
| 3.12(b), Check | g = 0 | tOh = 0, ent(f, 0) = ent f: heardEnt(id) ≤ crowd | true | none |
| 3.13(a)–(e), Check | f = 0; I with one element | basic set of 0 is {Late}; (e) at one element is (a) | true; index of (e) unnamed | C02 |
| 3.14(b), Check | g = 0 | listen = 0 ≲ 0, ZeroCue(0) | true | none |
| 4.16(b), (d)–(f), Check | w = 6·loud; radii loud, 5·loud | w + 2 ≤ (6·master + 2)·n ≤ widthTape·n = k·log 2 and log 2 + w < w + 2; 5·loud + 1 ≤ 6·loud; loud + 1 ≤ 5·loud | true | none |
| 4.18(a)–(d), Check | I empty; one slot | hsum over ∅ is 0, x = 0, axis(0) = ⊥; library hypothesis `x ≤ hsum (fun i => (s i).mu)` | true | none |
| 5.19(a), Checks | band (1, 2), t = 1; t = 2·bar | μ = log 2 ≈ 0.6931 < 1; 2·bar ≤ bar² and 2·bar > bar | true | none |
| 5.20(b)–(d), Checks | y = μ_s | dim ribbon ≥ dim V(x) + dim X(s) − dim X(s) = dim V(x); ev(s, μ_s) = id | true | none |
| 5.21(b), Check | A = B = 0 | br(s, 0) = 2·br(s, 0) = 0, dim X(s) = unit·log 2 > 0 | true; Full needed | none |
| 5.22(a)–(d), Checks | I empty; one lamp at x = μ_s; res x > res μ_s | 0 = unit·min(res x, 0); rank id = unit·res μ_s; rank unit·res μ_s < unit·res x | true | none |
| 5.23(a), Check | notch x of s | t·(log(x/a) + log(b/x)) = t·log(b/a) | true | none |
| 5.24(a)–(c), Checks | X = Y = K, graph of 2x; T = K × K; X = 0, R = 0 × K, T = ⊥ | 0 + 1 ≤ 1; 1 + 1 > 1; 0 + 0 ≤ 1 and R ≠ T without sample(0); route of (a) line by line: dim S = dim X + dim vert R = dim R | true | none |
| 5.25(c), Check | f = 0 | condition 0 = ev(c.s, c.y)b; vertical part ker ev(c.s, c.y) | true; agrees with the Check of InterpolationAtRetainedPlacesPartIII §5.25 | none |
| 5.26, 5.28 | the five clauses of Colored against (1)–(6) | 1 + 4 = 5 clauses, 2 + 4 = 6 items | matches | none |

## Supplier citations of the sections

Every `*Needs:*` citation of another roadmap, 244 rows for 85 distinct supplier sections of 16 roadmaps. "open head" is the head of the open pull request of the roadmap repository that the section check names (the same ten heads as in the repair's report); "board design" is the accepted design on the board, unchanged since round 1. The note says what the section is used for.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | length categories at a scale and the zone ker(U, f) |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | detection, monotone and strict dimension, rank–nullity and modularity for zones |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (board design) | yes | finite-dimensional vector spaces as a length category, used in Checks; Checks only |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | objects, subobjects, dimension of an object and hulls |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | descending arrows and binary products |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | injective, surjective and bijective maps, the dimension criteria and inverses |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | zones and subobjects as objects, quotients and maps into subobjects |
| 1.1 | InterpolationAtRetainedPlaces 2.6 | yes (board design) | yes | finite subadditivity of entropy |
| 1.1 | InterpolationAtRetainedPlacesPartIII 4.16 | yes (board design) | yes | seats, E and the quiet bound |
| 1.1 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (board design) | yes | record, replay, albums, Within, Timbre, sing, drive and shades |
| 1.1 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | panels, socks, spools, lots, floors, call, hear and the tuner |
| 1.1 | InterpolationAtRetainedPlacesPartII 2.11 | yes (board design) | yes | the dial's k = logUnit(n)·rolls and the width W = k·log 2/n |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | flows, contexts, entropy and domination with a spectator |
| 1.1 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | Laws |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | the consequences of the flow laws; (f): the entropy of a function of a signal is at most that of the signal, with equality for injective functions, and constants have entropy 0 |
| 1.2 | InterpolationAtRetainedPlacesPartIII 1.1 | yes (board design) | yes | table, strut(table A) = track A for OK A, and slide(d) = track(natMat d) |
| 1.2 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (board design) | yes | record, replay, albums, Within, Timbre, sing, drive and shades |
| 1.2 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | panels, socks, spools, lots, floors, call, hear and the tuner |
| 1.2 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | act, surcharge and overhead, and the third bound of (b) |
| 1.2 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes | the row height rowHt |
| 1.2 | RestrictionSpacesOfStations §1.3 | yes (open head) | yes | u-guarded matrices; the last clause of (c), the bound of a u-guarded integer matrix on an integer box |
| 1.2 | ActivationOfProjectedProductsPartII §1.2 | yes (open head) | yes | (b) a function of maps of a type has that type |
| 1.3 | InterpolationAtRetainedPlacesPartII 3.17 | yes (board design) | yes | flyers, fold, tix and Print |
| 1.3 | InterpolationAtRetainedPlacesPartII 5.29 | yes (board design) | yes | adverts, Fit and tickets |
| 1.3 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (board design) | yes | record, replay, albums, Within, Timbre, sing, drive and shades |
| 1.3 | InterpolationAtRetainedPlacesPartIII 4.18 | yes (board design) | yes | Curtained, Released and flickers |
| 1.3 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | panels, socks, spools, lots, floors, call, hear and the tuner |
| 1.3 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | heardEnt, heard and the size–image law |
| 1.3 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | ores, projection along an arrow and fineness |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | Laws |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | the consequences of the flow laws; (f): the entropy of a function of a signal is at most that of the signal, with equality for injective functions, and constants have entropy 0 |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, Pod, bar = v(R), master = bar², fader = Ej_75, widthTape, the bounds rolls/2 ≤ widthTape ≤ rolls and tix + fader^10 ≤ n·fold, and the transferred score (Layers 2–5). The comparisons 2·master ≤ widthTape, 2·master + 1 ≤ widthTape and 6·master + 2 ≤ widthTape are not among its clauses; they are 2.5(c) above, derived from these clauses |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.29 | yes (board design) | yes | adverts, Fit and tickets |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card and cart adverts; Size, Spot and Handy, with live and plus slots Spot and CheapB families Handy |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | yes | cubeKey, cardKey and cartKey |
| 2.4 | InterpolationAtRetainedPlacesPartIII 4.19 | yes (board design) | yes | the run's curtain |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | runs, strings, unit, feeds, combine, cables, pull, push and both |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | heardEnt, heard and the size–image law |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | axes, the run's sheets, Starry, Span, the cable floor and pairzone |
| 2.4 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | yes | grids, gloss, scoped matrices, grid motors and grid actions |
| 2.4 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | the mill; (iv) dim U ≤ res vol for every zone of a register, and (v) zones of ores, with images along projections and products |
| 2.4 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of standard statements to their internal forms |
| 2.4 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | detection, monotone and strict dimension, rank–nullity and modularity for zones |
| 2.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.1 | yes (board design) | yes | rolls = Q_(5·10^8) and the scale R = QS_(3·10^8) |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.9 | yes (board design) | yes | logUnit, base, slide and Canopy |
| 2.5 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, Pod, bar = v(R), master = bar², fader = Ej_75, widthTape, the bounds rolls/2 ≤ widthTape ≤ rolls and tix + fader^10 ≤ n·fold, and the transferred score (Layers 2–5). The comparisons 2·master ≤ widthTape, 2·master + 1 ≤ widthTape and 6·master + 2 ≤ widthTape are not among its clauses; they are 2.5(c) above, derived from these clauses |
| 2.5 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card and cart adverts; Size, Spot and Handy, with live and plus slots Spot and CheapB families Handy |
| 2.5 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | heardEnt, heard and the size–image law |
| 2.5 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | axes, the run's sheets, Starry, Span, the cable floor and pairzone |
| 2.5 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | mat, the constant branch family vert, natMat, logSize, ht, OK, Full, Cheap, CheapB, Pass and step, with ht(natMat m) ≤ logSize m and fare(p, step(p, x)) ≈ x for p in the menu |
| 2.5 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of standard statements to their internal forms |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | the relations ≼, ≺, ≤ₐ and =ₐ with their laws, in particular that x ≲ y gives x ≤ y + 1 |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | scales, their values v(G) ≥ 2 and the elements moderate at a scale, closed under sums and products and moderate at every larger scale |
| 2.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | the sequences Q_i, with 1 ≺ Q_j at Q_i for i < j, v(QS_i) equivalent to Q_i, and Ej_j ≥ 2 |
| 2.5 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | detection, monotone and strict dimension, rank–nullity and modularity for zones |
| 2.6 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, Pod, bar = v(R), master = bar², fader = Ej_75, widthTape, the bounds rolls/2 ≤ widthTape ≤ rolls and tix + fader^10 ≤ n·fold, and the transferred score (Layers 2–5). The comparisons 2·master ≤ widthTape, 2·master + 1 ≤ widthTape and 6·master + 2 ≤ widthTape are not among its clauses; they are 2.5(c) above, derived from these clauses |
| 2.6 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card and cart adverts; Size, Spot and Handy, with live and plus slots Spot and CheapB families Handy |
| 2.6 | InterpolationAtRetainedPlacesPartIII 1.1 | yes (board design) | yes | table, strut(table A) = track A for OK A, and slide(d) = track(natMat d) |
| 2.6 | InterpolationAtRetainedPlacesPartIII 3.11 | yes (board design) | yes | scope laws |
| 2.6 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | axes, the run's sheets, Starry, Span, the cable floor and pairzone |
| 2.6 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes | station parameters, with their scale u < G and 1 ≺ T and T⁴ ≺ n at v(sharp) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | mat, the constant branch family vert, natMat, logSize, ht, OK, Full, Cheap, CheapB, Pass and step, with ht(natMat m) ≤ logSize m and fare(p, step(p, x)) ≈ x for p in the menu |
| 2.6 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | act, surcharge and overhead, and the third bound of (b) |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | yes | grids, gloss, scoped matrices, grid motors and grid actions |
| 2.6 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | Strip(x) means 0 ≤ x ≤ bar, and every width satisfies Strip |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | the relations ≼, ≺, ≤ₐ and =ₐ with their laws, in particular that x ≲ y gives x ≤ y + 1 |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | scales, their values v(G) ≥ 2 and the elements moderate at a scale, closed under sums and products and moderate at every larger scale |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | detection, monotone and strict dimension, rank–nullity and modularity for zones |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.1 | yes (board design) | yes | rolls = Q_(5·10^8) and the scale R = QS_(3·10^8) |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.9 | yes (board design) | yes | logUnit, base, slide and Canopy |
| 2.7 | InterpolationAtRetainedPlacesPartII 2.11 | yes (board design) | yes | the dial's k = logUnit(n)·rolls and the width W = k·log 2/n |
| 2.7 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, Pod, bar = v(R), master = bar², fader = Ej_75, widthTape, the bounds rolls/2 ≤ widthTape ≤ rolls and tix + fader^10 ≤ n·fold, and the transferred score (Layers 2–5). The comparisons 2·master ≤ widthTape, 2·master + 1 ≤ widthTape and 6·master + 2 ≤ widthTape are not among its clauses; they are 2.5(c) above, derived from these clauses |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | runs, strings, unit, feeds, combine, cables, pull, push and both |
| 2.7 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | the mill; (iv) dim U ≤ res vol for every zone of a register, and (v) zones of ores, with images along projections and products |
| 2.7 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | mat, the constant branch family vert, natMat, logSize, ht, OK, Full, Cheap, CheapB, Pass and step, with ht(natMat m) ≤ logSize m and fare(p, step(p, x)) ≈ x for p in the menu |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | length categories at a scale and the zone ker(U, f) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | detection, monotone and strict dimension, rank–nullity and modularity for zones |
| 2.8 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes | widths and live slots; bar is not moderate at d |
| 2.8 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | mat, the constant branch family vert, natMat, logSize, ht, OK, Full, Cheap, CheapB, Pass and step, with ht(natMat m) ≤ logSize m and fare(p, step(p, x)) ≈ x for p in the menu |
| 2.8 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | motors, sheets, V(x), X(s), V₂ and Vy |
| 2.8 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | Strip(x) means 0 ≤ x ≤ bar, and every width satisfies Strip |
| 2.8 | RestrictionSpacesOfStations §5.18 | yes (open head) | yes | reductions are monotone and carry inclusions along arrows |
| 2.8 | RestrictionSpacesOfStations §5.19 | yes (open head) | yes | heights of a gauge: ht(⊥) = 0, images do not raise height, and on zones of height 0 reductions commute with ⊓ and ⊔ |
| 2.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | the relations ≼, ≺, ≤ₐ and =ₐ with their laws, in particular that x ≲ y gives x ≤ y + 1 |
| 2.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | R_G with val and res; ≈ gives equal residues, res is additive and monotone on moderate elements, and val x ≲ val y gives x ≤ y in R_G |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | detection, monotone and strict dimension, rank–nullity and modularity for zones |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | length categories at a scale and the zone ker(U, f) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (board design) | yes | finite-dimensional vector spaces as a length category, used in Checks; Checks only |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | objects, subobjects, dimension of an object and hulls |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | descending arrows and binary products |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | maps, images, kernels and rank–nullity on subobjects |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | injective, surjective and bijective maps, the dimension criteria and inverses |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | zones and subobjects as objects, quotients and maps into subobjects |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | legality of composites and of definitions by cases with legal condition and branches |
| 2.10 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | mat, the constant branch family vert, natMat, logSize, ht, OK, Full, Cheap, CheapB, Pass and step, with ht(natMat m) ≤ logSize m and fare(p, step(p, x)) ≈ x for p in the menu |
| 2.10 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | motors, sheets, V(x), X(s), V₂ and Vy |
| 2.10 | RestrictionSpacesOfStationsPartII §1.5 | yes (open head) | yes | crops (crop(f, a, b) of §1.5(a)) |
| 2.10 | RestrictionSpacesOfStationsPartII §2.7 | yes (open head) | yes | printings and plates |
| 2.10 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | the section page, clauses (1)–(9) |
| 2.10 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | Strip(x) means 0 ≤ x ≤ bar, and every width satisfies Strip |
| 2.10 | RestrictionSpacesOfStations §5.19 | yes (open head) | yes | heights of a gauge: ht(⊥) = 0, images do not raise height, and on zones of height 0 reductions commute with ⊓ and ⊔ |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | descending arrows and binary products |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | injective, surjective and bijective maps, the dimension criteria and inverses |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | legality of composites and of definitions by cases with legal condition and branches |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | runs, strings, unit, feeds, combine, cables, pull, push and both |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | axes, the run's sheets, Starry, Span, the cable floor and pairzone |
| 2.11 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | the section page, clauses (1)–(9) |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | panels, socks, spools, lots, floors, call, hear and the tuner |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | heardEnt, heard and the size–image law |
| 3.12 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | ores, projection along an arrow and fineness |
| 3.12 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | flows, contexts, entropy and domination with a spectator |
| 3.12 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | yes | setups, desks, H_x, e_x, Carries and Vanish |
| 3.12 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes | Grading, its clauses (merge) and (kernel) |
| 3.12 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | Laws |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | the consequences of the flow laws; (f): the entropy of a function of a signal is at most that of the signal, with equality for injective functions, and constants have entropy 0 |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes (open head) | yes | its first clause, that the flow of the setup of every kit satisfies the flow laws, with no WAPI |
| 3.12 | PressureLawsAndTaggedPacketsPartV §1.1 | yes (open head) | yes | decks, independent sums and map |
| 3.12 | PressureLawsAndTaggedPacketsPartV §1.2 | yes (open head) | yes | (d) ent(x) ≤ ent(x + z); (e) the Ruzsa inequality, in the case b = 0: ent(x) + ent(map(z, φ)) ≤ ent(x + z) + ent(map(x, φ)) |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, Pod, bar = v(R), master = bar², fader = Ej_75, widthTape, the bounds rolls/2 ≤ widthTape ≤ rolls and tix + fader^10 ≤ n·fold, and the transferred score (Layers 2–5). The comparisons 2·master ≤ widthTape, 2·master + 1 ≤ widthTape and 6·master + 2 ≤ widthTape are not among its clauses; they are 2.5(c) above, derived from these clauses |
| 3.13 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | panels, socks, spools, lots, floors, call, hear and the tuner |
| 3.13 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | runs, strings, unit, feeds, combine, cables, pull, push and both |
| 3.13 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | ores, projection along an arrow and fineness |
| 3.13 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | the mill; (iv) dim U ≤ res vol for every zone of a register, and (v) zones of ores, with images along projections and products |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of standard statements to their internal forms |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (board design) | yes | relations with dom, vert and graphs, and lifting through images |
| 3.13 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | yes | setups, desks, H_x, e_x, Carries and Vanish |
| 3.13 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | yes | cells, positive cells, which do not contain 0, and their scalings; Checks only |
| 3.13 | PressureLawsAndTaggedPackets §1.3 | yes (open head) | yes | signal models and the unit law of the projections e_(F,U) on cells; Checks only |
| 3.13 | PressureLawsAndTaggedPackets §1.4 | yes (open head) | yes | ghost sequences and the lifted projections; Checks only |
| 3.13 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | yes | worlds and the projections proj_(F,U); Checks only |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 3.14 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, Pod, bar = v(R), master = bar², fader = Ej_75, widthTape, the bounds rolls/2 ≤ widthTape ≤ rolls and tix + fader^10 ≤ n·fold, and the transferred score (Layers 2–5). The comparisons 2·master ≤ widthTape, 2·master + 1 ≤ widthTape and 6·master + 2 ≤ widthTape are not among its clauses; they are 2.5(c) above, derived from these clauses |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | runs, strings, unit, feeds, combine, cables, pull, push and both |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | heardEnt, heard and the size–image law |
| 3.14 | PressureLawsAndTaggedPackets §1.8 | yes (open head) | yes | the flow laws, with invariance under reindexing |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes (open head) | yes | its first clause, that the flow of the setup of every kit satisfies the flow laws, with no WAPI |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | R_G with val and res; ≈ gives equal residues, res is additive and monotone on moderate elements, and val x ≲ val y gives x ≤ y in R_G |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | detection, monotone and strict dimension, rank–nullity and modularity for zones |
| 4.15 | InterpolationAtRetainedPlaces 1.4 | yes (board design) | yes | spectrum wires |
| 4.15 | InterpolationAtRetainedPlaces 2.6 | yes (board design) | yes | finite subadditivity of entropy |
| 4.15 | InterpolationAtRetainedPlacesPartII 3.17 | yes (board design) | yes | flyers, fold, tix and Print |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.15 | yes (board design) | yes | Reach |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.16 | yes (board design) | yes | seats, E and the quiet bound |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (board design) | yes | record, replay, albums, Within, Timbre, sing, drive and shades |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.18 | yes (board design) | yes | Curtained, Released and flickers |
| 4.15 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | panels, socks, spools, lots, floors, call, hear and the tuner |
| 4.15 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | runs, strings, unit, feeds, combine, cables, pull, push and both |
| 4.15 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | ores, projection along an arrow and fineness |
| 4.15 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | yes | setups, desks, H_x, e_x, Carries and Vanish |
| 4.15 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI |
| 4.15 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | Laws |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | the consequences of the flow laws; (f): the entropy of a function of a signal is at most that of the signal, with equality for injective functions, and constants have entropy 0 |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, Pod, bar = v(R), master = bar², fader = Ej_75, widthTape, the bounds rolls/2 ≤ widthTape ≤ rolls and tix + fader^10 ≤ n·fold, and the transferred score (Layers 2–5). The comparisons 2·master ≤ widthTape, 2·master + 1 ≤ widthTape and 6·master + 2 ≤ widthTape are not among its clauses; they are 2.5(c) above, derived from these clauses |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.29 | yes (board design) | yes | adverts, Fit and tickets |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card and cart adverts; Size, Spot and Handy, with live and plus slots Spot and CheapB families Handy |
| 4.16 | InterpolationAtRetainedPlacesPartIII 1.1 | yes (board design) | yes | table, strut(table A) = track A for OK A, and slide(d) = track(natMat d) |
| 4.16 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | mat, the constant branch family vert, natMat, logSize, ht, OK, Full, Cheap, CheapB, Pass and step, with ht(natMat m) ≤ logSize m and fare(p, step(p, x)) ≈ x for p in the menu |
| 4.16 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of standard statements to their internal forms |
| 4.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 4.17 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card and cart adverts; Size, Spot and Handy, with live and plus slots Spot and CheapB families Handy |
| 4.17 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | yes | cubeKey, cardKey and cartKey |
| 4.17 | InterpolationAtRetainedPlacesPartIII 4.19 | yes (board design) | yes | the run's curtain |
| 4.17 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | axes, the run's sheets, Starry, Span, the cable floor and pairzone |
| 4.17 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | mat, the constant branch family vert, natMat, logSize, ht, OK, Full, Cheap, CheapB, Pass and step, with ht(natMat m) ≤ logSize m and fare(p, step(p, x)) ≈ x for p in the menu |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of standard statements to their internal forms |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, Pod, bar = v(R), master = bar², fader = Ej_75, widthTape, the bounds rolls/2 ≤ widthTape ≤ rolls and tix + fader^10 ≤ n·fold, and the transferred score (Layers 2–5). The comparisons 2·master ≤ widthTape, 2·master + 1 ≤ widthTape and 6·master + 2 ≤ widthTape are not among its clauses; they are 2.5(c) above, derived from these clauses |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card and cart adverts; Size, Spot and Handy, with live and plus slots Spot and CheapB families Handy |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | yes | cubeKey, cardKey and cartKey |
| 4.18 | InterpolationAtRetainedPlacesPartIII 4.15 | yes (board design) | yes | Reach |
| 4.18 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | axes, the run's sheets, Starry, Span, the cable floor and pairzone |
| 4.18 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | slots, their order, apartness, μ and ν, and the restriction of a slot to a cell |
| 4.18 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | G-small internal types, which are hyperfinite and testable |
| 4.18 | HyperfiniteLengthCategoriesPartII 4.10 | yes (board design) | yes | hyperfinite sets and the hyperfinite sum over them, here the internal sum over a hyperfinite type |
| 4.18 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI |
| 5.19 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card and cart adverts; Size, Spot and Handy, with live and plus slots Spot and CheapB families Handy |
| 5.19 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | axes, the run's sheets, Starry, Span, the cable floor and pairzone |
| 5.19 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes | widths and live slots; bar is not moderate at d |
| 5.19 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | motors, sheets, V(x), X(s), V₂ and Vy |
| 5.19 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | plus slots and the plus page, clauses (1)–(3) |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | slots, their order, apartness, μ and ν, and the restriction of a slot to a cell |
| 5.19 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | Strip(x) means 0 ≤ x ≤ bar, and every width satisfies Strip |
| 5.20 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card and cart adverts; Size, Spot and Handy, with live and plus slots Spot and CheapB families Handy |
| 5.20 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | axes, the run's sheets, Starry, Span, the cable floor and pairzone |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | objects, subobjects, dimension of an object and hulls |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | descending arrows and binary products |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (board design) | yes | relations with dom, vert and graphs, and lifting through images |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | maps, images, kernels and rank–nullity on subobjects |
| 5.20 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | legality of composites and of definitions by cases with legal condition and branches |
| 5.20 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI |
| 5.21 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card and cart adverts; Size, Spot and Handy, with live and plus slots Spot and CheapB families Handy |
| 5.21 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | mat, the constant branch family vert, natMat, logSize, ht, OK, Full, Cheap, CheapB, Pass and step, with ht(natMat m) ≤ logSize m and fare(p, step(p, x)) ≈ x for p in the menu |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | descending arrows and binary products |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | injective, surjective and bijective maps, the dimension criteria and inverses |
| 5.21 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of standard statements to their internal forms |
| 5.22 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | G-small internal types, which are hyperfinite and testable |
| 5.22 | HyperfiniteLengthCategoriesPartII 4.10 | yes (board design) | yes | hyperfinite sets and the hyperfinite sum over them, here the internal sum over a hyperfinite type |
| 5.22 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | residue sums over G-small types, with Σ res = res Σ |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | maps, images, kernels and rank–nullity on subobjects |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | injective, surjective and bijective maps, the dimension criteria and inverses |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | hyperfinite products, tuple maps, sums of single lanes and the dimension of a hyperfinite product |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | hyperfinite products, tuple maps, sums of single lanes and the dimension of a hyperfinite product |
| 5.22 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | slots, their order, apartness, μ and ν, and the restriction of a slot to a cell |
| 5.22 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI |
| 5.23 | InterpolationAtRetainedPlaces 4.15 | yes (board design) | yes | restriction systems split at notches and their dial |
| 5.23 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card and cart adverts; Size, Spot and Handy, with live and plus slots Spot and CheapB families Handy |
| 5.23 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | slots, their order, apartness, μ and ν, and the restriction of a slot to a cell |
| 5.23 | RestrictionSpacesOfStationsPartII §2.7 | yes (open head) | yes | printings and plates |
| 5.23 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | the section page, clauses (1)–(9) |
| 5.23 | RestrictionSpacesOfStationsPartII §3.9 | yes (open head) | yes | the cold page, clauses (1)–(13) |
| 5.23 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | plus slots and the plus page, clauses (1)–(3) |
| 5.24 | RestrictionSpacesOfStationsPartII §3.13 | yes (open head) | yes | MM |
| 5.24 | HyperfiniteLengthCategoriesPartIII 2.22 | yes (board design) | yes | finite-dimensional vector spaces as a length category, used in Checks; Checks only |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | objects, subobjects, dimension of an object and hulls |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (board design) | yes | relations with dom, vert and graphs, and lifting through images |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | maps, images, kernels and rank–nullity on subobjects |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | injective, surjective and bijective maps, the dimension criteria and inverses |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.29 | yes (board design) | yes | adverts, Fit and tickets |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.32 | yes (board design) | yes | NilSale, and its theorem under OffBook and PrismAPI |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card and cart adverts; Size, Spot and Handy, with live and plus slots Spot and CheapB families Handy |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | cartzone, Colored, Guard, and the cart floor and price |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.8 | yes (open head) | yes | emitCols and maskCols |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes | quotes, clients, carts, filled carts, costCart and the raw sale |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | objects, subobjects, dimension of an object and hulls |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (board design) | yes | relations with dom, vert and graphs, and lifting through images |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | maps, images, kernels and rank–nullity on subobjects |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | hyperfinite products, tuple maps, sums of single lanes and the dimension of a hyperfinite product |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (board design) | yes | hyperfinite products, tuple maps, sums of single lanes and the dimension of a hyperfinite product |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | hyperfinite products, tuple maps, sums of single lanes and the dimension of a hyperfinite product |
| 5.25 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.32 | yes (board design) | yes | NilSale, and its theorem under OffBook and PrismAPI |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card and cart adverts; Size, Spot and Handy, with live and plus slots Spot and CheapB families Handy |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | axes, the run's sheets, Starry, Span, the cable floor and pairzone |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | cartzone, Colored, Guard, and the cart floor and price |
| 5.26 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes | quotes, clients, carts, filled carts, costCart and the raw sale |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 5.28 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes (open head) | yes | PrismAPI holds |
| 5.28 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (open head) | yes | WAPI from PrismAPI, (c), and WAPI holds, (d) |
| 5.28 | InterpolationAtRetainedPlacesPartII 5.32 | yes (board design) | yes | NilSale, and its theorem under OffBook and PrismAPI |
| 5.28 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | axes, the run's sheets, Starry, Span, the cable floor and pairzone |
| 5.28 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | cartzone, Colored, Guard, and the cart floor and price |

## Verified sound

- Declarations read: 0 in `Suggested.lean` (none declared). Its module docstring names the four headline theorems as not statable and what each lacks; the pinned Tau Ceti has no length category at a scale and no internal universe (its finite-length notions are those of abelian categories, under `TauCeti/CategoryTheory`), so none is statable and nothing is padding. No `set_option`, no `lemma`, no sorry'd data.
- Headline theorems: the sections theorem (2.11, 5.28(a)), the cold-slot theorem (5.26, 5.28(b)), the coloured printing (5.28(c)), the second isomorphism theorem for zones (0.27).
- Targets read: 28 sections (0.27, 1.1–1.3, 2.4–2.11, 3.12–3.14, 4.15–4.18, 5.19–5.26, 5.28), every clause, and the Conventions, scope, comparisons and contracts.
- Locators verified: 320 declaration names on the Locators lines, each declared in the file named (45 files of OAI26lib at commit 25d68c0; none of the files has `sorry`, `admit` or `axiom`). Statement headers of 16 files compared with the README clause by clause (Mortal, Chorister, AllCast, ChorusLaws, Louder, CoverCharge, InkCart, ReturnTickets, SoloLane, Jazz, Intermission, Stalls, MarkerInk, MapLight, Chorale, Feedback): hypotheses agree, with the one unnamed index of C02. 12 locators of OAI26TSF found on their printed pages (Theorem 15.1 and Definitions 15.2, 15.3 on p. 399; Definitions 15.5, 15.6 on p. 400; Definition 15.8 on p. 401; the three paragraphs on pp. 407–409). 6 Mathlib declarations found at the pin in the files the contracts name.
- Checks tested: 31, all true; none is vacuous (the failing variant of each is in the table above).
- Sibling citations checked: 244 Needs citations of 85 sections of 16 roadmaps, all found, each with its contract line; the clause-level citations of the scope paragraphs (SimultaneousArithmeticRealizationPartV §5.24(c), SimultaneousNearMinimizers §4.21, GlobalAndLocalRegisters §5.15(d), RestrictionSpacesOfStationsPartVI §1.2, RestrictionSpacesOfStationsPartIII §§1.3 and 1.5, BooleanCircuitsAndBitArithmetic §4.2, InterpolationAtRetainedPlacesPartIII §5.26(b)) exist at their heads. The layer ranges the Conventions give for the three family suppliers agree with their section ids.
- Ownership: no roadmap on main, open head or board package states the second isomorphism theorem for zones of a length category (the six other texts with that phrase are about groups, modules and lattices of other subjects); 0.27 says where it belongs, and the plan's one planned statement has its record in `additions.json`.
- Policy: the pull request changes only `packages/InterpolationAtRetainedPlacesPartIV/` (README.md, Suggested.lean, additions.json, metadata.toml and two reports); no pull-request number, process narrative, gap or machine path in the README or the Lean file.
- Dependency check: `depcheck: 160 roadmaps, 846 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (pull request 8422 at 9924448); ActivationOfProjectedProductsPartII (pull request 8982 at 493e61a); RestrictionSpacesOfStations (pull request 9131 at 6d21986); RestrictionSpacesOfStationsPartII (pull request 9230 at c369113); GlobalAndLocalRegisters (pull request 9167 at e7d3cee); PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (pull request 9112 at cd41dea); RestrictionSpacesOfStationsPartV (pull request 9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (pull request 8425 at aa68aba)
      sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  It reads 89 of the 244 citations; the other 155 are those of the six board-design suppliers, checked by hand in their designs.
- Filed text: the seven opening paragraphs, §§1–26 and the three closing fields compared again with the README. Every statement, constant and status is carried; §22(b) is carried as `corrected: F01` (one lamp with res x > res μ_s refutes the filed second clause, and the library's reach_rank has the hypothesis x ≤ Σ_i μ(u_i)); the citations follow the layer numbering of the cited roadmaps; the end goal of the filed "Why it matters" is the Summary's first sentence, in the README's words. The repair of round 1 changed no filed statement.

Filed text: 36 sections compared; departures: none

Source independence: 28 sections compared with 2 sources by word sequences (the README against the 45 restated files of OAI26lib and the text of OAI26TSF: 9 shared eight-word sequences, all formulas or the manuscript's title) and 16 statement headers read side by side, none shared; largest share OAI26lib, all 28 Locators lines; contents compared with OAI26lib (folders Sections and Blues, 45 files grouped many to one into 26 sections in the order the Needs lines force) and OAI26TSF §§15.1–15.2: independent.

Research link: Sections and cold slots are two contracts of the hall from which InterpolationAtRetainedPlacesPartV proves interpolation at all retained places (OAI26TSF Theorem 15.1; OpenAI, 2026), which the collection applies to zeros and ranks of elliptic L-functions and to Tate–Shafarevich groups. Rests on the README Summary and OAI26TSF §15.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for OAI26lib (openai/math, lean/OAI, commit 25d68c0) and OAI26TSF (OpenAI Math Release preprint, 2026), both unrefereed. Field: mathematics. No cited author matches the pull request's author. Lowest rung far above the pins.

## Not verifiable

- The steps marked T2 (comparisons among scales closed by the library's tactics, for example s.t ≤ bar for live and plus slots in 5.19(a) and strings/n ≲ 0 in 4.18(b)): the library was read as text and nothing was built.
- The six suppliers that exist only on the board were read in their accepted designs (InterpolationAtRetainedPlaces also in its package under review, whose headings equal its design's); a later package of one of them may renumber, and the Conventions say the citations then follow.
- The words listed as having other meanings in other roadmaps were checked for RestrictionSpacesOfStationsPartVI and HyperfiniteLengthCategoriesPartV only in this round.

## Source issues

- none

## For the human reviewers

- Licence: openai/math is Apache-2.0 with the copyright placeholder unfilled; manuscript and library are machine-written and unrefereed (`sources.toml`, both entries). The README restates and quotes neither.
- Six suppliers (HyperfiniteLengthCategories, InterpolationAtRetainedPlaces, their Parts II and III) are still board designs only; 155 Needs citations of them stay unread by the section check until those roadmaps reach the roadmap repository (README line 33).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3622c67edcca9e5888575ff5ac47b789c0b96c81", "job": "RT-InterpolationAtRetainedPlacesPartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
