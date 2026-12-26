<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45782#issuecomment-8080653980 -->
Red team round 1 pass b (claude) of a80bb47

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources, none shared beyond a four-word term; largest share OAI26lib, 31 of 31 Locators lines (OAI26TSF in 7 comparison lines, OAI26BSD in 1); contents compared with OAI26lib only through the file names the README cites, its folder listing and 59 of its 60 cited files not being readable here: independent as far as tested (layers do not match its folders; the order inside Layer 2 is forced by the Needs lines).

**Research link:** The headline (1.4, 5.31) is what the collection's theorem on interpolation at retained places (OpenAI 2026, OAI26TSF Theorem 15.1) uses to build raw stations, towards its statements on ranks of elliptic curves over ℚ and finiteness of Ш (OpenAI 2026, OAI26BSD, OAI26TSF). Rests on the README's Summary and the two manuscripts read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: boats, fairness and Regatta are carried by the unrefereed OpenAI collection github.com/openai/math (`Regatta` read). Field: mathematics. Authors OpenAI; none matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Three small corrections and three format notes, none blocking. What could not be checked is listed under `## Not verifiable`: it is substantial (the T2 routes rest on a formal library of which one file is readable here, and on eight supplier roadmaps that exist only on the board), and the acceptance is of the text as far as it could be recomputed.

## C01 — The two theorems of `Suggested.lean` are not headline theorems of the roadmap, and its docstring presents them as such

A reader of the acceptance test is told that the file "states … the headline theorems of the roadmap that are statable", and then finds two facts about linear maps of arbitrary modules (`range_prod_eq_ker_coprod_neg`, `finrank_add_finrank_le_of_retract`). The README's own list of headlines (Summary, lines 9–12; Formal statements, line 60) is Regatta, drawing, dimension is volume and free hulls; 3.12(f) and (g) are auxiliary linear algebra that the roadmap added beside the length-category forms 3.12(d), (e), and they name none of the roadmap's objects. Both are true as typed (recomputed below) and neither is one tactic from the pinned Mathlib, so they are not padding in the narrow sense; but a finished roadmap is not tested by them.

Smallest change: either delete the two declarations from `Suggested.lean` (the README keeps 3.12(f), (g) with their routes and Checks, and the docstring already names the four headlines as not statable), or keep them and change the docstring's second sentence and the line "Stated here" to say that no headline is statable at the pins and that the file states the two module forms of 3.12 as the only targets the pins can state. The second is a two-sentence edit; which is preferable is the author's choice.

## C02 — The status sentence "Every theorem has a declaration with a closed term at its locator" does not hold for the clauses the roadmap adds

In "Sources and status" (line 53) the sentence covers every theorem of the README. The Locators lines of 2.5 and 3.12 say otherwise themselves: "proved in the collection's Lean development for (a) and (b)" and "for (a)–(e)". The clauses 2.5(c), 3.12(f), 3.12(g), the implication of 1.4(b), 5.31(b) and the composite 5.31(c) have no declaration in the collection (5.31(c) names two, `regatta` and `prismAPI`, and joins them here), and every statement of Layers 2–5 is stated under Fair⁰(z) while the collection's declarations take Fair(z) (the Conventions bullet on the fairness hypotheses says this correctly). A reader who takes line 53 at its word will look for a library declaration of 3.12(g) and find none.

Smallest change: in line 53, "Every theorem carried from the collection has a declaration with a closed term at its locator, under PrismAPI and Fair(z), and is proved in the collection's Lean development; the seven added clauses (1.2(d), 1.4(b), 2.5(c), 3.12(f), 3.12(g), 5.31(b), 5.31(c)) are proved by the routes written here."

## C03 — "Words with other meanings" attributes a stencil to RestrictionToSynchronizedIntervals, whose text has none; the stencil is in its Part VIII

Line 52 says "the *stencil* is not the stencil of RestrictionToSynchronizedIntervals". The filed text of RestrictionToSynchronizedIntervals on the board does not contain the word (0 occurrences, nor do its Parts II–VII); RestrictionToSynchronizedIntervalsPartVIII has stencil(k), "paint(k) with …", in three places. A reader who follows the pointer finds nothing. Change the name to RestrictionToSynchronizedIntervalsPartVIII. (The other homonyms of the bullet were located where it says: stencils, stages, tints, glasses, lenses and the radar in ActivationOfProjectedProductsPartIV; trays and a carry in ActivationOfProjectedProductsPartV; hues in PressureLawsAndTaggedPacketsPartX; dyes in SimultaneousArithmeticRealizationPartIII; press in GlobalAndLocalRegisters; stages in PressureLawsAndTaggedPacketsPartV; theaters in SimultaneousArithmeticRealization and rolling theaters in its Part II; marks, dyes, paints and registers in InterpolationAtRetainedPlaces.)

## N01 — The contract line for RestrictionSpacesOfStationsPartV §1.1 lists "W(K_p, 8) = Fl", which that roadmap states in its 2.9(a)

In the design of RestrictionSpacesOfStationsPartV that could be read here (its submission), 1.1 defines K_p, 1.2(b) has crates_(K_p) = Fl, and the walls W(j, r) with W(K_p, 8) = Fl are 2.9(a). The route of 3.14 cites both sections, so no edge is wrong; only the parenthesis under "From TauCetiRoadmap.RestrictionSpacesOfStationsPartV" misplaces the identity.

## N02 — The end goal names RankAndOrderOfVanishing's joint statement and upper bound without their sections

The filed "Why it matters" (board issue 41565) cites RankAndOrderOfVanishing §5.3 (the arithmetic joint statement) and §6.1 (the upper bound); both headings exist at that roadmap's open head. The Summary and "Downstream consumers" describe them in words. Adding "(RankAndOrderOfVanishing §§5.3 and 6.1)" in "Downstream consumers" would let a reader land on them; in the Summary the words suffice.

## N03 — One `*Needs:*` line serves the boat clauses 3.12(a)–(c) and the pure linear algebra 3.12(d)–(g)

The Dependencies paragraph of Layer 3 already says that (f) and (g) need Mathlib only; (d) and (e) need only HyperfiniteLengthCategoriesPartIII 2.4, 3.12 and 3.13. Saying so on the Needs line of 3.12 ("(d), (e): the three HyperfiniteLengthCategoriesPartIII items only") would let 3.12(d), (e) be built before Layer 2. Optional.

## Verified sound

Counts: 2 Lean declarations read (the whole file, 61 lines); 31 sections with all their lettered clauses read (the whole README, 1143 lines); 9 locators into the two manuscripts verified against their text, and 1 library file (the only one in the sources cache); 51 Checks and 5 "Conventions with witnesses" recomputed; 254 supplier citations on the 31 `*Needs:*` lines checked for existence of the section, 70 distinct supplier sections opened (36 read with the use recomputed, 34 checked for the objects used); 11 Mathlib and 1 Tau Ceti declaration names opened at the pins, and 9 homonyms in other roadmaps located.

Filed text: 31 sections compared (§§1–31 of board issue 41565, with its Scope, Statuses, Owned elsewhere, Notation, Why and Known sources paragraphs); departures: none. Every filed statement is carried with its hypotheses, clause letters, field numbers (1)–(20) and status (T1, T2, "T1 given …" as filed for §§16, 17, 19, 24, 31). The Fair⁰ forms, 1.2(d), 1.4(b), 2.5(c), 3.12(f), (g), 5.31(b), (c) are additions; the filed Fair(z) forms stay targets beside them (Conventions, line 47), and each addition was recomputed (table below). The filed short citations (Part I §8, HLC III §12(d), …) are followed to the ids those texts carry now (RestrictionSpacesOfStations §2.8, HyperfiniteLengthCategoriesPartIII §3.12, …; PressureLawsAndTaggedPacketsPartIII §§7, 8 to §§3.7, 3.8); none is re-pointed to another roadmap. The line numbers of library files in the filed Source lines are replaced by declaration names, as the rules on locators require. The end goal of the filed "Why" is in the Summary in the README's own words.

Dependency check, as run: `depcheck: 140 roadmaps, 698 edges, 0 problem(s)` (no UPWARD, CYCLE or `moved:` line). Section check, as run: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3)`; `sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Neither check sees the eight family suppliers (they are not on main nor in an open roadmap pull request): see `## Not verifiable`.

The pull request changes only this package's folder (README.md, Suggested.lean, additions.json with no addition, metadata.toml, sources.toml, one report). No `gap:` token, no "must provide", no pull-request number, no process narrative, no `lemma`, no `set_option`, no machine path, no source line number in README or Lean file. A mechanical comparison of every signed supplier citation in each section's statement and route with that section's Needs line found none missing (the one hit, RestrictionSpacesOfStationsPartII §3.15 in 4.22, stands in a Comparison line, not a route).

### Suggested.lean: the declarations

| declaration | context | README | values computed | result |
| --- | --- | --- | --- | --- |
| `range_prod_eq_ker_coprod_neg` | no section variables; all binders in the signature; `Ring R`, four `AddCommGroup`/`Module` | 3.12(f), same hypotheses and conclusion | ⊆: a(f x) − b(g x) = 0 by `hcomm`. ⊇: for a y = b z take y = f x; z − g x ∈ ker b ≤ g(ker f), so z − g x = g x′ with f x′ = 0 and (f, g)(x + x′) = (y, z). Controls: X = 0, Y = K, Z = V = 0 (f not onto): range 0, kernel K × 0, hypothesis `hf` fails as it must. X = Y = V = 0, Z = K, b = 0: `hker` fails (K ⊄ 0), range 0 ≠ 0 × K. R = ℤ, all ℤ, f = g = id, a = b = 2: both sides the diagonal. Zero ring: all modules trivial, both sides ⊥. Noncommutative R: `coprod` and `-b` are defined over any ring; nothing uses commutativity | true as typed; README generality = Lean's |
| `finrank_add_finrank_le_of_retract` | no section variables; `DivisionRing K`, `FiniteDimensional K Y` only | 3.12(g), same | every z = g(b y) = f(a(r y)) + g(b y − i(a(r y))), and r(b y − i a r y) = a r y − a r y = 0, so Z = range(f∘a) + g(ker r); dim ker r = dim Y − dim X as r∘i = id. Controls: X = K, Y = Z = K², i = (x, 0), r = y₁, a = b = id, g = id: 3 ≤ 2 + 1, equality. a = 0, b = swap (so r∘b ≠ a∘r): 3 > 2 + 0, the inequality fails without `hrb`. X = 0: reads dim Z ≤ dim Y, true as g∘b is onto. Y = 0: X = Z = 0, 0 ≤ 0. `finrank` junk value: X ↪ Y and Y ↠ Z make all three finite-dimensional, so no junk 0 enters | true as typed; README generality = Lean's |

Neither statement is in the pinned libraries: Mathlib's `LinearMap.range_prod_le` (LinearAlgebra/Prod.lean) is an inclusion into a product of ranges and `LinearMap.range_prod_eq` needs ker f ⊔ ker g = ⊤; Tau Ceti's LinearAlgebra/Prod/FiberProduct.lean (read through its symmetry and associativity sections, and its list of main results) has no identification of a range with ker (a.coprod (−b)), and `Submodule.range_prod_eq_relComp_range` (LinearAlgebra/Submodule/Relation/Basic.lean) is about composites of relations. The Mathlib names the README cites exist at the pin: `Filter.Eventually.of_forall`, `Filter.Eventually.and`, `Filter.Eventually.mono`, `Filter.eventually_and` (Order/Filter/Basic.lean), `LinearMap.range_prod_le`, `LinearMap.range_prod_eq`, `LinearMap.finrank_range_add_finrank_ker` (stated for a ring with `HasRankNullity`, as the contract says), `Submodule.finrank_add_le_finrank_add_finrank` (division ring), `Submodule.finrank_map_le`, `FiniteDimensional.of_injective`, `FiniteDimensional.of_surjective`; and `LinearMap.map_prodComm_ker_coprod_neg` in Tau Ceti. The elaborated types of both declarations were compared with the README statements; no binder is lost (there is no `variable` block).

Headline theorems (README lines 9–12): Regatta (1.4, 5.31), drawing (2.11(a)), dimension is volume (2.6(b), (c)), free hulls (5.24(a)). None is statable at the pins: boats, plates, lands, length categories, R_G and PrismAPI are in neither pinned library (grep for the carriers found none). The module docstring names all four as not statable with the missing carriers. No statable headline is absent.

### The adversarial pass

One row per section; "values" are what was recomputed here. Supplier facts used are those opened in the citation table below.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 boats; Check (germ ⊥) | germ = ⊥ | every "eventually" true; with field (12) hot(X) = master(p) for all X ≥ Fl, then (10), (11), (8) force vol(Fl, O^Λ) ≈ 0 | Check true; consistent with the third Check of 1.2 | none |
| 1.2 fields, (a)–(d) | X = Fl in (12); pair (x − y, y) in (14); X = Y in (c); the colouring n ↦ 2, 3 on ℕ, cofinite; zero colouring | (a) 0 ∈ hot(Fl) = ⊥ gives color(0) ∈ Fl eventually. (c) (Y ⊓ O)/(X ⊓ O) → Y/X is onto iff Y ≤ X + (Y ⊓ O) = Y ⊓ (X + O), i.e. iff Y ≤ X ⊔ O: the hypothesis used. X = Y: 0 ≈ vol(X, X) = 0. Colouring: frequently in 2ℤ and 3ℤ, never in 6ℤ; eventually in neither | true; Checks true | none |
| 1.3 hoisting | h the printing of z; pages of RestrictionSpacesOfStationsPartII §§3.8, 3.9, 5.19(a) read clause by clause | their clauses name only unit, V, v, den, height, ev, br, vx, resX (and ver = br∘vert): among the seven kept operations; 27 − 7 = 20 other fields | true | none |
| 1.4 Regatta, Regatta⁰ | against the library's `Regatta` (OAI26lib lines 22–25) | ∀ boat, Fair → ∃ printing, Pages ∧ Gauges ∧ ∃ air, AirPage: identical quantifier order | (a) as the library; (b) follows since Fair ⇒ Fair⁰ | none |
| 2.5 hues and tints, (c) | F = ⊥; r = 0; pens (y, 0) and (x, 0) on ℚ², vector (0, 1); the colouring 2, 3 | ⊥: every hue holds, laws hold. r = 0: both sides of the pull law true. (rt)(0, 1) = r(0, 0) = 0, t(r(0, 1)) = t(1, 0) = (1, 0). Subgroup: 0 by `of_forall`, sums by `and` + `mono`; the tint law needs φ additive, which (c) assumes | true | none |
| 2.6 stages, fits, models | subspaces of k³, hot K = ⟨e₁⟩, hot L = ⟨e₁, e₂⟩ | (⟨e₂⟩, 0), (⟨e₁ + e₂⟩, 0), theater: num ⊓ hot K = den, num ⊔ hot K = hot L, dim 1 = 2 − 1. (⟨e₁⟩, ⟨e₁⟩): fit, join ⟨e₁⟩ ≠ hot L, dim 0 < 1. Variant den = hot K excludes (⟨e₂⟩, 0). dim num − dim(num ⊓ hot K) = dim(num ⊔ hot K) − dim hot K (modular law) | true; the three Checks true | none |
| 2.7 marks and tiles | N = K, N = L in a theater; S = ⊤, V = ⊥ and reversed; M ≥ L | tile at K: (hot L ⊓ hot K) ⊔ den = hot K = den = ⊥; at L: hot L = ⊤. leak(⊤, ⊥) = dim X ≈ vol(K, L); leak(⊥, ⊤) = 0 = vol(L, K). M ≥ L: V = ⊤, both sides 0. Join: dim(S ⊔ V) = leak(S, V) + dim V ≈ vol(M, N) + vol(K, M) = vol(K, N ⊔ M). sub and quo: the four conditions of a fit recomputed | true | none |
| 2.8 images, rolls, tightening | W = tile(Y, P ⊔ r_*N); W = ⊥; M = L in (c); i = 2, 4 | (a) vol(P ⊔ r_*N, r_*N) = 0 gives V ≤ W; at ⊥, dim V ≈ vol(P, P ⊔ r_*N); r_*N ≤ Q so the criterion applies. (c) num ⊓ hot(K ⊓ M) = den ⊓ hot M = den; vol(K ⊓ M, M) = vol(K, K ⊔ M). M = L returns [K, L] | true | none |
| 2.9 paints, plots | each bullet of (a); r, t on ℚ² | zero map: view y = 0 gives y ∈ den ≤ hot N. Identity: x − y ∈ den = num ⊓ hot K. Quotient map: needs quo(Y, V) to fit [N, P], as stated. (c): field (18) at the zone of S, then uniqueness of views modulo K. (rt)(0, 1) = 0 ≠ (tr)(0, 1) = (1, 0) | true | none |
| 2.10 first projection | X the floor of the twin, L = O^Λ | hotPair(X): val(dim/unit) ≈ vol(Fl, Fl) = 0, so ⊥; hot(O^Λ) = master(p); onto only if master(p) = ⊥; left_*(X ⊓ O) ≤ Fl ≠ O^Λ: hypothesis of (b) fails | true; Check true | none |
| 2.11 drawing | r = 0; the variant (r∘right − left)^*(P); p off the menu | r = 0: Hue(dyeHot y, P), y ∈ num Y ⊓ hot P = den Y, draw = 0. Variant at r = 0: left coordinate in P, no condition on y. Totality: r_c(v) = a + b, zip(v, b) ∈ scr ⊓ left^*(L) ⊓ O | true | none |
| 3.12(a)–(e) | (ℤ/p²)^m; Nakayama of RestrictionSpacesOfStations §2.9(c) with U = ⊤, V = range f | (a) dim rollIm(B′/2) = dim X/2 = (B′ − B′/2)m, the one-time criterion of §2.9(d) at s = B′/2 with ρ_B′ = 0 and dim = B′m. Classical: length of p·M is m = 2m/2. (c) P ⊔ L = M ⊔ U^dN ⊔ L = N; dim(S ⊔ range f) = leak(⊤, S) + dim S = dim ⊤ | true | none |
| 3.13 Rainbow | p = 2, a = 1, b = 4; a = 1, l = 2, r = 4 | wrap: Fog(1, 4) ≤ total mass ≤ (1 + err) log 2 < log 4. log 4 − log 2 = log 2. bow(a, l)·bow(l, r) = 0 needs r ≤ a·p | true | none |
| 3.14 sections as stages | x = bar/2; tightening at M = stock | 2B·unit·res(bar/2) = B²·unit. W(j, 6) ⊓ stock = rim(j) and W(j, 6) ⊔ W(K_p, 2) = W(j, 2), the two hypotheses of 2.8(c) | true | none |
| 3.15 digit maps | b = a·p; b = a; the render's pen condition | mass unit·res x, B·unit·res x = dim Vy; mass 0. tailstock = Fl ⊔ U^(6)O ≤ rim(j) = Fl ⊔ U^(2)(p^jO ⊔ U^(4)O). κ·log p = bar·x ≈ val(dim/unit) | true | none |
| 3.16 tides | dim Y − rank = 3B·unit/2, ε = 1; x a width, y = x + val ε | B·unit < 3B·unit/2. y moderate at d, so a width; y ≤ bar by RestrictionSpacesOfStationsPartV §2.9(b). The six hypotheses of 3.12(d) matched to 3.15(c) one by one | true | none |
| 4.17 hulls, sails | t = s; sizes | clip at t = s: pen 1 between one model, identity by uniqueness. 2·bar·μ_s against bar·μ_s (gust of 8 beats against the strokes 2 and 6) | true | none |
| 4.18 carries | e = 0; product order | powMat(p, 0) = 1, vertical(p, 1) = 1, rowPower = carry of 1 = id; pen poem(A)·poem(A′), A′ first | true | none |
| 4.19 launches | s not live; the two pen conditions | Φ fails, zero maps. Fl ≤ U^(8)plain, O ≤ plain; tailstock ≤ U^(6)plain, stock ≤ U^(2)plain | true | none |
| 4.20 trays, pours | a = unwind(p, q, canon), p = ϖ and p ≠ ϖ; a = canon, p = ϖ | dep(twist(canon, −q)) = 0 + res(fare(ϖ, q)ν_s) = c(p); 3B/2·res μ_s + c − c. Kernel: winch·U^(6)B = U^(4)(winch·bowtop), with baseboard below by safety. (2B − B/2)m − (2B − 3B/2)m = Bm. The five pairs against TrayPage (8), (12), (11), (14), (13), the sixth against AirPage (7): matched clause by clause | true | none |
| 4.21 radar | cell (s.a, s.b) | muOn = s.t·log(s.b/s.a) = μ_s; rank B·unit·res μ_s = dim hull; b ≤ 2a ≤ a·p | true | none |
| 4.22 node | k = 1, p = 2, band (1, 2), t = 1 | ν_t = (1/2)(1 − 1/2) = 1/4; dim = unit·res(log 2/4); agrees with the node length of OAI26TSF Example 16.7 (t t′ p^(−d) log p ∫ ds/s²) | true | none |
| 4.23 stencil | count against RestrictionSpacesOfStationsPartII §2.7 | 4 + 3 + 6 + 5 + 2 = 20 fields, each of the type §2.7 gives (tray a subobject of Y₂, pour from the tray to Y(s, p, m), beam with two families, cut from Vy(x) to Vy(b)) | true | none |
| 5.24 free hulls | a = b; e = 0 | B·res μ_s − 0; fare(p, 0) = 0, range ⊤. range of the change: stern(b) ⊔ bowtop(a) = bowtop(a) | true | none |
| 5.25 flight and hot pages | the 23 clauses of §3.11 | each clause set beside the section the table names; (18): hull of a slot that is not live is stageY(p, μ_s), object Vy(μ_s, p); (21)–(23): cost = unit·dep | table correct | none |
| 5.26 tray page | the 14 clauses of §3.12; wide x | 2B·unit·(res x − res μ_s) on both sides | table correct | none |
| 5.27 digit page | the 13 clauses of §3.14; res h ≤ 0 | both levels ⊤; (12), (13) are 5.27(b), (c) with b, e for y, j | table correct | none |
| 5.28 masks, air, edges | AirPage (1)–(9) of §5.19(c) | (1) is (b) read through the preimage; (7) the sixth pair of 4.20(d) | table correct | none |
| 5.29 lens page | the 12 clauses of §3.15; h₋, h_w ≤ 0 | h₊, h₋, h_w are the three roll times of clauses (6), (7), (10); the pulse conditions are those of RestrictionSpacesOfStationsPartV §4.19(c) | table correct | none |
| 5.30 gauges | e = 0 | trim = 1, sail of the pen 1 at (sep, sep) = clipHull(s, s, p, sep) = id | true | none |
| 5.31 headline | the nine classes of Pages (§3.16(a)) | Section, Cold (1.3), Flight, Hot (5.25), Tray (5.26), Digit (5.27), Mask, Edge (5.28), Lens (5.29): nine; Gauges 5.30; air 5.28. (c): PrismAPI is a `Prop`-valued class without arguments (OAI26lib line 22) | true | none |
| Conventions with witnesses | all five | as in the rows of 1.2, 2.5, 2.7, 2.6 and RestrictionSpacesOfStations §2.8(a) (ρ_t = id for t ≤ 0) | true | none |

### Supplier citations

Where each supplier was read: RestrictionSpacesOfStations, its Part II and HyperfiniteLengthCategories with its Parts II and III in their designs on the board (`packages/<Name>/design/README.md`); RestrictionSpacesOfStationsPartIII and PartIV in their designs and again in their packages on the board (commits 5ff4196 and caed0c8, same ids and clauses); RestrictionSpacesOfStationsPartV in the design submitted on the board (commit 2ff0d98; the later head of that design was not available here); PressureLawsAndTaggedPacketsPartIII at the head of its open pull request (2c122f3). "read" means the section's statement was read in full and the use recomputed; "located" means the objects named were found in that section's statement and the use not recomputed. In the table, "found: yes" means found in the text named here for that supplier, and the note (what the section states that is used) is given at the first row of each supplier section and holds for its later rows.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations 1.7 | yes | yes (located) | station parameters: lanes, menu, the prime q, sharp, roomy |
| 1.1 | RestrictionSpacesOfStationsPartII 1.4 | yes | yes (read) | chassis, red₂, lane wire, track, V, V₂, film = Im_(B/2)(V₂), Vy, proj; free of bar 2B and B |
| 1.1 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes (read) | 27 operations (7 + 20), plates, Flies and the derived operations, mask, Pairing |
| 1.1 | RestrictionSpacesOfStationsPartV 1.1 | yes | yes (located) | chips, cells, K_p |
| 1.1 | RestrictionSpacesOfStationsPartV 1.2 | yes | yes (read) | lands as families of submodules, O^I, crates, Fl; (b) modular lattice, closed under 0, +, −, crates_(K_p) = Fl |
| 1.1 | RestrictionSpacesOfStationsPartV 2.9 | yes | yes (read) | walls, raise, stock, tailstock, rim, Strip, Digits, prune, place flags, bows, twin, zip; (a) the wall identities; (b) every width satisfies Strip, vol(W(j, 8), O^L) ≈ 2·bar·x |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes | yes (located) | legality |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.1 | yes | yes (located) | precisions |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | yes | yes (located) | signatures, product wires, fst |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.5 | yes | yes (located) | pins, pair |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.6 | yes | yes (located) | zones and their lattice |
| 1.2 | RestrictionSpacesOfStations 1.6 | yes | yes (read) | slots, μ = t·log(b/a), ν = t(1/a − 1/b), the order, cells, μ_s(l, r) |
| 1.2 | RestrictionSpacesOfStations 1.7 | yes | yes (located) |  |
| 1.2 | RestrictionSpacesOfStations 2.8 | yes | yes (read) | ρ_t = id for t ≤ 0, additivity, zones stable, the Galois connection, leak(ρ_t U, V) = leak(U, ρ_t⁻¹V), Im_t |
| 1.2 | RestrictionSpacesOfStations 5.18 | yes | yes (read) | (a) dim red_p(U) = active(p)·dim U, red_p(0) = 0, monotone |
| 1.2 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes (read) | widths (≥ 0, moderate at d), wide, live, floorWide, slotCap, loft; μ_s < floorWide for live s |
| 1.2 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes (located) | vertical, atPrime, powMat, fare, load, OK, OkLocal, Pass, CheapB, asHigh, step |
| 1.2 | RestrictionSpacesOfStationsPartII 1.4 | yes | yes (read) |  |
| 1.2 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes (read) |  |
| 1.2 | RestrictionSpacesOfStationsPartII 3.8 | yes | yes (read) | SectionPage (1)–(5); (2) dim V(x) = unit·res x for widths |
| 1.2 | RestrictionSpacesOfStationsPartII 3.9 | yes | yes (read) | ColdPage (1)–(7) |
| 1.2 | RestrictionSpacesOfStationsPartII 3.13 | yes | yes (located) | MM, MaskPage |
| 1.2 | RestrictionSpacesOfStationsPartII 5.19 | yes | yes (read) | plus slots, PlusPage (1)–(3), onMiddle, airs, AirPage (1)–(9) |
| 1.2 | RestrictionSpacesOfStationsPartV 1.1 | yes | yes (located) |  |
| 1.2 | RestrictionSpacesOfStationsPartV 1.2 | yes | yes (read) |  |
| 1.2 | RestrictionSpacesOfStationsPartV 1.5 | yes | yes (read) | pulses, beats and plays, pulse(h), rhythm; (c) rhythm(8), (4), (2) beat 2·bar, bar, bar/2 |
| 1.2 | RestrictionSpacesOfStationsPartV 1.6 | yes | yes (read) | density, vol, links; (a) additivity along links; (b) vol(X ⊓ Y, Y) = vol(X, Y) = vol(X, X ⊔ Y), 0 if Y ≤ X |
| 1.2 | RestrictionSpacesOfStationsPartV 2.7 | yes | yes (located) | rods, pens, r^*, r_*; (b) vol(r^*(Y), X) = vol(Y, r_*(X)); (c) time(d) sends every land into itself |
| 1.2 | RestrictionSpacesOfStationsPartV 2.8 | yes | yes (located) | winds; (a) vol(ω·K, ω·L) = vol(K, L); (c) nib(M) keeps X^L for every lattice X, nib(ℓ^e·1) = pen(ℓ^e) |
| 1.2 | RestrictionSpacesOfStationsPartV 2.9 | yes | yes (read) |  |
| 1.2 | RestrictionSpacesOfStationsPartV 3.10 | yes | yes (read) | lit chips, pitch, ghost, B_s(a), plain(s); (b) B_s(a) ⊔ ghost(t) = B_t(a), plain(s) = O^L ⊔ ghost(s), B_s(a.twist e) = p^e·B_s(a) |
| 1.2 | RestrictionSpacesOfStationsPartV 3.16 | yes | yes (located) | Note, poem, Visa, permits |
| 1.2 | HyperfiniteLengthCategories 3.6 | yes | yes (located) | internal maps and predicates, ℕˢ, ℤˢ |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes (located) | ≤ₐ, =ₐ |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes (read) | (a) x = y iff val x =ₐ val y, x ≤ y iff val x ≤ₐ val y; (b) res, res∘val = id, res commutes with the operations |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.5 | yes | yes (located) |  |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes (read) | (b) U ≤ V with dim V ≤ dim U gives U = V; (c) rank–nullity; (d) the modular law |
| 1.3 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes (read) |  |
| 1.3 | RestrictionSpacesOfStationsPartII 3.8 | yes | yes (read) |  |
| 1.3 | RestrictionSpacesOfStationsPartII 3.9 | yes | yes (read) |  |
| 1.3 | RestrictionSpacesOfStationsPartII 5.19 | yes | yes (read) |  |
| 1.4 | RestrictionSpacesOfStationsPartII 3.16 | yes | yes (read) | (a) Pages = the nine classes of 3.8–3.15 |
| 1.4 | RestrictionSpacesOfStationsPartII 4.18 | yes | yes (located) | tensor units, intSquare, fromInt, HasOrder, spin, Gauges (the clause of Gauges itself not recomputed) |
| 1.4 | RestrictionSpacesOfStationsPartII 5.19 | yes | yes (read) |  |
| 2.5 | RestrictionSpacesOfStationsPartV 1.2 | yes | yes (read) |  |
| 2.5 | RestrictionSpacesOfStationsPartV 2.7 | yes | yes (located) |  |
| 2.6 | RestrictionSpacesOfStationsPartV 1.2 | yes | yes (read) |  |
| 2.6 | RestrictionSpacesOfStationsPartV 1.6 | yes | yes (read) |  |
| 2.6 | HyperfiniteLengthCategories 4.9 | yes | yes (located) |  |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes (located) |  |
| 2.6 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes (read) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.6 | yes | yes (located) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes (read) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes (read) | objects (w, num, den), views, subobjects, hull; (c) D(U, V) = dim(U ⊔ V) − dim V |
| 2.7 | RestrictionSpacesOfStationsPartV 1.6 | yes | yes (read) |  |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes (located) |  |
| 2.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes (read) |  |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes (read) |  |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.8 | yes | yes (read) | the leakage D(U, V) = dim U − dim(U ⊓ V) (defined in 2.7, its laws in 2.8) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes (read) |  |
| 2.8 | RestrictionSpacesOfStations 2.8 | yes | yes (read) |  |
| 2.8 | RestrictionSpacesOfStationsPartV 1.5 | yes | yes (read) |  |
| 2.8 | RestrictionSpacesOfStationsPartV 1.6 | yes | yes (read) |  |
| 2.8 | RestrictionSpacesOfStationsPartV 2.7 | yes | yes (located) |  |
| 2.8 | RestrictionSpacesOfStationsPartV 2.8 | yes | yes (located) |  |
| 2.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes (read) |  |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes (read) |  |
| 2.9 | RestrictionSpacesOfStationsPartV 1.6 | yes | yes (read) |  |
| 2.9 | RestrictionSpacesOfStationsPartV 2.7 | yes | yes (located) |  |
| 2.9 | RestrictionSpacesOfStationsPartV 2.9 | yes | yes (read) |  |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes (read) |  |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes (read) | maps, ⟨f, g⟩, copair, images, preimages; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes (located) | subobjects as objects, quotients |
| 2.10 | RestrictionSpacesOfStationsPartV 1.6 | yes | yes (read) |  |
| 2.10 | RestrictionSpacesOfStationsPartV 2.7 | yes | yes (located) |  |
| 2.10 | RestrictionSpacesOfStationsPartV 2.9 | yes | yes (read) |  |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes (read) |  |
| 2.10 | HyperfiniteLengthCategoriesPartIII 1.2 | yes | yes (located) |  |
| 2.10 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes (read) |  |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes (read) |  |
| 2.11 | RestrictionSpacesOfStationsPartV 2.7 | yes | yes (located) |  |
| 2.11 | RestrictionSpacesOfStationsPartV 2.9 | yes | yes (read) |  |
| 2.11 | HyperfiniteLengthCategories 4.11 | yes | yes (located) | closure rules of legality |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.10 | yes | yes (located) | binary products of objects |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes (read) |  |
| 3.12 | RestrictionSpacesOfStations 2.8 | yes | yes (read) |  |
| 3.12 | RestrictionSpacesOfStations 2.9 | yes | yes (read) | free bars; (c) Nakayama in the form with V; (d) the criterion at one time s ∈ (0, B) |
| 3.12 | RestrictionSpacesOfStationsPartV 1.5 | yes | yes (read) |  |
| 3.12 | RestrictionSpacesOfStationsPartV 1.6 | yes | yes (read) |  |
| 3.12 | RestrictionSpacesOfStationsPartV 2.8 | yes | yes (located) |  |
| 3.12 | RestrictionSpacesOfStationsPartV 2.9 | yes | yes (read) |  |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes (read) |  |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.4 | yes | yes (located) | length categories at a scale |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes (read) |  |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes (read) |  |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes (read) | (a) onto iff dim Y ≤ rank f; (c) automorphisms keep dim |
| 3.13 | RestrictionSpacesOfStations 3.11 | yes | yes (read) | projectors (a); radial views on [a, b] (b); rank slice(l, r) = rank P(r) − rank P(l) (c) |
| 3.13 | RestrictionSpacesOfStationsPartV 1.3 | yes | yes (located) | Fog; total mass ≤ (1 + err)·log p (a); the measure of a fog (d) |
| 3.13 | RestrictionSpacesOfStationsPartV 1.4 | yes | yes (located) | integrals over the fog |
| 3.13 | RestrictionSpacesOfStationsPartV 1.6 | yes | yes (read) |  |
| 3.13 | RestrictionSpacesOfStationsPartV 2.9 | yes | yes (read) |  |
| 3.13 | HyperfiniteLengthCategories 3.7 | yes | yes (located) | hyper arithmetic, log on ℝˢ |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes (located) | scales, moderate, tiny |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes (read) |  |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes (read) |  |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes (read) |  |
| 3.14 | RestrictionSpacesOfStations 2.8 | yes | yes (read) |  |
| 3.14 | RestrictionSpacesOfStations 5.17 | yes | yes (read) | (a) red_p(U) a free bar of the depth and mass dim U for p in the labels |
| 3.14 | RestrictionSpacesOfStations 5.18 | yes | yes (read) |  |
| 3.14 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes (located) |  |
| 3.14 | RestrictionSpacesOfStationsPartII 1.4 | yes | yes (read) |  |
| 3.14 | RestrictionSpacesOfStationsPartV 1.1 | yes | yes (located) |  |
| 3.14 | RestrictionSpacesOfStationsPartV 1.5 | yes | yes (read) |  |
| 3.14 | RestrictionSpacesOfStationsPartV 2.9 | yes | yes (read) |  |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes (read) |  |
| 3.15 | RestrictionSpacesOfStations 2.8 | yes | yes (read) |  |
| 3.15 | RestrictionSpacesOfStations 2.9 | yes | yes (read) |  |
| 3.15 | RestrictionSpacesOfStations 3.11 | yes | yes (read) |  |
| 3.15 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes (located) |  |
| 3.15 | RestrictionSpacesOfStationsPartII 1.4 | yes | yes (read) |  |
| 3.15 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes (read) |  |
| 3.15 | RestrictionSpacesOfStationsPartIII 1.3 | yes | yes (read) | (a) vy₂ acts on views by track(A); (d) V₂, Vy free for widths, vy = crop(vy₂, B/2, B) |
| 3.15 | RestrictionSpacesOfStationsPartV 1.5 | yes | yes (read) |  |
| 3.15 | RestrictionSpacesOfStationsPartV 1.6 | yes | yes (read) |  |
| 3.15 | RestrictionSpacesOfStationsPartV 2.8 | yes | yes (located) |  |
| 3.15 | RestrictionSpacesOfStationsPartV 2.9 | yes | yes (read) |  |
| 3.16 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes (read) |  |
| 3.16 | RestrictionSpacesOfStationsPartII 1.4 | yes | yes (read) |  |
| 3.16 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes (read) |  |
| 3.16 | RestrictionSpacesOfStationsPartV 1.5 | yes | yes (read) |  |
| 3.16 | RestrictionSpacesOfStationsPartV 2.8 | yes | yes (located) |  |
| 3.16 | RestrictionSpacesOfStationsPartV 2.9 | yes | yes (read) |  |
| 3.16 | RestrictionSpacesOfStationsPartV 3.10 | yes | yes (read) |  |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes (located) |  |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes (read) |  |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes (read) |  |
| 4.17 | RestrictionSpacesOfStations 1.6 | yes | yes (read) |  |
| 4.17 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes (read) |  |
| 4.17 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes (located) | modes, twist, canon, sep, flag, valid, notch |
| 4.17 | RestrictionSpacesOfStationsPartV 2.8 | yes | yes (located) |  |
| 4.17 | RestrictionSpacesOfStationsPartV 3.10 | yes | yes (read) |  |
| 4.17 | RestrictionSpacesOfStationsPartV 3.13 | yes | yes (located) | debt, drag, light, stow, dep; (d) dep(canon) = 0 and the twist law, with its sign |
| 4.17 | RestrictionSpacesOfStationsPartV 3.14 | yes | yes (located) | ask; (f) the strokes inward, Fl ≤ U^(8)·plain(s), ghost(s) ≤ K gives plain(s) ≤ K ⊔ O^L |
| 4.17 | RestrictionSpacesOfStationsPartV 1.5 | yes | yes (read) |  |
| 4.17 | RestrictionSpacesOfStationsPartV 3.12 | yes | yes (read) | (c) vol(U^d·B_s(a), B_s(a)) ≈ h·μ_s, debt(p^e·B_s(a), B_s(a)) ≈ fare(p, e)·ν_s |
| 4.18 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes (located) |  |
| 4.18 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes (located) |  |
| 4.18 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes (read) |  |
| 4.18 | RestrictionSpacesOfStationsPartV 2.8 | yes | yes (located) |  |
| 4.18 | RestrictionSpacesOfStationsPartV 2.9 | yes | yes (read) |  |
| 4.18 | RestrictionSpacesOfStationsPartV 3.10 | yes | yes (read) |  |
| 4.18 | RestrictionSpacesOfStationsPartV 3.14 | yes | yes (located) |  |
| 4.18 | RestrictionSpacesOfStationsPartV 3.16 | yes | yes (located) |  |
| 4.19 | RestrictionSpacesOfStations 5.18 | yes | yes (read) |  |
| 4.19 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes (read) |  |
| 4.19 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes (located) |  |
| 4.19 | RestrictionSpacesOfStationsPartII 1.4 | yes | yes (read) |  |
| 4.19 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes (read) |  |
| 4.19 | RestrictionSpacesOfStationsPartV 3.10 | yes | yes (read) |  |
| 4.19 | RestrictionSpacesOfStationsPartV 3.14 | yes | yes (located) |  |
| 4.20 | RestrictionSpacesOfStations 1.7 | yes | yes (located) |  |
| 4.20 | RestrictionSpacesOfStations 2.8 | yes | yes (read) |  |
| 4.20 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes (located) |  |
| 4.20 | RestrictionSpacesOfStationsPartII 1.4 | yes | yes (read) |  |
| 4.20 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes (located) |  |
| 4.20 | RestrictionSpacesOfStationsPartII 3.12 | yes | yes (read) | Seat, unwind, Mounts, TrayPage (1)–(14), EdgePage |
| 4.20 | RestrictionSpacesOfStationsPartV 1.5 | yes | yes (read) |  |
| 4.20 | RestrictionSpacesOfStationsPartV 2.8 | yes | yes (located) |  |
| 4.20 | RestrictionSpacesOfStationsPartV 3.10 | yes | yes (read) |  |
| 4.20 | RestrictionSpacesOfStationsPartV 3.12 | yes | yes (read) |  |
| 4.20 | RestrictionSpacesOfStationsPartV 3.13 | yes | yes (located) |  |
| 4.20 | RestrictionSpacesOfStationsPartV 3.14 | yes | yes (located) |  |
| 4.20 | RestrictionSpacesOfStationsPartV 3.16 | yes | yes (located) |  |
| 4.21 | RestrictionSpacesOfStations 1.6 | yes | yes (read) |  |
| 4.21 | RestrictionSpacesOfStations 3.11 | yes | yes (read) |  |
| 4.21 | RestrictionSpacesOfStationsPartV 1.5 | yes | yes (read) |  |
| 4.21 | RestrictionSpacesOfStationsPartV 2.9 | yes | yes (read) |  |
| 4.21 | RestrictionSpacesOfStationsPartV 3.10 | yes | yes (read) |  |
| 4.21 | RestrictionSpacesOfStationsPartV 3.12 | yes | yes (read) |  |
| 4.21 | RestrictionSpacesOfStationsPartV 3.16 | yes | yes (located) |  |
| 4.22 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes (located) |  |
| 4.22 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes (read) |  |
| 4.22 | RestrictionSpacesOfStationsPartII 3.10 | yes | yes (located) | FlightPage, coherent families |
| 4.22 | RestrictionSpacesOfStationsPartIV 2.7 | yes | yes (read) | forks, the focus, the Chinese remainder clause (b) |
| 4.22 | RestrictionSpacesOfStationsPartIV 5.19 | yes | yes (read) | (c) one map realising a at X and b at Y under PrismAPI |
| 4.22 | RestrictionSpacesOfStationsPartV 2.8 | yes | yes (located) |  |
| 4.22 | RestrictionSpacesOfStationsPartV 3.16 | yes | yes (located) |  |
| 4.22 | RestrictionSpacesOfStationsPartV 4.17 | yes | yes (located) | joint, freejoint, slit |
| 4.22 | RestrictionSpacesOfStationsPartV 4.18 | yes | yes (located) | polaris |
| 4.22 | RestrictionSpacesOfStationsPartV 4.19 | yes | yes (read) | (a)–(c) the pulse conditions used in 5.29 |
| 4.23 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes (read) |  |
| 4.23 | RestrictionSpacesOfStationsPartV 3.13 | yes | yes (located) |  |
| 4.23 | RestrictionSpacesOfStationsPartV 3.16 | yes | yes (located) |  |
| 5.24 | RestrictionSpacesOfStations 2.8 | yes | yes (read) |  |
| 5.24 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes (located) |  |
| 5.24 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes (located) |  |
| 5.24 | RestrictionSpacesOfStationsPartV 1.5 | yes | yes (read) |  |
| 5.24 | RestrictionSpacesOfStationsPartV 2.8 | yes | yes (located) |  |
| 5.24 | RestrictionSpacesOfStationsPartV 3.12 | yes | yes (read) |  |
| 5.24 | RestrictionSpacesOfStationsPartV 3.13 | yes | yes (located) |  |
| 5.24 | RestrictionSpacesOfStationsPartV 3.14 | yes | yes (located) |  |
| 5.24 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes (read) |  |
| 5.25 | RestrictionSpacesOfStationsPartII 3.10 | yes | yes (located) |  |
| 5.25 | RestrictionSpacesOfStationsPartII 3.11 | yes | yes (read) | HotPage (1)–(23), set beside the table of 5.25 |
| 5.25 | RestrictionSpacesOfStationsPartV 3.13 | yes | yes (located) |  |
| 5.25 | RestrictionSpacesOfStationsPartV 3.16 | yes | yes (located) |  |
| 5.26 | RestrictionSpacesOfStations 5.18 | yes | yes (read) |  |
| 5.26 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes (read) |  |
| 5.26 | RestrictionSpacesOfStationsPartII 1.4 | yes | yes (read) |  |
| 5.26 | RestrictionSpacesOfStationsPartII 3.8 | yes | yes (read) |  |
| 5.26 | RestrictionSpacesOfStationsPartII 3.12 | yes | yes (read) |  |
| 5.26 | RestrictionSpacesOfStationsPartIII 1.3 | yes | yes (read) |  |
| 5.26 | RestrictionSpacesOfStationsPartIII 1.5 | yes | yes (read) | (a) ev(s, x) onto for μ_s ≲ x; (d) dim X(s) = unit·res μ_s |
| 5.26 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes (read) |  |
| 5.27 | RestrictionSpacesOfStations 2.8 | yes | yes (read) |  |
| 5.27 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes (located) |  |
| 5.27 | RestrictionSpacesOfStationsPartII 3.14 | yes | yes (read) | DigitPage (1)–(13) |
| 5.27 | RestrictionSpacesOfStationsPartV 1.5 | yes | yes (read) |  |
| 5.27 | RestrictionSpacesOfStationsPartV 2.9 | yes | yes (read) |  |
| 5.27 | RestrictionSpacesOfStationsPartV 3.10 | yes | yes (read) |  |
| 5.27 | RestrictionSpacesOfStationsPartV 3.14 | yes | yes (located) |  |
| 5.27 | RestrictionSpacesOfStationsPartV 3.15 | yes | yes (located) | grids |
| 5.28 | RestrictionSpacesOfStations 5.18 | yes | yes (read) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes (read) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes (located) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 1.4 | yes | yes (read) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 3.12 | yes | yes (read) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 3.13 | yes | yes (located) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 5.19 | yes | yes (read) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 5.20 | yes | yes (located) | drips |
| 5.28 | RestrictionSpacesOfStationsPartV 3.10 | yes | yes (read) |  |
| 5.28 | RestrictionSpacesOfStationsPartV 3.14 | yes | yes (located) |  |
| 5.28 | RestrictionSpacesOfStationsPartV 3.15 | yes | yes (located) |  |
| 5.28 | RestrictionSpacesOfStationsPartV 3.16 | yes | yes (located) |  |
| 5.29 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes (read) |  |
| 5.29 | RestrictionSpacesOfStationsPartII 3.15 | yes | yes (read) | LensPage (1)–(12) |
| 5.29 | RestrictionSpacesOfStationsPartV 1.5 | yes | yes (read) |  |
| 5.29 | RestrictionSpacesOfStationsPartV 3.14 | yes | yes (located) |  |
| 5.29 | RestrictionSpacesOfStationsPartV 4.17 | yes | yes (located) |  |
| 5.29 | RestrictionSpacesOfStationsPartV 4.19 | yes | yes (read) |  |
| 5.30 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes (located) |  |
| 5.30 | RestrictionSpacesOfStationsPartII 4.17 | yes | yes (located) | tailY(s, p, m, i) = ker resY(s, notch(s, i), p, m) |
| 5.30 | RestrictionSpacesOfStationsPartII 4.18 | yes | yes (located) |  |
| 5.30 | RestrictionSpacesOfStationsPartV 3.10 | yes | yes (read) |  |
| 5.30 | RestrictionSpacesOfStationsPartV 4.20 | yes | yes (located) | trim |
| 5.30 | HyperfiniteLengthCategories 2.4 | yes | yes (located) | (c) internal types at every universe level u; the lowest is u = 0 |
| 5.30 | HyperfiniteLengthCategories 3.6 | yes | yes (located) |  |
| 5.30 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes (read) |  |
| 5.30 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes (read) |  |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes (read) | Witt prisms; PrismAPI defined as a conjunction (a proposition) |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes (read) | the statement "PrismAPI holds" |
| 5.31 | RestrictionSpacesOfStationsPartII 3.16 | yes | yes (read) |  |
| 5.31 | RestrictionSpacesOfStationsPartII 4.18 | yes | yes (located) |  |
| 5.31 | RestrictionSpacesOfStationsPartII 5.19 | yes | yes (read) |  |

## Not verifiable

- **The library's proofs behind the T2 routes, and the library locators other than Basin/Regatta.lean.** The sources cache holds one file of OAI26lib (Basin/Regatta.lean, 23 lines); the other 59 files the README locates (Fair.lean with the twenty fields, the Rect folders) could not be opened, and the sources service declined the repository's raw host without a licence class a reviewer may not name. So the declaration names in 30 of the 31 Locators lines, the order of steps in the T2 routes (3.14(b), (c), 3.15, 3.16(b), 4.17(a), (b), 4.18–4.22, 5.24(a), (b), (d), 5.25–5.30) and the correspondence of the fields (1)–(20) with the library's `Fair` were checked only against the filed text (board issue 41565), with which they agree clause by clause.
- **That no library proof uses the plus page.** Fair⁰(z) drops PlusPage(z), and the README states Layers 2–5 under it. No route written in the README uses a clause of PlusPage (checked: the plus slots of field (19) and 5.28(b) use the definition in RestrictionSpacesOfStationsPartII §5.19(a) only), and RestrictionSpacesOfStationsPartII §5.19 says the plus page is "carried and not used" on a fair boat; but for the T2 sections the proof is the library's, whose declarations take the class `Fair`, and whether one of them projects a plus field could not be read.
- **The supplier sections against texts on main.** None of RestrictionSpacesOfStations and its Parts II–V and HyperfiniteLengthCategories and its Parts II and III is on main or in an open roadmap pull request; they were read as board designs and packages (above). RestrictionSpacesOfStationsPartV was read at its submitted design, not at its current head. The dependency check and the section check pass because they do not see these eight; an earlier repair settled this as a question of the merge order, not of this package, and the reason still holds for RestrictionSpacesOfStationsPartV, the one of the eight that the merge order does not list.
- **Supplier statements located but not recomputed** (34 sections, marked "located" in the table): in particular the gauge clause of RestrictionSpacesOfStationsPartII §4.18 behind 5.30(c), the laws of Visa (RestrictionSpacesOfStationsPartV §3.16) behind the flight page in 5.25, and the bounds of RestrictionSpacesOfStationsPartV §§3.14, 3.15 and 4.17–4.20 behind 5.24(c), (d), 5.27 and 5.29.
- **The claims about InterpolationAtRetainedPlaces and its Parts II–V** in "Downstream consumers" (which part proves Fair(z), which cites which section): these roadmaps have filed texts only; the filed text of InterpolationAtRetainedPlaces does name the fairness hypothesis of this roadmap as what it discharges, and the rest was not compared part by part.

## Copyright, licences and scope

Wording. Nine passages were set beside their sources: the comparison sentences of 1.1 (OAI26TSF Definition 16.8, line 21941), 1.2 (Section 15.1.5, line 20056), 1.4 (Theorem 16.10, line 22020; Definition 16.11, line 22058; OAI26BSD Theorem 3.34, line 2555), 4.17 (16.1.5, line 21940), 4.20 (16.1.6, line 21977), 4.22 (Example 16.7, line 21928), the consumer sentence on Theorem 15.1 (line 19906), and the statement 1.4(a) beside OAI26lib lines 20–25. The longest run of shared consecutive words is four ("a sufficiently tall rectangle", 4.20 against OAI26TSF line 21983), a term; 1.4(a) is the library's definition in mathematical prose, which can be written in one way. The docstrings of `Suggested.lean` have no source. Printed page numbers agree with the page heads of the extraction (pp. 399, 402, 439–442 of OAI26TSF; p. 53 of OAI26BSD).

Arrangement. All 31 Locators lines cite OAI26lib; OAI26TSF appears in seven comparison lines and OAI26BSD in one. The library's folder listing is not in the cache. From the README's own locators: Layer 1 draws on the folder Basin; Layer 2 on Engine with files of Deck, Vessel and Lens; Layer 3 on Vessel, Lens, Deck; Layer 4 on Vessel, Mail, Lens, Install; Layer 5 on Vessel, Lens, Install, Mail, Compass. The five layers do not map one to one onto the library's seven folders of Rectangle. Inside Layer 2 the sections 2.5, 2.6, 2.7, 2.10 follow one file each of Engine (Dye, Stage, Marks, Project) and 2.8, 2.9, 2.11 two to five files; their order is forced by the Needs lines (2.6 needs 2.5; 2.7 needs 2.6; 2.8 needs 2.7; 2.9 needs 2.8; 2.11 needs 2.9 and 2.10). The sections themselves are those of the filed text, as the rules on the filed text require.

Reuse. The table of 4.23 lists the twenty fields of a printing with the operation that fills each; it is the definition of stencil(z), in the roadmap's own names, not a table taken from a manuscript. The two Lean declarations state nothing of the collection's library (its counterparts are in a length category) and their names are the roadmap's.

Source independence: 9 passages compared with 3 sources, none shared beyond a four-word term; largest share OAI26lib, 31 of 31 Locators lines (OAI26TSF in 7 comparison lines, OAI26BSD in 1); contents compared with OAI26lib only through the file names the README cites, its folder listing and 59 of its 60 cited files not being readable here: independent as far as tested (layers do not match its folders; the order inside Layer 2 is forced by the Needs lines).

Research link: The headline (1.4, 5.31) is what the collection's theorem on interpolation at retained places (OpenAI 2026, OAI26TSF Theorem 15.1) uses to build raw stations, towards its statements on ranks of elliptic curves over ℚ and finiteness of Ш (OpenAI 2026, OAI26BSD, OAI26TSF). Rests on the README's Summary and the two manuscripts read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: boats, fairness and Regatta are carried by the unrefereed OpenAI collection github.com/openai/math (`Regatta` read). Field: mathematics. Authors OpenAI; none matches the pull request's author.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib has the largest share of the locators (31 of 31 Locators lines); only its file Basin/Regatta.lean is in the sources cache, so wording and arrangement were not checked against the other 59 cited files or its folder listing.
- **Licence.** The README restates, section by section, definitions and theorems of the formal library openai/math (lean/OAI, commit 25d68c0; Apache-2.0 per `sources.toml`, machine-written, no copyright line per the filed text): whether that restatement needs an attribution notice is a licence question.
- **Suppliers.** Eight supplier roadmaps exist only on the board; RestrictionSpacesOfStationsPartV is not in the merge order and its design is still under review. The 252 citations of the eight are written without the section sign until those roadmaps are on main (README line 44).
- **A weakened hypothesis.** The README states Layers 2–5 under Fair⁰(z) (no plus page) where the collection's declarations take Fair(z); the filed Fair(z) forms are kept beside them. That the library's proofs do not use the plus page could not be read here (see "Not verifiable").

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a80bb47ac94a42d2cad0e2b8272cd02214229a98", "job": "RT-RestrictionSpacesOfStationsPartVI~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
