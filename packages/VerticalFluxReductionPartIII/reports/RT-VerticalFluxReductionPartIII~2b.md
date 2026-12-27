<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47451#issuecomment-8115260493 -->
Red team round 2 pass b (claude) of 539621f

Verdict: needs_changes

**Source independence:** 23 passages compared with 3 sources (the 18 located statements of the two manuscripts and 5 further passages against the formal library), none shared; a scripted search of the README, the Lean file and the added unit against the two manuscripts and the 79 cached files of the library's folder EllipticRank/Flux found no common run of 7 words other than the manuscripts' titles; largest share OAI26lib, 30 of 48 locators; contents compared with OAI26lib (the files of EllipticRank/Flux the roadmap cites): the folder has no order of its own, the order of the sections is the chain of their needs lines, and the four layers are the roadmap's own grouping: independent.

**Research link:** 4.18 is the theorem `reduction` of OAI26lib (ER/Flux/Main.lean), which the formal proofs behind OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" and "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ", apply; the mixing is approachability in the sense of Blackwell (1956), as RegretMinimizationAndEquilibria 1.5 cites it. Rests on the README and on OAI26lib and OAI26TSF as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: OAI26lib (openai/math, commit 25d68c0) carries every statement of 1.1–4.18; the two manuscripts are unrefereed. Field: mathematics (number theory by nonstandard methods). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The 84 citations of VerticalFluxReductionPartII on the needs lines and in the Dependencies paragraphs carry no section sign, although that roadmap is now an open pull request, so the section check reads none of them

   Re-raised: RT-VerticalFluxReductionPartIII~1b/N02

   The repair of round 1 left the bare form for six suppliers because none of them had a README on main or at an open head, so that a signed citation was reported as naming no roadmap. For five of the six (VerticalFluxReduction, HyperfiniteLengthCategories and its Parts II, III and VI) that is still so. For VerticalFluxReductionPartII it is not: the roadmap is pull request 9487 of the roadmap repository, at head f08ad70, with the sections 1.1–5.19 under the ids this README cites. The Conventions ("How the suppliers are cited", line 23) still list it among the roadmaps written "with the name repeated before every id and no section sign", and the needs lines and Dependencies paragraphs cite it 84 times in that form (19 lines; the sections 1.1, 1.2, 1.3, 2.8, 3.9, 3.10, 3.11, 4.12, 4.16, 5.18 and 5.19). Six of those numbers (1.1, 1.2, 1.3, 3.10, 3.11, 4.16) are also sections of this roadmap, which is the case in which an unsigned id is dropped.

   What is lost: this is the supplier the roadmap leans on most (42 of the 136 citations on needs lines), its text is still under review, and a renumbering or a dropped clause there would pass unreported here, while the eight other readable suppliers are checked. I tested both directions. On a copy of the README with the nonexistent id `VerticalFluxReductionPartII 9.99` added to the needs line of 1.1, the section check reports nothing and does not list VerticalFluxReductionPartII among the roadmaps it read. On a copy in which each of the 84 citations takes the sign (`VerticalFluxReductionPartII §1.1`, and so on), the check lists "VerticalFluxReductionPartII (pull request 9487 at f08ad70)" among the heads it read and reports 0 findings; the dependency check is unchanged by the signs (0 problems, and with VerticalFluxReductionPartII placed after this roadmap in a test order it moves this roadmap after it in both forms, so the roadmap-level edge is not lost, only the section-level one).

   Nothing cited is wrong today: I opened the eleven sections at that head and each states what is used (table below). The smallest repair: write the sign before each of the 84 ids of VerticalFluxReductionPartII on the needs lines and in the four Dependencies paragraphs (the name stays repeated before every id), and take VerticalFluxReductionPartII out of the list of unsigned roadmaps in the Conventions sentence, which then names five. The other five stay as they are.

**Summary.** One finding (P2), on citations and not on the mathematics: one of the six suppliers that the needs lines cite without a section sign, VerticalFluxReductionPartII, is now an open pull request of the roadmap repository, so its 84 unsigned citations are the only citations of a readable supplier that the section check does not read. Every round-1 remark is repaired or settled, and no repair introduced an error. The 18 sections, their Checks and the supplier addition were recomputed and hold; no small correction and no format note.

Source independence: 23 passages compared with 3 sources (the 18 located statements of the two manuscripts and 5 further passages against the formal library), none shared; a scripted search of the README, the Lean file and the added unit against the two manuscripts and the 79 cached files of the library's folder EllipticRank/Flux found no common run of 7 words other than the manuscripts' titles; largest share OAI26lib, 30 of 48 locators; contents compared with OAI26lib (the files of EllipticRank/Flux the roadmap cites): the folder has no order of its own, the order of the sections is the chain of their needs lines, and the four layers are the roadmap's own grouping: independent.

Research link: 4.18 is the theorem `reduction` of OAI26lib (ER/Flux/Main.lean), which the formal proofs behind OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" and "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ", apply; the mixing is approachability in the sense of Blackwell (1956), as RegretMinimizationAndEquilibria 1.5 cites it. Rests on the README and on OAI26lib and OAI26TSF as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: OAI26lib (openai/math, commit 25d68c0) carries every statement of 1.1–4.18; the two manuscripts are unrefereed. Field: mathematics (number theory by nonstandard methods). No cited author matches the pull request's author.

## The earlier remarks, at this head

| earlier remark | state | witness at this head |
| --- | --- | --- |
| pass a, C01 (3.10 and 3.11 use the stone of 2.9) | repaired | the needs line of 3.10 (line 359) reads "1.2, 1.3, 2.7, 2.8 and 2.9", that of 3.11 (line 385) "2.8, 2.9 and 3.10", and the Dependencies of Layer 3 agree; 2.9 needs 1.1, 1.3 and 2.7, so no cycle (the section check reports none) |
| pass a, C02 (the Check "The rounds are enough" of 4.16) | repaired | the Check (line 525) now says "They are not the least number that serves the mixing" and gives the condition \|tests\|ₕ·Ej_8⁴·Ej_5^(2k) ≤ 16·r. Recomputed: the per-test bound (r·T)^(1/2)·Ej_8 lies below 4·Ej_5^(−k)·r/Ej_8 exactly when T·Ej_8⁴·Ej_5^(2k) ≤ 16·r (square both sides); at r = Ej_9 the left side is at most a standard power of Ej_8, below Ej_9; at r = Ej_7 it is at least Ej_8⁴ > 16·Ej_7, and Ej_7/Ej_8 < 1. True as written |
| pass a, C03 (M ≥ 1 in the added section) | repaired (hypothesis kept and explained) | the unit, the docstring of `pureResponse_of_histogram` and the contract (line 705) say that at M = 0 the implication holds only trivially. Recomputed: only h = 0 has total 0, so the hypothesis reads 0 ≤ −n·R, and n ≥ 1 with \|u\| ≤ R forces R = 0 and u = 0 |
| pass a, C04 (browsability of slips, 4.14(b)) | repaired | the route (line 468) maps (σ, w) to (σ, i ↦ down_σ(w(i))) and reaches (σ, u) at w = up_σ∘u. VerticalFluxReductionPartII 4.16(c), at its open head, makes browsable the sectors of X, I → Sub X for testable I, products, and images under legal maps that reach every legal point; the needs line and the Dependencies gained HyperfiniteLengthCategoriesPartVI 4.14 |
| pass a, N01 (the row of tier_n) | repaired | the row (line 37) names "tier_6 in the gain of the band (1.1(b), the unit of 1.3)" |
| pass a, N02 (the supplier's list of consumers) | settled, reason holds | a package carries the unit alone; RegretMinimizationAndEquilibria on main still says that no roadmap on main consumes its targets, which is true until the port |
| pass b, C01 (the needs line of 4.16 names Layer 1) | settled, reason holds | RegretMinimizationAndEquilibria on main ends its Layer 1 at 1.5, so a bare `§1.6` cannot resolve before the unit is applied; the line (520) names the layer and the id |
| pass b, C02 (the closing sentence of 3.11(d)) | repaired | "Every statement of 1.1–4.18 other than the closing sentence of 3.11(d) has a declaration …" (line 72); ER/Flux/Law.lean has `compile_id`, `compile_zero`, `compile_add`, `compile_comp`, `stone_double`, `compile_congr` and no homomorphism of semirings |
| pass b, N01 (the unused import) | repaired | the docstring says the import "pins Mathlib's `IsModularLattice`, the law that the zones of a length category satisfy (HyperfiniteLengthCategoriesPartIII §2.7(d)); no declaration of this file uses it"; clause (d) of that section, in the design on the board, states the modular lattice with that Mathlib name, and `Mathlib/Order/ModularLattice.lean` exists at the pin |
| pass b, N02 (six suppliers cited without the sign) | settled for five; the reason no longer holds for VerticalFluxReductionPartII | S01 below |

No repair introduced an error: the changed lines (the row of tier_n, the Statuses paragraph, two needs lines with their Dependencies, the route of 4.14(b), the second Check of 4.16, the contract of 1.6, the module docstring, the unit's sentence on M and its docstring) were each read and recomputed as above.

## The statements, recomputed

`Suggested.lean` declares nothing (one import, one module docstring); its five "not statable" entries match the README's headline list (4.18, 4.13(b), 3.11 with 3.12, 1.2(d), 4.17), and each lacks carriers that neither pin has (plates, length categories, residue fields R_G, jobs, templates, stocks: none found in the pinned Mathlib or Tau Ceti). The two declarations of the supplier addition are in the last rows.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) bounds on step | dim V ≥ Ej_5^(−k), mass n = mass s | step ≥ Ej_5^(−k)/(40·Ej_6) ≥ Ej_6^(−3) as Ej_6² ≥ 40·Ej_5^k; step ≤ dim V − sf(s.lo), with left(n.lo) ≤ dim V and left(s.lo) ≥ sf(s.lo) for 0 ≤ t ≤ 1 | holds | none |
| 1.1(c) conservation, ends | x = s^I, n^I; I = ∅, pt, [2] | level + rival = (pot(x) − pot(s^I))/step; level(n^I) = res\|I\|ₕ·step/step = 0, 1, 2; slack(n^I) = 0 | holds | none |
| 1.1(d) | crisp x, y with y.lo ≤ x.hi | the sector (y.lo, x.hi) has level(y) and rival(x), so level(y) + rival(x) ≤ₐ level(x) + rival(x) | holds | none |
| 1.1 Check "the north is powered" | I = [2] | pot(n^[2]) = 2·pot(n); slack from pot(n) would be −pot(n)/step | holds | none |
| 1.2(b) exchange bounds | general; x′ = x, y′ = y | lower: the constants left(s^I.lo) + left(s^J.lo) cancel; upper: level = slack(s) − slack − rival summed, with the rival inequality; at x′ = x both are equalities | holds | none |
| 1.2(c), (d) | x = w = n^I; tight x ≤ w | Σ slack′ ≤ Σ slack and each slack ≥ₐ 0; the two level sums differ by an amount in [0, ε − δ]; length(n^pt) = 1, length(n^[2]) = 2, length(s^I) = 0 | holds | none |
| 1.3(a) | I = ∅; w = (y.lo ⊓ x.hi, y.lo ⊔ x.hi) | D(n.lo, s.hi) ≤ dim n.lo − dim s.lo ≤ mass n − mass s ≤ 8·step = 16·unit; right = left + pr − 2·dim gives pot(w) − pot(x) ≥ left(y.lo) − left(x.lo) + excess; at ∅ both sides 0 | holds | none |
| 1.3(b) bank, width, cash, absorption | x = y; x ≤ y with y.lo = x.lo | width: 0 ≤ₐ D(x.lo, x.hi)/unit; cash: a positive element of R_(EjS_5) is not tiny, so excess < 0; absorption: D(y.lo, x.hi) ≤ D(y.lo, x.lo), 2·D/step < 2·Ej_8^(−j)·Ej_6³ | holds | none |
| 2.4 codes | ⊥, ⊤; I = ∅; x.lo not above s^I.lo | reveal(⊥) = env(s^I), reveal(⊤) = env(n^I); dim tray = mass n − mass s > 0 as step > 0 forces dim n.lo > dim s.lo; a sector not above s^I has no code | holds | none |
| 2.5(b)–(c) | α = 0, α = id | α = 0: image ⊥ codes s^J, kernel part U codes x, length(x) + 0 = length(x); α = id: U codes x ⊔ s^I = x, ⊥ codes s^I, 0 + length(x) | holds | none |
| 2.5(d) | index type small at EjS_5 | μ(q + j) ≤ μ(q) + slack(release v_j) − slack(join) ≤ₐ μ(q); a sum of EjS_5-small many EjS_5-tiny terms is tiny | holds | none |
| 2.6, 2.7 | A = ∅, pt; x, y with x.lo = y.lo | ℓ(⊥) = 0, ℓ(⊤) = res_(EjS_5)\|A\|ₕ; room(∅) = 0, dim room(pt) = 1; absorption for (x ⊓ y, x) with D(x.lo, x.lo ⊓ y.lo) = D(x.lo, y.lo) gives post(x) ≤ post(y) | holds | none |
| 2.8(b) | α = id, 0 | rank–nullity on post(x) with the split of 2.5(c): dim kernel part = length(x ⊓ run_p(α)⁻¹(s′)) = 0 at id, length(x) at 0 | holds | none |
| 2.9 | I = ∅, pt, [2]; the clauses of a vertical arrow | dim stone^I = 0, 1, 2 = dim room(coil I); against ExtractionOfGaussianFlags §2.3(b) at its head: D ≤ G ≤ H is ledgerD ≤ EjS_5 ≤ G, pass keeps ⊓ and ⊔ and is onto (2.7(a)), D(north.lo, south.hi)/unit ≤ 16·res\|A\|ₕ, the width bound is 1.3(b); equipment asks G < H, here EjS_5 < G | holds | none |
| 3.10 | F = eye, F = 0, f = 0 | track(eye) = n^pt, trace(eye) = ⊤; track(0) = s^A, trace(0) = ⊥; f = 0 has dim ker = dim V, not tiny, and the return clause fails for it | holds | none |
| 3.11 | f = id, 0, id + id, f + g | Γ(f) projects bijectively by the kernel clause at α = fst, f = id; compile(0) = 0, compile(id) = id; for f + g the arrow snd∘fst + snd on pair(pair(eye, eye∘f), eye∘g) reads f + g, and act is additive; compile(2·id) = 2·id injective | holds | none |
| 3.12 | gate ≡ 0; the clock | zero action on a dimension-1 object has kernel ⊤; against ObstructionToMixingPartIII §6.21 at its head: Active is ker gate(g) = ⊥ on ready tables, Veto quantifies over scales ≥ EjS_2, objects of dimension 1 with ker(id + id) = ⊥; q_c^(2^20) = Q_510000000 = Ej_0 ~ v(ledgerD), 2^20 = 1048576 standard | holds | none |
| 4.13 | the window (w₀, w₁) | dim obj(x) = D(w₁.lo, w₀.hi) ≥ unit·(val λ − ε) ≥ Ej_6^(−3)·Ej_0^(−k)/4 > 2/Ej_7; the price bound is cash for (w₀, w₁); live of §2.3(c) gives up(emit) = y.lo ⊔ w₀.hi | holds | none |
| 4.14 | N = ∅, {i}; I = pt | alarm = β, max(β, φ(i)); Σ_i security(σ_i.lo) ≤ Σ_i warn(x_i); the stack axiom of §2.9(a) with the isomorphism g | holds | none |
| 4.15 | a delivery | sales = denom·(pr(σ.hi) − pr(σ.lo) − 6·width) ≤ −4·width·denom ≤ −4·tier_19·Ej_5^(−k)/tier_7 ≤ −tier_11; fair: 101/Ej_9 ≤ 1/Ej_7 gives pen ≤ width/100 | holds | none |
| 4.16 | two tests; r = Ej_10, Ej_9, Ej_7 | histogram-weighted payoff c(j₁)·u + c(j₂)·u; (Ej_10/Ej_9 − 1)² ≥ Ej_10·T·Ej_8² when Ej_10 ≥ T·Ej_8²·Ej_9² + 2·Ej_9; \|histograms\|ₕ ≤ exp(2·T·log Ej_19) ≤ exp(Slack_550000000^(k+21)) ≤ Cloud_2, with Qbits_K ≤ 2·log Q_K ≤ Q_0 ≤ Q_(K−1) ≤ Slack_550000000 read in the design of HyperfiniteLengthCategoriesPartII 5.14 | holds | none |
| 4.17 | thresholds tier_16 and tier_21 | warn ≤ 2·tier_10·tier_15 ≤ tier_16; charge ≤ Ej_16·Ej_19/Ej_21 tiny at EjS_17, spill ≤ Ej_16·Ej_19/(2·Ej_14·Ej_20) tiny; with tier_21 only charge ≤ Ej_19; 4·target·width ≥ 4·Ej_5^(−k)·Ej_10/Ej_8 ≥ Ej_10/Ej_9 | holds | none |
| 4.18 | (P) without regime; (A) | (P) is VerticalFluxReductionPartII 2.8 at its head, "No regime is assumed"; (A) is clause by clause Answer(a, t) of its 1.3(a) | holds | none |
| the unit 1.6, `pureResponse_approach` | K = 0; n = 1; C = {c}, u = 1; C empty | 0 ≤ 0; ((−K)⁺)² = 0 ≤ K; K²·n ≤ K·n false for K ≥ 2 and the hypothesis fails at w = 1; C empty makes the hypothesis false at w = 0 | holds as typed | none |
| the unit 1.6, `pureResponse_of_histogram` | M = 0, 1, 3; the two-response control | M = 3, w = (1, 1): floors (1, 1), h = (2, 1), \|h − μw\| = 1/2; the deficit M − Σ⌊μw⌋ is an integer below n; control without the slack: both responses give 1 > 0 at w = (1, 1) | holds as typed | none |

## The supplier citations of the needs lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | VerticalFluxReduction 2.5 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | operations on sectors, mass, tl, env, up and down of a presentation, the pavilion (a)–(d) |
| 1.1 | VerticalFluxReductionPartII 1.1 | yes, open head f08ad70 (opened this round) | yes | regime with Slack_680000000 ≼ A (a); price_j, synchronized, good, total = V^Big (d) |
| 1.1 | VerticalFluxReductionPartII 1.2 | yes, open head f08ad70 (opened this round) | yes | validity: dim V and target_j moderate and not tiny at EjS_5, tests nonempty and small at SlackS_550000000 (a); setups with id_V + id_V injective (b) |
| 1.1 | VerticalFluxReductionPartII 3.9 | yes, open head f08ad70 (opened this round) | yes | jobs (a); berths, base, deck (b); moves closed under 0, id, sums, composites, good maps are moves, act(F) a move (c); the Check on the orientation |
| 1.1 | VerticalFluxReductionPartII 3.10 | yes, open head f08ad70 (opened this round) | yes | scores with the splice inequality, supermodular (a); v(a^I, U^I) = res|I|ₕ·v(a, U) and additivity along packings (d); packing of powers when |I|ₕ·|J|ₕ ≤ |H|ₕ (f) |
| 1.1 | VerticalFluxReductionPartII 3.11 | yes, open head f08ad70 (opened this round) | yes | price_j, leak_i scores (a); security, safe, closed under ⊓ and ⊔ (b); test pages, sf ≤ 0, pr, denom/tier_19 not tiny at EjS_5 (c); rated berths, base^I rated for |I|ₕ ≤ EjN_12 (d) |
| 1.1 | VerticalFluxReductionPartII 4.12 | yes, open head f08ad70 (opened this round) | yes | left_t, right_t = left_t + pr − 2·dim, pot_t supermodular (a); peaks pass to powers small at EjS_10, 0 ≤ₐ pot (b); the potential criterion (e) |
| 1.1 | VerticalFluxReductionPartII 5.18 | yes, open head f08ad70 (opened this round) | yes | guarded sectors and page bands with the floor, the gain and t ∈ [0, 1] (a) |
| 1.1 | HyperfiniteLengthCategories 4.11 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | closure rules of legality |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | heading found in the design text on the board only | yes in the design | ≤ₐ and =ₐ |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | heading found in the design text on the board only | yes in the design | scales, moderate, tiny (d) |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 | heading found in the design text on the board only | yes in the design | R_G, val, res |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | heading found in the design text on the board only | yes in the design | internal approximation (b), small types (d) |
| 1.1 | HyperfiniteLengthCategoriesPartII 5.14 | heading found in the design text on the board only | yes in the design | Q_i, Qbits_i, Slack_i, Cloud_i, Ej_j (b)–(e); reopened: Slack_0 = Q_K = Ej_0, 1 ≺_(log Q_i) Q_0, 1 ≺_(Q_(K−1)) Slack_i, Ejbits_j = Qbits_K^(j+1) |
| 1.2 | VerticalFluxReduction 2.5 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | operations on sectors, mass, tl, env, up and down of a presentation, the pavilion (a)–(d) |
| 1.2 | VerticalFluxReductionPartII 3.9 | yes, open head f08ad70 (opened this round) | yes | jobs (a); berths, base, deck (b); moves closed under 0, id, sums, composites, good maps are moves, act(F) a move (c); the Check on the orientation |
| 1.2 | VerticalFluxReductionPartII 3.10 | yes, open head f08ad70 (opened this round) | yes | scores with the splice inequality, supermodular (a); v(a^I, U^I) = res|I|ₕ·v(a, U) and additivity along packings (d); packing of powers when |I|ₕ·|J|ₕ ≤ |H|ₕ (f) |
| 1.2 | VerticalFluxReductionPartII 4.12 | yes, open head f08ad70 (opened this round) | yes | left_t, right_t = left_t + pr − 2·dim, pot_t supermodular (a); peaks pass to powers small at EjS_10, 0 ≤ₐ pot (b); the potential criterion (e) |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | heading found in the design text on the board only | yes in the design | ≤ₐ and =ₐ |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.6 | heading found in the design text on the board only | yes in the design | R_G, val, res |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.7 | heading found in the design text on the board only | yes in the design | internal approximation (b), small types (d) |
| 1.3 | VerticalFluxReduction 2.5 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | operations on sectors, mass, tl, env, up and down of a presentation, the pavilion (a)–(d) |
| 1.3 | VerticalFluxReductionPartII 3.11 | yes, open head f08ad70 (opened this round) | yes | price_j, leak_i scores (a); security, safe, closed under ⊓ and ⊔ (b); test pages, sf ≤ 0, pr, denom/tier_19 not tiny at EjS_5 (c); rated berths, base^I rated for |I|ₕ ≤ EjN_12 (d) |
| 1.3 | VerticalFluxReductionPartII 4.12 | yes, open head f08ad70 (opened this round) | yes | left_t, right_t = left_t + pr − 2·dim, pot_t supermodular (a); peaks pass to powers small at EjS_10, 0 ≤ₐ pot (b); the potential criterion (e) |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | heading found in the design text on the board only | yes in the design | scales, moderate, tiny (d) |
| 1.3 | HyperfiniteLengthCategoriesPartII 2.6 | heading found in the design text on the board only | yes in the design | R_G, val, res |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | heading found in the design text on the board only | yes in the design | Q_i, Qbits_i, Slack_i, Cloud_i, Ej_j (b)–(e); reopened: Slack_0 = Q_K = Ej_0, 1 ≺_(log Q_i) Q_0, 1 ≺_(Q_(K−1)) Slack_i, Ejbits_j = Qbits_K^(j+1) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 2.7 | heading found in the design text on the board only | yes in the design | leakage, detection, equality of nested zones of equal dimension (b); reopened: modularity (d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII 4.17 | heading found in the design text on the board only | yes in the design | dimension of a product (c)–(d) |
| 1.3 | HyperfiniteLengthCategoriesPartVI 4.14 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | sectors, obj, up, down, through; down(up U) = U (a) |
| 2.4 | ExtractionOfGaussianFlags §1.1 | yes, open head (opened this round) | yes | powers and the isomorphisms of powers (d) |
| 2.4 | VerticalFluxReduction 2.5 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | operations on sectors, mass, tl, env, up and down of a presentation, the pavilion (a)–(d) |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.9 | heading found in the design text on the board only | yes in the design | objects, cuts, hull (d) |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.12 | heading found in the design text on the board only | yes in the design | images, preimages, rank–nullity (c), D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.13 | heading found in the design text on the board only | yes in the design | injective and surjective maps |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.14 | heading found in the design text on the board only | yes in the design | subobjects as objects, quotients (a) |
| 2.4 | HyperfiniteLengthCategoriesPartIII 4.15 | heading found in the design text on the board only | yes in the design | hyperfinite products |
| 2.5 | VerticalFluxReduction 1.1 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | Mat_D(I, J) and its natural action (c)–(d) |
| 2.5 | VerticalFluxReduction 1.2 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | integer wires, the knobs, run, ψ_W (a), (c) |
| 2.5 | VerticalFluxReduction 2.5 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | operations on sectors, mass, tl, env, up and down of a presentation, the pavilion (a)–(d) |
| 2.5 | VerticalFluxReductionPartII 3.9 | yes, open head f08ad70 (opened this round) | yes | jobs (a); berths, base, deck (b); moves closed under 0, id, sums, composites, good maps are moves, act(F) a move (c); the Check on the orientation |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.13 | heading found in the design text on the board only | yes in the design | telescoping with errors (c) |
| 2.6 | GlobalAndLocalRegisters §5.13 | yes, open head (opened this round) | yes | mills; depth completeness of the cold objects (ii); browse (iii) |
| 2.6 | VerticalFluxReduction 1.2 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | integer wires, the knobs, run, ψ_W (a), (c) |
| 2.6 | VerticalFluxReduction 2.5 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | operations on sectors, mass, tl, env, up and down of a presentation, the pavilion (a)–(d) |
| 2.6 | VerticalFluxReduction 3.7 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | plates (a), strictifications (b), the strictification theorem (c), what a strictification identifies (d) |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | heading found in the design text on the board only | yes in the design | objects, cuts, hull (d) |
| 2.6 | HyperfiniteLengthCategoriesPartIII 4.15 | heading found in the design text on the board only | yes in the design | hyperfinite products |
| 2.7 | RestrictionSpacesOfStations §3.13 | yes, open head (opened this round) | yes | whole objects (a); the subobject of a zone and byMap with its laws (b) |
| 2.7 | VerticalFluxReduction 3.7 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | plates (a), strictifications (b), the strictification theorem (c), what a strictification identifies (d) |
| 2.7 | HyperfiniteLengthCategories 3.8 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | testable types, retracts onto probes (d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | heading found in the design text on the board only | yes in the design | leakage, detection, equality of nested zones of equal dimension (b); reopened: modularity (d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.14 | heading found in the design text on the board only | yes in the design | subobjects as objects, quotients (a) |
| 2.8 | RestrictionSpacesOfStations §3.13 | yes, open head (opened this round) | yes | whole objects (a); the subobject of a zone and byMap with its laws (b) |
| 2.8 | VerticalFluxReductionPartII 3.9 | yes, open head f08ad70 (opened this round) | yes | jobs (a); berths, base, deck (b); moves closed under 0, id, sums, composites, good maps are moves, act(F) a move (c); the Check on the orientation |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.12 | heading found in the design text on the board only | yes in the design | images, preimages, rank–nullity (c), D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.9 | ExtractionOfGaussianFlags §2.3 | yes, open head (opened this round) | yes | bands, vertical arrows with pass, unit and the width bound (a)–(b); windows and live (c); (d) compared |
| 2.9 | ExtractionOfGaussianFlags §2.5 | yes, open head (opened this round) | yes | recipients (a); equipment with ledgerD ≤ G < H and iterCap (b); no port (c) |
| 2.9 | GlobalAndLocalRegisters §4.11 | yes, open head (opened this round) | yes | depth completeness |
| 2.9 | GlobalAndLocalRegisters §5.13 | yes, open head (opened this round) | yes | mills; depth completeness of the cold objects (ii); browse (iii) |
| 2.9 | RestrictionSpacesOfStations §3.13 | yes, open head (opened this round) | yes | whole objects (a); the subobject of a zone and byMap with its laws (b) |
| 2.9 | VerticalFluxReduction 1.2 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | integer wires, the knobs, run, ψ_W (a), (c) |
| 2.9 | VerticalFluxReductionPartII 1.1 | yes, open head f08ad70 (opened this round) | yes | regime with Slack_680000000 ≼ A (a); price_j, synchronized, good, total = V^Big (d) |
| 2.9 | HyperfiniteLengthCategories 2.5 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | transfer and the quotation |
| 2.9 | HyperfiniteLengthCategoriesPartII 5.14 | heading found in the design text on the board only | yes in the design | Q_i, Qbits_i, Slack_i, Cloud_i, Ej_j (b)–(e); reopened: Slack_0 = Q_K = Ej_0, 1 ≺_(log Q_i) Q_0, 1 ≺_(Q_(K−1)) Slack_i, Ejbits_j = Qbits_K^(j+1) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.7 | heading found in the design text on the board only | yes in the design | leakage, detection, equality of nested zones of equal dimension (b); reopened: modularity (d) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 4.17 | heading found in the design text on the board only | yes in the design | dimension of a product (c)–(d) |
| 3.10 | VerticalFluxReduction 1.1 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | Mat_D(I, J) and its natural action (c)–(d) |
| 3.10 | VerticalFluxReductionPartII 1.2 | yes, open head f08ad70 (opened this round) | yes | validity: dim V and target_j moderate and not tiny at EjS_5, tests nonempty and small at SlackS_550000000 (a); setups with id_V + id_V injective (b) |
| 3.10 | VerticalFluxReductionPartII 3.9 | yes, open head f08ad70 (opened this round) | yes | jobs (a); berths, base, deck (b); moves closed under 0, id, sums, composites, good maps are moves, act(F) a move (c); the Check on the orientation |
| 3.10 | VerticalFluxReductionPartII 5.18 | yes, open head f08ad70 (opened this round) | yes | guarded sectors and page bands with the floor, the gain and t ∈ [0, 1] (a) |
| 3.10 | HyperfiniteLengthCategoriesPartIII 1.1 | heading found in the design text on the board only | yes in the design | precisions |
| 3.10 | HyperfiniteLengthCategoriesPartIII 2.7 | heading found in the design text on the board only | yes in the design | leakage, detection, equality of nested zones of equal dimension (b); reopened: modularity (d) |
| 3.10 | HyperfiniteLengthCategoriesPartIII 3.12 | heading found in the design text on the board only | yes in the design | images, preimages, rank–nullity (c), D(f(U), V) = D(U, f⁻¹V) (d) |
| 3.11 | VerticalFluxReduction 1.2 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | integer wires, the knobs, run, ψ_W (a), (c) |
| 3.11 | VerticalFluxReductionPartII 3.9 | yes, open head f08ad70 (opened this round) | yes | jobs (a); berths, base, deck (b); moves closed under 0, id, sums, composites, good maps are moves, act(F) a move (c); the Check on the orientation |
| 3.12 | ObstructionToMixing §0.28 | yes, open head (opened this round) | yes | environments (a) |
| 3.12 | ObstructionToMixingPartII §0.23 | yes, open head (opened this round) | yes | stocks with dimension d (d) |
| 3.12 | ObstructionToMixingPartII §0.24 | yes, open head (opened this round) | yes | signed cell tables and scalars (a); Missing (b); readiness (e) |
| 3.12 | ObstructionToMixingPartII §1.1 | yes, open head (opened this round) | yes | actions of a stock, internal environment and stock |
| 3.12 | ObstructionToMixingPartII §1.2 | yes, open head (opened this round) | yes | closure of scalars and signed cell tables under the products used (c)–(d) |
| 3.12 | ObstructionToMixingPartIII §6.20 | yes, open head (opened this round) | yes | the clock for scales ≥ EjS_2, q_c = 2^bit, q_c^(2^20) = Q_510000000 (a)–(b) |
| 3.12 | ObstructionToMixingPartIII §6.21 | yes, open head (opened this round) | yes | Active(L, ρ): ker gate(g) = ⊥ on ready tables (a); Veto(L, e, S) for objects of dimension 1 with id + id injective (b) |
| 3.12 | ExtractionOfGaussianFlags §2.5 | yes, open head (opened this round) | yes | recipients (a); equipment with ledgerD ≤ G < H and iterCap (b); no port (c) |
| 3.12 | SamplingFromExpandingNets §1.1 | yes, open head (opened this round) | yes | clocks of a scale |
| 3.12 | SamplingFromExpandingNets §1.6 | yes, open head (opened this round) | yes | nets, expansion, Port(c, V) |
| 3.12 | VerticalFluxReductionPartII 1.1 | yes, open head f08ad70 (opened this round) | yes | regime with Slack_680000000 ≼ A (a); price_j, synchronized, good, total = V^Big (d) |
| 3.12 | VerticalFluxReductionPartII 1.2 | yes, open head f08ad70 (opened this round) | yes | validity: dim V and target_j moderate and not tiny at EjS_5, tests nonempty and small at SlackS_550000000 (a); setups with id_V + id_V injective (b) |
| 3.12 | VerticalFluxReductionPartII 3.9 | yes, open head f08ad70 (opened this round) | yes | jobs (a); berths, base, deck (b); moves closed under 0, id, sums, composites, good maps are moves, act(F) a move (c); the Check on the orientation |
| 3.12 | HyperfiniteLengthCategoriesPartII 5.14 | heading found in the design text on the board only | yes in the design | Q_i, Qbits_i, Slack_i, Cloud_i, Ej_j (b)–(e); reopened: Slack_0 = Q_K = Ej_0, 1 ≺_(log Q_i) Q_0, 1 ≺_(Q_(K−1)) Slack_i, Ejbits_j = Qbits_K^(j+1) |
| 4.13 | ExtractionOfGaussianFlags §2.3 | yes, open head (opened this round) | yes | bands, vertical arrows with pass, unit and the width bound (a)–(b); windows and live (c); (d) compared |
| 4.13 | ExtractionOfGaussianFlags §2.5 | yes, open head (opened this round) | yes | recipients (a); equipment with ledgerD ≤ G < H and iterCap (b); no port (c) |
| 4.13 | ExtractionOfGaussianFlags §2.6 | yes, open head (opened this round) | yes | Output(P) (b) |
| 4.13 | ExtractionOfGaussianFlags §2.8 | yes, open head (opened this round) | yes | the extraction theorem, used as a hypothesis |
| 4.13 | ExtractionOfGaussianFlags §2.9 | yes, open head (opened this round) | yes | templates: testable N, emit, penalty, the stacking axiom, the lift (a) |
| 4.13 | VerticalFluxReduction 3.7 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | plates (a), strictifications (b), the strictification theorem (c), what a strictification identifies (d) |
| 4.13 | VerticalFluxReductionPartII 3.11 | yes, open head f08ad70 (opened this round) | yes | price_j, leak_i scores (a); security, safe, closed under ⊓ and ⊔ (b); test pages, sf ≤ 0, pr, denom/tier_19 not tiny at EjS_5 (c); rated berths, base^I rated for |I|ₕ ≤ EjN_12 (d) |
| 4.13 | VerticalFluxReductionPartII 5.18 | yes, open head f08ad70 (opened this round) | yes | guarded sectors and page bands with the floor, the gain and t ∈ [0, 1] (a) |
| 4.13 | VerticalFluxReductionPartII 5.19 | yes, open head f08ad70 (opened this round) | yes | the band theorem (e) |
| 4.13 | HyperfiniteLengthCategoriesPartII 5.14 | heading found in the design text on the board only | yes in the design | Q_i, Qbits_i, Slack_i, Cloud_i, Ej_j (b)–(e); reopened: Slack_0 = Q_K = Ej_0, 1 ≺_(log Q_i) Q_0, 1 ≺_(Q_(K−1)) Slack_i, Ejbits_j = Qbits_K^(j+1) |
| 4.13 | HyperfiniteLengthCategoriesPartVI 4.14 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | sectors, obj, up, down, through; down(up U) = U (a) |
| 4.14 | ExtractionOfGaussianFlags §2.9 | yes, open head (opened this round) | yes | templates: testable N, emit, penalty, the stacking axiom, the lift (a) |
| 4.14 | VerticalFluxReduction 2.5 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | operations on sectors, mass, tl, env, up and down of a presentation, the pavilion (a)–(d) |
| 4.14 | VerticalFluxReductionPartII 3.9 | yes, open head f08ad70 (opened this round) | yes | jobs (a); berths, base, deck (b); moves closed under 0, id, sums, composites, good maps are moves, act(F) a move (c); the Check on the orientation |
| 4.14 | VerticalFluxReductionPartII 3.10 | yes, open head f08ad70 (opened this round) | yes | scores with the splice inequality, supermodular (a); v(a^I, U^I) = res|I|ₕ·v(a, U) and additivity along packings (d); packing of powers when |I|ₕ·|J|ₕ ≤ |H|ₕ (f) |
| 4.14 | VerticalFluxReductionPartII 3.11 | yes, open head f08ad70 (opened this round) | yes | price_j, leak_i scores (a); security, safe, closed under ⊓ and ⊔ (b); test pages, sf ≤ 0, pr, denom/tier_19 not tiny at EjS_5 (c); rated berths, base^I rated for |I|ₕ ≤ EjN_12 (d) |
| 4.14 | VerticalFluxReductionPartII 4.16 | yes, open head f08ad70 (opened this round) | yes | n ≤ Cloud_2 gives n ≤ tinyHorizon (a); browsable types, products and images (c); choice with ε > 0 (d) |
| 4.14 | HyperfiniteLengthCategoriesPartII 3.8 | heading found in the design text on the board only | yes in the design | maxima (e), maximising selections (f) |
| 4.14 | HyperfiniteLengthCategoriesPartII 4.12 | heading found in the design text on the board only | yes in the design | residue sums |
| 4.14 | HyperfiniteLengthCategoriesPartIII 4.17 | heading found in the design text on the board only | yes in the design | dimension of a product (c)–(d) |
| 4.14 | HyperfiniteLengthCategoriesPartVI 4.14 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | sectors, obj, up, down, through; down(up U) = U (a) |
| 4.15 | VerticalFluxReductionPartII 1.1 | yes, open head f08ad70 (opened this round) | yes | regime with Slack_680000000 ≼ A (a); price_j, synchronized, good, total = V^Big (d) |
| 4.15 | VerticalFluxReductionPartII 1.2 | yes, open head f08ad70 (opened this round) | yes | validity: dim V and target_j moderate and not tiny at EjS_5, tests nonempty and small at SlackS_550000000 (a); setups with id_V + id_V injective (b) |
| 4.15 | VerticalFluxReductionPartII 3.9 | yes, open head f08ad70 (opened this round) | yes | jobs (a); berths, base, deck (b); moves closed under 0, id, sums, composites, good maps are moves, act(F) a move (c); the Check on the orientation |
| 4.15 | VerticalFluxReductionPartII 3.11 | yes, open head f08ad70 (opened this round) | yes | price_j, leak_i scores (a); security, safe, closed under ⊓ and ⊔ (b); test pages, sf ≤ 0, pr, denom/tier_19 not tiny at EjS_5 (c); rated berths, base^I rated for |I|ₕ ≤ EjN_12 (d) |
| 4.15 | HyperfiniteLengthCategoriesPartII 2.6 | heading found in the design text on the board only | yes in the design | R_G, val, res |
| 4.15 | HyperfiniteLengthCategoriesPartII 4.12 | heading found in the design text on the board only | yes in the design | residue sums |
| 4.15 | HyperfiniteLengthCategoriesPartII 5.14 | heading found in the design text on the board only | yes in the design | Q_i, Qbits_i, Slack_i, Cloud_i, Ej_j (b)–(e); reopened: Slack_0 = Q_K = Ej_0, 1 ≺_(log Q_i) Q_0, 1 ≺_(Q_(K−1)) Slack_i, Ejbits_j = Qbits_K^(j+1) |
| 4.16 | RegretMinimizationAndEquilibria §1.6 | yes, as the addition of this package | yes | the unit this package adds at the end of Layer 1 (after 1.5; no 1.6 on main): both statements, recomputed |
| 4.16 | VerticalFluxReductionPartII 1.2 | yes, open head f08ad70 (opened this round) | yes | validity: dim V and target_j moderate and not tiny at EjS_5, tests nonempty and small at SlackS_550000000 (a); setups with id_V + id_V injective (b) |
| 4.16 | VerticalFluxReductionPartII 4.16 | yes, open head f08ad70 (opened this round) | yes | n ≤ Cloud_2 gives n ≤ tinyHorizon (a); browsable types, products and images (c); choice with ε > 0 (d) |
| 4.16 | HyperfiniteLengthCategories 2.5 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | transfer and the quotation |
| 4.16 | HyperfiniteLengthCategoriesPartII 2.7 | heading found in the design text on the board only | yes in the design | internal approximation (b), small types (d) |
| 4.16 | HyperfiniteLengthCategoriesPartII 4.12 | heading found in the design text on the board only | yes in the design | residue sums |
| 4.16 | HyperfiniteLengthCategoriesPartII 5.14 | heading found in the design text on the board only | yes in the design | Q_i, Qbits_i, Slack_i, Cloud_i, Ej_j (b)–(e); reopened: Slack_0 = Q_K = Ej_0, 1 ≺_(log Q_i) Q_0, 1 ≺_(Q_(K−1)) Slack_i, Ejbits_j = Qbits_K^(j+1) |
| 4.17 | VerticalFluxReductionPartII 1.1 | yes, open head f08ad70 (opened this round) | yes | regime with Slack_680000000 ≼ A (a); price_j, synchronized, good, total = V^Big (d) |
| 4.17 | VerticalFluxReductionPartII 1.2 | yes, open head f08ad70 (opened this round) | yes | validity: dim V and target_j moderate and not tiny at EjS_5, tests nonempty and small at SlackS_550000000 (a); setups with id_V + id_V injective (b) |
| 4.17 | VerticalFluxReductionPartII 1.3 | yes, open head f08ad70 (opened this round) | yes | Answer(a, t) with the five clauses of 4.18(A) (a); the flux theorem as (P) and (A) (b) |
| 4.17 | VerticalFluxReductionPartII 3.11 | yes, open head f08ad70 (opened this round) | yes | price_j, leak_i scores (a); security, safe, closed under ⊓ and ⊔ (b); test pages, sf ≤ 0, pr, denom/tier_19 not tiny at EjS_5 (c); rated berths, base^I rated for |I|ₕ ≤ EjN_12 (d) |
| 4.17 | HyperfiniteLengthCategoriesPartII 5.14 | heading found in the design text on the board only | yes in the design | Q_i, Qbits_i, Slack_i, Cloud_i, Ej_j (b)–(e); reopened: Slack_0 = Q_K = Ej_0, 1 ≺_(log Q_i) Q_0, 1 ≺_(Q_(K−1)) Slack_i, Ejbits_j = Qbits_K^(j+1) |
| 4.18 | InterpolationAtRetainedPlaces §6.21 | yes, open head (opened this round) | yes | pools, paints, yield, Prediction(m, r) |
| 4.18 | ExtractionOfGaussianFlags §2.8 | yes, open head (opened this round) | yes | the extraction theorem, used as a hypothesis |
| 4.18 | VerticalFluxReduction 3.7 | heading found in the design text on the board only | yes in the design (as round 1 read it; not reopened clause by clause) | plates (a), strictifications (b), the strictification theorem (c), what a strictification identifies (d) |
| 4.18 | VerticalFluxReductionPartII 1.3 | yes, open head f08ad70 (opened this round) | yes | Answer(a, t) with the five clauses of 4.18(A) (a); the flux theorem as (P) and (A) (b) |
| 4.18 | VerticalFluxReductionPartII 2.8 | yes, open head f08ad70 (opened this round) | yes | Prediction(m, r) for every input, mill and pool, no regime |
| 4.18 | VerticalFluxReductionPartII 3.9 | yes, open head f08ad70 (opened this round) | yes | jobs (a); berths, base, deck (b); moves closed under 0, id, sums, composites, good maps are moves, act(F) a move (c); the Check on the orientation |

## Verified sound

Counts: 0 declarations in `Suggested.lean` and 2 in the supplier addition read; 18 sections with their lettered clauses read, every line; 46 Checks and the 3 witnesses of the Conventions recomputed; 136 supplier citations on needs lines checked (55 distinct sections of 15 roadmaps, table above); 18 locators into the two manuscripts verified on the printed pages given (15 in OAI26TSF, 3 in OAI26BSD); 186 declaration names of the README's locators found in the 26 files of OAI26lib they name; 3 pinned declarations opened (`TauCeti.max_add_sq_sub_bounds`, `TauCeti.IsSubmodular.isMinOn_sup_inf`, Mathlib's `IsModularLattice` module).

- Headline theorems: the reduction (4.18), deliveries (4.13(b)), the compiled action and the veto (3.11, 3.12), the length of tight strata (1.2(d)) and the mixing (4.17). None is statable at the pins; the module docstring names each with the carriers it lacks; nothing is stated in their place. The approachability statement, which is statable, is stated in the supplier addition.
- The supplier addition: Layer 1 of RegretMinimizationAndEquilibria on main ends at 1.5, no heading or sentence of that README names 1.6, and the unit has the form of 1.5 (a `###` heading, "Prove:", a closing parenthesis saying it is proved here, Checks, a needs line). Neither pin has an approachability statement with pure responses (the pinned Tau Ceti has regret matching and Hedge only). `additions.json` has the one record the plan's one entry asks for; no gap remains.
- Ownership: the tray, tight codes, the plate of a band, rooms, compile, deliveries, slips and listings were searched by object in the open heads this brief lists; only VerticalFluxReductionPartII uses "tray" (its tray mold, 4.13(e)), which the table "One word, one object" separates. The consumers named (RestrictionToSynchronizedIntervalsPartII and PartVIII) are filed targets on the board, and the README says they "plan to" use 4.18.
- Dependency check:

```text
depcheck: 173 roadmaps, 1013 edges, 0 problem(s)
```

- Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (pull request 9330 at 33b19a5); GlobalAndLocalRegisters (pull request 9167 at 6b5bb27); RestrictionSpacesOfStations (pull request 9131 at cbeab32); ObstructionToMixing (pull request 9253 at b5de37a); ObstructionToMixingPartII (pull request 9331 at d9348c3); ObstructionToMixingPartIII (pull request 9311 at d047899); SamplingFromExpandingNets (pull request 9158 at afc263f); InterpolationAtRetainedPlaces (pull request 9373 at 88480e4)
sections: 0 finding(s) against 7ebdb266cde7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

  VerticalFluxReductionPartII is absent from the list of roadmaps read: S01.
- Policy: the pull request changes only the package folder (README, Lean file, the addition, its record, metadata, reports, the manifest); no `set_option`, no `lemma`, no sorry'd data; every section has a locator and a needs line; no machine path in the README, the Lean file, the unit or the manifest.
- No Lean was elaborated in this pass; the Lean file declares nothing, and the addition's two signatures were read against the unit's statements (binders `{X C} [Fintype X] [Nonempty X] (u) {R} (hu)`, then `hresp`, `K`, respectively `{M} (hM : 1 ≤ M) (hhist)`).

Filed text: 18 sections and the filed addition compared (board issue 42193; the statement of §18 reread against 4.18 word by word, and §§10, 11, 14 and 16, which the repair touched, against 3.10, 3.11, 4.14 and 4.16: only routes, needs lines and one Check changed); departures: none.

## Not verifiable

- VerticalFluxReduction, HyperfiniteLengthCategories and its Parts II, III and VI have no README on main or at an open head. Their 66 citations were matched to headings of the design texts on the board, and the clauses were reopened only for HyperfiniteLengthCategoriesPartII 5.14 and HyperfiniteLengthCategoriesPartIII 2.7(d); for the rest this pass relies on round 1, which read the same designs.
- The collection's proofs (OAI26lib) were read as text for the names of the declarations; nothing was built, so "proved in the collection's Lean development" is the filed status, carried as filed.
- Ownership against board packages other than the suppliers named above was not checked.

## Source issues

- none

## For the human reviewers

- Licence: the three sources are files of openai/math at commit 25d68c0, recorded in `sources.toml` as Apache-2.0 and machine-written; the sections restate that library's statements under other names. Whether that reuse needs an attribution is yours to read.
- Not tested: five suppliers (VerticalFluxReduction, HyperfiniteLengthCategories and Parts II, III, VI) exist only as design texts on the board, so 66 of the 136 section citations are checked by no tool until those roadmaps are in the tree.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "539621f0e2114e369205f4ce6be37be73504f171", "job": "RT-VerticalFluxReductionPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
