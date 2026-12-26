<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45782#issuecomment-8080404706 -->
Red team round 1 pass a (claude) of a80bb47

Verdict: accepted

**Source independence:** 10 passages compared with 3 sources, none shared beyond standard terms of three words; largest share OAI26lib, 31 of 43 locators (71 files); contents compared with OAI26lib's folders: independent, except Layer 1 ↔ the four files of Basin, an order the needs of 1.2 and 1.4 force.

**Research link:** the headline is the term that the interpolation theorem at all retained places (OpenAI 2026, OAI26TSF Theorem 15.1) applies to build raw stations, toward rank equals order of vanishing, the zeros of elliptic L-functions and finiteness of Tate–Shafarevich groups (OpenAI 2026); rests on the README's Summary and OAI26TSF Theorem 15.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the OpenAI collection, whose library states Regatta (Basin/Regatta.lean) and proves it (Rectangle/Install/Bind.lean, both opened). Field: mathematics (arithmetic geometry, formalised). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Three small corrections and three format notes, none blocking. Every statement, route and Check was recomputed; all 254 supplier citations resolve to sections that state what is used; all 9 manuscript locators and all 71 cited library files were opened; the two Lean statements are true as typed and agree with 3.12(f) and (g).

Source independence: 10 passages compared with 3 sources, none shared beyond standard terms of three words; largest share OAI26lib, 31 of 43 locators (71 files); contents compared with OAI26lib's folders: independent, except Layer 1 ↔ the four files of Basin, an order the needs of 1.2 and 1.4 force.

Research link: the headline is the term that the interpolation theorem at all retained places (OpenAI 2026, OAI26TSF Theorem 15.1) applies to build raw stations, toward rank equals order of vanishing, the zeros of elliptic L-functions and finiteness of Tate–Shafarevich groups (OpenAI 2026); rests on the README's Summary and OAI26TSF Theorem 15.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the OpenAI collection, whose library states Regatta (Basin/Regatta.lean) and proves it (Rectangle/Install/Bind.lean, both opened). Field: mathematics (arithmetic geometry, formalised). No cited author matches the pull request's author.

## C01 — The eight family suppliers are cited without the section sign on the needs lines and in the Dependencies paragraphs

A reader of a needs line cannot tell `RestrictionSpacesOfStationsPartV 1.6` from a decimal, and this roadmap has sections with the same numbers (1.1, 1.2, 2.5–2.9, 3.12–3.16, 4.17–4.20), which is the case in which the repository's tools drop an unsigned id. I tested what the tools read today: the dependency check, run with this roadmap placed first in a copy of the merge order, moves it to right after RestrictionSpacesOfStationsPartV and names all nine suppliers, so the roadmap-level edges are read; and every one of the 254 cited ids resolves by hand to a section of the supplier's accepted design (table below). None of the eight suppliers has a content pull request yet, so the signed form cannot resolve. The earlier round settled this as not actionable in the package, and the reason still holds. When the suppliers' READMEs are readable by the tools, write the sign (`RestrictionSpacesOfStationsPartV §1.6`), as the Conventions paragraph on the family's suppliers already announces for the text outside the needs lines.

## C02 — "muOn" is attributed to RestrictionSpacesOfStations §1.6, which does not use the word

The Conventions table (line 35), the supplier contract of RestrictionSpacesOfStations (line 1117) and 4.21(a) (line 727) write muOn(x, y) as if §1.6 defined it. That section writes μ_s(l, r) for the fine length on a cell; muOn is the formal library's name. A reader who searches the supplier for muOn finds nothing, and 4.21 gives no definition (only its first Check shows the value on the whole band). Write μ_s(x, y) in the three places, or say once in the Conventions that muOn(x, y) is the μ_s(x, y) of RestrictionSpacesOfStations §1.6(c).

## C03 — The opening sentence of Layer 4 says each of the twenty hot operations is "a theater or a map drawn from a pen"; three are neither

In the table of 4.23 the field permit is an internal predicate (the visa), cost is the element unit·dep(s, p, a) of R, and tray is the tile basket, a subobject; for a slot that is not live the hot slot is stageY(p, μ_s), not a theater (4.17). No statement depends on the sentence (line 590), but it misdescribes what 4.23 assembles. Would read correctly as "The twenty hot operations of a station: theaters, maps drawn from pens, a tray cut out by a tile, the visa as permit and the depth as cost."

## N01 — Three Checks use 5.24(a) and their needs lines do not say so

The second Check of 4.17 ("as 5.24(a) makes exact"), both Checks of 4.20 and the first Check of 4.21 compare with the free hulls of 5.24(a). The needs lines of 4.17 and 5.24 already mark other items "(for the … Check only)"; the same mark for §5.24 on the needs lines of 4.17, 4.20 and 4.21 would say that these are comparisons and not inputs (5.24 needs 4.17, so an unmarked item would read as a cycle).

## N02 — The module docstring of the Lean file calls its two statements headline theorems

The first paragraph of the docstring of `Suggested.lean` says the file states "the headline theorems of the roadmap that are statable"; the second says, correctly, that what is stated are the two linear facts 3.12(f) and (g), and the README's Summary lists four headlines, none of them statable. Would read consistently as "None of the roadmap's headline theorems is statable at the pins; this file states the two facts of linear algebra of 3.12 in their module forms." The two statements are not padding by the one-tactic probe (no pinned declaration gives either; each needs an element chase, respectively rank–nullity and a sum of two subspaces), so they may stay.

## N03 — Two small attributions in the supplier lists

The contract of RestrictionSpacesOfStationsPartV (line 1133) puts W(K_p, 8) = Fl under §1.1; that identity is §2.9(a), and §1.2(b) has crates_(K_p) = Fl. 1.2 (line 135) says InterpolationAtRetainedPlaces proves Fair(z), where Downstream consumers names InterpolationAtRetainedPlacesPartV for the proof; one name in both places would help.

## Verified sound

- Read: every line of the README (1143 lines) and of `Suggested.lean` (61 lines); 2 declarations; 31 sections with 88 lettered clauses; 51 Checks, all recomputed (none false, none vacuous: each names the wrong variant it excludes or computes two sides).
- Lean against README: `range_prod_eq_ker_coprod_neg` is 3.12(f) (ring R, four modules, a∘f = b∘g, f surjective, ker b ≤ g(ker f); range of `f.prod g` = kernel of `a.coprod (-b)`); `finrank_add_finrank_le_of_retract` is 3.12(g) (division ring, Y finite-dimensional, the four identities, finrank Z + finrank X ≤ finrank Y + finrank of the range of f∘a). Both proved by hand below; no section variables, so no binder can be lost; no `set_option`, no sorry'd data, `theorem` only. The pinned Mathlib has `LinearMap.range_prod_le`, `LinearMap.range_prod_eq` (LinearAlgebra/Prod.lean) and the pinned Tau Ceti `LinearMap.map_prodComm_ker_coprod_neg` (TauCeti/LinearAlgebra/Prod/FiberProduct.lean), none of which is 3.12(f); nothing matches 3.12(g). The ten Mathlib names of the needs lines and contracts exist at the pin (`Filter.Eventually.of_forall`, `.and`, `.mono`, `Filter.eventually_and`, `LinearMap.finrank_range_add_finrank_ker`, `Submodule.finrank_add_le_finrank_add_finrank`, `Submodule.finrank_map_le`, `FiniteDimensional.of_injective`, `FiniteDimensional.of_surjective`, `LinearMap.coprod`).
- Headlines: Regatta (1.4, 5.31), drawing (2.11(a)), dimension is volume (2.6(b), (c)), free hulls (5.24(a)). None is statable at the pins (boats, lands, length categories, plates are in neither pinned library), and the docstring names each with what it lacks.
- Supplier citations: 254 on the needs lines, 70 distinct sections of 9 roadmaps, all found and all stating what is used (table below). The needs line of every section equals its sentence in the layer's Dependencies paragraph (compared by script); every supplier section cited in a statement or route is on the needs line; no own section is used before it is stated, outside the Checks of N01.
- Clause tables of Layer 5 against RestrictionSpacesOfStationsPartII: HotPage (1)–(23), TrayPage (1)–(14) with the five pairs of 4.20(d) at clauses (8), (12), (11), (14), (13), EdgePage, DigitPage (1)–(13), LensPage (1)–(12), AirPage (1)–(9), FlightPage against the twelve visa laws of RestrictionSpacesOfStationsPartV §3.16(c), Gauges (correct, sep_surj): every clause is covered by the section the table names, with hypotheses at least as wide.
- Locators: 9 of 9 manuscript locators (OAI26TSF Theorem 15.1 p. 399, 15.1.5 p. 402, Example 16.7 p. 439, 16.1.5, Definition 16.8 and 16.1.6 p. 440, Theorem 16.10 p. 441, Definition 16.11 p. 442; OAI26BSD Theorem 3.34 p. 53), page numbers read from the running heads. 71 of 71 cited library files opened, 310 declaration names found in them; none contains `sorry`, an axiom or `native_decide`. Basin/Regatta.lean states 1.4(a); Install/Bind.lean proves it by the stencil, the nine pages, the gauges and the air, as 5.31(a) says; the twenty fields of Basin/Fair.lean agree with (1)–(20) of 1.2, hypothesis by hypothesis.
- Fair⁰: no cached file of the library's Rectangle folders (99) or of Basin, other than the definition of Fair and the hoisting lemma for the plus page, names PlusPage or its three fields; the proof of the plus-slot clause of the air page (Mail/Light.lean, aux) uses field (19), field (2) and the exchange of RestrictionSpacesOfStationsPartV §3.14, which is stated for every slot. This bears out 1.2(d) and the forms under Fair⁰.
- Ownership: no roadmap on main, open pull request or board design states boats, the fairness hypothesis, stages, theaters, hulls or the stencil; no other `Suggested.lean` declares either Lean name. RestrictionSpacesOfStationsPartV names this roadmap as the builder of the hot operations and RestrictionSpacesOfStationsPartII as the place where its pages are hypotheses, consistently with the Scope section.
- Policy: the pull request changes only this folder and its report; no supplier addition (`additions.json` is empty) and no gap; no pull-request number, machine path or process narrative in the README or the Lean file.
- Filed text: 31 sections compared; departures: none
- The Scope, Statuses, Owned elsewhere and Notation paragraphs of the filed text were compared as well. Added beside the filed statements, each true: 1.2(d), 1.4(b), 5.31(b), (c), 2.5(c), 3.12(f), (g); the statements from 2.6 on are stated under Fair⁰ with the filed form under Fair(z) kept as a target that follows (Conventions, "The fairness hypotheses"); the one correction of a plain slip ("eventually" in the second clause of §2(a)) is right.

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2(a)–(c) | X = Fl; X = Y; all colours 0; germ ⊥ | 0 ∈ hot(Fl) = ⊥ gives color(0) ∈ Fl eventually; (c) at X = Y: 0 ≈ vol(X, X) = 0; zero colouring forces master(p) = ⊥, against vol(Fl, O^Λ) ≈ 2·bar³ | true | none |
| 1.2(c), volume step | X ≤ Y ≤ X + O at one chip | (Y ∩ O)/(X ∩ O) → Y/X is injective, and onto since y = x + o gives o ∈ Y ∩ O | true | none |
| eventually against frequently | ℕ cofinite, n ↦ 2, 3 against 2ℤ, 3ℤ, 6ℤ | frequently in both, never in 6ℤ; eventually in neither | Check true | none |
| 2.5(c) | F = ⊥; φ = 0 | every hue holds; Hue(a, 0⁻¹K) and Hue(0, K) both hold | true | none |
| 2.6 fits and models | k³, hot(K) = ⟨e₁⟩, hot(L) = ⟨e₁, e₂⟩ | (⟨e₂⟩, 0), (⟨e₁ + e₂⟩, 0), theater: dim 1 = 2 − 1; (⟨e₁⟩, ⟨e₁⟩): dim 0, num ⊔ hot K = ⟨e₁⟩ | true | none |
| 2.7(c) leakage and join | S = ⊤, V = ⊥ and reversed; M ≥ L | leak(⊤, ⊥) = dim X ≈ vol(K, L); leak(⊥, ⊤) = 0 = vol(L, K); M ≥ L gives V = ⊤, both sides 0; vol(K, N ⊔ M) = vol(K, M) + vol(M, N) | true | none |
| 2.8(a), (c) | W = tile(Y, P ⊔ r_*N), W = ⊥; M = L; M = stock on [W(j, 6), W(j, 2)] | leak 0 and dim ≈ vol(P, P ⊔ r_*N); K ⊓ M = K; W(j, 6) ⊔ W(K_p, 2) = W(j, 2), W(j, 6) ⊓ stock = rim(j) | true | none |
| 2.9(a)–(c) | zero map, identity, r = 0, composite of r(x, y) = (y, 0) and t(x, y) = (x, 0) | (rt)(0, 1) = 0, (tr)(0, 1) = (1, 0); zero map: y ∈ den = num ⊓ hot N | true | none |
| 2.10(b), 2.11 | X the floor of the twin; r = 0; the variant (r∘right − left) | hotPair = ⊥ against hot(O^Λ) = master(p); draw = 0; the variant is a condition on the source | true | none |
| 3.12(a) | i = 2 and 4; (ℤ/p²)^m | rhythm(4), (2) play B, B/2; dim roll image = dim X/2 = (B′ − B′/2)·m; classical: length m of 2m | true | none |
| 3.12(b), (c) | N ≤ M ⊔ O^Λ | U^(8)·N ≤ M ⊔ Fl = M; P ⊔ L = N gives vol(P, L) = vol(P, N), dim(range f ⊔ S) = dim ⊤ | true | none |
| 3.12(d), (g) | K, K² with a = b = id; a = 0, b the swap | 3 = 2 + 1; 3 > 2 + 0 with r∘b ≠ a∘r; proof: Z = range(f∘a) + g(ker r), dim ker r = dim Y − dim X | true | none |
| 3.12(e), (f) | X = 0, Y = K; Z = K, b = 0; ℤ with a = b = 2 | 0 against K × 0; 0 against 0 × K; diagonal = ker(2y − 2z) | true | none |
| 3.13 | p = 2, a = 1, b = 4; l = 1, r = 2 | Fog(1, 4) is every chip, mass ≤ (1 + err)·log 2, not log 4; (bow(a, r) − bow(a, l))·bow(l, r) = bow(l, r) | true, b ≤ a·p needed | none |
| 3.14 | x = bar/2; j = K_p | dim = B²·unit; bar ≤ bar² ≤ fare(p, K_p); W(K_p, 6) = tailstock, W(K_p, 2) = stock | true | none |
| 3.15(c), 3.16(a) | b = a·p; b = a; ε = 1 | mass unit·res x = dim Vy/B; mass 0; B·unit < 3·B·unit/2 | true | none |
| 4.17, 5.24(a) | strokes 8 and 4 on a berth | vol ≈ 2·bar·μ_s and bar·μ_s; ghost(s) = U^(i)·ghost(s) ≤ stern | true | none |
| 4.18(e), 5.28(a) | e = 1; e = 0 | U^(1)·r(plain) ≤ U^(1)·B_s((shape b, shift b − shift a)) ≤ plain(s); tint modulo U^(7)·plain(s), sent into stern(s, b) by winch(q)⁻¹; e = 0: modulo baseboard(s) | true | none |
| 4.20 | a = unwind(p, q, canon), p = ϖ and p ≠ ϖ | dep = c(p) in both cases, dim tray = 3B/2·m; 3B/2·m − B/2·m = B·m | true | none |
| 4.21, 4.22 | the cell (s.a, s.b); k = 1, p = 2, band (1, 2), thickness 1 | rank = B·unit·res μ_s; dim glass = unit·res((log 2)/4) | true | none |
| 5.29 (5) | — | range⟨draw_s, draw_t⟩ = ker copair(lo, −hi) by 3.12(e); image of range lunar is that range since c∘lunar is onto | true | none |
| 5.31(b), (c) | Fair against Fair⁰ | Regatta⁰ gives Regatta, not the reverse; PrismAPI is a conjunction, so a proposition | true | none |

### Dependency check

    depcheck: 139 roadmaps, 691 edges, 0 problem(s)

With the merge order of the board's main branch (which has RestrictionSpacesOfStationsPartV before this roadmap): 137 roadmaps, 685 edges, 0 problems; with this roadmap placed first in a copy of that order, one `moved:` line places it right after RestrictionSpacesOfStationsPartV and lists the other eight suppliers.

### Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes: board design | yes | spaces, laws, plots, legal families |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.1 | yes: board design | yes | precisions |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | yes: board design | yes | signatures, product wires, fst, pairing |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.5 | yes: board design | yes | pins |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.6 | yes: board design | yes | zones and their lattice |
| 1.1 | RestrictionSpacesOfStations 1.7 | yes: board design | yes | settings: lanes, primes, marked q, sharp, roomy |
| 1.1 | RestrictionSpacesOfStationsPartII 1.4 | yes: board design | yes | chassis with depth 2B, red₂, lane wire, track, V, V₂, film, Vy, proj; (c) free of length 2B and B |
| 1.1 | RestrictionSpacesOfStationsPartII 2.7 | yes: board design | yes | printing with 27 operations (7 + 20), plain plates, Flies, derived operations, mask, Pairing |
| 1.1 | RestrictionSpacesOfStationsPartV 1.1 | yes: board design (accepted, on the board's main) | yes | atlases, chips, cells, K_p = step(p, bar²) |
| 1.1 | RestrictionSpacesOfStationsPartV 1.2 | yes: board design (accepted, on the board's main) | yes | lands, O^I, crates, Fl; (b) modular lattice, membership, Fl ≤ O^I, crates_(K_p) = Fl |
| 1.1 | RestrictionSpacesOfStationsPartV 2.9 | yes: board design (accepted, on the board's main) | yes | walls, raise, stock, tailstock, rim, Strip, Digits, prune, bows, twin, zip; (a) wall identities; (b) widths satisfy Strip, vol(W(j, 8), O^L) ≈ 2·bar·x; (c) bow laws |
| 1.2 | HyperfiniteLengthCategories 3.6 | yes: board design | yes | internal maps, predicates, ℕˢ, ℤˢ |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes: board design | yes | ≤ₐ, =ₐ and their laws |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes | val the inclusion, preserving operations and order; x = y iff val x =ₐ val y; x ≤ y iff val x ≤ₐ val y; x =ₐ val(res x); res multiplicative |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.5 | yes: board design | yes | as above |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.7 | yes: board design | yes | (b) U ≤ V with dim V ≤ dim U gives U = V; (c) rank–nullity; (d) modular law |
| 1.2 | RestrictionSpacesOfStations 1.6 | yes: board design | yes | slots, μ, ν, the order, cells, μ_s(l, r) (the README calls it muOn: C02) |
| 1.2 | RestrictionSpacesOfStations 1.7 | yes: board design | yes | as above |
| 1.2 | RestrictionSpacesOfStations 2.8 | yes: board design | yes | (a) zones stable under ρ_t; (b) ρ_t = id for t ≤ 0, Im_t; (c) Galois connection, leak(ρ_t U, V) = leak(U, ρ_t⁻¹V), additivity for t, u ≥ 0 |
| 1.2 | RestrictionSpacesOfStations 5.18 | yes: board design | yes | (a) dim red_p(U) = active(p)·dim U, red_p(0) = 0, monotone |
| 1.2 | RestrictionSpacesOfStationsPartII 1.1 | yes: board design | yes | widths, live, floorWide, slotCap, loft; (c) μ_s < floorWide for live s |
| 1.2 | RestrictionSpacesOfStationsPartII 1.2 | yes: board design | yes | vertical, atPrime, powMat, fare, load, OkLocal, Pass, CheapB, asHigh, step |
| 1.2 | RestrictionSpacesOfStationsPartII 1.4 | yes: board design | yes | as above |
| 1.2 | RestrictionSpacesOfStationsPartII 2.7 | yes: board design | yes | as above |
| 1.2 | RestrictionSpacesOfStationsPartII 3.13 | yes: board design | yes | MM, MaskPage |
| 1.2 | RestrictionSpacesOfStationsPartII 3.8 | yes: board design | yes | SectionPage (1)–(9); (2) dim V(x) = unit·res x for widths; only vx, vy, vy₂ and the sheets occur |
| 1.2 | RestrictionSpacesOfStationsPartII 3.9 | yes: board design | yes | ColdPage (1)–(7); only ev, br, vx occur |
| 1.2 | RestrictionSpacesOfStationsPartII 5.19 | yes: board design | yes | (a) plus slots, PlusPage; (b) onMiddle; (c) airs, AirPage (1)–(9) |
| 1.2 | RestrictionSpacesOfStationsPartV 1.1 | yes: board design (accepted, on the board's main) | yes | as above |
| 1.2 | RestrictionSpacesOfStationsPartV 1.2 | yes: board design (accepted, on the board's main) | yes | as above |
| 1.2 | RestrictionSpacesOfStationsPartV 1.5 | yes: board design (accepted, on the board's main) | yes | pulses, plays; (c) rhythm(8), (4), (2) beat 2·bar, bar, bar/2; (d) beating h gives playing res h |
| 1.2 | RestrictionSpacesOfStationsPartV 1.6 | yes: board design (accepted, on the board's main) | yes | (a) additivity for linked lands; (b) vol(X ⊓ Y, Y) = vol(X, Y) = vol(X, X ⊔ Y), 0 if Y ≤ X; (d) links; (e) meets with O^I |
| 1.2 | RestrictionSpacesOfStationsPartV 2.7 | yes: board design (accepted, on the board's main) | yes | rods, pens, r^*, r_*; (b) vol(r^*(Y), X) = vol(Y, r_*(X)); (c) time(d) |
| 1.2 | RestrictionSpacesOfStationsPartV 2.8 | yes: board design (accepted, on the board's main) | yes | winds; (a) vol(ω·K, ω·L) = vol(K, L); (b) strokes add; (c) nibs and the lattice clause |
| 1.2 | RestrictionSpacesOfStationsPartV 2.9 | yes: board design (accepted, on the board's main) | yes | as above |
| 1.2 | RestrictionSpacesOfStationsPartV 3.10 | yes: board design (accepted, on the board's main) | yes | lit chips, pitch, ghost, berths; (b) plain(s) = O^L ⊔ ghost(s), twists, B_s(a) ⊔ ghost(t) = B_t(a) |
| 1.2 | RestrictionSpacesOfStationsPartV 3.16 | yes: board design (accepted, on the board's main) | yes | Note, poem, Visa, permits; (c) the twelve laws matching FlightPage |
| 1.3 | RestrictionSpacesOfStationsPartII 2.7 | yes: board design | yes | as above |
| 1.3 | RestrictionSpacesOfStationsPartII 3.8 | yes: board design | yes | as above |
| 1.3 | RestrictionSpacesOfStationsPartII 3.9 | yes: board design | yes | as above |
| 1.3 | RestrictionSpacesOfStationsPartII 5.19 | yes: board design | yes | as above |
| 1.4 | RestrictionSpacesOfStationsPartII 3.16 | yes: board design | yes | (a) Pages = the nine classes |
| 1.4 | RestrictionSpacesOfStationsPartII 4.18 | yes: board design | yes | (b) intSquare, fromInt, HasOrder, spin; (c) Gauges with clauses correct and sep_surj |
| 1.4 | RestrictionSpacesOfStationsPartII 5.19 | yes: board design | yes | as above |
| 2.5 | RestrictionSpacesOfStationsPartV 1.2 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.5 | RestrictionSpacesOfStationsPartV 2.7 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.6 | HyperfiniteLengthCategories 4.9 | yes: board design | yes | as above |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes: board design | yes | as above |
| 2.6 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes | as above |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.6 | yes: board design | yes | as above |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | yes: board design | yes | as above |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes | objects (w, num, den), views, subobjects; (c) D(U, V) = dim(U ⊔ V) − dim V |
| 2.6 | RestrictionSpacesOfStationsPartV 1.2 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.6 | RestrictionSpacesOfStationsPartV 1.6 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes: board design | yes | as above |
| 2.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes | as above |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | yes: board design | yes | as above |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.8 | yes: board design | yes | leakage D(U, V) = dim U − dim(U ⊓ V) (defined in its 2.7) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes | as above |
| 2.7 | RestrictionSpacesOfStationsPartV 1.6 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes | as above |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes | as above |
| 2.8 | RestrictionSpacesOfStations 2.8 | yes: board design | yes | as above |
| 2.8 | RestrictionSpacesOfStationsPartV 1.5 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.8 | RestrictionSpacesOfStationsPartV 1.6 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.8 | RestrictionSpacesOfStationsPartV 2.7 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.8 | RestrictionSpacesOfStationsPartV 2.8 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes: board design | yes | maps, images, kernels, ⟨f, g⟩, copair; (c) rank–nullity; (d) D(f(U), V) = D(U, f⁻¹V) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes: board design | yes | (a) subobjects as objects, quotients, induced maps |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes | as above |
| 2.9 | RestrictionSpacesOfStationsPartV 1.6 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.9 | RestrictionSpacesOfStationsPartV 2.7 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.9 | RestrictionSpacesOfStationsPartV 2.9 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes | as above |
| 2.10 | HyperfiniteLengthCategoriesPartIII 1.2 | yes: board design | yes | as above |
| 2.10 | HyperfiniteLengthCategoriesPartIII 2.7 | yes: board design | yes | as above |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes: board design | yes | as above |
| 2.10 | RestrictionSpacesOfStationsPartV 1.6 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.10 | RestrictionSpacesOfStationsPartV 2.7 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.10 | RestrictionSpacesOfStationsPartV 2.9 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.11 | HyperfiniteLengthCategories 4.11 | yes: board design | yes | closure rules of legality |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.10 | yes: board design | yes | binary products of objects |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes: board design | yes | as above |
| 2.11 | RestrictionSpacesOfStationsPartV 2.7 | yes: board design (accepted, on the board's main) | yes | as above |
| 2.11 | RestrictionSpacesOfStationsPartV 2.9 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes | as above |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.4 | yes: board design | yes | length categories at a scale |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes: board design | yes | as above |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.13 | yes: board design | yes | (a) surjective iff dim Y ≤ rank f; (c) automorphisms keep dim |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes | as above |
| 3.12 | RestrictionSpacesOfStations 2.8 | yes: board design | yes | as above |
| 3.12 | RestrictionSpacesOfStations 2.9 | yes: board design | yes | (c) Nakayama in the form used; (d) criterion at one time 0 < s < B |
| 3.12 | RestrictionSpacesOfStationsPartV 1.5 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.12 | RestrictionSpacesOfStationsPartV 1.6 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.12 | RestrictionSpacesOfStationsPartV 2.8 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.12 | RestrictionSpacesOfStationsPartV 2.9 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.13 | HyperfiniteLengthCategories 3.7 | yes: board design | yes | hyper arithmetic, logarithm on ℝˢ |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.2 | yes: board design | yes | scales, moderate, tiny |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes | as above |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes: board design | yes | as above |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes | as above |
| 3.13 | RestrictionSpacesOfStations 3.11 | yes: board design | yes | (a) projectors; (b) radial view on [a, b]; (c) rank of a slice |
| 3.13 | RestrictionSpacesOfStationsPartV 1.3 | yes: board design (accepted, on the board's main) | yes | (a) mass ≤ (1 + err)·log p; (b) clipping; (c) fogs |
| 3.13 | RestrictionSpacesOfStationsPartV 1.4 | yes: board design (accepted, on the board's main) | yes | integrals, the cloud |
| 3.13 | RestrictionSpacesOfStationsPartV 1.6 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.13 | RestrictionSpacesOfStationsPartV 2.9 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes | as above |
| 3.14 | RestrictionSpacesOfStations 2.8 | yes: board design | yes | as above |
| 3.14 | RestrictionSpacesOfStations 5.17 | yes: board design | yes | (a) red_p(U) free of length D and mass dim U for p ∈ labels |
| 3.14 | RestrictionSpacesOfStations 5.18 | yes: board design | yes | as above |
| 3.14 | RestrictionSpacesOfStationsPartII 1.2 | yes: board design | yes | as above |
| 3.14 | RestrictionSpacesOfStationsPartII 1.4 | yes: board design | yes | as above |
| 3.14 | RestrictionSpacesOfStationsPartV 1.1 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.14 | RestrictionSpacesOfStationsPartV 1.5 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.14 | RestrictionSpacesOfStationsPartV 2.9 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.15 | RestrictionSpacesOfStations 2.8 | yes: board design | yes | as above |
| 3.15 | RestrictionSpacesOfStations 2.9 | yes: board design | yes | as above |
| 3.15 | RestrictionSpacesOfStations 3.11 | yes: board design | yes | as above |
| 3.15 | RestrictionSpacesOfStationsPartII 1.2 | yes: board design | yes | as above |
| 3.15 | RestrictionSpacesOfStationsPartII 1.4 | yes: board design | yes | as above |
| 3.15 | RestrictionSpacesOfStationsPartII 2.7 | yes: board design | yes | as above |
| 3.15 | RestrictionSpacesOfStationsPartIII 1.3 | yes: board design | yes | (a) vy₂ acts by track(A); (d) V₂, Vy free of mass unit·res x, vy = crop(vy₂, B/2, B) |
| 3.15 | RestrictionSpacesOfStationsPartV 1.5 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.15 | RestrictionSpacesOfStationsPartV 1.6 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.15 | RestrictionSpacesOfStationsPartV 2.8 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.15 | RestrictionSpacesOfStationsPartV 2.9 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.2 | yes: board design | yes | as above |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes | as above |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.13 | yes: board design | yes | as above |
| 3.16 | RestrictionSpacesOfStationsPartII 1.1 | yes: board design | yes | as above |
| 3.16 | RestrictionSpacesOfStationsPartII 1.4 | yes: board design | yes | as above |
| 3.16 | RestrictionSpacesOfStationsPartII 2.7 | yes: board design | yes | as above |
| 3.16 | RestrictionSpacesOfStationsPartV 1.5 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.16 | RestrictionSpacesOfStationsPartV 2.8 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.16 | RestrictionSpacesOfStationsPartV 2.9 | yes: board design (accepted, on the board's main) | yes | as above |
| 3.16 | RestrictionSpacesOfStationsPartV 3.10 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.17 | RestrictionSpacesOfStations 1.6 | yes: board design | yes | as above |
| 4.17 | RestrictionSpacesOfStationsPartII 1.1 | yes: board design | yes | as above |
| 4.17 | RestrictionSpacesOfStationsPartII 1.6 | yes: board design | yes | modes, twist, canon, sep, flag, valid, notch |
| 4.17 | RestrictionSpacesOfStationsPartV 1.5 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.17 | RestrictionSpacesOfStationsPartV 2.8 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.17 | RestrictionSpacesOfStationsPartV 3.10 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.17 | RestrictionSpacesOfStationsPartV 3.12 | yes: board design (accepted, on the board's main) | yes | (a) gaps of gusts and ballasts on berths |
| 4.17 | RestrictionSpacesOfStationsPartV 3.13 | yes: board design (accepted, on the board's main) | yes | light modes, stow, drag, dep; (d) dep(canon) = 0 and the twist law for load(e) moderate at d |
| 4.17 | RestrictionSpacesOfStationsPartV 3.14 | yes: board design (accepted, on the board's main) | yes | (a) ask ≈ s.t·log p; (c) ghost ≤ ω·B_s(a); (d), (e) exchanges, (d) for every slot; (f) strokes inward, Fl ≤ U^(8)·plain(s) |
| 4.18 | RestrictionSpacesOfStationsPartII 1.2 | yes: board design | yes | as above |
| 4.18 | RestrictionSpacesOfStationsPartII 1.6 | yes: board design | yes | as above |
| 4.18 | RestrictionSpacesOfStationsPartII 2.7 | yes: board design | yes | as above |
| 4.18 | RestrictionSpacesOfStationsPartV 2.8 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.18 | RestrictionSpacesOfStationsPartV 2.9 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.18 | RestrictionSpacesOfStationsPartV 3.10 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.18 | RestrictionSpacesOfStationsPartV 3.14 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.18 | RestrictionSpacesOfStationsPartV 3.16 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.19 | RestrictionSpacesOfStations 5.18 | yes: board design | yes | as above |
| 4.19 | RestrictionSpacesOfStationsPartII 1.1 | yes: board design | yes | as above |
| 4.19 | RestrictionSpacesOfStationsPartII 1.2 | yes: board design | yes | as above |
| 4.19 | RestrictionSpacesOfStationsPartII 1.4 | yes: board design | yes | as above |
| 4.19 | RestrictionSpacesOfStationsPartII 2.7 | yes: board design | yes | as above |
| 4.19 | RestrictionSpacesOfStationsPartV 3.10 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.19 | RestrictionSpacesOfStationsPartV 3.14 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.20 | RestrictionSpacesOfStations 1.7 | yes: board design | yes | as above |
| 4.20 | RestrictionSpacesOfStations 2.8 | yes: board design | yes | as above |
| 4.20 | RestrictionSpacesOfStationsPartII 1.2 | yes: board design | yes | as above |
| 4.20 | RestrictionSpacesOfStationsPartII 1.4 | yes: board design | yes | as above |
| 4.20 | RestrictionSpacesOfStationsPartII 1.6 | yes: board design | yes | as above |
| 4.20 | RestrictionSpacesOfStationsPartII 3.12 | yes: board design | yes | Seat, unwind, Mounts, TrayPage (1)–(14), EdgePage, compared with 4.20(d), 5.26 |
| 4.20 | RestrictionSpacesOfStationsPartV 1.5 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.20 | RestrictionSpacesOfStationsPartV 2.8 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.20 | RestrictionSpacesOfStationsPartV 3.10 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.20 | RestrictionSpacesOfStationsPartV 3.12 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.20 | RestrictionSpacesOfStationsPartV 3.13 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.20 | RestrictionSpacesOfStationsPartV 3.14 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.20 | RestrictionSpacesOfStationsPartV 3.16 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.21 | RestrictionSpacesOfStations 1.6 | yes: board design | yes | as above |
| 4.21 | RestrictionSpacesOfStations 3.11 | yes: board design | yes | as above |
| 4.21 | RestrictionSpacesOfStationsPartV 1.5 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.21 | RestrictionSpacesOfStationsPartV 2.9 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.21 | RestrictionSpacesOfStationsPartV 3.10 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.21 | RestrictionSpacesOfStationsPartV 3.12 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.21 | RestrictionSpacesOfStationsPartV 3.16 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.22 | RestrictionSpacesOfStationsPartII 1.2 | yes: board design | yes | as above |
| 4.22 | RestrictionSpacesOfStationsPartII 2.7 | yes: board design | yes | as above |
| 4.22 | RestrictionSpacesOfStationsPartII 3.10 | yes: board design | yes | FlightPage (1)–(12), coherent families |
| 4.22 | RestrictionSpacesOfStationsPartIV 2.7 | yes: board design | yes | forks and the focus f(x, y) |
| 4.22 | RestrictionSpacesOfStationsPartIV 5.19 | yes: board design | yes | (c) one T-linear map realising a at X and b at Y, under PrismAPI |
| 4.22 | RestrictionSpacesOfStationsPartV 2.8 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.22 | RestrictionSpacesOfStationsPartV 3.16 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.22 | RestrictionSpacesOfStationsPartV 4.17 | yes: board design (accepted, on the board's main) | yes | joint, slit, freejoint; Pairing gives a lens match |
| 4.22 | RestrictionSpacesOfStationsPartV 4.18 | yes: board design (accepted, on the board's main) | yes | polaris and its four laws |
| 4.22 | RestrictionSpacesOfStationsPartV 4.19 | yes: board design (accepted, on the board's main) | yes | (c) the pulse comparisons used in 5.29 |
| 4.23 | RestrictionSpacesOfStationsPartII 2.7 | yes: board design | yes | as above |
| 4.23 | RestrictionSpacesOfStationsPartV 3.13 | yes: board design (accepted, on the board's main) | yes | as above |
| 4.23 | RestrictionSpacesOfStationsPartV 3.16 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.24 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes | as above |
| 5.24 | RestrictionSpacesOfStations 2.8 | yes: board design | yes | as above |
| 5.24 | RestrictionSpacesOfStationsPartII 1.2 | yes: board design | yes | as above |
| 5.24 | RestrictionSpacesOfStationsPartII 1.6 | yes: board design | yes | as above |
| 5.24 | RestrictionSpacesOfStationsPartV 1.5 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.24 | RestrictionSpacesOfStationsPartV 2.8 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.24 | RestrictionSpacesOfStationsPartV 3.12 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.24 | RestrictionSpacesOfStationsPartV 3.13 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.24 | RestrictionSpacesOfStationsPartV 3.14 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.25 | RestrictionSpacesOfStationsPartII 3.10 | yes: board design | yes | as above |
| 5.25 | RestrictionSpacesOfStationsPartII 3.11 | yes: board design | yes | HotPage (1)–(23), compared clause by clause with 5.25 |
| 5.25 | RestrictionSpacesOfStationsPartV 3.13 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.25 | RestrictionSpacesOfStationsPartV 3.16 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.26 | HyperfiniteLengthCategoriesPartIII 2.7 | yes: board design | yes | as above |
| 5.26 | RestrictionSpacesOfStations 5.18 | yes: board design | yes | as above |
| 5.26 | RestrictionSpacesOfStationsPartII 1.1 | yes: board design | yes | as above |
| 5.26 | RestrictionSpacesOfStationsPartII 1.4 | yes: board design | yes | as above |
| 5.26 | RestrictionSpacesOfStationsPartII 3.12 | yes: board design | yes | as above |
| 5.26 | RestrictionSpacesOfStationsPartII 3.8 | yes: board design | yes | as above |
| 5.26 | RestrictionSpacesOfStationsPartIII 1.3 | yes: board design | yes | as above |
| 5.26 | RestrictionSpacesOfStationsPartIII 1.5 | yes: board design | yes | (a) ev(s, x) surjective for μ_s ≲ x; (d) dim X(s) = unit·res μ_s |
| 5.27 | RestrictionSpacesOfStations 2.8 | yes: board design | yes | as above |
| 5.27 | RestrictionSpacesOfStationsPartII 1.2 | yes: board design | yes | as above |
| 5.27 | RestrictionSpacesOfStationsPartII 3.14 | yes: board design | yes | DigitPage (1)–(13), compared with 5.27 |
| 5.27 | RestrictionSpacesOfStationsPartV 1.5 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.27 | RestrictionSpacesOfStationsPartV 2.9 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.27 | RestrictionSpacesOfStationsPartV 3.10 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.27 | RestrictionSpacesOfStationsPartV 3.14 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.27 | RestrictionSpacesOfStationsPartV 3.15 | yes: board design (accepted, on the board's main) | yes | grids; (b), (c) |
| 5.28 | RestrictionSpacesOfStations 5.18 | yes: board design | yes | as above |
| 5.28 | RestrictionSpacesOfStationsPartII 1.1 | yes: board design | yes | as above |
| 5.28 | RestrictionSpacesOfStationsPartII 1.2 | yes: board design | yes | as above |
| 5.28 | RestrictionSpacesOfStationsPartII 1.4 | yes: board design | yes | as above |
| 5.28 | RestrictionSpacesOfStationsPartII 3.12 | yes: board design | yes | as above |
| 5.28 | RestrictionSpacesOfStationsPartII 3.13 | yes: board design | yes | as above |
| 5.28 | RestrictionSpacesOfStationsPartII 5.19 | yes: board design | yes | as above |
| 5.28 | RestrictionSpacesOfStationsPartII 5.20 | yes: board design | yes | (a) drips and Mounts |
| 5.28 | RestrictionSpacesOfStationsPartV 3.10 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.28 | RestrictionSpacesOfStationsPartV 3.14 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.28 | RestrictionSpacesOfStationsPartV 3.15 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.28 | RestrictionSpacesOfStationsPartV 3.16 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.29 | RestrictionSpacesOfStationsPartII 2.7 | yes: board design | yes | as above |
| 5.29 | RestrictionSpacesOfStationsPartII 3.15 | yes: board design | yes | LensPage (1)–(12), compared with 5.29 |
| 5.29 | RestrictionSpacesOfStationsPartV 1.5 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.29 | RestrictionSpacesOfStationsPartV 3.14 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.29 | RestrictionSpacesOfStationsPartV 4.17 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.29 | RestrictionSpacesOfStationsPartV 4.19 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.30 | HyperfiniteLengthCategories 2.4 | yes: board design | yes | internal types (the universe levels are in its Conventions) |
| 5.30 | HyperfiniteLengthCategories 3.6 | yes: board design | yes | as above |
| 5.30 | HyperfiniteLengthCategoriesPartIII 3.13 | yes: board design | yes | as above |
| 5.30 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes | as above |
| 5.30 | RestrictionSpacesOfStationsPartII 1.6 | yes: board design | yes | as above |
| 5.30 | RestrictionSpacesOfStationsPartII 4.17 | yes: board design | yes | tailY = ker resY(s, notch(s, i), p, m) |
| 5.30 | RestrictionSpacesOfStationsPartII 4.18 | yes: board design | yes | as above |
| 5.30 | RestrictionSpacesOfStationsPartV 3.10 | yes: board design (accepted, on the board's main) | yes | as above |
| 5.30 | RestrictionSpacesOfStationsPartV 4.20 | yes: board design (accepted, on the board's main) | yes | trim: inverse, berths kept, the boost of ghosts of notches |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: open pull request head and board package | yes | Witt prisms; PrismAPI defined as a conjunction (a proposition); read at the open head and in the board package, same text |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes: open pull request head and board package | yes | "PrismAPI holds" |
| 5.31 | RestrictionSpacesOfStationsPartII 3.16 | yes: board design | yes | as above |
| 5.31 | RestrictionSpacesOfStationsPartII 4.18 | yes: board design | yes | as above |
| 5.31 | RestrictionSpacesOfStationsPartII 5.19 | yes: board design | yes | as above |

## Not verifiable

- The elaborated types of the two declarations were read from the worker's listing; no Lean was run in this pass.
- The exact sections by which InterpolationAtRetainedPlaces and its Parts II–V cite this roadmap (Downstream consumers): those roadmaps are filed targets without a design, and their texts use short names; I confirmed only that each cites the fairness hypothesis (§2) and that Part V cites the headline (§31) and announces the proof of the hypothesis.
- That no proof of the library outside the cited files uses the plus page on the way to the pages: checked for the cited files and the Rectangle and Basin folders as cached, not for the whole library.
- The side conditions among scales that the routes marked T2 leave to the library's tactics.

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- **Scope.** The sources are the OpenAI Math Release manuscripts and library (openai/math at 25d68c0), unrefereed; the scope rests on maintainers' decision 1. The forms under Fair⁰ (1.2(d), 1.4(b), 5.31(b)) and 2.5(c), 3.12(f), (g) are this roadmap's additions, not declarations of that library.
- **Licence.** The two statements of `Suggested.lean` transcribe to Mathlib modules the library's lemmas tide_cost (Rectangle/Vessel/Tide.lean) and paired_range (Rectangle/Lens/Rendezvous.lean), with the same letters for the maps and other names; the filed text reports the repository's licence as Apache 2.0.
- **Merge order.** The eight family suppliers are accepted board designs with no content pull request; this roadmap can merge only after them, and its unsigned citations (C01) should be signed then.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a80bb47ac94a42d2cad0e2b8272cd02214229a98", "job": "RT-RestrictionSpacesOfStationsPartVI~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
