<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47519#issuecomment-8116195929 -->
Red team round 2 pass b (claude) of ca03696

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (the six comparisons with the two manuscripts at their 12 locators, and 8 statements against four files of the formal library), none shared beyond formulas and the term "natural pair of cuts"; largest share OAI26lib, 29 of 41 locator lines; contents compared with OAI26lib, a folder of Lean files with no table of contents: sections 1.1–5.25 follow its files in the order the filed text fixes and the needs lines force, the layers and Layer 0 being the roadmap's own: no finding.

**Research link:** The rebased trial is the formal counterpart of the interval between a natural pair of cuts in OpenAI 2026 (Tate–Shafarevich preprint, Theorem 16.13; Birch–Swinnerton-Dyer preprint, Theorem 3.40), consumed through Part VIII by the collection's formal proofs on zeros and ranks of elliptic L-functions and finiteness of Ш; rests on the README Summary and those locators, opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the headlines are declarations of openai/math (roll, roll_sound, roll_soundScan, total, current, Watered.gainLaw, MeshParameters.law, upgrade, opened at commit 25d68c0). Field: mathematics (number theory). No source is refereed; the sources' author is OpenAI, not the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and one format note, none blocking. Both findings of round 1 are repaired at this head, the five small corrections and format notes of round 1 are applied, and no repair introduced an error. The full pass was run again: every line of the README and of the Lean file was read, every worked example recomputed, 299 supplier citations resolved against 74 supplier sections, and the filed text compared section by section.

Source independence: 14 passages compared with 3 sources (the six comparisons with the two manuscripts at their 12 locators, and 8 statements against four files of the formal library), none shared beyond formulas and the term "natural pair of cuts"; largest share OAI26lib, 29 of 41 locator lines; contents compared with OAI26lib, a folder of Lean files with no table of contents: sections 1.1–5.25 follow its files in the order the filed text fixes and the needs lines force, the layers and Layer 0 being the roadmap's own: no finding.

Research link: The rebased trial is the formal counterpart of the interval between a natural pair of cuts in OpenAI 2026 (Tate–Shafarevich preprint, Theorem 16.13; Birch–Swinnerton-Dyer preprint, Theorem 3.40), consumed through Part VIII by the collection's formal proofs on zeros and ranks of elliptic L-functions and finiteness of Ш; rests on the README Summary and those locators, opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the headlines are declarations of openai/math (roll, roll_sound, roll_soundScan, total, current, Watered.gainLaw, MeshParameters.law, upgrade, opened at commit 25d68c0). Field: mathematics (number theory). No source is refereed; the sources' author is OpenAI, not the pull request's author.

## Round 1 findings at this head

**Round 1, pass a, finding F01 (P2): the route of 0.26(c) used vx(x, x′, 1) under x ≲_G x′ alone. Repaired.** The route now reads (line 116): "A pass asks ≲ at v(sharp), which x ≲_G x′ does not give when G < sharp, so the two orders are taken apart. If x ≤ x′, Pass(x, x′, 1) holds (RestrictionSpacesOfStationsPartII §1.2(c)) … If x′ < x, Pass(x′, x, 1) holds, vx(x′, x, 1) sends the view of a in V(x′) to its view in V(x), and ev(s, x)∘vx(x′, x, 1) = ev(s, x′) in the same way." Witness: RestrictionSpacesOfStationsPartII §1.2(c) states "widths x ≲ y give Pass(x, y, 1)", and x ≤ x′ gives x ≲ x′ at every scale; RestrictionSpacesOfStationsPartIII §1.3(c) gives v(x) ≤ v(x′) from x ≲_G x′ under SectionPage; the library's ev_view (OAI26lib RB/MM.lean) reduces to x ≤ y by symmetry before it takes the pass, and MM_width_le applies it in both orders. On the refuting instance of round 1 (G = SlackS_600000000, sharp = EjS_54, x′ = x − 1/quoteMesh): x′ < x, the second case, and Pass(x′, x, 1) holds because x′ + ht(1) = x′ ≤ x. The needs line of 0.26 lists RestrictionSpacesOfStationsPartII §1.2. No new error: the statement of (c) is unchanged, and the only user, 4.24(d), applies it at widths.

**Round 1, pass b, finding F01 (P2): 2.12(a) took a Seat of z_b from a clause stated for rooted z. Repaired.** 0.27(g) now opens (line 152): "For any station parameters (the settings of plates, rooted or not), a live slot s, p in the menu and modes m and m′ valid for those parameters, liftBill(s, p, m, m′) is a Seat for them, at their scale d." The route of 2.12(a) (line 594) says that liftBill "is the same for z and z_b, as z_b keeps the settings of z but for roomy and sharp", that "It is a Seat of z_b by the first claim of 0.27(g) for the settings of z_b", and that the climb is the last claim of 0.27(g) for z, "as m and m′ are valid for z too". Witness: RestrictionSpacesOfStationsPartIII §1.6 says of its (d) and (e) that station parameters suffice; (d) gives fare(p, sepBill(s, p)) ≤ 2(s.t + 1/n)(diff(p) + log p), and division by log p ≥ 1/2 (RestrictionSpacesOfStations §1.5(b)) gives the load bound written in the route, 2(s.t + 1/n)(diff(p)/log p + 1) ≤ 2(s.t + 1)(2·diff(p) + 1), moderate at d because s.t ≤ slotCap is (RestrictionSpacesOfStationsPartII §1.1(c)) and diff(p) ≤ rd is moderate at u < d (RestrictionSpacesOfStationsPartIII §1.2(d)); (e) gives the load of the gap bill moderate at d for live s, p in the menu and valid modes. Live does not depend on roomy (RestrictionSpacesOfStationsPartII §1.1: s.b, 1/s.a and s.t at most slotCap), so s is live for z_b. The library states seat_liftBill in the namespace of station parameters (OAI26lib RB/Sky.lean, seat_liftBill, with hypotheses Live s, Has p, Valid m, Valid n) and climb for rooted plates. Rebased sheets keep the settings of z with roomy = false and sharp = EjS_54 (RestrictionSpacesOfStationsPartIII §2.12(e)), and Board gives validity for z (RestrictionToSynchronizedIntervalsPartV §2.6(d)). The needs lines of 0.27 and 2.12 list the four sections used. No new error: the two later claims of (g) are unchanged, and the wrong variant (a Seat of z is a Seat of z_b) is stated nowhere.

**Round 1 small corrections and format notes: all applied.**

- Pass a, C01: the route of 2.7(d), clause (2), reads "whose hypotheses are 2.6(a) and clauses (b) and (c) above" (line 453).
- Pass a, N01 and pass b, C03: the route of 2.16(a) reads "1 ≺_v(u) floorWide for the scale u of the settings, RestrictionSpacesOfStations §1.7(c)" (line 696), and the needs line of 2.16 lists RestrictionSpacesOfStations §1.7; §1.7(c) introduces u among the settings.
- Pass b, C01: the needs line of 2.13 lists 2.6 and 2.7 (line 632), the Dependencies of Layer 2 say so for 2.13 and add "the Check of 2.12 uses 2.11" (line 716). No cycle: 2.6 and 2.7 use neither 2.13 nor anything after it.
- Pass b, C02: 4.20(e) reads "i = inr, spelled as the pairing ⟨0, id⟩ of two spelled maps (VerticalFluxReduction §2.3)" (line 849); that section lists id, 0 and pairings of spelled maps. The contract reads "pairings (hence inr = ⟨0, id⟩)".
- Pass b, N01: 4.19(f) cites HyperfiniteLengthCategoriesPartIII §3.14(b) (line 814), which states D(f(U), f(V)) ≤ D(U, V) for maps of objects; the Dependencies of Layer 4 list §3.14 for 4.19.

## C01 — Two needs lines omit a supplier section whose content the route uses

An implementer who builds 2.14 or 2.15 from its needs line lacks one definition each. The route of 2.14(c) says "Pairing makes s live and p in the menu" and the hypothesis of (c) is written with the k of Pairing; that is the content of the definition of Pairing in RestrictionSpacesOfStationsPartII §2.7(b) (s and t live, p in the menu, k > 0, t.a = p^k·s.a, t.b = p^k·s.b), and the needs line of 2.14 (line 654) lists §§1.1, 1.2, 1.6 and 3.15 of that roadmap, not §2.7. The route of 2.15(a) says "α ≲ x gives Pass(α, x, 1) for z_b", which is RestrictionSpacesOfStationsPartII §1.2(c) read at the settings of z_b, and the needs line of 2.15 (line 680) lists only §§3.11 and 3.14 of that roadmap. Both sections are earlier, so adding "2.7" to the first list and "1.2" to the second creates no cycle.

## C02 — "tiny at v(G) = Ej_17" in the route of 4.22(b) writes an equality where the supplier gives an equivalence

In the route of 4.22(b) (line 916) the error terms are "tiny at v(G) = Ej_17". G = EjS_17 is the scale of(Ej_17), and HyperfiniteLengthCategoriesPartII §1.2 says only that v(of(x)) is equivalent to x (RestrictionSpacesOfStationsPartIII §2.12(f) uses it in that form). Tiny at v(G) and tiny at Ej_17 are the same condition, so nothing in the route changes; "tiny at v(G), hence at Ej_17" says what is meant. The route of 4.23(d) already writes "tiny at Ej_17" without the equality.

## N01 — The table of the family's suppliers in the Conventions lists fewer sections than the README cites

RestrictionSpacesOfStations §§1.4, 1.5 and 1.7 and HyperfiniteLengthCategoriesPartII §4.13 are cited in routes and needs lines and are absent from the table of short references (lines 37–47); they follow the same rule (minor id n in layer L), so one sentence saying that the table lists the family's own short references, not every section cited, would do.

## Headline theorems and `Suggested.lean`

| declaration | section, variables, instances | README statement | result |
| --- | --- | --- | --- |
| none: the file declares nothing between `namespace` and `end` | header `module`, one `public import` of a Mathlib module (the pinned Mathlib is written in the module system; the imported file opens with `module`) | the module docstring names the four headlines of the Summary: the rebased trial (1.5, 2.6–2.16), ranks on three complementary intervals (3.18(c)), prices (4.21(e), 4.22(b), 4.23(g), 4.24(d)), the rolling family (5.25), each with the carriers it lacks | correct: a search of the pinned Mathlib and Tau Ceti for length categories at a scale, plates, hyperfinite objects, rolling families and the sound scan finds no file; the Tau Ceti subquotient presentations and the Mathlib quotient and length lemmas named as comparisons exist at the pins and are of another kind |

No statable headline is absent, nothing is stated through a stand-in, and there is no padding, no `sorry`, no `set_option`, no `lemma`. The numeric clauses 2.16(c), 4.21(f)–(h) and 4.24(e) name none of the roadmap's objects and are rightly README targets only. No declaration, so no elaborated signature exists to compare; no Lean was run in this pass.

## The adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.26(c), repaired route | x = x′; x < x′; x′ = x − 1/quoteMesh at G = SlackS_600000000 < sharp = EjS_54 | Pass(x, x, 1) as x + 0 ≤ x; Pass(x, x′, 1); x − x′ = 1/Slack_590000000 not tiny at v(EjS_54) so Pass(x, x′, 1) fails, Pass(x′, x, 1) holds as x′ ≤ x, and v(x) = v(x′) | both cases covered | none |
| 0.26(d) and Checks | bands (1, 2), (1 + ε, 2), t = 1; bands (1, 1 + ε), (1 + 2ε, 1 + 3ε) | live: b = 2, 1/a ≤ 1, t = 1 ≤ slotCap; μ = log 2; Δℓ = log(1 + ε) ≤ ε, Δν = 1 − 1/(1 + ε) ≤ ε; lower slot (1 + ε, 2), b ≤ 2a holds; second pair: max a = 1 + 2ε > min b = 1 + ε | as stated | none |
| 0.26(e) against the library | order of the two steps in 4.24(d) | README: peer step at (x, y), then widths at c′.s; library: widths at s, then peer step at (c′.x, c′.y); both need only widths, live slots and CheapB A | both orders valid | none |
| 0.27(a) Check | ℤ/3, f = x = y = id | ker of (u, v) ↦ v − u is {(u, u)}; of v + u is {(u, −u)}, and (1, 1) ↦ 2 | sign pinned | none |
| 0.27(g), Seat for station parameters | d = basic; n = 10, s.t = 1/4, p = 2 in ℚ(i) | load(sepBill) ≤ 2(slotCap + 1)(2·rd + 1), moderate at basic; sepBill = 2·3·1 = 6, load 0.6 ≤ 2·0.35·2 = 1.4 | holds | none |
| 0.27(g), (h) against AirPage | hypotheses of AirPage (5), (7), (8), (9) | (7) and (5) ask Flies(s, p, canon, canon, A), which Sky contains; (9) asks x, y wide, CheapB A, FliesB at canon, as 0.27(c) does | hypotheses covered | none |
| 0.27(f) Check | e = 0 | dim range = unit·B·res μ_s = dim Y(s, p, m) | consistent with HotPage (1) | none |
| 0.28(a), route | the identity D(ker f, Im_t X) = D(Ker_t Y, range f) + dim Ker_t X − dim Ker_t Y | from dim Im_t X = dim(ker f ⊓ Im_t X) + dim range f − dim(range f ⊓ Ker_t Y); at t = β − c the right side is 0; then W = V ⊓ range f satisfies W ≤ f(U) ⊔ ρ_(β−c)(W) | route closes by Nakayama | none |
| 0.28(a) Check | (ℤ/4)², f the second projection, c = 2 and c = 1 | f(U) = 0, Im_2(Y) = 0, V ⊓ range f = V ≠ 0; at c = 1, Im_1(Y) = (2ℤ/4)² is not in range f; a² ≡ 2 mod 4 has no solution | fails only at c = β | none |
| 0.28(c), masses | x = (s.t + t.t)·log p under Pairing | res(x·log(s.b/s.a)/log p) = res(μ_s + t.t·ℓ_s) = res(μ_s + μ_t), as ℓ_t = ℓ_s | agrees with DigitPage (6) | none |
| 0.29 Checks | two rays id on k; two projections of k²; I empty | joint ranks 1 and 2 against sums 2 and 2; 0 ≤ 0 | as stated | none |
| 1.2 Check, the clamp | x = 2·ledge | ledge moderate at bigger and at G (bigger < of(bar) ≤ r < G), res(ledge) ≥ 1; a·res(ledge) against 2a·res(ledge) | differ when a > 0 | none |
| 1.4 Checks and the convention on cost′ | tray′ = Im_(B/2), Y₂′, 0 | (2B − B/2)·aμ = (3/4)·2B·aμ; (1/4)·2B·aμ = (B/2)·aμ; −(3B/2)·aμ; with 1/2: (3B/2 − B)·aμ = (B/2)·aμ | as stated | none |
| 1.5 Check | slim y = 0, x = 2 | Near(x + 0, y) asks 2 ≤ 1/Ej_30 < 1: fails, so vx′(2, 0, 1) = 0 | as stated | none |
| 2.6(b) | clauses (2), (3) | a width of z_b is at most a standard power of v(basic), which is below ledge; ledge < loft < v(bigger) < bar gives res(clamp x) ≤ B | as stated | none |
| 2.8(a) and Check | X = ℤ/p⁴, S = pX, T = X, B = 2 | ker π′ = Im_B(T) ≤ Im_B(X) ≤ S is part of the definition of a wrap; lengths: Z = 2, range g = 1, T = 4, S = 3 | 1 = 1 | none |
| 2.8(d), 2.9(b)–(d) together | m′ = canon, m = twist(canon, e); m = twist(canon, −j) | dim range changeY′ = B·aμ − a·res(fare·ν_s); dim tray′ at unwind = (3B/2)·aμ + c₀ − c₀ | consistent with each other and with TrayPage (6), (7) | none |
| 2.12(a), repaired route | m, m′ valid for z_b | Seat of z_b by 0.27(g) at d = basic; Board(m), Board(m′), so valid for z; Flies is the permit, shared | holds | none |
| 2.13(d) | hypotheses of the shadow push and of 2.13(c) at the widened widths | x + floorWide and y + floorWide + \|fare(p, e)\| are wide widths of z_b (fare moderate at basic, e a Seat of z_b); vert(powMat(p, e))·A is CheapB; Sky gives the flight at canon | (c) applies | none |
| 2.14(a) and Check | k², L₀ = K₀ = k·e₁, f(e₁) = 0, f(e₂) = e₁, E = k·e₂ | left side k²/k·e₁, right side 0; K₀ ⊓ f(E) = k·e₁, f(L₀ ⊓ E) = 0 | hypothesis needed | none |
| 2.16(a), (c) and Checks | a = μ = B = 1, T = 0; B = 2μ at T = 0 and T = 2B·aμ | 3/2 > 1; 3aμ² and aμ² against 4aμ²; 2μ_s < 2·floorWide ≤ floorWide² < v(d) < bar | as stated | none |
| 2.16(b) against Total (1)–(4) | s live or not, p in the menu or not, Pairs or not | (1) ey₂′ onto or target of dimension 0; (2) allot(0, m) = 0 for every m, so pour′(s, p, 0, m) is onto by the definition of knot; (3) lo′ onto or target empty; (4) is (a) | four clauses covered | none |
| 3.17(b), (d) against Bounded and GoodCut | T = L, T = U | Bounded (6): dim U − dim L = a·res W; zone (L ⊓ v(x)) ⊔ L = L, mass′(L) = 0; (U ⊓ v(x)) ⊔ L = v′(x), mass′(U) = a | as stated | none |
| 3.18(a), (c) and Checks | k², ker f = k·e₂, U₀ = k·e₁ or k·e₂; slot not live | 1 − 0 = 1 = rank f′; 1 − 1 = 0; sum of spreads = D(knot(top), ker f) − D(knot(⊥), ker f) ≤ D(⊤, ker f) for every slot and prime | as stated | none |
| 4.21(b), (f), (g), (h) and Checks | N = 2, M = 5 and M = 4; N = 64 and N = 2; band (1, 2), t = 1 | 0.15 < 0.5; floors 0 and 4 ≡ 0 mod 4 with 2 > 0.5; 2·4097⁵ ≈ 2.31·10¹⁸ ≤ 2⁶⁶ ≈ 7.38·10¹⁹, 6250 > 2048; 0.3466 ≤ 1.0597 | as stated | none |
| 4.21(e) against the definitions | cashBound = c.y·ν + K0·self/10⁸, target = K0·self/100, floor = (c.y − μ)·ν | cashBound − floor − target/10⁴ = μν + K0·self·(10⁻⁸ − 10⁻⁶) ≤ (2 − 990)·self; floor ≤ ledge·slotCap²; self ≥ t·μ/(2b) ≥ 1/(2·quoteMesh²·slotCap) | clauses (2)–(4) hold | none |
| 4.22(b) | φ ≤ h; φ > h | gain ≥ h − φ ≥ 0; φ ≤ (1 + δ)h gives φ − h ≤ δh ≤ δφ, val(δφ) ≤ Ej_12^(2−k) | as stated | C02 (wording) |
| 4.23(d), (e) and Checks | the model of 2.14; one-point I | v/a ≤ gain/a + res(floor) + Δ/a; floor + 50·target = (c.y − μ)ν + (K0/2)·self ≤ limit; f⁻¹K₀ = k² descends onto ker f′; copair(0, v) on both sides | as stated | none |
| 4.24(b), (e) and Checks | N = 100 instance; shift 8/N removed | 1.01 + 0.5 + 0.01 = 1.52 ≤ 1.58; u + ε = x + 2/N > x − 1/N | as stated | none |
| 4.24(c), (d) against PricePage and MeshSale | μ_s tiny; A = 0, y = x; booked A | res μ_s = 0, dim X(s) = 0, MM = v(x) × v(y) of height 0; c′.x ≈_G x makes c′.x a width at d = basic although ledge is not; limit(c′) ≈_G y·ν_s + K0·self_s; PricePage (1) and (2) are the two cases of Wants | as stated | none |
| 5.25(c) against 0.29(b) and the library | quantifiers of SoundScan | b, then b⁻, b⁺ with amounts adding to unit, then s live for z and for the sheets, p, I, t, A, flights for z and for the trials; three uses of 3.18(b), one of 3.18(c) | as stated | none |

## Supplier citations

Every citation of another roadmap on a needs line, and every one the Dependencies paragraphs list for a section whose needs line names the roadmap without ids: 299 citations of 74 sections of 11 roadmaps. "head" is the head of the supplier's open pull request (RestrictionSpacesOfStations, its Parts II and III, PressureLawsAndTaggedPacketsPartIII), "design" the accepted design on the board (`packages/<Name>/design/README.md`). Each section was opened at the clause the README uses; the note names that clause at the first row of the section and reads "idem" at its later rows. All eleven suppliers are earlier in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.26 | HyperfiniteLengthCategories §2.5 | yes (design) | yes | transfer of propositions, equalities and existence along the quotation |
| 0.26 | HyperfiniteLengthCategoriesPartII §1.1 | yes (design) | yes | (a) the relations ≼, ≺, ≤ₐ, =ₐ at a scale |
| 0.26 | HyperfiniteLengthCategoriesPartII §1.2 | yes (design) | yes | scales, of(x) and v(G), with v(of(x)) equivalent to x; moderate and tiny |
| 0.26 | HyperfiniteLengthCategoriesPartII §2.6 | yes (design) | yes | (a) R_G and val; (b) res, with res x ≤ res y and res x = res y read at the scale |
| 0.26 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (design) | yes | (a) objects and views; (b) view p ∈ U exactly when p ∈ U; (d) hull(Y) = (Y ⊓ num) ⊔ den |
| 0.26 | HyperfiniteLengthCategoriesPartIII §3.13 | yes (design) | yes | (a) injective, surjective, bijective and the dimension criterion |
| 0.26 | RestrictionSpacesOfStations §1.6 | yes (head) | yes | stamps with b ≤ 2a, slots, μ = tℓ, ν = t(1/a − 1/b), self; (b) 0 < ℓ < 1, μ/b ≤ ν ≤ μ/a, tν/2 ≤ self ≤ 2t²/a |
| 0.26 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | (a) ht additive on products; (b) grading on pairs; (c) zones of height 0 and their reductions; (d) every weight |
| 0.26 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | basic, bigger, d, floorWide, slotCap, loft, ledge; live (s.b, 1/s.a, s.t ≤ slotCap); widths; (b) the gaps; (c) s.t moderate at d, μ_s < floorWide |
| 0.26 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | (a) fare, load, powMat; (b) ht, price, Pass, Full, CheapB, OkLocal, asHigh; (c) widths x ≲ y give Pass(x, y, 1); (d) step |
| 0.26 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | SectionPage (1)–(9) |
| 0.26 | RestrictionSpacesOfStationsPartII §3.9 | yes (head) | yes | ColdPage (1)–(13) |
| 0.26 | RestrictionSpacesOfStationsPartII §3.13 | yes (head) | yes | MM as the zone of (ev × ev)⁻¹(graph br); emit; booked; MaskPage; PricePage (1), (2) |
| 0.26 | RestrictionSpacesOfStationsPartII §3.16 | yes (head) | yes | (a) Pages = the nine classes, 98 clauses; trials |
| 0.26 | RestrictionSpacesOfStationsPartIII §1.3 | yes (head) | yes | (a) vx acts on views through track under Pass; (c) x ≲_G y gives v(x) ≤ v(y), under SectionPage |
| 0.26 | RestrictionSpacesOfStationsPartIII §1.4 | yes (head) | yes | (a) br(s, 0) = 0, ver(s, 1) = id, ver(s, A) bijective for Cheap and Full A |
| 0.26 | RestrictionSpacesOfStationsPartIII §1.5 | yes (head) | yes | (a) ev onto above μ_s; (b) resX onto; (d) dim X(s) = unit·res μ_s; (e) injective or surjective at total width |
| 0.27 | HyperfiniteLengthCategoriesPartII §4.13 | yes (design) | yes | (e) telescoping for legal f on [n] small, with its monotone forms |
| 0.27 | HyperfiniteLengthCategoriesPartIII §2.7 | yes (design) | yes | (d) dim(U ⊓ V) + dim(U ⊔ V) = dim U + dim V, D, the modular lattice of zones |
| 0.27 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (design) | yes | idem |
| 0.27 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | maps, images, kernels; (c) rank–nullity on every subobject |
| 0.27 | HyperfiniteLengthCategoriesPartIII §3.13 | yes (design) | yes | idem |
| 0.27 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes (head) | yes | (c) approximation at the embeddings over one absolute value, small at the others |
| 0.27 | RestrictionSpacesOfStations §1.4 | yes (head) | yes | kits with their coordinate bounds |
| 0.27 | RestrictionSpacesOfStations §1.5 | yes (head) | yes | (b) 1/2 ≤ log p ≤ num(p) and log p > 0 for an internal prime |
| 0.27 | RestrictionSpacesOfStations §5.17 | yes (head) | yes | (a) reduction data; (b) gauges: the height is a weight, δ ≥ 0, the grading with rebate |
| 0.27 | RestrictionSpacesOfStations §5.18 | yes (head) | yes | (c) red_p(U × V) = red_p U × red_p V |
| 0.27 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | idem |
| 0.27 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | idem |
| 0.27 | RestrictionSpacesOfStationsPartII §1.6 | yes (head) | yes | modes, twist, validity; (b) load additive, shift of a twist |
| 0.27 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | idem |
| 0.27 | RestrictionSpacesOfStationsPartII §3.9 | yes (head) | yes | idem |
| 0.27 | RestrictionSpacesOfStationsPartII §3.10 | yes (head) | yes | FlightPage (1)–(12); (4), (6)–(12) as the routes use them |
| 0.27 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | HotPage (1)–(23); (1), (11), (14), (18)–(23) as the routes use them |
| 0.27 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | Seat, unwind, Mounts, edge; TrayPage (1)–(14), (3)–(6) for every mode; EdgePage |
| 0.27 | RestrictionSpacesOfStationsPartII §5.19 | yes (head) | yes | (a) plus slots, PlusPage; (b) onDouble, onMiddle; (c) airs and AirPage (1)–(9) |
| 0.27 | RestrictionSpacesOfStationsPartII §5.20 | yes (head) | yes | (a) drips, and mounts carry drips; (b) wraps of length B: π onto, Im_B(X) ≤ S, ker π = Im_B(S) |
| 0.27 | RestrictionSpacesOfStationsPartIII §1.2 | yes (head) | yes | (a) vertical, atPrime, centrality; (d) 0 ≤ diff(p) ≤ rd, both moderate at u |
| 0.27 | RestrictionSpacesOfStationsPartIII §1.3 | yes (head) | yes | idem |
| 0.27 | RestrictionSpacesOfStationsPartIII §1.4 | yes (head) | yes | idem |
| 0.27 | RestrictionSpacesOfStationsPartIII §1.6 | yes (head) | yes | (a), (b) flights of vertical families and twists; (d) fare(p, sepBill) ≤ 2(s.t + 1/n)(diff(p) + log p), for station parameters; (e) gapBill with load moderate at d; (f) Sub from a twist by the gap bill |
| 0.27 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | restrict, mass, Sync (1)–(6), RadixSync; the Check on the zero cut |
| 0.27 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | (a) mesh parameters; (b) Rooted (1)–(10); (c) watered; (d) spans, gain, pays, mints; (e) rebased sheets; (f) Quota small |
| 0.27 | RestrictionToSynchronizedIntervalsPartIII §1.2 | yes (design) | yes | (d) inner points of a pencil: the rank sum in leakage form |
| 0.27 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | Preliminaries (zone of restrict, monotone mass); Definition of bind₂, bind; (a) freeness and Pass; (b) powers |
| 0.27 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | Definition of knot₂, knot; (a)–(e), with (b) the kernel identity and (c) freeness and the image identities |
| 0.28 | HyperfiniteLengthCategories §4.11 | yes (design) | yes | closure rules of legality (evaluation, equality, propositions, cases) |
| 0.28 | HyperfiniteLengthCategoriesPartIII §2.7 | yes (design) | yes | idem |
| 0.28 | HyperfiniteLengthCategoriesPartIII §2.8 | yes (design) | yes | leakage of zones; (e) D(f(U), f(V)) ≤ D(U, V) for arrows |
| 0.28 | HyperfiniteLengthCategoriesPartIII §3.10 | yes (design) | yes | (a) descending arrows act by view p ↦ view(f p); (b) binary products with dim(U × V) = dim U + dim V |
| 0.28 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | idem |
| 0.28 | HyperfiniteLengthCategoriesPartIII §3.14 | yes (design) | yes | (a) subobjects as objects, quotients; (b) D(f(U), f(V)) ≤ D(U, V) and D(f⁻¹U, f⁻¹V) ≤ D(U, V) for maps |
| 0.28 | RestrictionSpacesOfStations §2.8 | yes (head) | yes | (a) rolling actions for every t ∈ R_G; Im_t and Ker_t |
| 0.28 | RestrictionSpacesOfStations §2.9 | yes (head) | yes | (a) free bars: dim = Bm, Ker_t = Im_(B−t); (c) Nakayama |
| 0.28 | RestrictionSpacesOfStations §2.10 | yes (head) | yes | (a), (c) freeness of kernels and images of maps on free bars |
| 0.28 | RestrictionSpacesOfStations §3.11 | yes (head) | yes | (b) radial views and slices; (c) their projector laws |
| 0.28 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | idem |
| 0.28 | RestrictionSpacesOfStationsPartII §1.6 | yes (head) | yes | idem |
| 0.28 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | idem |
| 0.28 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | idem |
| 0.28 | RestrictionSpacesOfStationsPartII §3.14 | yes (head) | yes | DigitPage (1)–(13); (1)–(3), (6), (12), (13) as the routes use them |
| 0.28 | RestrictionSpacesOfStationsPartII §3.15 | yes (head) | yes | LensPage (1)–(12); (1), (3)–(6), (10)–(12) as the routes use them |
| 0.28 | RestrictionSpacesOfStationsPartII §5.20 | yes (head) | yes | idem |
| 0.28 | RestrictionSpacesOfStationsPartIII §1.6 | yes (head) | yes | idem |
| 0.28 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | idem |
| 0.28 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 0.28 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (design) | yes | (a) shares of arcs; (c) Slim; (d) Near, Hatch, ListB, Board, Sit, and that the conditions of the rebased sheets give them, hence those of z |
| 0.28 | RestrictionToSynchronizedIntervalsPartV §2.8 | yes (design) | yes | (f) the exact balance on arcs; arcs keep bind |
| 0.28 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | idem |
| 0.28 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes (design) | yes | (a) tight intervals; (b) tightening; (c) reeds; (d) for synchronised cuts |
| 0.29 | HyperfiniteLengthCategories §4.9 | yes (design) | yes | spaces, laws, plots and legal elements |
| 0.29 | HyperfiniteLengthCategories §4.11 | yes (design) | yes | idem |
| 0.29 | HyperfiniteLengthCategoriesPartII §2.7 | yes (design) | yes | (d) small types |
| 0.29 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | idem |
| 0.29 | HyperfiniteLengthCategoriesPartIII §4.15 | yes (design) | yes | hyperfinite products, eval_i, pi and the tuple map Πf |
| 0.29 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | idem |
| 0.29 | RestrictionSpacesOfStationsPartII §1.6 | yes (head) | yes | idem |
| 0.29 | RestrictionSpacesOfStationsPartII §2.7 | yes (head) | yes | (a) the 27 operations of a printing; (b) Flies, Sub, ver, changeY, powY, Pairing (s, t live, p in the menu, k > 0, t.a = p^k·s.a, t.b = p^k·s.b) |
| 0.29 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 0.29 | RestrictionSpacesOfStationsPartIII §2.13 | yes (head) | yes | (a) rolling families; (b) soundness; (c) gain law; (d) mesh law (1)–(6); (e) upgrade; (f) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (design) | yes | idem |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.14 | yes (design) | yes | idem |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (design) | yes | a sector is lo ≤ hi; obj(s) = hi/lo; up and down |
| 1.1 | RestrictionSpacesOfStationsPartII §1.4 | yes (head) | yes | (b) liners, sheets, den₂, films and windows; (c) V₂ and Vy free of mass dim V(x) |
| 1.1 | RestrictionSpacesOfStationsPartII §2.7 | yes (head) | yes | idem |
| 1.1 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | idem |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 1.1 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | (a) restriction and push-forward; (b) products; (c) many targets; (d) stitches, sheets and anchors |
| 1.1 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | idem |
| 1.2 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | idem |
| 1.2 | RestrictionSpacesOfStationsPartII §1.4 | yes (head) | yes | idem |
| 1.2 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | idem |
| 1.2 | RestrictionSpacesOfStationsPartII §5.20 | yes (head) | yes | idem |
| 1.2 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | idem |
| 1.2 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 1.2 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | idem |
| 1.2 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | (a) mounting ported maps; (b) rolls, free quotients and wraps under descent |
| 1.2 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (design) | yes | idem |
| 1.2 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | idem |
| 1.3 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | idem |
| 1.3 | RestrictionSpacesOfStationsPartII §2.7 | yes (head) | yes | idem |
| 1.3 | RestrictionSpacesOfStationsPartII §3.10 | yes (head) | yes | idem |
| 1.3 | RestrictionSpacesOfStationsPartII §3.15 | yes (head) | yes | idem |
| 1.3 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | idem |
| 1.3 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | idem |
| 1.4 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | idem |
| 1.4 | RestrictionSpacesOfStationsPartII §5.20 | yes (head) | yes | idem |
| 1.4 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 1.4 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | (a) uniqueness, sums, composites; (b) image, range and kernel rules; (c) injective, stable and projector cases; (d) the descended map |
| 1.4 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | idem |
| 1.4 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (design) | yes | idem |
| 1.4 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | idem |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | idem |
| 1.5 | RestrictionSpacesOfStationsPartII §2.7 | yes (head) | yes | idem |
| 1.5 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | idem |
| 1.5 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | idem |
| 1.5 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (design) | yes | idem |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | idem |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §2.8 | yes (design) | yes | idem |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | idem |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes (design) | yes | idem |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | yes (design) | yes | idem |
| 2.6 | RestrictionSpacesOfStations §5.17 | yes (head) | yes | idem |
| 2.6 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | idem |
| 2.6 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | idem |
| 2.6 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | idem |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | idem |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §1.1 | yes (design) | yes | (c) relations presenting U/L; dim r(D) and the leakage form |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | idem |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | idem |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (design) | yes | idem |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | idem |
| 2.7 | HyperfiniteLengthCategoriesPartII §4.12 | yes (design) | yes | (b) residue sums over light sets and small types |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.13 | yes (design) | yes | idem |
| 2.7 | HyperfiniteLengthCategoriesPartIII §4.17 | yes (design) | yes | weights; (c) dim is a weight; (d) dim Π_i A_i = Σ_i dim A_i |
| 2.7 | RestrictionSpacesOfStations §3.11 | yes (head) | yes | idem |
| 2.7 | RestrictionSpacesOfStationsPartII §3.9 | yes (head) | yes | idem |
| 2.7 | RestrictionSpacesOfStationsPartIII §1.5 | yes (head) | yes | idem |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | idem |
| 2.7 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 2.7 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | idem |
| 2.7 | RestrictionToSynchronizedIntervalsPartV §1.5 | yes (design) | yes | (a) joins of reductions (the hem rule); (b) the balance of cold evaluations |
| 2.7 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes (design) | yes | idem |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | idem |
| 2.8 | RestrictionSpacesOfStations §2.8 | yes (head) | yes | idem |
| 2.8 | RestrictionSpacesOfStations §2.9 | yes (head) | yes | idem |
| 2.8 | RestrictionSpacesOfStationsPartII §3.10 | yes (head) | yes | idem |
| 2.8 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | idem |
| 2.8 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | idem |
| 2.8 | RestrictionSpacesOfStationsPartII §5.20 | yes (head) | yes | idem |
| 2.8 | RestrictionSpacesOfStationsPartIII §1.6 | yes (head) | yes | idem |
| 2.8 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 2.8 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | idem |
| 2.8 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | idem |
| 2.9 | RestrictionSpacesOfStations §2.9 | yes (head) | yes | idem |
| 2.9 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | idem |
| 2.9 | RestrictionSpacesOfStationsPartII §1.6 | yes (head) | yes | idem |
| 2.9 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | idem |
| 2.9 | RestrictionToSynchronizedIntervalsPartV §1.1 | yes (design) | yes | idem |
| 2.9 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | idem |
| 2.10 | RestrictionSpacesOfStations §2.9 | yes (head) | yes | idem |
| 2.10 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | idem |
| 2.10 | RestrictionSpacesOfStationsPartIII §1.6 | yes (head) | yes | idem |
| 2.10 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 2.10 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | idem |
| 2.10 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | idem |
| 2.10 | RestrictionToSynchronizedIntervalsPartV §2.10 | yes (design) | yes | idem |
| 2.11 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | idem |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | idem |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | idem |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §1.5 | yes (design) | yes | idem |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | idem |
| 2.12 | RestrictionSpacesOfStations §2.10 | yes (head) | yes | idem |
| 2.12 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | idem |
| 2.12 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | idem |
| 2.12 | RestrictionSpacesOfStationsPartII §5.19 | yes (head) | yes | idem |
| 2.12 | RestrictionSpacesOfStationsPartII §5.20 | yes (head) | yes | idem |
| 2.12 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 2.12 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 2.12 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | idem |
| 2.12 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (design) | yes | idem |
| 2.12 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | idem |
| 2.13 | RestrictionSpacesOfStationsPartII §3.12 | yes (head) | yes | idem |
| 2.13 | RestrictionSpacesOfStationsPartII §3.13 | yes (head) | yes | idem |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | idem |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §1.5 | yes (design) | yes | idem |
| 2.14 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | idem |
| 2.14 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | idem |
| 2.14 | RestrictionSpacesOfStationsPartII §1.6 | yes (head) | yes | idem |
| 2.14 | RestrictionSpacesOfStationsPartII §3.15 | yes (head) | yes | idem |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 2.15 | RestrictionSpacesOfStationsPartII §3.11 | yes (head) | yes | idem |
| 2.15 | RestrictionSpacesOfStationsPartII §3.14 | yes (head) | yes | idem |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §1.4 | yes (design) | yes | idem |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §2.6 | yes (design) | yes | idem |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | idem |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | idem |
| 2.16 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | idem |
| 2.16 | HyperfiniteLengthCategoriesPartIII §3.13 | yes (design) | yes | idem |
| 2.16 | RestrictionSpacesOfStations §1.7 | yes (head) | yes | (b) 1 ≤ K0 ≼ 1; (c) the settings: scales G ≤ sharp, h, r, u, bar with 1 ≺_v(u) bar, n and T |
| 2.16 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | idem |
| 2.16 | RestrictionSpacesOfStationsPartIII §2.11 | yes (head) | yes | GoodCut (1)–(8), Total (1)–(4), Bounded (1)–(6), limit and MeshSale |
| 2.16 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 3.17 | HyperfiniteLengthCategoriesPartIII §2.7 | yes (design) | yes | idem |
| 3.17 | HyperfiniteLengthCategoriesPartIII §3.9 | yes (design) | yes | idem |
| 3.17 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | idem |
| 3.17 | RestrictionSpacesOfStationsPartII §5.19 | yes (head) | yes | idem |
| 3.17 | RestrictionSpacesOfStationsPartIII §2.7 | yes (head) | yes | (c) grid actions: strut(M)(den) ≤ den and the scope rule |
| 3.17 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | idem |
| 3.17 | RestrictionSpacesOfStationsPartIII §2.11 | yes (head) | yes | idem |
| 3.17 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 3.17 | RestrictionToSynchronizedIntervalsPartV §1.1 | yes (design) | yes | idem |
| 3.17 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 3.17 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | idem |
| 3.17 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | idem |
| 3.17 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | idem |
| 3.18 | HyperfiniteLengthCategoriesPartIII §2.8 | yes (design) | yes | idem |
| 3.18 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | idem |
| 3.18 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | idem |
| 3.18 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | idem |
| 3.18 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 3.18 | RestrictionToSynchronizedIntervalsPartV §1.1 | yes (design) | yes | idem |
| 3.18 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 4.19 | HyperfiniteLengthCategoriesPartIII §2.7 | yes (design) | yes | idem |
| 4.19 | HyperfiniteLengthCategoriesPartIII §2.8 | yes (design) | yes | idem |
| 4.19 | HyperfiniteLengthCategoriesPartIII §3.14 | yes (design) | yes | idem |
| 4.19 | RestrictionSpacesOfStations §5.17 | yes (head) | yes | idem |
| 4.19 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | idem |
| 4.19 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | idem |
| 4.19 | RestrictionSpacesOfStationsPartII §1.4 | yes (head) | yes | idem |
| 4.19 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | idem |
| 4.19 | RestrictionSpacesOfStationsPartII §3.9 | yes (head) | yes | idem |
| 4.19 | RestrictionSpacesOfStationsPartII §5.19 | yes (head) | yes | idem |
| 4.19 | RestrictionSpacesOfStationsPartIII §1.1 | yes (head) | yes | (a) scalar(x) is Full if x ≠ 0 |
| 4.19 | RestrictionSpacesOfStationsPartIII §1.4 | yes (head) | yes | idem |
| 4.19 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | idem |
| 4.19 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 4.19 | RestrictionToSynchronizedIntervalsPartV §1.5 | yes (design) | yes | idem |
| 4.19 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | idem |
| 4.19 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (design) | yes | idem |
| 4.20 | HyperfiniteLengthCategoriesPartIII §3.10 | yes (design) | yes | idem |
| 4.20 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (design) | yes | idem |
| 4.20 | HyperfiniteLengthCategoriesPartIII §4.17 | yes (design) | yes | idem |
| 4.20 | RestrictionSpacesOfStations §5.17 | yes (head) | yes | idem |
| 4.20 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | idem |
| 4.20 | RestrictionSpacesOfStationsPartIII §1.5 | yes (head) | yes | idem |
| 4.20 | RestrictionSpacesOfStationsPartIII §2.8 | yes (head) | yes | emitCols as copair(−copi_i(br∘ev), ev); bills |
| 4.20 | RestrictionSpacesOfStationsPartIII §2.9 | yes (head) | yes | Quota, quoteMesh, quotes, floor, clients, bought, target, cashBound, carts, costCart, saturated, quote sheets, nets; (e); the Check that clients exist |
| 4.20 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (design) | yes | idem |
| 4.20 | VerticalFluxReduction §2.3 | yes (design) | yes | spellings exist for id, 0, fst, snd, composites, pairings, sums, differences, products, eval_i, single_i, copi |
| 4.21 | HyperfiniteLengthCategories §2.5 | yes (design) | yes | idem |
| 4.21 | HyperfiniteLengthCategoriesPartII §5.14 | yes (design) | yes | Slack_i with SlackS_i = of(Slack_i); Ej_j with EjS_j = of(Ej_j); their order |
| 4.21 | RestrictionSpacesOfStations §1.6 | yes (head) | yes | idem |
| 4.21 | RestrictionSpacesOfStations §1.7 | yes (head) | yes | idem |
| 4.21 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | idem |
| 4.21 | RestrictionSpacesOfStationsPartIII §2.9 | yes (head) | yes | idem |
| 4.21 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 4.21 | RestrictionSpacesOfStationsPartIII §2.13 | yes (head) | yes | idem |
| 4.22 | HyperfiniteLengthCategoriesPartII §1.1 | yes (design) | yes | idem |
| 4.22 | HyperfiniteLengthCategoriesPartII §2.6 | yes (design) | yes | idem |
| 4.22 | HyperfiniteLengthCategoriesPartII §5.14 | yes (design) | yes | idem |
| 4.22 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | idem |
| 4.22 | RestrictionSpacesOfStationsPartIII §2.9 | yes (head) | yes | idem |
| 4.22 | RestrictionSpacesOfStationsPartIII §2.10 | yes (head) | yes | idem |
| 4.22 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 4.22 | RestrictionSpacesOfStationsPartIII §2.13 | yes (head) | yes | idem |
| 4.23 | HyperfiniteLengthCategoriesPartII §1.1 | yes (design) | yes | idem |
| 4.23 | HyperfiniteLengthCategoriesPartII §5.14 | yes (design) | yes | idem |
| 4.23 | HyperfiniteLengthCategoriesPartIII §4.15 | yes (design) | yes | idem |
| 4.23 | HyperfiniteLengthCategoriesPartIII §4.16 | yes (design) | yes | codiag, hyperfinite sums and copi, single_i |
| 4.23 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | idem |
| 4.23 | RestrictionSpacesOfStationsPartIII §1.4 | yes (head) | yes | idem |
| 4.23 | RestrictionSpacesOfStationsPartIII §2.9 | yes (head) | yes | idem |
| 4.23 | RestrictionSpacesOfStationsPartIII §2.11 | yes (head) | yes | idem |
| 4.23 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 4.23 | RestrictionSpacesOfStationsPartIII §2.13 | yes (head) | yes | idem |
| 4.23 | RestrictionToSynchronizedIntervalsPartV §1.1 | yes (design) | yes | idem |
| 4.23 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (design) | yes | idem |
| 4.23 | RestrictionToSynchronizedIntervalsPartV §1.3 | yes (design) | yes | idem |
| 4.23 | VerticalFluxReduction §2.3 | yes (design) | yes | idem |
| 4.24 | HyperfiniteLengthCategoriesPartII §1.1 | yes (design) | yes | idem |
| 4.24 | HyperfiniteLengthCategoriesPartII §1.2 | yes (design) | yes | idem |
| 4.24 | HyperfiniteLengthCategoriesPartII §5.14 | yes (design) | yes | idem |
| 4.24 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | idem |
| 4.24 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | idem |
| 4.24 | RestrictionSpacesOfStationsPartII §3.13 | yes (head) | yes | idem |
| 4.24 | RestrictionSpacesOfStationsPartIII §1.5 | yes (head) | yes | idem |
| 4.24 | RestrictionSpacesOfStationsPartIII §2.9 | yes (head) | yes | idem |
| 4.24 | RestrictionSpacesOfStationsPartIII §2.11 | yes (head) | yes | idem |
| 4.24 | RestrictionSpacesOfStationsPartIII §2.13 | yes (head) | yes | idem |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.12 | yes (head) | yes | idem |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.13 | yes (head) | yes | idem |

## Dependency and section checks

The dependency check, on the README against the merge order, prints:

    depcheck: 174 roadmaps, 1020 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The section check prints:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against 9a87dd4de362 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Every cross-roadmap citation on a needs line and in a Dependencies paragraph carries the roadmap's full name and a section sign; no shorthand for another roadmap stands there.

## Verified sound

Counts: 0 declarations in `Suggested.lean` and its whole docstring read; 29 README targets read (0.26–0.29, 1.1–1.5, 2.6–2.16, 3.17–3.18, 4.19–4.24, 5.25), every line of the README; 12 manuscript locators verified; 52 Checks and 5 convention witnesses evaluated; 299 supplier citations resolved in 74 sections; 14 Mathlib and Tau Ceti names opened at the pins.

- **Truth as stated.** The table above; no instance refutes a statement, and no Check is false, vacuous or a restatement.
- **Supplier additions.** The package adds nothing to another roadmap: the four planned statements are the four sections of Layer 0, each saying where it belongs (RestrictionToSynchronizedIntervalsPartIV Layer 3, RestrictionToSynchronizedIntervalsPartVI Layers 1 and 2, RestrictionToSynchronizedIntervalsPartII Layer 4); the record of additions has one entry per planned statement, with this roadmap as supplier, and the plan's four entries match them. Those three parts are filed targets on the board with no design and no place in the merge order; their filed texts carry the layer titles and the section numbers (Part VI §§1–3, 6, 10–17; Part IV §§7–8; Part II §12) that the Conventions give. No `gap:` token and no "must provide" line anywhere.
- **Ownership.** A search of the open roadmaps and of main for the sound scan, liftBill and the rebased plates finds only RestrictionSpacesOfStationsPartII and RestrictionSpacesOfStationsPartIII, which state the contracts and are cited for them. The Scope names RestrictionSpacesOfStationsPartVI and InterpolationAtRetainedPlacesPartIII and PartIV as proving pages for other plates, and uses none of them; the last is later in the merge order and is not a supplier.
- **Library names at the pins.** `Nat.floor_le` (Mathlib/Algebra/Order/Floor/Semiring.lean), `Int.natCast_floor_eq_floor` and `Int.abs_sub_lt_one_of_floor_eq_floor` (Mathlib/Algebra/Order/Floor/Ring.lean), `Real.log_two_gt_d9`, `Real.log_le_sub_one_of_pos`, `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ` (Mathlib/LinearAlgebra/Quotient/Basic.lean), `LinearMap.finrank_range_add_finrank_ker`, `Module.length_eq_add_of_exact`; `TauCeti.SubquotientPresentation` with `MapsTo` and `mapInduced`, `CategoryTheory.length_eq_add_of_shortExact`: all in the files named.
- **Sources.** OAI26TSF: Definition 16.12 and Theorem 16.13 on printed p. 443 (OAI26TSF lines 22089 and 22096, with the hypothesis that the primes of the menu are uniformly moderate), Definition 18.2 and Proposition 18.3 on p. 477 (lines 23806 and 23822), Definition 18.9 on p. 489 (line 24496; "wrapper" is the manuscript's word), Theorem 18.10 on p. 490 (line 24504). OAI26BSD: Definition 3.39 and Theorem 3.40 on p. 56 (lines 2739 and 2746), the block elimination on p. 57 (line 2797), Theorem 3.80 on p. 102 (line 5046) with the restriction to an interval on p. 103 (line 5093), Definition 3.81 on p. 104 (line 5155). OAI26lib: RB/Roll.lean read whole (roll, roll_sound, roll_soundScan at OAI26lib lines 26–46); RB/MM.lean, RB/Sky.lean and RB/Upgrade.lean read whole and compared with 0.26, 0.27(g)–(h) and 4.24; the declarations fee_bound and total (RB/Total.lean), Watered.gainLaw (RB/Gain.lean), MeshParameters.law (RB/Mesh.lean) and current (RB/Current.lean) opened: same hypotheses and conclusions as the README, the README's form for every air being its own, as it says.
- **Wording.** The six comparisons with the manuscripts and the eight library statements share no sentence with their sources; the library's docstrings are one line each and are not reproduced.
- **Policy.** The pull request changes only the package folder (README, Lean file, record of additions, metadata, manifest and three reports). No pull-request number, machine path, extraction line, `lemma`, `set_option`, algorithm or process narrative in the README, the Lean file or the manifest. Every target has a locator.
- **Filed text.** Compared with the filed text of board issue 42333: its opening paragraphs (scope, pages of the rebased trial, standing hypotheses, statuses and classification, owned elsewhere, notation), its §§1–25 and its paragraph on the manuscripts; statements, hypotheses, constants and statuses are carried. Reworded only: Wraps is Pairs, relations are traces, slices are proj, seat(c) is address(c). The rows `corrected: F03` and `corrected: F04` of the second review of the package (the hypothesis of uniformly moderate primes in the comparison with Theorem 16.13; the client of §21(a) and the zero cut of §18(c) cited to the Checks of RestrictionSpacesOfStationsPartIII §§2.9 and 2.10) agree with the manuscript and with that roadmap. The citation for clauses (5) and (6) of the mesh law follows them to RestrictionSpacesOfStationsPartIII §2.13(f), where they are stated. §12(b) and §13(c), filed for the air that Rooted provides, hold here for every air with the air page, that one among them. The two repairs of round 1 changed routes and one hypothesis of 0.27(g), a Layer 0 section that is not a filed section of this roadmap; the filed route of §12(a) is carried with the parameters of each claim now said. The Summary names the end goals of the filed text.

Filed text: 25 sections compared (with the opening paragraphs and the paragraph on the manuscripts); departures: none

## Not verifiable

- The T2 routes name the steps of the collection's proofs. I compared statements, hypotheses and the order of steps with the library files named above and recomputed what a route writes out; I did not follow the library's proofs step by step, and nothing was built.
- Seven suppliers (HyperfiniteLengthCategories and its Parts II, III and VI, VerticalFluxReduction, RestrictionToSynchronizedIntervalsPartIII, RestrictionToSynchronizedIntervalsPartV) exist as accepted designs on the board, not as packaged text; their section ids and statements can still change when they are packaged.
- RestrictionToSynchronizedIntervalsPartVIII, the consumer, and Parts II, IV and VI, where Layer 0 belongs, are filed targets only; their filed texts were opened for the section numbers and layer titles, nothing more.
- Of the formal library, the files of Layer 0 other than RB/MM.lean and RB/Sky.lean, and the files of Layers 1–3 other than RB/Total.lean and RB/Current.lean, were not reopened in this round; round 1 verified their declaration names.
- The file of the Lean core library named for `Nat.mod_eq_of_lt` was not opened.

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- Licence: the three sources are machine-written, unrefereed texts of the repository openai/math (Apache-2.0, the copyright placeholder not filled in, as the filed text reports); `Suggested.lean` declares nothing, so no formalisation is reused.
- Arrangement: sections 1.1–5.25 correspond one to one, in import order, to the thirty files of the library's Rebase folder, as the filed text of board issue 42333 fixes them; stated as a fact, not raised as a finding.
- Suppliers: seven of the eleven supplier roadmaps exist only as accepted designs on the board, and Layer 0 restates what three filed parts of the family will own; both are as the accepted plan has them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ca03696041fa294abf97b0d2920bff576d1a79a4", "job": "RT-RestrictionToSynchronizedIntervalsPartVII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
