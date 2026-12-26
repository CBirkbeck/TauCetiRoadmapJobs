<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45782#issuecomment-8082590858 -->
Red team round 2 pass b (claude) of 65bdd86

Verdict: accepted

**Source independence:** 7 passages of prose compared with the two manuscripts at their locators and a six-word n-gram comparison of the whole README and Lean file with 3 sources (the two manuscripts and the 62 cited library files), none shared beyond titles, lists of declaration names and one four-word term; largest share OAI26lib, 31 of 31 Locators lines (OAI26TSF in 7 comparison lines, OAI26BSD in 1); contents compared with the folders of OAI26lib: independent (five layers against seven folders of Rectangle and one of Basin; the order inside Layer 2 is forced by the needs of 2.6–2.11).

**Research link:** The headline (1.4, 5.31) is the term that the collection's interpolation theorem at all retained places (OpenAI 2026, OAI26TSF Theorem 15.1) applies to build raw stations, towards its statements on ranks and L-functions of elliptic curves over ℚ and on finiteness of Ш (OpenAI 2026, OAI26BSD and OAI26TSF). Rests on the README's Summary and the two manuscripts read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: boats, Fair and Regatta are declared and proved in the unrefereed OpenAI collection (Basin/Fair.lean, Basin/Regatta.lean, Rectangle/Install/Bind.lean, read). Field: mathematics. Author OpenAI; no match with the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. All twelve remarks of round 1 (six small corrections, six format notes; no finding) are repaired at this head, and no repair introduced an error. The full pass was run again: no finding (no S item). One small correction and one format note, neither blocking. The cached copy of the formal library was read this round (62 cited files, 291 declaration names), which the earlier pass b could not do.

Source independence: 7 passages of prose compared with the two manuscripts at their locators and a six-word n-gram comparison of the whole README and Lean file with 3 sources (the two manuscripts and the 62 cited library files), none shared beyond titles, lists of declaration names and one four-word term; largest share OAI26lib, 31 of 31 Locators lines (OAI26TSF in 7 comparison lines, OAI26BSD in 1); contents compared with the folders of OAI26lib: independent (five layers against seven folders of Rectangle and one of Basin; the order inside Layer 2 is forced by the needs of 2.6–2.11).

Research link: The headline (1.4, 5.31) is the term that the collection's interpolation theorem at all retained places (OpenAI 2026, OAI26TSF Theorem 15.1) applies to build raw stations, towards its statements on ranks and L-functions of elliptic curves over ℚ and on finiteness of Ш (OpenAI 2026, OAI26BSD and OAI26TSF). Rests on the README's Summary and the two manuscripts read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: boats, Fair and Regatta are declared and proved in the unrefereed OpenAI collection (Basin/Fair.lean, Basin/Regatta.lean, Rectangle/Install/Bind.lean, read). Field: mathematics. Author OpenAI; no match with the pull request's author.

## The repairs of round 1

| earlier remark | state at this head | witness |
| --- | --- | --- |
| a/C01 family suppliers cited without the section sign | repaired as far as it can be | every one of the 11 citations of a section of RestrictionSpacesOfStationsPartIII carries the sign (needs lines of 3.15 and 5.26: `RestrictionSpacesOfStationsPartIII §1.3`, `RestrictionSpacesOfStationsPartIII §§1.3 and 1.5`); at the head of its open pull request §1.3(a), (d) and §1.5(a), (d) state what 3.15 and 5.26 use. The other seven are still neither on main nor in an open roadmap pull request (searched the list of 124 open heads), so the condition of the remark is not met for them; the Conventions paragraph says which are unsigned |
| a/C02 muOn | repaired | 4.21(a): "rank slice(radar(s, p, a), x, y) = B·unit·res μ_s(x, y) on every cell (x, y) of s, μ_s(x, y) = s.t·log(y/x) being the fine length on the cell (RestrictionSpacesOfStations §1.6(c))"; that clause reads "On a cell, μ_s(l, r) = t·hlog(r/l)"; "muOn" occurs nowhere in the README |
| a/C03 opening of Layer 4 | repaired | "theaters (the hot slot of a slot that is not live being a section stage instead), maps and families of maps drawn from pens, the tray cut out of the double hot slot by a tile, the visa as the permit and the depth as the cost"; agrees with the twenty rows of 4.23 |
| a/N01 Checks that use 5.24(a) | repaired | needs lines of 4.20 and 4.21 carry "§5.24 (for the two Checks only)" and "§5.24 (for the first Check only)"; 5.24 needs 2.7, 2.8, 2.9, 3.12, 4.17, 4.18, none of which needs 4.20 or 4.21, so no cycle; leaving 4.17 without the item is right, since 5.24 needs 4.17 |
| a/N02, b/C01 docstring of the Lean file | repaired | "It states the roadmap's headline theorems … where they are statable there, and none of them is"; "They are not headline theorems" |
| a/N03, b/N01 W(K_p, 8) = Fl; who proves Fair | repaired | contract of RestrictionSpacesOfStationsPartV: "§2.9 (walls W(j, r) with W(K_p, 8) = Fl, …)"; 1.2: "InterpolationAtRetainedPlacesPartV proves Fair(z) for the boats of every coloured printing of a run" |
| b/C02 status sentence | repaired | "Every theorem carried from the collection has a declaration … The clauses this roadmap adds, 1.2(d), 1.4(b), 2.5(c), 3.12(f), 3.12(g), 5.31(b) and 5.31(c), and the forms under Fair⁰(z) have no declaration in the collection"; borne out by the library (below) |
| b/C03 stencil homonym | repaired | "the stencil of RestrictionToSynchronizedIntervalsPartVIII"; the word is in that part's filed §10 on the board |
| b/N02 end goal sections | repaired | "RankAndOrderOfVanishing §§5.3 and 6.1"; the headings "5.3 The arithmetic joint statement" and "6.1 The upper bound" are at that roadmap's open head |
| b/N03 clause needs of 3.12 | repaired | the sentence is on the needs line and in the Dependencies paragraph (see N01 for its place) |

No repair changed a statement, a clause letter or a Lean signature; the two that touch mathematics (the fine length in 4.21(a), the status sentence) were recomputed (table below).

## C01 — The route of 5.30 applies 5.24(b) and 4.18(a) without the visa and the stability that they ask for, and the section that gives both is not among its needs

An implementer who follows the route of 5.30(a) reaches "the range marks bowtop(s, canon) (5.24(b))" and finds that 5.24(b) is stated "for valid a, b with Visa(s, a, b, 1)"; the route says nothing about Visa(s, canon, sep, 1). The same happens in (b): "a plot with pen nib(A)·trim·poem·nib(A′) (4.18)" needs, by 4.18(a), that poem(s, atPrime(p, spin(f, ℓ, e))) sends B_s(sep) into itself. Both hold, by RestrictionSpacesOfStationsPartV §3.16: its clause (c) gives Visa(s, a, a′, 1) when shift a′ ≤ shift a and shape a ≤ shape a′ (canon = (0, 0), sep = (1, 0) in RestrictionSpacesOfStationsPartII §1.6(a)), and its clause (a) says that a note of an OkLocal family sends B_s(a) into itself when the shape of a is at least sep, the family atPrime(p, spin(f, ℓ, e)) being OkLocal for tensor units by RestrictionSpacesOfStationsPartV §4.20. This is what the library does (Rect/Compass/True.lean, true_canon, closes the visa by a comparison of shifts and shapes; Rect/Compass/Sword.lean, true_torque, uses the stability of a note). The statement of 5.30 is true as it stands; only the route is short of two steps, and the needs line of 5.30 lists RestrictionSpacesOfStationsPartV 3.10 and 4.20 but not 3.16.

Smallest change: in the route of (a), "the range marks bowtop(s, canon) (5.24(b), with Visa(s, canon, sep, 1) from RestrictionSpacesOfStationsPartV §3.16)"; in the route of (b), "(4.18(a); the poem sends B_s(sep) into itself because the family is OkLocal, RestrictionSpacesOfStationsPartV §§3.16 and 4.20)"; and `RestrictionSpacesOfStationsPartV 3.16` on the needs line of 5.30 and in its Dependencies sentence. No roadmap-level edge changes (5.30 already needs that roadmap).

## N01 — The needs line of 3.12 ends with a sentence that is a remark, not a need

"Clauses (d) and (e) need only …, and clauses (f) and (g) only the Mathlib items" repeats three items already on the line, so nothing is misread today, but a needs paragraph is read item by item and a sentence with "only" is commentary. The Dependencies paragraph of Layer 3 carries the same sentence; it would suffice there.

## Verified sound

Counts: 2 Lean declarations read (the whole file, 63 lines); 31 sections with their 88 lettered clauses read (the whole README, 1143 lines); 9 of 9 manuscript locators verified against the text with the printed page read from the page heads (OAI26TSF lines 19906, 20056, 21928, 21940, 21941, 21977, 22020, 22058; OAI26BSD line 2555); 62 of 62 distinct cited library files opened, and all 291 declaration names of the 31 Locators lines found in the files they are cited from (by script, each name as a word of its file); 51 Checks recomputed; 254 supplier citations on the 31 needs lines checked (70 distinct sections of 9 roadmaps, each found at the newest text of its roadmap, 15 read with the use recomputed, 55 checked for the objects used); the 11 Mathlib lemma names and the 1 Tau Ceti name of the needs lines and contracts confirmed at the pins.

- **Lean against README.** `range_prod_eq_ker_coprod_neg` is 3.12(f) and `finrank_add_finrank_le_of_retract` is 3.12(g), binder for binder (elaborated types compared with the two statements; the file has no `variable`, so no binder can be lost). Both are true as typed (recomputed below), neither is in the pinned libraries (Mathlib has `LinearMap.range_prod_le` and `LinearMap.range_prod_eq` in LinearAlgebra/Prod.lean, other statements; no declaration of the pinned Tau Ceti identifies the range of `f.prod g` with a kernel of a `coprod`), neither follows in one tactic. No `set_option`, no sorry'd data, `theorem` only, one module docstring that names the four headlines as not statable with the missing carriers. The carriers (boats, lands, length categories, plates, PrismAPI) are in neither pinned library, so no statable headline is absent.
- **The library behind the T2 routes.** The twenty fields of Basin/Fair.lean were set beside (1)–(20) of 1.2, hypothesis by hypothesis (Strip is 0 ≤ x ≤ bar; fields (1)–(7) carry no "p in the menu", (8)–(20) do; field (19) is stated for live or plus slots). The page classes were set beside Layers 4 and 5: HotPage (23 fields) against 4.17–4.21 and 5.24; TrayPage (14) and EdgePage against 4.19, 4.20 and 5.28, with clauses (3)–(6) for every mode as 4.20(b), (c) state them; AirPage (9) against 4.18(d), 4.20(d), 5.28(a), (b); LensPage (12) against 4.22 and 5.29, where the library's clause (5) asks (s.t + t.t)·log p = x and the README proves it for ≲; Gauges against 5.30. In every case the README's clause has hypotheses at most those of the page, so the page follows.
- **Fair⁰.** No file of the library's Rectangle folders (193 cached) names PlusPage, its three fields or the hoisting lemma hoist_plus. In the import closure of those 193 files (453 modules, computed from the import lines; 27 of them, low-level files of RankCircuits and one of Internal, are not cached) three files name PlusPage: Rebase/Raw.lean (the class, and no lemma about it), Basin/Fair.lean (the definition of Fair) and Basin/Hoist.lean (hoist_plus, used by no Rectangle file); the other ten cached files that name it are files of EllipticRank outside that closure. So no proof behind Layers 2–5 can reach the plus page, by name or by instance search: 1.2(d), 1.4(b), 5.31(b) and the sentence "none of which uses the plus page" hold.
- **Needs.** The needs line of every section equals its sentence in the layer's Dependencies paragraph (31 of 31, by script); every supplier section cited in a statement or route is on the needs line of its section; the only own sections cited forward on a needs line are §5.24 in 4.20 and 4.21, marked for Checks. Forward pointers in prose (1.4 to 5.31, the Check of 2.8 to 3.12(a), 4.17 to 5.24(a), 4.20(d) to 5.26 and 5.28) are pointers and no inputs.
- **Ownership.** No roadmap on main, open head or board package states boats, the fairness hypothesis, stages, marks, hulls or the stencil; RestrictionSpacesOfStationsPartV's package names this roadmap as the builder of the hot operations from its sections. The consumers' citations were confirmed in their filed texts: InterpolationAtRetainedPlaces cites §2 and §31, its Parts II and IV §2, Part III §§1–4 and §31, Part V §§1–4 and §31, as "Downstream consumers" says. TateShafarevichFiniteness is on main; RankAndOrderOfVanishing and ZerosOfEllipticLFunctions are open heads.
- **Policy.** The pull request changes only this folder (README.md, Suggested.lean, additions.json with no addition, metadata.toml, sources.toml, reports). No gap, no "must provide", no pull-request number, process word, machine path or source line number in the README or the Lean file.
- Filed text: 31 sections compared; departures: none
- The Scope, Statuses, Owned elsewhere and Notation paragraphs of the filed text (board issue 41565) were compared too. Every filed statement is carried with its hypotheses, clause letters, field numbers and status. The two rewordings of the repair are no departures: filed §21 writes muOn(x, y), the library's name, and 4.21(a) writes μ_s(x, y), the name RestrictionSpacesOfStations §1.6(c) gives the same quantity; the filed status sentence is kept for every filed theorem and narrowed only for the seven added clauses.

### Beyond the filed text

1.2(d), 1.4(b), 5.31(b), (c), 2.5(c), 3.12(f), (g); the forms under Fair⁰ of the statements from 2.6 on, with the filed forms under Fair(z) kept as targets that follow; the Checks; the two Lean statements. Each was recomputed and is true.

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.12(f) and its Lean form | X = 0, Y = K, Z = V = 0; X = Y = V = 0, Z = K, b = 0; ℤ with f = g = id, a = b = 2; the zero ring | range 0 against K × 0 (f not onto); range 0 against 0 × K (ker b ⊄ g(ker f)); diagonal on both sides; ⊥ = ⊥. Proof: a y = b z, y = f x, z − g x ∈ ker b = g(x′) with f x′ = 0, ⟨f, g⟩(x + x′) = (y, z) | true | none |
| 3.12(g) and its Lean form | X = K, Y = Z = K², i(x) = (x, 0), r = y₁, g = id; a = b = id; a = 0, b the swap; X = 0 | 3 = 2 + 1; 3 > 2 + 0 with r∘b ≠ a∘r; dim Z ≤ dim Y. Proof: Z = range(f∘a) + g(ker r), dim ker r = dim Y − dim X; X, Z finite-dimensional, so no junk value of finrank | true | none |
| 1.2, fields against the library | each of the 20 fields of Fair | (4), (5), (16) under Strip = "0 ≤ x ≤ bar"; (19) "Live s ∨ Extra s"; (20) conclusion in pull of U^(8)·plain(s) by pen(U^(e)) | agree | none |
| 1.2(a)–(c) | X = Fl in (12); (x − y, y) in (14); X = Y in (c) | color(0) ∈ Fl eventually; color(x) − color(x − y) − color(y) ∈ Fl; 0 ≈ vol(X, X) = 0 | true | none |
| 2.6, 2.7 | k³ with hot K = ⟨e₁⟩, hot L = ⟨e₁, e₂⟩; S = ⊤, V = ⊥ | (⟨e₂⟩, 0): 1 = 2 − 1, model; (⟨e₁⟩, ⟨e₁⟩): 0 < 1, fit only; leak(⊤, ⊥) = dim X, leak(⊥, ⊤) = 0 | true | none |
| 2.8(a)–(c) | W = tile(Y, P ⊔ r_*N); W = ⊥; M = L | vol(P ⊔ r_*N, r_*N) = 0 so V ≤ W; dim V ≈ vol(P, P ⊔ r_*N); K ⊓ L = K returns [K, L] | true | none |
| 2.9(a) quotient clause, (c) | f̄ on quo(X, S) → quo(Y, V) | y′ − y ∈ zone V = num ⊓ hot N gives the tint modulo N, which is why the clause asks quo(Y, V) to fit [N, P]; (c): field (18) at the zone of S | true | none |
| 2.10, 2.11 | X the floor of the twin; r = 0; totality | hotPair = ⊥ against hot(O^Λ) = master(p); draw = 0; r(v) = a + b with a ∈ P, b ∈ O^Λ and zip(v, b) ∈ scr ⊓ left^*(L) | true | none |
| 3.12(a)–(c) | (ℤ/p²)^m; U = ⊤, V = range f in Nakayama | half length m of 2m; RestrictionSpacesOfStations §2.9(d) "(B − s)m ≤ dim ρ_s(U) for one s with 0 < s < B" at s = B′/2; §2.9(c) with ρ_(2B)(⊤) = ⊥ ≤ range f | true | none |
| 3.14, 3.15, 3.16 | x = bar/2; b = a·p and b = a; ε = 1 | 2B·unit·res(bar/2) = B²·unit; mass unit·res x and 0; B·unit < 3·B·unit/2 | Checks true | none |
| 4.20(a)–(d) against the library | a = unwind(p, q, canon) at p = ϖ and p ≠ ϖ; a = canon at p = ϖ | dep(twist(canon, −q)) = 0 − res(fare(ϖ, −q)·ν_s) = c(p), fare(p, e) = load(e)·log p being odd in e; dim tray = 3B/2·unit·res μ_s; (2B − B/2)m − (2B − 3B/2)m = B·m; at canon both terms lower by c(p)·unit | true; the five pairs are TrayPage (8), (12), (11), (14), (13) | none |
| 4.21(a) (repaired) | cell (s.a, s.b); x = y | μ_s(s.a, s.b) = μ_s, rank B·unit·res μ_s = dim hull; μ_s(x, x) = 0; the library's field asks a cell and a valid mode, as the README does | true | none |
| 4.22 Check | k = 1, p = 2, band (1, 2), s.t = t.t = 1 | ν_t = (1/2)(1 − 1/2) = 1/4, dim glass = unit·res((log 2)/4); the band (2, 4) of t satisfies b ≤ 2a; agrees with the node length of OAI26TSF Example 16.7 | true | none |
| 5.24, 5.26 | a = b; e = 0; wide x | B·res μ_s − 0; fare(p, 0) = 0; 2B·unit·(res x − res μ_s) on both sides | true | none |
| 5.28, 5.29 | EdgePage at q = 0; clause (5) | Seat 0 since load(0) = 0; 3.12(e) with f = draw_s, g = draw_t, a = sightLo, b = sightHi and the three facts of 4.22(e) | true | none |
| 5.30(a), (b) | the two inputs of the route | Visa(s, canon, sep, 1): shifts 0 = 0, shapes 0 ≤ 1; the poem of an OkLocal family keeps B_s(sep) | statement true; route short of two steps | C01 |
| 5.31(b), (c) | Fair against Fair⁰ | Pages is nine classes without the plus page; 1.3 uses SectionPage and ColdPage only; PrismAPI is a proposition | true | none |
| status sentence (repaired) | the 31 Locators lines | 291 names found; no name for 1.2(d), 1.4(b), 2.5(c), 3.12(f), (g), 5.31(b), (c) | true | none |

### Dependency check

    depcheck: 132 roadmaps, 676 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

### Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStationsPartIII (pull request 9112 at ada686a); PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3)
    sections: 0 finding(s) against 2fbaa0e8bd10 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

### Supplier citations

Where each supplier was read, at its newest text: RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartIV in their packages on the board; RestrictionSpacesOfStationsPartII and RestrictionSpacesOfStationsPartV in their packages submitted on the board (heads f539917 and 9720dc0; the ids 1.1–5.20 and 1.1–4.20 are those of their designs); RestrictionSpacesOfStationsPartIII and PressureLawsAndTaggedPacketsPartIII at the heads of their open roadmap pull requests; HyperfiniteLengthCategories and its Parts II and III in their designs on the board. "read" means the statement was read and the use recomputed in this pass; "objects located" means that every object this roadmap's contract names for the section was found in that section's text (by script, 223 terms over the 70 sections, none missing), the use having been recomputed by the two passes of round 1. The note gives the section's title at its first row.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations 1.7 | yes: board package | yes (objects located) | Roofs and the parameters of a station |
| 1.1 | RestrictionSpacesOfStationsPartII 1.4 | yes: submitted board package | yes (objects located) | Motors, chassis and sheets |
| 1.1 | RestrictionSpacesOfStationsPartII 2.7 | yes: submitted board package | yes (objects located) | Printings and plates |
| 1.1 | RestrictionSpacesOfStationsPartV 1.1 | yes: submitted board package | yes (objects located) | Atlases, chips and cells |
| 1.1 | RestrictionSpacesOfStationsPartV 1.2 | yes: submitted board package | yes (objects located) | Lands |
| 1.1 | RestrictionSpacesOfStationsPartV 2.9 | yes: submitted board package | yes (objects located) | Walls, the raise, digits, prunings and bows |
| 1.1 | HyperfiniteLengthCategories 4.9 | yes: board design | yes (objects located) | Spaces, laws, plots, legal elements |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.1 | yes: board design | yes (objects located) | Precisions |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | yes: board design | yes (objects located) | Signatures |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.5 | yes: board design | yes (objects located) | Pins |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.6 | yes: board design | yes (objects located) | Zones and their lattice |
| 1.2 | RestrictionSpacesOfStations 1.6 | yes: board package | yes (read) | Stamps, slots and cells |
| 1.2 | RestrictionSpacesOfStations 1.7 | yes: board package | yes (objects located) |  |
| 1.2 | RestrictionSpacesOfStations 2.8 | yes: board package | yes (read) | Rolls |
| 1.2 | RestrictionSpacesOfStations 5.18 | yes: board package | yes (objects located) | Reduction operations |
| 1.2 | RestrictionSpacesOfStationsPartII 1.1 | yes: submitted board package | yes (objects located) | Widths and live slots |
| 1.2 | RestrictionSpacesOfStationsPartII 1.2 | yes: submitted board package | yes (objects located) | Matrices at a station |
| 1.2 | RestrictionSpacesOfStationsPartII 1.4 | yes: submitted board package | yes (objects located) |  |
| 1.2 | RestrictionSpacesOfStationsPartII 2.7 | yes: submitted board package | yes (objects located) |  |
| 1.2 | RestrictionSpacesOfStationsPartII 3.8 | yes: submitted board package | yes (objects located) | The section page |
| 1.2 | RestrictionSpacesOfStationsPartII 3.9 | yes: submitted board package | yes (objects located) | The cold page |
| 1.2 | RestrictionSpacesOfStationsPartII 3.13 | yes: submitted board package | yes (objects located) | The mask page and the price page |
| 1.2 | RestrictionSpacesOfStationsPartII 5.19 | yes: submitted board package | yes (objects located) | Plus slots and air |
| 1.2 | RestrictionSpacesOfStationsPartV 1.1 | yes: submitted board package | yes (objects located) |  |
| 1.2 | RestrictionSpacesOfStationsPartV 1.2 | yes: submitted board package | yes (objects located) |  |
| 1.2 | RestrictionSpacesOfStationsPartV 1.5 | yes: submitted board package | yes (objects located) | Pulses, heights and plays |
| 1.2 | RestrictionSpacesOfStationsPartV 1.6 | yes: submitted board package | yes (objects located) | Density and volume |
| 1.2 | RestrictionSpacesOfStationsPartV 2.7 | yes: submitted board package | yes (objects located) | Rods and pens |
| 1.2 | RestrictionSpacesOfStationsPartV 2.8 | yes: submitted board package | yes (objects located) | Winds: gusts, ballasts, strokes, jibs and nibs |
| 1.2 | RestrictionSpacesOfStationsPartV 2.9 | yes: submitted board package | yes (objects located) |  |
| 1.2 | RestrictionSpacesOfStationsPartV 3.10 | yes: submitted board package | yes (objects located) | Rooms, ghosts and berths |
| 1.2 | RestrictionSpacesOfStationsPartV 3.16 | yes: submitted board package | yes (read) | Notes, taxes and visas |
| 1.2 | HyperfiniteLengthCategories 3.6 | yes: board design | yes (objects located) | Internal maps, predicates, finiteness, the index |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes: board design | yes (objects located) | Laws of orders of magnitude |
| 1.2 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes (objects located) | The residue field and the residue map |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.5 | yes: board design | yes (objects located) |  |
| 1.2 | HyperfiniteLengthCategoriesPartIII 2.7 | yes: board design | yes (objects located) | Detection, length, rank–nullity and modularity for zones |
| 1.3 | RestrictionSpacesOfStationsPartII 2.7 | yes: submitted board package | yes (objects located) |  |
| 1.3 | RestrictionSpacesOfStationsPartII 3.8 | yes: submitted board package | yes (objects located) |  |
| 1.3 | RestrictionSpacesOfStationsPartII 3.9 | yes: submitted board package | yes (objects located) |  |
| 1.3 | RestrictionSpacesOfStationsPartII 5.19 | yes: submitted board package | yes (objects located) |  |
| 1.4 | RestrictionSpacesOfStationsPartII 3.16 | yes: submitted board package | yes (objects located) | Pages, trials and factories |
| 1.4 | RestrictionSpacesOfStationsPartII 4.18 | yes: submitted board package | yes (read) | Tensor units, universal orders and the gauge law |
| 1.4 | RestrictionSpacesOfStationsPartII 5.19 | yes: submitted board package | yes (objects located) |  |
| 2.5 | RestrictionSpacesOfStationsPartV 1.2 | yes: submitted board package | yes (objects located) |  |
| 2.5 | RestrictionSpacesOfStationsPartV 2.7 | yes: submitted board package | yes (objects located) |  |
| 2.6 | RestrictionSpacesOfStationsPartV 1.2 | yes: submitted board package | yes (objects located) |  |
| 2.6 | RestrictionSpacesOfStationsPartV 1.6 | yes: submitted board package | yes (objects located) |  |
| 2.6 | HyperfiniteLengthCategories 4.9 | yes: board design | yes (objects located) |  |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes: board design | yes (objects located) |  |
| 2.6 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes (objects located) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.6 | yes: board design | yes (objects located) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | yes: board design | yes (objects located) |  |
| 2.6 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes (objects located) | Objects, elements and subobjects |
| 2.7 | RestrictionSpacesOfStationsPartV 1.6 | yes: submitted board package | yes (objects located) |  |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.1 | yes: board design | yes (objects located) |  |
| 2.7 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes (objects located) |  |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | yes: board design | yes (objects located) |  |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.8 | yes: board design | yes (objects located) | Leakage of zones |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes (objects located) |  |
| 2.8 | RestrictionSpacesOfStations 2.8 | yes: board package | yes (read) |  |
| 2.8 | RestrictionSpacesOfStationsPartV 1.5 | yes: submitted board package | yes (objects located) |  |
| 2.8 | RestrictionSpacesOfStationsPartV 1.6 | yes: submitted board package | yes (objects located) |  |
| 2.8 | RestrictionSpacesOfStationsPartV 2.7 | yes: submitted board package | yes (objects located) |  |
| 2.8 | RestrictionSpacesOfStationsPartV 2.8 | yes: submitted board package | yes (objects located) |  |
| 2.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes (objects located) |  |
| 2.8 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes (objects located) |  |
| 2.9 | RestrictionSpacesOfStationsPartV 1.6 | yes: submitted board package | yes (objects located) |  |
| 2.9 | RestrictionSpacesOfStationsPartV 2.7 | yes: submitted board package | yes (objects located) |  |
| 2.9 | RestrictionSpacesOfStationsPartV 2.9 | yes: submitted board package | yes (objects located) |  |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes (objects located) |  |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes: board design | yes (objects located) | Maps, images and kernels |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes: board design | yes (objects located) | Subobjects as objects, quotients, leakage of subobjects |
| 2.10 | RestrictionSpacesOfStationsPartV 1.6 | yes: submitted board package | yes (objects located) |  |
| 2.10 | RestrictionSpacesOfStationsPartV 2.7 | yes: submitted board package | yes (objects located) |  |
| 2.10 | RestrictionSpacesOfStationsPartV 2.9 | yes: submitted board package | yes (objects located) |  |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes (objects located) |  |
| 2.10 | HyperfiniteLengthCategoriesPartIII 1.2 | yes: board design | yes (objects located) |  |
| 2.10 | HyperfiniteLengthCategoriesPartIII 2.7 | yes: board design | yes (objects located) |  |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes: board design | yes (objects located) |  |
| 2.11 | RestrictionSpacesOfStationsPartV 2.7 | yes: submitted board package | yes (objects located) |  |
| 2.11 | RestrictionSpacesOfStationsPartV 2.9 | yes: submitted board package | yes (objects located) |  |
| 2.11 | HyperfiniteLengthCategories 4.11 | yes: board design | yes (objects located) | Closure rules of legality |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.10 | yes: board design | yes (objects located) | Wire maps that descend; binary products |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes: board design | yes (objects located) |  |
| 3.12 | RestrictionSpacesOfStations 2.8 | yes: board package | yes (read) |  |
| 3.12 | RestrictionSpacesOfStations 2.9 | yes: board package | yes (read) | Depth and free bars |
| 3.12 | RestrictionSpacesOfStationsPartV 1.5 | yes: submitted board package | yes (objects located) |  |
| 3.12 | RestrictionSpacesOfStationsPartV 1.6 | yes: submitted board package | yes (objects located) |  |
| 3.12 | RestrictionSpacesOfStationsPartV 2.8 | yes: submitted board package | yes (objects located) |  |
| 3.12 | RestrictionSpacesOfStationsPartV 2.9 | yes: submitted board package | yes (objects located) |  |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes (objects located) |  |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.4 | yes: board design | yes (objects located) | Length categories at a scale |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes (objects located) |  |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes: board design | yes (objects located) |  |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.13 | yes: board design | yes (objects located) | Injective and surjective maps; isomorphisms |
| 3.13 | RestrictionSpacesOfStations 3.11 | yes: board package | yes (read) | Projectors and radial views |
| 3.13 | RestrictionSpacesOfStationsPartV 1.3 | yes: submitted board package | yes (objects located) | The mesh measure, clipping and fogs |
| 3.13 | RestrictionSpacesOfStationsPartV 1.4 | yes: submitted board package | yes (objects located) | Integrals of native integrands; the cloud |
| 3.13 | RestrictionSpacesOfStationsPartV 1.6 | yes: submitted board package | yes (objects located) |  |
| 3.13 | RestrictionSpacesOfStationsPartV 2.9 | yes: submitted board package | yes (objects located) |  |
| 3.13 | HyperfiniteLengthCategories 3.7 | yes: board design | yes (objects located) | Hyper arithmetic and internal arrays |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.2 | yes: board design | yes (objects located) | The horizon and the scales |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes (objects located) |  |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes (objects located) |  |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | yes: board design | yes (objects located) |  |
| 3.14 | RestrictionSpacesOfStations 2.8 | yes: board package | yes (read) |  |
| 3.14 | RestrictionSpacesOfStations 5.17 | yes: board package | yes (objects located) | Reduction data and gauges |
| 3.14 | RestrictionSpacesOfStations 5.18 | yes: board package | yes (objects located) |  |
| 3.14 | RestrictionSpacesOfStationsPartII 1.2 | yes: submitted board package | yes (objects located) |  |
| 3.14 | RestrictionSpacesOfStationsPartII 1.4 | yes: submitted board package | yes (objects located) |  |
| 3.14 | RestrictionSpacesOfStationsPartV 1.1 | yes: submitted board package | yes (objects located) |  |
| 3.14 | RestrictionSpacesOfStationsPartV 1.5 | yes: submitted board package | yes (objects located) |  |
| 3.14 | RestrictionSpacesOfStationsPartV 2.9 | yes: submitted board package | yes (objects located) |  |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes (objects located) |  |
| 3.15 | RestrictionSpacesOfStations 2.8 | yes: board package | yes (read) |  |
| 3.15 | RestrictionSpacesOfStations 2.9 | yes: board package | yes (read) |  |
| 3.15 | RestrictionSpacesOfStations 3.11 | yes: board package | yes (read) |  |
| 3.15 | RestrictionSpacesOfStationsPartII 1.2 | yes: submitted board package | yes (objects located) |  |
| 3.15 | RestrictionSpacesOfStationsPartII 1.4 | yes: submitted board package | yes (objects located) |  |
| 3.15 | RestrictionSpacesOfStationsPartII 2.7 | yes: submitted board package | yes (objects located) |  |
| 3.15 | RestrictionSpacesOfStationsPartIII §1.3 | yes: open pull request head | yes (read) | Section maps under the section page |
| 3.15 | RestrictionSpacesOfStationsPartV 1.5 | yes: submitted board package | yes (objects located) |  |
| 3.15 | RestrictionSpacesOfStationsPartV 1.6 | yes: submitted board package | yes (objects located) |  |
| 3.15 | RestrictionSpacesOfStationsPartV 2.8 | yes: submitted board package | yes (objects located) |  |
| 3.15 | RestrictionSpacesOfStationsPartV 2.9 | yes: submitted board package | yes (objects located) |  |
| 3.16 | RestrictionSpacesOfStationsPartII 1.1 | yes: submitted board package | yes (objects located) |  |
| 3.16 | RestrictionSpacesOfStationsPartII 1.4 | yes: submitted board package | yes (objects located) |  |
| 3.16 | RestrictionSpacesOfStationsPartII 2.7 | yes: submitted board package | yes (objects located) |  |
| 3.16 | RestrictionSpacesOfStationsPartV 1.5 | yes: submitted board package | yes (objects located) |  |
| 3.16 | RestrictionSpacesOfStationsPartV 2.8 | yes: submitted board package | yes (objects located) |  |
| 3.16 | RestrictionSpacesOfStationsPartV 2.9 | yes: submitted board package | yes (objects located) |  |
| 3.16 | RestrictionSpacesOfStationsPartV 3.10 | yes: submitted board package | yes (objects located) |  |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.2 | yes: board design | yes (objects located) |  |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes (objects located) |  |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.13 | yes: board design | yes (objects located) |  |
| 4.17 | RestrictionSpacesOfStations 1.6 | yes: board package | yes (read) |  |
| 4.17 | RestrictionSpacesOfStationsPartII 1.1 | yes: submitted board package | yes (objects located) |  |
| 4.17 | RestrictionSpacesOfStationsPartII 1.6 | yes: submitted board package | yes (read) | Lattice modes and notches |
| 4.17 | RestrictionSpacesOfStationsPartV 2.8 | yes: submitted board package | yes (objects located) |  |
| 4.17 | RestrictionSpacesOfStationsPartV 3.10 | yes: submitted board package | yes (objects located) |  |
| 4.17 | RestrictionSpacesOfStationsPartV 3.13 | yes: submitted board package | yes (read) | Debt, drag and depth |
| 4.17 | RestrictionSpacesOfStationsPartV 3.14 | yes: submitted board package | yes (objects located) | Exchanging p against U on a berth |
| 4.17 | RestrictionSpacesOfStationsPartV 1.5 | yes: submitted board package | yes (objects located) |  |
| 4.17 | RestrictionSpacesOfStationsPartV 3.12 | yes: submitted board package | yes (objects located) | Gaps of berths; the altitude; volumes of gusts and ballasts |
| 4.18 | RestrictionSpacesOfStationsPartII 1.2 | yes: submitted board package | yes (objects located) |  |
| 4.18 | RestrictionSpacesOfStationsPartII 1.6 | yes: submitted board package | yes (read) |  |
| 4.18 | RestrictionSpacesOfStationsPartII 2.7 | yes: submitted board package | yes (objects located) |  |
| 4.18 | RestrictionSpacesOfStationsPartV 2.8 | yes: submitted board package | yes (objects located) |  |
| 4.18 | RestrictionSpacesOfStationsPartV 2.9 | yes: submitted board package | yes (objects located) |  |
| 4.18 | RestrictionSpacesOfStationsPartV 3.10 | yes: submitted board package | yes (objects located) |  |
| 4.18 | RestrictionSpacesOfStationsPartV 3.14 | yes: submitted board package | yes (objects located) |  |
| 4.18 | RestrictionSpacesOfStationsPartV 3.16 | yes: submitted board package | yes (read) |  |
| 4.19 | RestrictionSpacesOfStations 5.18 | yes: board package | yes (objects located) |  |
| 4.19 | RestrictionSpacesOfStationsPartII 1.1 | yes: submitted board package | yes (objects located) |  |
| 4.19 | RestrictionSpacesOfStationsPartII 1.2 | yes: submitted board package | yes (objects located) |  |
| 4.19 | RestrictionSpacesOfStationsPartII 1.4 | yes: submitted board package | yes (objects located) |  |
| 4.19 | RestrictionSpacesOfStationsPartII 2.7 | yes: submitted board package | yes (objects located) |  |
| 4.19 | RestrictionSpacesOfStationsPartV 3.10 | yes: submitted board package | yes (objects located) |  |
| 4.19 | RestrictionSpacesOfStationsPartV 3.14 | yes: submitted board package | yes (objects located) |  |
| 4.20 | RestrictionSpacesOfStations 1.7 | yes: board package | yes (objects located) |  |
| 4.20 | RestrictionSpacesOfStations 2.8 | yes: board package | yes (read) |  |
| 4.20 | RestrictionSpacesOfStationsPartII 1.2 | yes: submitted board package | yes (objects located) |  |
| 4.20 | RestrictionSpacesOfStationsPartII 1.4 | yes: submitted board package | yes (objects located) |  |
| 4.20 | RestrictionSpacesOfStationsPartII 1.6 | yes: submitted board package | yes (read) |  |
| 4.20 | RestrictionSpacesOfStationsPartII 3.12 | yes: submitted board package | yes (read) | The tray page and the edge page |
| 4.20 | RestrictionSpacesOfStationsPartV 1.5 | yes: submitted board package | yes (objects located) |  |
| 4.20 | RestrictionSpacesOfStationsPartV 2.8 | yes: submitted board package | yes (objects located) |  |
| 4.20 | RestrictionSpacesOfStationsPartV 3.10 | yes: submitted board package | yes (objects located) |  |
| 4.20 | RestrictionSpacesOfStationsPartV 3.12 | yes: submitted board package | yes (objects located) |  |
| 4.20 | RestrictionSpacesOfStationsPartV 3.13 | yes: submitted board package | yes (read) |  |
| 4.20 | RestrictionSpacesOfStationsPartV 3.14 | yes: submitted board package | yes (objects located) |  |
| 4.20 | RestrictionSpacesOfStationsPartV 3.16 | yes: submitted board package | yes (read) |  |
| 4.21 | RestrictionSpacesOfStations 1.6 | yes: board package | yes (read) |  |
| 4.21 | RestrictionSpacesOfStations 3.11 | yes: board package | yes (read) |  |
| 4.21 | RestrictionSpacesOfStationsPartV 1.5 | yes: submitted board package | yes (objects located) |  |
| 4.21 | RestrictionSpacesOfStationsPartV 2.9 | yes: submitted board package | yes (objects located) |  |
| 4.21 | RestrictionSpacesOfStationsPartV 3.10 | yes: submitted board package | yes (objects located) |  |
| 4.21 | RestrictionSpacesOfStationsPartV 3.12 | yes: submitted board package | yes (objects located) |  |
| 4.21 | RestrictionSpacesOfStationsPartV 3.16 | yes: submitted board package | yes (read) |  |
| 4.22 | RestrictionSpacesOfStationsPartII 1.2 | yes: submitted board package | yes (objects located) |  |
| 4.22 | RestrictionSpacesOfStationsPartII 2.7 | yes: submitted board package | yes (objects located) |  |
| 4.22 | RestrictionSpacesOfStationsPartII 3.10 | yes: submitted board package | yes (objects located) | The flight page |
| 4.22 | RestrictionSpacesOfStationsPartIV 2.7 | yes: board package | yes (objects located) | Forks: the Chinese remainder theorem in F |
| 4.22 | RestrictionSpacesOfStationsPartIV 5.19 | yes: board package | yes (read) | One realisation at two shifts |
| 4.22 | RestrictionSpacesOfStationsPartV 2.8 | yes: submitted board package | yes (objects located) |  |
| 4.22 | RestrictionSpacesOfStationsPartV 3.16 | yes: submitted board package | yes (read) |  |
| 4.22 | RestrictionSpacesOfStationsPartV 4.17 | yes: submitted board package | yes (objects located) | Lens matches, joint and slit lattices |
| 4.22 | RestrictionSpacesOfStationsPartV 4.18 | yes: submitted board package | yes (objects located) | The polar selector |
| 4.22 | RestrictionSpacesOfStationsPartV 4.19 | yes: submitted board package | yes (objects located) | Bounds for a pairing |
| 4.23 | RestrictionSpacesOfStationsPartII 2.7 | yes: submitted board package | yes (objects located) |  |
| 4.23 | RestrictionSpacesOfStationsPartV 3.13 | yes: submitted board package | yes (read) |  |
| 4.23 | RestrictionSpacesOfStationsPartV 3.16 | yes: submitted board package | yes (read) |  |
| 5.24 | RestrictionSpacesOfStations 2.8 | yes: board package | yes (read) |  |
| 5.24 | RestrictionSpacesOfStationsPartII 1.2 | yes: submitted board package | yes (objects located) |  |
| 5.24 | RestrictionSpacesOfStationsPartII 1.6 | yes: submitted board package | yes (read) |  |
| 5.24 | RestrictionSpacesOfStationsPartV 1.5 | yes: submitted board package | yes (objects located) |  |
| 5.24 | RestrictionSpacesOfStationsPartV 2.8 | yes: submitted board package | yes (objects located) |  |
| 5.24 | RestrictionSpacesOfStationsPartV 3.12 | yes: submitted board package | yes (objects located) |  |
| 5.24 | RestrictionSpacesOfStationsPartV 3.13 | yes: submitted board package | yes (read) |  |
| 5.24 | RestrictionSpacesOfStationsPartV 3.14 | yes: submitted board package | yes (objects located) |  |
| 5.24 | HyperfiniteLengthCategoriesPartII 2.6 | yes: board design | yes (objects located) |  |
| 5.25 | RestrictionSpacesOfStationsPartII 3.10 | yes: submitted board package | yes (objects located) |  |
| 5.25 | RestrictionSpacesOfStationsPartII 3.11 | yes: submitted board package | yes (read) | The hot page |
| 5.25 | RestrictionSpacesOfStationsPartV 3.13 | yes: submitted board package | yes (read) |  |
| 5.25 | RestrictionSpacesOfStationsPartV 3.16 | yes: submitted board package | yes (read) |  |
| 5.26 | RestrictionSpacesOfStations 5.18 | yes: board package | yes (objects located) |  |
| 5.26 | RestrictionSpacesOfStationsPartII 1.1 | yes: submitted board package | yes (objects located) |  |
| 5.26 | RestrictionSpacesOfStationsPartII 1.4 | yes: submitted board package | yes (objects located) |  |
| 5.26 | RestrictionSpacesOfStationsPartII 3.8 | yes: submitted board package | yes (objects located) |  |
| 5.26 | RestrictionSpacesOfStationsPartII 3.12 | yes: submitted board package | yes (read) |  |
| 5.26 | RestrictionSpacesOfStationsPartIII §1.3 | yes: open pull request head | yes (read) |  |
| 5.26 | RestrictionSpacesOfStationsPartIII §1.5 | yes: open pull request head | yes (read) | Evaluation below and above the critical width |
| 5.26 | HyperfiniteLengthCategoriesPartIII 2.7 | yes: board design | yes (objects located) |  |
| 5.27 | RestrictionSpacesOfStations 2.8 | yes: board package | yes (read) |  |
| 5.27 | RestrictionSpacesOfStationsPartII 1.2 | yes: submitted board package | yes (objects located) |  |
| 5.27 | RestrictionSpacesOfStationsPartII 3.14 | yes: submitted board package | yes (objects located) | The digit page |
| 5.27 | RestrictionSpacesOfStationsPartV 1.5 | yes: submitted board package | yes (objects located) |  |
| 5.27 | RestrictionSpacesOfStationsPartV 2.9 | yes: submitted board package | yes (objects located) |  |
| 5.27 | RestrictionSpacesOfStationsPartV 3.10 | yes: submitted board package | yes (objects located) |  |
| 5.27 | RestrictionSpacesOfStationsPartV 3.14 | yes: submitted board package | yes (objects located) |  |
| 5.27 | RestrictionSpacesOfStationsPartV 3.15 | yes: submitted board package | yes (objects located) | Grids |
| 5.28 | RestrictionSpacesOfStations 5.18 | yes: board package | yes (objects located) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 1.1 | yes: submitted board package | yes (objects located) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 1.2 | yes: submitted board package | yes (objects located) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 1.4 | yes: submitted board package | yes (objects located) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 3.12 | yes: submitted board package | yes (read) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 3.13 | yes: submitted board package | yes (objects located) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 5.19 | yes: submitted board package | yes (objects located) |  |
| 5.28 | RestrictionSpacesOfStationsPartII 5.20 | yes: submitted board package | yes (objects located) | Drips, mounts and wraps |
| 5.28 | RestrictionSpacesOfStationsPartV 3.10 | yes: submitted board package | yes (objects located) |  |
| 5.28 | RestrictionSpacesOfStationsPartV 3.14 | yes: submitted board package | yes (objects located) |  |
| 5.28 | RestrictionSpacesOfStationsPartV 3.15 | yes: submitted board package | yes (objects located) |  |
| 5.28 | RestrictionSpacesOfStationsPartV 3.16 | yes: submitted board package | yes (read) |  |
| 5.29 | RestrictionSpacesOfStationsPartII 2.7 | yes: submitted board package | yes (objects located) |  |
| 5.29 | RestrictionSpacesOfStationsPartII 3.15 | yes: submitted board package | yes (read) | The lens page |
| 5.29 | RestrictionSpacesOfStationsPartV 1.5 | yes: submitted board package | yes (objects located) |  |
| 5.29 | RestrictionSpacesOfStationsPartV 3.14 | yes: submitted board package | yes (objects located) |  |
| 5.29 | RestrictionSpacesOfStationsPartV 4.17 | yes: submitted board package | yes (objects located) |  |
| 5.29 | RestrictionSpacesOfStationsPartV 4.19 | yes: submitted board package | yes (objects located) |  |
| 5.30 | RestrictionSpacesOfStationsPartII 1.6 | yes: submitted board package | yes (read) |  |
| 5.30 | RestrictionSpacesOfStationsPartII 4.17 | yes: submitted board package | yes (objects located) | Tails |
| 5.30 | RestrictionSpacesOfStationsPartII 4.18 | yes: submitted board package | yes (read) |  |
| 5.30 | RestrictionSpacesOfStationsPartV 3.10 | yes: submitted board package | yes (objects located) |  |
| 5.30 | RestrictionSpacesOfStationsPartV 4.20 | yes: submitted board package | yes (read) | The trim pen and the gauge boost |
| 5.30 | HyperfiniteLengthCategories 2.4 | yes: board design | yes (objects located) | Germs at bounded support; internal types |
| 5.30 | HyperfiniteLengthCategories 3.6 | yes: board design | yes (objects located) |  |
| 5.30 | HyperfiniteLengthCategoriesPartIII 3.9 | yes: board design | yes (objects located) |  |
| 5.30 | HyperfiniteLengthCategoriesPartIII 3.13 | yes: board design | yes (objects located) |  |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: open pull request head | yes (objects located) | Witt prisms |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes: open pull request head | yes (objects located) | The prism statement holds |
| 5.31 | RestrictionSpacesOfStationsPartII 3.16 | yes: submitted board package | yes (objects located) |  |
| 5.31 | RestrictionSpacesOfStationsPartII 4.18 | yes: submitted board package | yes (read) |  |
| 5.31 | RestrictionSpacesOfStationsPartII 5.19 | yes: submitted board package | yes (objects located) |  |

## Not verifiable

- No Lean was run in this pass: the elaborated types of the two declarations were compared as recorded for this head, not produced here; the repair's report says the file elaborates with two `sorry` warnings.
- The side conditions among scales that the routes marked T2 leave to the library's tactics.
- The seven family suppliers that are on neither main nor an open roadmap pull request were read on the board; the dependency and section checks do not see them. RestrictionSpacesOfStationsPartII and RestrictionSpacesOfStationsPartV were read at packages still under review, whose text may change.
- That the library builds: nothing was built. None of the 62 cited files contains the word `sorry`, `axiom` or `native_decide` (word search), but no proof was replayed. The 27 modules of the import closure that are not cached were not searched for the plus page; they lie below the plates, on which the class PlusPage is defined.

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- **Licence.** The two statements of `Suggested.lean` restate for modules the library's `paired_range` (Rect/Lens/Rendezvous.lean) and `tide_cost` (Rect/Vessel/Tide.lean), with the same letters for the maps and other names; `sources.toml` records the repository as Apache-2.0.
- **Scope.** The Summary states the four headlines under Fair⁰(z), a hypothesis the collection does not declare (it declares Fair, with the plus page); the README keeps the Fair(z) forms beside them, and no cached Rectangle file names the plus page.
- **Merge order.** RestrictionSpacesOfStationsPartV, a supplier in 19 sections, is not in the merge-order file (its package is under review on the board); seven family suppliers are cited without the section sign until their roadmaps are readable by the tools.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "65bdd864fb777217e37abe89a3eda3f90549d59c", "job": "RT-RestrictionSpacesOfStationsPartVI~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
