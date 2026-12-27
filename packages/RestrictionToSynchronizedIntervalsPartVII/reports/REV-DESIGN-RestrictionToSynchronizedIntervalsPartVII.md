<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47388#issuecomment-8109641067 -->
Review (claude) of a8ed8e6

Verdict: needs_changes

**Source independence:** 25 passages compared with 3 sources (10 manuscript locators and the docstrings and signatures of 15 library files), none shared beyond formulas; largest share OAI26lib, 25 of 35 locators; contents compared with OAI26lib: the folder has no table of contents, the 25 sections correspond to its 30 files as the filed text fixes them, grouped by the mathematics (the system, the nine pages, cuts and ranks, prices, the family) in an order the *Needs:* lines force except between Layers 3 and 4: independent.

**Research link:** the rolling family with its soundness, the mesh law, the gain law and the upgrade are hypotheses of the arrangement theorem that the collection's formal proofs on zeros of L-functions and ranks of elliptic curves over ℚ apply (OpenAI 2026: OAI26BSD Theorems 3.40 and 3.80, OAI26TSF Theorem 16.13); rests on the README's Summary and those locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline target is carried only by the OpenAI mathematics collection (openai/math at commit 25d68c0, Lean folder EllipticRank/Rebase and two unrefereed preprints of 2026, read here), which meets the tests of published mathematics, personal mathematics, and importance and fit; the field is mathematics (arithmetic geometry through nonstandard length categories).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The seven statements that the plan places in a Layer 0 of this roadmap are not in the README, which cites four parts that have no text as if they supplied them

   An implementer of almost any section is stuck at its first step: 1.2(a) rests on "the anchor criterion (RestrictionToSynchronizedIntervalsPartV §1.3(d))", 2.6(b)(9) on "an injective map descends to a bijection … (RestrictionToSynchronizedIntervalsPartV §1.2(b))", 4.24(d) on the peer identities of RestrictionToSynchronizedIntervalsPartIV §3.8, and none of these sections can be opened. RestrictionToSynchronizedIntervalsPartII, PartIV, PartV and PartVI are on the board as filed targets only: no README on main, none in an open pull request, no design, and no line of the merge order. The section check reports 130 unresolved citations; 33 are of accepted designs earlier in the merge order (HyperfiniteLengthCategories and its Parts II, III and VI, VerticalFluxReduction), and the other 97 are of these four parts (Part V 68, Part VI 25, Part II 2, Part IV 2).

   The plan knows this: each of its seven `gaps` entries (descent calculus, guards, bindings, rows–flights–sky, lengths, peers and masks, fluency) names this roadmap as the supplier and "Layer 0, a section of its own that says it belongs in" the owning part. The README has Layers 1 to 5 only. Its `## Exact supplier contracts` carries four subsections "From TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartII / PartIV / PartV / PartVI" written exactly like those of suppliers that exist, the Summary says in the present tense that Part V "supplies traces, frames, the descent of maps and the bindings", and `## Scope and ownership` "leaves" the same material to those parts. Nothing tells a reader that these sections are planned, and the statements themselves (the rules of descent by letter, the consequences of Sync for each operation, the row and sky identities, the saturation and power-cost rules, the peer identities, the definition of the sound scan) are stated nowhere a reader can open; the plan's `needs` fields only point back at the same section numbers.

   The smallest change: add to the README a Layer 0 with one section per entry of the plan, each stating in the roadmap's own words the definitions and the rules that Layers 1 to 5 use (the Conventions paragraphs "Descent", "The guards of rebasing", "The bindings" and "Rows, peers and fluency" already hold most of the definitions; the lettered rules cited in the routes are what is missing), each saying in which part and layer it belongs and that it is written only if that part has not entered the merge order before this roadmap; list the seven under their owners in `## Exact supplier contracts` as sections this roadmap adds; and let the Summary and the scope say "planned in" where they now say "supplies" and "leaves to". The material is available: I checked every lettered citation of the sampled sections against the four parts' filed texts and found each rule there (list under Verified sound), so the Layer 0 sections can be written at the generality those texts give, which is that of every length category for the descent calculus. Tested on the instance above: with a Layer 0 section stating the anchor criterion, the route of 1.2(a) can be followed from texts that exist.

2. **F02** (P2) The Check "The clamp" of 1.2 says that ledge is moderate at basic, which is false

   The second Check of 1.2 (line 151) justifies that x = 2·ledge is a width of z by "ledge is moderate at basic, so 2·ledge is moderate at bigger". RestrictionSpacesOfStationsPartII §1.1(b) states `1 ≺_v(basic) ledge`: ledge lies above every standard power of v(basic), so it is not moderate at basic. The README itself uses this in the route of 2.6(b)(2) ("a width of z_b is moderate at basic and 1 ≺_v(basic) ledge, so it is slim") and in the second Check of 2.6 ("widths of z_b, all of which lie below ledge"); if ledge were moderate at basic, 2·ledge would be a width of z_b that is not slim, and 2.6(b)(2) would fail at it by the very computation of this Check (a·res(ledge) against 2a·res(ledge)).

   The conclusion of the Check is true and only the reason needs replacing: ledge = v(mid(basic, mid(basic, bigger))) is the value of a scale below bigger (RestrictionSpacesOfStationsPartII §1.1(a)), so ledge and 2·ledge are moderate at bigger, and z is roomy, so d = bigger and 2·ledge is a width of z. With that sentence the Check reads: dim V′(2·ledge) = a·res(ledge) against (mass U − mass L)·res(2·ledge) = 2a·res(ledge), different for a > 0 since res(ledge) ≥ 1.

3. **F03** (P2) The route of 1.2(a) cites RestrictionToSynchronizedIntervalsPartV §2.7 where the filed text cites RestrictionSpacesOfStationsPartIII for the zone of a restriction

   The filed text (board issue 42333, §2, route of (a)) takes "zone restrict(T, x) = T ⊓ v(x)" for plain z from RestrictionSpacesOfStationsPartIII §10, which is §2.10 there. The README (line 138) cites "RestrictionToSynchronizedIntervalsPartV §2.7, its opening statements" instead. A filed citation is carried as filed, and here the change also costs something: RestrictionSpacesOfStationsPartIII §2.10 can be opened today and defines restrict(U, x) as the hull (U ⊓ v(x)) ⊔ den, which for plain plates (den = ⊥) is the claim; Part V has no text. The *Needs:* line of 1.2 already lists RestrictionSpacesOfStationsPartIII §2.10. Restore the citation in the route of 1.2(a); the same fact is cited to Part V §2.7 in the routes of 3.17(c) and 4.19(d), where the filed text gives no citation and RestrictionSpacesOfStationsPartIII §2.10 would serve as well.

**Summary.** The mathematics of the design holds up: every statement of the fifteen sampled sections agrees with the declaration it names in the formal library, every lettered rule it takes from the family's other parts is in those parts' filed texts, and the computed instances below found no false theorem. Changes are needed on three points: the seven statements the plan places in a Layer 0 of this roadmap appear nowhere in the README, which instead lists four parts that have no text as suppliers (R01); one Check asserts that ledge is moderate at basic, which the supplier and the README's own 2.6 contradict (R02); and one filed citation is re-pointed to another roadmap (R03). There are three small corrections and no format note.

## C01 — The route of 4.24(d) uses the peer identity of the masks without the cheapness it requires

The route (line 828) passes from MM(s, x, y, A) to MM(c′.s, c′.x, c′.y, A) by RestrictionToSynchronizedIntervalsPartIV §§3.7(d) and 3.8(c). In that part's filed text, §8(c) holds for CheapB(A), and the library's proof supplies it (OAI26lib Upgrade.lean line 113: cheapness from "bought at a client with wide y", then line 114). The README's route, marked T1 with every step written out, does not say where CheapB(A) comes from. Add the clause: A is bought at the client c′ and c′.y is wide, so A is CheapB (RestrictionSpacesOfStationsPartIII §2.9(e), already on the *Needs:* line).

## C02 — The paragraph "Formal statements" plans a Lean file made of the numeric clauses, which are not headline theorems

The Conventions (line 91) say the roadmap's Lean file will state 4.21(f)–(h), 2.16(c) and 4.24(e) against Mathlib. Each is an inequality between free real or natural numbers whose conclusion is algebra on its hypotheses; none names an object of the roadmap, and the four headline theorems of the Summary are, as the paragraph says, not statable at the pins. The package stage would have to remove such declarations again. Say instead that no headline theorem is statable at the pins, with the carriers that are missing (length categories at a scale, plates, pages, traces, synchronised cuts), and keep the five clauses as README targets with their Checks. The closing sentence of that paragraph about what the file does not contain can go with it.

## C03 — 4.21(d) attributes the bound ℓ_s ≤ log 2 to RestrictionSpacesOfStations §1.6(b), which states 0 < ℓ < 1

The route of 4.21(d) (line 734) takes ℓ_s ∈ (0, log 2] from RestrictionSpacesOfStations §1.6(b). That clause gives 0 < ℓ < 1; the bound ℓ ≤ log 2, which (h) needs, follows from the condition b ≤ 2a in the definition of a stamp at the head of §1.6 (ℓ = log(b/a) ≤ log 2). Cite the definition for the upper bound.

## Questions for the author

- The Conventions ("The air") state every result that names fly₂ for every air ω with AirPage(ω), where the filed text speaks of the air that Rooted provides. Sky, row₂ and the shadows are objects of Part VI, whose filed text (§§1, 11) defines them through the chosen air. Does the claim for every ω rest on Part VI defining these objects with ω as a parameter? If so, the Layer 0 section of R01 for rows, flights and the sky is where that parameter has to be stated; I could not check it, Part VI having no design.

## Adversarial table

Values computed in this review (vector spaces with dimension as length, ℤ/p⁴ with ρ_τ = p^τ, and real numbers).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2(a), Check "The clamp" | x = 2·ledge, a > 0 | dim V′ = a·res(ledge); (mass U − mass L)·res x = 2a·res(ledge); ledge not moderate at basic (supplier §1.1(b)), moderate at bigger | Check's conclusion true, its reason false | R02 |
| 1.2(a) | L = U | v′(x) = U = den′, V′(x) = 0; restrict(U, x)/restrict(U, x) = 0 | holds | none |
| 1.4 factor 3/4 | canon, j = 0 | (2B − B/2)·aμ = (3B/2)aμ = (3/4)(2Baμ); with 1/2: (3B/2 − B)aμ = (B/2)aμ | 3/4 gives cost′(canon) = 0 | none |
| 1.5 count | table rows | 1 + 2 + 4 + 4 + 3 + 2 + 4 = 20; 20 + 7 = 27, the supplier's count of operations | holds | none |
| 2.7(a) | L₀ = U₀ | X′ = 0, slices 0, both sides 0 | holds | none |
| 2.7(b), Check | I empty | res x = 0; rank of the map into the zero object 0 = a·min(0, 0) | holds | none |
| 2.8(a) | X = ℤ/p⁴, B = 2, S = pX, T = X | ker π′ = p²X ≤ S; dim Z = 2, range g = pX/p²X of length 1; 2 − 1 = 1 = 4 − 3 | equality | none |
| 2.8(a) route | general | dim range g = dim S − dim ker π′ (needs ker π′ = Im_B(T) ≤ Im_B(X) ≤ S, a clause of "wrap"); dim Z = dim T − dim ker π′ | holds | none |
| 2.9(b)–(d) | m = canon, e Seat; m = unwind(q, j, canon) | cost′(twist(canon, e)) = −a·res(fare·ν); cost′(twist(canon, −j)) = +a·res(fare(q, j)·ν) = c₀, so dim tray′ = (3B/2)aμ + c₀ − c₀ | (b), (c), (d) agree with each other and with 2.8(d) | none |
| 2.10(a) | τ = 0; τ ≥ B | down(Y) = Y′; 0 = 0 | holds | none |
| 2.10(d) | τ ≥ B | Im_τ(Y′) = 0 ≤ any range | holds without (c) | none |
| 2.12(c) | t = s; a = 0 | B·(aμ_s − aμ_s) = 0; B·0 = 0 | holds | none |
| 2.13(a) | f = 0 | 0 descends to 0 | holds | none |
| 2.14(a) | k², L₀ = K₀ = k·e₁, f(e₁) = 0, f(e₂) = e₁, E = k·e₂ | down(E) ⊓ ker f′ of dimension 1; down(E ⊓ ker f) = 0; K₀ ⊓ f(E) = k·e₁ ≰ 0 | hypothesis needed, Check true | none |
| 2.16(c) | a = μ = B = 1, T = 0; B = 2μ, T = 0 and T = 2Baμ | 3/2 > 1; 3aμ² and aμ² ≤ 4aμ² | holds with 2μ ≤ B, fails without | none |
| 2.16(c) proof | general | \|T − (3/2)Baμ\| ≤ (3/2)Baμ ≤ (3/4)aB² (B ≥ 2μ ≥ 0) | holds | none |
| 2.16(b)(2) | s not live | Y′ = Vy′(μ_s, p) is not empty and pour′ = 0; Total (2) asks live s only (supplier §2.11(b)) | consistent | none |
| 3.17(c) | T = L; T = U | (L ⊓ v) ⊔ L = L, mass′ = 0; (U ⊓ v) ⊔ L = v′, mass′ = a | holds | none |
| 3.17(c) modular law | L ≤ T ≤ U | T ⊓ ((U ⊓ v) ⊔ L) = (T ⊓ U ⊓ v) ⊔ L = (T ⊓ v) ⊔ L | holds | none |
| 3.18(a) | k², f first coordinate, L₀ = 0, U₀ = k·e₁; U₀ = k·e₂ | 1 − 0 = 1 = rank f′; 0 − 0 = 0 with f′ = 0 | attained; holds | none |
| 3.18(c) | any L ≤ U | amounts: mass L + (mass U − mass L) + (unit − mass U) = unit; spreads telescope to D(knot(top), ·) − D(knot(⊥), ·) ≤ D(Y, ker f) = rank f | holds for every s and p | none |
| 4.19(a) | meet hypothesis | both sides of dimension 2B(dim E + dim F − dim(E ⊓ F)) | holds | none |
| 4.19(e) | w ∈ restrict(U, y) | ev(w) = ev(vx(u)) with u ∈ restrict(U, μ_s) (ver(s, A) bijective, keeps the cut); w − vx(u) ∈ guard | decomposition holds | none |
| 4.20(b), (c) | derivation from (a) | i(E) ⊔ g⁻¹P = g⁻¹Q both inclusions; the two instances of (b) add to (c) term by term | holds | none |
| 4.20(f) with w = dim | vector spaces | dim(E ⊓ f⁻¹F) + dim(fE ⊔ F) = dim(E ⊓ ker f) + dim fE + dim F = dim E + dim F | equality | none |
| 4.21(f) | N = 2, M = 5, x = 0.3, y = 0.45; N = 2, M = 4, x = 0, y = 2 | floors 0, 0 and 0.15 < 0.5; 0 ≡ 4 (mod 4) and 2 > 0.5 | holds; M > N² needed | none |
| 4.21(g) | N = 64; N = 2 | 2·4097⁵ ≈ 2.309·10¹⁸ ≤ 2⁶⁶ ≈ 7.379·10¹⁹; 6250 > 2048 | threshold needed | none |
| 4.21(h) | t = 1, ν = 1/2, ℓ = log 2 | 0.3466 ≤ 2·0.5·log(2/0.6931) = 1.0597 | holds | none |
| 4.21(e)(3) | K0 = 10⁹ | μν + K0·self·(10⁻⁸ − 10⁻⁶) ≤ 2·self − 990·self < 0 (self > 0) | agrees with the supplier's reading of clause (3) | none |
| 4.22(a), (b) | b = (U, U); b = (⊥, top) | gain = 0; a = unit | holds | none |
| 4.22(b) | φ > h | φ − h ≤ δh ≤ δφ; val(δφ) ≤ Ej_12^(2−k) | holds | none |
| 4.23(a) | I a point | unplug = 0; both sides copair(0, v) | holds | none |
| 4.23(c) | composition | 4.20(c) gives cost(rep, L) − cost(rep, U) ≤ cost(f, L) − cost(f, U) + Δ; 4.20(b) gives height(helm) − 0 ≤ cost(rep, L) − cost(rep, U) | holds | none |
| 4.23(d) | constants | floor + 50·target = (c.y − μ)ν + (K0/2)·self ≤ c.y·ν + K0·self = limit | holds | none |
| 4.23(e) | example of 2.14 | f⁻¹K₀ = k², descent k²/k·e₁ = ker f′; descent of ker f is 0 | holds; differs from the kernel rule | none |
| 4.24(e) | N = 100, x = 1, u = 1.01, α + γ = 0.5, y = 1.51, v = 1.58, ε = 0.01; no shift | 1.52 ≤ 1.58; x + 2/N > x − 1/N | holds; shift needed | none |
| 4.24(d) | A = 0, y = x; peer step | PricePage (1) is height(zone ker ev(s, x)) ≤ res(x·ν + K0·self); peer identity asks CheapB(A) | holds; one step unstated | C01 |
| 5.25(c) | b = (U, U) | fluency 0, spread_b = 0; b⁻ = (⊥, U), b⁺ = (U, top), amounts U-mass and unit − U-mass | holds | none |

## Verified sound

- **Library locators, fifteen sampled sections.** I opened the files named at 1.2, 2.7, 2.8, 2.10, 2.12, 2.13, 2.16, 3.17, 4.19, 4.20, 4.21, 4.22, 4.23, 4.24 and 5.25 (Slit, Frost, Invoice, Suffix, Tide, Shade, Emits, Total, Strata, BillBase, Segment, Mesh, Gain, Replace, Value, Upgrade, Roll, and Current for 3.18) at commit 25d68c0 and compared every declaration named with the README's statement: hypotheses, quantifiers and conclusions agree in all of them (for instance Mounts.cost with two wraps of one length and rolls; coast for every mode; pow_down for a Seat of z; helm_paid with the client, positivity, `1 ≼ₐ[Ej 12]`, payment and purchase; roll_soundScan leaving the flight hypothesis of the trials unused, as 5.25(c) says). None of the eighteen files contains `sorry`, an axiom, `admit` or `native_decide`.
- **Manuscript locators, all ten.** OAI26TSF Definition 16.12 and Theorem 16.13 (printed p. 443; OAI26TSF lines 22089 and 22096), Definition 18.2 and Proposition 18.3 (p. 477; lines 23806 and 23822), Definition 18.9 (p. 489; line 24496), Theorem 18.10 (p. 490; line 24504); OAI26BSD Definition 3.39 and Theorem 3.40 (p. 56; lines 2739 and 2746), the block elimination in its proof (p. 57; line 2797), Theorem 3.80 (p. 102; line 5046) with the restriction of a predicate in its proof (p. 103; line 5093), Definition 3.81 (p. 104; line 5155). Printed page numbers read from the running heads.
- **Suppliers that have a text.** Resolved at the heads of their open pull requests: RestrictionSpacesOfStations §§1.6, 5.17(b), 5.19(a)–(d); RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.8, 3.9, 3.11, 3.13(c), 5.20(b); RestrictionSpacesOfStationsPartIII §§1.1(a), 1.4(a), 1.5, 1.6, 2.8, 2.9, 2.10, 2.11, 2.12, 2.13. Resolved in the accepted designs earlier in the merge order: HyperfiniteLengthCategoriesPartIII §§2.8 and 4.17, HyperfiniteLengthCategoriesPartVI §4.14, VerticalFluxReduction §2.3. Each states what the README uses (Total clause (2) for live s only; the mesh law's clauses (5) and (6) in §2.13(f); the plain grading and its form for every weight; the wrap with Im_B(X) ≤ S; PricePage (1) and (2)).
- **The four parts without a text.** Against the filed texts of Parts II, IV, V and VI, I found each lettered rule the sampled routes cite: Part V §§1(c), 2(a)–(d), 3(a)–(d), 4(a)–(b), 5(a)–(b), 6(c)–(d), 7 with (a)–(b), 8(f), 9(b)–(e), 10(c)–(d); Part VI §§1(b)–(d), 2, 3, 10(d), 11 with (a) and (d), 12(b), 13(b), 16(b) and (d), 17(b); Part IV §§7(b), (d) and 8(b)–(c); Part II §12(a)–(b). Part VIII's filed text cites this part at §§21(e), 22(b), 24(d) and 25, as the consumers list says.
- **Library names at the pins.** `Nat.floor_le` (Mathlib/Algebra/Order/Floor/Semiring.lean), `Int.natCast_floor_eq_floor` and `Int.abs_sub_lt_one_of_floor_eq_floor` (Mathlib/Algebra/Order/Floor/Ring.lean), `Real.log_two_gt_d9` (Mathlib/Analysis/Complex/ExponentialBounds.lean), `Nat.mod_eq_of_lt` (Init/Data/Nat/Div/Basic.lean), `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ` (Mathlib/LinearAlgebra/Quotient/Basic.lean), `LinearMap.finrank_range_add_finrank_ker`, `Module.length_eq_add_of_exact`, `TauCeti.SubquotientPresentation` with `MapsTo` and `mapInduced`, `CategoryTheory.length_eq_add_of_shortExact`: all twelve exist.
- **Direction of supply.** The dependency check reports: "RestrictionToSynchronizedIntervalsPartVII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII"; "depcheck: 169 roadmaps, 958 edges, 0 problem(s)". No UPWARD and no CYCLE line. The section check reports 130 findings, all "no roadmap has that name" (counts in R01), and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; the citations of RestrictionSpacesOfStations and its Parts II and III resolve at their open heads.
- **Plan.** 25 targets in five layers, 42 tests, 7 `gaps` entries; every `gap:` prerequisite has its entry and every entry is used.
- **Duplication.** A search of the roadmaps on main and at the open heads for the rebased plates, rolling families and sector quotients finds only RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStationsPartII, which define the contracts and leave their proofs to this family (its scope, "the proofs that rebased plates satisfy the pages and the contracts … which later parts of RestrictionToSynchronizedIntervals treat"). Neither pinned library has the carriers.
- Overlap check: read RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartVI, InterpolationAtRetainedPlacesPartIV, RestrictionSpacesOfStations; shared objects are the contracts of rebasing (rolling families, soundness, the gain law, the mesh law, the upgrade, rebased sheets), whose definitions RestrictionSpacesOfStationsPartIII owns and whose proofs this roadmap owns; nothing has two owners.
- Downstream use: every rooted z has a sound rolling family passing the sound scan (5.25; taken from the plan's consumers, Part VIII §19), 7 clauses: rooted z → RestrictionSpacesOfStationsPartIII §2.12(b); rolling family → its §2.13(a); printing of each span → 1.5; Pages → 2.6–2.15; Total → 2.16 against its §2.11(b); g_b → 3.17(a); sound → its §2.13(b) through 3.17(b), 3.17(d) and 4.23(g); sound scan → the planned Layer 0 section for Part II §4.12 (R01) through 3.18(b)–(c).
- Downstream use: watered plates satisfy the gain law (4.22(b); Part VIII §12), 4 clauses: watered → RestrictionSpacesOfStationsPartIII §2.12(c); Quota G-small → its §2.9(a); gain of a span, client and filled cart → its §§2.9(b) and 2.12(d); the law → its §2.13(c).
- Downstream use: plain plates that are not roomy with the pages, G = SlackS_600000000, sharp = EjS_54 and unit 1 satisfy the upgrade (4.24(d); Part VIII §18), 5 clauses: the hypotheses → RestrictionSpacesOfStationsPartII §§1.1, 3.16; net → RestrictionSpacesOfStationsPartIII §2.9(d) with 4.21(c); MeshSale → its §2.11(d); PricePage → RestrictionSpacesOfStationsPartII §3.13(c); peers and mask identities → the planned Layer 0 section for Part IV §§3.7–3.8 (R01).
- Source independence: 25 passages compared with 3 sources (10 manuscript locators and the docstrings and signatures of 15 library files), none shared beyond formulas; largest share OAI26lib, 25 of 35 locators; contents compared with OAI26lib: the folder has no table of contents, the 25 sections correspond to its 30 files as the filed text fixes them, grouped by the mathematics (the system, the nine pages, cuts and ranks, prices, the family) in an order the *Needs:* lines force except between Layers 3 and 4: independent.
- Research link: the rolling family with its soundness, the mesh law, the gain law and the upgrade are hypotheses of the arrangement theorem that the collection's formal proofs on zeros of L-functions and ranks of elliptic curves over ℚ apply (OpenAI 2026: OAI26BSD Theorems 3.40 and 3.80, OAI26TSF Theorem 16.13); rests on the README's Summary and those locators.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline target is carried only by the OpenAI mathematics collection (openai/math at commit 25d68c0, Lean folder EllipticRank/Rebase and two unrefereed preprints of 2026, read here), which meets the tests of published mathematics, personal mathematics, and importance and fit; the field is mathematics (arithmetic geometry through nonstandard length categories).
- Filed text: 32 sections compared (six opening paragraphs, §§1–25, the manuscripts paragraph); departures: R03.

## Beyond the filed text

2.16(c), 4.20(f), 4.21(f)–(h), 4.24(e), every Check, the Conventions tables, and the citation of RestrictionSpacesOfStationsPartIII §1.6(a) for the flight of 2.10(b) in place of FlightPage (9) (the supplier's §1.6(a) states exactly the flight needed; no departure). All are true by the computations above.

## Not verifiable

- The library files of the sections outside the sample (Sight, Etch, Print, Sections, Calibration, Spout, Glass, FullRead, Datum; Tablet, Basin and Ember beyond their headers) were not compared declaration by declaration.
- Parts II, IV, V and VI have no README: their citations were checked against their filed texts only, and the section ids (§1.2, §2.9, …) are the ids those parts are expected to take.
- The routes marked T2 were checked for the consistency of their statements and their inputs, not re-derived step by step.
- No Lean file exists at the design stage and this lane does not elaborate; nothing was elaborated.
- Automatic checks set aside as false positives: none. The 33 unresolved citations of HyperfiniteLengthCategories, its Parts II, III and VI and VerticalFluxReduction are of accepted designs earlier in the merge order that are in no pull request yet; I read the cited sections in those designs.

## Source issues

- none

## For the human reviewers

- Sequencing: RestrictionToSynchronizedIntervalsPartII, PartIV, PartV and PartVI are filed targets with no design; 97 citations of this design depend on them. Whether this part waits for them or carries its own Layer 0 (R01) is a scheduling decision.
- Licence: the manifest records the three sources as the authors' repository openai/math at commit 25d68c0 under Apache-2.0, machine-written and unrefereed; the README's 25 sections correspond to the 30 Lean files of one folder, restated in its own words, with no declaration copied.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a8ed8e606486b0911d60465b0ad28521dfb4b9b3", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartVII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
