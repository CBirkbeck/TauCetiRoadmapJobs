<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47519#issuecomment-8116295118 -->
Red team round 2 pass a (claude) of ca03696

Verdict: accepted

**Source independence:** 12 passages of the comparison section compared with 2 manuscripts at their locators, and the docstrings and statements of 31 library files with the corresponding sections; none shared beyond formulas, forced terms ("natural pair of cuts") and the library's identifiers quoted as locators; largest share OAI26lib, 29 of 41 locator lines; contents compared with OAI26lib: a folder of Lean files with no table of contents, whose import order the needs lines force; layers are the roadmap's own: independent.

**Research link:** The headline targets are steps of two machine-written, unrefereed manuscripts of the OpenAI Math Release (OpenAI, 2026), on the conjecture of Birch and Swinnerton-Dyer over ℚ and on finiteness of Tate–Shafarevich groups, and of their Lean library; README Summary, OAI26TSF Theorem 16.13 and OAI26BSD Theorem 3.40. No refereed work states them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is a declaration of openai/math (Roll.lean, Total.lean, Current.lean, Gain.lean, Mesh.lean, Upgrade.lean, opened), which meets the tests of published mathematics, personal mathematics and importance and fit; the field is mathematics (length categories, number theory); the sources' author is OpenAI, not the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second round. Both findings of the first round are repaired at this head and neither repair introduced an error. The full pass, run again on every section with the supplier texts and 31 files of the formal library open, found nothing false, unsupported or unowned: accepted; one small correction and one format note, none blocking.

## Earlier findings, one by one

**Round 1, pass a, F01 (P2): the route of 0.26(c) used vx(x, x′, 1) under x ≲_G x′ alone. Repaired.** The route (line 116) now reads: "A pass asks ≲ at v(sharp), which x ≲_G x′ does not give when G < sharp, so the two orders are taken apart. If x ≤ x′, Pass(x, x′, 1) holds (RestrictionSpacesOfStationsPartII §1.2(c)) … If x′ < x, Pass(x′, x, 1) holds, vx(x′, x, 1) sends the view of a in V(x′) to its view in V(x), and ev(s, x)∘vx(x′, x, 1) = ev(s, x′) in the same way." I opened the three inputs: RestrictionSpacesOfStationsPartII §1.2(c) has "widths x ≲ y give Pass(x, y, 1)", and x ≤ x′ gives x ≲ x′ at every scale; RestrictionSpacesOfStationsPartIII §1.3(c) has "x ≲_G y gives v(x) ≤ v(y)" for widths under the section page, so the pin a of v(x) has a view in V(x′) in both cases; §1.3(a) gives the action of vx on views under a pass. On the instance that refuted the old route (G = SlackS_600000000, sharp = EjS_54, x′ = x − 1/quoteMesh) the second case applies and Pass(x′, x, 1) holds because x′ ≤ x. The needs line of 0.26 lists RestrictionSpacesOfStationsPartII §1.2.

**Round 1, pass b, F01 (P2): 2.12(a) took a Seat of z_b from a clause stated for rooted z. Repaired.** 0.27(g) (line 152) now opens "For any station parameters (the settings of plates, rooted or not), a live slot s, p in the menu and modes m and m′ valid for those parameters, liftBill(s, p, m, m′) is a Seat for them, at their scale d", and the route of 2.12(a) (line 594) says "It is a Seat of z_b by the first claim of 0.27(g) for the settings of z_b … and the climb to the sky is the last claim of 0.27(g) for z, as m and m′ are valid for z too". Checked against the suppliers: RestrictionSpacesOfStationsPartIII §1.6(d) gives fare(p, sepBill(s, p)) ≤ 2(s.t + 1/n)(diff(p) + log p) for every slot and internal prime of station parameters, which divided by log p is the bound of the new route; §1.6(e) gives the gap bill moderate at d for live s, p in the menu and valid modes; §1.2(d) gives diff(p) moderate at u; RestrictionSpacesOfStations §1.5(b) gives 1/2 ≤ log p; RestrictionSpacesOfStationsPartII §1.1(b)–(c) gives u < d and s.t moderate at d. The library agrees: in OAI26lib RB/Sky.lean, liftBill and seat_liftBill are stated for parameters alone (namespace Params), with the gap bill taken at (m′, m) as in the README's definition. The needs lines of 0.27 and 2.12 carry the new citations.

**The small corrections and format notes of round 1** are applied: the route of 2.7(d)(2) names "2.6(a) and clauses (b) and (c) above"; 2.16(a) introduces u as "the scale u of the settings, RestrictionSpacesOfStations §1.7(c)" and lists that section; 2.13 lists 2.6 and 2.7; 4.20(e) spells inr as ⟨0, id⟩; 4.19(f) cites HyperfiniteLengthCategoriesPartIII §3.14(b). The Dependencies paragraphs of Layers 2 and 4 agree with the changed needs lines, and the section check finds no cycle.

## C01 — The status line of 0.27 says the library states (c)–(h) for the air it chooses, and several of those clauses name no air

A reader who wants to know which clauses were generalised from the chosen air to every air is told "(c)–(h)" (line 170). By their statements, the first half of (c), the shadow push (d), the flight calculus (f), the Seat claim of (g) and the last two claims of (h) name no air: (d) is stated in OAI26lib RB/Shadow.lean for plates with the cold, section and tray pages, and the Seat of liftBill in RB/Sky.lean for parameters alone. The clauses that name fly₂, row₂ or the sky are the second half of (c), (e), the two sky claims of (g) and the first claim of (h). Naming those would say exactly what "the form for every air" adds.

## N01 — Four places use a supplier section that the section's needs do not show: the statements of 4.20(d)–(e) and 4.23(c) use Rooted, spans and restrict (RestrictionSpacesOfStationsPartIII §§2.10 and 2.12; the needs line of 4.20 has neither, that of 4.23 lacks §2.10), and the first Check of 1.2 and the Check of 2.10 at τ = 0 use RestrictionToSynchronizedIntervalsPartV §1.1(c), which the Dependencies of Layers 1 and 2 do not list for them. Each reaches the section through an earlier section, so no edge between roadmaps is missing.

## Headline theorems and `Suggested.lean`

The Summary's four headlines are the rebased trial (1.5, 2.6–2.16), ranks on three complementary intervals (3.18(c)), prices (4.21(e), 4.22(b), 4.23(g), 4.24(d)) and the rolling family (5.25). None is statable at the pins: the carriers (length categories at a scale, plates and pages, traces, synchronised cuts) are in neither pinned library, where only the abelian `TauCeti.SubquotientPresentation` and the module lemmas the README cites as comparisons exist. The module docstring names the four with what each lacks; the file declares nothing, so there is no declaration table, no elaborated signature to compare, no padding, no `sorry`, no `set_option`. The numeric clauses 2.16(c), 4.21(f)–(h) and 4.24(e) name none of the roadmap's objects and are rightly kept out.

## The adversarial pass (this round)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.26(c), repaired route | x = x′; x < x′; x′ = x − 1/quoteMesh with G = SlackS_600000000 below sharp = EjS_54 | Pass(x, x, 1) as ht 1 = 0; first case; second case with Pass(x′, x, 1) from x′ ≤ x, although x − x′ = 1/Slack_590000000 is not tiny at v(EjS_54) | route covers all three | none |
| 0.26(d), common lower slot | bands (1, 2), (1 + ε, 2), t = 1; bands (1, 1 + ε), (1 + 2ε, 1 + 3ε) | u = (1 + ε, 2), u.b = 2 ≤ 2·u.a, Δℓ = log(1 + ε) ≤ ε, Δν = ε/(1 + ε); second pair max a = 1 + 2ε > min b = 1 + ε with μ = log(1 + ε) tiny | holds; hypothesis 1 ≼ μ_s needed | none |
| 0.27(c), dimension count | T = restrict(U, x) × restrict(U, y) | codimension of the reduced kernel zone 2B·mass(U)·res μ_s = dim knot₂(U, s, p) ≤ dim row₂(T₂) | inclusion is an equality | none |
| 0.27(g), Seat for any parameters | z_b (d = basic); n = 10, s.t = 1/4, p = 2 in ℚ(i); a slot with s.t not moderate | load(sepBill) ≤ 2(s.t + 1/n)(diff(p)/log p + 1) ≤ 2(slotCap + 1)(2·rd + 1), moderate at basic; 6/10 = 0.6 ≤ 2·0.35·2 = 1.4; load ≥ 2·s.t not moderate | true; liveness needed | none |
| 0.27(g), climb | g = gapBill(s, p, m′, m) | A flies m → m′, powMat(p, g) flies m′ → twist(m′, g), Sub(twist(m′, g), m) by RestrictionSpacesOfStationsPartIII §1.6(f) at (m′, m): composite flies m → m | as in the library's climb | none |
| 0.28(a) | X = Y = (k[t]/t²)², U first factor, V second, f the second projection; f the swap | Im_1(Y) = tY is not in range f = V, so no c < 2 meets the hypothesis; for the swap f(U) = V = V ⊓ range f | consistent | none |
| 0.28(c), masses | x = (s.t + t.t)·log p under Pairing | x·share(p, s.a, s.b) = (s.t + t.t)·ℓ_s = μ_s + μ_t as ℓ_s = ℓ_t; source and target of mass unit·(res μ_s + res μ_t) | hypotheses of (a) met | none |
| 1.4 and 2.9(d) | m = unwind(q, j, canon), p = q; j = 0 | (3B/2)aμ + [0 + a·res(fare(q, j)ν)] − a·res(fare(q, j)ν) = (3B/2)aμ = (2B − B/2)aμ; cost′(canon) = 0 | consistent with the first claim of (d) | none |
| 2.8(a) and its Check | X = ℤ/p⁴, S = pX, T = X, B = 2 | dim Z − dim range g = 2 − 1 = 1 = 4 − 3; a² ≡ p mod p⁴ would give p² ∣ p | formula holds at integer times | none |
| 2.8(c), wraps for every mode | a mode not valid for z | TrayPage (3)–(5) hold for every mode (RestrictionSpacesOfStationsPartII §3.12, sentence after clause (14)); the library's wraps takes every q and m | claim supported | none |
| 2.9(b)–(c) | e ≥ 0; e ≤ 0 | (b) second identity at −e gives cost′(twist(m, e)) = cost′(m) + a·res(fare(p, −e)ν) = cost′(m) − a·res(fare(p, e)ν) | (c) follows | none |
| 2.10(d) | τ < B; τ ≥ B | Im_τ(Y′) = down(Im_τ(Y)) ≤ down(range powY) = range powY′; both sides 0 | holds | none |
| 2.16(b) against Total | s not live; s live, p off the menu; s live, p in the menu, m not valid | Total (2) asks pour′(s, p, 0, m) onto only for live s; off the menu Y′ is the empty quotient; in the menu the wrap of 2.8(c), onto for every m | all four clauses covered | none |
| 2.16(c) | a = μ = B = 1, T = 0; B = 2μ, T = 0 and T = 2B·a·μ | 3/2 > 1 with 2μ > B; 3aμ² and aμ² ≤ 4aμ² | holds; hypothesis needed | none |
| 3.17(a) against the definition of a grid action | widths x, y of z_b with x + κ/n ≲ y | the scope rule is asked at widths only; strut(M)((U ⊓ v(x)) ⊔ L) ≤ (U ⊓ v(y)) ⊔ L | as in the library's grid | none |
| 3.17(c) | T = L; T = U | (L ⊓ v(x)) ⊔ L = L = den′, mass′ = 0; (U ⊓ v(x)) ⊔ L = v′(x), mass′ = a | holds | none |
| 3.18(c) | ⊥ ≤ L ≤ U ≤ top, any s and p | amounts mass L + (mass U − mass L) + (unit − mass U) = unit; spreads telescope to D(knot(top), ker f) − D(knot(⊥), ker f) ≤ rank f | holds without liveness | none |
| 4.20(b), (c) | f = g, i = id; E = ⊤ | i(E) ⊔ g⁻¹P = g⁻¹Q both ways; the two instances of (b) add to (c) with the correction term 0 at f = g | holds | none |
| 4.20(f) | w = dim; w = dim² | equality by rank–nullity; dim² is no weight (it fails the product axiom) and fails the conclusion on two lines of a plane (4 > 2), as RestrictionSpacesOfStations §5.19(d) records | every weight, as cited | none |
| 4.21(e)(3) | K0 = 10⁹ | cashBound − floor − target/10⁴ = μν + K0·self·(10⁻⁸ − 10⁻⁶) ≤ (2 − 990)·self | agrees with the supplier's Check | none |
| 4.21(f), (g) | N = 2, M = 5, x = 0.3, y = 0.45; N = 2, M = 4, x = 0, y = 2; N = 64; N = 2 | floors 0, 0 and 0.15 < 1/2; 0 ≡ 4 mod 4 with 2 > 1/2; 2·4097⁵ ≈ 2.31·10¹⁸ ≤ 2⁶⁶; 6250 > 2048 | holds; M > N² and N ≥ 64 needed | none |
| 4.22(b) | φ ≤ h; φ > h | gain ≥ 0; gain ≥ −δφ with val(δφ) ≤ Ej_12^(2−k) for every standard k | holds | none |
| 4.23(c), (d) | P′ = restrict(⊥, μ) = ⊥ | height(helm) ≤ costCart(replace, L) − costCart(replace, U) ≤ gain + φ + Δ; floor + 50·target = (c.y − μ)ν + (K0/2)·self ≤ limit | holds | none |
| 4.23(g) | a client c of z read with the settings of z_b | the client conditions use floorWide, ledge, slotCap and quoteMesh, which do not depend on roomy or sharp; c.y wide for z_b gives CheapB for z_b | holds | none |
| 4.24(c), (d) | μ_s tiny; A = 0, y = x | dim X(s) = 0, MM = v(x) × v(y) of height 0; (s, x, y + 8/quoteMesh) is a client as x, y are moderate at basic and 1 ≺_v(basic) ledge | holds | none |
| 4.24(e) | N = 100, x = 1, u = 1.01, α + γ = 0.5, y = 1.51, v = 1.58, ε = 0.01; without the shift | 1.52 ≤ 1.58; x + 2/N > x − 1/N | holds; shift needed | none |
| 5.25(c) against the library's sound scan | quantifiers | b; then c, d; then s live for z and for the sheets of b, p in the menu, I, t, A, flights for z and for every trial | as in 0.29(b) | none |

## Supplier citations

Every cited section exists where it is cited: 274 citations of 11 roadmaps on the needs lines and in the Dependencies, none with a missing heading. RestrictionToSynchronizedIntervalsPartIII and RestrictionToSynchronizedIntervalsPartV, read as designs in round 1, were read this round at the heads of their open pull requests; their section ids and the clause labels this roadmap uses (§1.1(c), §1.2(a)–(d), §1.3(a)–(d) with the sector projection, §1.4(a)–(b), §1.5(a)–(b), §2.6(a), (c), (d), §2.7 with its Preliminaries and Definition, §2.8(f), §2.9(a)–(e), §2.10(a)–(d); §1.2(d) of Part III) are there with the statements used. The five roadmaps that are accepted designs on the board were checked by heading this round; their statements were compared in round 1.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.26 | HyperfiniteLengthCategories §2.5 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 0.26 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 0.26 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 0.26 | RestrictionSpacesOfStations §§1.6, 5.19 | yes (open pull request head) | yes for those read | statement read this round for §5.19; heading confirmed for §1.6 |
| 0.26 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 3.8, 3.9, 3.13, 3.16 | yes (open pull request head) | yes for those read | statement read this round for §1.1, 1.2; heading confirmed for §3.8, 3.9, 3.13, 3.16 |
| 0.26 | RestrictionSpacesOfStationsPartIII §§1.3, 1.4, 1.5 | yes (open pull request head) | yes | statement read this round |
| 0.27 | HyperfiniteLengthCategoriesPartII §4.13 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 0.27 | HyperfiniteLengthCategoriesPartIII §§2.7, 3.9, 3.12, 3.13 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 0.27 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes (open pull request head) | yes | statement read this round |
| 0.27 | RestrictionSpacesOfStations §§1.4, 1.5, 5.17, 5.18 | yes (open pull request head) | yes for those read | statement read this round for §1.5, 5.17, 5.18; heading confirmed for §1.4 |
| 0.27 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 3.8, 3.9, 3.10, 3.11, 3.12, 5.19, 5.20 | yes (open pull request head) | yes for those read | statement read this round for §1.1, 1.2, 1.6, 3.12; heading confirmed for §3.8, 3.9, 3.10, 3.11, 5.19, 5.20 |
| 0.27 | RestrictionSpacesOfStationsPartIII §§1.2, 1.3, 1.4, 1.6, 2.10, 2.12 | yes (open pull request head) | yes | statement read this round |
| 0.27 | RestrictionToSynchronizedIntervalsPartIII §1.2 | yes (open pull request head) | yes | statement read this round |
| 0.27 | RestrictionToSynchronizedIntervalsPartV §§2.7, 2.9 | yes (open pull request head) | yes | statement read this round |
| 0.28 | HyperfiniteLengthCategories §4.11 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 0.28 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.10, 3.12, 3.14 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 0.28 | RestrictionSpacesOfStations §§2.8, 2.9, 2.10, 3.11 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 0.28 | RestrictionSpacesOfStationsPartII §§1.1, 1.6, 3.11, 3.12, 3.14, 3.15, 5.20 | yes (open pull request head) | yes for those read | statement read this round for §1.1, 1.6, 3.12; heading confirmed for §3.11, 3.14, 3.15, 5.20 |
| 0.28 | RestrictionSpacesOfStationsPartIII §§1.6, 2.10, 2.12 | yes (open pull request head) | yes | statement read this round |
| 0.28 | RestrictionToSynchronizedIntervalsPartV §§2.6, 2.8, 2.9, 2.10 | yes (open pull request head) | yes | statement read this round |
| 0.29 | HyperfiniteLengthCategories §§4.9, 4.11 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 0.29 | HyperfiniteLengthCategoriesPartII §2.7 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 0.29 | HyperfiniteLengthCategoriesPartIII §§3.12, 4.15 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 0.29 | RestrictionSpacesOfStationsPartII §§1.2, 1.6, 2.7 | yes (open pull request head) | yes for those read | statement read this round for §1.2, 1.6; heading confirmed for §2.7 |
| 0.29 | RestrictionSpacesOfStationsPartIII §§2.12, 2.13 | yes (open pull request head) | yes | statement read this round |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.4, 2.7, 3.11 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open pull request head) | yes | statement read this round |
| 1.2 | RestrictionSpacesOfStations §5.19 | yes (open pull request head) | yes | statement read this round |
| 1.2 | RestrictionSpacesOfStationsPartII §§1.4, 3.8, 5.20 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 1.2 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open pull request head) | yes | statement read this round |
| 1.2 | RestrictionToSynchronizedIntervalsPartV §§1.3, 1.4, 2.6, 2.7 | yes (open pull request head) | yes | statement read this round |
| 1.3 | RestrictionSpacesOfStationsPartII §§1.2, 2.7, 3.10, 3.15 | yes (open pull request head) | yes for those read | statement read this round for §1.2; heading confirmed for §2.7, 3.10, 3.15 |
| 1.3 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open pull request head) | yes | statement read this round |
| 1.3 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (open pull request head) | yes | statement read this round |
| 1.4 | RestrictionSpacesOfStationsPartII §§3.12, 5.20 | yes (open pull request head) | yes for those read | statement read this round for §3.12; heading confirmed for §5.20 |
| 1.4 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open pull request head) | yes | statement read this round |
| 1.4 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 2.6, 2.9 | yes (open pull request head) | yes | statement read this round |
| 1.5 | RestrictionSpacesOfStationsPartII §§1.1, 2.7, 3.12 | yes (open pull request head) | yes for those read | statement read this round for §1.1, 3.12; heading confirmed for §2.7 |
| 1.5 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open pull request head) | yes | statement read this round |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §§1.2, 2.6, 2.7, 2.8, 2.9, 2.10 | yes (open pull request head) | yes | statement read this round |
| 2.6 | RestrictionSpacesOfStations §§5.17, 5.19 | yes (open pull request head) | yes | statement read this round |
| 2.6 | RestrictionSpacesOfStationsPartII §§1.1, 3.8 | yes (open pull request head) | yes for those read | statement read this round for §1.1; heading confirmed for §3.8 |
| 2.6 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open pull request head) | yes | statement read this round |
| 2.7 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 2.7 | HyperfiniteLengthCategoriesPartIII §§3.13, 4.17 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 2.7 | RestrictionSpacesOfStations §3.11 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 2.7 | RestrictionSpacesOfStationsPartII §3.9 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 2.7 | RestrictionSpacesOfStationsPartIII §§1.5, 2.10 | yes (open pull request head) | yes | statement read this round |
| 2.7 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 1.5, 2.10 | yes (open pull request head) | yes | statement read this round |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 2.8 | RestrictionSpacesOfStations §§2.8, 2.9 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 2.8 | RestrictionSpacesOfStationsPartII §§3.10, 3.11, 3.12, 5.20 | yes (open pull request head) | yes for those read | statement read this round for §3.12; heading confirmed for §3.10, 3.11, 5.20 |
| 2.8 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open pull request head) | yes | statement read this round |
| 2.8 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.9 | yes (open pull request head) | yes | statement read this round |
| 2.9 | RestrictionSpacesOfStations §2.9 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 2.9 | RestrictionSpacesOfStationsPartII §§1.2, 1.6, 3.12 | yes (open pull request head) | yes | statement read this round |
| 2.9 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.4 | yes (open pull request head) | yes | statement read this round |
| 2.10 | RestrictionSpacesOfStations §2.9 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 2.10 | RestrictionSpacesOfStationsPartII §3.11 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 2.10 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open pull request head) | yes | statement read this round |
| 2.10 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.9, 2.10 | yes (open pull request head) | yes | statement read this round |
| 2.11 | RestrictionSpacesOfStationsPartII §3.12 | yes (open pull request head) | yes | statement read this round |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 1.4, 1.5, 2.9 | yes (open pull request head) | yes | statement read this round |
| 2.12 | RestrictionSpacesOfStations §2.10 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 2.12 | RestrictionSpacesOfStationsPartII §§3.11, 3.12, 5.19, 5.20 | yes (open pull request head) | yes for those read | statement read this round for §3.12; heading confirmed for §3.11, 5.19, 5.20 |
| 2.12 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open pull request head) | yes | statement read this round |
| 2.12 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.6, 2.9 | yes (open pull request head) | yes | statement read this round |
| 2.13 | RestrictionSpacesOfStationsPartII §§3.12, 3.13 | yes (open pull request head) | yes for those read | statement read this round for §3.12; heading confirmed for §3.13 |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 1.5 | yes (open pull request head) | yes | statement read this round |
| 2.14 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 3.15 | yes (open pull request head) | yes for those read | statement read this round for §1.1, 1.2, 1.6; heading confirmed for §3.15 |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (open pull request head) | yes | statement read this round |
| 2.15 | RestrictionSpacesOfStationsPartII §§3.11, 3.14 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.6, 2.7, 2.9 | yes (open pull request head) | yes | statement read this round |
| 2.16 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 2.16 | RestrictionSpacesOfStations §1.7 | yes (open pull request head) | yes | statement read this round |
| 2.16 | RestrictionSpacesOfStationsPartII §1.1 | yes (open pull request head) | yes | statement read this round |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.11 | yes (open pull request head) | yes | statement read this round |
| 2.16 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (open pull request head) | yes | statement read this round |
| 3.17 | RestrictionSpacesOfStations §5.19 | yes (open pull request head) | yes | statement read this round |
| 3.17 | RestrictionSpacesOfStationsPartII §5.19 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 3.17 | RestrictionSpacesOfStationsPartIII §§2.7, 2.10, 2.11, 2.12 | yes (open pull request head) | yes | statement read this round |
| 3.18 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.12 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 3.18 | RestrictionSpacesOfStationsPartII §3.8 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 3.18 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open pull request head) | yes | statement read this round |
| 3.18 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2 | yes (open pull request head) | yes | statement read this round |
| 4.19 | RestrictionSpacesOfStations §§5.17, 5.19 | yes (open pull request head) | yes | statement read this round |
| 4.19 | RestrictionSpacesOfStationsPartII §§1.2, 1.4, 3.8, 3.9, 5.19 | yes (open pull request head) | yes for those read | statement read this round for §1.2; heading confirmed for §1.4, 3.8, 3.9, 5.19 |
| 4.19 | RestrictionSpacesOfStationsPartIII §§1.1, 1.4, 2.10, 2.12 | yes (open pull request head) | yes for those read | statement read this round for §1.4, 2.10, 2.12; heading confirmed for §1.1 |
| 4.20 | HyperfiniteLengthCategoriesPartIII §§3.10, 3.12, 4.17 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 4.20 | RestrictionSpacesOfStations §§5.17, 5.19 | yes (open pull request head) | yes | statement read this round |
| 4.20 | RestrictionSpacesOfStationsPartIII §§1.5, 2.8, 2.9 | yes (open pull request head) | yes for those read | statement read this round for §1.5, 2.9; heading confirmed for §2.8 |
| 4.20 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (open pull request head) | yes | statement read this round |
| 4.20 | VerticalFluxReduction §2.3 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 4.21 | HyperfiniteLengthCategories §2.5 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 4.21 | HyperfiniteLengthCategoriesPartII §5.14 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 4.21 | RestrictionSpacesOfStations §§1.6, 1.7 | yes (open pull request head) | yes for those read | statement read this round for §1.7; heading confirmed for §1.6 |
| 4.21 | RestrictionSpacesOfStationsPartII §1.1 | yes (open pull request head) | yes | statement read this round |
| 4.21 | RestrictionSpacesOfStationsPartIII §§2.9, 2.12, 2.13 | yes (open pull request head) | yes | statement read this round |
| 4.22 | HyperfiniteLengthCategoriesPartII §§1.1, 2.6, 5.14 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 4.22 | RestrictionSpacesOfStationsPartII §3.8 | yes (open pull request head) | not compared this round | heading confirmed; statement as compared in round 1 |
| 4.22 | RestrictionSpacesOfStationsPartIII §§2.9, 2.10, 2.12, 2.13 | yes (open pull request head) | yes | statement read this round |
| 4.23 | HyperfiniteLengthCategoriesPartII §§1.1, 5.14 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 4.23 | HyperfiniteLengthCategoriesPartIII §§4.15, 4.16 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 4.23 | RestrictionSpacesOfStations §5.19 | yes (open pull request head) | yes | statement read this round |
| 4.23 | RestrictionSpacesOfStationsPartIII §§1.4, 2.9, 2.11, 2.12, 2.13 | yes (open pull request head) | yes | statement read this round |
| 4.23 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2, 1.3 | yes (open pull request head) | yes | statement read this round |
| 4.23 | VerticalFluxReduction §2.3 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 4.24 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14 | yes (accepted design on the board) | not compared this round | heading confirmed; statement as compared in round 1 |
| 4.24 | RestrictionSpacesOfStationsPartII §§1.1, 3.8, 3.13 | yes (open pull request head) | yes for those read | statement read this round for §1.1; heading confirmed for §3.8, 3.13 |
| 4.24 | RestrictionSpacesOfStationsPartIII §§1.5, 2.9, 2.11, 2.13 | yes (open pull request head) | yes | statement read this round |
| 5.25 | RestrictionSpacesOfStationsPartIII §§2.12, 2.13 | yes (open pull request head) | yes | statement read this round |

## Dependency and section checks

```
depcheck: 174 roadmaps, 1020 edges, 0 problem(s)
```

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 9a87dd4de362 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. Parts II, IV and VI of the family are not in the merge order, so 0.26–0.29 stand as sections of this roadmap, each saying where it belongs; `additions.json` has one record for each with this roadmap as supplier and the ids and layer heading of the README.

## Verified sound

- Declarations read: 0 (the Lean file declares none; its docstring read whole). Targets read: 29 sections, every line of the README (statements, routes, Checks, Examples, Dependencies, Conventions, the comparison section, scope and contracts).
- Checks: all 52 read against the statements of their sections; those with numbers recomputed (the table above). None is false, vacuous or a restatement.
- Locators verified: 12 manuscript locators (OAI26TSF Definition 16.12 and Theorem 16.13 on printed p. 443, OAI26TSF lines 22089 and 22096; Definition 18.2 and Proposition 18.3 on p. 477, lines 23806 and 23822; Definition 18.9 on p. 489, line 24496; Theorem 18.10 on p. 490, line 24504; OAI26BSD Definition 3.39 and Theorem 3.40 on p. 56, lines 2739 and 2746; the block elimination on p. 57, line 2797; Theorem 3.80 on p. 102, line 5046, with the restriction to an interval on p. 103, line 5093; Definition 3.81 on p. 104, line 5155).
- Formal library: 31 files opened this round at commit 25d68c0, most of them not opened by this pass in round 1 (Total, Invoice, Basin, Sky, Roll, Current, Down/SoundScan and Down/Fluency whole; the statements of Calibration, Suffix, Glass, FullRead, Tide, Strata, Value, Segment, BillBase, Replace, Spout, Shade, Emits, Frost, Sections, Shadow, Spread, Ratio, CropGap, Joint, Glaze, Layer and HX/BarSaturation). Hypotheses and conclusions agree with 0.27(d), (g), (h), 0.28(a)–(f), 1.4, 2.6–2.16, 3.17, 3.18, 4.19, 4.20, 4.23 and 5.25; where the README is narrower (the climb of 0.27(g) under valid modes) or wider (0.27 for every air) it says so or loses nothing.
- Library declarations at the pins: `Nat.floor_le`, `Int.natCast_floor_eq_floor`, `Int.abs_sub_lt_one_of_floor_eq_floor`, `Real.log_two_gt_d9`, `Real.log_le_sub_one_of_pos`, `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ`, `LinearMap.finrank_range_add_finrank_ker`, `Module.length_eq_add_of_exact`, `TauCeti.SubquotientPresentation` with `MapsTo` and `mapInduced`, and `CategoryTheory.length_eq_add_of_shortExact` are in the files the README names.
- Sibling citations checked: 274, 0 missing; statements read this round for 32 supplier sections (the table).
- Ownership: searched the roadmaps on main and the open pull requests, by object, for liftBill, the sound scan, fluency, the wind gap and the rebased plates; only RestrictionSpacesOfStationsPartII and PartIII mention the rebased plates, as the contracts this roadmap proves. No second owner.
- Policy: no pull-request number, `lemma`, `set_option`, machine path, extraction line, HTML comment, hidden character, gap token or "must provide" line in the README or the Lean file; every section has one needs line, one status line and one locator line; every cross-roadmap citation carries the roadmap's full name and a section sign. The pull request changes only the package folder.
- The finding an earlier repair marked not actionable (suppliers that are accepted designs on the board) is not raised again; five suppliers remain in that state and two have since become open pull requests.
- Fidelity to the filed text of board issue 42333: §§1–25, the opening paragraphs and the paragraph on the manuscripts compared again with the README. Each statement is carried with its hypotheses, constants and status; §18(c) and §21(a) are carried as the citations recorded as `corrected: F04` in the package's second repair, and the first manuscript comparison as `corrected: F03`; §§12–13 are stated for every air with the air page, the filed air among them; the round-1 repairs changed routes and needs lines only.

Filed text: 25 sections compared (with the opening paragraphs and the paragraph on the manuscripts); departures: none

Source independence: 12 passages of the comparison section compared with 2 manuscripts at their locators, and the docstrings and statements of 31 library files with the corresponding sections; none shared beyond formulas, forced terms ("natural pair of cuts") and the library's identifiers quoted as locators; largest share OAI26lib, 29 of 41 locator lines; contents compared with OAI26lib: a folder of Lean files with no table of contents, whose import order the needs lines force; layers are the roadmap's own: independent.

Research link: The headline targets are steps of two machine-written, unrefereed manuscripts of the OpenAI Math Release (OpenAI, 2026), on the conjecture of Birch and Swinnerton-Dyer over ℚ and on finiteness of Tate–Shafarevich groups, and of their Lean library; README Summary, OAI26TSF Theorem 16.13 and OAI26BSD Theorem 3.40. No refereed work states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is a declaration of openai/math (Roll.lean, Total.lean, Current.lean, Gain.lean, Mesh.lean, Upgrade.lean, opened), which meets the tests of published mathematics, personal mathematics and importance and fit; the field is mathematics (length categories, number theory); the sources' author is OpenAI, not the pull request's author.

## Not verifiable

- The statements of the five suppliers that are accepted designs on the board (HyperfiniteLengthCategories and its Parts II, III and VI, VerticalFluxReduction) were not read again this round; headings confirmed. Their ids can still change when they are packaged.
- The T2 routes name the steps of the library's proofs; I compared statements and hypotheses, and for 0.27(e) and the cleared action of 0.27(g) (RB/Global.lean, Worlds.lean, Approx.lean) I did not follow the proofs step by step. Nothing was built.
- The library files Etch, Print, Ember, Datum, Mesh, Gain, Upgrade, MM, Peer, Toll, Wind, Global, Worlds, Approx, Tablet, Slit, Sight and Rectangle/Fly were not opened by this pass this round; round 1 opened or searched nine of them.
- The file of the Lean core library named for `Nat.mod_eq_of_lt` was not opened.

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- Scope: no refereed source states any headline target; the scope rests on the maintainers' decision 1 alone (the `Scope:` line).
- Licence: the three sources are texts of the repository openai/math at commit 25d68c0, Apache-2.0, machine-written and unrefereed (`sources.toml`); the README restates 49 of its Lean files in its own words and names their declarations in its locator lines.
- Suppliers: five of the eleven supplier roadmaps exist only as accepted designs on the board; Parts II, IV and VI of the family, whose statements Layer 0 carries, are filed targets with no design.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ca03696041fa294abf97b0d2920bff576d1a79a4", "job": "RT-RestrictionToSynchronizedIntervalsPartVII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
