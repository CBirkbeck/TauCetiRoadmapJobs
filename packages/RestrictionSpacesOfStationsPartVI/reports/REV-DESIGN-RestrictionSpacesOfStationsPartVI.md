<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45095#issuecomment-8074065194 -->
Review (claude) of b9be6bb

Verdict: needs_changes

**Source independence:** 20 passages compared with 3 sources (15 library files' statements against the README's sections, 5 manuscript passages against the comparison sentences), none shared beyond a theorem's title (longest run 4 words); largest share OAI26lib, on all 31 Locators lines (OAI26TSF on 6, OAI26BSD on 1); contents compared with the library's folders (Basin; Rectangle/Engine, Deck, Vessel, Lens, Mail, Compass, Install): independent, since Layers 3, 4 and 5 each draw on three to five of the folders and the order is the one the Needs lines force.

**Research link:** the headline is the statement Regatta of the formal library of OpenAI (2026), used through its theorem on interpolation at retained places in the assemblies behind its preprints on the Birch and Swinnerton-Dyer conjecture over ℚ and on finiteness of Tate–Shafarevich groups (Definition 16.8 and Theorem 16.10 of the latter); from the README's Summary and the files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics test fails (two unrefereed OpenAI preprints and their library) and is met for what the OpenAI library carries, verified in Basin/Regatta.lean, Fair.lean and Install/Bind.lean; field: number theory; no cited author matches the author of the change; fit: far above the pinned libraries.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The eight family roadmaps cited on every Needs line have no accepted text and are not in the merge order, so nothing orders this roadmap after them and no reader can open the sections it cites

   RestrictionSpacesOfStations and its Parts II–V, and HyperfiniteLengthCategories and its Parts II and III, supply every one of the 31 sections: the `*Needs:*` lines cite them 244 times (Part V 100 times, Part II 65, Part I 25, Part III 3, Part IV 2; HyperfiniteLengthCategories 7, its Part II 15, its Part III 27). None of the eight is on the content repository's main branch, in an open roadmap pull request, or in the merge order. On the board, RestrictionSpacesOfStations and the three HyperfiniteLengthCategories roadmaps each have a design whose review asked for changes; Parts II–V of RestrictionSpacesOfStations are filed targets with a triage and nothing else. A roadmap may consume Mathlib, Tau Ceti, roadmaps on main, roadmaps earlier in the merge order and new roadmaps in open pull requests; these are none of those.

   How I know: the section check is clean only because the citations are written bare (`RestrictionSpacesOfStationsPartV 1.6`), as the Conventions bullet "The family's suppliers" prescribes (line 44). On a test copy with the sign restored in those citations the same check gives 244 lines of the form `UNRESOLVED: … RestrictionSpacesOfStationsPartV §1.6: no roadmap has that name`, and the dependency check places this roadmap right after PressureLawsAndTaggedPacketsPartIII, with no edge to any of the eight. The bare form has a second cost here: many of the cited ids are also ids of this roadmap (for example `RestrictionSpacesOfStationsPartV 1.2`, `RestrictionSpacesOfStations 2.8` and `RestrictionSpacesOfStationsPartII 4.17`, where this roadmap has sections 1.2, 2.8 and 4.17), and an id with no sign after a roadmap's name is read by the tools as possibly this roadmap's own. The section ids of Parts II–V are, moreover, those their triages recommend, not ids any text carries yet (the table of the Conventions, lines 33–42, states them as fact).

   The mathematics of the citations is not in doubt for the clauses I opened in the suppliers' filed texts: the free-bar formula `dim ρ_t(U) = (B − t⁺)⁺·m`, Nakayama for rolls and the criterion at one time (Part I §9(c), (d)) behind 3.12(a) and (c); `leak(ρ_t U, V) = leak(U, ρ_t⁻¹V)` and rolls trivial at nonpositive times (Part I §8); the volume laws (Part V §6(a), (b), (d), (e)) behind 1.2(c), 2.7(c) and 2.8(c); `dep(canon) = 0` and the twist law of dep (Part V §13(d)) behind 4.20; the clause numbers of the hot, tray, digit and lens pages and of the plus page (Part II §§11, 12, 14, 15, 19) behind the tables of 5.25–5.29; and Part III §§3(a), (d) and 5(a), (d) behind 3.15(a) and 5.26.

   The smallest change is one of order, not of text: the designs of the eight roadmaps are accepted and placed in the merge order before this one; the README then cites them with the sign (`RestrictionSpacesOfStationsPartV §§1.6 and 2.7`), with the ids those designs give their sections, and the sentence of the Conventions that says these roadmaps "are written without the section sign" goes. If this design is to be accepted before them, a human has to decide that (last section).

2. **F02** (P2) Clause (c) of 4.20 gives the surjectivity and the kernel of the pour for valid modes only; the tray page needs them for every mode, and the filed text states them without that restriction

   The table of 5.26 derives clauses (3)–(6) of the tray page from 4.20(b) and (c). In RestrictionSpacesOfStationsPartII's filed text (§12) clauses (4) and (5), that the pour is surjective and that its kernel is the roll image of the tray at time B, "hold for every m", valid or not. The README's 4.20(c) reads "For valid a, drain(s, p, q, a) is a plot with pen winch(q)⁻¹, onto, with kernel rollIm(basket(s, p, q, a), B)" (line 692). So for a mode that is not valid nothing in the roadmap provides clauses (4) and (5), and an implementer who proves 4.20(c) as written cannot close 5.26. The filed text of this roadmap (§20(c), board issue 41565) has the clause with no restriction on the mode, and the library proves it so: in OAI26lib Rect/Vessel/Basket.lean, `drain_surj (a)` and `drain_ker (a)` take an arbitrary mode, `plot_drain_any (a)` gives the plot over the lands at stow a, and Rect/Install/Trays.lean feeds exactly these to the fields `pour_surj` and `pour_ker`, which are quantified over every mode. The first claim of 4.20(b), the inclusion of the roll image in the tray, is already stated for every mode.

   The smallest change: write (c) as "For every mode a, drain(s, p, q, a) is a plot with pen winch(q)⁻¹ from [baseboard(s), winch(q)·bowtop(s, stow a)] to [stern(s, stow a), bowtop(s, stow a)], is onto, and has kernel rollIm(basket(s, p, q, a), B); for valid a these lands are [baseboard(s), winch(q)·bowtop(s, a)] and [stern(s, a), bowtop(s, a)]." Tested on a mode that is not valid: stow a is light, the winch is safe there by (a), the tray is the tile of winch(q)·bowtop(s, stow a) and the hull is the theater at stow a (4.17), so the three assertions are those of the library's lemmas.

3. **F03** (P2) The Check "The pour loses one bar" of 4.20 gives the tray at the canonical mode the dimension 3B/2·unit·res μ_s, which contradicts 4.20(b) at the marked prime

   The Check (line 716) says that for a = canon the dimension of the hull is `3B/2·unit·res μ_s − B/2·unit·res μ_s`. By 4.20(b) and dep(s, p, canon) = 0, the tray at canon has dimension `(3B/2·res μ_s − c(p))·unit`, with c(p) = res(fare(ϖ, q)·ν_s) when p = ϖ; then the kernel of the pour has dimension `(B/2·res μ_s − c(p))·unit`. Both terms of the Check are off by c(p)·unit whenever p = ϖ and fare(ϖ, q)·ν_s has nonzero residue (fare(ϖ, q) = load(q)·log ϖ, and Seat q only asks that load(q) be d-moderate). The difference B·unit·res μ_s is right; the two values are those of the mode unwind(p, q, canon) of the preceding Check, not of canon.

   The smallest change: say "for a = unwind(p, q, canon)" (valid for Seat q) in place of "for a = canon". Tested: there the tray is rollIm(obj hull₂(s, p), B/2), of dimension (2B − B/2)·m with m = unit·res μ_s, and its roll image at time B is rollIm(obj hull₂(s, p), 3B/2), of dimension (2B − 3B/2)·m = B/2·m, so the difference is B·m, for p = ϖ and p ≠ ϖ alike. Or keep canon and carry c(p) in both terms.

**Summary.** The design carries the filed text section by section, and every sampled statement agrees with the declaration of the collection's library at its locator, but three points block it. The eight family roadmaps that supply every section have no accepted text and no place in the merge order, so 244 citations on the `*Needs:*` lines resolve to nothing; clause (c) of 4.20 states the surjectivity and the kernel of the pour for valid modes only, while the tray page that 5.26 derives from it asks them for every mode, as the filed text has them; and one Check of 4.20 gives a dimension that contradicts 4.20(b) at the marked prime. There are three small corrections and two format notes, none blocking.

## C01 — The Locators line of 3.14 places stageFilm and stageY in Rect/Deck/Spool.lean; they are declared in Rect/Deck/Sheet.lean

A reader who opens Spool.lean for the two definitions finds only lemmas about them. In OAI26lib, Rect/Deck/Sheet.lean declares stage₂, stageFilm and stageY (with stage₂_num, fits_stage₂, model_stage₂, master_fits₂), and Spool.lean holds marks_film, model_film, marks_film_exit, model_stageY_wide, master_marks_film, master_fits_film, master_marks_exit, master_fitsY and model_stageY. Move the two names to the Sheet.lean list. Every other name on the 31 Locators lines is declared in the file named for it (checked by name in each cached file).

## C02 — Three of the four headline bullets of the Summary omit the fairness hypothesis under which the layers state them

"Drawing", "Dimension is volume" and "Free hulls" stand under "The headline theorems, under the prism statement PrismAPI", while 2.11(a), 2.6(b), (c) and 5.24(a) assume Fair⁰(z) (fits and models are defined through hot(K) and p in the menu, and the dimensions come from fields (8) and (4)). A reader of the Summary alone would take them to hold on every boat. Add "on a boat with Fair⁰(z)" to the lead sentence of the list, or to each of the three bullets.

## C03 — The opening sentence of 5.28 makes "s live" a standing hypothesis, and clause (b) then lets s be a plus slot

Read with the standing hypotheses, (b) is a statement about slots that are both live and plus, which is less than clause (1) of the air page asks and less than the library proves: OAI26lib Rect/Mail/Light.lean, `aux`, assumes only that s is a plus slot (and p in the menu), neither liveness nor Seat q nor the modes a, b. The filed text has the same layout, so this is a matter of saying it clearly: open (b) with "For a plus slot s, not assumed live, and p in the menu", or move the standing hypotheses of the first sentence into (a).

## N01 — The README speaks of "the filed hypothesis" and "the filed forms" in three places

Conventions ("Fair(z) (1.2) is the filed hypothesis", line 47), 1.2(a) (line 119) and the opening of Layer 5 (line 823). A reader a year from now does not know what was filed; "the hypothesis of the collection's declarations" or "the form with the plus page" says the same without process wording.

## N02 — "Words with other meanings" does not list four open roadmaps that use the same words for other objects

Stencils, stages and tints are objects of ActivationOfProjectedProductsPartIV (§§1.1, 2.4, 3.9), a hue of PressureLawsAndTaggedPacketsPartX (§1.1), the dye theorem of SimultaneousArithmeticRealizationPartIII (§2.11) and rolling theaters of SimultaneousArithmeticRealizationPartII (Layer 2). One clause each would spare a reader the search.

## Verified sound

**Sources, sampled sections against OAI26lib at commit 25d68c0 (15 sections, statement by statement).**
- 1.4: Basin/Regatta.lean `Regatta` is "for every boat z, Fair z gives a printing h with Pages, Gauges and an air with AirPage for z.hoist h", under the class argument; Rect/Install/Bind.lean `fitted`, `regatta` give the printing stencil(z) and the air, as 5.31(a) says.
- 2.5: Rect/Engine/Dye.lean: Hue as `∀ᶠ ω in z.germ p o, a ω ∈ₗ L`; Tint as Hue of the difference; `comp_paint : (t.comp r).paint a = t.paint (r.paint a)`; `hue_pull`; `dyeHot_truth`, `dyeHot_tint` with the hypotheses of (b).
- 2.6: Rect/Engine/Stage.lean: `Fits` has the six fields the README lists, `Model` adds `num ⊔ hot K = hot L`; `theater_model`, `Fits.amount`, `Fits.model` (hypothesis `vol K L ≤ₐ val(dim/unit)`), `Model.size`, `Model.lift`.
- 2.9: Rect/Engine/Paints.lean, Prune.lean, Rect/Deck/Sign.lean, Rect/Vessel/Plot.lean: each bullet of (a)–(d) has its lemma with the same hypotheses (`iff`, `eq`, `add`, `sub`, `ker` need the target to fit; `quoMap` needs the quotient target to fit; `image`, `range`, `surj` need both models).
- 2.10, 2.11: Rect/Engine/Project.lean `proj_ker`, `project` (hypothesis `left.send (X ⊓ earth) = L ⊓ earth`); Rect/Engine/Draw.lean `scrHot = (r.comp left − right).pull P`, `CanDraw`, `mem_graph`, `draw`, `paints`, `render` (zero unless the flag, the menu and the two sending conditions hold).
- 3.14: Rect/Deck/Sheet.lean, Spool.lean: the five models and three fits of (a)–(c), with rim(j) = raise(W(j, 4)) and stock = raise(O^Λ).
- 3.16: Rect/Vessel/Tide.lean `tide_cost`, `tide`; Rect/Vessel/Inlet.lean `floodArc`, whose seven hypotheses are those of (b).
- 4.19: Rect/Vessel/Port.lean, Wide.lean, Rect/Mail/Light.lean `launch₂_kernel`: (a)–(c) as stated.
- 4.20: Rect/Vessel/Hoist.lean (`rewind`, `winch`, the three fields of `Hoist`, `stirs` for light modes, `hoist_size`), Basket.lean (`roll_basket` for every mode, `marks_basket`, `basket_dim` for valid modes, `basket_unwind`); (c) differs as R02 says.
- 4.22: Rect/Lens/Glass.lean, Sight.lean, Shrink.lean, Joint.lean, Shine.lean: (a)–(e), with `glass_dim = unit·res(s.t·ν_t·log p)`.
- 5.27: Rect/Vessel/WakeDigit.lean `marks_levelArc`, `marks_levelSlot`, `level_le`, `level_eq`, `level_slot`; Rect/Install/Digits.lean maps the thirteen fields of the digit page as the route of (d) says.
- 5.28: Rect/Mail/Light.lean `aux` has exactly the hypotheses of (b); Rect/Install/Masks.lean maps the nine fields of the air page as the table of (c) says.
- 5.29: Rect/Install/Polish.lean `lenses` maps the twelve fields as the table says; Rect/Lens/Rendezvous.lean `toPort`, `toStar`, `sights_launch`, `fullJoint`, `sights_fill`, `paired_range`.
- 5.30: Rect/Compass/True.lean, Sword.lean: `bij_trim`, `fix_true`, `true_canon`, `true_tail`, `true_torque`; Rect/Install/Polish.lean `gauges`.
- Outside the sample: Basin/Fair.lean (the twenty fields in the README's order, with the menu hypothesis from field (8) on, and `color_zero`, `color_sub`, `hot_mono`, `hot_inf`, `gap_hot`); Rect/Vessel/Bisect.lean, Hold.lean, Course.lean, Rect/Deck/Rainbow.lean (3.12(a), 5.24(a), (b), 4.17(c), the nine fields of Rainbow); Rect/Install/Flight.lean and Trays.lean against the tables of 5.25 and 5.26.
- Manuscript locators: OAI26TSF Section 15.1.5 (p. 402, line 20056), Example 16.7 (p. 439, line 21928; its node length `t t′ p^(−d) log p ∫ dlog s/s` is the dimension of 4.22(a), since `∫_I ds/s² = 1/s.a − 1/s.b`), 16.1.5 with Definition 16.8 and 16.1.6 (p. 440, lines 21940–21977), Theorem 16.10 (p. 441, line 22020), Definition 16.11 (p. 442, line 22058); OAI26BSD Theorem 3.34 (p. 53, line 2555), which quotes Theorem 16.10. Printed page numbers read from the running heads.
- The author flagged no locator as unverified.

**The forms under Fair⁰.** The class PlusPage has three fields (plus_ev_self, plus_ev_one, plus_res; it is declared in EllipticRank/Dense/Rig.lean). Among the 200 cached files of RankCircuits/Rectangle and Basin none uses any of them or the projection to the plus page, other than Basin/Hoist.lean (`hoist_plus`, which 1.3 states); so the README's sentence that no route of Layers 2–5 uses the plus page holds for the files it cites.

**Adversarial table.**

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2 Check, zero colouring | every colour 0 | field (12): hot(X) = master(p) for all X ≥ Fl; (10): master(p) = ⊥; (8) at O^Λ: val(0) = 0 against vol(Fl, O^Λ) | excluded unless vol(Fl, O^Λ) ≈ 0 | none |
| Conventions, eventually | n ↦ 2 (even), 3 (odd), lands 2ℤ, 3ℤ, 6ℤ, cofinite filter | frequently in 2ℤ and in 3ℤ, never in 6ℤ; eventually in none | meet law fails for "frequently" | none |
| 2.5(a), order of composition | r(x, y) = (y, 0), t(x, y) = (x, 0), v = (0, 1) | r(t(v)) = r(0, 0) = (0, 0); t(r(v)) = t(1, 0) = (1, 0) | agrees with `comp_paint` | none |
| 2.5(c) | F = ⊥; φ = 0 | every Hue true, Tint total; Hue(a, 0⁻¹K) true and Hue(0, K) true | laws hold with no hypothesis on F | none |
| 2.6(b), (c) | k³, hot K = ⟨e₁⟩, hot L = ⟨e₁, e₂⟩; stages (⟨e₂⟩, 0), (⟨e₁+e₂⟩, 0), (⟨e₁, e₂⟩, ⟨e₁⟩), (⟨e₁⟩, ⟨e₁⟩) | num ⊓ hot K = 0, 0, ⟨e₁⟩, ⟨e₁⟩ = den each; num ⊔ hot K = hot L for the first three, ⟨e₁⟩ for the fourth; dims 1, 1, 1, 0 against 2 − 1 | three models, one fit that is not a model | none |
| 2.7(c), leakage | S = ⊤, V = ⊥; S = ⊥, V = ⊤; V marking M ≥ L | leak = dim X ≈ vol(K, L); leak = 0 = vol(L, K); V = ⊤, leak 0 = vol(M, N) | direction fixed | none |
| 2.8(c), tightening | k³ with hot the identity: K = ⟨e₁⟩, M = ⟨e₂⟩, L = ⟨e₁, e₂⟩, X = (⟨e₂⟩, 0); M = L | num ⊓ hot(K ⊓ M) = 0 = den, num ⊔ 0 = ⟨e₂⟩ = M; at M = L the interval is [K, L] | holds | none |
| 2.10 Check | X the floor of the twin, L = O^Λ | dim hotPair(X) = 0 by (9); hot(O^Λ) = master(p) by (11); left_*(X ⊓ O) ≤ Fl | covering hypothesis needed | none |
| 2.11 | r = 0; variant (r∘right − left)^*(P) | draw(view x) = view y iff y ∈ num Y ⊓ hot P = den Y, so draw = 0; variant at r = 0 is {left ∈ P} | sign convention pinned | none |
| 3.12(f) | X = 0, Y = K, Z = V = 0; X = Y = V = 0, Z = K, b = 0; ℤ with f = g = id, a = b = 2 | range 0 against kernel K × 0; range 0 against kernel 0 × K; diagonal = {2y − 2z = 0} | both hypotheses needed; statement true (b(z − g x) = a y − a f x = 0) | none |
| 3.12(g) | X = K, Y = Z = K², i(x) = (x, 0), r = first coordinate, a = b = g = id; then a = 0, b = swap | 3 = 2 + 1; r∘b(y) = y₂ ≠ 0 and 3 > 2 + 0 | equality case; r∘b = a∘r needed | none |
| 3.12(a) | (ℤ/p²)^m with ρ_t = p^t | length 2m, image at time 1 of length m = (2 − 1)·m | the criterion at one time applies at s = B′/2 | none |
| 3.14 Check | x = bar/2 | 2B·unit·res(bar/2) = 2B·unit·B/2 = B²·unit; 2·bar·x = bar² | consistent | none |
| 3.16(a) Check | dim Y − rank = 3B·unit/2, ε = 1 | B·unit < 3B·unit/2 | contradiction of the route | none |
| 4.19 | s not live | Φ false, both launches 0 | statements for live s only | none |
| 4.20(b) Check, unwound mode | p ≠ ϖ; p = ϖ | dep(canon) = 0 = c(p); dep(twist(canon, −q)) = −res(fare(ϖ, −q)·ν_s) = c(ϖ); dim tray = 3B/2·m = (2B − B/2)·m | agrees | none |
| 4.20 Check, pour | a = canon, p = ϖ, c(p) ≠ 0; a = unwind(p, q, canon) | tray (3B/2·res μ_s − c(p))·unit, not 3B/2·unit·res μ_s; at the unwound mode 3B/2·m − B/2·m = B·m | Check false at canon | R03 |
| 4.20(c) | a not valid | tray page (4), (5) ask every mode; README states valid modes | no provider | R02 |
| 4.22 Check | k = 1, p = 2, s = (1, 2), t = (2, 4), thickness 1 | ν_t = 1/2 − 1/4 = 1/4; dim glass = unit·res((log 2)/4) | agrees with `glass_dim` and Example 16.7 | none |
| 5.27(b), (c) | res h ≤ 0 | both roll images ⊤, both levels ⊤ | library treats this case first | none |
| 5.28(a) | e = 1; e = 0 | pen(U^(1))^*(U^(8)·plain) = U^(7)·plain; pen(1)^*(U^(8)·plain) = baseboard | the two tints of the route | none |
| 5.30 Check | e = 0 | the diagonal matrix with entries f(ℓ i)(σ)⁰ = 1, so trim = 1 (Rect/Compass/Outer.lean) | trueGlass = id | none |
| 5.31(a)–(c) | Fair(z) gives Fair⁰(z); PrismAPI a proposition | (b) gives (a); (c) is (b) at the instance of PressureLawsAndTaggedPacketsPartIII §3.8 | consistent | none |

**Library declarations opened at the pin (Mathlib).** `Filter.Eventually.and`, `Filter.Eventually.of_forall`, `Filter.Eventually.mono`, `Filter.eventually_and` (Mathlib/Order/Filter/Basic.lean); `LinearMap.prod`, `LinearMap.coprod`, `LinearMap.range_prod_le`, `LinearMap.range_prod_eq` (under `ker f ⊔ ker g = ⊤`, concluding `(range f).prod (range g)`: another statement than 3.12(f)) (Mathlib/LinearAlgebra/Prod.lean); `LinearMap.range`, `LinearMap.ker` (Mathlib/Algebra/Module/Submodule/Range.lean, Ker.lean); `LinearMap.finrank_range_add_finrank_ker`, `Submodule.finrank_add_le_finrank_add_finrank` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean); `Submodule.finrank_map_le` (Mathlib/LinearAlgebra/Dimension/Constructions.lean). The pinned Tau Ceti has no statement of the form `range (f.prod g) = ker (a.coprod (−b))`.

**Cross-roadmap citations resolved.** PressureLawsAndTaggedPacketsPartIII §3.7 (Witt prisms, PrismAPI as the conjunction of "fine" and "local fractions") and §3.8 (PrismAPI holds, `prismAPI`), read at the head of its open pull request: they state what the Conventions and 5.31(c) use. The eight family suppliers: R01.

**Duplication.** No roadmap on main or in an open pull request states Regatta, fair boats, the fairness hypothesis, dyeHot, hotPair, buoyant data, CanDraw, trueGlass, sightLo or stencil(z), nor the fibre-product form 3.12(f) (searched by these objects). The plan declares no statement for another roadmap.

Overlap check: read SimultaneousArithmeticRealizationPartIII, ActivationOfProjectedProductsPartV, ActivationOfProjectedProductsPartIV, PressureLawsAndTaggedPacketsPartX, SimultaneousArithmeticRealizationPartII (the open roadmaps closest in vocabulary; the other two lists are empty); nothing shared: their stencils, stages, tints, hues, dyes and theaters are other objects (N02).

**Supplier order.** The dependency check:

```
candidate: RestrictionSpacesOfStationsPartVI is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 137 roadmaps, 668 edges, 0 problem(s)
```

The section check on the README as written:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (at 2c122f3; the pull request's number is left out here)
sections: 0 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line; with the sign restored on a test copy, 244 UNRESOLVED lines (R01). Every prerequisite of the plan's 38 targets stands on the Needs line of its section, and the plan has no `gap:` prerequisite.

**Completeness.** Every section has its hypotheses, a Needs line, a locator and a status; the layers are named by their mathematics and their order is the one the Needs lines force (Layer 2 needs 1.2; 3.12–3.16 need 2.6–2.11; Layer 4 needs 2.9, 2.11 and 3.12–3.16; Layer 5 needs Layers 3 and 4). This lane does not elaborate, and a design has no `Suggested.lean`; the README says that only 2.5(c) and 3.12(f), (g) are statable against the pinned Mathlib, which agrees with what I read.

Downstream use: Regatta (5.31(a), the statement InterpolationAtRetainedPlaces applies), 8 clauses: a boat z → 1.1 (plain plates: RestrictionSpacesOfStationsPartII §2.7; lands: RestrictionSpacesOfStationsPartV §1.2; legality: HyperfiniteLengthCategories §4.9; filters: Mathlib `Filter`); Fair(z) → 1.2; the printing → 4.23; hoisting → 1.3; Pages → RestrictionSpacesOfStationsPartII §3.16, proved by 1.3 and 5.25–5.29, with the tray page's clauses (4), (5) at modes that are not valid unprovided (R02); Gauges → RestrictionSpacesOfStationsPartII §4.18, proved by 5.30; an air with AirPage → RestrictionSpacesOfStationsPartII §5.19, proved by 5.28(c); the class argument → PressureLawsAndTaggedPacketsPartIII §3.7. The clauses whose provider is one of the eight family roadmaps rest on texts that are not accepted (R01).

Downstream use: the fairness hypothesis (1.2, which InterpolationAtRetainedPlacesPartV is to prove field by field), 23 clauses: the three pages → RestrictionSpacesOfStationsPartII §§3.8, 3.9, 5.19; fields (1)–(20) → 1.2, with their objects from 1.1 and the suppliers on its Needs line; each field agrees with the field of the library's class in the same position.

Filed text: 31 sections compared; departures: R02.

Source independence: 20 passages compared with 3 sources (15 library files' statements against the README's sections, 5 manuscript passages against the comparison sentences), none shared beyond a theorem's title (longest run 4 words); largest share OAI26lib, on all 31 Locators lines (OAI26TSF on 6, OAI26BSD on 1); contents compared with the library's folders (Basin; Rectangle/Engine, Deck, Vessel, Lens, Mail, Compass, Install): independent, since Layers 3, 4 and 5 each draw on three to five of the folders and the order is the one the Needs lines force.

Research link: the headline is the statement Regatta of the formal library of OpenAI (2026), used through its theorem on interpolation at retained places in the assemblies behind its preprints on the Birch and Swinnerton-Dyer conjecture over ℚ and on finiteness of Tate–Shafarevich groups (Definition 16.8 and Theorem 16.10 of the latter); from the README's Summary and the files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics test fails (two unrefereed OpenAI preprints and their library) and is met for what the OpenAI library carries, verified in Basin/Regatta.lean, Fair.lean and Install/Bind.lean; field: number theory; no cited author matches the author of the change; fit: far above the pinned libraries.

## Not verifiable

- The eight family suppliers have no roadmap text: their clauses were read in their filed texts only, for the clauses R01 lists; the other citations (for example RestrictionSpacesOfStationsPartV §§3.14–3.16 and 4.17–4.20, RestrictionSpacesOfStationsPartIV §§2.7 and 5.19) were not opened.
- The scale side conditions of the T2 routes are the library's and were not recomputed; for those sections I compared statements and hypotheses with the declarations, not the proofs.
- The statements under Fair⁰ have no declaration in the library (its declarations take the class with the plus page); what I could check is that no cited file uses a field of the plus page.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Order: all eight family suppliers lack an accepted design (four have designs whose reviews asked for changes, four are triage only); accepting this design before them needs a human decision (R01).
- Status: the forms under Fair⁰ (1.2(d), 1.4(b), 5.31(b) and every statement from 2.6 on) are the design's own strengthening; the library declares them only under the class with the plus page (`packages/RestrictionSpacesOfStationsPartVI/design/README.md`, Conventions).
- Licence: the sources are files of the openai/math repository (Apache-2.0 as the manifest records it, machine-written, not refereed); the README cites its declaration names on every Locators line and copies no code.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b9be6bbd792151a6363e658001b47144995eaf3f", "job": "REV-DESIGN-RestrictionSpacesOfStationsPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
