<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46658#issuecomment-8098397110 -->
Red team round 1 pass a (claude) of 2a5be24

Verdict: needs_changes

**Source independence:** 15 passages compared with 3 sources, none shared beyond hypotheses that can be written one way; largest share OAI26lib, 26 of the 28 Locators lines; contents compared with OAI26TSF (chapters 8 and 15) and OAI26BSD (§3): independent; OAI26lib has no table of contents and its full folder listing was not read (see For the human reviewers).

**Research link:** Delivered is the formal counterpart of Theorem 15.1, and 4.14 of Theorem 8.19, of OpenAI (2026), the Tate–Shafarevich preprint; the collection's proofs on zeros and ranks of elliptic L-functions use the construction (OpenAI, 2026, the Birch and Swinnerton-Dyer preprint, Proposition 3.43). Rests on the README Summary and both texts.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): the headlines are in openai/math, lean/OAI, read at commit 25d68c0 (Delivered, premiere, low_strict); it meets published mathematics, personal mathematics, importance and fit. Field: number theory. No refereed source; no cited author is the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The still bound 4.15(c) and its descendants take "surcharge" as a hypothesis and use surcharge ≥ 0 in the route, but the README neither defines surcharge nor cites the section that does

   A reader of 4.15(c) ("surcharge(kit) ≤ N", line 505), 4.16(d) (line 535) and Curtained in 4.18(a) (line 588) cannot tell what quantity is bounded, and the route of 4.15(c) (line 512) sets B = surcharge + n(x − fold) and asserts B ≥ 0, which needs surcharge ≥ 0: a fact no section on the *Needs:* lines of 4.15, 4.16 or 4.18 states. The word occurs nowhere else in the README (not in Conventions, not in the supplier contracts). The owner is RestrictionSpacesOfStationsPartII §1.3(b), which I opened at its open head: it defines surcharge(k) = log[K : ℚ] + cost + 1, states surcharge ≥ 0, and gives the two comparisons between kit coordinates and conjugates that "Soft is Trim" in the route relies on. InterpolationAtRetainedPlaces 2.9(a), which 4.15 does cite, uses surcharge(k) but does not define it. The formal library's proof of the still bound calls the nonnegativity of the kit's surcharge explicitly (OAI26lib, Ac/Still.lean, in Reach.still), so the step is real. Smallest repair: in 4.15, after "rods = [K : ℚ]·#L", add "and surcharge = surcharge(kit) ≥ 0 the constant of RestrictionSpacesOfStationsPartII §1.3(b)"; add RestrictionSpacesOfStationsPartII §1.3 to the *Needs:* lines of 4.15 and 4.18 and to the Layer 4 Dependencies paragraph; and name surcharge in the entry "§§1.1–1.4" under `### From TauCetiRoadmap.RestrictionSpacesOfStationsPartII`. With this the instance x ≥ fold of the route reads B = surcharge + n(x − fold) ≥ 0 + 0, as 4.14 asks.

**Summary.** One finding (P2), five small corrections and two format notes. The mathematics that could be recomputed (the rank queries of 2.3, the graph criterion 2.29, the dial inequalities 4.13, the strict entropy bound 4.14 with the offers and moves of 4.28, the chain 4.15–4.19, the kernel bound of 2.10(b)) was recomputed and holds. `Suggested.lean` declares nothing, and the three headline theorems are indeed not statable at the pins. Every citation of SimultaneousArithmeticRealization (24 of them) could not be opened: that roadmap has no accepted text and no place in the merge order (see Not verifiable and For the human reviewers).

## C01 — 5.26(c) asserts "Regatta holds" from RestrictionSpacesOfStationsPartVI §5.31(a), a section its *Needs:* line and the Layer 5 Dependencies paragraph do not list

The sentence at line 833 rests on §5.31(a) of that roadmap (opened: "Regatta holds", for every boat with Fair), while the *Needs:* line of 5.26 (line 837) and the Dependencies paragraph (line 852) list only its §§1.1, 1.2 and 1.4; the supplier contracts do list §5.31(a). The edge to the roadmap exists already, so the order is unaffected. Add "and 5.31" to both lines.

## C02 — The route of 4.15(c) applies 4.14, which assumes the qualitative prime number theorem, without saying where that hypothesis is discharged

4.15(c) is stated "under PrismAPI, WAPI and Laws" (line 505), and its route (line 512, marked T1 given 4.14) applies 4.14, whose third assumption is the prime number theorem (line 470). Conventions (line 36) derives it from Mathlib `Chebyshev.isEquivalent_theta_id`, `Real.tendsto_exp_atTop` and `Asymptotics.IsEquivalent.comp_tendsto` (all three present at the pin), but the route and the *Needs:* line of 4.15 do not say so, and 4.16(d), 4.18(d) and 4.19 inherit the silence. Add "the prime number theorem by Conventions" to the route of 4.15(c) and the three Mathlib names to its *Needs:* line.

## C03 — §8.2.6 of OAI26TSF occupies printed pages 180–182, not 180–183

The subsection opens on p. 180 (OAI26TSF line 8927) and §8.2.7 opens on p. 182 (OAI26TSF line 9027; the marker of p. 183 is at line 9053). The range "pp. 180–183" stands in 4.14 (line 487), in the comparison (line 863), in References (line 987) and in the locator of `sources.toml`. Write "pp. 180–182" in the four places.

## C04 — combine and gather in 5.21(d) are used and never defined

Line 711 states that feeds are closed "under combine(x, y), and under gather", and the Locators line names both, but no sentence of the README or of a cited section says what bundles these are; the route only says "orePi". If gather is the bundle orePi of InterpolationAtRetainedPlaces 6.21(a) and combine a product of bundles over a product register, say so in one clause each; otherwise define them.

## C05 — The Conventions sentence listing the ids of the first two parts omits sections those parts have

Line 32 says InterpolationAtRetainedPlaces "numbers its sections 1.1–1.4, 2.5–2.11, 3.12–3.14, 4.15, 5.16–5.19 and 6.20–6.21" and Part II "1.1–1.9, 2.10–2.15, 3.16–3.19, 4.20–4.27 and 5.28–5.34". The accepted texts also have 5.22 (mesh coupons) in the first and 5.35–5.36 in the second. The sentence is about the family's §§1–21 and §§1–34: say "numbers the family's sections …".

## N01 — The citations of the nine suppliers written `Name id` without a section sign take the sign again when those roadmaps are in the content repository

On the *Needs:* lines and in the Dependencies paragraphs nine roadmaps are cited in the bare form, several with an id this roadmap also has (2.5, 2.6, 2.7, 1.1, 3.11, 3.12). Each id has its roadmap's name directly before it, and the section check shows no misreading (2.5 names "SimultaneousArithmeticRealization 2.7" and 2.7 names §2.5, and no cycle is reported), so nothing is wrong today; the port should restore `Name §id`.

## N02 — Suggested check for 3.12: the vacuous-predicate Check presupposes a soundstage

The Check at line 430 concludes that P ≡ false cannot be used "as soon as one such scenery exists"; one clause naming a soundstage with constant ★K0 and an internal square root of −1 (the transfer of ℚ(i) with its stage data) would close it.

## Questions for the author

- 2.7, Check 2 (line 273): "Ready(tol, a) makes a a signed cell table with nonnegative entries, hence valid". InterpolationAtRetainedPlacesPartII 1.7(c) states "Ready gives Valid", which suffices; is "with nonnegative entries" what SimultaneousArithmeticRealization's Ready says? I could not open that text.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (module docstring and empty namespace read whole); 28 README targets read (1.1–5.26, 2.29, 4.28); 12 manuscript locators verified, and 13 library declarations compared in statement and 31 more found by name; 58 Checks read, 31 recomputed; 75 supplier citations on 28 *Needs:* lines (table below), 64 opened and confirmed, 11 not readable (they carry the 24 cited ids of SimultaneousArithmeticRealization).

**Declarations and targets.** `Suggested.lean`: none; variables and instances: none. Headlines: the premiere 3.12(c) with Delivered 3.11(f); the strict entropy bound 4.14; the action of the hall 2.7, 2.9, 2.10(a). None is statable: soundstages, playhouses, setups, desks, length categories at a scale and signed cell tables exist in neither pinned library (grep of both). The three statements named as statable but not headlines (1.1(a), 4.13, 4.16(a)) are rightly left out: 4.13 is algebra on real hypotheses and 4.16(a) is `NumberField.Embeddings.card`. No padding, no stand-in, no `set_option`.

**The adversarial pass** (statement; instance; values on each side; result):

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 1.1(a) table | ℚ(i), kit (1, i); A = (1/2) over ℚ | columns of table(i): i·1 ↦ (0, 1), i·i ↦ (−1, 0); square −1. act(1/2) = 0: table(1) = 1 ≠ 0 + 0 | holds; integrality needed, as stated |
| 1.1(a) block formula | `Algebra.leftMulMatrix_eq_repr_mul`, `Matrix.comp` at the pin | entry ((i, τ), (j, τ′)) = repr(A_ij·b_τ′)_τ | agrees |
| 2.3(a) | syndrome z arbitrary | element (0, 0, (i, ai), (j, bj), (k, ck), (l, dl)) with k = z₂₁ + ac(ai), l = z₂₂ + bj has syndrome z; dim vert ≤ dim Y | holds |
| 2.3(b) | mask, add, shift, square at x = (p, ap) | answers (ax₁, bx₂); (0, ap + bp − cp); (0, s·ap − b·tp); (0, c·ap − d·bp) | holds |
| 2.3 Check (add) | V = K, a = b = id, c = 0; char ≠ 2 and 𝔽₂ | kernel 0, image 6 > 5; over 𝔽₂ kernel 1, image 5 | Check true; converse also true (kernel contains a copy of graph a when c = a + b) |
| 2.3(c), (e) | s arbitrary; a = 0 | F(X × X) ⊇ X at u = 0; dim ker 0 = dim V = e | holds, sharp |
| 2.29 | K × K; 0 × K; diagonal | (dim R, dim dom) = (2, 1), (1, 0), (1, 1) | only the diagonal passes; both hypotheses needed |
| 2.4(a) | f = 0, a = 0, b = id on K; g = 0 | (0 × 0)(graph 0) = ⊥ ≠ graph id; g∘f links for all f | surjectivity and injectivity needed, as stated |
| 2.6(b), (d) | pad = 1, 2 | dim fst U ≥ 2res(vol) − res(vol); res(pad)·res(width) = res(volume) | holds |
| 2.7(b) | tol = 0, 1 | bound 0; bound dim hall | holds |
| 2.9(a) square | query at (b, d, a, c) | a∘b = c∘d | matches statement |
| 2.10(b) | cancellation of r₀ | q·act·p₀ = act·q·p₀, then ∘r₀ | holds; res(pad) > 0 used |
| 4.13(a)–(e) | N = 10⁶; ε = e^(−N³) | 2N¹³ = 2·10⁷⁸; N³ ≥ N + 7 + N²; 4 ≤ N⁸⁸; 200ε⁹⁷ ≤ 1; counterexample e^(−103N³) < 100e^(−N²) | holds; Check true |
| 4.14 | ℚ, order 26 on (1, 2), η = 1/32, B = 0, w = 10 | ℓ = 18.021827; 0.8125; 0.563182; harvest 387.17·#J; strict 102500·e^(−10) = 4.6535·#J | holds; hypotheses satisfiable |
| 4.14 route | steps 2–5 | a·μ_tube = η²/(1 + η²) ≤ 1 ≤ ℓ − 6 − B − w; d·e_x ≤ #J·100e^(−w)/a + ht_x | holds |
| 4.28(b) | η = 1/4, ℓ = breadth = 4; ℓ ≥ 6 and ℓ < 6 | bill = 1.1875; b + (b − a)/(2(k − 1)) = e^(−t)·bill; bill(ℓ − 6) ≤ ℓ − 5 − 6η < ℓ − 4 ≤ ℓ − 4η·breadth | strict inequality holds in both cases |
| 4.28(b) window | log k ≤ η, log(1 + η²) + log k < 2η | p·expand(tube) strictly inside b_i | holds |
| 4.28(c) | one lane, then #J | (e − e′)((B + w)/a − wtΣr_v) ≤ −d(e − e′), using e′ ≤ e | holds |
| 4.15(a) | band (1, 2), trim 0.1; band (1, 1.2) | core (1.105171, 1.809675), ℓ 0.493147; ℓ 0.182322 < 0.2 | holds |
| 4.15(b), (c) | #I ≤ N, t_i ≤ N | Σ_ringed t_iℓ(core) ≥ Σt_iℓ − #I·N·2trim; B + 7 + N² ≤ nx − 2nN²trim by 4.13(d); ℓ ≤ breadth as ℓ_b ≤ log 2 | holds (see R01, C02) |
| 4.16(a), (c), (d) | one slot; ℚ(i), #L = 3 | attendance 2Nω, E = 2nN·rods·ω; 6 = 2·3; rods·ε¹⁰¹ ≤ mass·par/n | holds |
| 4.17 | ℤ/4; Within(0) + Within(0) | valMinAbs: 0, 1, 2, −1; 1 + 1 = 2 ≤ e | holds |
| 4.18(d), 4.19 | pad = 1, x₀ = 0; cube(0) | 3/n; (2·Ej_14 + 1)/n | holds |
| 5.22(b), 5.23(b) | f = 0; U = ⊥ | count < Γ ≤ M ≤ M⁵; x ∈ U with fx = 0 is killed by every spool | holds |
| 3.11(f) Delivered | against the library's definition | ∃K0 ≥ 10¹², ∀s, s.K0 = ★K0, internal i² = −1, ∃z ∃b | identical (OAI26lib line 18–22 of Ambient/Delivered.lean) |
| 3.12(c) | against Rehearsal.lean premiere | six hypotheses, Choreography P, Virtuosity P, under WAPI | identical |
| 4.14 | against Mortality.lean low_strict | K Galois, PrismAPI, WAPI, Laws, PNT, the four numeric hypotheses | identical |
| 4.28(a), (c) | against DeskTheory/Offer.lean | Offer, Move, Offer.move, Offer.collection | identical |

**Mathlib at the pin.** `LinearMap.toMatrix'`, `Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_mulVec_repr`, `AlgHom.mapMatrix`, `Matrix.compAlgEquiv`, `convexHull_min`, `ge_of_tendsto`, `Real.tendsto_exp_atTop`, `Chebyshev.isEquivalent_theta_id`, `Asymptotics.IsEquivalent.comp_tendsto`, `NumberField.Embeddings.card`, `ZMod.valMinAbs`, `ZMod.coe_valMinAbs`: all present, with the statements the supplier contracts describe.

**Sources.** OAI26TSF: Theorem 8.19 (p. 175), §8.2.6 from p. 180 (see C03), 15.1.1 (p. 398), Theorem 15.1 and Definition 15.2 (p. 399), 15.1.4 and Definition 15.8 (p. 401), §15.2 (p. 406): all at the printed pages given. OAI26BSD: Definition 3.42 and Proposition 3.43 (p. 63), Definition 3.44 (p. 68). The nine comparison lines say what the passages say. OAI26lib: Delivered, playhouse_veto, Virtuosity, premiere, low_strict_sep, low_strict, isGraph, active, Offer, Move, Offer.move, Offer.collection, Reach.still compared in statement at commit 25d68c0; the names of the Locators lines of 1.1, 2.7, 4.13, 4.18, 5.24 and 5.26 were found in GridOps, Solo, Wharf, Cutout, Span and TicketHall, and the two dial inequalities 4.13(d) and (e) agree with Wharf's room and wage.

**Additions.** 2.29 and 4.28 are stated in this roadmap, each with the sentence saying where it belongs; their owners (HyperfiniteLengthCategoriesPartIII, PressureLawsAndTaggedPacketsPartIV) are not on main, so that is the right place. Each stands at the end of its layer, and `additions.json` names the layers as the README writes them. Neither is stated already: HyperfiniteLengthCategoriesPartIII 3.11(d) gives the elementwise criterion only, and PressureLawsAndTaggedPacketsPartIV §3.6 takes offers and moves inside its route (steps 2–4 and 7). No gap token and no "must provide" line anywhere.

**Dependency check.**

    depcheck: 158 roadmaps, 837 edges, 0 problem(s)

**Section check.**

    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

It read ten suppliers at their open heads; the nine cited in the bare form are not in the content repository and were checked by hand (table below).

**Policy.** The pull request changes only the package folder; no process words, pull-request numbers, `lemma`, `set_option` or machine paths in the README or the Lean file; every target has a Locators line.

**Supplier citations** (found = the section exists at the text opened: an open head, or the accepted design on the board for the nine board-only roadmaps):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §§1.4, 1.7 and 1.21 | yes | yes: kits with the Hartley matrix, station parameters, the regular representation | |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.2 and 1.3 | yes | yes: OK, natMat; coeff and act(A) | |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes: grids, represents, grid motors | |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes | yes: transfer | |
| 1.2 | RestrictionSpacesOfStations §5.17 | yes | yes: gauges, ht a weight | |
| 1.2 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes: motors, liners | |
| 1.2 | RestrictionSpacesOfStationsPartIII §§2.7 and 2.12 | yes | yes: mesh parameters (K0 ≥ 10⁹, bar moderate), Watered | |
| 1.2 | GlobalAndLocalRegisters §§2.5, 4.12, 5.13 and 5.15 | yes | yes: d = 1/l; compiler pairings; (i) δ = res d, lip = res L; yields | |
| 1.2 | HyperfiniteLengthCategories 4.12; HyperfiniteLengthCategoriesPartII 5.14 | yes | yes: packing; Ej_j in (e) | |
| 1.2 | InterpolationAtRetainedPlacesPartII 1.1, 1.6, 1.8 | yes | yes: levels EjS_17, EjS_50; struts; l = Ej_15, L = Ej_16 | |
| 2.3 | RestrictionSpacesOfStations §3.13 | yes | yes: whole objects, byMap | |
| 2.3 | HyperfiniteLengthCategoriesPartIII 2.4, 3.9, 3.10, 3.11, 3.12, 3.13 | yes | yes: 3.9(c), 3.10(b), 3.11(b), 3.12(c) as used | 3.13 is not used by 2.3 |
| 2.4 | RestrictionSpacesOfStations §3.13 | yes | yes | |
| 2.4 | HyperfiniteLengthCategoriesPartIII 3.12, 3.13, 4.15, 4.17 | yes | yes: block maps 4.15(c); weights 4.17(a)–(c) | |
| 2.4 | ObstructionToMixingPartII 1.1 | yes | yes: actions of a stock | |
| 2.5 | SimultaneousArithmeticRealization 2.7, 3.13, 3.14, 3.15 | not readable | not checked | no accepted text |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes: Blanket (b); Prices with the convex hull (c) | |
| 2.5 | GlobalAndLocalRegisters §§2.6, 3.10 and 5.13 | yes | yes: 2.6(d), 5.13(v) | |
| 2.5 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.3 and 1.7 | yes | yes | |
| 2.6 | GlobalAndLocalRegisters §5.13 | yes | yes: (iv) dim U ≤ res vol, (v) | |
| 2.6 | RestrictionSpacesOfStations §§3.13 and 5.17 | yes | yes | |
| 2.6 | HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartIII 3.9, 3.13, 4.17 | yes | yes: 4.17(d) for objects | |
| 2.6 | InterpolationAtRetainedPlacesPartII 1.5, 1.6, 1.7 | yes | yes: rate(full) = 2·volume, cost 0, volume = pad·width | |
| 2.7 | SimultaneousArithmeticRealization 1.2 and 3.15 | not readable | not checked | |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.7 | yes | yes: rate(gate a) = volume; Ready gives Valid | |
| 2.8 | SimultaneousArithmeticRealization 3.14 | not readable | not checked | |
| 2.8 | GlobalAndLocalRegisters §5.13 | yes | yes: zone of a product | |
| 2.9 | SimultaneousArithmeticRealization 1.2, 3.14, 3.15 | not readable | not checked | |
| 2.9 | RestrictionSpacesOfStations §3.13; InterpolationAtRetainedPlacesPartII 1.6 and 1.7 | yes | yes | |
| 2.10 | ObstructionToMixingPartII 1.1; HyperfiniteLengthCategoriesPartIII 4.17; InterpolationAtRetainedPlacesPartII 1.6 and 1.7 | yes | yes | |
| 2.29 | HyperfiniteLengthCategoriesPartIII 3.9, 3.11, 3.12 | yes | yes: 3.9(c), 3.11(b), (d), 3.12(a) | |
| 3.11 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.16, 4.18 and 5.19 | yes | yes: Pages (a), Gauges (c), PlusPage (a) | |
| 3.11 | RestrictionSpacesOfStationsPartIII §§2.7, 2.8, 2.9 and 2.12 | yes | yes: grid actions (c); Quota, filled carts, Sale; Watered | |
| 3.11 | ObstructionToMixingPartIII 6.21 | yes | yes: Veto (b) | |
| 3.11 | InterpolationAtRetainedPlacesPartII 1.1, 1.6, 1.7, 1.8, 1.9; HyperfiniteLengthCategories 3.6 | yes | yes | |
| 3.12 | InterpolationAtRetainedPlacesPartII 1.4, 1.8, 2.13, 2.14, 2.15, 3.19 | yes | yes: premises for soundstages with a square root of −1; Provisions; Choreography (c) with runbits = Ejbits_30 − 1 | |
| 3.12 | ObstructionToMixingPartIII 6.21 | yes | yes: the goal (d) | |
| 3.12 | SimultaneousArithmeticRealization 3.15, 4.16, 4.17 | not readable | not checked | three of the six hypotheses |
| 3.12 | HyperfiniteLengthCategoriesPartV 1.2 | yes | yes: Ready (d) | |
| 3.12 | GlobalAndLocalRegisters §5.15; HyperfiniteLengthCategories 2.5 | yes | yes: deliveries (d) | |
| 3.12 | PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes: WAPI; (c) and (d) | |
| 4.13 | SimultaneousArithmeticRealization 2.7 | not readable | not checked | the six constraints of a dial are taken from the route |
| 4.14 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9, 2.1, 2.3, 2.5 and 2.6 | yes | yes: simple tag, tag rule, image desk, Harvest first clause with μ(e) = wt·m·μ_b | |
| 4.14 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9 | yes | yes | |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §3.6 | yes | yes: (b) Harvest under PrismAPI and the prime number theorem | |
| 4.15 | RestrictionSpacesOfStations §1.6; PressureLawsAndTaggedPackets §2.6 | yes | yes: stamps with b ≤ 2a, order ⌈nt⌉ | |
| 4.15 | InterpolationAtRetainedPlaces 1.3 and 2.9; InterpolationAtRetainedPlacesPartII 1.2 | yes | yes: entry(n, s, σ); Trim and profiles | surcharge not covered: R01 |
| 4.16 | SimultaneousArithmeticRealization 2.8, 2.9, 2.10 | not readable | not checked | |
| 4.16 | PressureLawsAndTaggedPackets §1.8; InterpolationAtRetainedPlaces 2.6; InterpolationAtRetainedPlacesPartII 1.2 | yes | yes: 2.6(a) finite subadditivity | |
| 4.17 | ActivationOfProjectedProductsPartII §§1.2 and 1.3 | yes | yes: (b)–(c); 1.3(d) | |
| 4.17 | SimultaneousArithmeticRealization 3.13 | not readable | not checked | |
| 4.17 | InterpolationAtRetainedPlaces 1.1, 1.3, 1.4, 2.7; InterpolationAtRetainedPlacesPartII 1.6 and 3.16 | yes | yes: crayons 1.4(a)–(b); boxes 2.7(b); walk | |
| 4.17 | PressureLawsAndTaggedPackets §2.5; PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | |
| 4.18 | PressureLawsAndTaggedPackets §§2.3 and 2.5 | yes | yes: the kernel clause with Vanish | |
| 4.18 | SimultaneousArithmeticRealization 3.13 | not readable | not checked | |
| 4.18 | InterpolationAtRetainedPlaces 1.1, 1.4, 2.6; InterpolationAtRetainedPlacesPartII 3.16 and 3.17 | yes | yes | |
| 4.19 | InterpolationAtRetainedPlacesPartII 5.28, 5.29, 5.30, 5.33, 5.34 | yes | yes: tix + frost⁵ < trim, tix + fader¹⁰ ≤ n·fold; cube and card; Keeps | |
| 4.28 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.5 and 2.6 | yes | yes: the sensor clause as quoted in (a) and (c) | |
| 4.28 | PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPacketsPartIV §§3.4 and 3.6 | yes | yes: 3.4(b); 3.6(a) and route steps 1–2 | |
| 5.20 | SimultaneousArithmeticRealization 2.8, 3.13, 3.15 | not readable | not checked | |
| 5.20 | GlobalAndLocalRegisters §3.9; InterpolationAtRetainedPlacesPartII 1.6 | yes | yes: projection (a) | |
| 5.21 | GlobalAndLocalRegisters §§3.7, 3.9 and 5.13; HyperfiniteLengthCategories 2.5 | yes | yes | |
| 5.21 | InterpolationAtRetainedPlaces 6.21; InterpolationAtRetainedPlacesPartII 1.8 and 5.29 | yes | yes: orePi (a) | |
| 5.22 | SimultaneousArithmeticRealization 2.9 and 3.13 | not readable | not checked | |
| 5.22 | GlobalAndLocalRegisters §§2.5, 2.6 and 5.13; HyperfiniteLengthCategoriesPartII 1.2 | yes | yes: 0 ≤ Γ ≤ M, Γ not moderate; moderate elements (d) | |
| 5.23 | RestrictionSpacesOfStations §§5.17 and 5.18; HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes: 5.18(a); 2.7(b) | |
| 5.24 | GlobalAndLocalRegisters §5.13; RestrictionSpacesOfStations §5.17; RestrictionSpacesOfStationsPartII §§1.4 and 3.8 | yes | yes | |
| 5.24 | HyperfiniteLengthCategoriesPartII 2.6; InterpolationAtRetainedPlacesPartII 1.1, 1.2, 1.8, 1.9, 3.17, 5.28, 5.29, 5.33, 5.34 | yes | yes | |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8 | yes | yes | |
| 5.25 | RestrictionSpacesOfStationsPartII §§3.8, 3.9, 3.13 and 5.19 | yes | yes: 3.9(4) additivity of br | |
| 5.25 | RestrictionSpacesOfStationsPartIII §§2.8 and 2.9 | yes | yes: the Check on a cart without columns; cashBound | |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.28, 5.29, 5.32, 5.33, 5.34; PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | |
| 5.26 | RestrictionSpacesOfStationsPartVI §§1.1, 1.2 and 1.4 | yes | yes: Fair is the three pages and twenty fields; Regatta (a) | §5.31 missing: C01 |
| 5.26 | InterpolationAtRetainedPlacesPartII 2.15 and 5.28; PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9 | yes | yes | |

Prose citations also opened: SimultaneousArithmeticRealizationPartV §5.24 and SimultaneousNearMinimizers §4.21 (both exist with the stated subjects); EntropyAndSourceCoding §1.1 on main.

**Ownership.** No roadmap on main or at an open head states showpieces, Delivered, the premiere, rank queries, the hall or the strict entropy bound. Ownership against board packages that are not accepted designs was not checked.

Filed text: 27 sections compared (and four framing paragraphs); departures: none.

Source independence: 15 passages compared with 3 sources, none shared beyond hypotheses that can be written one way; largest share OAI26lib, 26 of the 28 Locators lines; contents compared with OAI26TSF (chapters 8 and 15) and OAI26BSD (§3): independent; OAI26lib has no table of contents and its full folder listing was not read (see For the human reviewers).

Research link: Delivered is the formal counterpart of Theorem 15.1, and 4.14 of Theorem 8.19, of OpenAI (2026), the Tate–Shafarevich preprint; the collection's proofs on zeros and ranks of elliptic L-functions use the construction (OpenAI, 2026, the Birch and Swinnerton-Dyer preprint, Proposition 3.43). Rests on the README Summary and both texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): the headlines are in openai/math, lean/OAI, read at commit 25d68c0 (Delivered, premiere, low_strict); it meets published mathematics, personal mathematics, importance and fit. Field: number theory. No refereed source; no cited author is the pull request's author.

## Not verifiable

- The 24 citations of SimultaneousArithmeticRealization (in 2.5, 2.7, 2.8, 2.9, 3.12, 4.13, 4.16, 4.17, 4.18, 5.20 and 5.22): the roadmap is not on main, not an open pull request, has no accepted design on the board and no line in the merge order, so no text could be opened. In particular the six constraints of a dial behind 4.13, the Checks of 2.8 and 2.9 on Echo, Square and Missing, and Audience, Hospitality and Uniform of 3.12(c) were not compared with their owner.
- The filed status "proved in the collection's Lean development" for the sections whose library files were not read: of the roughly sixty files named, six were compared in statement (Delivered, Rehearsal, Mortality, Offer, Alto, Still) and six more searched for the declaration names (GridOps, Solo, Wharf, Cutout, Span, TicketHall); nothing was built.
- The existence of a soundstage with a given constant and a square root of −1 (N02).

## Source issues

- none

## For the human reviewers

- **Supplier without a text.** SimultaneousArithmeticRealization is cited 24 times and supplies three of the six hypotheses of 3.12(c); it has no accepted design and no line in the merge order, so the dependency check places no constraint from it.
- **Arrangement.** Layers 2, 4 and 5 hold the material of the library's folders Arrow, Acoustics and Gallery (README Locators lines); the sectioning §§1–27 is the filed text's (board issue 41810). Whether that follows a source's arrangement is yours to judge.
- **Licence.** openai/math is Apache-2.0 with the copyright placeholder of its appendix unfilled, and its Lean files carry no copyright line (filed text, board issue 41810, licence field); the README restates that library's definitions in its own words.
- **Not tested.** OAI26lib has the largest share of the locators; of its roughly sixty files named in the README twelve were opened, so wording and arrangement were compared with those only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2a5be24ee033400fc8c6c222d40f872b0b9420a2", "job": "RT-InterpolationAtRetainedPlacesPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x74"} -->
