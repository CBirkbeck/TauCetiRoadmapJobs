<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46713#issuecomment-8099112345 -->
Red team round 1 pass a (claude) of 92b0f4f

Verdict: accepted

**Source independence:** 26 passages compared with 2 sources (15 at the locators of OAI26TSF, 11 docstrings and statements of OAI26lib), none shared beyond formulas and the collection's names; largest share OAI26lib, all 28 Locators lines (OAI26TSF is cited in the Comparisons only, at 15 printed locators); contents compared with OAI26lib (its folders Sections and Blues, 45 files, grouped here many to one into 26 sections in the order the Needs lines force) and with OAI26TSF §§15.1–15.2: independent.

**Research link:** Sections and cold slots are two contracts of the hall from which InterpolationAtRetainedPlacesPartV proves interpolation at all retained places (OAI26TSF Theorem 15.1; OpenAI, 2026), which the collection applies to zeros and ranks of elliptic L-functions and to Tate–Shafarevich groups. Rests on the README Summary and OAI26TSF §15.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for OAI26lib (openai/math, lean/OAI, commit 25d68c0) and OAI26TSF (OpenAI Math Release preprint, 2026), both unrefereed. Field: mathematics. No cited author matches the pull request's author. Lowest rung far above the pins.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; two small corrections and one format note, none blocking. I read every line of the README (1134 lines), of `Suggested.lean` and of the filed text, opened all 79 supplier sections that the 231 `*Needs:*` citations name, resolved all 322 library declaration names of the Locators lines in their 45 files at commit 25d68c0, and recomputed every Check. The mathematics I could test is correct, and the package carries the filed text.

## C01 — The integer box of InterpolationAtRetainedPlaces is its §2.7, and the README sends the reader to §2.8.

In the Conventions, under "Words with other meanings" (line 46), Box(w, x) of 1.1 is distinguished from "the integer box of InterpolationAtRetainedPlaces §2.8". A reader who opens that section finds small decks and cubes, and no box of integers. In the design of that roadmap (`packages/InterpolationAtRetainedPlaces/design/README.md`), §2.7 "Boxes of integers" defines side(x) = ⌈e^x⌉ and the box X(x) = {0, …, side(x) − 1}; §2.8 is "Small decks and cubes". Its own numbering table says the same (§§5–11 are 2.5–2.11, "integer boxes" being the seventh). Write §2.7.

## C02 — Two routes use a supplier section that their Needs lines do not list.

A reader who schedules a section from its `*Needs:*` line misses one prerequisite in each case; the supplier roadmap is already on the line, so no edge between roadmaps is lost.

In 2.7 (line 326), clause (b) states k = logUnit(n)·rolls and its route starts from base(n)^rolls = 2^k and widthTape = rolls·L·log 2/n. That identity is the definition of k in InterpolationAtRetainedPlacesPartII §2.11 ("k = logUnit(n)·rolls … W = k·log 2/n"), which OffBook imports through On of the dial (its §5.28). The Needs line lists 1.1, 1.9 and 5.28 of that roadmap and not 2.11. Add InterpolationAtRetainedPlacesPartII 2.11 to the Needs line of 2.7 and to the Dependencies of Layer 2.

In 2.10 (line 409), the route of (b) cites RestrictionSpacesOfStationsPartII §1.2(c) for ht(natMat m) ≤ logSize m, and the statement uses Pass, which that section defines; the Needs line lists §§1.4, 1.5, 2.7 and 3.8 of that roadmap and not §1.2. Add RestrictionSpacesOfStationsPartII §1.2 there and in the Dependencies.

## N01 — The 147 Needs citations of the six suppliers that exist only as board designs are written without the section sign, and nothing reads them until those roadmaps are in the roadmap repository.

HyperfiniteLengthCategories and InterpolationAtRetainedPlaces with their Parts II and III are cited as `Name 2.7`, the ten other suppliers as `Name §2.7` (Conventions, line 33). I ran the section check on two altered copies of the README: a bare id of a readable supplier that does not exist is refused, and a bare id of a readable supplier that equals the number of a later section of this roadmap creates no cycle; so the bare form after a full name is read as that roadmap's section, and no edge is lost or invented. For the six names the check reads nothing today, since no roadmap of that name is on main or in an open pull request; its "0 findings" therefore covers 84 of the 231 citations, and I checked the other 147 by hand (table below). When those six roadmaps are readable, the citations would take the sign like the others, and the Conventions sentence on the bare form would go.

## Questions for the author

- none

## Statements and Checks recomputed

`Suggested.lean` declares nothing (0 declarations; its namespace is empty), so the table has README targets only.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.27(a)–(c) | K², Y ≠ T lines; Y = T a line; T = ⊥; Y ≤ T | dim((Y⊔T)/T) = 2 − 1 = 1 = 1 − 0; Y = T: both sides 0, and Y → Y/Y is the zero map of a line, so (c) fails without Y ⊓ T = ⊥; T = ⊥: φ = id; Y ≤ T: both objects have dimension 0 | true; route follows from HyperfiniteLengthCategoriesPartIII §§2.7(d), 3.9(c), 3.13(a) as quoted | none |
| 1.1(a) | u = w = 0, coordinates 1, 1; u < 0 | 1 + 1 = 2 ≤ e¹ ≈ 2.718, and 2 > e⁰; an integer with absolute value ≤ e^u < 1 is 0 | true | none |
| 1.1(b) | k = 2: c = −1 at w = 0; c = ±2 at w = log 2; k = 0 | 2e⁰ = 2 < 4, residue 3 ↦ −1 since −2 ∈ (−4, 4]; 2e^(log 2) = 4 = 2^k and 2 ≡ −2 mod 4; k = 0 forces e^w < 1/2, so c = 0 | true; strict inequality needed | none |
| 1.1(c) | against the supplier's cap | per voice (w + 2)/n, summed over #T voices | equals InterpolationAtRetainedPlacesPartIII §4.17(b) with subadditivity | none |
| 1.2(a)–(d) | M = 1, M = 2·1, m = 2^k | weights 1 = e⁰ and 2 = e^(log 2); Box(0) coordinate 1 doubled is 2 > e⁰; 2^k ≡ 0 in ℤ/2^k | true; Budgeted(2·1, 0) fails as the Check says | none |
| 1.3(a)–(b) | u = w = 0, m = 55, k = 12 and k = 11; m = 2 | log 55 ≈ 4.007 ≥ 4; 8.007 ≤ 12·log 2 ≈ 8.318; 11·log 2 ≈ 7.625 < 8.007; 1 + 2·0 = −1 + 2·1; in the route log 2 + v + 1 < v + 4 and u + 1 − log m ≤ −3 | true | none |
| 1.3(d) | W = max(span_f(a), span_g(b) + u/n) | max(w₁, w₂) + 1 ≤ nW + 1 ≥ 0, cap #T·(nW + 3)/n | true | none |
| 1.3(e)–(f) | the three inequalities of the route of (f) | nx − n·fold + 4 ≤ log m − 6; ≤ k·log 2 − 6; n(y − fold) + log m + 4 ≤ k·log 2 + 1 − 10 + 4 = k·log 2 − 5 | hypotheses of (e) hold | none |
| 2.4(a)–(d) | k = cubeKey x, a = here, M = 1; x = 0 | width x, u = 0: x ≲ x; dim ≤ unit·res 0 = 0, so axis(0) = ⊥ | true | none |
| 2.5(a)–(b) | (0, x, m = 1); (x, y, m = 1) | logSize 1 = 0; left side 0 + unit·res x ≤ dim(⊥ ⊔ axis x); at m = 1, x ≤ 0 forces x = 0 | (b) from (a) and 2.4(d); matches the library's pair_through | none |
| 2.5(c) | master = bar² with bar ≥ 2 | 12·master + 4 < rolls ≤ 2·widthTape gives 6·master + 2 ≤ widthTape; 2·master + 1 ≤ 6·master + 2 | true from InterpolationAtRetainedPlacesPartII §§1.1(a), 5.28 and HyperfiniteLengthCategoriesPartII §5.14(b), (c) | none |
| 2.6(a)–(g) | (g): w = min(x, logSize m) | w ≥ 0, w ≈ x; y + logSize m ≤ master + master + 1 ≤ widthTape; (f): 2·overhead/n tiny since overhead is moderate at u < G and n exceeds the standard powers of v(sharp) | true; the Check of (g) gives equality when Size(x + y) | none |
| 2.7(a)–(d) | n = 3; base^rolls in place of base^(rolls−1) | ⌊3/log 2⌋ = ⌊4.328⌋ = 4; 3 ≤ 4·log 2 + 1 ≈ 3.773; with rolls the inequality reads n ≤ 1; (c): unit·res 1 ≤ dim slide(m)(axis 1) ≤ dim axis(1) = unit, kernel 0 | true; clauses are those of Canopy in InterpolationAtRetainedPlacesPartII §1.9 | C02 |
| 2.8(a)–(c) | (y, bar − y, bar); Pass(x, x, 2·1) | unit·B = unit·res y + unit·res(bar − y); meet ≤ 0; ht(2·1) = log 2/n tiny, x + log 2/n > x; x + ht A ≤ y + 1 < bar | true; fields equal the library's Bound | none |
| 2.9 | K², Y = ⟨e₁⟩, T = ⟨e₂⟩ and T = ⟨e₁ + e₂⟩ | (a, b) ↦ (a, 0); (a, b) = (a − b)e₁ + b(e₁ + e₂) ↦ (a − b, 0) | true; baste depends on T | none |
| 2.10(a)–(d) | m = 1; the nine clauses | x ≈ 0, dim V(x) = 0, copair reduces to vx(y, w, 1) with dim V(y) = dim V(w); clause by clause against RestrictionSpacesOfStationsPartII §3.8 (1)–(9) | true | C02 |
| 2.11 | fields (1)–(6) | clamp of x lies in [0, bar]; (2) unit·res(clamp) ≤ unit·B | matches hem_bound and span of the library | none |
| 3.12(a)–(b) | g = 0 | tOh = 0, heardEnt(f, 0) = heardEnt(f): heardEnt(id) ≤ crowd; the route: e_d + ent(hear f) = ent(id) added to the Ruzsa line | true; (kernel) of Grading gives every field of StepsTo | none |
| 3.13(a)–(e) | f = 0 | hear(x, 0) constant c: entries ghost_j(c)·e_(F, p^j U)(1) = 0 on a positive cell (unit law of PressureLawsAndTaggedPackets §1.3); basic set {Late}; nonemptiness of a basic set from 3.12(a) | true | none |
| 3.14(a)–(b) | g = 0; k = (f, g) | ker k ≤ ker f and dim im k ≤ dim im f force equal kernels | true | none |
| 4.15(a)–(d) | hypotheses of (d) against the quiet bound | Curtained gives surcharge ≤ N, Tight at n(u − fold) is Soft(u), wash is Hears; #T voices × 1/n | true | none |
| 4.16(a)–(g) | w = 6·loud; radii | 6·master·n + 2n ≤ widthTape·n = k·log 2 and log 2 + w < w + 2; 5·loud + 1 ≤ 6·loud as loud ≥ 4 | true; a reader radius 6·loud would leave differences at 6·loud + 1 | none |
| 4.17(a)–(e) | cube advert | axis(x) = pull(cable(cubeKey x)); radius n(x − fold) ≤ loud | true | none |
| 4.18(a)–(d) | I empty; one slot | Σ μ = 0 forces x = 0 and axis(0) = ⊥; one slot: u = μ_t ≤ master | true | none |
| 5.19(a)–(d) | band (1, 2), t = 1; t = 2·bar | μ = log 2 ≈ 0.693 < 1; 2·bar ≤ bar² and 2·bar > bar | true | none |
| 5.20(a)–(d) | y = μ_s | dim ribbon ≥ dim V(x) = dim graph; vert = ⊥, dom = ⊤ | true | none |
| 5.21(a)–(d) | A = B = 0 | br(s, 0) = 2·br(s, 0) = 0, not bijective when unit·log 2 > 0; priceB(0) = 0 ≤ master | true; Full needed | none |
| 5.22(a)–(d) | I empty; one lamp at x = μ_s; res x > res μ_s | 0 = unit·min(res x, 0); rank id = unit·res μ_s; rank unit·res μ_s < unit·res x | true; the hypothesis x ≤ Σ μ(u_i) governs both clauses of (b), as the library's reach_rank has it | none |
| 5.23(a)–(c) | notch x of s | μ_fore + μ_aft = t·(log(x/a) + log(b/x)) = μ_s; cold-page clauses (1)–(13) and plus-page (1)–(3) one by one | true | none |
| 5.24(a)–(c) | X = Y = K, graph of 2x; T = K × K; X = 0, R = 0 × K, T = ⊥ | 0 + 1 ≤ 1; 1 + 1 > 1; without sample(0): 0 ≤ 1 and R ≠ T | true; proof of (a) rechecked line by line | none |
| 5.25(a)–(c) | f = 0 | 0 is bought at every client; emitCols(u, v) = ev(c.s, c.y)v; vert = ker ev | true | none |
| 5.26, 5.28 | Colored of the supplier against (1)–(6) | the supplier's five clauses, with the sale inside the first, are the six here | matches blues and colored_jazz; PrismAPI and WAPI are proved in PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9(d) | none |
| Conventions | k = 2 residues 3 and 2; n = 3 | 3 ↦ −1; 2 ↦ +2 (4 ∈ (−4, 4]) against −2 in two's complement; 4·log 2 ≈ 2.773 ∈ [2, 3] | true | none |

## Supplier citations of the sections

"board design" is `packages/<Name>/design/README.md` on this branch (the roadmap is neither on main nor in an open pull request); "open head" is the head of the open pull request that adds the roadmap.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | the definition; axiom (Z) gives ker(U, f) |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | (b) strict monotonicity, dim U = 0 iff ⊥; (c) rank–nullity, images, products; (d) modularity |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | (a) objects and classes; (c) dim X = dim num − dim den; (d) hull |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | (a) descending arrows; (b) products and their dimension |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | (a) injectivity by kernel at ⊤, the two dimension criteria; (b) inverses |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | (a) a zone as the object (A, Y, ⊥); maps between such objects |
| 1.1 | InterpolationAtRetainedPlaces 2.6 | yes (board design) | yes | (a) finite subadditivity of ent under the flow laws |
| 1.1 | InterpolationAtRetainedPlacesPartIII 4.16 | yes (board design) | yes | seats, songs, E(r); (d) the quiet bound H_d(f)/E ≤ 1/n |
| 1.1 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (board design) | yes | (a) record, replay; (b) Within, Timbre and the cap (x + 2)/n; (c) sing, drive, shades |
| 1.1 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | (a) panels, record∘replay = id, strut, spools; (b) floor, call, hear, the tuner |
| 1.1 | InterpolationAtRetainedPlacesPartII 2.11 | yes (board design) | yes | k = logUnit(n)·rolls, W = k·log 2/n |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | flows, contexts, ent_c, Dom with a spectator |
| 1.1 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | (f) ent(h∘f) ≤ ent(f), equality for injective h, constants have ent 0 |
| 1.2 | InterpolationAtRetainedPlacesPartIII 1.1 | yes (board design) | yes | (a) table; (b) integer grid matrices; (c) strut(table A) = track A, slide(d) = track(natMat d) |
| 1.2 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (board design) | yes | (a) record, replay; (b) Within, Timbre and the cap (x + 2)/n; (c) sing, drive, shades |
| 1.2 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | (a) panels, record∘replay = id, strut, spools; (b) floor, call, hear, the tuner |
| 1.2 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | (a) act; (b) surcharge and the third bound; (c) overhead moderate at u |
| 1.2 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes | rowHt = log⁺ of the row-sum size |
| 1.2 | RestrictionSpacesOfStations §1.3 | yes (open head) | yes | u-guarded matrices; (b) the identity is 0-guarded; (c) last clause, integer boxes |
| 1.2 | ActivationOfProjectedProductsPartII §1.2 | yes (open head) | yes | (b): a function of maps of type K has type K |
| 1.3 | InterpolationAtRetainedPlacesPartII 3.17 | yes (board design) | yes | flyers, fold = N^(−10), tix, Print |
| 1.3 | InterpolationAtRetainedPlacesPartII 5.29 | yes (board design) | yes | adverts, Fit, tickets |
| 1.3 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (board design) | yes | (a) record, replay; (b) Within, Timbre and the cap (x + 2)/n; (c) sing, drive, shades |
| 1.3 | InterpolationAtRetainedPlacesPartIII 4.18 | yes (board design) | yes | (a) Curtained; (b) Released and the release statement; (c) flickers |
| 1.3 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | (a) panels, record∘replay = id, strut, spools; (b) floor, call, hear, the tuner |
| 1.3 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | (b) the size–image law |
| 1.3 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | (a) projection along an arrow; (c) ores, fineness, prod |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | (f) ent(h∘f) ≤ ent(f), equality for injective h, constants have ent 0 |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, bar, master, fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.29 | yes (board design) | yes | adverts, Fit, tickets |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card, cart; Spot, Size, Handy; live and plus slots are Spot, CheapB families Handy |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | yes | cubeKey, cardKey, cartKey |
| 2.4 | InterpolationAtRetainedPlacesPartIII 4.19 | yes (board design) | yes | (a) the high scenery is Curtained (and 4.19′ without PrismAPI, WAPI) |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | (a) unit = res(strings) > 0, vol = strings·width; (b) paths; (c) lots, cables, pull, push; (d) Feed, combine |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | (b) the size–image law |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | (a) axis, the liner; (b) Starry; (c) Span; (d) cable floor, height 0; (e) pairzone and its floor; 5.24′ |
| 2.4 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | yes | (a) grids, gloss, scoped, represents; (b) grid motors, strut = track on represented matrices |
| 2.4 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | (iv) dim U ≤ res vol; (v) zone of an ore, images along projections, products |
| 2.4 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of propositions and connectives |
| 2.4 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | (b) strict monotonicity, dim U = 0 iff ⊥; (c) rank–nullity, images, products; (d) modularity |
| 2.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.1 | yes (board design) | yes | (a) R = QS_(3·10^8), rolls = QN_(5·10^8) |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.9 | yes (board design) | yes | logUnit, base, slide, Canopy with its five clauses |
| 2.5 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, bar, master, fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold |
| 2.5 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card, cart; Spot, Size, Handy; live and plus slots are Spot, CheapB families Handy |
| 2.5 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | (b) the size–image law |
| 2.5 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | (a) axis, the liner; (b) Starry; (c) Span; (d) cable floor, height 0; (e) pairzone and its floor; 5.24′ |
| 2.5 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | (a) vert, natMat, logSize, fare; (b) ht, OK, Full, CheapB, Pass; (c) ht(natMat m) ≤ logSize m; (d) step |
| 2.5 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of propositions and connectives |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | (a) the four relations; (b) their laws |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny elements |
| 2.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes (board design) | yes | (b) 1 ≺ Q_j at Q_i for i < j; (c) v(QS_i) equivalent to Q_i; (e) the Ej |
| 2.5 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | (b) strict monotonicity, dim U = 0 iff ⊥; (c) rank–nullity, images, products; (d) modularity |
| 2.6 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, bar, master, fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold |
| 2.6 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card, cart; Spot, Size, Handy; live and plus slots are Spot, CheapB families Handy |
| 2.6 | InterpolationAtRetainedPlacesPartIII 1.1 | yes (board design) | yes | (a) table; (b) integer grid matrices; (c) strut(table A) = track A, slide(d) = track(natMat d) |
| 2.6 | InterpolationAtRetainedPlacesPartIII 3.11 | yes (board design) | yes | (a) scope laws on plain sheets |
| 2.6 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | (a) axis, the liner; (b) Starry; (c) Span; (d) cable floor, height 0; (e) pairzone and its floor; 5.24′ |
| 2.6 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes | (c) u < r < h < G ≤ sharp, 1 ≺ T, T⁴ ≺ n at v(sharp) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | (a) vert, natMat, logSize, fare; (b) ht, OK, Full, CheapB, Pass; (c) ht(natMat m) ≤ logSize m; (d) step |
| 2.6 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | (a) act; (b) surcharge and the third bound; (c) overhead moderate at u |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | yes | (a) grids, gloss, scoped, represents; (b) grid motors, strut = track on represented matrices |
| 2.6 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | Strip(x) is 0 ≤ x ≤ bar; (b) every width satisfies Strip |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | (a) the four relations; (b) their laws |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes | (b) scales and v(G) ≥ 2; (d) moderate and tiny elements |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | (b) strict monotonicity, dim U = 0 iff ⊥; (c) rank–nullity, images, products; (d) modularity |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.1 | yes (board design) | yes | (a) R = QS_(3·10^8), rolls = QN_(5·10^8) |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.9 | yes (board design) | yes | logUnit, base, slide, Canopy with its five clauses |
| 2.7 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, bar, master, fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | (a) unit = res(strings) > 0, vol = strings·width; (b) paths; (c) lots, cables, pull, push; (d) Feed, combine |
| 2.7 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | (iv) dim U ≤ res vol; (v) zone of an ore, images along projections, products |
| 2.7 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | (a) vert, natMat, logSize, fare; (b) ht, OK, Full, CheapB, Pass; (c) ht(natMat m) ≤ logSize m; (d) step |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | the definition; axiom (Z) gives ker(U, f) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | (b) strict monotonicity, dim U = 0 iff ⊥; (c) rank–nullity, images, products; (d) modularity |
| 2.8 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes | widths (moderate at d), live slots; (b) 1 ≺ bar at v(d) |
| 2.8 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | (a) vert, natMat, logSize, fare; (b) ht, OK, Full, CheapB, Pass; (c) ht(natMat m) ≤ logSize m; (d) step |
| 2.8 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | (a) motors, track; (b) liners, plain sheets, V(x), X(s), V₂ |
| 2.8 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | Strip(x) is 0 ≤ x ≤ bar; (b) every width satisfies Strip |
| 2.8 | RestrictionSpacesOfStations §5.18 | yes (open head) | yes | (a) red_p monotone, red_p(0) = 0, f(red_p U) ≤ red_p(f U) |
| 2.8 | RestrictionSpacesOfStations §5.19 | yes (open head) | yes | (a) ht(0) = 0, ht(f U) ≤ ht U; (c) on height 0, red_p commutes with ⊓ and ⊔ |
| 2.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes | (a) the four relations; (b) their laws |
| 2.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | (a) R_G, val, x ≤ y iff val x ≤ₐ val y; (b) res |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | (b) strict monotonicity, dim U = 0 iff ⊥; (c) rank–nullity, images, products; (d) modularity |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | the definition; axiom (Z) gives ker(U, f) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | (a) objects and classes; (c) dim X = dim num − dim den; (d) hull |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | (a) descending arrows; (b) products and their dimension |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | (a) maps, pairing, copair; (c) rank–nullity, dim graph f = dim X |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | (a) injectivity by kernel at ⊤, the two dimension criteria; (b) inverses |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes | (a) a zone as the object (A, Y, ⊥); maps between such objects |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | closure rules of legality |
| 2.10 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | (a) motors, track; (b) liners, plain sheets, V(x), X(s), V₂ |
| 2.10 | RestrictionSpacesOfStationsPartII §1.5 | yes (open head) | yes | (a) crops |
| 2.10 | RestrictionSpacesOfStationsPartII §2.7 | yes (open head) | yes | printings, plates, permit, ver(s, A) = br(s, vert A) |
| 2.10 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | SectionPage, clauses (1)–(9) |
| 2.10 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | Strip(x) is 0 ≤ x ≤ bar; (b) every width satisfies Strip |
| 2.10 | RestrictionSpacesOfStations §5.19 | yes (open head) | yes | (a) ht(0) = 0, ht(f U) ≤ ht U; (c) on height 0, red_p commutes with ⊓ and ⊔ |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | (a) descending arrows; (b) products and their dimension |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | (a) injectivity by kernel at ⊤, the two dimension criteria; (b) inverses |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | (a) unit = res(strings) > 0, vol = strings·width; (b) paths; (c) lots, cables, pull, push; (d) Feed, combine |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | (a) axis, the liner; (b) Starry; (c) Span; (d) cable floor, height 0; (e) pairzone and its floor; 5.24′ |
| 2.11 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | SectionPage, clauses (1)–(9) |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | (a) panels, record∘replay = id, strut, spools; (b) floor, call, hear, the tuner |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | (b) the size–image law |
| 3.12 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | (a) projection along an arrow; (c) ores, fineness, prod |
| 3.12 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | flows, contexts, ent_c, Dom with a spectator |
| 3.12 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | yes | setups, desks, H_x, e_x, Carries, Vanish |
| 3.12 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes | Grading; clauses (merge) and (kernel) |
| 3.12 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | (f) ent(h∘f) ≤ ent(f), equality for injective h, constants have ent 0 |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes (open head) | yes | (a), first clause: the flow of the setup of every kit satisfies the flow laws |
| 3.12 | PressureLawsAndTaggedPacketsPartV §1.1 | yes (open head) | yes | decks, independent sums, map |
| 3.12 | PressureLawsAndTaggedPacketsPartV §1.2 | yes (open head) | yes | (d) ent(x) ≤ ent(x + z); (e) the Ruzsa inequality with a homomorphism |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, bar, master, fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold |
| 3.13 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | (a) panels, record∘replay = id, strut, spools; (b) floor, call, hear, the tuner |
| 3.13 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | (a) unit = res(strings) > 0, vol = strings·width; (b) paths; (c) lots, cables, pull, push; (d) Feed, combine |
| 3.13 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | (a) projection along an arrow; (c) ores, fineness, prod |
| 3.13 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | (iv) dim U ≤ res vol; (v) zone of an ore, images along projections, products |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of propositions and connectives |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (board design) | yes | (a) dom, vert; (b) dim vert + dim dom = dim R; (c) lifting; (d) graphs |
| 3.13 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | yes | setups, desks, H_x, e_x, Carries, Vanish |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 3.14 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, bar, master, fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | (a) unit = res(strings) > 0, vol = strings·width; (b) paths; (c) lots, cables, pull, push; (d) Feed, combine |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | (b) the size–image law |
| 3.14 | PressureLawsAndTaggedPackets §1.8 | yes (open head) | yes | the flow laws; invariance under reindexing |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes (open head) | yes | (a), first clause: the flow of the setup of every kit satisfies the flow laws |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes | (a) R_G, val, x ≤ y iff val x ≤ₐ val y; (b) res |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes | (b) strict monotonicity, dim U = 0 iff ⊥; (c) rank–nullity, images, products; (d) modularity |
| 4.15 | InterpolationAtRetainedPlaces 1.4 | yes (board design) | yes | spectrum wires, spray, act(A) on wires |
| 4.15 | InterpolationAtRetainedPlaces 2.6 | yes (board design) | yes | (a) finite subadditivity of ent under the flow laws |
| 4.15 | InterpolationAtRetainedPlacesPartII 3.17 | yes (board design) | yes | flyers, fold = N^(−10), tix, Print |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.15 | yes (board design) | yes | (a) Soft; (b) Reach |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.16 | yes (board design) | yes | seats, songs, E(r); (d) the quiet bound H_d(f)/E ≤ 1/n |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (board design) | yes | (a) record, replay; (b) Within, Timbre and the cap (x + 2)/n; (c) sing, drive, shades |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.18 | yes (board design) | yes | (a) Curtained; (b) Released and the release statement; (c) flickers |
| 4.15 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | (a) panels, record∘replay = id, strut, spools; (b) floor, call, hear, the tuner |
| 4.15 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | (a) unit = res(strings) > 0, vol = strings·width; (b) paths; (c) lots, cables, pull, push; (d) Feed, combine |
| 4.15 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | (a) projection along an arrow; (c) ores, fineness, prod |
| 4.15 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | yes | setups, desks, H_x, e_x, Carries, Vanish |
| 4.15 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI, the world rules and the tag rule |
| 4.15 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | (f) ent(h∘f) ≤ ent(f), equality for injective h, constants have ent 0 |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, bar, master, fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.29 | yes (board design) | yes | adverts, Fit, tickets |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card, cart; Spot, Size, Handy; live and plus slots are Spot, CheapB families Handy |
| 4.16 | InterpolationAtRetainedPlacesPartIII 1.1 | yes (board design) | yes | (a) table; (b) integer grid matrices; (c) strut(table A) = track A, slide(d) = track(natMat d) |
| 4.16 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | (a) vert, natMat, logSize, fare; (b) ht, OK, Full, CheapB, Pass; (c) ht(natMat m) ≤ logSize m; (d) step |
| 4.16 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of propositions and connectives |
| 4.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 4.17 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card, cart; Spot, Size, Handy; live and plus slots are Spot, CheapB families Handy |
| 4.17 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | yes | cubeKey, cardKey, cartKey |
| 4.17 | InterpolationAtRetainedPlacesPartIII 4.19 | yes (board design) | yes | (a) the high scenery is Curtained (and 4.19′ without PrismAPI, WAPI) |
| 4.17 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | (a) axis, the liner; (b) Starry; (c) Span; (d) cable floor, height 0; (e) pairzone and its floor; 5.24′ |
| 4.17 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | (a) vert, natMat, logSize, fare; (b) ht, OK, Full, CheapB, Pass; (c) ht(natMat m) ≤ logSize m; (d) step |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of propositions and connectives |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook, bar, master, fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card, cart; Spot, Size, Handy; live and plus slots are Spot, CheapB families Handy |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.34 | yes (board design) | yes | cubeKey, cardKey, cartKey |
| 4.18 | InterpolationAtRetainedPlacesPartIII 4.15 | yes (board design) | yes | (a) Soft; (b) Reach |
| 4.18 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | (a) axis, the liner; (b) Starry; (c) Span; (d) cable floor, height 0; (e) pairzone and its floor; 5.24′ |
| 4.18 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | slots, apartness, μ = tℓ; (b) 0 < ℓ < 1; (c)–(d) cells and restrictions |
| 4.18 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | small types (its clause (d)) |
| 4.18 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI, the world rules and the tag rule |
| 5.19 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card, cart; Spot, Size, Handy; live and plus slots are Spot, CheapB families Handy |
| 5.19 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | (a) axis, the liner; (b) Starry; (c) Span; (d) cable floor, height 0; (e) pairzone and its floor; 5.24′ |
| 5.19 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes | widths (moderate at d), live slots; (b) 1 ≺ bar at v(d) |
| 5.19 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | (a) motors, track; (b) liners, plain sheets, V(x), X(s), V₂ |
| 5.19 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | (a) plus slots, PlusPage clauses (1)–(3) |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | slots, apartness, μ = tℓ; (b) 0 < ℓ < 1; (c)–(d) cells and restrictions |
| 5.19 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | Strip(x) is 0 ≤ x ≤ bar; (b) every width satisfies Strip |
| 5.20 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card, cart; Spot, Size, Handy; live and plus slots are Spot, CheapB families Handy |
| 5.20 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | (a) axis, the liner; (b) Starry; (c) Span; (d) cable floor, height 0; (e) pairzone and its floor; 5.24′ |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | (a) objects and classes; (c) dim X = dim num − dim den; (d) hull |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | (a) descending arrows; (b) products and their dimension |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (board design) | yes | (a) dom, vert; (b) dim vert + dim dom = dim R; (c) lifting; (d) graphs |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | (a) maps, pairing, copair; (c) rank–nullity, dim graph f = dim X |
| 5.20 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI, the world rules and the tag rule |
| 5.21 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card, cart; Spot, Size, Handy; live and plus slots are Spot, CheapB families Handy |
| 5.21 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | (a) vert, natMat, logSize, fare; (b) ht, OK, Full, CheapB, Pass; (c) ht(natMat m) ≤ logSize m; (d) step |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (board design) | yes | (a) descending arrows; (b) products and their dimension |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | (a) injectivity by kernel at ⊤, the two dimension criteria; (b) inverses |
| 5.21 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of propositions and connectives |
| 5.22 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes | small types (its clause (d)) |
| 5.22 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes | (a) small types; (b) residue sums |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | (a) maps, pairing, copair; (c) rank–nullity, dim graph f = dim X |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | (a) injectivity by kernel at ⊤, the two dimension criteria; (b) inverses |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | (c) the tuple map Πf and single_i |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | (d) dim Π_i A_i = Σ_i dim A_i |
| 5.22 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | slots, apartness, μ = tℓ; (b) 0 < ℓ < 1; (c)–(d) cells and restrictions |
| 5.22 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI, the world rules and the tag rule |
| 5.23 | InterpolationAtRetainedPlaces 4.15 | yes (board design) | yes | notches, fore and aft, the pair map; (b) the dial (the supplier calls the systems wise) |
| 5.23 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card, cart; Spot, Size, Handy; live and plus slots are Spot, CheapB families Handy |
| 5.23 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | slots, apartness, μ = tℓ; (b) 0 < ℓ < 1; (c)–(d) cells and restrictions |
| 5.23 | RestrictionSpacesOfStationsPartII §2.7 | yes (open head) | yes | printings, plates, permit, ver(s, A) = br(s, vert A) |
| 5.23 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | SectionPage, clauses (1)–(9) |
| 5.23 | RestrictionSpacesOfStationsPartII §3.9 | yes (open head) | yes | ColdPage, clauses (1)–(13) |
| 5.23 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | (a) plus slots, PlusPage clauses (1)–(3) |
| 5.24 | RestrictionSpacesOfStationsPartII §3.13 | yes (open head) | yes | MM(s, x, y, A) |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | (a) objects and classes; (c) dim X = dim num − dim den; (d) hull |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (board design) | yes | (a) dom, vert; (b) dim vert + dim dom = dim R; (c) lifting; (d) graphs |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | (a) maps, pairing, copair; (c) rank–nullity, dim graph f = dim X |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes | (a) injectivity by kernel at ⊤, the two dimension criteria; (b) inverses |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI, the world rules and the tag rule |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.29 | yes (board design) | yes | adverts, Fit, tickets |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.32 | yes (board design) | yes | NilSale; its theorem under OffBook and PrismAPI |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card, cart; Spot, Size, Handy; live and plus slots are Spot, CheapB families Handy |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | (a) cartzone; (b) Colored (five clauses, the sale inside the first); (c) Guard; (d) cart floor and price; 5.25′ |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.8 | yes (open head) | yes | emitCols, maskCols, bill |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes | (a) Quota, quotes; (b) clients, bought (0 is bought), filled, cashBound; (c) costCart, Sale |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | (a) objects and classes; (c) dim X = dim num − dim den; (d) hull |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (board design) | yes | (a) dom, vert; (b) dim vert + dim dom = dim R; (c) lifting; (d) graphs |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes | (a) maps, pairing, copair; (c) rank–nullity, dim graph f = dim X |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | (c) the tuple map Πf and single_i |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (board design) | yes | (b) Σ_i single_i(eval_i x) = x |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes | (d) dim Π_i A_i = Σ_i dim A_i |
| 5.25 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI, the world rules and the tag rule |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.32 | yes (board design) | yes | NilSale; its theorem under OffBook and PrismAPI |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.33 | yes (board design) | yes | cube, card, cart; Spot, Size, Handy; live and plus slots are Spot, CheapB families Handy |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | (a) axis, the liner; (b) Starry; (c) Span; (d) cable floor, height 0; (e) pairzone and its floor; 5.24′ |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | (a) cartzone; (b) Colored (five clauses, the sale inside the first); (c) Guard; (d) cart floor and price; 5.25′ |
| 5.26 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes | (a) Quota, quotes; (b) clients, bought (0 is bought), filled, cashBound; (c) costCart, Sale |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | WAPI, the world rules and the tag rule |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | PrismAPI |
| 5.28 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes (open head) | yes | PrismAPI holds |
| 5.28 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (open head) | yes | (c) WAPI under PrismAPI; (d) WAPI holds |
| 5.28 | InterpolationAtRetainedPlacesPartII 5.32 | yes (board design) | yes | NilSale; its theorem under OffBook and PrismAPI |
| 5.28 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | (a) axis, the liner; (b) Starry; (c) Span; (d) cable floor, height 0; (e) pairzone and its floor; 5.24′ |
| 5.28 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | (a) cartzone; (b) Colored (five clauses, the sale inside the first); (c) Guard; (d) cart floor and price; 5.25′ |

## Verified sound

- Declarations read: 0 in `Suggested.lean` (none declared); its module docstring names the four headline theorems as not statable and what each lacks. The pinned Tau Ceti has no length category at a scale and no internal universe (searched for both), so none of the four is statable; nothing is padding.
- Targets read: 28 sections (0.27, 1.1–1.3, 2.4–2.11, 3.12–3.14, 4.15–4.18, 5.19–5.26, 5.28), every clause.
- Locators verified: 322 library declaration names in 45 files of OAI26lib at commit 25d68c0, all present in the file named; 17 statements compared with their signatures (Bound, track_pass, weld, apart, access, baste_eq, through, pair_through, sold_out, mask_fee, reach_rank, concert, blues, colored_jazz, detect_all, loud_fits, seat_covers). 15 locators of OAI26TSF verified at their printed pages (§8.2 p. 171, §8.2.3 p. 177, §15.1 p. 398, Theorem 15.1 and Definitions 15.2, 15.3 p. 399, §15.1.3 and Definitions 15.5, 15.6 p. 400, §15.1.4 and Definition 15.8 p. 401, §15.2 p. 406, the three paragraphs pp. 407–409). 6 Mathlib declarations found at the pin in the files named.
- Checks tested: 31, all true and none vacuous (each has a failing variant, given in the table).
- Sibling citations checked: 231 Needs citations of 79 sections of 16 roadmaps, all found and all stating what is used; the ids by which InterpolationAtRetainedPlacesPartV's design cites this roadmap (1.3, 2.6, 2.11, 3.13, 4.15–4.17, 5.26) exist here. No other roadmap states the second isomorphism theorem for zones (searched main, the open heads and the board's packages); HyperfiniteLengthCategoriesPartIII §3.14 has the quotients and not this statement, so 0.27 is stated here, with the sentence saying where it belongs, and the plan's one planned statement has its record.
- Headline theorems: the sections theorem (2.11, 5.28(a)), the cold-slot theorem (5.26, 5.28(b)), the coloured printing (5.28(c)), the second isomorphism theorem for zones (0.27).
- Policy: the pull request changes only this folder and its package report; no `set_option`, no `lemma`, no process narrative, no machine path in the README or the Lean file.
- Dependency check: `depcheck: 158 roadmaps, 835 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check: `sections: 0 finding(s) against 2959c83e5c5b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; it read ten suppliers at their open heads (N01 says what it did not read).
- The filed text was compared paragraph by paragraph: seven opening paragraphs, §§1–26, and the three closing fields. The row `corrected: F01` for §22(b) is sound: the filed second clause without x ≤ Σ_i μ(u_i) is refuted by one lamp with res x > res μ_s (rank unit·res μ_s < unit·res x), and the library's reach_rank carries the hypothesis. The slips listed as corrected (BooleanCircuitsAndBitArithmetic §4.2; the homes of step, slide, logUnit and base) are slips: step is defined in RestrictionSpacesOfStationsPartII §1.2(d), slide, logUnit and base in InterpolationAtRetainedPlacesPartII §1.9. The filed prime number theorem "PL I §15(b)" follows that roadmap's own text to Mathlib `Chebyshev.tendsto_theta_div_atTop`. Every filed status is carried as filed.

Filed text: 36 sections compared; departures: none

Source independence: 26 passages compared with 2 sources (15 at the locators of OAI26TSF, 11 docstrings and statements of OAI26lib), none shared beyond formulas and the collection's names; largest share OAI26lib, all 28 Locators lines (OAI26TSF is cited in the Comparisons only, at 15 printed locators); contents compared with OAI26lib (its folders Sections and Blues, 45 files, grouped here many to one into 26 sections in the order the Needs lines force) and with OAI26TSF §§15.1–15.2: independent.

Research link: Sections and cold slots are two contracts of the hall from which InterpolationAtRetainedPlacesPartV proves interpolation at all retained places (OAI26TSF Theorem 15.1; OpenAI, 2026), which the collection applies to zeros and ranks of elliptic L-functions and to Tate–Shafarevich groups. Rests on the README Summary and OAI26TSF §15.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for OAI26lib (openai/math, lean/OAI, commit 25d68c0) and OAI26TSF (OpenAI Math Release preprint, 2026), both unrefereed. Field: mathematics. No cited author matches the pull request's author. Lowest rung far above the pins.

## Not verifiable

- The steps marked T2 (comparisons among scales closed by the library's tactics, for example s.t ≤ bar for live and plus slots in 5.19(a), and strings/n ≲ 0 in 4.18(b)): the library was read as text and nothing was built.
- The six suppliers that exist only as board designs were read in `packages/<Name>/design/README.md` on this branch; a later package of one of them may renumber, and the Conventions say the citations then follow.
- The words listed as having other meanings in ObstructionToMixingPartIII, HyperfiniteLengthCategoriesPartV, ActivationOfProjectedProductsPartV and SimultaneousArithmeticRealizationPartIV were sampled (Budgeted, Scored, crowd, the colours of RestrictionSpacesOfStationsPartVI §§2.5, 2.7, 2.9), not all opened.

## Source issues

- none

## For the human reviewers

- Licence: openai/math is Apache-2.0 with the copyright placeholder unfilled; manuscript and library are machine-written and unrefereed (`sources.toml`, both entries). The README restates and quotes neither.
- Six suppliers (HyperfiniteLengthCategories, InterpolationAtRetainedPlaces, their Parts II and III) are board designs only; 147 Needs citations of them are unread by the section check until those roadmaps reach the roadmap repository (README line 33).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "92b0f4f215e7f8ed7ce826d114e69d777275a50e", "job": "RT-InterpolationAtRetainedPlacesPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
