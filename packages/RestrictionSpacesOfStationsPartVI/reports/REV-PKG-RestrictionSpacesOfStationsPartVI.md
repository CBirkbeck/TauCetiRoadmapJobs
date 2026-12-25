<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45782#issuecomment-8079322500 -->
Review (claude) of a80bb47

Verdict: accepted

**Source independence:** 37 passages compared with 3 sources (29 library files' declarations against the statements of the 15 sampled sections and of 1.1 and 1.3; 8 manuscript locators against the comparison sentences), none shared: the README is prose and the library is Lean code, and no comparison sentence shares more than three consecutive words with the manuscript (a definition's title aside); largest share OAI26lib, on all 31 Locators lines (the two manuscripts on 7 lines); contents compared with the folders of OAI26lib (Basin; Rectangle/Engine, Deck, Vessel, Lens, Mail, Compass, Install): independent, Layers 2–5 each drawing on three to five folders in the order the Needs lines force.

**Research link:** the headline is the statement Regatta of the formal library of OpenAI (2026), which its theorem on interpolation at retained places (counterpart: OAI26TSF Theorem 15.1) applies in the assemblies behind the two 2026 OpenAI preprints, on rank and order of vanishing over ℚ and on finiteness of Tate–Shafarevich groups; from the README's Summary and the files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics test fails (two unrefereed OpenAI preprints and their library) and is met for what openai/math carries, verified in Basin/Regatta.lean, Basin/Fair.lean and Rectangle/Install/Bind.lean. Field: number theory. No cited author matches the author of the change. Fit: far above the pinned libraries, on eight roadmaps not on main.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis and no departure from the filed text. The fifteen sampled sections agree, hypothesis by hypothesis, with the declarations of the collection's formal library at the files the README names, all 272 declaration names of the Locators lines are in those files, `Suggested.lean` elaborates with `sorry` as its only warning, and neither of its two statements is padding. There are two small corrections and two format notes, none blocking.

## C01 — The module docstring of `Suggested.lean` calls its two statements headline theorems; they are the module forms of two auxiliary facts, and none of the four headlines is stated

A reader of the Lean file who takes its first paragraph at its word ("It states … the headline theorems of the roadmap that are statable there") expects one of the README's four headlines (Regatta, drawing, dimension is volume, free hulls). The file states `range_prod_eq_ker_coprod_neg` and `finrank_add_finrank_le_of_retract`, which are 3.12(f) and 3.12(g): the two linear facts behind the tide argument and clause (5) of the lens page, rewritten for modules. The next paragraph of the docstring says so correctly, and lists all four headlines as not statable, so the file is honest; only the opening sentence is off. Both statements are true (recomputed below), neither closes with one tactic (eleven tried), and neither is in the pinned Mathlib or Tau Ceti.

The smallest change is the sentence: "None of the roadmap's headline theorems is statable at the pins; this file states the two facts of linear algebra of README 3.12 in their module forms." If the file is meant to hold headlines only, the alternative is to delete the two declarations (the README keeps 3.12(f) and (g) as targets, with their Checks); that is the author's choice.

## C02 — The second Check of 3.13 computes at a = 1, l = 2, r = 4 directly after a Check that sets p = 2, where no splitting with those numbers exists

In the Checks of 3.13, "The band must not wrap" takes p = 2, a = 1, b = 4 and shows that the hypothesis b ≤ a·p excludes it. The next Check, "Additivity of the ranks", evaluates 3.13(a) "at a = 1, l = 2, r = 4" without naming p. Read with the p = 2 of the line above, r = 4 ≤ b ≤ a·p = 2 is impossible, so the instance is the one just excluded. With p ≥ 5 (and 4 ≤ b ≤ p) it is a valid instance and the arithmetic, log 4 − log 2 = log 2, is right. Add "for p ≥ 5" to the instance.

## N01 — `Filter` and `Filter.Eventually` are defined in Order/Filter/Defs.lean, not in Order/Filter/Basic.lean

Under "From Mathlib" six names are placed in Order/Filter/Basic.lean. The four theorems (`Filter.Eventually.of_forall`, `.and`, `.mono`, `Filter.eventually_and`) are there at the pin; the structure `Filter` and the definition `Filter.Eventually` are in Mathlib/Order/Filter/Defs.lean.

## N02 — The eight family suppliers are written without the section sign on the Needs lines

The Conventions bullet explains the form (one id per item, the name repeated), and with it every id stands after its own roadmap's name, so no list after a single opener occurs. Once those roadmaps have READMEs in the content repository the signed form of the house style (`RestrictionSpacesOfStationsPartV §1.6`) would read the same to the tools; the dependency check gives 0 problems for both forms today.

## Verified sound

Source independence: 37 passages compared with 3 sources (29 library files' declarations against the statements of the 15 sampled sections and of 1.1 and 1.3; 8 manuscript locators against the comparison sentences), none shared: the README is prose and the library is Lean code, and no comparison sentence shares more than three consecutive words with the manuscript (a definition's title aside); largest share OAI26lib, on all 31 Locators lines (the two manuscripts on 7 lines); contents compared with the folders of OAI26lib (Basin; Rectangle/Engine, Deck, Vessel, Lens, Mail, Compass, Install): independent, Layers 2–5 each drawing on three to five folders in the order the Needs lines force.

Research link: the headline is the statement Regatta of the formal library of OpenAI (2026), which its theorem on interpolation at retained places (counterpart: OAI26TSF Theorem 15.1) applies in the assemblies behind the two 2026 OpenAI preprints, on rank and order of vanishing over ℚ and on finiteness of Tate–Shafarevich groups; from the README's Summary and the files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics test fails (two unrefereed OpenAI preprints and their library) and is met for what openai/math carries, verified in Basin/Regatta.lean, Basin/Fair.lean and Rectangle/Install/Bind.lean. Field: number theory. No cited author matches the author of the change. Fit: far above the pinned libraries, on eight roadmaps not on main.

**Automatic checks.** Dependency check: `depcheck: 138 roadmaps, 685 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line). Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3)`, then `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line). Elaboration of `packages/RestrictionSpacesOfStationsPartVI/Suggested.lean` with `lake env lean`: two warnings, both "declaration uses `sorry`" (lines 37 and 51); no `set_option`, no `lemma`, no sorry'd data, imports `Mathlib.LinearAlgebra.Prod` and `Mathlib.LinearAlgebra.FiniteDimensional.Defs` only.

**Sample against the sources (15 sections; OAI26lib at commit 25d68c0, each file opened).**
- 1.2: Basin/Fair.lean. The class extends SectionPage, ColdPage, PlusPage; its twenty fields in order are the README's (1)–(20): `sharp_eq`, `space`, `unit_pos`, `dim_strip` (Strip x), `under`, `hot_le`, `hotPair_le`, then under Has p: `dim_hot` and `dim_hotPair` (sea ≤ X, volume of X ⊓ earth), `hot_sea`, `hot_earth`, `color_iff`, `pair_color_iff` (both pins in master), `color_add`, `hot_roll` (Plays d t), `clears` (j ≤ countMaster p, x ≤ₐ fare p j), `color_track`, `color_prune` (some j in the same zone), `monochrome` (Live s ∨ Extra s, the inclusion only), `duplex` (the pull by stroke e of stroke 8 ◃ plain s). `color_zero`, `color_sub` (field (14) at (x − y, y), as the route says), `hot_mono`, `hot_inf`, `gap_hot` (sea ≤ X ≤ Y ≤ X ⊔ earth) are (a)–(c).
- 1.4 and 5.31: Basin/Regatta.lean `Regatta` (for every boat, Fair z gives a printing h with Pages, Gauges and an air with AirPage for z.hoist h); Install/Bind.lean `fitted` (nine pages, the first two by `hoist_sections`, `hoist_cold`) and `regatta` (witness `z.stencil`, `z.fitted`, `z.gauges`, `z.air`, `z.wind`); Spindle/Prism.lean `prismAPI : PrismAPI`; PressureLawsAndTaggedPacketsPartIII §3.8 at its open head states "PrismAPI holds".
- 2.5: Engine/Dye.lean: `Dye`, `dyeHot`, `Rod.paint`, `Hue`, `Tint` and every law of (a) and (b); `comp_paint` reads (t.comp r).paint a = t.paint (r.paint a), the README's right-to-left order; `dyeHot_tint` takes both pins in master and sea ≤ L.
- 2.6: Engine/Stage.lean: the six fields of `Fits` (Has p, sea ≤ K, K ≤ L, L ≤ K ⊔ earth, num ≤ hot L, num ⊓ hot K = den), `Model` adds num ⊔ hot K = hot L; `theater_model`, `Fits.master`, `hue`, `tint`, `amount`, `model` (vol K L ≤ₐ val(dim/unit)), `Model.size`, `lift`.
- 3.12: Vessel/Bisect.lean `bisect` (0 < B, rhythm(i + i) plays B, rhythm i plays B/2, stroke(i + i) ◃ L = K, dim = B·a), `free_four`, `free_eight`; Vessel/Fill.lean `Model.nilpotent`, `flood` (0 < h, K ≤ M ⊔ gust d ◃ N, M ⊔ L = N, paints 1 modulo that land); Vessel/Tide.lean `tide_cost` (Z.dim − rank(f∘a) ≤ Y.dim − X.dim); Lens/Rendezvous.lean `paired_range`.
- 3.15: Deck/Sign.lean `sign_iy₂`, `sign_iy`; Deck/Cut.lean `exposeDigit`, `snip`, `sign_exposeDigit`, `snip_iy` (widths, x ≲ y), `snip_comp`, `snip_shift_zero`; Deck/Arc.lean `lunar_rainbow` (density bar·(x/log p), from a to a·p), `lunar_free` (0 < a ≤ b ≤ a·p, mass unit·res(x·(log(b/a)/log p))), `lunar_shift` (k ∈ ℤˢ), `snip_lunar`, `lunar_iy`, `lunar_shift_iy` (x + fare p e =ₐ y).
- 3.16: Vessel/Tide.lean `tide` (Width x; the hypothesis over widths y with res x < res y); Vessel/Inlet.lean `floodArc`, whose seven hypotheses are those of (b).
- 4.19: Vessel/Port.lean `launch₂`, `launch` (renders under Live s ∧ Strip x, over the lands the README lists), `plot_launch₂`, `plot_launch`, `clip_launch₂`, `clip_launch`, `launch_iy₂`, `launch_iy`; Vessel/Wide.lean `launch_arc`, `launch_full` (Width x, s.t·log p ≲ x), `launch₂_full` (Wide x); Mail/Light.lean `launch₂_kernel`.
- 4.20: Vessel/Hoist.lean (the three fields of `Hoist`, `stirs` for light modes, `hoist_size`); Vessel/Basket.lean `roll_basket (a)`, `marks_basket`, `basket_dim` (valid a), `basket_unwind`, `plot_drain_any (a)`, `drain_surj (a)`, `drain_ker (a)`; Vessel/Lift.lean `drain_change`, `drain_ver`, `drain_res`, `drain_more` (Seat q′, q ≤ q′), `drain_launch` (Strip x, at canon); Mail/Double.lean `carry_drain`. The sentence the package added under (d) holds: in Install/Trays.lean the fields 8, 11, 12, 13, 14 of the tray page are `drain_change`, `drain_res`, `drain_ver`, `drain_launch`, `drain_more`, and the seventh field of AirPage (`pour_fly`) is the sixth pair; the clause numbers are those of RestrictionSpacesOfStationsPartII §3.12 and §5.19.
- 4.21: Vessel/Radar.lean `rotor_rainbow` (density bar·s.t, from s.a to s.b), `radar_on`, `radar_rank` (B·(unit·res muOn) on a cell), `clipHull_radar`, `radar_carry`.
- 4.23: Install/Casting.lean: the twenty fields of `stencil` are the twenty rows of the table (cost = unit·wharf); `press`; `flies_iff`.
- 5.27: Vessel/WakeDigit.lean `marks_levelArc` (Strip x, Digits p j y, Plays d t), `marks_levelSlot`, `level_le`, `level_eq` (y + h·s.b ≲ s.t·log p), `level_slot`; Install/Digits.lean `digits`.
- 5.28: Mail/Spill.lean `spill_graph`, `spill_graph₂`; Mail/Light.lean `aux` (Extra s, Has p, x = s.t·log p, 0 ≤ y ≤ x, 0 ≤ h ≤ bar, res(y + h·s.b) < res x; no liveness); Install/Masks.lean `masks`, `air`, `wind`, `edges`; the nine clauses of AirPage in EllipticRank/Rebase/Raw.lean in the README's numbering.
- 5.29: Install/Polish.lean `lenses`: twelve fields in the order of the README's table; Lens/Rendezvous.lean `sights_launch`, `fullJoint` ((s.t + t.t)·log p ≲ x), `sights_fill` (by `paired_range`).
- Manuscripts: OAI26TSF Theorem 15.1 (p. 399, line 19906), Section 15.1.5 (p. 402, line 20056), Example 16.7 (p. 439, line 21928), 16.1.5 with Definition 16.8 (p. 440, lines 21940–21941), 16.1.6 (p. 440, line 21977), Theorem 16.10 (p. 441, line 22020), Definition 16.11 (p. 442, line 22058); OAI26BSD Theorem 3.34 (p. 53, line 2555). Printed page numbers read from the running heads (OAI26TSF lines 19895, 20055, 21890, 21939, 21988, 22037; OAI26BSD line 2554).
- All locators: the 272 declaration names of the 31 Locators lines are each present in the file named for them (58 files; the eleven names of 4.22 among its five Lens files). The author flagged no locator as unverified.

**The hypothesis Fair⁰.** The three field names of PlusPage (`plus_ev_self`, `plus_ev_one`, `plus_res`, EllipticRank/Rebase/Raw.lean) and the class name occur in none of the 58 cited files except in the declaration of Fair, in `hoist_plus` (Basin/Hoist.lean) and in the instance of CastOff.lean; `fitted` and `regatta` use `hoist_sections` and `hoist_cold` only; `aux` (5.28(b)) uses the field `monochrome` at a plus slot and no clause of the plus page. So the Fair⁰ forms (1.2(d), 1.4(b), 5.31(b)) are supported as the README says, and the filed text itself says the plus page is carried and not used.

**Adversarial table.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.12(f), `range_prod_eq_ker_coprod_neg` | ℤ, f = g = id, a = b = 2; X = 0, Y = K, Z = V = 0; X = Y = V = 0, Z = K, b = 0; general proof | diagonal = ker(2y − 2z); range 0 against ker K × 0 (f not onto); range 0 against 0 × K (ker b ⊄ g(ker f)); ⊆ from a f = b g, ⊇ by y = f x, z − g x = g x′, f x′ = 0 | true; both hypotheses needed | none |
| 3.12(g), `finrank_add_finrank_le_of_retract` | X = K, Y = Z = K², i = inl, r = fst, a = b = g = id; same with a = 0, b = swap; zero spaces | 1 + 2 ≤ 2 + 1 (equality); 3 > 2 + 0 with r∘b ≠ a∘r; 0 ≤ 0; Z = g(ker r) + range(f a), dim ker r = dim Y − dim X | true; r∘b = a∘r needed; only Y need be finite-dimensional | none |
| 3.12(a) bisection | (ℤ/p²)^m, ρ_t = p^t, B′ = 2 | dim X = 2m, roll image at time 1 has length m = (2 − 1)·m; criterion of RestrictionSpacesOfStations §2.9(d) at s = 1 ∈ (0, 2) | consistent | none |
| 3.12(b), (c) | route recomputed | U^(8)·N ≤ U^(8)·M ⊔ U^(8)·O^Λ ≤ M ⊔ Fl = M; Nakayama of §2.9(c) with ρ_(2B)(⊤) = ⊥ ≤ range f, h > 0, ⊤ ≤ ρ_h(⊤) ⊔ range f | consistent | none |
| 1.2 fields against (a)–(c) | X = Y in (c); zero colouring; germ ⊥ | val(0/unit) = 0 ≈ vol(X, X) = 0; all colours 0 forces master = hot(Fl) = ⊥ and vol(Fl, O^Λ) ≈ 0; germ ⊥ makes every "eventually" true, with the same consequence | Checks true and discriminating | none |
| 1.2 "eventually" (and 2.5(c)) | n ↦ 2 (n even), 3 (n odd), lands 2ℤ, 3ℤ, cofinite filter | frequently in each, never in 6ℤ; eventually in neither | the meet law holds with "eventually" and fails with "frequently" | none |
| 1.4 / 5.31 Regatta, Regatta⁰ | the printing h of z itself in 1.3; Fair ⇒ Fair⁰ | stitch(z, h) = h, hoist(z, h) = z; 27 = 7 + 20 operations; (b) ⇒ (a) because Fair gives Fair⁰; no plus-page clause in the routes (above) | consistent | none |
| 2.5 pens | r(x, y) = (y, 0), t(x, y) = (x, 0), v = (0, 1); r = 0 | r(t v) = 0, t(r v) = (1, 0); 0^*(L) is everything and Hue(0, L) holds | order right to left, as the library's `comp_paint` | none |
| 2.6 fits and models (dimension is volume) | k³, hot K = ⟨e₁⟩, hot L = ⟨e₁, e₂⟩; stages (⟨e₂⟩, 0), (⟨e₁ + e₂⟩, 0), theater, (⟨e₁⟩, ⟨e₁⟩) | dims 1, 1, 1 = 2 − 1 (models); the last has num ⊔ hot K = ⟨e₁⟩ and dim 0 < 1 (fit, not model); variant den = hot K rejects (⟨e₂⟩, 0) | Checks true | none |
| 2.7(c) leakage | S = ⊤, V = ⊥; S = ⊥, V = ⊤; V marking M ≥ L | leak = dim X ≈ vol(K, L); 0 = vol(L, K); V = ⊤, leak 0 = vol(M, N) | direction fixed | none |
| 2.11 drawing | r = 0; sign of scr; totality | draw = 0 since y ∈ num Y ⊓ hot P = den Y; (r∘left − right)^*(P) = (right − r∘left)^*(P); zip(v, b) with r v = a + b lies in scr ⊓ left^*(L) ⊓ O | consistent; uniqueness is 2.9(a) for Y fitting | none |
| 3.13 | p = 2, a = 1, b = 4; a = 1, l = 2, r = 4 | total mass ≤ (1 + err)·log 2 < 2·log 2 (RestrictionSpacesOfStationsPartV §1.3(a)); log 4 − log 2 = log 2, valid only for p ≥ 5 | first Check true; second needs its p | C02 |
| 3.15(c) arcs | b = a·p; b = a | mass unit·res x and B·unit·res x = dim Vy(x, p); mass 0 | agrees with 3.13(b) | none |
| 3.16(a) | dim Y − rank = 3·B·unit/2, ε = 1 | B·unit < 3·B·unit/2; res(x + val ε) − res x = ε | contradiction as in the route | none |
| 4.19 | s not live | Φ fails, both launches are 0 | (a)–(c) stated for live s | none |
| 4.20(b), (c) | a = unwind(p, q, canon), p = ϖ and p ≠ ϖ | dep = 0 − res(fare(ϖ, −q)·ν_s) = c(p), resp. 0 = c(p); dim basket = 3B/2·m = (2B − B/2)·m; kernel (2B − 3B/2)·m; difference B·m | agrees with 5.24(a) | none |
| 4.21(a) | cell (s.a, s.b) | muOn = s.t·log(s.b/s.a) = μ_s (RestrictionSpacesOfStations §1.6(c)); rank B·unit·res μ_s = dim hull | slice over the band is the identity | none |
| 4.22(a) | k = 1, p = 2, s.a = 1, s.b = 2, s.t = t.t = 1 | ν_t = (1/2)(1 − 1/2) = 1/4 with ν = t(1/a − 1/b); dim glass = unit·res((log 2)/4) | Check true | none |
| 4.23 | field count | 20 rows = 20 fields of the library's stencil; 7 kept operations | consistent | none |
| 5.24(a), (b), (d) (free hulls) | a = b; e = 0 | B·res μ_s − 0; fare(p, 0) = 0 gives range ⊤ and rowPower = id; val(B·res μ_s) ≈ bar·μ_s | consistent with 4.17 and 2.6(c) | none |
| 5.26 kernel | wide x | 2B·unit·(res x − res μ_s) on both sides | equal dimensions, as `kern` | none |
| 5.27, 5.28(b) | res h ≤ 0; plus slot not live | both levels ⊤; `aux` assumes Extra s only | consistent | none |
| 5.30(a) | e = 0 | trim = 1, trueGlass = clipHull(s, s, p, sep) = id | consistent | none |

**Library declarations opened at the pin.** Mathlib: `Filter.Eventually.and`, `Filter.Eventually.of_forall`, `Filter.Eventually.mono`, `Filter.eventually_and` (Mathlib/Order/Filter/Basic.lean); `LinearMap.range_prod_le`, `LinearMap.range_prod_eq` (the latter under ker f ⊔ ker g = ⊤; Mathlib/LinearAlgebra/Prod.lean); `LinearMap.finrank_range_add_finrank_ker`, `Submodule.finrank_add_le_finrank_add_finrank` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean); `Submodule.finrank_map_le` (Mathlib/LinearAlgebra/Dimension/Constructions.lean); `FiniteDimensional.of_injective`, `FiniteDimensional.of_surjective`, `LinearMap.prod`, `LinearMap.coprod`, `Module.finrank`, `AddSubgroup`: all fifteen elaborate under `#check`. Tau Ceti: `LinearMap.map_prodComm_ker_coprod_neg` (TauCeti/LinearAlgebra/Prod/FiberProduct.lean), as the README describes it. Duplication by object: no declaration of the pinned Mathlib or Tau Ceti concludes range (f.prod g) = ker (a.coprod (−b)); TauCeti/LinearAlgebra/Exact.lean and TauCeti/RingTheory/Flat/TwoTermComplex.lean take such an exactness as a hypothesis. The pinned Tau Ceti has no length categories, boats or Regatta.

**Padding probe.** Each of the two sorried theorems tried with `simp`, `rfl`, `aesop`, `exact?`, `simp_all`, `infer_instance`, `grind`, `omega`, `linarith`, `ext; simp` and `exact LinearMap.range_prod_eq _`: none closes either. The elaborated types equal the README's 3.12(f) (a ring R) and 3.12(g) (a division ring, Y finite-dimensional); no binder is lost.

**Headline theorems.** Regatta (1.4, 5.31), drawing (2.11(a) with the uniqueness of 2.9(a)), dimension is volume (2.6(b), (c)), free hulls (5.24(a)). None is statable at the pins: boats, plates, lands, internal types, scales and length categories are carriers of roadmaps that are not in the pinned libraries, and the module docstring names all four with what each lacks. Backticked names of this roadmap in the README: the two declarations of `Suggested.lean`, both declared.

Downstream use: Regatta as InterpolationAtRetainedPlacesPartV applies it, 9 clauses: boat → 1.1; Fair(z) → 1.2; printing of the sheets → RestrictionSpacesOfStationsPartII §2.7 and 4.23; hoisted plates → 1.3; Pages → RestrictionSpacesOfStationsPartII §3.16, proved in 5.25–5.29; Gauges → RestrictionSpacesOfStationsPartII §4.18, proved in 5.30; air → RestrictionSpacesOfStationsPartII §5.19; AirPage → 5.28(c); PrismAPI → PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8. Not writable in Lean at the pins (no carrier), as the docstring says.
Downstream use: drawing (2.11(a)), 6 clauses: stages X, Y → 2.6; X fits [K, L] → 2.6; Y models [P, Q] → 2.6; pen r sending K into P and L into Q → RestrictionSpacesOfStationsPartV §2.7; paints r modulo P → 2.9; uniqueness → 2.9(a).

**Duplication and ownership.** An automatic resolution of the citations lists eight as found nowhere; all eight are the family's suppliers, which are packages and designs on the board (below), not roadmaps of the content repository. No open pull request changes this roadmap, none drops an id it cites, and it drops none. The five closest open roadmaps use the words theater, stencil, radar, hue, tray and carry for other objects (a script's theater with a house; a stencil fitting a desk; the radar at the prime 2; hues as lines on which elements are alike), and none mentions fair boats or Regatta; the README's "Words with other meanings" says so for each.

Overlap check: read SimultaneousArithmeticRealizationPartIII, ActivationOfProjectedProductsPartV, ActivationOfProjectedProductsPartIV, PressureLawsAndTaggedPacketsPartX, SimultaneousArithmeticRealizationPartII (the lists on main and by results are empty); nothing shared.

**Supplier citations.** All 254 citations of the 31 Needs lines resolve to 70 distinct sections. "board design": the section is in the supplier's accepted design on the board under that id and title. "filed text": RestrictionSpacesOfStationsPartV has no accepted design; its filed text on the board has the section as §n of the layer that gives the id. "open head": the roadmap's open pull request. In the note column, c means I read the clause used against the use (for instance RestrictionSpacesOfStations §2.9(c), (d) for 3.12; §1.6(c) for 4.21; RestrictionSpacesOfStationsPartV §1.6(a), (b), (e) and §2.7(b), (c) for 1.2, 2.7, 2.8 and 2.10; RestrictionSpacesOfStationsPartII §3.12 clauses (1)–(14) and §5.19 clauses (1)–(9)); t means the section's title and the terms the README's supplier contract attributes to it were found in its text.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations 1.7 | board design | yes | t |
| 1.1 | RestrictionSpacesOfStationsPartII 1.4 | board design | yes | t |
| 1.1 | RestrictionSpacesOfStationsPartII 2.7 | board design | yes | c |
| 1.1 | RestrictionSpacesOfStationsPartV 1.1 | filed text | yes | t |
| 1.1 | RestrictionSpacesOfStationsPartV 1.2 | filed text | yes | t |
| 1.1 | RestrictionSpacesOfStationsPartV 2.9 | filed text | yes | t |
| 1.1 | HyperfiniteLengthCategories 4.9 | board design | yes | t |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.1 | board design | yes | t |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | yes | t |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.5 | board design | yes | t |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | t |
| 1.2 | RestrictionSpacesOfStations 1.6 | board design | yes | c |
| 1.2 | RestrictionSpacesOfStations 1.7 | board design | yes | t |
| 1.2 | RestrictionSpacesOfStations 2.8 | board design | yes | c |
| 1.2 | RestrictionSpacesOfStations 5.18 | board design | yes | c |
| 1.2 | RestrictionSpacesOfStationsPartII 1.1 | board design | yes | t |
| 1.2 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | t |
| 1.2 | RestrictionSpacesOfStationsPartII 1.4 | board design | yes | t |
| 1.2 | RestrictionSpacesOfStationsPartII 2.7 | board design | yes | c |
| 1.2 | RestrictionSpacesOfStationsPartII 3.8 | board design | yes | t |
| 1.2 | RestrictionSpacesOfStationsPartII 3.9 | board design | yes | t |
| 1.2 | RestrictionSpacesOfStationsPartII 3.13 | board design | yes | t |
| 1.2 | RestrictionSpacesOfStationsPartII 5.19 | board design | yes | c |
| 1.2 | RestrictionSpacesOfStationsPartV 1.1 | filed text | yes | t |
| 1.2 | RestrictionSpacesOfStationsPartV 1.2 | filed text | yes | t |
| 1.2 | RestrictionSpacesOfStationsPartV 1.5 | filed text | yes | t |
| 1.2 | RestrictionSpacesOfStationsPartV 1.6 | filed text | yes | c |
| 1.2 | RestrictionSpacesOfStationsPartV 2.7 | filed text | yes | c |
| 1.2 | RestrictionSpacesOfStationsPartV 2.8 | filed text | yes | t |
| 1.2 | RestrictionSpacesOfStationsPartV 2.9 | filed text | yes | t |
| 1.2 | RestrictionSpacesOfStationsPartV 3.10 | filed text | yes | t |
| 1.2 | RestrictionSpacesOfStationsPartV 3.16 | filed text | yes | t |
| 1.2 | HyperfiniteLengthCategories 3.6 | board design | yes | t |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | c |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | t |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.5 | board design | yes | t |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.7 | board design | yes | t |
| 1.3 | RestrictionSpacesOfStationsPartII 2.7 | board design | yes | c |
| 1.3 | RestrictionSpacesOfStationsPartII 3.8 | board design | yes | t |
| 1.3 | RestrictionSpacesOfStationsPartII 3.9 | board design | yes | t |
| 1.3 | RestrictionSpacesOfStationsPartII 5.19 | board design | yes | c |
| 1.4 | RestrictionSpacesOfStationsPartII 3.16 | board design | yes | t |
| 1.4 | RestrictionSpacesOfStationsPartII 4.18 | board design | yes | t |
| 1.4 | RestrictionSpacesOfStationsPartII 5.19 | board design | yes | c |
| 2.5 | RestrictionSpacesOfStationsPartV 1.2 | filed text | yes | t |
| 2.5 | RestrictionSpacesOfStationsPartV 2.7 | filed text | yes | c |
| 2.6 | RestrictionSpacesOfStationsPartV 1.2 | filed text | yes | t |
| 2.6 | RestrictionSpacesOfStationsPartV 1.6 | filed text | yes | c |
| 2.6 | HyperfiniteLengthCategories 4.9 | board design | yes | t |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | c |
| 2.6 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | t |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | t |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | board design | yes | t |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | t |
| 2.7 | RestrictionSpacesOfStationsPartV 1.6 | filed text | yes | c |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | c |
| 2.7 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | t |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | board design | yes | t |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.8 | board design | yes | t |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | t |
| 2.8 | RestrictionSpacesOfStations 2.8 | board design | yes | c |
| 2.8 | RestrictionSpacesOfStationsPartV 1.5 | filed text | yes | t |
| 2.8 | RestrictionSpacesOfStationsPartV 1.6 | filed text | yes | c |
| 2.8 | RestrictionSpacesOfStationsPartV 2.7 | filed text | yes | c |
| 2.8 | RestrictionSpacesOfStationsPartV 2.8 | filed text | yes | t |
| 2.8 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | t |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | t |
| 2.9 | RestrictionSpacesOfStationsPartV 1.6 | filed text | yes | c |
| 2.9 | RestrictionSpacesOfStationsPartV 2.7 | filed text | yes | c |
| 2.9 | RestrictionSpacesOfStationsPartV 2.9 | filed text | yes | t |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | t |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | c |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | t |
| 2.10 | RestrictionSpacesOfStationsPartV 1.6 | filed text | yes | c |
| 2.10 | RestrictionSpacesOfStationsPartV 2.7 | filed text | yes | c |
| 2.10 | RestrictionSpacesOfStationsPartV 2.9 | filed text | yes | t |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | t |
| 2.10 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | yes | t |
| 2.10 | HyperfiniteLengthCategoriesPartIII 2.7 | board design | yes | t |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | c |
| 2.11 | RestrictionSpacesOfStationsPartV 2.7 | filed text | yes | c |
| 2.11 | RestrictionSpacesOfStationsPartV 2.9 | filed text | yes | t |
| 2.11 | HyperfiniteLengthCategories 4.11 | board design | yes | t |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.10 | board design | yes | t |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | c |
| 3.12 | RestrictionSpacesOfStations 2.8 | board design | yes | c |
| 3.12 | RestrictionSpacesOfStations 2.9 | board design | yes | c |
| 3.12 | RestrictionSpacesOfStationsPartV 1.5 | filed text | yes | t |
| 3.12 | RestrictionSpacesOfStationsPartV 1.6 | filed text | yes | c |
| 3.12 | RestrictionSpacesOfStationsPartV 2.8 | filed text | yes | t |
| 3.12 | RestrictionSpacesOfStationsPartV 2.9 | filed text | yes | t |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | t |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | t |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | t |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | c |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes | t |
| 3.13 | RestrictionSpacesOfStations 3.11 | board design | yes | c |
| 3.13 | RestrictionSpacesOfStationsPartV 1.3 | filed text | yes | c |
| 3.13 | RestrictionSpacesOfStationsPartV 1.4 | filed text | yes | c |
| 3.13 | RestrictionSpacesOfStationsPartV 1.6 | filed text | yes | c |
| 3.13 | RestrictionSpacesOfStationsPartV 2.9 | filed text | yes | t |
| 3.13 | HyperfiniteLengthCategories 3.7 | board design | yes | c |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | t |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | t |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | t |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | c |
| 3.14 | RestrictionSpacesOfStations 2.8 | board design | yes | c |
| 3.14 | RestrictionSpacesOfStations 5.17 | board design | yes | c |
| 3.14 | RestrictionSpacesOfStations 5.18 | board design | yes | c |
| 3.14 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | t |
| 3.14 | RestrictionSpacesOfStationsPartII 1.4 | board design | yes | t |
| 3.14 | RestrictionSpacesOfStationsPartV 1.1 | filed text | yes | t |
| 3.14 | RestrictionSpacesOfStationsPartV 1.5 | filed text | yes | t |
| 3.14 | RestrictionSpacesOfStationsPartV 2.9 | filed text | yes | t |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | t |
| 3.15 | RestrictionSpacesOfStations 2.8 | board design | yes | c |
| 3.15 | RestrictionSpacesOfStations 2.9 | board design | yes | c |
| 3.15 | RestrictionSpacesOfStations 3.11 | board design | yes | c |
| 3.15 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | t |
| 3.15 | RestrictionSpacesOfStationsPartII 1.4 | board design | yes | t |
| 3.15 | RestrictionSpacesOfStationsPartII 2.7 | board design | yes | c |
| 3.15 | RestrictionSpacesOfStationsPartIII 1.3 | board design | yes | c |
| 3.15 | RestrictionSpacesOfStationsPartV 1.5 | filed text | yes | t |
| 3.15 | RestrictionSpacesOfStationsPartV 1.6 | filed text | yes | c |
| 3.15 | RestrictionSpacesOfStationsPartV 2.8 | filed text | yes | t |
| 3.15 | RestrictionSpacesOfStationsPartV 2.9 | filed text | yes | t |
| 3.16 | RestrictionSpacesOfStationsPartII 1.1 | board design | yes | t |
| 3.16 | RestrictionSpacesOfStationsPartII 1.4 | board design | yes | t |
| 3.16 | RestrictionSpacesOfStationsPartII 2.7 | board design | yes | c |
| 3.16 | RestrictionSpacesOfStationsPartV 1.5 | filed text | yes | t |
| 3.16 | RestrictionSpacesOfStationsPartV 2.8 | filed text | yes | t |
| 3.16 | RestrictionSpacesOfStationsPartV 2.9 | filed text | yes | t |
| 3.16 | RestrictionSpacesOfStationsPartV 3.10 | filed text | yes | t |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | t |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | t |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes | t |
| 4.17 | RestrictionSpacesOfStations 1.6 | board design | yes | c |
| 4.17 | RestrictionSpacesOfStationsPartII 1.1 | board design | yes | t |
| 4.17 | RestrictionSpacesOfStationsPartII 1.6 | board design | yes | t |
| 4.17 | RestrictionSpacesOfStationsPartV 2.8 | filed text | yes | t |
| 4.17 | RestrictionSpacesOfStationsPartV 3.10 | filed text | yes | t |
| 4.17 | RestrictionSpacesOfStationsPartV 3.13 | filed text | yes | t |
| 4.17 | RestrictionSpacesOfStationsPartV 3.14 | filed text | yes | t |
| 4.17 | RestrictionSpacesOfStationsPartV 1.5 | filed text | yes | t |
| 4.17 | RestrictionSpacesOfStationsPartV 3.12 | filed text | yes | t |
| 4.18 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | t |
| 4.18 | RestrictionSpacesOfStationsPartII 1.6 | board design | yes | t |
| 4.18 | RestrictionSpacesOfStationsPartII 2.7 | board design | yes | c |
| 4.18 | RestrictionSpacesOfStationsPartV 2.8 | filed text | yes | t |
| 4.18 | RestrictionSpacesOfStationsPartV 2.9 | filed text | yes | t |
| 4.18 | RestrictionSpacesOfStationsPartV 3.10 | filed text | yes | t |
| 4.18 | RestrictionSpacesOfStationsPartV 3.14 | filed text | yes | t |
| 4.18 | RestrictionSpacesOfStationsPartV 3.16 | filed text | yes | t |
| 4.19 | RestrictionSpacesOfStations 5.18 | board design | yes | c |
| 4.19 | RestrictionSpacesOfStationsPartII 1.1 | board design | yes | t |
| 4.19 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | t |
| 4.19 | RestrictionSpacesOfStationsPartII 1.4 | board design | yes | t |
| 4.19 | RestrictionSpacesOfStationsPartII 2.7 | board design | yes | c |
| 4.19 | RestrictionSpacesOfStationsPartV 3.10 | filed text | yes | t |
| 4.19 | RestrictionSpacesOfStationsPartV 3.14 | filed text | yes | t |
| 4.20 | RestrictionSpacesOfStations 1.7 | board design | yes | t |
| 4.20 | RestrictionSpacesOfStations 2.8 | board design | yes | c |
| 4.20 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | t |
| 4.20 | RestrictionSpacesOfStationsPartII 1.4 | board design | yes | t |
| 4.20 | RestrictionSpacesOfStationsPartII 1.6 | board design | yes | t |
| 4.20 | RestrictionSpacesOfStationsPartII 3.12 | board design | yes | c |
| 4.20 | RestrictionSpacesOfStationsPartV 1.5 | filed text | yes | t |
| 4.20 | RestrictionSpacesOfStationsPartV 2.8 | filed text | yes | t |
| 4.20 | RestrictionSpacesOfStationsPartV 3.10 | filed text | yes | t |
| 4.20 | RestrictionSpacesOfStationsPartV 3.12 | filed text | yes | t |
| 4.20 | RestrictionSpacesOfStationsPartV 3.13 | filed text | yes | t |
| 4.20 | RestrictionSpacesOfStationsPartV 3.14 | filed text | yes | t |
| 4.20 | RestrictionSpacesOfStationsPartV 3.16 | filed text | yes | t |
| 4.21 | RestrictionSpacesOfStations 1.6 | board design | yes | c |
| 4.21 | RestrictionSpacesOfStations 3.11 | board design | yes | c |
| 4.21 | RestrictionSpacesOfStationsPartV 1.5 | filed text | yes | t |
| 4.21 | RestrictionSpacesOfStationsPartV 2.9 | filed text | yes | t |
| 4.21 | RestrictionSpacesOfStationsPartV 3.10 | filed text | yes | t |
| 4.21 | RestrictionSpacesOfStationsPartV 3.12 | filed text | yes | t |
| 4.21 | RestrictionSpacesOfStationsPartV 3.16 | filed text | yes | t |
| 4.22 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | t |
| 4.22 | RestrictionSpacesOfStationsPartII 2.7 | board design | yes | c |
| 4.22 | RestrictionSpacesOfStationsPartII 3.10 | board design | yes | t |
| 4.22 | RestrictionSpacesOfStationsPartIV 2.7 | board design | yes | t |
| 4.22 | RestrictionSpacesOfStationsPartIV 5.19 | board design | yes | c |
| 4.22 | RestrictionSpacesOfStationsPartV 2.8 | filed text | yes | t |
| 4.22 | RestrictionSpacesOfStationsPartV 3.16 | filed text | yes | t |
| 4.22 | RestrictionSpacesOfStationsPartV 4.17 | filed text | yes | t |
| 4.22 | RestrictionSpacesOfStationsPartV 4.18 | filed text | yes | t |
| 4.22 | RestrictionSpacesOfStationsPartV 4.19 | filed text | yes | t |
| 4.23 | RestrictionSpacesOfStationsPartII 2.7 | board design | yes | c |
| 4.23 | RestrictionSpacesOfStationsPartV 3.13 | filed text | yes | t |
| 4.23 | RestrictionSpacesOfStationsPartV 3.16 | filed text | yes | t |
| 5.24 | RestrictionSpacesOfStations 2.8 | board design | yes | c |
| 5.24 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | t |
| 5.24 | RestrictionSpacesOfStationsPartII 1.6 | board design | yes | t |
| 5.24 | RestrictionSpacesOfStationsPartV 1.5 | filed text | yes | t |
| 5.24 | RestrictionSpacesOfStationsPartV 2.8 | filed text | yes | t |
| 5.24 | RestrictionSpacesOfStationsPartV 3.12 | filed text | yes | t |
| 5.24 | RestrictionSpacesOfStationsPartV 3.13 | filed text | yes | t |
| 5.24 | RestrictionSpacesOfStationsPartV 3.14 | filed text | yes | t |
| 5.24 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | t |
| 5.25 | RestrictionSpacesOfStationsPartII 3.10 | board design | yes | t |
| 5.25 | RestrictionSpacesOfStationsPartII 3.11 | board design | yes | t |
| 5.25 | RestrictionSpacesOfStationsPartV 3.13 | filed text | yes | t |
| 5.25 | RestrictionSpacesOfStationsPartV 3.16 | filed text | yes | t |
| 5.26 | RestrictionSpacesOfStations 5.18 | board design | yes | c |
| 5.26 | RestrictionSpacesOfStationsPartII 1.1 | board design | yes | t |
| 5.26 | RestrictionSpacesOfStationsPartII 1.4 | board design | yes | t |
| 5.26 | RestrictionSpacesOfStationsPartII 3.8 | board design | yes | t |
| 5.26 | RestrictionSpacesOfStationsPartII 3.12 | board design | yes | c |
| 5.26 | RestrictionSpacesOfStationsPartIII 1.3 | board design | yes | c |
| 5.26 | RestrictionSpacesOfStationsPartIII 1.5 | board design | yes | c |
| 5.26 | HyperfiniteLengthCategoriesPartIII 2.7 | board design | yes | t |
| 5.27 | RestrictionSpacesOfStations 2.8 | board design | yes | c |
| 5.27 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | t |
| 5.27 | RestrictionSpacesOfStationsPartII 3.14 | board design | yes | t |
| 5.27 | RestrictionSpacesOfStationsPartV 1.5 | filed text | yes | t |
| 5.27 | RestrictionSpacesOfStationsPartV 2.9 | filed text | yes | t |
| 5.27 | RestrictionSpacesOfStationsPartV 3.10 | filed text | yes | t |
| 5.27 | RestrictionSpacesOfStationsPartV 3.14 | filed text | yes | t |
| 5.27 | RestrictionSpacesOfStationsPartV 3.15 | filed text | yes | t |
| 5.28 | RestrictionSpacesOfStations 5.18 | board design | yes | c |
| 5.28 | RestrictionSpacesOfStationsPartII 1.1 | board design | yes | t |
| 5.28 | RestrictionSpacesOfStationsPartII 1.2 | board design | yes | t |
| 5.28 | RestrictionSpacesOfStationsPartII 1.4 | board design | yes | t |
| 5.28 | RestrictionSpacesOfStationsPartII 3.12 | board design | yes | c |
| 5.28 | RestrictionSpacesOfStationsPartII 3.13 | board design | yes | t |
| 5.28 | RestrictionSpacesOfStationsPartII 5.19 | board design | yes | c |
| 5.28 | RestrictionSpacesOfStationsPartII 5.20 | board design | yes | t |
| 5.28 | RestrictionSpacesOfStationsPartV 3.10 | filed text | yes | t |
| 5.28 | RestrictionSpacesOfStationsPartV 3.14 | filed text | yes | t |
| 5.28 | RestrictionSpacesOfStationsPartV 3.15 | filed text | yes | t |
| 5.28 | RestrictionSpacesOfStationsPartV 3.16 | filed text | yes | t |
| 5.29 | RestrictionSpacesOfStationsPartII 2.7 | board design | yes | c |
| 5.29 | RestrictionSpacesOfStationsPartII 3.15 | board design | yes | t |
| 5.29 | RestrictionSpacesOfStationsPartV 1.5 | filed text | yes | t |
| 5.29 | RestrictionSpacesOfStationsPartV 3.14 | filed text | yes | t |
| 5.29 | RestrictionSpacesOfStationsPartV 4.17 | filed text | yes | t |
| 5.29 | RestrictionSpacesOfStationsPartV 4.19 | filed text | yes | t |
| 5.30 | RestrictionSpacesOfStationsPartII 1.6 | board design | yes | t |
| 5.30 | RestrictionSpacesOfStationsPartII 4.17 | board design | yes | t |
| 5.30 | RestrictionSpacesOfStationsPartII 4.18 | board design | yes | t |
| 5.30 | RestrictionSpacesOfStationsPartV 3.10 | filed text | yes | t |
| 5.30 | RestrictionSpacesOfStationsPartV 4.20 | filed text | yes | t |
| 5.30 | HyperfiniteLengthCategories 2.4 | board design | yes | t |
| 5.30 | HyperfiniteLengthCategories 3.6 | board design | yes | t |
| 5.30 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | t |
| 5.30 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | yes | t |
| 5.31 | RestrictionSpacesOfStationsPartII 3.16 | board design | yes | t |
| 5.31 | RestrictionSpacesOfStationsPartII 4.18 | board design | yes | t |
| 5.31 | RestrictionSpacesOfStationsPartII 5.19 | board design | yes | c |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes | c |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.8 | open head | yes | c |

**Completeness.** Every section has a Needs line, a Locators line and a Status; every theorem its hypotheses; each layer ends with Examples and Dependencies. `metadata.toml` has `topic = "math.NT"` and `core = true`. `additions.json` is empty and the README has no gap and no "must provide" line. No pull-request number, date of work, hand-off note or machine path in the README, the Lean file or the manifest. The manifest records the three cited works, each with its locators.

Filed text: 31 sections compared; departures: none

Sections 1–31 of the filed text of board issue 41565 are 1.1–1.4, 2.5–2.11, 3.12–3.16, 4.17–4.23 and 5.24–5.31, each with its statement, route, status and citations (the family's "Part n §m" written as the roadmap's name and the id layer.m). Where the filed text is informal the README states it precisely and in agreement with the library: 4.20(c) for every mode (filed §20(c) names no mode; RestrictionSpacesOfStationsPartII §3.12 asks clauses (3)–(6) for every mode), and 5.28(b) for a plus slot not assumed live (filed §28(b)). The filed forms under Fair(z) stay targets beside the Fair⁰ forms (Conventions; 1.4(a), 5.31(a)). Beyond the filed text, all true: 1.2(d), 1.4(b), 5.31(b), (c), 2.5(c), 3.12(f), (g), the Checks and the worked examples.

## Not verifiable

- That no declaration outside the 58 cited files, used by name in a proof inside them, takes the plus page as an instance argument: I searched the cited files and EllipticRank/Rebase/Raw.lean, not the rest of the library. The filed text states that the plus page is not used.
- RestrictionSpacesOfStationsPartV as a roadmap text: it has a filed text and a design under review on another board branch, which this checkout does not hold; its sections were read in the filed text.
- The T2 routes of Layers 4 and 5 beyond the sampled sections were compared with the library at the level of hypotheses and conclusions, not step by step.
- Automatic checks set aside as false positives: the eight citations listed as found nowhere (the family's suppliers are on the board, not in the content repository).

## Source issues

- none

## For the human reviewers

- Order: the eight family suppliers (RestrictionSpacesOfStations, its Parts II–V, HyperfiniteLengthCategories and its Parts II, III) are board packages and designs, none on main; RestrictionSpacesOfStationsPartV is not yet in the merge order (`packages/RestrictionSpacesOfStationsPartVI/README.md`, Conventions).
- Licence: openai/math is Apache-2.0 with the copyright placeholder unfilled; manuscripts and library are machine-written and unrefereed (`packages/RestrictionSpacesOfStationsPartVI/sources.toml`, version notes).
- Reuse: the two statements of `Suggested.lean` are module forms of the library's `paired_range` and `tide_cost` (Rectangle/Lens/Rendezvous.lean, Rectangle/Vessel/Tide.lean), with other names and carriers and the same letters for the maps.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a80bb47ac94a42d2cad0e2b8272cd02214229a98", "job": "REV-PKG-RestrictionSpacesOfStationsPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
