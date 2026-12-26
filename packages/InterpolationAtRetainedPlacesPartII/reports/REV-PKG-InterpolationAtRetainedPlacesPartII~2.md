<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46561#issuecomment-8097493123 -->
Review (claude) of d985b2e

Verdict: accepted

**Source independence:** 26 passages compared with 3 sources (22 with files of OAI26lib, 3 with OAI26TSF, 1 with OAI26BSD), none shared beyond section titles, formulas and runs of at most three words; largest share OAI26lib, 37 of 53 mentions and all 35 Locators lines; contents compared with the folders of OAI26lib (Ambient, Ambient/Menu, Ambient/Supply, Ambient/Offers, Arrow, Dense): Layer 1 draws on three folders, Layers 3 to 5 on one each, in an order the dependency lines force (3.16 needs 1.2, 3.19 needs 2.13, 4.20 needs 3.16 and 3.17, 5.31 needs 4.27), and the sections are the filed ones: independent.

**Research link:** The four supplies (4.27) are the formal library's form of Theorem 8.19 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and the roadmap prepares its Theorem 15.1 (interpolation at all retained places); OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*, Proposition 3.43 stands beside the premises (2.13). Rests on the README's 5.35 and the passages opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and of personal mathematics and of fit for the three unrefereed OpenAI texts (venues read on the manifest and the title pages; openai/math files opened for all fifteen sampled sections). Field: number theory. No author matches the pull request's. Lowest rung: 3.19(a) stands on Mathlib alone.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted. The one finding of the earlier round is repaired: 5.32 now takes the load from the supplier section that states it, and the two small corrections and two of the three format notes of that round are applied as asked. The fifteen sections of this round's sample, and the seven sections the earlier adversarial table did not cover, agree with the formal library at their locators; the Lean file elaborates with `sorry` as its only warning and its theorem survives nine one-tactic probes; the filed text is carried without departure. There is one small correction (a supplier section missing from the Dependencies entry of 1.1) and no format note; neither blocks.

Source independence: 26 passages compared with 3 sources (22 with files of OAI26lib, 3 with OAI26TSF, 1 with OAI26BSD), none shared beyond section titles, formulas and runs of at most three words; largest share OAI26lib, 37 of 53 mentions and all 35 Locators lines; contents compared with the folders of OAI26lib (Ambient, Ambient/Menu, Ambient/Supply, Ambient/Offers, Arrow, Dense): Layer 1 draws on three folders, Layers 3 to 5 on one each, in an order the dependency lines force (3.16 needs 1.2, 3.19 needs 2.13, 4.20 needs 3.16 and 3.17, 5.31 needs 4.27), and the sections are the filed ones: independent.

Research link: The four supplies (4.27) are the formal library's form of Theorem 8.19 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and the roadmap prepares its Theorem 15.1 (interpolation at all retained places); OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*, Proposition 3.43 stands beside the premises (2.13). Rests on the README's 5.35 and the passages opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and of personal mathematics and of fit for the three unrefereed OpenAI texts (venues read on the manifest and the title pages; openai/math files opened for all fifteen sampled sections). Field: number theory. No author matches the pull request's. Lowest rung: 3.19(a) stands on Mathlib alone.

## The earlier round's remarks

- **F01 (P2), repaired.** 5.32 now reads "with sepBill of RestrictionSpacesOfStationsPartIII §1.6(d) and the load load(e) = e/n of RestrictionSpacesOfStationsPartII §1.2(a)", and its *Needs:* line has "RestrictionSpacesOfStationsPartII §§1.1, 1.2 and 3.13". At the head of its open pull request, RestrictionSpacesOfStationsPartII §1.2(a) ends "The *fare* is fare(p, e) = e·log p/n, the *load* load(e) = e/n, and logSize(m) = log m/n". The contracts now read "§1.5 (pulses, beats and rhythm)" for RestrictionSpacesOfStationsPartV, whose §1.5 defines exactly these ("The *beat* is beat = pulse(bar/4), and rhythm(r) is the pulse c ↦ r·beat(c)"), and "Cheap, and (a) the load load(e) = e/n" for RestrictionSpacesOfStationsPartII §1.2. The library agrees: `lint` is `z.load (z.sepBill s p) * (p.log * (2*z.bar) + 1/z.n) * (z.k.dg * hexp (-z.n))` (OAI26lib AM/Offers/PlayerCredit.lean, lines 25–26 of its extraction).
- **C01, repaired.** The route of 2.12 reads "Slack_(6.3·10^8) = 2^⌊Qbits_K/idx^(6.3·10^8)⌋ ≤ 2^(Qbits_K/idx^(6.3·10^8)) ≤ N0^40 = 2^(40·Qbits_K/2^13)", which is the supplier's definition (HyperfiniteLengthCategoriesPartII §5.14(d), accepted design: "Slackbits_i = ⌊Qbits_K/idx^i⌋ … and Slack_i = 2^(Slackbits_i)").
- **C02, repaired.** The last bullet of Downstream consumers reads "the collection's formal proofs of the results that ZerosOfEllipticLFunctions and RankAndOrderOfVanishing state apply its construction, and its formal proof of the finiteness that TateShafarevichFiniteness states repeats that construction with more data", which is what the filed text says (Why it matters, board issue 41809).
- **N01, repaired.** 1.3(b): "(the marks mask(u) and gate(g) of a table g, win(j), nil(a))", the name 1.7(c) uses.
- **N02, repaired.** Conventions: "hlog = ★log and hexp = ★exp (HyperfiniteLengthCategories §3.7(c))"; that clause of the accepted design gives ℝˢ "★ of … exp and of log".
- **N03, unchanged, and rightly.** The six suppliers it names still have no roadmap text outside the board, so their ids stay in the Dependencies paragraphs.

The repair also added "the load" to the two lists of what RestrictionSpacesOfStationsPartII supplies, and a clause in Conventions that separates the load of a mark (InterpolationAtRetainedPlaces §2.6(c), used in 4.20) from load(e) = e/n. Both are true: §2.6(c) of that accepted design defines "A *load* of (r, R)" as a finite nonempty set of blocks with a desk and a map, a different object from a hyperreal e/n.

The repaired pattern, a notion attributed to a supplier section that does not state it, was looked for in the rest of the text: 24 further attributions were opened at the suppliers' current heads (the table under Supplier order and the list after it), and all hold. Its neighbour, a used section absent from the stated needs, occurs once more: C01 below.

## C01 — The Dependencies entry of 1.1 omits HyperfiniteLengthCategories §3.7, whose hlog the stage limits apply to dg

In 1.1(b) (line 74) StageLimits asks that "hlog dg, rd and kitCost are moderate at U", and the route (line 84) uses "log p = hlog num(p) ≤ hlog Q_(10^8)". The Conventions bullet on the universe (line 54) places hlog in HyperfiniteLengthCategories §3.7(c). The Dependencies paragraph of Layer 1 (line 243) says "1.1 uses HyperfiniteLengthCategories §§2.4 and 3.6", so a reader who schedules 1.1 from its stated needs does not see the section that defines the function its central definition applies. Nothing breaks today, because 1.1 needs RestrictionSpacesOfStations §1.5, whose own needs include HyperfiniteLengthCategories §3.7; and every other section that uses hlog or hexp either lists §3.7 (1.9, 2.10, 2.11) or needs a section that does. Write "1.1 uses HyperfiniteLengthCategories §§2.4, 3.6 and 3.7".

## Verified sound

**Read.** The README (933 lines, five layers, 36 sections), `Suggested.lean` (106 lines, five definitions, one theorem), `metadata.toml` (`topic = "math.NT"`, `core = true`: right for number theory), `sources.toml` (three entries, unchanged; every cited work recorded), `additions.json` (no addition; the plan declares none), the filed text, the earlier review and the repair's report. The repair changed eleven lines of the README and nothing else. No maintainer notes. The files hold no machine path, no pull-request number, no LaTeX delimiter, no `set_option`, no sorry'd data, no algorithm, no gap and no copied passage.

**Principles.** InterpolationAtRetainedPlaces is cited and never restated (4.23 and 4.26 say which of its statements they extend); the general statements stand beside the Galois cases (1.2(c), 4.22(d)); one direction of supply.

**Sources: the seeded sample (15 of 15 agree).** Files under lean/OAI/NumberTheory/EllipticRank of openai/math at commit 25d68c0, each fetched from the authors' repository and read whole; lines of the worker's extraction.

| Section | Declarations opened | Outcome |
| --- | --- | --- |
| 1.4 | AM/Snapshot.lean `snapshot` (15–25); AM/Match.lean `StageData.like` (18–20), `match_of_like`, `Soundstage.match_of_stage`, `veto_match` (34–38) | agrees: eight components, kits compared by transferred heterogeneous equality; the veto passes along `a = b` and `★(HEq u v)` |
| 1.6 | AR/Raw.lean `pick`, `pack`, `raw_vol` (39), `poke`, `pick_poke` (63), `strut_one/add/mul`, `block` (108), `block_eq` (111); AR/Screen.lean `volume_eq` (35), `N_size`, `s_size`, `dimensions` (63), `padWire`, `rawWire`, `pick_poke`, `block_lane`, `proj_lane` | agrees; Airy enters exactly at (c) |
| 1.8 | AM/Playhouse.lean `Playhouse` (20–29), `showing`, `zoom` (45), `fuel`, `chute`, `airy` (59), `coin` (67) | agrees: nine fields, zoom from mid to the level of high |
| 2.10 | AM/Drum.lean `J`, `M`, `H`, `G`, `l`, `L`, `B` (21–27), `core`, `age`, `width`, `logM`, `logH`, `large` (58), `gap` (67), `On`, `On.h`, `start` (79–90) | agrees, with the eight scale inequalities of the route |
| 2.11 | AM/Pitch.lean `N`, `n`, `k`, `log_unit` (27), `W`, `offset`, `width`, `str`…`epstr`, `H_s`, `s_z`, `z_M`, `M_eps`, `eps_N`, `On` (99), `On.width`, `start` (111–134) | agrees clause by clause with a0–a13 |
| 2.12 | AM/Capacity.lean `padCount`, `pad_large`, `degree` (25), `padCard` (29), `pad_capacity`, `place_capacity`, `lane_fit`, `pad_fit`, `prime_fit`, `depth_fit` | agrees |
| 2.13 | AM/Premises.lean `Scenery.Privileges` (23), `Premises` (28), `premises` (36–94) | agrees: five fields; hypotheses Goal, Hospitality, Uniform K0, z.K0 = ★K0, an internal u with u² = −1; the host is taken at (k.K, i, x.d) |
| 2.14 | AM/Booking.lean `Page` (20), `label`, `space` (level 5), `spines`, `booking` (43–54) | agrees: auxiliaries are `Empty`, of level 6 |
| 2.15 | AM/Provisions.lean `Provisions` (26), `privileges`, `pitch`, `runnable` (49, takes Ready), `playhouse` (80, Ready and a delivery) | agrees, the seven clauses of Runnable in the README's order |
| 3.18 | AM/Menu/Retail.lean `Box` (21), `Retail` (35), `regret`, `exists_index`, `index`, `pick`, `index_spec` (65) | agrees |
| 4.20 | AM/Supply/Ensemble.lean `bound`, `fits_mono`, `bound_mono`, `mark`, `Batch`; Vendor.lean `u`, `v`, `short_place` (26), `Backed` (40), `parcel` (48); Listing.lean `rods_pos`, `par`, `rent`, `base_eq` (30), `ceiling`, `wide`, `coeff`, `list` (48) | agrees: `list` asks 0 < n, e ≤ max(r/par, 0), p/rent ≤ h, 0 ≤ e ≤ ceiling, h ≤ ceiling |
| 4.22 | AM/Supply/Tempo.lean `fits_scalar` (27), `Room` (42), `curtain` (48), `curtain_ge`, `Room.size` (58); MuteSign.lean `Blurred`, `blurred_zero`, `blurred_multiple`, `Blurred.act` (34), `blurred_coord` (48) | agrees, with the generality (d) states: no Galois or nonemptiness hypothesis; the first three blurring laws over `[Field K]` |
| 5.30 | AM/Offers/Balcony.lean (`nv`, `np`, `coefficient`, `order_pos`, `dep_eq`, `wax`, `glitter_decay`, `tax_value`, `amp_mod`, `due_value`), Aisle.lean (`unit_par`, `unit_rent`, `rent_pos`, `upper`, `disc`, `units`, `Fit.regional`, `Fit.normal`), FrontDesk.lean (`Fit.nominal`, `Fit.widths`, `Fit.logs`, `Fit.box`), Dues.lean (`mult`, `exact_factor`, `Fit.mild`, `Fit.entry`, `Fit.due`), HouseFull.lean (`slop`, `Fit.slop`, `Fit.house`) | agrees, including which clauses stand before the `OffBook` variable |
| 5.34 | AM/Offers/Reservations.lean `Keeps` (23), `look`, `Stock.keeps` (32), `cubeKey`, `cardKey`, `cartKey`, the three `legal_` theorems, `cube_keeps`, `card_keeps`, `cart_keeps` (76) | agrees: the two Quality bounds carry `fader⁻¹`; the cart key takes a client and a filled cart at raw(v) |
| 5.36 | AM/Offers/Ticket.lean `Stock` (52), `Backed`, `stock` (65–108) | agrees: a = max(min(e, r/par), 0), b = max(p/rent, h) |

The author flagged no locator as unverified. Outside the sample, the seven sections the earlier table did not cover were read against their files as well: 1.1 (AM/Budget.lean, whole), 1.5 (AM/Performance.lean), 1.9 (ER/Dense/Canopy.lean), 4.23 (AM/Supply/Roller.lean), 5.29 (AM/Offers/Advert.lean), 5.32 (NilSale.lean, PlayerCredit.lean `lint`), 5.33 (Headliner.lean, Boxcar.lean); each agrees. Of 5.35, four manuscript locators were reopened: OAI26TSF Theorem 8.19 on p. 175 with its three alternative conditions, ε∗ = exp(−n^.25), the term −Σ_v n_v·gap_v and n^(−.5); Section 15.1.4 on p. 401; the paragraph on the cancellation of the discriminant; OAI26BSD Definition 3.42 and Proposition 3.43 on p. 63 with e_j = exp((log d)^j) and the scales e_50, e_17, e_13, e_9.

**Adversarial pass.** The earlier round's rows with computed values stand for the text no repair touched (3.16–3.19, 1.2, 1.3, 1.7, 4.21, 4.24–4.27, 5.28, 5.31). The rows below are this round's: the repaired passages, the sample, the sections not covered before, and the headline.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 5.32, lint with load(e) = e/n | standard toy: n = 10, sepBill = 6, p = 2, bar = dg = 1 | load = 0.6; 2·log 2 + 0.1 = 1.486; e^(−10) = 4.54·10^(−5); lint = 4.05·10^(−5); with load the identity, 4.05·10^(−4) | the citation fixes the factor 1/n; in ℝˢ, sepBill ≤ floorWide·n gives load ≤ floorWide and lint tiny | none |
| 2.12, Slack with the floor | Qb/idx^i = 10/3 | ⌊10/3⌋ = 3, 2^3 = 8 ≤ 2^(10/3) = 10.08; last step needs idx^i ≥ 2^13/40 = 204.8 | holds, idx infinite | none |
| Conventions, two loads | 4.20 batch against 5.32 | a set of blocks with a desk and a map against e/n ∈ ℝˢ | different objects | none |
| 1.1, order of scales | indices against K = 510000000 | 2·10^8 < 3·10^8 < 4·10^8 < K − 1; Slack_(6·10^8) ≤ Slack_0 = Q_K = Ej_0 ≤ Ej_17; T: 7·10^8 > K + 1; with T = QN_(4·10^8), 4·10^8 < K − 1 | U < R < H < floorG < mid; T above ceilG; the wrong T fails | none |
| 1.4 | kits over equal fields | heterogeneous equality of two terms of one type is equality (`eq_of_heq`), transferred | alike gives equal | none |
| 1.8 | volume | Ej_14·width, 1 ≤ width ≤ rolls = Q_(5·10^8), 5·10^8 < K, 14 < 17 | both factors moderate at Ej_17 | none |
| 1.9 | n = 10 | 10/log 2 = 14.427, logUnit = 14, 2^14 = 16384 ≤ e^10 = 22026.5 < 2^15 = 32768 | floor needed | none |
| 2.10 | exponents, Qb = Qbits_K | N0 = 2^(Qb/2^13); 640/2^20 = 0.00061035 ≥ 0.00057 > 512/2^20 = 0.00048828; (2·N0^5)^(17/16) ≤ N0^6/2 needs 2^(33/16) ≤ N0^(11/16); log₂ H = J⁵ = N0^30, 10000·N0^30·log 2 ≤ N0^40; Ej_15^32 = 2^(32·Qb^16) ≤ 2^(Qb^17); Ej_55^64 = 2^(64·Qb^56) ≤ 2^J | each clause holds; 5 is the least exponent | none |
| 2.10, n₀ | the quotient Qbits_K/2^20 | Qbits_K = 2^(idx^(K+1)) with idx^(K+1) ≥ 20 | exact, as the README says; the filed floor is redundant | none |
| 2.11 | floor; dial clauses | logUnit(2) = ⌊2.885⌋ = 2, 2·log 2 = 1.386 ∈ [1, 2], 3·log 2 = 2.079 > 2; d^10000 = 2^(2·10^6·Qb/2^13) ≤ 2^(Qb^76); bell^300000 = 2^(300000·Qb^21) ≤ 2^(Qb^76); 1000·2^(40·Qb/2^13) ≤ 2^(Qb^21); 10^5·N0^200 ≤ bell^10 = 2^(10·Qb^21); W ∈ [(n − 1)/n·rolls, rolls] | as stated | none |
| 2.13 | ★ℚ(√−3); ★ℚ(i) | x² = −1 has no root in ℚ(√−3) (its roots of unity have order 6); it has in ℚ(i) | the hypothesis excludes the first, as the Check says | none |
| 2.14 | levels | momentum space injects into ℝ^(countable): level 5; subsets with a natural number: level 6; auxiliaries empty | the reader's hypotheses (GlobalAndLocalRegisters §1.4) are met | none |
| 2.15 | Runnable clauses | Ej_16 < Ej_17 ≤ level; 1 ≺_(Ej_50) Ej_55; #retain = \|primes\|·dg ≤ Cloud_(6.3·10^8) | seven clauses met | none |
| 3.18 | U = {u, w}, items (1, 1), (0, 0), ask (1, 1/2) | regret(u) = max(0, 1/2) = 1/2; regret(w) = max(1, −1/2) = 1 | pick = u, bound 1/2 + tix | none |
| 3.19(a), `finite_setOf_commonPrice_lt` | K = ℚ, 1 × 1, one member, r = 1; σ empty; ι empty; r ≤ 0 | b ∈ {±1, ±2} as log 3 = 1.0986 > 1; a ∈ {0, ±1, ±2, ±1/2}: 7 families; σ empty: levels all of ℝ, `sInf` = 0, one family; ι empty: one matrix; r ≤ 0: empty set, as the price is ≥ 0 | finite in each case | none |
| 4.20 | base; (iii) at e = 0 | n·pad·#L·deg/pad = n·rods = par; e ≤ max(r/par, 0) with r < 0 forces e = 0, and 0 ≤ e_desk | par is the theater's base; the max is what admits r < 0 | none |
| 4.22(a), (b) | ℚ, kit (1), d = 1, A_j = (1), u = v = q = 0, x_j = −1, y = 1 | surcharge = log 1 + 0 + 1 = 1; form = 1 + #J; bound (#J + 1)·e^8, e^8 = 2980.96 | log(#J + 1) needed from #J = 2980 | none |
| 4.22(c), (d) | ℤ: A = (2), x = 3; ℚ(∛2) | act = 6 ∈ 2ℤ; act((1))·3 = 3, 3/2 not integral; Gal trivial, [K : ℚ] = 3, coordinates 3·#I·#L against 9·#I·#L | as stated | none |
| 4.23 | Σ over σ | #Gal(K/ℚ) = D for K Galois, so Σ_σ #L·p = C·p; ℚ(∛2): 1·#L·p ≠ 3·#L·p | Galois needed for the count, and assumed | none |
| 5.29 | x = 0, y = 0, band (1, 2), thickness 1, A = 0 | 1, 2, 1 ≤ master = bar²; total = 0, earn = −log 2 = −0.693 | fits, with negative earn | none |
| 5.30(a) | n = 10, s.t = 1/4; band (1, 2) | m = ⌈2.5⌉ = 3, m/n − s.t = 0.05 ∈ [0, 0.1); ℓ = log 2 = 0.693, μ_b = 1/2, μ_b/ℓ = 0.721 ∈ [1/2, 1]; hlog(2/ℓ) = 1.06 ≥ 1/2; ℓ·log(2/ℓ) = 0.735 ≤ 2 | the bounds of the route hold | none |
| 5.30(a), due | algebra | due/n² = (m/n)((W/n)μ_b + (m/n)κ + (μ_b/ℓ)·coeff·fader⁶/n); w·ν + coeff·self + s.t·ν·d = s.t(w·μ_b + s.t·κ), κ = μ_b·d + μ_b·hlog(2/ℓ)·coeff | the two sides agree term by term (library: the same two rewritings) | none |
| 5.30(d), (e) | W; X | W = n·w + 3·overhead + hlog(\|Pod\|ₕ + 1) + fader + 10; X at y = 0, overhead = 0, s.t → 0: 6; X = 6 + overhead + n(y + 2·s.t) ≤ (n + 1)·M | as stated | none |
| 5.33 | cube | default slot: 1 ≤ master, 2 ≤ master, 1⁻¹ ≤ master, with master ≥ 2; tab = master + 2·master | Fit; tab = 3·master | none |
| 5.34 | tiny at Ceiling | 1/Ej_75 < Ej_50^(−k) for every standard k; level(v) ≤ Ceiling | the Quality errors vanish at both views | none |
| 5.36 | e < 0; e > r/par | a = 0 ≥ e, e − a < 0, max(e − a, b − h) = b − h ≈ 0; a = r/par, e − a ≲ 0 | max(e − a, b − h) + tix ≈ 0 | none |
| Summary, four headlines | against 2.13, 3.19, 4.27, 5.31 with 5.30(d) | hypotheses compared clause by clause | each is a statement the layers make | none |

**Lean.** `lake env lean` on `packages/InterpolationAtRetainedPlacesPartII/Suggested.lean` from the content checkout: one message, `declaration uses 'sorry'` at line 101. One-tactic probe on the only theorem, each on a copy: `simp`, `simp [commonPrice]`, `rfl`, `infer_instance`, `exact Set.toFinite _`, `exact Set.finite_univ.subset (Set.subset_univ _)`, `exact?`, `aesop`, `decide` all fail; it is not padding. The six elaborated types carry every binder (`[Field K] [NumberField K]`, `[Fintype ι] [Fintype κ]`, `[Finite σ]`, four universes), equal to 3.19(a) and the Universes bullet. Library declarations opened at the pins with `#check`: `NumberField.Embeddings.card` and `NumberField.Embeddings.finite_of_norm_le` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean; the latter under `[NormedField A] [IsAlgClosed A] [NormedAlgebra ℚ A]`, as the contract says), `PadicComplex.isAlgClosed`, `PadicComplex.charZero` (Mathlib/NumberTheory/Padics/Complex.lean), `IsGalois.card_aut_eq_finrank` (Mathlib/FieldTheory/Galois/Basic.lean: `Nat.card Gal(E/F) = finrank F E`), `NumberField.house` (Mathlib/NumberTheory/NumberField/House.lean), `TauCeti.finite_setOf_absMulHeight₁_le` and `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow` (TauCeti/NumberTheory/Height/Absolute.lean, over any field of characteristic 0). Every backticked name of the README is one of these or one of the six declarations of the Lean file. The docstring's citation of RestrictionSpacesOfStations §1.20 resolves: that section, "The row-sum size of a matrix over a number field", is at the head of that roadmap's open pull request. The owner's Lean file declares its sizes in its own namespace, so no fully qualified name is shared.

**Headlines.** Premises (2.13), finite menus (3.19), the four supplies (4.27), stock at a playhouse (5.31 with 5.36). Statable at the pins and stated: 3.19(a). Named in the module docstring as not statable, with their missing carriers: the other three, with Retail, the choreography, nil sales and keys; neither pinned library has a soundstage, a desk, a setup or an internal universe, so those entries stand.

Downstream use: the premises 2.13 (used by InterpolationAtRetainedPlacesPartIII), 9 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; the goal → ObstructionToMixingPartIII §6.21(d); Hospitality → SimultaneousArithmeticRealization §4.16(a); Uniform(K0) → SimultaneousArithmeticRealization §4.17(a); soundstage → 1.1(b); z.K0 = ★K0 and the internal u → HyperfiniteLengthCategories §2.4 with RestrictionSpacesOfStations §1.5; internal scenery → 1.2; Premises → 2.13 with 1.1, 2.11, 2.12 and ObstructionToMixingPartIII §6.21(b); snapshot → 1.4.
Downstream use: the stock theorem 5.36 (used by Parts III to V), 7 clauses: OffBook → 5.28; fitting advert → 5.29; ★Backed → 4.20(b); moderate at Ceiling → HyperfiniteLengthCategoriesPartII §1.2; ≲ → HyperfiniteLengthCategoriesPartII §1.1; par, rent → 4.20(b); Stock → 5.29.
Downstream use: finite menus 3.19(a), 3 clauses: number field and matrices → Mathlib; common price → RestrictionSpacesOfStations §1.2 (written out in the Lean file); finiteness → the theorem stated in Lean. InterpolationAtRetainedPlacesPartIII's accepted design cites 1.1(a)–(c), 1.6(a), 1.6(c), 1.8 and 1.9 of this roadmap by these ids, and each exists with that subject.

**Duplication and overlap.** The open roadmaps and main were searched for a soundstage, a playhouse, a flyer, a roller, a scenery, NilSale and the Lean theorem's name: no other roadmap has them. No open pull request changes this roadmap, drops an id it cites or adds one it adds, and main has no second copy.

Overlap check: read RestrictionSpacesOfStationsPartIII, GlobalAndLocalRegisters, SimultaneousArithmeticRealizationPartV, RestrictionSpacesOfStations, SimultaneousArithmeticRealizationPartIII (no roadmap on main is close); shared objects and owners: clearing prices, kits, slots → RestrictionSpacesOfStations; carts, clients, sepBill → RestrictionSpacesOfStationsPartIII; frames, readers, deliveries → GlobalAndLocalRegisters; Audience's proof → SimultaneousArithmeticRealizationPartV; this roadmap owns none of them and cites each.

**Supplier order.**

```text
depcheck: 156 roadmaps, 825 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations; PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartII; PressureLawsAndTaggedPacketsPartIV; GlobalAndLocalRegisters; SimultaneousFeasibilityOfPrices; RestrictionSpacesOfStationsPartII; RestrictionSpacesOfStationsPartIII; PressureLawsAndTaggedPacketsPartIII; PressureLawsAndTaggedPacketsPartXI; RestrictionSpacesOfStationsPartV
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line (pull-request numbers and commit ids left out of the second output). The roadmap is the last line of the merge order, after InterpolationAtRetainedPlaces, ObstructionToMixingPartIII and the HyperfiniteLengthCategories roadmaps. The signed citations of the one section the repair changed, and those of the sample reopened this round, each at the supplier's current head (on main for DiophantineApproximationAndTranscendence); the remaining rows of the earlier round's table were not reopened, the suppliers' section headings being unchanged.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.32 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 3.13 | yes | yes | §1.1 live and floorWide; §1.2(a) load(e) = e/n; §3.13 booking = ⌈floorWide·n⌉ |
| 5.32 | RestrictionSpacesOfStationsPartV §§1.5, 3.10, 3.11, 3.12, 3.13, 3.14 | yes | yes | §1.5 rhythm; §3.10 plain(s) = B_s(canon); §3.11 the sep clearing; §3.14(f) |
| 5.32 | RestrictionSpacesOfStationsPartIII §§1.2, 1.6 | yes | yes | §1.2(d) the sum of diff(p) is rd; §1.6(d) sepBill and its fare bound |
| 5.32 | RestrictionSpacesOfStations §1.7 | yes | yes | area(z) = ent(z)·n |
| 5.32 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 5.32 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the definition of PrismAPI |
| 2.10 | SimultaneousFeasibilityOfPrices §1.5 | yes | yes | (a): 10^6 ≤ J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M ≤ 2^J, 1 ≤ B ≤ l; H = M^(J^4) |
| 2.13 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI, the world rules with the tag rule |
| 2.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | the setup of a kit |
| 2.14 | GlobalAndLocalRegisters §§1.1, 1.2, 1.3, 1.4 | yes | yes | §1.1(b) subtypes and products keep the level, (c) A_inf; §1.4 countable keys, auxiliaries of level 6, a book with spines |
| 2.14 | PressureLawsAndTaggedPackets §§1.1, 1.4, 2.1 | yes | yes |  |
| 2.15 | GlobalAndLocalRegisters §5.15 | yes | yes | (b) zooms: G ≤ G′ and 1 ≺_v(G′) Γ; (d) deliveries |
| 3.18 | RestrictionSpacesOfStations §1.2 | yes | yes | (c) a common clearing scalar below the price |
| 3.19 | DiophantineApproximationAndTranscendence §0.3 | yes (main) | yes | names `TauCeti.finite_setOf_absMulHeight₁_le` |
| 4.20 | PressureLawsAndTaggedPackets §§1.9, 2.3 | yes | yes | the image clause: e_y = H_x(f), ht_y ≤ ht_x |
| 4.22 | RestrictionSpacesOfStations §§1.1, 1.4 | yes | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes | (b) surcharge = log[K : ℚ] + cost + 1 and the two comparisons; act with rowHt + 2·surcharge |
| 5.30 | RestrictionSpacesOfStations §§1.5, 1.6 | yes | yes | §1.5 dg ≥ 1, rd ≥ 0; §1.6(b) nt ≤ m(n) < nt + 1, μ/b ≤ ν ≤ μ/a, tν/2 ≤ self ≤ 2t²/a |
| 5.30 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.3 | yes | yes | dyadic; priceB = total/n; (c) overhead ≥ 0 moderate at u |
| 5.30 | PressureLawsAndTaggedPackets §2.12 | yes | yes | discFactor is 1 at a power of 2 and 4 otherwise |
| 5.36 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws contains Grading |

The citations in the Dependencies paragraphs, read in the suppliers' accepted designs on the board: InterpolationAtRetainedPlaces §2.6(c) (loads, floor and price), §§3.12, 3.13, 5.19 and 6.20 (headings and subjects); HyperfiniteLengthCategories §3.7(c) and the headings of §§2.4, 2.5, 3.6, 3.8, 4.9–4.11; HyperfiniteLengthCategoriesPartII §1.2(e) (testable exactly when \|I\|ₕ ≼_H 1), §4.12(a) (small types and light sets), §5.14(b), (d), (e) (Qbits_i = 2^(idx^(i+1)); Slack, Cloud_i = exp(Slack_i), below the horizon for i > 0; Ejbits_j = Qbits_K^(j+1), Ej_0 = Q_K); HyperfiniteLengthCategoriesPartV §1.1(c) (width = exp(exp((17/16)·log log H))) and §1.2(d) (Ready); ObstructionToMixingPartIII §6.20 (bit = Qbits_K/2^20 with bit·2^20 = Qbits_K, n = 2^bit, N0 = n^128, ballast = N0^200; (c) Large(Ej_j) for j > 4) and §6.21.

**Copyright.** Wording compared at every locator of the sample, in the seven further sections and in four manuscript passages. The library's docstrings are short labels; the longest run the README shares with one is two words ("minimax regret"), and with the manuscripts only the titles of the sections and theorems it names. No table, figure or list is taken over.

Filed text: 35 numbered sections and five unnumbered paragraphs compared (this round: §§4, 6, 8, 10–15, 18, 20, 22, 29, 32 and 34 clause by clause, with Scope, Statuses, Owned elsewhere, Notation and Why it matters; the others stand on the earlier round's comparison, their README text being unchanged); departures: none. The three sections the repair reworded (§3, §12, §32) keep their statements. In 2.10 the README writes the quotient Qbits_K/2^20 as exact where the filed §10 has a floor: the two agree, the supplier proving bit·2^20 = Qbits_K. The filed "PL §5(b)" for the image of a desk is carried as "the image clause of PressureLawsAndTaggedPackets §2.3", where that roadmap now has it, as the README's table of suppliers says.

## Not verifiable

- SimultaneousArithmeticRealization is not on main, is not an open roadmap pull request, is not in the merge order, and its design is not among the texts this review could open (only its filed text and two reviews asking for changes are on the board). Its section ids, cited in the Dependencies paragraphs as the filed text cites them, were not reopened this round. What this roadmap uses of it was checked instead against the formal library, where it agrees: the fourteen dial clauses (AM/Pitch.lean `start`), vol(S(r)) = ρ·width (AR/Raw.lean `raw_vol`), base = n·#D/ρ (AM/Supply/Listing.lean `base_eq`), Short and Supply (AM/Supply/Vendor.lean), Quality (AM/Offers/Reservations.lean), Hospitality and Uniform (AM/Premises.lean). The port of this roadmap should not start before that supplier stands in the merge order ahead of it; nothing in this package can repair this.
- GlobalAndLocalRegistersPartV §6.16(d), named once under Downstream consumers for the construction of a delivery, has only its filed text on the board. No statement here needs it.
- InterpolationAtRetainedPlacesPartIV and PartV and the three RestrictionToSynchronizedIntervals parts named as consumers have no text to read; the sentences about what they use are the filed text's.
- The files of the sections outside the sample and outside the seven named above (3.16, 3.17, 3.19, 4.21, 4.24–4.27, 5.28, 5.31) were not reopened; the earlier round opened them and their README text is unchanged.

Automatic checks set aside as false positives: the seven "found nowhere" leads for citations of InterpolationAtRetainedPlaces, the three HyperfiniteLengthCategories roadmaps, ObstructionToMixingPartIII, SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV: the first five have accepted designs on the board and stand in the merge order ahead of this roadmap; the last two are the first two items above.

## Source issues

- none

## For the human reviewers

- Licence: `commonPrice` and `rowHt` in `Suggested.lean` carry the names, and `commonPrice` the body, of openai/math lean/OAI/NumberTheory/RankCircuits/Square/RowPrice.lean and RowHt.lean; the theorem's set equals that of `baskets` in EllipticRank/Ambient/Menu/Baskets.lean (Apache-2.0).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d985b2ec4dc068d12388ed4349a84560b3b5e5d2", "job": "REV-PKG-InterpolationAtRetainedPlacesPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
