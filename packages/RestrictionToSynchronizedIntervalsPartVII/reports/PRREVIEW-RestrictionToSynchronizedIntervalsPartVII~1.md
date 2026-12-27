# Review of RestrictionToSynchronizedIntervalsPartVII (pull request #9545 at 5e421fd)
**Verdict:** accepted

**Summary.** Accepted, with no findings. Every sampled statement agrees with the declaration it cites in the collection's Rebase library at commit 25d68c0. Every Check and numeric clause I recomputed holds, and every cited section of the supplier roadmaps exists and covers its use. There are three small corrections, none blocking. The description gets the prerequisites wrong and its merge order omits RestrictionToSynchronizedIntervalsPartVI. The needs lines still cite that roadmap without section ids, although it is now an open pull request. The status paragraph credits the library with the "every air" form of 2.12–2.13, which the library states only for its chosen air. There is one format note. One fact about the source's arrangement is listed for the human reviewers.

## C01 — The description says that every roadmap the README names off main is a consumer, but seven of its suppliers are off main, and its merge order omits one of them

A maintainer who merges in the stated order would land this roadmap before RestrictionToSynchronizedIntervalsPartVI. That would leave thirteen sections citing a roadmap that is not on main. The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." In fact no supplier of this README is on main. Seven suppliers are prerequisites that appear neither on main nor in the generated merge-order block:

- HyperfiniteLengthCategories and its Parts II, III and VI;
- VerticalFluxReduction;
- RestrictionToSynchronizedIntervalsPartII;
- RestrictionToSynchronizedIntervalsPartVI.

The needs lines of 1.1, 1.3, 1.5, 2.8–2.10, 2.12–2.15, 3.18, 4.19 and 4.23 cite RestrictionToSynchronizedIntervalsPartVI. It is open as #9546, yet the merge-order block ends at #9491 (RestrictionToSynchronizedIntervalsPartV). The six others have no pull request yet; they come earlier in the board's merge order.

A sentence that would be right: "None of the suppliers is on main. Besides the pull requests listed below, RestrictionToSynchronizedIntervalsPartVI (#9546) must merge first. So must HyperfiniteLengthCategories and its Parts II, III and VI, VerticalFluxReduction and RestrictionToSynchronizedIntervalsPartII, which have no pull request yet. RestrictionToSynchronizedIntervalsPartVIII and the three end-goal roadmaps are consumers." Add #9546 to the merge order, after #9491.

## C02 — RestrictionToSynchronizedIntervalsPartVI is now an open pull request, but the needs lines still name it without section ids

The Conventions (line 51) say that RestrictionToSynchronizedIntervalsPartVI is "named without ids" on the needs lines. That rule was meant for suppliers that exist only on the board. RestrictionToSynchronizedIntervalsPartVI now has a head (#9546), so the reason no longer applies. As a result, the project's section check does not read the roadmap's citations of that part. On this head it read RestrictionSpacesOfStations and its Parts II and III, and Parts IV and V of this family, and not Part VI. Its section-level edges exist only in the Dependencies paragraphs.

Every Part VI id that the Dependencies list exists at #9546's head and states what is used (table under Verified sound). The repair is therefore mechanical:

- On the needs lines of the thirteen sections named in C01, write the Part VI sections with the section sign, for example "RestrictionToSynchronizedIntervalsPartVI §2.15" on 1.1 and "RestrictionToSynchronizedIntervalsPartVI §§1.10, 2.12 and 2.16" on 2.8.
- Drop RestrictionToSynchronizedIntervalsPartVI from the Conventions sentence, which then speaks of six roadmaps.

## C03 — The status paragraph credits the library with the "every air" form of 2.12(a)–(b) and 2.13(c)–(d), which the library states only for its chosen air

The Statuses paragraph (line 88) says that every theorem outside the listed clauses "has a declaration with a closed term in the files its section names". The paragraph on the air (line 55) states 2.12(a)–(b) and 2.13(c)–(d) for every air ω with AirPage(ω). The library proves them only for the air it fixes:

- RB/Tide.lean, `sends_air` and `pour_air`, take `z.air.fly₂`, and `raise` concludes `z.Sky`;
- RB/Shade.lean, `clear_shadow`, takes `z.air.fly₂`.

The general form follows by the same routes, which use the air only through AirPage(ω). So the mathematics stands; only the attribution is wrong. Add "the forms of 2.12(a)–(b) and 2.13(c)–(d) for every air with the air page (the library states them for its chosen air)" to the paragraph's list of what is "Written here, and not the collection's". RestrictionToSynchronizedIntervalsPartVI's own sources paragraph says the same of its clauses.

## N01 — Two slips in the description's prose

"Its end goal is three arithmetic results that the source collection's formal proofs reach from named inputs:" ends in a colon with no list after it. Either restore the three results or end the sentence. "The targeted Lake build succeeds with `sorry` as the only warning" should read "with no warning", because the file declares nothing.

## Verified sound

| statement | instances tried | values computed (README side; other side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1(c)–(d) | L = U; s not live with a > 0 | L = U: dim knot(U) − dim knot(U) = 0. Not live: window has dim B·a·res(clamp μ_s) > 0; empty quotient 0 | RB/Tablet.lean yTab takes the window with the zero trace; Check right | none |
| 1.2(a) | slim x; x = 2·ledge | zone restrict(L, x) = (U ⊓ v(x)) ⊓ L, v′(x) = (U ⊓ v(x)) ⊔ L; at 2·ledge a·res(ledge) against 2a·res(ledge) | RB/Slit.lean ax uses both Slim bounds; frame needs slim | none |
| 1.3 | reflexive sight | Pairing(s, t, p, k) gives Sight(s, t, s, t, p) with the same k; library Sight is the same existential | agrees | none |
| 1.4 and Checks | B = 2, a = 1, res μ_s = 1 | Im_(B/2)(Y₂′) has dim 3 = (3/4)·4, cost′(canon) = 0; factor 1/2 gives 1; ends +1, −3 | RB/Basin.lean flood uses 3/4; allot_eq needs Seat, Valid of z_b | none |
| 1.5 | count; table of conditions | 3+4+4+3+2+4 = 20, +7 = 27 as in RestrictionSpacesOfStationsPartII §2.7(a); cut′ guard Has p, Slim x, Slim y, Near(y, x) | RB/Etch.lean agrees row by row | none |
| 2.6 (SectionPage) | x = 1; x = 2·ledge | dim V′(1) = a·res 1 = a; dim V′(2·ledge) = a·res(ledge) ≤ a·B | holds | none |
| 2.8(a) Check | ℤ/p⁴, S = pX, T = X, B = 2 | dim Z − dim range g = 2 − 1 = 1 = 4 − 3; a² ≡ p mod p⁴ has no solution | correctly labelled an illustration | none |
| 2.9(b) and Check | Seat e ≥ 0, m = canon | cost′(twist(canon, e)) = −a·res(fare·ν) ≤ 0; range dim Baμ − a·res(fare·ν); reversed sign exceeds dim Y′ = Baμ | RB/Calibration.lean positive has the same sign; basin_dim has c₀ | none |
| 2.10(a) | τ = 0; τ ≥ B | down(Y) = Y′; both sides 0 from time B | RB/Suffix.lean rollY for every d; pow_down for Seats of z | none |
| 2.11(a) Check | wide x | dim ker ev′ = a(res x − res μ_s); times 2B equals dim V₂′ − dim Y₂′ = 2Ba·res x − 2Ba·res μ_s | consistent; RB/Spout.lean scope same hypotheses | none |
| 2.12(c) | t = s | B·(a·res μ_s − a·res μ_s) = 0, res₂′(s, s, p) = id | RB/Tide.lean coast is the same formula | none |
| 2.12(a)–(b), 2.13(c)–(d) | air ω against the library's air | README: every ω with AirPage(ω); RB/Tide.lean sends_air, RB/Shade.lean clear_shadow: z.air only | true by the same routes; attribution | C03 |
| 2.13(a)–(b) | −f = 0 − f; hypotheses | Sends.neg; sends_row needs z_b-live s, z_b-wide x, y, CheapB of z_b | agrees | none |
| 2.14(a) Check | k², L₀ = K₀ = ke₁, f(e₂) = e₁, E = ke₂ | left side k²/ke₁ (dim 1), right side 0; K₀ ⊓ f(E) = ke₁ not in f(L₀ ⊓ E) = 0 | hypothesis needed; Sends.kernel_within same | none |
| 2.14(c) | Pairing, fare ≤ (s.t − t.t/p^k)·log p | load ≤ s.t + 2ε as log p > 1/2; s.t moderate at d | RB/Glass.lean hi_safe for plain plates, Rooted omitted | none |
| 2.15(a)–(c) | α ≲ x ≲ w | α ≲ w; RB/FullRead.lean: widths of z_b, ≲ and ≈ at z_b's sharp, h moderate at G | agrees | none |
| 2.16(a), (c) | (a, μ, B, T) = (1,1,1,0), (1,½,1,0), (1,½,1,1), (1,1,2,0), (1,1,2,4) | 3/2 > 1 (2μ > B, excluded); 3/4 ≤ 1; 1/4 ≤ 1; 3 ≤ 4; 1 ≤ 4 | 2μ ≤ B needed and sufficient here; RB/Total.lean fee_bound | none |
| 3.18(a) Check | k², f first coordinate, U₀ = ke₁; U₀ = ke₂ | bound 1 = rank f′; bound 0 with f′ forced 0 | RB/Current.lean rank_stripe same | none |
| 3.18(c) | mass L = 2/7, mass U = 5/7, unit 1 | 2/7 + 3/7 + 2/7 = 1; library fill: spans chosen before s, p, Y, f | quantifier order matches | none |
| 4.20(a)–(c), (f) | w = dim; f = g with i = id | dim gives equality by rank–nullity; f = g: sides equal, correction 0 | RB/Segment.lean segment_rule: f(B) = U, L ≤ U | none |
| 4.21(b), (f) | (N, M, x, y) = (2, 5, 0.3, 0.45), (2, 4, 0, 2) | floors 0, 0 and 0.15 < 0.5; 0 ≡ 4 mod 4 and 2 > 0.5 | M > N² needed | none |
| 4.21(g), (h), (d) | N = 64, 2; band (1, 2), t = 1 | 2.309·10¹⁸ ≤ 7.379·10¹⁹; 6250 > 2048; ν = ½, μν = 0.3466 ≤ 2·self = 1.0597 | holds | none |
| 4.21(e)(3) | K0 = 10⁹ | μν + K0·self·(10⁻⁸ − 10⁻⁶) ≤ 2·self − 990·self < 0, self > 0 for clients | holds | none |
| 4.22(a)–(b) | b = (⊥, top); b = (U, U) | a = unit attained; gain = 0; library gainLaw takes Watered and Quota small | holds; Quota small for rooted plates | none |
| 4.23(d), (e) | k² example; target = K0·self/100 | f⁻¹(ke₁) = k², descent = ker f′; floor + 50·target = (c.y − μ)ν + K0·self/2 ≤ limit(c) | holds | none |
| 4.23(g) | the clause of MeshSale | (f) then (d) at v = height MM′ and unit a; minting gives a > 0, 1 ≼ val a | matches RestrictionSpacesOfStationsPartIII §2.13(b) (price) | none |
| 4.24(b), (e) | N = 100, x = 1, u = 1.01, α + γ = ½, y = 1.51, v = 1.58, ε = 0.01; no shift | 1.52 ≤ 1.58; without 8/N, u + ε = x + 2/N > x − 1/N = v | shift needed | none |
| 4.24(c)–(d) | hypotheses against the library | Net.fills: G, sharp, roomy false, live, wide, 1 ≼ μ_s; upgrade adds Pages and unit 1 | RB/Upgrade.lean agrees | none |
| 5.25 | b = (U, U) | fluency(z_b) = 0, spread 0; amounts of (⊥, U), (U, top) sum to unit | RB/Roll.lean roll_sound, roll_soundScan under Rooted | none |

- Source locators checked against the text: 24 files of OAI26lib's Rebase folder at 25d68c0 (the sample plus 2.16, 3.18, 4.19, 4.21 and 5.25), none containing `sorry` or an axiom; 13 manuscript locators (OAI26BSD pp. 56, 102–104; OAI26TSF pp. 443, 477, 489–490).
- Library declarations opened at the pins: Mathlib `Nat.floor_le`, `Int.natCast_floor_eq_floor`, `Int.abs_sub_lt_one_of_floor_eq_floor`, `Real.log_two_gt_d9`, `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ`, `LinearMap.finrank_range_add_finrank_ker`, `Module.length_eq_add_of_exact`; Tau Ceti `TauCeti.SubquotientPresentation` with `MapsTo` and `mapInduced`, `CategoryTheory.length_eq_add_of_shortExact`. Neither library has a length category at a scale (Tau Ceti's HaradaSai file means classical finite length).
- Cross-roadmap citations resolved: 114 section-to-roadmap groups across 12 suppliers (table below). Every id exists. RestrictionToSynchronizedIntervalsPartVI, PartIV and PartV were read clause by clause at their heads.
- Automatic checks on this head all passed, and passed again when rerun here. Dependency check: `depcheck: 177 roadmaps, 1059 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 0ae314757956`, having read RestrictionSpacesOfStationsPartII, PartIII, RestrictionToSynchronizedIntervalsPartV, RestrictionSpacesOfStations and RestrictionToSynchronizedIntervalsPartIV at their heads.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing, so no `#check` comparison was possible; the docstring's four non-statable headlines match the Summary.
- Filed text: 25 sections and the six opening paragraphs of board issue 42333 compared; departures: none. The zero cut in 3.18(c) cites RestrictionSpacesOfStationsPartIII after an earlier finding (F04); 4.21(a) is cited from its owner; the first comparison item is corrected after F03.
- Metadata: topic math.NT with `core = true`, consistent with what the roadmap builds.

Downstream use: roll(z) sound and passing the sound scan (5.25(b)–(c), for RestrictionToSynchronizedIntervalsPartVIII), 9 clauses: rooted z → RestrictionSpacesOfStationsPartIII §2.12(b); spans → its §2.12(d); rolling family data → its §2.13(a) with 1.5, 2.6–2.16, 3.17(a); bounded → 3.17(b); cuts → 3.17(d); price → 4.23(g); sound scan → RestrictionToSynchronizedIntervalsPartII §4.12(b); spans b⁻, b⁺ → 3.18(c) with RestrictionSpacesOfStationsPartIII §2.12(b)(3) and the Check of its §2.10; per-trial bound → 3.18(b) with fluency (RestrictionToSynchronizedIntervalsPartII §4.12(a)) and spr_b (RestrictionToSynchronizedIntervalsPartVI §2.13(b)).

Downstream use: the upgrade 4.24(d), 7 clauses: plain plates with Pages → RestrictionSpacesOfStationsPartII §§2.7, 3.16; settings G, sharp, roomy, unit → RestrictionSpacesOfStationsPartII §1.1; net → RestrictionSpacesOfStationsPartIII §2.9(d); MeshSale → its §2.11(d); PricePage → RestrictionSpacesOfStationsPartII §3.13; filling a wanted triple → 4.24(a)–(c) with peers (RestrictionToSynchronizedIntervalsPartIV §3.8(b)); MM invariance and the zero family → RestrictionToSynchronizedIntervalsPartIV §§3.7(b), 3.7(d), 3.8(c).

Downstream use: the gain law 4.22(b), 6 clauses: watered → RestrictionSpacesOfStationsPartIII §2.12(c); span and gain → its §2.12(d); client and filled cart → its §2.9; mesh law → 4.21(e); guard bounds → 4.19(e)–(f) and 4.20(e); orders of Slack_i, Ej_j → HyperfiniteLengthCategoriesPartII §5.14.

Overlap check: read RestrictionToSynchronizedIntervalsPartV, RestrictionToSynchronizedIntervalsPartVI, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartII and RestrictionToSynchronizedIntervalsPartIV; shared objects: the contracts of rebasing (stated as definitions by RestrictionSpacesOfStationsPartIII, proved here), descent and the bindings (owner RestrictionToSynchronizedIntervalsPartV), stability and lengths of bindings (owner RestrictionToSynchronizedIntervalsPartVI), masks and peers (owner RestrictionToSynchronizedIntervalsPartIV); each has one owner and this roadmap cites it. No open pull request changes this roadmap or drops an id it cites.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.14 | yes (board design) | heading subject matches |  |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.14 | yes (board design) | heading subject matches |  |
| 1.1 | RestrictionSpacesOfStationsPartIII §2.12 | yes (open head #9112) | yes |  |
| 1.1 | RestrictionSpacesOfStationsPartII §§1.4, 2.7, 3.11 | yes (open head #9230) | yes for 2.7; others by heading subject |  |
| 1.1 | RestrictionToSynchronizedIntervalsPartVI §2.15 | yes (open head #9546) | yes | glaze legal, monotone in U (Definition) |
| 1.1 | RestrictionToSynchronizedIntervalsPartV §§1.3, 2.9 | yes (open head #9491) | yes |  |
| 1.2 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open head #9112) | yes |  |
| 1.2 | RestrictionSpacesOfStationsPartII §§1.4, 3.8, 5.20 | yes (open head #9230) | heading subject matches |  |
| 1.2 | RestrictionSpacesOfStations §5.19 | yes (open head #9131) | heading subject matches |  |
| 1.2 | RestrictionToSynchronizedIntervalsPartV §§1.3, 1.4, 2.6, 2.7 | yes (open head #9491) | yes |  |
| 1.3 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head #9112) | yes |  |
| 1.3 | RestrictionSpacesOfStationsPartII §§1.2, 2.7, 3.10, 3.15 | yes (open head #9230) | yes for 2.7; others by heading subject |  |
| 1.3 | RestrictionToSynchronizedIntervalsPartVI §§1.11, 2.15 | yes (open head #9546) | yes | 1.11(d) local covariance; 2.15 glaze = lo(K) |
| 1.3 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes (open head #9491) | yes |  |
| 1.4 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open head #9112) | yes |  |
| 1.4 | RestrictionSpacesOfStationsPartII §§3.12, 5.20 | yes (open head #9230) | heading subject matches |  |
| 1.4 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 2.6, 2.9 | yes (open head #9491) | yes | 2.9(d) drip at a Seat; 1.2(d) desc |
| 1.5 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open head #9112) | yes |  |
| 1.5 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 2.7, 3.11, 3.12 | yes (open head #9230) | yes for 2.7; others by heading subject |  |
| 1.5 | RestrictionToSynchronizedIntervalsPartVI §§1.6, 1.11, 2.15 | yes (open head #9546) | yes | 1.6(c) ver₂ keeps K₂ for OK A; 2.15(e) hi(K_t) = glaze |
| 1.5 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2, 2.6, 2.7, 2.8, 2.9, 2.10 | yes (open head #9491) | yes |  |
| 1.2 (Check) | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design) | heading subject matches |  |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | yes (board design) | heading subject matches |  |
| 2.6 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open head #9112) | yes |  |
| 2.6 | RestrictionSpacesOfStationsPartII §§1.1, 3.8 | yes (open head #9230) | heading subject matches |  |
| 2.6 | RestrictionSpacesOfStations §§5.17, 5.19 | yes (open head #9131) | heading subject matches |  |
| 2.6 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2, 1.3, 1.4, 2.6, 2.7 | yes (open head #9491) | yes |  |
| 2.7 | HyperfiniteLengthCategoriesPartIII §§3.13, 4.17 | yes (board design) | heading subject matches |  |
| 2.7 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design) | heading subject matches |  |
| 2.7 | RestrictionSpacesOfStationsPartIII §§1.5, 2.10 | yes (open head #9112) | yes for 2.10; others by heading subject |  |
| 2.7 | RestrictionSpacesOfStationsPartII §3.9 | yes (open head #9230) | heading subject matches |  |
| 2.7 | RestrictionSpacesOfStations §3.11 | yes (open head #9131) | heading subject matches |  |
| 2.7 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 1.5, 2.10 | yes (open head #9491) | yes |  |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.12 | yes (board design) | heading subject matches |  |
| 2.8 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head #9112) | heading subject matches |  |
| 2.8 | RestrictionSpacesOfStationsPartII §§3.10, 3.11, 3.12, 5.20 | yes (open head #9230) | heading subject matches |  |
| 2.8 | RestrictionSpacesOfStations §§2.8, 2.9 | yes (open head #9131) | heading subject matches |  |
| 2.8 | RestrictionToSynchronizedIntervalsPartVI §§1.10, 2.12, 2.16 | yes (open head #9546) | yes | 1.10(d) Sub to twisted mode; 2.12(b) saturation; 2.16(b) half powers |
| 2.8 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.9 | yes (open head #9491) | yes |  |
| 2.9 | RestrictionSpacesOfStationsPartII §§1.2, 1.6, 3.12 | yes (open head #9230) | heading subject matches |  |
| 2.9 | RestrictionSpacesOfStations §2.9 | yes (open head #9131) | heading subject matches |  |
| 2.9 | RestrictionToSynchronizedIntervalsPartVI §§1.10, 2.16 | yes (open head #9546) | yes | 2.16(d) power cost for valid m, Seat e |
| 2.9 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.4 | yes (open head #9491) | yes |  |
| 2.10 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head #9112) | heading subject matches |  |
| 2.10 | RestrictionSpacesOfStationsPartII §3.11 | yes (open head #9230) | heading subject matches |  |
| 2.10 | RestrictionSpacesOfStations §2.9 | yes (open head #9131) | heading subject matches |  |
| 2.10 | RestrictionToSynchronizedIntervalsPartVI §§2.12, 2.16 | yes (open head #9546) | yes | 2.12(b); 2.16(b) |
| 2.10 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.9, 2.10 | yes (open head #9491) | yes |  |
| 2.11 | RestrictionSpacesOfStationsPartIII §2.10 | yes (open head #9112) | yes |  |
| 2.11 | RestrictionSpacesOfStationsPartII §§1.1, 3.12 | yes (open head #9230) | heading subject matches |  |
| 2.11 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 1.4, 1.5, 2.7, 2.9 | yes (open head #9491) | yes | 2.7(a) ev(restrict U) for μ_s ≲ x; 2.9(b)–(c) |
| 2.12 | RestrictionSpacesOfStationsPartIII §§1.2, 1.6, 2.12 | yes (open head #9112) | yes for 2.12; others by heading subject |  |
| 2.12 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 3.11, 3.12, 5.19, 5.20 | yes (open head #9230) | heading subject matches |  |
| 2.12 | RestrictionSpacesOfStations §§1.5, 1.7, 2.10 | yes (open head #9131) | yes for 1.7; others by heading subject | §1.7(c) n > 0 |
| 2.12 | RestrictionToSynchronizedIntervalsPartVI §§1.10, 1.11 | yes (open head #9546) | yes | 1.11(a) climb; 1.11(c) verY onto K_twist |
| 2.12 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.6, 2.9 | yes (open head #9491) | yes |  |
| 2.13 | RestrictionSpacesOfStationsPartII §§3.12, 3.13 | yes (open head #9230) | heading subject matches |  |
| 2.13 | RestrictionToSynchronizedIntervalsPartVI §§1.1, 1.2, 1.10, 1.11 | yes (open head #9546) | yes | 1.1(b) rel = row; 1.1(c)–(d) row identities, wide x, y, CheapB |
| 2.13 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.3, 1.5 | yes (open head #9491) | yes |  |
| 2.14 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6, 2.7, 3.15 | yes (open head #9230) | yes for 2.7; others by heading subject |  |
| 2.14 | RestrictionToSynchronizedIntervalsPartVI §§2.14, 2.15 | yes (open head #9546) | yes | 2.14(d) joint image; 2.15(a) with Pairing(w, t, p, k) |
| 2.14 | RestrictionToSynchronizedIntervalsPartV §1.2 | yes (open head #9491) | yes |  |
| 2.15 | RestrictionSpacesOfStationsPartII §§1.2, 3.11, 3.14 | yes (open head #9230) | heading subject matches |  |
| 2.15 | RestrictionToSynchronizedIntervalsPartVI §2.14 | yes (open head #9546) | yes | 2.14(c) Slim x, SliceOK |
| 2.15 | RestrictionToSynchronizedIntervalsPartV §§1.2, 1.4, 2.6, 2.7, 2.9 | yes (open head #9491) | yes | 2.7(b) cut inclusion; 2.9(e) prefix split |
| 2.16 | HyperfiniteLengthCategoriesPartIII §§3.12, 3.13 | yes (board design) | heading subject matches |  |
| 2.16 | RestrictionSpacesOfStationsPartIII §§2.11, 2.12 | yes (open head #9112) | yes for 2.12; others by heading subject |  |
| 2.16 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head #9230) | heading subject matches |  |
| 2.16 | RestrictionSpacesOfStations §1.7 | yes (open head #9131) | yes |  |
| 2.16 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2 | yes (open head #9491) | yes |  |
| 3.17 | HyperfiniteLengthCategoriesPartIII §§2.7, 3.9 | yes (board design) | heading subject matches |  |
| 3.17 | RestrictionSpacesOfStationsPartIII §§2.7, 2.10, 2.11, 2.12 | yes (open head #9112) | yes for 2.10, 2.12; others by heading subject |  |
| 3.17 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head #9230) | heading subject matches |  |
| 3.17 | RestrictionSpacesOfStations §5.19 | yes (open head #9131) | heading subject matches |  |
| 3.17 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2, 1.3, 2.7, 2.9 | yes (open head #9491) | yes |  |
| 3.18 | HyperfiniteLengthCategoriesPartIII §§2.8, 3.12 | yes (board design) | heading subject matches |  |
| 3.18 | RestrictionSpacesOfStationsPartIII §§2.10, 2.12 | yes (open head #9112) | yes | §2.10 Check: Sync(⊥); §2.12(b)(3) top |
| 3.18 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head #9230) | heading subject matches |  |
| 3.18 | RestrictionToSynchronizedIntervalsPartVI §2.13 | yes (open head #9546) | yes | 2.13(b) spr_b and Sync(⊥) |
| 3.18 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2 | yes (open head #9491) | yes |  |
| 3.18 | RestrictionToSynchronizedIntervalsPartII §4.12 | yes (board package) | yes | 4.12(a) fluency for plates plain or not |
| 4.19 | HyperfiniteLengthCategoriesPartIII §§2.7, 2.8, 3.14 | yes (board design) | heading subject matches |  |
| 4.19 | RestrictionSpacesOfStationsPartIII §§1.1, 1.4, 2.10, 2.12 | yes (open head #9112) | yes for 2.10, 2.12; others by heading subject |  |
| 4.19 | RestrictionSpacesOfStationsPartII §§1.2, 1.4, 3.8, 3.9, 5.19 | yes (open head #9230) | heading subject matches |  |
| 4.19 | RestrictionSpacesOfStations §§5.17, 5.19 | yes (open head #9131) | heading subject matches |  |
| 4.19 | RestrictionToSynchronizedIntervalsPartVI §§1.3, 2.17 | yes (open head #9546) | yes | 1.3 wind₂; 2.17(b) span, live s, Seat e |
| 4.19 | RestrictionToSynchronizedIntervalsPartV §§1.5, 2.7, 2.9 | yes (open head #9491) | yes |  |
| 4.20 | HyperfiniteLengthCategoriesPartIII §§3.10, 3.12, 4.17 | yes (board design) | heading subject matches |  |
| 4.20 | RestrictionSpacesOfStationsPartIII §§1.5, 2.8, 2.9, 2.10, 2.12 | yes (open head #9112) | yes for 2.9, 2.10, 2.12; others by heading subject |  |
| 4.20 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head #9230) | heading subject matches |  |
| 4.20 | RestrictionSpacesOfStations §§5.17, 5.19 | yes (open head #9131) | heading subject matches |  |
| 4.20 | RestrictionToSynchronizedIntervalsPartV §2.7 | yes (open head #9491) | yes |  |
| 4.20 | VerticalFluxReduction §2.3 | yes (board design) | heading subject matches |  |
| 4.21 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design) | heading subject matches |  |
| 4.21 | HyperfiniteLengthCategories §2.5 | yes (board design) | heading subject matches |  |
| 4.21 | RestrictionSpacesOfStationsPartIII §§2.9, 2.12, 2.13 | yes (open head #9112) | yes | §2.9 Check: client with band (1, 2) |
| 4.21 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head #9230) | heading subject matches |  |
| 4.21 | RestrictionSpacesOfStations §§1.6, 1.7 | yes (open head #9131) | yes | §1.6(b): 0 < ℓ, ν > 0, tν/2 ≤ self ≤ 2t²/a; b ≤ 2a |
| 4.22 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 5.14 | yes (board design) | heading subject matches |  |
| 4.22 | RestrictionSpacesOfStationsPartIII §§2.9, 2.10, 2.12, 2.13 | yes (open head #9112) | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head #9230) | heading subject matches |  |
| 4.23 | HyperfiniteLengthCategoriesPartIII §§4.15, 4.16 | yes (board design) | heading subject matches |  |
| 4.23 | HyperfiniteLengthCategoriesPartII §§1.1, 5.14 | yes (board design) | heading subject matches |  |
| 4.23 | RestrictionSpacesOfStationsPartIII §§1.4, 2.9, 2.10, 2.11, 2.12, 2.13 | yes (open head #9112) | yes for 2.9, 2.10, 2.12, 2.13; others by heading subject |  |
| 4.23 | RestrictionSpacesOfStations §5.19 | yes (open head #9131) | heading subject matches |  |
| 4.23 | RestrictionToSynchronizedIntervalsPartVI §1.1 | yes (open head #9546) | yes | 1.1(b) for plates plain or not; 1.1(c) width and wide |
| 4.23 | RestrictionToSynchronizedIntervalsPartV §§1.1, 1.2, 1.3 | yes (open head #9491) | yes |  |
| 4.23 | VerticalFluxReduction §2.3 | yes (board design) | heading subject matches |  |
| 4.24 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14 | yes (board design) | heading subject matches |  |
| 4.24 | RestrictionSpacesOfStationsPartIII §§1.5, 2.9, 2.11, 2.13 | yes (open head #9112) | yes for 2.9, 2.13; others by heading subject |  |
| 4.24 | RestrictionSpacesOfStationsPartII §§1.1, 3.8, 3.13 | yes (open head #9230) | heading subject matches |  |
| 4.24 | RestrictionToSynchronizedIntervalsPartIV §§3.7, 3.8 | yes (open head #9534) | yes | 3.7(b), (d); 3.8(b) peers; 3.8(c) needs Pages, CheapB |
| 5.25 | RestrictionSpacesOfStationsPartIII §§2.12, 2.13 | yes (open head #9112) | yes |  |
| 5.25 | RestrictionToSynchronizedIntervalsPartII §4.12 | yes (board package) | yes | 4.12(b) quantifiers match 3.18(b)–(c) |

Source independence: 9 passages compared with 3 sources: comparison items 1–2 against OAI26TSF Theorem 16.13 (p. 443) and the proof of OAI26BSD Theorem 3.80 (p. 103), and the routes of 1.1, 1.2, 1.4, 2.14 and 4.21 against their Lean files. Nothing is shared beyond forced formulas and names (for example ((W ∩ U) + D′)/D′ and "natural pair of cuts"). Largest share: OAI26lib, 30 of 41 locators. Contents compared with OAI26lib's Rebase folder: the 25 sections correspond to its files as the filed numbering prescribes, in the order the needs lines force; the five layers are the roadmap's own.

Research link: the headline targets are the rebasing contracts used by the formal proofs in OpenAI (2026) of the BSD and Tate–Shafarevich manuscripts; OAI26TSF Theorem 16.13 and OAI26BSD Theorem 3.40 are the manuscript slicing theorems they replace. They reach ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness through RestrictionToSynchronizedIntervalsPartVIII. This rests on the README Summary and the manuscripts read at those theorems.

Scope: in scope by a maintainers' decision — decision 1 (headline targets carried by the OpenAI mathematics collection) meets published mathematics and importance and fit. The headlines are closed declarations of openai/math, Rebase folder: roll_sound, roll_soundScan, fill, MeshParameters.law, Watered.gainLaw, upgrade. Field: mathematics (number theory). Personal mathematics passes: authors OpenAI, pull-request author CBirkbeck, no match. Lowest rung far above the pins.

## Not verifiable

- HyperfiniteLengthCategories, its Parts II, III and VI, and VerticalFluxReduction have no pull request; they were read at their accepted designs on the board, by heading and subject.
- RB/Value.lean and RB/Replace.lean (4.23) were not opened; 4.23 was checked by its route against 4.20 and the cited suppliers.

## Source issues

- none

## For the human reviewers

- The 25 sections correspond one to one, in order, to files of OAI26lib's lean/OAI/NumberTheory/EllipticRank/Rebase (Apache-2.0), as the filed text numbers them. The five layers group them by subject. See the Locator line of each section.
