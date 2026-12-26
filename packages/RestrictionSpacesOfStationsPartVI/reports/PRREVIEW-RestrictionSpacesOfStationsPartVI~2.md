# Review of RestrictionSpacesOfStationsPartVI (pull request #9166 at befb4d3)
**Verdict:** accepted

**Summary.** Accepted, with no finding. The head is the one the previous review read, so its correction to the description stands unrepaired and is carried as C01, with the build sentence split off as C02. I reread the fifteen sampled sections and the four headlines against the collection's Lean library, recomputed the Checks, and compared all 31 sections with the filed text; everything matches. One thing changed outside the head: RestrictionSpacesOfStationsPartV now has an open pull request, which gives the format note N01.

## C01 — The description calls every roadmap not on main a consumer, but four suppliers of the README have no pull request

A maintainer reading the description takes the merge-order paragraph to list every prerequisite. The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The *Needs:* lines cite, from 1.1 on, RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII, none of which is on main or in an open pull request; and RestrictionSpacesOfStationsPartV, which the description lists as having no pull request, is now open as #9182. This was the previous review's C01; the description has not changed since.

Text that would be right: "Four further suppliers (RestrictionSpacesOfStationsPartII and HyperfiniteLengthCategories with its Parts II and III) have no pull request yet; they precede this roadmap in the merge order and must land first. Every other roadmap the README names and that is not on main or listed below is a consumer."

## C02 — The description reports a `sorry` warning and Lean statements, but `Suggested.lean` declares nothing

The description says the targeted build "succeeds with `sorry` as the only warning" and that "the Lean states only real-bodied definitions and theorems". `Suggested.lean` at this head holds a module docstring and an empty namespace; elaborating it gives no output at all, and the README's Formal statements paragraph says the file states no theorem. A reader of the description expects stated theorems and will look for them.

Text that would be right: "the targeted build succeeds with no warning; `Suggested.lean` declares nothing, the headlines not being statable at the pins (README, Formal statements)."

## N01 — RestrictionSpacesOfStationsPartV now has an open pull request, so its ids can carry the section sign

The Conventions (Numbering, the paragraph after the suppliers' table) say that five roadmaps are written without the sign on the *Needs:* lines and in the Dependencies paragraphs, RestrictionSpacesOfStationsPartV among them (`RestrictionSpacesOfStationsPartV 1.6`). That form was chosen for roadmaps with no pull request. #9182 now adds RestrictionSpacesOfStationsPartV, and with the sign the citation checker reads those ids against that head: on a copy with every such id signed, all of them resolve (§§1.1–1.6, 2.7–2.9, 3.10–3.16 and 4.17–4.20 exist at #9182, head 6bc38e1). Nothing is wrong as written: the repository's own section reader also resolves the unsigned form once the supplier is in the tree, and rejects an id the supplier lacks. The change is a rewrite: sign the RestrictionSpacesOfStationsPartV ids as those of RestrictionSpacesOfStations are (`RestrictionSpacesOfStationsPartV §§1.5, 1.6, 2.7 and 2.8`), and let the Conventions sentence name four roadmaps instead of five.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.4(a), 5.31(a) Regatta (headline) | OAI26lib Basin/Regatta.lean, Rect/Install/Bind.lean | library: ∀ z, Fair z → ∃ h, Pages (hoist) ∧ Gauges (hoist) ∧ ∃ a, AirPage a; regatta := ⟨stencil, fitted, gauges, air, wind⟩ | matches clause for clause | none |
| 1.2 fields (1)–(20), (a)–(c) | Basin/Fair.lean | class extends SectionPage, ColdPage, PlusPage; 20 fields in README order; color_zero, color_sub, hot_mono, hot_inf, gap_hot | match | none |
| 1.2(d), 1.4(b), 5.31(b): Fair⁰ | 57 library files declaring `[Fair z]`; PlusPage fields plus_ev_self, plus_ev_one, plus_res | 0 uses in the Rectangle files; only users: Basin/Fair (extends), Basin/Hoist (hoist_plus) and files outside the route | holds on the files read | none |
| 1.3 hoisting | Basin/Hoist.lean | stitch keeps vx, vy, vy₂, ev, br, res, rad; hoist_sections, hoist_cold, hoist_plus | matches | none |
| Convention "eventually" | ℕ cofinite; colouring 2 (n even), 3 (n odd); lands 2ℤ, 3ℤ, 6ℤ | frequently in 2ℤ and 3ℤ, never in 6ℤ; eventually in none, so meet law reads false = false ∧ false | true | none |
| 2.5 dyes, 2.5(c) any filter | Engine/Dye.lean; F = ⊥; pen 0 | comp_paint: (t.comp r).paint a = t.paint (r.paint a); F = ⊥ gives every hue; Hue(0.paint a, L) true = Hue(a, 0^*(L)) | true; matches | none |
| 2.6 dimension is volume (headline) | k³, hot K = ⟨e₁⟩, hot L = ⟨e₁, e₂⟩; stages (⟨e₂⟩, 0), theater, (⟨e₁⟩, ⟨e₁⟩) | models: dim 1 = 2 − 1 twice; fit not a model: dim 0 < 1, criterion's hypothesis fails; Stage.lean Fits.model, Model.size | true; matches | none |
| 2.7 marks, leakage | S = ⊤, V = ⊥ and reverse; V marking M ≥ L | leak(⊤, ⊥) = dim X ≈ vol(K, L); leak(⊥, ⊤) = 0 = vol(L, K); M ≥ L forces V = ⊤, leak 0 | true; Marks.lean hypotheses as stated | none |
| 2.10 first projection | X = Fl of the twin, L with L ⊓ O^Λ = Fl | field (9): val(dim hotPair/unit) ≈ vol(Fl, Fl) = 0, image ⊥ = hot(Fl) by field (10) | true; Project.lean `full` hypothesis as in (b) | none |
| 2.11 drawing (headline) | r = 0; p off the menu; Engine/Draw.lean | r = 0: Tint(P, 0, dyeHot y) forces view y = 0, so draw = 0; render = 0 off the menu | true; matches | none |
| 3.12(d), (g) | K, Y = K², i(x) = (x, 0), r = first coordinate; then a = 0, b = swap | 1 + 1 ≤ 2 + rank, equality case 3 = 2 + 1; without r∘b = a∘r: 3 > 2 + 0 | true; hypothesis needed; Tide.lean tide_cost same hypotheses | none |
| 3.12(e), (f) | ℤ with f = g = id, a = b = 2; X = 0, Y = K; Z = K, b = 0 | diagonal = ker(2y − 2z); 0 ≠ K × 0; 0 ≠ 0 × K; statement elaborates against the pinned Mathlib | true; both hypotheses needed | none |
| 3.14 sections as stages | x = bar/2; Deck/Sheet.lean, Deck/Spool.lean | dim = 2B·unit·res(bar/2) = B²·unit; val ≈ bar² = 2·bar·x | true; (a)–(c) match | none |
| 3.15 digit maps | b = a·p and b = a; Deck/Cut, Arc, Sign | mass unit·res(x·1) = dim Vy/B; mass unit·res(0) = 0 | true; every bullet of (a)–(c) found | none |
| 3.16 tides | ε = 1 in the route; Vessel/Tide.lean tide, Vessel/Inlet.lean floodArc | res(x + val ε) − res x = ε; dim Vy(y) − dim Vy(x) = B·unit·ε < dim Y − rank | true; match | none |
| 4.17, 4.18 hulls, carries | Vessel/Hull, Course, Carry; Mail/Prepaid | carry_mul: carry(A·A′) = carry(A)∘carry(A′) with modes a → b → c; nib_berth for OK M | match | none |
| 4.20 trays and pours | a = unwind(p, q, canon), p = ϖ and p ≠ ϖ; Vessel/Hoist, Basket | tray dim/unit = 3B/2·res μ_s both ways (dep = c(p)); 3B/2·m − B/2·m = B·m = dim hull | true; library `wharf` is the README's dep | none |
| 4.21 radar | cell (s.a, s.b); Vessel/Radar.lean | rank = B·unit·res μ_s = dim hull; κ = bar·s.t | true | none |
| 5.24(a) free hulls (headline) | e = 0; a = b; Vessel/Hold, Wake; Lens/Spark | rowPower(0) = id, range ⊤; (b) at a = b: B·res μ_s − 0; free by 3.12(a) at 4 and 8 beats | true; (a)–(d) match | none |
| 5.25, 5.26, 5.27(d), 5.28(c) clause tables | Install/Flight, Trays, Digits, Masks field order | HotPage 23 fields, TrayPage 14, DigitPage 13, AirPage 9 in the README's numbering; 4.20(d) gives (8), (12), (11), (14), (13) | tables match | none |
| 5.31(c) | PressureLawsAndTaggedPacketsPartIII §3.8 at #8415 | states that PrismAPI holds; a proposition, so instances are equal | true | none |

- Source locators checked: 9 in the manuscripts (OAI26TSF Theorem 15.1 p. 399, Section 15.1.5 p. 402, Example 16.7 p. 439, 16.1.5, Definition 16.8 and 16.1.6 p. 440, Theorem 16.10 p. 441, Definition 16.11 p. 442; OAI26BSD Theorem 3.34 p. 53); each printed page head matches.
- OAI26lib at commit 25d68c0: 37 files read (Basin: Boat, Fair, Hoist, Regatta; Engine: Dye, Stage, Marks, Project, Draw; Deck: Sheet, Spool, Cut, Arc, Sign; Vessel: Bisect, Fill, Tide, Inlet, Hull, Course, Carry, Hoist, Basket, Radar, Hold, Wake, WakeDigit; Lens: Rendezvous, Spark; Mail: Prepaid, Light; Install: Flight, Trays, Digits, Masks, Casting, Bind). All fifteen sampled sections were read against their files.
- Pinned declarations: 12 Mathlib names elaborated with `#check` in a probe (`Filter.Eventually.of_forall`, `.and`, `.mono`, `Filter.eventually_and`, `LinearMap.range_prod_le`, `range_prod_eq`, `finrank_range_add_finrank_ker`, `Submodule.finrank_add_le_finrank_add_finrank`, `Submodule.finrank_map_le`, `FiniteDimensional.of_injective`, `of_surjective`, `LinearMap.exact_iff`) and 4 Tau Ceti names found in TauCeti/LinearAlgebra; none states 3.12(f) or (g).
- Cross-roadmap citations: 96 groups (section, roadmap); every id resolves. Five roadmaps read at open heads (#9131, #9112, #9137, #9182, #8415), four at board designs; 16 supplier sections read in full.
- Automatic checks rerun: dependency check 0 problems, no UPWARD, CYCLE or `moved:` line; section check 0 findings; nothing outside the folder changed.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file declares nothing, so there is no signature to compare.
- Filed text: 31 sections compared, with the Scope, Statuses, Owned elsewhere and "Why it matters" paragraphs of board issue 41565; departures: none. Every status agrees section by section; the Fair⁰ forms are added beside the filed Fair forms (5.31(a) is the filed headline).
- Additions beyond the filed text: 1.2(d), 1.4(b), 2.5(c), 3.12(f), 3.12(g), 5.31(b), 5.31(c) and the Checks; all are in the table above and true.

Downstream use: Regatta (1.4(a), 5.31(a); the filed text of InterpolationAtRetainedPlacesPartV applies it), 8 clauses: boat → 1.1; Fair(z) → 1.2; printing → RestrictionSpacesOfStationsPartII §2.7 and 4.23; hoist → 1.3; Pages → RestrictionSpacesOfStationsPartII §3.16; Gauges → RestrictionSpacesOfStationsPartII §4.18; air and AirPage → RestrictionSpacesOfStationsPartII §5.19; PrismAPI → PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8. Every clause has a defining section; the conclusion is the form the consumer cites.
Downstream use: the fairness hypothesis (1.2; the filed texts of InterpolationAtRetainedPlaces and its Parts II–V name it as the hypothesis they discharge), 23 clauses: three pages → RestrictionSpacesOfStationsPartII §§3.8, 3.9, 5.19; hot, hotPair, master, germ, color → 1.1; lands, Fl, vol, pens, time(d), nib, prune, ghost, plain, Note → RestrictionSpacesOfStationsPartV §§1.2, 1.6, 2.7–2.9, 3.10, 3.16; red₂, v(x), fare, Pass, CheapB, MM → RestrictionSpacesOfStationsPartII §§1.2, 1.4, 3.13. The field numbers (1)–(20) are kept, as the consumers cite them.
Downstream use: hoisting (1.3; used with the headline), 3 clauses: printing and the seven kept operations → RestrictionSpacesOfStationsPartII §2.7; the pages → RestrictionSpacesOfStationsPartII §§3.8, 3.9, 5.19.

Overlap check: read RestrictionSpacesOfStationsPartV (#9182), RestrictionSpacesOfStationsPartIII (#9112), RestrictionSpacesOfStations (#9131), RestrictionSpacesOfStationsPartIV (#9137) and GlobalAndLocalRegisters (#9167) (the open list; the lists on main and by results are empty); nothing shared. RestrictionSpacesOfStationsPartV names this roadmap as owner of the fairness hypothesis, the hot operations and the headline; a search of main and the open heads for dyeHot, hotPair, Regatta and the fair boat finds them only here.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes, open head | subject matches (heading) | not read in full |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.4, 2.7 | yes, board design | subject matches (heading) | not read in full |
| 1.1 | RestrictionSpacesOfStationsPartV §§1.1, 1.2, 2.9 | yes, open head | subject matches (heading) | not read in full |
| 1.1 | HyperfiniteLengthCategories §4.9 | yes, board design | subject matches (heading) | not read in full |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§1.1, 1.2, 2.5, 2.6 | yes, board design | subject matches (heading) | not read in full |
| 1.2 | RestrictionSpacesOfStations §§1.6, 1.7, 2.8, 5.18 | yes, open head | subject matches (heading) | not read in full |
| 1.2 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7, 3.8, 3.9, 3.13, 5.19 | yes, board design | subject matches (heading) | not read in full |
| 1.2 | RestrictionSpacesOfStationsPartV §§1.1, 1.2, 1.5, 1.6, 2.7, 2.8, 2.9, 3.10, 3.16 | yes, open head | yes where read; subject matches elsewhere | read: 1.6, 2.7, 3.16 |
| 1.2 | HyperfiniteLengthCategories §3.6 | yes, board design | subject matches (heading) | not read in full |
| 1.2 | HyperfiniteLengthCategoriesPartII §§1.1, 2.6 | yes, board design | subject matches (heading) | not read in full |
| 1.2 | HyperfiniteLengthCategoriesPartIII §§2.5, 2.7 | yes, board design | yes where read; subject matches elsewhere | read: 2.7 |
| 1.3 | RestrictionSpacesOfStationsPartII §§2.7, 3.8, 3.9, 5.19 | yes, board design | subject matches (heading) | not read in full |
| 1.4 | RestrictionSpacesOfStationsPartII §§3.16, 4.18, 5.19 | yes, board design | subject matches (heading) | not read in full |
| 2.5 | RestrictionSpacesOfStationsPartV §§1.2, 2.7 | yes, open head | yes where read; subject matches elsewhere | read: 2.7 |
| 2.6 | RestrictionSpacesOfStationsPartV §§1.2, 1.6 | yes, open head | yes where read; subject matches elsewhere | read: 1.6 |
| 2.6 | HyperfiniteLengthCategories §4.9 | yes, board design | subject matches (heading) | not read in full |
| 2.6 | HyperfiniteLengthCategoriesPartII §§1.1, 2.6 | yes, board design | subject matches (heading) | not read in full |
| 2.6 | HyperfiniteLengthCategoriesPartIII §§2.6, 2.7, 3.9 | yes, board design | yes where read; subject matches elsewhere | read: 2.7, 3.9 |
| 2.7 | RestrictionSpacesOfStationsPartV §1.6 | yes, open head | yes (read) | text read |
| 2.7 | HyperfiniteLengthCategoriesPartII §§1.1, 2.6 | yes, board design | subject matches (heading) | not read in full |
| 2.7 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.9 | yes, board design | yes (read) | text read |
| 2.8 | RestrictionSpacesOfStations §2.8 | yes, open head | subject matches (heading) | not read in full |
| 2.8 | RestrictionSpacesOfStationsPartV §§1.5, 1.6, 2.7, 2.8 | yes, open head | yes where read; subject matches elsewhere | read: 1.6, 2.7 |
| 2.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | subject matches (heading) | not read in full |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes (read) | text read |
| 2.9 | RestrictionSpacesOfStationsPartV §§1.6, 2.7, 2.9 | yes, open head | yes where read; subject matches elsewhere | read: 1.6, 2.7 |
| 2.9 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.12, 3.14 | yes, board design | yes (read) | text read |
| 2.10 | RestrictionSpacesOfStationsPartV §§1.6, 2.7, 2.9 | yes, open head | yes where read; subject matches elsewhere | read: 1.6, 2.7 |
| 2.10 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | subject matches (heading) | not read in full |
| 2.10 | HyperfiniteLengthCategoriesPartIII §§1.2, 2.7, 3.12 | yes, board design | yes where read; subject matches elsewhere | read: 2.7, 3.12 |
| 2.11 | RestrictionSpacesOfStationsPartV §§2.7, 2.9 | yes, open head | yes where read; subject matches elsewhere | read: 2.7 |
| 2.11 | HyperfiniteLengthCategories §4.11 | yes, board design | subject matches (heading) | not read in full |
| 2.11 | HyperfiniteLengthCategoriesPartIII §§3.10, 3.12 | yes, board design | yes where read; subject matches elsewhere | read: 3.12 |
| 3.12 | RestrictionSpacesOfStations §§2.8, 2.9 | yes, open head | yes where read; subject matches elsewhere | read: 2.9 |
| 3.12 | RestrictionSpacesOfStationsPartV §§1.5, 1.6, 2.8, 2.9 | yes, open head | yes where read; subject matches elsewhere | read: 1.6 |
| 3.12 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | subject matches (heading) | not read in full |
| 3.12 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 3.12, 3.13 | yes, board design | yes where read; subject matches elsewhere | read: 3.9, 3.12, 3.13 |
| 3.13 | RestrictionSpacesOfStations §3.11 | yes, open head | subject matches (heading) | not read in full |
| 3.13 | RestrictionSpacesOfStationsPartV §§1.3, 1.4, 1.6, 2.9 | yes, open head | yes where read; subject matches elsewhere | read: 1.6 |
| 3.13 | HyperfiniteLengthCategories §3.7 | yes, board design | subject matches (heading) | not read in full |
| 3.13 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6 | yes, board design | subject matches (heading) | not read in full |
| 3.13 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.12 | yes, board design | yes (read) | text read |
| 3.14 | RestrictionSpacesOfStations §§2.8, 5.17, 5.18 | yes, open head | subject matches (heading) | not read in full |
| 3.14 | RestrictionSpacesOfStationsPartII §§1.2, 1.4 | yes, board design | subject matches (heading) | not read in full |
| 3.14 | RestrictionSpacesOfStationsPartV §§1.1, 1.5, 2.9 | yes, open head | subject matches (heading) | not read in full |
| 3.14 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | subject matches (heading) | not read in full |
| 3.15 | RestrictionSpacesOfStations §§2.8, 2.9, 3.11 | yes, open head | yes where read; subject matches elsewhere | read: 2.9 |
| 3.15 | RestrictionSpacesOfStationsPartII §§1.2, 1.4, 2.7 | yes, board design | subject matches (heading) | not read in full |
| 3.15 | RestrictionSpacesOfStationsPartIII §1.3 | yes, open head | yes (read) | text read |
| 3.15 | RestrictionSpacesOfStationsPartV §§1.5, 1.6, 2.8, 2.9 | yes, open head | yes where read; subject matches elsewhere | read: 1.6 |
| 3.16 | RestrictionSpacesOfStationsPartII §§1.1, 1.4, 2.7 | yes, board design | subject matches (heading) | not read in full |
| 3.16 | RestrictionSpacesOfStationsPartV §§1.5, 2.8, 2.9, 3.10 | yes, open head | subject matches (heading) | not read in full |
| 3.16 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6 | yes, board design | subject matches (heading) | not read in full |
| 3.16 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | yes (read) | text read |
| 4.17 | RestrictionSpacesOfStations §1.6 | yes, open head | subject matches (heading) | not read in full |
| 4.17 | RestrictionSpacesOfStationsPartII §§1.1, 1.6 | yes, board design | subject matches (heading) | not read in full |
| 4.17 | RestrictionSpacesOfStationsPartV §§2.8, 3.10, 3.13, 3.14, 1.5, 3.12 | yes, open head | yes where read; subject matches elsewhere | read: 3.13 |
| 4.18 | RestrictionSpacesOfStationsPartII §§1.2, 1.6, 2.7 | yes, board design | subject matches (heading) | not read in full |
| 4.18 | RestrictionSpacesOfStationsPartV §§2.8, 2.9, 3.10, 3.14, 3.16 | yes, open head | yes where read; subject matches elsewhere | read: 3.16 |
| 4.19 | RestrictionSpacesOfStations §5.18 | yes, open head | subject matches (heading) | not read in full |
| 4.19 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 2.7 | yes, board design | subject matches (heading) | not read in full |
| 4.19 | RestrictionSpacesOfStationsPartV §§3.10, 3.14 | yes, open head | subject matches (heading) | not read in full |
| 4.20 | RestrictionSpacesOfStations §§1.7, 2.8 | yes, open head | subject matches (heading) | not read in full |
| 4.20 | RestrictionSpacesOfStationsPartII §§1.2, 1.4, 1.6, 3.12 | yes, board design | subject matches (heading) | not read in full |
| 4.20 | RestrictionSpacesOfStationsPartV §§1.5, 2.8, 3.10, 3.12, 3.13, 3.14, 3.16 | yes, open head | yes where read; subject matches elsewhere | read: 3.13, 3.16 |
| 4.21 | RestrictionSpacesOfStations §§1.6, 3.11 | yes, open head | subject matches (heading) | not read in full |
| 4.21 | RestrictionSpacesOfStationsPartV §§1.5, 2.9, 3.10, 3.12, 3.16 | yes, open head | yes where read; subject matches elsewhere | read: 3.16 |
| 4.22 | RestrictionSpacesOfStationsPartII §§1.2, 2.7, 3.10 | yes, board design | subject matches (heading) | not read in full |
| 4.22 | RestrictionSpacesOfStationsPartIV §§2.7, 5.19 | yes, open head | yes where read; subject matches elsewhere | read: 5.19 |
| 4.22 | RestrictionSpacesOfStationsPartV §§2.8, 3.16, 4.17, 4.18, 4.19 | yes, open head | yes where read; subject matches elsewhere | read: 3.16 |
| 4.23 | RestrictionSpacesOfStationsPartII §2.7 | yes, board design | subject matches (heading) | not read in full |
| 4.23 | RestrictionSpacesOfStationsPartV §§3.13, 3.16 | yes, open head | yes (read) | text read |
| 5.24 | RestrictionSpacesOfStations §2.8 | yes, open head | subject matches (heading) | not read in full |
| 5.24 | RestrictionSpacesOfStationsPartII §§1.2, 1.6 | yes, board design | subject matches (heading) | not read in full |
| 5.24 | RestrictionSpacesOfStationsPartV §§1.5, 2.8, 3.12, 3.13, 3.14 | yes, open head | yes where read; subject matches elsewhere | read: 3.13 |
| 5.24 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | subject matches (heading) | not read in full |
| 5.25 | RestrictionSpacesOfStationsPartII §§3.10, 3.11 | yes, board design | subject matches (heading) | not read in full |
| 5.25 | RestrictionSpacesOfStationsPartV §§3.13, 3.16 | yes, open head | yes (read) | text read |
| 5.26 | RestrictionSpacesOfStations §5.18 | yes, open head | subject matches (heading) | not read in full |
| 5.26 | RestrictionSpacesOfStationsPartII §§1.1, 1.4, 3.8, 3.12 | yes, board design | subject matches (heading) | not read in full |
| 5.26 | RestrictionSpacesOfStationsPartIII §§1.3, 1.5 | yes, open head | yes (read) | text read |
| 5.26 | HyperfiniteLengthCategoriesPartIII §2.7 | yes, board design | yes (read) | text read |
| 5.27 | RestrictionSpacesOfStations §2.8 | yes, open head | subject matches (heading) | not read in full |
| 5.27 | RestrictionSpacesOfStationsPartII §§1.2, 3.14 | yes, board design | subject matches (heading) | not read in full |
| 5.27 | RestrictionSpacesOfStationsPartV §§1.5, 2.9, 3.10, 3.14, 3.15 | yes, open head | subject matches (heading) | not read in full |
| 5.28 | RestrictionSpacesOfStations §5.18 | yes, open head | subject matches (heading) | not read in full |
| 5.28 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.4, 3.12, 3.13, 5.19, 5.20 | yes, board design | subject matches (heading) | not read in full |
| 5.28 | RestrictionSpacesOfStationsPartV §§3.10, 3.14, 3.15, 3.16 | yes, open head | yes where read; subject matches elsewhere | read: 3.16 |
| 5.29 | RestrictionSpacesOfStationsPartII §§2.7, 3.15 | yes, board design | subject matches (heading) | not read in full |
| 5.29 | RestrictionSpacesOfStationsPartV §§1.5, 3.14, 4.17, 4.19 | yes, open head | subject matches (heading) | not read in full |
| 5.30 | RestrictionSpacesOfStationsPartII §§1.6, 4.17, 4.18 | yes, board design | subject matches (heading) | not read in full |
| 5.30 | RestrictionSpacesOfStationsPartV §§3.10, 3.16, 4.20 | yes, open head | yes where read; subject matches elsewhere | read: 3.16 |
| 5.30 | HyperfiniteLengthCategories §§2.4, 3.6 | yes, board design | subject matches (heading) | not read in full |
| 5.30 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13 | yes, board design | yes (read) | text read |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 | yes, open head | yes (read) | text read |
| 5.31 | RestrictionSpacesOfStationsPartII §§3.16, 4.18, 5.19 | yes, board design | subject matches (heading) | not read in full |

Source independence: 3 sources compared mechanically (every run of 7 words of the README against OAI26TSF, OAI26BSD and 198 library files) and 37 library files by reading; none shared beyond the two manuscript titles and lists of the library's field and declaration names in locators; largest share OAI26lib, 31 of 31 locator lines; contents compared with OAI26lib's folders (Basin; Engine, Deck, Vessel, Lens, Mail, Compass, Install): independent, the five layers cutting across the folders.
Research link: Regatta is the step that the machine-written manuscripts OAI26TSF (2026; Theorem 15.1, interpolation at all retained places) and OAI26BSD (2026), and their Lean library, take toward the finiteness of Ш and the rank identity. This rests on the README (Summary, Downstream consumers) and on OAI26TSF pp. 399 and 439–442, which I read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics, importance and fit: Regatta, boats, Fair and the sampled sections are declarations of openai/math lean/OAI at 25d68c0 (28 files read). Field: mathematics (length categories, lattices over number fields). Authors: OpenAI, no match with the pull request's author.

## Not verifiable

- Four suppliers (RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and its Parts II and III) were read at their board designs, no content README existing; their ids may change before they land. For RestrictionSpacesOfStationsPartII I checked headings only.
- None of the four headlines can be probed in Lean: their carriers (boats, length categories, lands, plates) are in no pinned library.
- The claim that no route uses the plus page was checked on the library files I could read; the module Rectangle/Standard.lean that they import was not available to me.
- Sections outside the sample (2.8, 2.9, 3.13, 4.19, 4.22, 4.23, 5.28–5.30) were compared with the filed text and their routes read, but their library files, beyond those listed above, were not reopened this round.

## Source issues

- none

## For the human reviewers

- Four suppliers (RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and its Parts II, III) have no pull request. Merging before them leaves their citations unchecked against any landed text; the merge order places them first.
- All three sources are machine-written and unrefereed (OpenAI collection); scope rests on the maintainers' decision 1, and "proved" means a closed term in that library, which nobody built here.
