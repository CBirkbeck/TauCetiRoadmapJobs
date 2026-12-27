<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47519#issuecomment-8114571709 -->
Red team round 1 pass a (claude) of c32419f

Verdict: needs_changes

**Source independence:** 17 passages compared with 3 sources (the six manuscript comparisons at their 10 locators, and the docstrings and statements of 11 library files), none shared beyond formulas and the library's identifiers quoted as locators; largest share OAI26lib, 29 of 39 locators; contents compared with OAI26lib: the folder has no table of contents, sections 1.1–5.25 correspond to its files in the order the filed text fixes, grouped into layers that are the roadmap's own: independent.

**Research link:** The headline targets are steps of two machine-written, unrefereed manuscripts of the OpenAI Math Release (OpenAI, 2026), on the conjecture of Birch and Swinnerton-Dyer over ℚ and on finiteness of Tate–Shafarevich groups, and of their Lean library; README Summary, OAI26TSF Theorem 16.13 and OAI26BSD Theorem 3.40. No refereed work states them.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is a declaration of openai/math (Roll.lean, Total.lean, Current.lean, Gain.lean, Mesh.lean, Upgrade.lean, opened), which meets the tests of published mathematics, personal mathematics and importance and fit; the field is mathematics (length categories, number theory); the sources' author is OpenAI, not the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 0.26(c) moves a view from V(x) to V(x′) along vx(x, x′, 1) under the hypothesis x ≲_G x′ alone, which does not give Pass(x, x′, 1) when G lies below sharp, the case in which 4.24(d) uses the clause

   An implementer who follows the route of 0.26(c) (README line 116) is stuck at the instance that 4.24(d) needs. The route says that for widths x ≲_G x′ the map vx(x, x′, 1) acts on views as track(1) and that ev(s, x′)∘vx(x, x′, 1) = ev(s, x) by ColdPage (7). Both cited facts are stated under Pass(x, x′, 1): RestrictionSpacesOfStationsPartIII §1.3(a) ("Pass(x, y, A) gives that track(A) descends … and that vx(x, y, A) is its map") and ColdPage (7) ("Live s and Pass(x, y, A)", RestrictionSpacesOfStationsPartII §3.9). Pass(x, y, A) means that x and y are widths, A is OK and x + ht(A) ≲ y (RestrictionSpacesOfStationsPartII §1.2), with ≲ at v(sharp). 0.26 is stated for all plates, and 4.24(d) applies 0.26(c) at G = SlackS_600000000 and sharp = EjS_54 to x and c′.x, which differ by up to 1/quoteMesh = 1/Slack_590000000: tiny at v(G), not tiny at v(EjS_54), since Slack_i ≤ Ej_0 ≤ Ej_54 (the README's own route of 4.24(b)). So for c′.x = x − 1/quoteMesh one has x ≲_G c′.x while Pass(x, c′.x, 1) fails, and nothing the route cites says anything about vx(x, c′.x, 1). The statement of 0.26(c) is true: the library proves it (OAI26lib RB/MM.lean, MM_width_le, with the hypotheses at the scale G), and its auxiliary step ev_view first reduces to x ≤ y by symmetry and only then uses the pass (OAI26lib RB/MM.lean lines 64–73). RestrictionSpacesOfStationsPartIII §1.3(c) gives v(x) ≤ v(x′) from x ≲_G x′ with the same case split. The smallest repair is that case split in the route: "a pin a of v(x) lies in v(x′) (RestrictionSpacesOfStationsPartIII §1.3(c)); if x ≤ x′, Pass(x, x′, 1) holds and ev(s, x′)∘vx(x, x′, 1) = ev(s, x); if x′ < x, Pass(x′, x, 1) holds and ev(s, x)∘vx(x′, x, 1) = ev(s, x′); in both cases ev(s, x) and ev(s, x′) agree on the two views of a". Tested on the refuting instance: x′ = x − 1/quoteMesh < x falls in the second case, where Pass(x′, x, 1) holds because x′ ≤ x.

**Summary.** One finding (P2), in a proof route of Layer 0; one small correction and one format note. Every stated result I recomputed holds, `Suggested.lean` correctly declares nothing, every cited supplier section exists, and the filed text is carried without departure.

## C01 — The route of 2.7(d), clause (2), names the hypotheses of the cold balance as "2.6(a), (b) and (c)", and 2.6 has no clause (c)

A reader takes the three as clauses of 2.6 and finds only (a) and (b) there (README line 453). The four hypotheses of RestrictionToSynchronizedIntervalsPartV §1.5(b) are the dimension of V′(x), which is 2.6(a), the two identities for ev′, which are 2.7(c), and the surjectivity at total width, which is 2.7(b). Writing "2.6(a), and (b) and (c) of this section" removes the doubt.

## N01 — The route of 2.16(a) uses "1 ≺_v(u) floorWide" (README line 696); u is the supplier's lowest scale (RestrictionSpacesOfStationsPartII §1.1) and the README introduces it nowhere. A parenthesis "u the scale of RestrictionSpacesOfStationsPartII §1.1" would do.

## Headline theorems and `Suggested.lean`

The README's Summary names four headlines: the rebased trial (1.5, 2.6–2.16), ranks on three complementary intervals (3.18(c)), prices (4.21(e), 4.22(b), 4.23(g), 4.24(d)) and the rolling family (5.25). None is statable at the pins: I searched the pinned Mathlib and Tau Ceti for length categories at a scale, plates, traces and synchronised cuts and found only the abelian `TauCeti.SubquotientPresentation` and the module lemmas the README cites as comparisons. The module docstring names all four with the carriers each lacks; the file declares nothing, so there is no declaration table, no padding and no signature to compare. The numeric clauses 2.16(c), 4.21(f)–(h) and 4.24(e) name none of the roadmap's objects and are rightly not stated in Lean.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.26(b) and its Check | A = 0 | equation reads ev(s, y)(view a₂) = 0; a₁ free in v(x); height = 0 + height(zone ker ev(s, y)) | agrees with (a) | none |
| 0.26(c) route | G = SlackS_600000000, sharp = EjS_54, x′ = x − 1/quoteMesh | x ≲_G x′ holds; x + 0 ≲ x′ at v(EjS_54) fails | route step unsupported | R01 |
| 0.26(d) Checks | bands (1, 2), (1 + ε, 2), t = 1; bands (1, 1 + ε), (1 + 2ε, 1 + 3ε) | Δℓ = log(1 + ε) ≤ ε; Δν = ε/(1 + ε) ≤ ε; second pair: max a = 1 + 2ε > min b = 1 + ε, μ = log(1 + ε) tiny | holds; negative control fails only Peer | none |
| 0.26(e) route | resX(s, u) for u ≤ s, μ_s ≈_G μ_u | onto between objects of dimension unit·res μ_s = unit·res μ_u, so bijective; the equation of MM is carried both ways | holds | none |
| 0.27(a) Check | X = Y = Z = ℤ/3, f = x = y = id | toll(u, v) = v − u, kernel the diagonal; v + u has kernel {(u, −u)}, and (1, 1) ↦ 2 ≠ 0 | sign pinned | none |
| 0.27(c) route | dimension count | codimension of red₂(zone(T ⊓ ker row)) in zone T₂: 2B·mass(U)·res μ_s; dim row₂(T₂) ≥ dim knot₂ = the same | inclusion is equality | none |
| 0.27(f) and its Check | e = 0; sign + | dim range = unit·B·res μ_s = dim Y; with + it exceeds dim Y | sign pinned | none |
| 0.27 for every air | OAI26lib RB/Toll.lean, Wind.lean, Global.lean, Worlds.lean, Sky.lean, Tide.lean | the library's air is a chosen witness of Rooted (2) and every use goes through the statement that it satisfies AirPage | the form for every air holds by the same proofs | none |
| 0.28(a) Check | (ℤ/4)², f the second projection, c = β = 2 and c = 1 | f(U) = 0, Im_2(Y) = 0 ≤ range f, V ⊓ range f = V ≠ 0; at c = 1, Im_1(Y) = (2ℤ/4)² is not in range f | fails only at c = β; a² ≡ 2 mod 4 has no solution (squares 0, 1) | none |
| 0.28(e) Check | e = 0; U = top | both sides 0; dim Y − rank powY = unit·res(fare·ν), which is 0.27(f) | consistent | none |
| 0.29 Check | I two points; I empty | (x, x): rank 1 against sum 2; projections of k²: rank 2; empty: 0 ≤ 0 | joint rank | none |
| 0.29(b) | OAI26lib Down/SoundScan.lean | quantifiers b, then c and d, then s live for z and for the sheets of b, p in the menu, I, t, A, flights for z and for every trial | as in the README | none |
| 1.2(a) | L ≤ U | L ⊓ v(x) = (U ⊓ v(x)) ⊓ L; v′(x) = (U ⊓ v(x)) ⊔ L for slim x | anchor conditions | none |
| 1.4 Checks | factor 3/4 against 1/2; ends | (2B − B/2)·a·μ = (3/4)·2B·a·μ; with 1/2: (B/2)·a·μ; ends (B/2)·a·μ and −(3B/2)·a·μ | normalisation pinned | none |
| 1.5 Check | count | 3 + 4 + 4 + 3 + 2 + 4 = 20 maps; with permit, Y′, Y₂′, Lens′, tray′, pour′, cost′: 27, the count of RestrictionSpacesOfStationsPartII §2.7(a) | holds | none |
| 2.6(b)(3), (9) | x = 2·ledge; scales | res(clamp x) = res(ledge) ≤ B as ledge < loft < v(bigger) < bar; ≈ at v(EjS_54) gives ≈ at v(EjS_17) | holds | none |
| 2.8(a) and its Check | X = ℤ/p⁴, S = pX, T = X, B = 2 | dim Z − dim range g = 2 − 1 = 1 = 4 − 3; a² ≡ p mod p⁴ forces p² ∣ p | formula holds at integer times | none |
| 2.9(b)–(d) | m = canon; e ≤ 0; j = 0; m = unwind(q, j, canon) | cost′(twist(canon, e)) = −a·res(fare·ν); second identity is the first at twist(m, −e); (d) at unwind: (3B/2)·a·μ + a·res(fare(q, j)·ν) − c₀ = (3B/2)·a·μ | consistent with 2.8(d) and the first claim of (d) | none |
| 2.11 Check | wide x | 2B·(a·res x − a·res μ_s) = dim V₂′(x, p) − dim Y₂′(s, p) | holds | none |
| 2.12(c) | t = s | B·(a·res μ_s − a·res μ_s) = 0, and res₂′(s, s, p) = id | holds | none |
| 2.14(a) and its Check | k², L₀ = K₀ = k·e₁, f(e₁) = 0, f(e₂) = e₁, E = k·e₂ | down_r(E) ⊓ ker f′ = k²/k·e₁; E ⊓ ker f = 0; K₀ ⊓ f(E) = k·e₁, f(L₀ ⊓ E) = 0 | hypothesis needed | none |
| 2.16(c) | a = μ = B = 1, T = 0; B = 2μ at both ends | 3/2 > 1 with 2μ = 2 > B; 3a·μ² and a·μ² against 4a·μ² | holds, hypothesis needed | none |
| 2.16(a), (b) | s not live or p off the menu; Total (1)–(4) of RestrictionSpacesOfStationsPartIII §2.11(b) | cost′ = 0; empty quotients of dimension 0; unit of z_b is a | holds | none |
| 3.17(b), (c), (d) | T = L, T = U; clauses of Bounded and GoodCut | zone L and v′(x); dim U − dim L = a·res W; T ⊓ ((U ⊓ v(x)) ⊔ L) = (T ⊓ v(x)) ⊔ L for L ≤ T ≤ U | holds | none |
| 3.18(a) and its Check | k², f the first coordinate, U₀ = k·e₁, then k·e₂ | bound 1 = rank f′; bound 0 with f′ = 0 | holds, attained | none |
| 3.18(c) | ⊥ ≤ L ≤ U ≤ top | amounts mass L + (mass U − mass L) + (unit − mass U) = unit; spreads telescope to D(knot(top), ker f) − D(knot(⊥), ker f) ≤ D(Y, ker f) = rank f | holds for every s and p | none |
| 4.19(a), (e) | dimensions; modular law | both sides 2B·(dim E + dim F − dim(E ⊓ F)); restrict(U, y) = W + (ker ev ⊓ restrict(U, y)) with ker ev below the guard | holds | none |
| 4.20(b), (c) and Checks | f = g, i = id; w = dim | i(E) ⊔ g⁻¹P = g⁻¹Q both ways; the two instances of (b) add to (c); for dim the sum is dim E + dim F | holds | none |
| 4.21(f), (b) | N = 2, M = 5, x = 0.3, y = 0.45; N = 2, M = 4, x = 0, y = 2 | floors 0 and 0, 0.15 < 1/2; floors 0 ≡ 4 mod 4, 2 > 1/2 | holds; fails at M = N² | none |
| 4.21(g) | N = 64; N = 2 | 2·4097⁵ ≈ 2.31·10¹⁸ ≤ 2⁶⁶ ≈ 7.38·10¹⁹; 6250 > 2048 | holds from 64 | none |
| 4.21(h), (d) | band (1, 2), t = 1 | μ·ν ≈ 0.3466 ≤ 2·self ≈ 1.0597 | holds | none |
| 4.21(e)(3) | K0 = 10⁹ | μ·ν + K0·self·(10⁻⁸ − 10⁻⁶) ≤ (2 − 990)·self | holds; agrees with the Check of RestrictionSpacesOfStationsPartIII §2.13 | none |
| 4.22(b) | φ ≤ h; φ > h; b = (U, U) | gain ≥ 0; gain ≥ −δ·φ with val(δ·φ) below Ej_12^(2−k) for every standard k; trivial span: 0 | holds | none |
| 4.23(c), (d) | P′ = restrict(⊥, μ) = ⊥ | cost(replace, L) − cost(replace, U) ≤ cost(f, L) − cost(f, U) + Δ; floor + 50·target = (c.y − μ)·ν + (K0/2)·self ≤ limit | holds | none |
| 4.23(e) and its Check | example of 2.14 | f⁻¹K₀ = k², descent k²/k·e₁ = ker f′; descent of ker f is 0 | holds | none |
| 4.24(e), (b) | N = 100, x = 1, u = 1.01, α + γ = 0.5, y = 1.51, v = 1.58; without the shift | 1.52 ≤ 1.58; x + 2/N > x − 1/N | holds, shift needed | none |
| 4.24(d) | μ_s tiny; A = 0 with y = x | dim X(s) = 0 and MM = v(x) × v(y) of height 0; PricePage (1) from height(MM(s, x, x, 0)) | holds | none |
| 5.25(c) | b = (U, U) | fluency 0 and spread 0; reduces to b⁻ = (⊥, U), b⁺ = (U, top) | holds | none |

## Supplier citations

The seven roadmaps that the *Needs:* lines name without ids are cited with their sections in each layer's Dependencies; the table reads both.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.14 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (accepted design on the board) | yes | statement read |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.4, 2.7, 3.11 | yes (open pull request head) | yes for those read | statement read except §1.4, 3.11, whose heading and clause labels are confirmed |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open pull request head) | yes | statement read |
| 1.1 | RestrictionToSynchronizedIntervalsPartV §§1.3, 2.9 | yes (accepted design on the board) | yes | statement read |
| 1.2 | RestrictionSpacesOfStations §5.19 | yes (open pull request head) | yes | statement read |
| 1.2 | RestrictionSpacesOfStationsPartII §§1.4, 3.8, 5.20 | yes (open pull request head) | yes for those read | statement read except §1.4, 5.20, whose heading and clause labels are confirmed |
| 1.2 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open pull request head) | yes | statement read |
| 1.2 | RestrictionToSynchronizedIntervalsPartV §§1.3, 1.4, 2.6, 2.7 | yes (accepted design on the board) | yes | statement read |
| 1.3 | RestrictionSpacesOfStationsPartII §§1.2, 2.7, 3.10, 3.15 | yes (open pull request head) | yes for those read | statement read except §1.2, 3.10, 3.15, whose heading and clause labels are confirmed |
| 1.3 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open pull request head) | yes | statement read |
| 1.3 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (accepted design on the board) | yes | statement read |
| 1.4 | RestrictionSpacesOfStationsPartII §§3.12, 5.20 | yes (open pull request head) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 1.4 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open pull request head) | yes | statement read |
| 1.4 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 2.6, 2.9 | yes (accepted design on the board) | yes | statement read |
| 1.5 | RestrictionSpacesOfStationsPartII §§1.1, 2.7, 3.12 | yes (open pull request head) | yes for those read | statement read except §3.12, whose heading and clause labels are confirmed |
| 1.5 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open pull request head) | yes | statement read |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §§1.2, 2.6, 2.7, 2.8, 2.9, 2.10 | yes (accepted design on the board) | yes | statement read |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.6 | RestrictionSpacesOfStations §§5.17, 5.19 | yes (open pull request head) | yes for those read | statement read except §5.17, whose heading and clause labels are confirmed |
| 2.6 | RestrictionSpacesOfStationsPartII §§1.1, 3.8 | yes (open pull request head) | yes | statement read |
| 2.6 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open pull request head) | yes | statement read |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2, 1.3, 1.4, 2.6, 2.7 | yes (accepted design on the board) | yes | statement read |
| 2.7 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.7 | HyperfiniteLengthCategoriesPartIII §§3.13, 4.17 | yes (accepted design on the board) | yes for those read | statement read except §3.13, whose heading and clause labels are confirmed |
| 2.7 | RestrictionSpacesOfStations §3.11 | yes (open pull request head) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.7 | RestrictionSpacesOfStationsPartII §3.9 | yes (open pull request head) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.7 | RestrictionSpacesOfStationsPartIII §§1.5, 2.10 | yes (open pull request head) | yes | statement read |
| 2.7 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 1.5, 2.10 | yes (accepted design on the board) | yes | statement read |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.8 | RestrictionSpacesOfStations §§2.8, 2.9 | yes (open pull request head) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.8 | RestrictionSpacesOfStationsPartII §§3.10, 3.11, 3.12, 5.20 | yes (open pull request head) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.8 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open pull request head) | yes | statement read |
| 2.8 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.9 | yes (accepted design on the board) | yes | statement read |
| 2.9 | RestrictionSpacesOfStations §2.9 | yes (open pull request head) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.9 | RestrictionSpacesOfStationsPartII §§1.2, 1.6, 3.12 | yes (open pull request head) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.9 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.4 | yes (accepted design on the board) | yes | statement read |
| 2.10 | RestrictionSpacesOfStations §2.9 | yes (open pull request head) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.10 | RestrictionSpacesOfStationsPartII §3.11 | yes (open pull request head) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.10 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open pull request head) | yes | statement read |
| 2.10 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.9, 2.10 | yes (accepted design on the board) | yes | statement read |
| 2.11 | RestrictionSpacesOfStationsPartII §3.12 | yes (open pull request head) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 1.4, 1.5, 2.9 | yes (accepted design on the board) | yes | statement read |
| 2.12 | RestrictionSpacesOfStations §2.10 | yes (open pull request head) | yes | statement read |
| 2.12 | RestrictionSpacesOfStationsPartII §§3.11, 3.12, 5.19, 5.20 | yes (open pull request head) | yes for those read | statement read except §3.11, 3.12, 5.20, whose heading and clause labels are confirmed |
| 2.12 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.9 | yes (accepted design on the board) | yes | statement read |
| 2.13 | RestrictionSpacesOfStationsPartII §§3.12, 3.13 | yes (open pull request head) | yes for those read | statement read except §3.12, whose heading and clause labels are confirmed |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 1.5 | yes (accepted design on the board) | yes | statement read |
| 2.14 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 3.15 | yes (open pull request head) | yes for those read | statement read except §1.2, 1.6, 3.15, whose heading and clause labels are confirmed |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (accepted design on the board) | yes | statement read |
| 2.15 | RestrictionSpacesOfStationsPartII §§3.11, 3.14 | yes (open pull request head) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.6, 2.7, 2.9 | yes (accepted design on the board) | yes | statement read |
| 2.16 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 2.16 | RestrictionSpacesOfStationsPartII §1.1 | yes (open pull request head) | yes | statement read |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.11 | yes (open pull request head) | yes | statement read |
| 2.16 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (accepted design on the board) | yes | statement read |
| 3.17 | HyperfiniteLengthCategoriesPartIII §§2.7, 3.9 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 3.17 | RestrictionSpacesOfStations §5.19 | yes (open pull request head) | yes | statement read |
| 3.17 | RestrictionSpacesOfStationsPartII §5.19 | yes (open pull request head) | yes | statement read |
| 3.17 | RestrictionSpacesOfStationsPartIII §§2.7, 2.10, 2.11, 2.12 | yes (open pull request head) | yes for those read | statement read except §2.7, whose heading and clause labels are confirmed |
| 3.17 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2, 1.3, 2.7, 2.9 | yes (accepted design on the board) | yes | statement read |
| 3.18 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.12 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 3.18 | RestrictionSpacesOfStationsPartII §3.8 | yes (open pull request head) | yes | statement read |
| 3.18 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open pull request head) | yes | statement read |
| 3.18 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2 | yes (accepted design on the board) | yes | statement read |
| 4.19 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 4.19 | RestrictionSpacesOfStations §§5.17, 5.19 | yes (open pull request head) | yes for those read | statement read except §5.17, whose heading and clause labels are confirmed |
| 4.19 | RestrictionSpacesOfStationsPartII §§1.2, 1.4, 3.8, 3.9, 5.19 | yes (open pull request head) | yes for those read | statement read except §1.2, 1.4, 3.9, whose heading and clause labels are confirmed |
| 4.19 | RestrictionSpacesOfStationsPartIII §§1.1, 1.4, 2.10, 2.12 | yes (open pull request head) | yes for those read | statement read except §1.1, 1.4, whose heading and clause labels are confirmed |
| 4.19 | RestrictionToSynchronizedIntervalsPartV §§1.5, 2.7, 2.9 | yes (accepted design on the board) | yes | statement read |
| 4.20 | HyperfiniteLengthCategoriesPartIII §§3.10, 3.12, 4.17 | yes (accepted design on the board) | yes for those read | statement read except §3.10, 3.12, whose heading and clause labels are confirmed |
| 4.20 | RestrictionSpacesOfStations §§5.17, 5.19 | yes (open pull request head) | yes for those read | statement read except §5.17, whose heading and clause labels are confirmed |
| 4.20 | RestrictionSpacesOfStationsPartIII §§1.5, 2.8, 2.9 | yes (open pull request head) | yes for those read | statement read except §2.8, whose heading and clause labels are confirmed |
| 4.20 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (accepted design on the board) | yes | statement read |
| 4.20 | VerticalFluxReduction §2.3 | yes (accepted design on the board) | yes | statement read |
| 4.21 | HyperfiniteLengthCategories §2.5 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 4.21 | HyperfiniteLengthCategoriesPartII §5.14 | yes (accepted design on the board) | yes | statement read |
| 4.21 | RestrictionSpacesOfStations §§1.6, 1.7 | yes (open pull request head) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 4.21 | RestrictionSpacesOfStationsPartII §1.1 | yes (open pull request head) | yes | statement read |
| 4.21 | RestrictionSpacesOfStationsPartIII §§2.9, 2.12, 2.13 | yes (open pull request head) | yes | statement read |
| 4.22 | HyperfiniteLengthCategoriesPartII §§1.1, 2.6, 5.14 | yes (accepted design on the board) | yes for those read | statement read except §1.1, 2.6, whose heading and clause labels are confirmed |
| 4.22 | RestrictionSpacesOfStationsPartII §3.8 | yes (open pull request head) | yes | statement read |
| 4.22 | RestrictionSpacesOfStationsPartIII §§2.9, 2.10, 2.12, 2.13 | yes (open pull request head) | yes | statement read |
| 4.23 | HyperfiniteLengthCategoriesPartII §§1.1, 5.14 | yes (accepted design on the board) | yes for those read | statement read except §1.1, whose heading and clause labels are confirmed |
| 4.23 | HyperfiniteLengthCategoriesPartIII §§4.15, 4.16 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 4.23 | RestrictionSpacesOfStations §5.19 | yes (open pull request head) | yes | statement read |
| 4.23 | RestrictionSpacesOfStationsPartIII §§1.4, 2.9, 2.11, 2.12, 2.13 | yes (open pull request head) | yes for those read | statement read except §1.4, whose heading and clause labels are confirmed |
| 4.23 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2, 1.3 | yes (accepted design on the board) | yes | statement read |
| 4.23 | VerticalFluxReduction §2.3 | yes (accepted design on the board) | yes | statement read |
| 4.24 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14 | yes (accepted design on the board) | yes for those read | statement read except §1.1, 1.2, whose heading and clause labels are confirmed |
| 4.24 | RestrictionSpacesOfStationsPartII §§1.1, 3.8, 3.13 | yes (open pull request head) | yes | statement read |
| 4.24 | RestrictionSpacesOfStationsPartIII §§1.5, 2.9, 2.11, 2.13 | yes (open pull request head) | yes | statement read |
| 5.25 | RestrictionSpacesOfStationsPartIII §§2.12, 2.13 | yes (open pull request head) | yes | statement read |
| 0.26 | HyperfiniteLengthCategories §2.5 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 0.26 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 0.26 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 0.26 | RestrictionSpacesOfStations §§1.6, 5.19 | yes (open pull request head) | yes for those read | statement read except §1.6, whose heading and clause labels are confirmed |
| 0.26 | RestrictionSpacesOfStationsPartII §§1.1, 3.8, 3.9, 3.13, 3.16 | yes (open pull request head) | yes for those read | statement read except §3.9, whose heading and clause labels are confirmed |
| 0.26 | RestrictionSpacesOfStationsPartIII §§1.3, 1.4, 1.5 | yes (open pull request head) | yes for those read | statement read except §1.4, whose heading and clause labels are confirmed |
| 0.27 | HyperfiniteLengthCategoriesPartII §4.13 | yes (accepted design on the board) | yes | statement read |
| 0.27 | HyperfiniteLengthCategoriesPartIII §§2.7, 3.9, 3.12, 3.13 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 0.27 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes (open pull request head) | yes | statement read |
| 0.27 | RestrictionSpacesOfStations §§1.4, 5.17, 5.18 | yes (open pull request head) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 0.27 | RestrictionSpacesOfStationsPartII §§1.2, 1.6, 3.8, 3.9, 3.10, 3.11, 3.12, 5.19, 5.20 | yes (open pull request head) | yes for those read | statement read except §1.2, 1.6, 3.9, 3.10, 3.11, 3.12, 5.20, whose heading and clause labels are confirmed |
| 0.27 | RestrictionSpacesOfStationsPartIII §§1.2, 1.3, 1.4, 1.6, 2.10, 2.12 | yes (open pull request head) | yes for those read | statement read except §1.2, 1.4, whose heading and clause labels are confirmed |
| 0.27 | RestrictionToSynchronizedIntervalsPartIII §1.2 | yes (accepted design on the board) | yes | statement read |
| 0.27 | RestrictionToSynchronizedIntervalsPartV §§2.7, 2.9 | yes (accepted design on the board) | yes | statement read |
| 0.28 | HyperfiniteLengthCategories §4.11 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 0.28 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.10, 3.12, 3.14 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 0.28 | RestrictionSpacesOfStations §§2.8, 2.9, 2.10, 3.11 | yes (open pull request head) | yes for those read | statement read except §2.8, 2.9, 3.11, whose heading and clause labels are confirmed |
| 0.28 | RestrictionSpacesOfStationsPartII §§1.1, 1.6, 3.11, 3.12, 3.14, 3.15, 5.20 | yes (open pull request head) | yes for those read | statement read except §1.6, 3.11, 3.12, 3.14, 3.15, 5.20, whose heading and clause labels are confirmed |
| 0.28 | RestrictionSpacesOfStationsPartIII §§1.6, 2.10, 2.12 | yes (open pull request head) | yes | statement read |
| 0.28 | RestrictionToSynchronizedIntervalsPartV §§2.6, 2.8, 2.9, 2.10 | yes (accepted design on the board) | yes | statement read |
| 0.29 | HyperfiniteLengthCategories §§4.9, 4.11 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 0.29 | HyperfiniteLengthCategoriesPartII §2.7 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 0.29 | HyperfiniteLengthCategoriesPartIII §§3.12, 4.15 | yes (accepted design on the board) | not compared | heading (and, where the route names one, the clause label) confirmed; statement not read |
| 0.29 | RestrictionSpacesOfStationsPartII §§1.2, 1.6, 2.7 | yes (open pull request head) | yes for those read | statement read except §1.2, 1.6, whose heading and clause labels are confirmed |
| 0.29 | RestrictionSpacesOfStationsPartIII §§2.12, 2.13 | yes (open pull request head) | yes | statement read |

## Dependency and section checks

```
depcheck: 164 roadmaps, 935 edges, 0 problem(s)
```

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); …
sections: 0 finding(s) against bfcbf9b069aa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. The merge order has HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategories, its Parts III and VI, PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStations, VerticalFluxReduction, RestrictionSpacesOfStationsPartII and PartIII, and RestrictionToSynchronizedIntervalsPartIII and PartV before this roadmap; Parts II, IV and VI of the family are not in it, which is why 0.26–0.29 are stated here.

## Verified sound

- Declarations read: 0 (the Lean file declares none); its docstring read whole. Targets read: 29 sections, every clause, route, Check, Examples and Dependencies paragraph, and the Conventions.
- Checks tested: 52, each read against the statements of its section; those with numbers were recomputed (the table above). None is false, vacuous or a restatement.
- Locators verified: 10 of 10 manuscript locators (OAI26TSF line 22089 and line 22096 on printed p. 443; lines 23806 and 23822 on p. 477; line 24496 on p. 489; line 24504 on p. 490; OAI26BSD lines 2739 and 2746 on p. 56, line 2797 on p. 57, line 5046 on p. 102, line 5093 on p. 103, line 5155 on p. 104). Library locators: of the 49 files the manifest names, 11 opened at commit 25d68c0 (Roll, Total, Upgrade, Mesh, Current, Gain, MM, Sky, Spread, Down/SoundScan, Down/Fluency) and 6 more searched for their use of the air (Toll, Wind, Global, Worlds, Approx, Tide); every declaration name the README gives for the 11 is there, and the statements of fee_bound, total, prox_std, slot_waste, MeshParameters.law, Frames.rank_stripe, current, fill, Span.amount_le, Watered.gainLaw, Wants, buy_gap, Net.fills, upgrade, MM_width_le, Sky, climb, SoundScan and fluency agree with 2.16, 4.21, 3.18, 4.22, 4.24, 0.26(c), 0.27 and 0.29.
- Library declarations at the pins: `Nat.floor_le`, `Int.natCast_floor_eq_floor`, `Int.abs_sub_lt_one_of_floor_eq_floor`, `Real.log_two_gt_d9`, `Real.log_le_sub_one_of_pos`, `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ`, `LinearMap.finrank_range_add_finrank_ker`, `Module.length_eq_add_of_exact`, `TauCeti.SubquotientPresentation` and `CategoryTheory.length_eq_add_of_shortExact` exist in the files the README names.
- Sibling citations checked: 118 (section, roadmap) pairs, 0 with a missing heading; statements read for 58 pairs in full and for 28 in part (the table). Clause numbers used by the routes were matched against the suppliers for Sync (1)–(6), Rooted (1)–(10), GoodCut (1)–(8), Total (1)–(4), Bounded (1)–(6), the mesh law (1)–(6), MeshSale, the upgrade, PricePage (1)–(2), SectionPage (1)–(9), the 27 operations of a printing and the 98 clauses of Pages.
- Ownership: no roadmap on main, open pull request or board package states the objects of Layers 1–5 or of Layer 0 (searched by the library's file and declaration names and by object); RestrictionToSynchronizedIntervalsPartV §1.2 already has the descent of sums and differences and the kernel rule under a hypothesis, and 2.13(a), 2.14(a), 3.18(a) and 4.23(e) are stated here as corollaries or as the forms without that hypothesis, which the README says. Ownership against the open pull requests was checked through the roadmap search.
- The four statements planned for suppliers are written as 0.26–0.29, each saying where it belongs; `additions.json` has one record for each with this roadmap as supplier. No `gap:` token, no "must provide" line.
- The finding the last repair marked not actionable (the seven suppliers that are accepted designs on the board) is not raised again: each has `design/README.md` on the board and stands before this roadmap in the merge order, as the repair says.
- Policy: no pull-request number, `lemma`, `set_option`, machine path or extraction line number in the README or the Lean file.
- Fidelity to the filed text (board issue 42333): §§12–13 are carried with the air as a parameter, the filed air being the instance Rooted provides; §21(a) is carried as the citation recorded in the last repair (`corrected: F04`), and the first manuscript comparison as `corrected: F03`, which OAI26TSF line 22096 and OAI26BSD line 2746 bear out; the filed citation of RestrictionSpacesOfStationsPartIII §9(e) for clauses (5) and (6) of the mesh law is carried as that roadmap's §2.13(f), which derives them from its §2.9(e).

Filed text: 25 numbered sections and 9 unnumbered paragraphs compared; departures: none

Source independence: 17 passages compared with 3 sources (the six manuscript comparisons at their 10 locators, and the docstrings and statements of 11 library files), none shared beyond formulas and the library's identifiers quoted as locators; largest share OAI26lib, 29 of 39 locators; contents compared with OAI26lib: the folder has no table of contents, sections 1.1–5.25 correspond to its files in the order the filed text fixes, grouped into layers that are the roadmap's own: independent.

Research link: The headline targets are steps of two machine-written, unrefereed manuscripts of the OpenAI Math Release (OpenAI, 2026), on the conjecture of Birch and Swinnerton-Dyer over ℚ and on finiteness of Tate–Shafarevich groups, and of their Lean library; README Summary, OAI26TSF Theorem 16.13 and OAI26BSD Theorem 3.40. No refereed work states them.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is a declaration of openai/math (Roll.lean, Total.lean, Current.lean, Gain.lean, Mesh.lean, Upgrade.lean, opened), which meets the tests of published mathematics, personal mathematics and importance and fit; the field is mathematics (length categories, number theory); the sources' author is OpenAI, not the pull request's author.

## Not verifiable

- The 32 library files I did not open (among them Etch, Print, Frost, Invoice, Calibration, Suffix, Ember, Spout, Shade, Emits, Glass, FullRead, Datum, Strata, BillBase, Segment, Replace, Value, Joint, Glaze, Ratio, CropGap): their declaration names and the T2 routes that follow them are taken from the README.
- The routes of 0.27(e) and (g) (winding down, the cleared action) and of 0.28(c)–(f): I checked the statements, the Checks and the dimension counts, not each step.
- The 32 (section, roadmap) pairs marked "not compared" in the table, chiefly the sections of HyperfiniteLengthCategories and its Parts II and III: headings and clause labels confirmed, statements not read.
- Whether the designs of the seven board suppliers will keep their section ids when they are packaged.

## Source issues

- none

## For the human reviewers

- Licence: the three sources are the repository openai/math at commit 25d68c0, Apache-2.0, machine-written and unrefereed (`sources.toml`); the README restates 49 of its Lean files in its own words and names their declarations in its Locator lines.
- Licence: to open 18 library files I fetched them from raw.githubusercontent.com/openai/math through the sources service, vouching that host as the authors' own page, as the manifest's `fetched_from` does.
- Scope: no refereed source states any headline target; the scope rests on the maintainers' decision 1 alone (the `Scope:` line).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c32419f3211483a5b0a2fdc95841a2c008c485b4", "job": "RT-RestrictionToSynchronizedIntervalsPartVII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
