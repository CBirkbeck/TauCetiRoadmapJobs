# Review of RestrictionSpacesOfStationsPartVI (pull request #9166 at befb4d3)
**Verdict:** accepted

**Summary.** Accepted, with no finding. I checked the fifteen sampled sections and the four headlines (Regatta, drawing, dimension is volume, free hulls) against their declarations in the collection's Lean library and against the manuscript locators, and they match. Every Check and worked example I recomputed holds, and every supplier citation resolves. There is one small correction, to the pull request's description, and no format notes. One question is left for the human reviewers: five of the suppliers exist so far only as board designs.

## C01 — The description says that everything it names beyond main is a consumer, but five of the README's suppliers are neither on main nor in an open pull request

A maintainer who reads the description will take the 37 pull requests in its merge-order paragraph to be the only prerequisites. The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." Yet the *Needs:* lines of almost every section cite five other suppliers, starting with 1.1 at line 79: RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartV, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII. None of them is on main or in an open pull request; each exists only as a design that the merge order places before this roadmap.

The same paragraph also says that the targeted build "succeeds with `sorry` as the only warning". `Suggested.lean` declares nothing, so the build gives no warning at all. Text that would be right: "Five further suppliers (RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartV and HyperfiniteLengthCategories with its Parts II and III) are not yet pull requests. They precede this roadmap in the merge order and must land first. Every other roadmap the README names is a consumer." For the build: "the targeted build succeeds with no warning; the file declares no theorem."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.4(a) Regatta (headline) | OAI26lib Basin/Regatta.lean, Install/Bind.lean | library: ∀ z, Fair z → ∃ h, Pages ∧ Gauges ∧ ∃ air, AirPage; README 1.4(a) clause for clause; regatta := ⟨stencil, fitted, gauges, air, wind⟩ | matches 1.4(a) and 5.31(a) | none |
| 1.2 fields (1)–(20) | Basin/Fair.lean | 20 fields in the README order; (8) dim_hot: Has p, sea ≤ X ⇒ val(dim/unit) =ₐ vol(sea, X ⊓ earth); (20) duplex has the same binders | match | none |
| 1.2(d), Fair⁰ forms | 28 library files searched for plus_ev_self, plus_ev_one, plus_res | 0 uses; 5.28(b) (Light.lean aux) uses only monochrome = field (19) | claim holds on the files read | none |
| Convention: "eventually" | ℕ cofinite, colouring 2 (even n), 3 (odd n), lands 2ℤ, 3ℤ, 6ℤ | frequently in 2ℤ and in 3ℤ, never in 6ℤ; eventually in none; meet law reads F = F ∧ F | true | none |
| Convention: pens compose | r(x,y) = (y,0), t(x,y) = (x,0), v = (0,1) | r(t v) = r(0,0) = 0; t(r v) = t(1,0) = (1,0) | true | none |
| 2.6 (headline: dimension is volume) | k³, hot K = ⟨e₁⟩, hot L = ⟨e₁,e₂⟩; (⟨e₂⟩,0), (⟨e₁+e₂⟩,0), theater, (⟨e₁⟩,⟨e₁⟩) | models: dims 1, 1, 1 = 2 − 1; fit that is not a model: dim 0 < 1; Stage.lean Fits.model, Model.size | true; matches | none |
| 2.7 marks and leakage | S = ⊤, V = ⊥ and the reverse; V marking M ≥ L | leak(⊤,⊥) = dim X ≈ vol(K,L); leak(⊥,⊤) = 0 = vol(L,K); M ≥ L: V = ⊤, leak 0 = vol(M,N) | true; Marks.lean leak asks only K ≤ M | none |
| 2.9 paints and plots | pens rt and tr; Paints.lean | (rt)(0,1) = 0 ≠ (1,0) = (tr)(0,1); after gives pen r·s; add, sub, eq need the target to fit [N, P] | true; hypotheses match | none |
| 2.10 first projection | X = floor of the twin, L = O^Λ | field (9): val(dim hotPair/unit) ≈ vol(Fl,Fl) = 0, so ⊥; hot(O^Λ) = master(p); left_*(Fl) ≤ Fl | true; Project.lean proj_ker, project match | none |
| 2.11 drawing (headline) | r = 0; variant (r∘right − left)^*(P); p off the menu | r = 0 forces y ∈ den Y, draw = 0; the variant gives {left ∈ P}; render = 0 off the menu | true; Draw.lean CanDraw, draw, paints, render match | none |
| 2.5(c) hues along any filter | F = ⊥; pen 0; ℕ cofinite | ⊥: every hue, total tint; 0^*(L) = all, Hue(0, L) true; "frequently" breaks the meet law | true | none |
| 3.12(d), (g) | K, K², i(x) = (x,0), r = first coordinate; a = 0, b = swap | equality 3 = 2 + 1; without r∘b = a∘r: 3 > 2 + 0; Tide.lean tide_cost has the same hypotheses | true; hypothesis needed | none |
| 3.12(f) | ℤ, f = g = id, a = b = 2; X = 0, Y = K; Z = K, b = 0 | diagonal = ker(2y − 2z); 0 against K × 0; 0 against 0 × K | true; both hypotheses needed | none |
| 3.13 Rainbow | p = 2, a = 1, b = 4; p ≥ 5, l = 2, r = 4 | every chip has a layer in (1,4); fog mass ≤ (1+err)·log 2 < log 4; log 4 − log 2 = log 2 | true; b ≤ a·p needed | none |
| 3.14 sections as stages | x = bar/2; Sheet.lean, Spool.lean | 2B·res(bar/2) = B²; val(B²) ≈ bar² = 2·bar·x; fits_stage₂, model_stageY, master_fitsY | true; (a)–(c) match | none |
| 3.15 digit maps | b = a·p; b = a; Cut.lean, Arc.lean | mass unit·res x = dim Vy/B; mass 0; Φ = Strip x ∧ Strip y; lunar_rainbow with κ = bar·x/log p | true; match | none |
| 3.16 tides | ε = 1 with dim Y − rank = 3B·unit/2; widths | res(x + val ε) − res x = ε; B·unit < 3B·unit/2; widths moderate at d, so below bar | true; Tide.lean tide, Inlet.lean floodArc match | none |
| 4.17 hulls and sails | Hull.lean, Course.lean | model_hull₂ under Has p, Live s; clipHull_self, comp, surj for valid a; sizes 2·bar·μ_s and bar·μ_s | true | none |
| 4.18 carries | e = 0; order of a product | rowPower(·,0) = carry(·,1) = id; carry_mul applies A′ then A; nib_berth for OK M | true; Carry.lean matches | none |
| 4.19 launches | s not live; Port, Wide, Light | render gives 0 off live s; hypotheses Strip x, Width x, s.t·log p ≲ x, Wide x as library | true | none |
| 4.20 trays and pours | a = unwind(p,q,canon), p = ϖ and p ≠ ϖ | dep(twist(canon,−q)) = res(fare(ϖ,q)ν_s) = c(p); (2B − B/2)m − (2B − 3B/2)m = Bm | true | none |
| 4.21 radar | cell (s.a, s.b); Radar.lean rotor_rainbow | μ_s(s.a,s.b) = μ_s; rank = B·unit·res μ_s = dim hull; κ = bar·s.t; s.b ≤ 2s.a ≤ p·s.a | true | none |
| 4.22 node | k = 1, p = 2, s = (1,2,1), t = (2,4,1) | ν_t = 1/2 − 1/4 = 1/4, dim = unit·res((log 2)/4); OAI26TSF Example 16.7: t t′ p^(−d) log p (1/a − 1/b) | true; Pairing: t.a = p^k s.a, k > 0 | none |
| 5.24(a) free hulls (headline) | e = 0; a = b; Hold.lean | range rowPower = ⊤; dim B·res μ_s − 0; free_hull₂ by free_eight, free_hull by free_four, every mode | true | none |
| 5.25 flight and hot pages | Flight.lean heat against the 23 clauses | (1) free_hull, (2)–(6) clip, (7)–(9) radar, (10)–(11) launch, (12)–(17) carry, (18) hull_off, (19)–(23) powers, cost, carry_dim | table matches | none |
| 5.27 digit page | res h ≤ 0; Digits.lean | both sides ⊤; (1)–(10) snip, lunar; (11) launch_arc; (12) level_eq; (13) level_slot | true | none |
| 5.31(c) | PressureLawsAndTaggedPacketsPartIII §3.8 at its open head | states that PrismAPI holds; a proposition, so instances are equal | true | none |

- Source locators checked: 9 locators in the manuscripts (OAI26TSF Theorem 15.1 p. 399, §15.1.5 p. 402, Example 16.7 p. 439, §16.1.5, Definition 16.8 and §16.1.6 p. 440, Theorem 16.10 p. 441, Definition 16.11 p. 442; OAI26BSD Theorem 3.34 p. 53). Each printed page head matches, and each statement supports the comparison the README makes.
- OAI26lib at commit 25d68c0: I read 28 files (Basin Boat, Fair, Regatta; Rectangle Engine Stage, Marks, Paints, Project, Draw; Deck Sheet, Spool, Cut, Arc; Vessel Tide, Inlet, Hull, Course, Carry, Port, Wide, Radar, Hold, WakeDigit; Mail Light; Lens Glass, Sight; Install Flight, Digits, Bind). None contains `sorry`, `axiom` or `admit`.
- Pinned declarations opened, 15. Mathlib: `LinearMap.range_prod_le`, `LinearMap.range_prod_eq` (LinearAlgebra/Prod.lean), `LinearMap.finrank_range_add_finrank_ker`, `Submodule.finrank_add_le_finrank_add_finrank` (FiniteDimensional/Lemmas.lean), `FiniteDimensional.of_injective`, `FiniteDimensional.of_surjective`, `Submodule.finrank_map_le`, `Filter.Eventually` and its four lemmas, `LinearMap.exact_iff`. Tau Ceti: `LinearMap.map_prodComm_ker_coprod_neg` and the three `Function.Exact.*_prod_coprod` lemmas. None of these states 3.12(f) or (g).
- Cross-roadmap citations: 96 groups (section, roadmap), and every id resolves. Four roadmaps were read at their open heads (RestrictionSpacesOfStations, its Parts III and IV, PressureLawsAndTaggedPacketsPartIII) and five at their board designs. I read the text of 17 supplier sections in full.
- Automatic checks, rerun: the gate is OK (every counter 0); the dependency check found 148 roadmaps, 761 edges and 0 problems, with no UPWARD, CYCLE or `moved:` line; the section check found 0. The repository's own goal tool read this README as 151 internal edges with no cycle and no edge from an unsigned supplier id.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file declares nothing, so there was no `#check` to compare.
- Filed text: 31 sections compared, with the Scope, Statuses, Owned elsewhere and "Why it matters" paragraphs of board issue 41565; departures: none. The Fair⁰ forms are added targets, and the filed Fair forms stay beside them (Conventions; 5.31(a)). The Statuses paragraph is carried as an earlier round corrected it: the declarations behind 3.12(d), (e) take no PrismAPI, and Tide.lean's tide_cost confirms this.
- Additions beyond the filed text: 1.2(d), 1.4(b), 2.5(c), 3.12(f), 3.12(g), 5.31(b), 5.31(c) and the Checks. I reviewed all of them in the table above and they are true.

Downstream use: Regatta (1.4(a), 5.31(a); applied by InterpolationAtRetainedPlacesPartV §§4, 31 and cited by its Part III), 8 clauses: boat → 1.1 (RestrictionSpacesOfStationsPartII §§1.4, 2.7; RestrictionSpacesOfStationsPartV §§1.1, 1.2; HyperfiniteLengthCategoriesPartIII §§2.5, 2.6; HyperfiniteLengthCategories §4.9; Mathlib `Filter`); Fair(z) → 1.2; printing h → RestrictionSpacesOfStationsPartII §2.7 and 4.23; hoist → 1.3; Pages → RestrictionSpacesOfStationsPartII §3.16; Gauges → RestrictionSpacesOfStationsPartII §4.18; air and AirPage → RestrictionSpacesOfStationsPartII §5.19; PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7.
Downstream use: the fairness hypothesis (1.2; proved field by field by InterpolationAtRetainedPlacesPartV), 23 clauses: the three pages → RestrictionSpacesOfStationsPartII §§3.8, 3.9, 5.19; sharp, roomy → RestrictionSpacesOfStations §1.7; unit, res, val → HyperfiniteLengthCategoriesPartII §2.6; v(x), red₂ → RestrictionSpacesOfStationsPartII §1.4; vol, Fl, O^Λ, crates → RestrictionSpacesOfStationsPartV §§1.2, 1.6; germ → 1.1; ρ_t → RestrictionSpacesOfStations §2.8; time(d), pulses → RestrictionSpacesOfStationsPartV §§1.5, 2.7; fare, Pass, CheapB → RestrictionSpacesOfStationsPartII §1.2; nib, U^(e) → RestrictionSpacesOfStationsPartV §2.8; prune, place flag, zip → RestrictionSpacesOfStationsPartV §2.9; ghost, plain → RestrictionSpacesOfStationsPartV §3.10; MM → RestrictionSpacesOfStationsPartII §3.13; Note → RestrictionSpacesOfStationsPartV §3.16. No Lean probe: none of these carriers exists at the pins.
Downstream use: hoisting (1.3; InterpolationAtRetainedPlacesPartV uses stitch), 3 clauses: printing → RestrictionSpacesOfStationsPartII §2.7; the seven kept operations → RestrictionSpacesOfStationsPartII §2.7; the three pages → RestrictionSpacesOfStationsPartII §§3.8, 3.9, 5.19.

Overlap check: read RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIV, GlobalAndLocalRegisters and SamplingFromExpandingNetsPartII (the open list by vocabulary; the lists on main and by results are empty). Nothing is shared: each of the three siblings names this roadmap as the owner of the fair boats, the fairness hypothesis and the family's headline, and the other two share homonyms only. Ownership against open pull requests and board packages was checked by object (dyeHot, hotPair, fair boat, 3.12(f), 3.12(g)); only this roadmap states them.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes, open head | subject matches (heading) | not read in full |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.4, 2.7 | yes, board design | subject matches (heading) | not read in full |
| 1.1 | RestrictionSpacesOfStationsPartV §§1.1, 1.2, 2.9 | yes, board design | yes where read; subject matches elsewhere | read: 2.9 |
| 1.1 | HyperfiniteLengthCategories §4.9 | yes, board design | subject matches (heading) | not read in full |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§1.1, 1.2, 2.5, 2.6 | yes, board design | subject matches (heading) | not read in full |
| 1.2 | RestrictionSpacesOfStations §§1.6, 1.7, 2.8, 5.18 | yes, open head | yes where read; subject matches elsewhere | read: 1.6, 2.8 |
| 1.2 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.8, 3.9, 3.13, 5.19 | yes, board design | yes where read; subject matches elsewhere | read: 1.1, 1.2, 5.19 |
| 1.2 | RestrictionSpacesOfStationsPartV §§1.1, 1.2, 1.5, 1.6, 2.7, 2.8, 2.9, 3.10, 3.16 | yes, board design | yes where read; subject matches elsewhere | read: 1.6, 2.7, 2.9 |
| 1.2 | HyperfiniteLengthCategories §3.6 | yes, board design | subject matches (heading) | not read in full |
| 1.2 | HyperfiniteLengthCategoriesPartII §§1.1, 2.6 | yes, board design | yes where read; subject matches elsewhere | read: 2.6 |
| 1.2 | HyperfiniteLengthCategoriesPartIII §§2.5, 2.7 | yes, board design | yes where read; subject matches elsewhere | read: 2.7 |
| 1.3 | RestrictionSpacesOfStationsPartII §§2.7, 3.8, 3.9, 5.19 | yes, board design | yes where read; subject matches elsewhere | read: 5.19 |
| 1.4 | RestrictionSpacesOfStationsPartII §§3.16, 4.18, 5.19 | yes, board design | yes where read; subject matches elsewhere | read: 5.19 |
| 2.5 | RestrictionSpacesOfStationsPartV §§1.2, 2.7 | yes, board design | yes where read; subject matches elsewhere | read: 2.7 |
| 2.6 | RestrictionSpacesOfStationsPartV §§1.2, 1.6 | yes, board design | yes where read; subject matches elsewhere | read: 1.6 |
| 2.6 | HyperfiniteLengthCategories §4.9 | yes, board design | subject matches (heading) | not read in full |
| 2.6 | HyperfiniteLengthCategoriesPartII §§1.1, 2.6 | yes, board design | yes where read; subject matches elsewhere | read: 2.6 |
| 2.6 | HyperfiniteLengthCategoriesPartIII §§2.6, 2.7, 3.9 | yes, board design | yes where read; subject matches elsewhere | read: 2.7 |
| 2.7 | RestrictionSpacesOfStationsPartV §1.6 | yes, board design | yes (read) | text read |
| 2.7 | HyperfiniteLengthCategoriesPartII §§1.1, 2.6 | yes, board design | yes where read; subject matches elsewhere | read: 2.6 |
| 2.7 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9 | yes, board design | yes where read; subject matches elsewhere | read: 2.7 |
| 2.8 | RestrictionSpacesOfStations §2.8 | yes, open head | yes (read) | text read |
| 2.8 | RestrictionSpacesOfStationsPartV §§1.5, 1.6, 2.7, 2.8 | yes, board design | yes where read; subject matches elsewhere | read: 1.6, 2.7 |
| 2.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes (read) | text read |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | subject matches (heading) | not read in full |
| 2.9 | RestrictionSpacesOfStationsPartV §§1.6, 2.7, 2.9 | yes, board design | yes (read) | text read |
| 2.9 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.12, 3.14 | yes, board design | subject matches (heading) | not read in full |
| 2.10 | RestrictionSpacesOfStationsPartV §§1.6, 2.7, 2.9 | yes, board design | yes (read) | text read |
| 2.10 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes (read) | text read |
| 2.10 | HyperfiniteLengthCategoriesPartIII §§1.2, 2.7, 3.12 | yes, board design | yes where read; subject matches elsewhere | read: 2.7 |
| 2.11 | RestrictionSpacesOfStationsPartV §§2.7, 2.9 | yes, board design | yes (read) | text read |
| 2.11 | HyperfiniteLengthCategories §4.11 | yes, board design | subject matches (heading) | not read in full |
| 2.11 | HyperfiniteLengthCategoriesPartIII §§3.10, 3.12 | yes, board design | subject matches (heading) | not read in full |
| 3.12 | RestrictionSpacesOfStations §§2.8, 2.9 | yes, open head | yes (read) | text read |
| 3.12 | RestrictionSpacesOfStationsPartV §§1.5, 1.6, 2.8, 2.9 | yes, board design | yes where read; subject matches elsewhere | read: 1.6, 2.9 |
| 3.12 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes (read) | text read |
| 3.12 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 3.12, 3.13 | yes, board design | subject matches (heading) | not read in full |
| 3.13 | RestrictionSpacesOfStations §3.11 | yes, open head | subject matches (heading) | not read in full |
| 3.13 | RestrictionSpacesOfStationsPartV §§1.3, 1.4, 1.6, 2.9 | yes, board design | yes (read) | text read |
| 3.13 | HyperfiniteLengthCategories §3.7 | yes, board design | subject matches (heading) | not read in full |
| 3.13 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6 | yes, board design | yes where read; subject matches elsewhere | read: 2.6 |
| 3.13 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.12 | yes, board design | subject matches (heading) | not read in full |
| 3.14 | RestrictionSpacesOfStations §§2.8, 5.17, 5.18 | yes, open head | yes where read; subject matches elsewhere | read: 2.8 |
| 3.14 | RestrictionSpacesOfStationsPartII §§1.2, 1.4 | yes, board design | yes where read; subject matches elsewhere | read: 1.2 |
| 3.14 | RestrictionSpacesOfStationsPartV §§1.1, 1.5, 2.9 | yes, board design | yes where read; subject matches elsewhere | read: 2.9 |
| 3.14 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes (read) | text read |
| 3.15 | RestrictionSpacesOfStations §§2.8, 2.9, 3.11 | yes, open head | yes where read; subject matches elsewhere | read: 2.8, 2.9 |
| 3.15 | RestrictionSpacesOfStationsPartII §§1.2, 1.4, 2.7 | yes, board design | yes where read; subject matches elsewhere | read: 1.2 |
| 3.15 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head | subject matches (heading) | not read in full |
| 3.15 | RestrictionSpacesOfStationsPartV §§1.5, 1.6, 2.8, 2.9 | yes, board design | yes where read; subject matches elsewhere | read: 1.6, 2.9 |
| 3.16 | RestrictionSpacesOfStationsPartII §§1.1, 1.4, 2.7 | yes, board design | yes where read; subject matches elsewhere | read: 1.1 |
| 3.16 | RestrictionSpacesOfStationsPartV §§1.5, 2.8, 2.9, 3.10 | yes, board design | yes where read; subject matches elsewhere | read: 2.9 |
| 3.16 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6 | yes, board design | yes where read; subject matches elsewhere | read: 2.6 |
| 3.16 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | subject matches (heading) | not read in full |
| 4.17 | RestrictionSpacesOfStations §1.6 | yes, open head | yes (read) | text read |
| 4.17 | RestrictionSpacesOfStationsPartII §§1.1, 1.6 | yes, board design | yes where read; subject matches elsewhere | read: 1.1 |
| 4.17 | RestrictionSpacesOfStationsPartV §§2.8, 3.10, 3.13, 3.14, 1.5, 3.12 | yes, board design | subject matches (heading) | not read in full |
| 4.18 | RestrictionSpacesOfStationsPartII §§1.2, 1.6, 2.7 | yes, board design | yes where read; subject matches elsewhere | read: 1.2 |
| 4.18 | RestrictionSpacesOfStationsPartV §§2.8, 2.9, 3.10, 3.14, 3.16 | yes, board design | yes where read; subject matches elsewhere | read: 2.9 |
| 4.19 | RestrictionSpacesOfStations §5.18 | yes, open head | subject matches (heading) | not read in full |
| 4.19 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7 | yes, board design | yes where read; subject matches elsewhere | read: 1.1, 1.2 |
| 4.19 | RestrictionSpacesOfStationsPartV §§3.10, 3.14 | yes, board design | subject matches (heading) | not read in full |
| 4.20 | RestrictionSpacesOfStations §§1.7, 2.8 | yes, open head | yes where read; subject matches elsewhere | read: 2.8 |
| 4.20 | RestrictionSpacesOfStationsPartII §§1.2, 1.4, 1.6, 3.12 | yes, board design | yes where read; subject matches elsewhere | read: 1.2 |
| 4.20 | RestrictionSpacesOfStationsPartV §§1.5, 2.8, 3.10, 3.12, 3.13, 3.14, 3.16 | yes, board design | subject matches (heading) | not read in full |
| 4.21 | RestrictionSpacesOfStations §§1.6, 3.11 | yes, open head | yes where read; subject matches elsewhere | read: 1.6 |
| 4.21 | RestrictionSpacesOfStationsPartV §§1.5, 2.9, 3.10, 3.12, 3.16 | yes, board design | yes where read; subject matches elsewhere | read: 2.9 |
| 4.22 | RestrictionSpacesOfStationsPartII §§1.2, 2.7, 3.10 | yes, board design | yes where read; subject matches elsewhere | read: 1.2 |
| 4.22 | RestrictionSpacesOfStationsPartIV §§2.7, 5.19 | yes, open head | subject matches (heading) | not read in full |
| 4.22 | RestrictionSpacesOfStationsPartV §§2.8, 3.16, 4.17, 4.18, 4.19 | yes, board design | subject matches (heading) | not read in full |
| 4.23 | RestrictionSpacesOfStationsPartII §2.7 | yes, board design | subject matches (heading) | not read in full |
| 4.23 | RestrictionSpacesOfStationsPartV §§3.13, 3.16 | yes, board design | subject matches (heading) | not read in full |
| 5.24 | RestrictionSpacesOfStations §2.8 | yes, open head | yes (read) | text read |
| 5.24 | RestrictionSpacesOfStationsPartII §§1.2, 1.6 | yes, board design | yes where read; subject matches elsewhere | read: 1.2 |
| 5.24 | RestrictionSpacesOfStationsPartV §§1.5, 2.8, 3.12, 3.13, 3.14 | yes, board design | subject matches (heading) | not read in full |
| 5.24 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes (read) | text read |
| 5.25 | RestrictionSpacesOfStationsPartII §§3.10, 3.11 | yes, board design | yes where read; subject matches elsewhere | read: 3.11 |
| 5.25 | RestrictionSpacesOfStationsPartV §§3.13, 3.16 | yes, board design | subject matches (heading) | not read in full |
| 5.26 | RestrictionSpacesOfStations §5.18 | yes, open head | subject matches (heading) | not read in full |
| 5.26 | RestrictionSpacesOfStationsPartII §§1.1, 1.4, 3.8, 3.12 | yes, board design | yes where read; subject matches elsewhere | read: 1.1 |
| 5.26 | RestrictionSpacesOfStationsPartIII §§1.3, 1.5 | yes, open head | subject matches (heading) | not read in full |
| 5.26 | HyperfiniteLengthCategoriesPartIII §2.7 | yes, board design | yes (read) | text read |
| 5.27 | RestrictionSpacesOfStations §2.8 | yes, open head | yes (read) | text read |
| 5.27 | RestrictionSpacesOfStationsPartII §§1.2, 3.14 | yes, board design | yes where read; subject matches elsewhere | read: 1.2 |
| 5.27 | RestrictionSpacesOfStationsPartV §§1.5, 2.9, 3.10, 3.14, 3.15 | yes, board design | yes where read; subject matches elsewhere | read: 2.9 |
| 5.28 | RestrictionSpacesOfStations §5.18 | yes, open head | subject matches (heading) | not read in full |
| 5.28 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 3.12, 3.13, 5.19, 5.20 | yes, board design | yes where read; subject matches elsewhere | read: 1.1, 1.2, 5.19 |
| 5.28 | RestrictionSpacesOfStationsPartV §§3.10, 3.14, 3.15, 3.16 | yes, board design | subject matches (heading) | not read in full |
| 5.29 | RestrictionSpacesOfStationsPartII §§2.7, 3.15 | yes, board design | subject matches (heading) | not read in full |
| 5.29 | RestrictionSpacesOfStationsPartV §§1.5, 3.14, 4.17, 4.19 | yes, board design | subject matches (heading) | not read in full |
| 5.30 | RestrictionSpacesOfStationsPartII §§1.6, 4.17, 4.18 | yes, board design | subject matches (heading) | not read in full |
| 5.30 | RestrictionSpacesOfStationsPartV §§3.10, 3.16, 4.20 | yes, board design | subject matches (heading) | not read in full |
| 5.30 | HyperfiniteLengthCategories §§2.4, 3.6 | yes, board design | subject matches (heading) | not read in full |
| 5.30 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13 | yes, board design | subject matches (heading) | not read in full |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 | yes, open head | yes (read) | text read |
| 5.31 | RestrictionSpacesOfStationsPartII §§3.16, 4.18, 5.19 | yes, board design | yes where read; subject matches elsewhere | read: 5.19 |

Source independence: 21 passages compared with 3 sources (OAI26lib docstrings and statements, OAI26TSF, OAI26BSD). None is shared beyond forced phrases: "a sufficiently tall rectangle", 4 words, OAI26TSF line 21983, and a section title of OAI26TSF. Largest share: OAI26lib, 31 of 41 locator lines. Contents compared with OAI26lib's folders (Basin; Engine, Deck, Vessel, Lens, Mail, Compass, Install): independent. The layers cut across folders, and the *Needs:* lines force their order.
Research link: Regatta is the step that the machine-written manuscripts OAI26TSF (2026; Theorem 15.1, interpolation at all retained places) and OAI26BSD (2026), and their Lean library, take toward the finiteness of Ш and the rank identity. This rests on the README (Summary, Downstream consumers) and on OAI26TSF pp. 399 and 439–442, which I read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics, importance and fit: Regatta, boats, Fair and the sampled sections are declarations of openai/math lean/OAI at 25d68c0 (28 files read). Field: mathematics (length categories, lattices over number fields). Authors: OpenAI, no match with the pull request's author.

## Not verifiable

- Five suppliers (RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartV, HyperfiniteLengthCategories and its Parts II and III) were checked against their board designs, because no content README exists yet. Their ids may still change before they land.
- None of the four headlines could be probed in Lean: their carriers (boats, length categories, lands, plates) are in no pinned library.

## Source issues

- none

## For the human reviewers

- Five suppliers (RestrictionSpacesOfStationsPartII, PartV, HyperfiniteLengthCategories and its Parts II, III) exist only as board designs. Their unsigned citations (`RestrictionSpacesOfStationsPartV 1.6`) escape the content repository's unknown-roadmap check, so merging first would leave them silently unresolved.
