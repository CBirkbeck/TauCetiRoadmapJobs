<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46658#issuecomment-8100273049 -->
Red team round 2 pass a (claude) of 5311313

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (seven of the nine comparison lines and the Check on the order of quantifiers against OAI26TSF and OAI26BSD; the definitions of showpieces, Signed, Reach, Released, Colored and Launch against OAI26lib), none shared beyond a hypothesis list of seven words; largest share OAI26lib, 28 of 28 Locators lines; contents compared with OAI26lib through its folders (it has no table of contents): Layers 2, 4 and 5 have the scope of its folders Arrow, Ambient/Acoustics and Ambient/Gallery, Layer 1 draws on Dense and Ambient, 4.28 on RankCircuits/DeskTheory; the layering is the filed text's and its order is forced by the needs 2.10 → 1.2, 3.11 → 1.2 and 2.6, 5.20 → 4.17 and 5.24 → 3.11 (see For the human reviewers).

**Research link:** Delivered (3.11(f)) is the formal counterpart of the statement side of Theorem 15.1, and 4.14 of the wide-output bound of Theorem 8.19, of OpenAI (2026), Finiteness of Tate–Shafarevich groups; the collection's formal derivations on zeros and ranks of elliptic L-functions apply the construction (OpenAI, 2026, the Birch and Swinnerton-Dyer preprint, Proposition 3.43). Rests on the README Summary and both texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): the three headlines are in openai/math, lean/OAI, read at commit 25d68c0 (Delivered, premiere, low_strict, play_active and the operator laws); it meets published mathematics, personal mathematics, importance and fit. Field: number theory. No refereed source; no cited author is the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and two format notes, none blocking. Both round-1 findings and every round-1 small correction are repaired at this head, and no repair introduced an error. This round compared the statements of 50 files of the formal library with the README (round 1 could read between one and twelve), read the 24 citations of SimultaneousArithmeticRealization against its three open design submissions (round 1 could open no text of it), and recomputed the statements and Checks listed below. No stated result, Check or sentence was found false.

Source independence: 14 passages compared with 3 sources (seven of the nine comparison lines and the Check on the order of quantifiers against OAI26TSF and OAI26BSD; the definitions of showpieces, Signed, Reach, Released, Colored and Launch against OAI26lib), none shared beyond a hypothesis list of seven words; largest share OAI26lib, 28 of 28 Locators lines; contents compared with OAI26lib through its folders (it has no table of contents): Layers 2, 4 and 5 have the scope of its folders Arrow, Ambient/Acoustics and Ambient/Gallery, Layer 1 draws on Dense and Ambient, 4.28 on RankCircuits/DeskTheory; the layering is the filed text's and its order is forced by the needs 2.10 → 1.2, 3.11 → 1.2 and 2.6, 5.20 → 4.17 and 5.24 → 3.11 (see For the human reviewers).

Research link: Delivered (3.11(f)) is the formal counterpart of the statement side of Theorem 15.1, and 4.14 of the wide-output bound of Theorem 8.19, of OpenAI (2026), Finiteness of Tate–Shafarevich groups; the collection's formal derivations on zeros and ranks of elliptic L-functions apply the construction (OpenAI, 2026, the Birch and Swinnerton-Dyer preprint, Proposition 3.43). Rests on the README Summary and both texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): the three headlines are in openai/math, lean/OAI, read at commit 25d68c0 (Delivered, premiere, low_strict, play_active and the operator laws); it meets published mathematics, personal mathematics, importance and fit. Field: number theory. No refereed source; no cited author is the pull request's author.

## Round 1 findings at this head

- **Pass a, F01 (surcharge undefined in 4.15(c), 4.16(d), 4.18(a)): repaired.** 4.15 now opens with "surcharge = surcharge(kit) = log[K : ℚ] + cost + 1 ≥ 0, the surcharge of the kit of z, cost being the cost of the kit (RestrictionSpacesOfStationsPartII §1.3(b))", and the route of (c) reads "B = surcharge + n(x − fold), which is ≥ 0 as surcharge ≥ 0 and x ≥ fold". I opened §1.3(b) at that roadmap's open head: it states the same formula, its nonnegativity and both comparisons of coordinates with conjugates; §1.3(c) states the overhead that the route of 4.19(a) now names. §1.3 is on the *Needs:* lines of 4.15, 4.16, 4.18 and 4.19 and in the Layer 4 Dependencies.
- **Pass b, F01 and pass a, C02 (the prime number theorem undischarged in the route of 4.15(c); filed sentence dropped): repaired.** The route now says that the hypothesis "holds by Mathlib (`Chebyshev.isEquivalent_theta_id` composed with `Real.tendsto_exp_atTop` by `Asymptotics.IsEquivalent.comp_tendsto`; Conventions)", the three names are on the *Needs:* line of 4.15, and Conventions carries the filed sentence again: "It is a hypothesis of 4.14 and 4.28(b) only: the route of 4.15(c) supplies it from Mathlib when it applies 4.14, so 4.15(c), and through it 4.16(d), 4.18(d) and 4.19, are stated without it." This agrees with the library: its strict bound and its offers on tubes take the prime number theorem as an explicit argument, and its still bound, quiet songs and peak take none.
- **Pass a, C01 and pass b, C04 (5.26 uses §5.31 of RestrictionSpacesOfStationsPartVI; Checks use unlisted sections): repaired.** §5.31 is on the *Needs:* line and in the Dependencies of 5.26; I opened it (its clause (a) is "Regatta holds", Regatta being the proposition of §1.4(a) there). The eight Check-only citations are on their *Needs:* lines, each marked "(for the Checks only)". A scripted comparison of every citation in the text of a section with its *Needs:* line now finds no supplier section cited in a statement, route or Check and absent from the line, except the pointers of 3.12 to where the hypotheses are proved, which are not needs.
- **Pass a, C03 (pages of §8.2.6): repaired.** "pp. 180–182" in the four places; §8.2.7 opens on the page whose marker precedes OAI26TSF line 9027, which is p. 182.
- **Pass a, C04 (combine and gather undefined): repaired.** 5.21(d) defines combine(x, y) as "the product bundle prod(x, y) on pair(a, b) (GlobalAndLocalRegisters §3.9(c))" and gather(x) as "the product bundle orePi(x) on many(W) (InterpolationAtRetainedPlaces §6.21(a))". Both sections say this, and the library's `combine`, `gather`, `Feed.combine`, `rc_combine` and `feed_gather` (Ga/Feed.lean) have the hypotheses the statement gives (zones of products for feeds only).
- **Pass a, C05 and pass b, C02 (numbering sentence): repaired.** "5.16–5.19, 5.22 and 6.20–6.21" and "5.28–5.36"; these are the headings of the two accepted designs.
- **Pass b, C01 (status sentence): repaired.** The list of what is written here names "the Mathlib form of the table in 1.1(a) (its third bullet)".
- **Pass b, C03 (Rows against rows): repaired.** The entry *rows* stands in "Words with two meanings", and the route of 4.16(a) writes "Pad × Rows, with Rows = L × Arch K of cardinality rods". Recomputed below against the supplier's definition of W.
- **Pass a, N02 and pass b, C05 (the Check on the vacuous predicate): repaired.** It ends "as soon as one such soundstage exists".
- **Pass b, N01 and N02: repaired.** "where Pod = ★Pad (InterpolationAtRetainedPlacesPartII §5.28)"; "the hypothesis on uniform fees".
- **Pass a, N01 (suppliers cited without a section sign): settled as answered for eight of the nine roadmaps; for the ninth the reason no longer holds, see C02.**

No new finding.

## C01 — 4.19 concludes Sharp_v(k), and its route uses Limit and rate(mask k), but the section that defines them is on no *Needs:* line of Layer 4

A reader who follows the needs of 4.19 (4.18; RestrictionSpacesOfStationsPartII §1.3; InterpolationAtRetainedPlacesPartII 5.28, 5.29, 5.30, 5.33 and 5.34), and then those of 4.13–4.18, never reaches the definition of the predicate that 4.19(b) and (c) prove. Sharp(u) is defined in InterpolationAtRetainedPlacesPartII 1.7(c) (some b has Limit(u, b) and b is at most rate(mask u) up to the scale; 2.9(c) of this README cites it there), and the route of 4.19(b) is exactly that definition: "Limit(item k, b) … b ≲ rate(mask k)". The edge to that roadmap exists already, so the order is unaffected. Add "InterpolationAtRetainedPlacesPartII 1.7" to the *Needs:* line of 4.19 and to its sentence in the Layer 4 Dependencies, and "(InterpolationAtRetainedPlacesPartII §1.7(c))" after "Sharp_v(k)" in 4.19(b).

## C02 — ObstructionToMixingPartIII is now in the roadmap repository as an open pull request, so its four citations can carry the section sign, and without it the section check does not read them

Conventions (the bullet "The family's suppliers") lists ObstructionToMixingPartIII among the roadmaps written "as the roadmap's full name followed by the id … and no section sign", and the *Needs:* lines of 3.11 and 3.12 with their two Dependencies sentences write "ObstructionToMixingPartIII 6.21". That was forced while the roadmap had only a design on the board; it now has an open pull request, and the form has a cost: on a copy of the README with "ObstructionToMixingPartIII 6.99" in the four places the section check still reports no finding and does not list the roadmap among those it read, whereas with "ObstructionToMixingPartIII §6.21" it reads the roadmap at its open head and resolves the section. So the id is unchecked today. It is right: I opened §6.21 at that head, and its (b) is Veto(L, e, S) and its (d) the goal, as 3.11(e) and 3.12(c) use them; the dependency check does read the edge (one edge fewer when the name is removed). Write "ObstructionToMixingPartIII §6.21" on the two *Needs:* lines and in the two Dependencies sentences, and take the name out of the Conventions list. The other eight roadmaps of that list are still on the board only, and their form stays as the round-1 repair left it.

## N01 — Launch (5.26(b)) does not say how the printing p is quantified

"Provisions(z.p), Starry(run) and Colored(p) give some k with Fair(boat(p, k))" leaves p free; Guard beside it says "give a printing p". The library's definition is for every printing p with Colored(p) (Ga/TicketHall.lean, Launch). Would "for every printing p of sheets(run)" suit?

## N02 — The manifest's `cited_for` of OAI26lib omits 2.29

2.29 has an OAI26lib Locators line (Ar/Alto.lean, isGraph); the list in `sources.toml` runs 1.1–2.10, 3.11–4.19, 4.28, 5.20–5.26.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (the module docstring and the empty namespace read whole, 63 lines); 28 README targets read (1.1–5.26, 2.29, 4.28), all 990 lines; 12 printed locators of OAI26TSF and OAI26BSD verified again; 300 declaration names on the 28 Locators lines matched to declarations in 51 files of OAI26lib at commit 25d68c0, none missing, and the statements of 50 of those files compared with the README in hypotheses and conclusion; 58 Checks read, 46 recomputed; 234 supplier section ids on 28 *Needs:* lines resolved (109 rows below), 72 of them, in 30 distinct supplier sections, read this round.

**Declarations and targets.** `Suggested.lean` declares nothing: no variables, no instances, no `set_option`, no `lemma`, no sorry'd data; one Mathlib import. The headlines are the premiere 3.12(c) with Delivered 3.11(f), the strict entropy bound 4.14 and the action of the hall (2.7, 2.9, 2.10(a)). None is statable at the pins (soundstages, playhouses, setups, desks, length categories at a scale and signed cell tables are in neither pinned library), and the docstring names each with the carriers it lacks. The three statements it calls statable but not headlines (1.1(a) in its Mathlib form, 4.13, 4.16(a)) are rightly left out. No padding and no stand-in.

**The adversarial pass** (this round's computations; every row "holds" unless it says otherwise, and no row asks for a change):

| statement | instances tried | values computed on each side | result |
| --- | --- | --- | --- |
| 2.3 report, add query | V = K, a = b = id, c = 0; char ≠ 2 and 𝔽₂ | report (i − x, j − x, k − x, l − j, y, y + i + j) on a 6-dimensional source; kernel 2x = 0, so image 6 > 4·1 + 1 in char ≠ 2 and 5 ≤ 5 over 𝔽₂, where c = a + b | holds |
| 2.3(a) route | arbitrary syndrome z | (0, 0, (z₁₁, a z₁₁), (z₁₂, b z₁₂), (k, c k), (l, d l)) with k = z₂₁ + ac(a z₁₁), l = z₂₂ + b z₁₂ has syndrome z; (0, y, 0, 0, 0, 0) has syndrome 0 and answer y, so Y ≤ vert R | holds |
| 2.3(b) | x = (p, a p) | mask (a x₁, b x₂); add (0, a p + b p − c p); shift (0, s a p − b t p); square (0, c a p − d b p) | holds |
| 2.9(a) square law | the supplier's clause "Squares(table a, table b, table c, table d) whenever Square(c, a, d, b)" at (b, d, a, c) | hypothesis becomes Square(a, b, c, d); the square query at (b, d, a, c) gives a∘b = c∘d | agrees with the statement and with the library's play_square |
| 2.6(b) | U = inscription(full) | dim U = 2·res(volume) ≤ dim fst U + res(volume), so dim fst U = res(volume) | holds |
| 2.29 | X = Y = K: K × K; 0 × K; diagonal | (dim R, dim dom R) = (2, 1), (1, 0), (1, 1) against dim X = 1 | only the diagonal passes; both hypotheses needed |
| 4.13(a)–(e) | the dial of the supplier's 2.7; N = 10^6; ε = e^(−N³) | s ≤ H^(−10000), so ε ≤ H^(−10^10) ≤ n^(−100); N(nN + 1) ≤ n⁴; 2N^13 = 2·10^78 ≤ n and 4 ≤ N^88; 200·log(1/ε) ≤ 200·N^(1/10000) ≤ N², 200·ε^97 ≤ 1; e^(−103N³) < 100·e^(−N²) | holds; the six constraints the route quotes are in the supplier's design submissions |
| 4.14 route | steps 2–5 | a·μ_tube = η²/(1 + η²) ≤ 1 ≤ ℓ − 6 − B − w; d·e_x = d·e_y + d(e_x − e_y) ≤ ht_y + d(e_x − e_y) ≤ ht_x + #J·100·e^(−w)/a | holds; the library's low_strict_sep has the same four steps |
| 4.14 Check | ℚ, order 26 on (1, 2), η = 1/32, B = 0, w = 10 | ℓ = 18.021827, breadth·η = 0.8125, ℓ·η = 0.563182; harvest 100·log(48.021827) = 387.17; strict 1025·100·e^(−10) = 4.6535 | holds |
| 4.15(b)–(c) | #I ≤ N, t_i ≤ N; x ≥ fold | breadth ≤ #I·(nN + 1) ≤ N(nN + 1) and ℓ ≤ breadth (InterpolationAtRetainedPlaces 2.9(a)); B + 7 + N² ≤ N + 7 + N² + nx − n·fold ≤ nx − 2nN²·trim ≤ ℓ(e); H_d(f)/D ≤ #L·100·e^(−N²)·(1 + ε²)/ε² ≤ #L·ε^101 | holds |
| 4.16(a) | the supplier's W = (1/ρ)·Σ over slots × D of ω, D = Pad × Rows, ρ = pad | W = (pad·rods/pad)·Σ_slots ω = rods·Σ_slots ω; attendance(r) = #r·2N·Σ_slots ω; E(r) = n·#r·2N·W = attendance·n·rods | holds |
| 4.17(b) | x = 0; general x ≥ 0 | 2e^x + 1 ≤ 3e^x ≤ e^(x + 2) (3 ≤ 7.389 at x = 0), so at most rods·(x + 2) in logarithm; capacity H ≤ mass·rangeLog from ActivationOfProjectedProductsPartII §1.3(d) | holds |
| 4.18(d) | pad = 1, x₀ = 0; general | Within(n(span − fold)) ⊂ Within(n·span), so (n·span + 2)/n = span + 2/n; Σ_j (x_j + 2/n) + 1/n | holds; the library's album_cap needs only Laws and Released, the statement asks more |
| 4.28(b) | η = 1/4; general η ≤ 1/4 | denominator a(1 + η²) + a·η²/(2η) = e^(−t)·bill; window: log(1 + η²) + log(1 + η) ≤ η² + η < 2η; D embeddings per prime, mean over D colours leaves wt_K·Σ_i Σ_p coin_i(p); bill·(ℓ − 6) ≤ ℓ − 5 − 6η < ℓ − 4 ≤ ℓ − 4η·breadth for ℓ ≥ 6, and < ℓ − 4 for ℓ < 6 | holds; soil_palette takes PrismAPI and the prime number theorem only, as (b) says |
| 4.28(c) | one lane | ht_y″ − ht_y′ ≤ (e_y′ − e_y″)((B + w)/a − wt_K·Σ r_v) + 100·e^(−w)/a ≤ −d·(e_y′ − e_y″) + 100·e^(−w)/a, using r ≤ wt_K·Σ r_v, d ≤ r − (B + w)/a and e_y″ ≤ e_y′ | holds |
| Conventions witness | tube(−t), η = 1/4 | μ = e^t·(1 − 1/(1 + η²)), times e^(−t): 1/17 = 0.058824 | holds |
| 3.11(b)–(e) | against Amb/Showpiece.lean, Amb/Souvenirs.lean, Amb/Premiere.lean | five fields of a showpiece; Ready = Canopy at rolls, Sale at every (v, r), Watered at (mid, big); six clauses of Signed, card with three arguments; Premiere = Ready, ∃t Signed, Veto(Ej_20) | identical |
| 4.15–4.19 | against Ac/Whisper, Reverb, Still, CastingCall, HouseQuiet, Sings, Timbre, Tape, Released, Cutout, Credits | Reach has the four fields stated; Reach.still and Reach.quiet take PrismAPI, WAPI, Laws and surcharge ≤ N; Timbre.cap takes Laws and x ≥ 0; shortfall and peak take Curtained, t_f ≤ N, y ≤ t_f·ℓ(s_f) | identical; the library's curtain needs OffBook only |
| 5.21–5.26 | against Ga/Run, Cable, Feed, Readout, Listener, Tapped, Span, BoxOffice, Reel, ColorGuard, Wheelhouse, TicketHall | Starry's three clauses; Span = Starry ∧ (∃ scope law with Canopy at rolls) ∧ ∃ printing with SectionPage; Colored's eight clauses; Guard = Span → NilSale → ∃p Colored(p); Hall = Regatta and the three contracts for every run with OffBook | identical (N01 for the quantifier of Launch) |
| 1.1, 1.2, 2.4–2.10 | against Dense/GridOps, Amb/Rack, Gauge, Tuning, Ar/Legato, Repeat, Subaction, Audition, Broadcast, Ensemble, Hall, Booth, Solo, Round, Steps, Prelude, Curtain, Concert, Recital, Home and Gate/Unwrap | table laws under Integral and OK; δ = res(1/Ej_15), lip = res(Ej_16); play_active and recital_active under Ready, 0 ≤ tol, tol moderate; play_post, play_pre under validity of a and u only | identical |

**Mathlib at the pin.** The 13 names of the supplier contracts were found again in the files round 1 names (`LinearMap.toMatrix'`, `Algebra.leftMulMatrix` and `Algebra.leftMulMatrix_mulVec_repr` in LinearAlgebra/Matrix/ToLin.lean, `Chebyshev.isEquivalent_theta_id` in NumberTheory/LSeries/WeakPNT.lean, and so on); the repair added none, and put the three names of the prime number theorem on the *Needs:* line of 4.15.

**Sources.** OAI26TSF: Theorem 8.19 on p. 175 (line 8643); §8.2.6 from p. 180 (line 8927) to p. 182 (§8.2.7 at line 9027), with the unramified prime (8942), the prime number theorem (8970) and Chebotarev (8993); 15.1.1 on p. 398 (19872); Theorem 15.1 and Definition 15.2 on p. 399 (19906, 19918); 15.1.4 and Definition 15.8 on p. 401 (20017, 20024), the height bound at 20044–20053; §15.2 on p. 406 (20276), the implication rule at 20383. OAI26BSD: Definition 3.42 and Proposition 3.43 on p. 63 (3067, 3077); Definition 3.44 on p. 68 (3341). Each comparison line says what its locator holds. OAI26lib: every name of every Locators line is a declaration of the file named; the file DT/Soil.lean, which the manifest records as read through another address, holds soil_pay, floor_le, soil_palette, area and fresh_tag.

**Additions.** 2.29 and 4.28 are sections of this roadmap, each at the end of its layer and each with the sentence saying where it belongs; `additions.json` records both with this roadmap as supplier and the layer headings as the README writes them. Their owners are still not on main (an accepted design; an open pull request), so this is the place. Neither is stated already: §3.11(d) of HyperfiniteLengthCategoriesPartIII gives the elementwise criterion only; §3.6(b) of PressureLawsAndTaggedPacketsPartIV has offers and moves inside its route (steps 2–4 and 7) and its Layer 3 does end with the rebates §3.7, as 4.28 says. No gap token and no "must provide" line.

**Ownership.** Searched the 161 open heads and main for showpieces, the strict entropy bound, rank queries, the integer table, offers of a rate and the graph criterion. The only hits at open heads are PressureLawsAndTaggedPacketsPartIV (the route named above) and a "graph criterion" in ContinuousRankLatticesAndFiltrations, which is about distinguished subspaces of W² for a rank function on a finite-mass system, another carrier; the hits on main for "graph criterion" and "integer table" are other subjects (semialgebraic graphs, epigraphs, tables of Witt groups). No second owner.

**Policy.** The pull request changes only this package's folder. No process words, pull-request numbers, machine paths, `lemma` or `set_option` in the README or the Lean file; every target has a Locators line.

**Dependency check.**

    depcheck: 159 roadmaps, 844 edges, 0 problem(s)

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (9131 at 6d21986); RestrictionSpacesOfStationsPartII (9230 at c369113); RestrictionSpacesOfStationsPartIII (9112 at cd41dea); GlobalAndLocalRegisters (9167 at e7d3cee); SimultaneousFeasibilityOfPrices (8975 at 2c1a1af); PressureLawsAndTaggedPackets (7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (8422 at 9924448); ActivationOfProjectedProductsPartII (8982 at 493e61a); RestrictionSpacesOfStationsPartVI (9166 at befb4d3)
    sections: 0 finding(s) against d84adcf254c3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Two of these heads moved since round 1 (SimultaneousFeasibilityOfPrices and ActivationOfProjectedProductsPartII); I opened their cited sections again and they state what is used.

**Supplier citations.** "Found" means that the section's heading exists in the text named in the last column. The rows of SimultaneousArithmeticRealization were read against the largest of its three open design submissions; the other two have the same ten section ids.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §§1.4, 1.7, 1.21 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.2, 1.3 | yes | yes; 1.3 read this round, the rest as confirmed in round 1 | open head |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 1.2 | RestrictionSpacesOfStations §5.17 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 1.2 | RestrictionSpacesOfStationsPartII §§1.4, 3.8 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 1.2 | RestrictionSpacesOfStationsPartIII §§2.7, 2.12 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 1.2 | GlobalAndLocalRegisters §§2.5, 4.12, 5.13, 5.15 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 1.2 | HyperfiniteLengthCategories 4.12 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 1.2 | InterpolationAtRetainedPlacesPartII 1.1, 1.6, 1.8 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.22, 4.17 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 2.3 | RestrictionSpacesOfStations §3.13 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 2.3 | HyperfiniteLengthCategoriesPartIII 2.4, 3.9, 3.10, 3.11, 3.12, 3.13, 2.22 | yes | yes; 3.11 read this round, the rest as confirmed in round 1 | accepted design on the board |
| 2.4 | RestrictionSpacesOfStations §3.13 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.12, 3.13, 4.15, 4.17 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 2.4 | ObstructionToMixingPartII 1.1 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 2.5 | SimultaneousArithmeticRealization 2.7, 3.13, 3.14, 3.15 | yes | yes, read this round | open design submission, no accepted text |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes, read this round | open head |
| 2.5 | GlobalAndLocalRegisters §§2.6, 3.10, 5.13 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.3, 1.7 | yes | yes; 1.7 read this round, the rest as confirmed in round 1 | accepted design on the board |
| 2.6 | GlobalAndLocalRegisters §5.13 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 2.6 | RestrictionSpacesOfStations §§3.13, 5.17 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 2.6 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9, 3.13, 4.17 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 2.6 | InterpolationAtRetainedPlacesPartII 1.5, 1.6, 1.7 | yes | yes; 1.7 read this round, the rest as confirmed in round 1 | accepted design on the board |
| 2.7 | SimultaneousArithmeticRealization 1.2, 3.15 | yes | yes, read this round | open design submission, no accepted text |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.7 | yes | yes, read this round | accepted design on the board |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 2.8 | SimultaneousArithmeticRealization 3.14 | yes | yes, read this round | open design submission, no accepted text |
| 2.8 | GlobalAndLocalRegisters §5.13 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 2.9 | SimultaneousArithmeticRealization 1.2, 3.14, 3.15 | yes | yes, read this round | open design submission, no accepted text |
| 2.9 | RestrictionSpacesOfStations §3.13 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 2.9 | InterpolationAtRetainedPlacesPartII 1.6, 1.7 | yes | yes; 1.7 read this round, the rest as confirmed in round 1 | accepted design on the board |
| 2.10 | ObstructionToMixingPartII 1.1 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 2.10 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 2.10 | InterpolationAtRetainedPlacesPartII 1.6, 1.7, 1.2 | yes | yes; 1.7 read this round, the rest as confirmed in round 1 | accepted design on the board |
| 2.29 | HyperfiniteLengthCategoriesPartIII 3.9, 3.11, 3.12, 2.22, 3.23 | yes | yes; 3.11 read this round, the rest as confirmed in round 1 | accepted design on the board |
| 3.11 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.16, 4.18, 5.19 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 3.11 | RestrictionSpacesOfStationsPartIII §§2.7, 2.8, 2.9, 2.12 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 3.11 | ObstructionToMixingPartIII 6.21 | yes | yes, read this round | open head; written without a section sign (C02) |
| 3.11 | InterpolationAtRetainedPlacesPartII 1.1, 1.6, 1.7, 1.8, 1.9, 2.13 | yes | yes; 1.7 read this round, the rest as confirmed in round 1 | accepted design on the board |
| 3.11 | HyperfiniteLengthCategories 3.6 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 3.12 | InterpolationAtRetainedPlacesPartII 1.4, 1.8, 2.13, 2.14, 2.15, 3.19 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 3.12 | ObstructionToMixingPartIII 6.21 | yes | yes, read this round | open head; written without a section sign (C02) |
| 3.12 | SimultaneousArithmeticRealization 3.15, 4.16, 4.17 | yes | yes, read this round | open design submission, no accepted text |
| 3.12 | HyperfiniteLengthCategoriesPartV 1.2 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 3.12 | GlobalAndLocalRegisters §5.15 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 3.12 | HyperfiniteLengthCategories 2.5 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 3.12 | PressureLawsAndTaggedPackets §2.1 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 4.13 | SimultaneousArithmeticRealization 2.7 | yes | yes, read this round | open design submission, no accepted text |
| 4.14 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9, 2.1, 2.3, 2.5, 2.6 | yes | yes; 2.3, 2.5, 2.6 read this round, the rest as confirmed in round 1 | open head |
| 4.14 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §3.6 | yes | yes, read this round | open head |
| 4.15 | RestrictionSpacesOfStations §1.6 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 4.15 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes, read this round | open head |
| 4.15 | PressureLawsAndTaggedPackets §2.6 | yes | yes, read this round | open head |
| 4.15 | InterpolationAtRetainedPlaces 1.3, 2.9 | yes | yes, read this round | accepted design on the board |
| 4.15 | InterpolationAtRetainedPlacesPartII 1.2 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 4.16 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes, read this round | open head |
| 4.16 | SimultaneousArithmeticRealization 2.8, 2.9, 2.10 | yes | yes, read this round | open design submission, no accepted text |
| 4.16 | PressureLawsAndTaggedPackets §1.8 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 4.16 | InterpolationAtRetainedPlaces 2.6 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 4.16 | InterpolationAtRetainedPlacesPartII 1.2 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 4.17 | ActivationOfProjectedProductsPartII §§1.2, 1.3 | yes | yes, read this round | open head |
| 4.17 | SimultaneousArithmeticRealization 3.13 | yes | yes, read this round | open design submission, no accepted text |
| 4.17 | InterpolationAtRetainedPlaces 1.1, 1.3, 1.4, 2.7 | yes | yes; 1.3 read this round, the rest as confirmed in round 1 | accepted design on the board |
| 4.17 | InterpolationAtRetainedPlacesPartII 1.6, 3.16 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 4.17 | PressureLawsAndTaggedPackets §2.5 | yes | yes, read this round | open head |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 4.17 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes, read this round | open head |
| 4.18 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes, read this round | open head |
| 4.18 | PressureLawsAndTaggedPackets §§2.3, 2.5 | yes | yes, read this round | open head |
| 4.18 | SimultaneousArithmeticRealization 3.13 | yes | yes, read this round | open design submission, no accepted text |
| 4.18 | InterpolationAtRetainedPlaces 1.1, 1.4, 2.6 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 4.18 | InterpolationAtRetainedPlacesPartII 3.16, 3.17 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 4.19 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes, read this round | open head |
| 4.19 | InterpolationAtRetainedPlacesPartII 5.28, 5.29, 5.30, 5.33, 5.34 | yes | yes; 5.28, 5.29 read this round, the rest as confirmed in round 1 | accepted design on the board |
| 4.28 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.5, 2.6 | yes | yes; 2.5, 2.6 read this round, the rest as confirmed in round 1 | open head |
| 4.28 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 4.28 | PressureLawsAndTaggedPacketsPartIV §§3.4, 3.6 | yes | yes, read this round | open head |
| 5.20 | SimultaneousArithmeticRealization 2.8, 3.13, 3.15 | yes | yes, read this round | open design submission, no accepted text |
| 5.20 | GlobalAndLocalRegisters §3.9 | yes | yes, read this round | open head |
| 5.20 | InterpolationAtRetainedPlacesPartII 1.6 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 5.21 | GlobalAndLocalRegisters §§3.7, 3.9, 5.13 | yes | yes; 3.9 read this round, the rest as confirmed in round 1 | open head |
| 5.21 | HyperfiniteLengthCategories 2.5 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 5.21 | InterpolationAtRetainedPlaces 6.21 | yes | yes, read this round | accepted design on the board |
| 5.21 | InterpolationAtRetainedPlacesPartII 1.8, 5.29, 1.7 | yes | yes; 1.7, 5.29 read this round, the rest as confirmed in round 1 | accepted design on the board |
| 5.22 | SimultaneousArithmeticRealization 2.9, 3.13 | yes | yes, read this round | open design submission, no accepted text |
| 5.22 | GlobalAndLocalRegisters §§2.5, 2.6, 5.13 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 5.22 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 5.23 | RestrictionSpacesOfStations §§5.17, 5.18 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 5.24 | GlobalAndLocalRegisters §5.13 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 5.24 | RestrictionSpacesOfStations §5.17 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 5.24 | RestrictionSpacesOfStationsPartII §§1.4, 3.8 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 5.24 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes, as confirmed in round 1; heading resolved again this round | accepted design on the board |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.1, 1.2, 1.8, 1.9, 3.17, 5.28, 5.29, 5.33, 5.34 | yes | yes; 5.28, 5.29 read this round, the rest as confirmed in round 1 | accepted design on the board |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 5.25 | RestrictionSpacesOfStationsPartII §§3.8, 3.9, 3.13, 5.19 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 5.25 | RestrictionSpacesOfStationsPartIII §§2.8, 2.9 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.28, 5.29, 5.32, 5.33, 5.34 | yes | yes; 5.28, 5.29 read this round, the rest as confirmed in round 1 | accepted design on the board |
| 5.25 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 5.26 | RestrictionSpacesOfStationsPartVI §§1.1, 1.2, 1.4, 5.31 | yes | yes; 1.4, 5.31 read this round, the rest as confirmed in round 1 | open head |
| 5.26 | InterpolationAtRetainedPlacesPartII 2.15, 5.28 | yes | yes; 5.28 read this round, the rest as confirmed in round 1 | accepted design on the board |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9 | yes | yes, as confirmed in round 1; heading resolved again this round | open head |

Prose citations outside *Needs:* lines, all resolved: SimultaneousNearMinimizers §4.21 and SimultaneousArithmeticRealizationPartV §5.24 (open heads), EntropyAndSourceCoding §1.1 (main), and the roadmaps the README names as later provers or consumers, each of which has a folder on the board.

Filed text: 27 sections compared (with the scope, status, ownership, notation and purpose paragraphs; every formula token of each filed section was looked up in its README section by script, and the ones not found literally are the renamings Conventions declares); departures: none.

## Not verifiable

- **SimultaneousArithmeticRealization has no accepted text.** Its ten cited sections (1.2, 2.7–2.10, 3.13–3.15, 4.16, 4.17) exist in each of its three open design submissions on the board. I read them in the largest, where what this README uses is stated (the six constraints of a dial, Ready(tol, ·) with nonnegative entries, W and E(r), the floor ε^100 on site masses, lift and tone, Echo with 4·vol(S), the clauses of Voice, Hospitality and Uniform under WAPI), and found eight of these clauses word for word in the other two. Which submission is accepted, and whether the ids stay, cannot be known yet.
- **Statements whose truth rests on the library's scale tactic** (1.2(d), 4.19(a)–(c), status T2): the declarations exist with the stated hypotheses; the scale comparisons were not recomputed from the scale sequences.
- **Nothing was built.** The status "has a declaration with a closed term at its locator" was checked by reading the declarations, not by elaborating the library.

## Source issues

- none

## For the human reviewers

- **Supplier without an accepted text.** SimultaneousArithmeticRealization is cited 24 times and supplies three of the six hypotheses of 3.12(c); it has three open design submissions, no accepted design and no line in the merge order.
- **Arrangement.** Layers 2, 4 and 5 have the scope of the library's folders Arrow, Ambient/Acoustics and Ambient/Gallery (README Locators lines); the sectioning §§1–27 is the filed text's (board issue 41810). Whether that follows a source's arrangement is yours to judge.
- **Licence.** The manifest records openai/math at commit 25d68c0 as Apache-2.0 on the authors' own repository; the README restates that library's definitions section by section, in its own words, by design of the filed text (board issue 41810).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "53113130744961534fcb0c5b016a5509adb2a874", "job": "RT-InterpolationAtRetainedPlacesPartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
