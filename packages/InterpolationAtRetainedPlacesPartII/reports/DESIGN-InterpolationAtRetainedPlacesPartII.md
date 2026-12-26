# Design report: DESIGN-InterpolationAtRetainedPlacesPartII

## What the design covers

packages/InterpolationAtRetainedPlacesPartII/design/README.md (5 layers, sections 1.1–1.9, 2.10–2.15, 3.16–3.19, 4.20–4.27, 5.28–5.36) and design/plan.json (`validate_plan` returns `[]`; `design_summary`: 5 layers, 36 targets, 32 tests, 0 gaps). Every numbered section of the filed text is a section here, with the filed number as minor id (triage G1, recommended form); the comparison §35 is 5.35 and states nothing. Two departures from the plain filed numbering:

- **1.2(c)** is new (triage G6): the count of retained places for every number field, of which the filed §2 statement is the case at a scenery.
- **5.36** holds the theorem of the filed §29. The filed route of that theorem uses §30(c), and §30 (all five clauses) uses the definitions of §29, so §29 and §30 would need each other at the level of sections, a CYCLE under the Needs rules. Following the rule ("the part that stands on the later section becomes a new section at the end of the layer"), 5.29 keeps the definitions and its statement on total and earn, and the theorem moved to 5.36. The Conventions table maps "§29, its theorem" to 5.36, and 5.31 needs 5.36.

The README is in the TauCetiRoadmap shape: overview (531 words; supplier roadmap, so the end goal and the chain to it come first), How to read the build, Conventions (numbering table, the suppliers' numbering table, the citation form, statuses, universe and scales, WAPI and PrismAPI, notation, letters with two meanings, conventions with witnesses, formal statements, universes), Layers 1–5 each ending with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts, References.

## Suppliers and the citation form

| Supplier | State on 2026-12-26 | Ids used | Form |
| --- | --- | --- | --- |
| InterpolationAtRetainedPlaces (Part I, the base) | board triage only; no design PR, no content PR, not in ORDER.txt | its triage C1: filed §N → k.N (§§1–4 → 1.x, 5–11 → 2.x, 12–14 → 3.x, 15 → 4.15, 16–19 → 5.x, 20–21 → 6.x) | per section in Dependencies; Needs pointer |
| SimultaneousArithmeticRealization | three submitted design PRs on the board (#45053 at 0a2018a, #45010 at 82ffd1f, #45034 at d96a925), identical headings; not in ORDER.txt | 1.1, 1.2, 2.7–2.9, 3.12–3.15, 4.16, 4.17 | per section in Dependencies; Needs pointer |
| ObstructionToMixingPartIII | submitted design PR #46257 (826a38b); not in ORDER.txt | 6.20, 6.20(c), 6.21(b), 6.21(d) | per section in Dependencies; Needs pointer |
| HyperfiniteLengthCategories, PartII, PartV | accepted board designs, ORDER.txt 528, 526, 531; no PR | I: 2.4, 2.5, 3.6–3.8, 4.9–4.11; II: 1.1, 1.2, 4.12, 5.14; V: 1.1(c), 1.2(d) | per section in Dependencies; Needs pointer |
| RestrictionSpacesOfStationsPartII | accepted board design, ORDER.txt 625; no PR | 1.1–1.4, 3.13, 5.19 (3.8, 3.9, 5.19(a) under consumers only) | per section in Dependencies; Needs pointer |
| GlobalAndLocalRegisters | content PR #9167 | 1.1–1.4, 2.5, 3.7–3.9, 5.15 | signed on Needs |
| SimultaneousFeasibilityOfPrices | content PR #8975 | 1.3, 1.5, 1.6 | signed on Needs |
| RestrictionSpacesOfStations, PartIII, PartV | content PRs #9131, #9112, #9182 | I: 1.1, 1.2, 1.4–1.7; III: 1.2, 1.6, 2.7, 2.9; V: 1.5, 3.10–3.14 | signed on Needs |
| PressureLawsAndTaggedPackets, PartII, PartIII, PartIV, PartXI | content PRs #7656, #8410, #8415, #8422, #8338 | PL: 1.1, 1.4, 1.5, 1.7, 1.9, 2.1, 2.3, 2.5, 2.6, 2.12, Conventions; II: 1.3; III: 3.7; IV: 1.1, 2.2, 5.10; XI: 1.2 | signed on Needs |
| DiophantineApproximationAndTranscendence | on main | 0.3 | signed on Needs |

The section gate read the open-PR suppliers at their heads (GLR #9167 at 7c69287, SFP #8975 at a3ca37f, RSS #9131 at 6d21986, RSS III #9112 at cd41dea, RSS V #9182 at 6bc38e1, PL #7656 at 4300cfd, PL II #8410 at b8bf580, PL IV #8422 at 9924448, PL XI #8338 at 820666f). Every cited id of these and of the board texts was checked in the copies fetched for this job (supplier READMEs via `roadmaps show`; SAR and OTM III designs via `gh api` contents at the heads above, read-only; HLC and RSS II designs in the board checkout). The SAR designs' 1.2(e) holds Ready(tol), 3.12(b) the base n·#D/ρ, 3.15(c) Quality, 4.16(a) Hospitality, 4.17(a) Score and Uniform, as the filing assumes.

**Merge order.** The candidate check placed this roadmap after RestrictionSpacesOfStationsPartV, its last supplier in ORDER.txt. InterpolationAtRetainedPlaces, SimultaneousArithmeticRealization and ObstructionToMixingPartIII are not in ORDER.txt; the intake must place this roadmap after them as well once their designs are accepted.

## Settlement of the triage items

- **G1 (ids).** Applied, with the minor id = filed number; plus 5.36 for the §29 theorem (cycle, above). The table is in the Conventions.
- **G2 (supplier ids).** Applied. Where the triage's PL ids differ from PL's README it is the README's: §1(d) → 1.5, §2/§2(b) → 1.7, §3 → 1.9, §4 → 2.1, §5 → 2.5, §5(b) → the image clause of 2.3, §6 → 2.6, §10 → 2.12. HLC II §12(a) → HLC II §4.12(a) and §14 → §5.14 (the HLC II design's numbering, which GLR's design also uses). SNM §21 is SimultaneousNearMinimizers §4.21 and RSS VI §2 is RestrictionSpacesOfStationsPartVI §1.2; both are named under Downstream consumers only.
- **G3 (WAPI).** Not applied, by its own contingency clause: all three SAR design heads define houses, Audience, hosts, Hospitality and Uniform(K0) under WAPI ("an estate is defined under WAPI"). So Privileges, the premises, provisions and the choreography carry WAPI, as filed, and the theorems of 2.13–2.15, 3.19(c) and 5.28 are stated under WAPI, as filed. OffBook, Score, Booking and Layers 3–4 are WAPI-free.
- **G4 (§19(a)).** Departed from, in favour of the filed text: the filed route through DiophantineApproximationAndTranscendence §0.3 is carried (citations as filed), with Mathlib `NumberField.Embeddings.finite_of_norm_le` named beside it as the direct form. DiophantineApproximationAndTranscendence §0.3 states finiteness for bounded naive height and Northcott finiteness for bounded absolute height (Tau Ceti `TauCeti.finite_setOf_absMulHeight₁_le`), not for bounded house; the route therefore writes the step Habs(α) ≤ e^r for an algebraic integer with all conjugates ≤ e^r, through the Mahler measure (`TauCeti.mahlerMeasure_eq_absMulHeight₁_pow`). The triage's claim that §0.3 states the house form with `TauCeti.finite_setOf_isIntegral_house_le` is not what §0.3 on main says (it names `TauCeti.finite_setOf_naiveHeight_le` and `TauCeti.finite_setOf_absMulHeight₁_le`).
- **G5 (many-input forms).** Part I has no design, so the "otherwise" settlement applies: 4.23 and 4.26 are stated as filed, and the README says once (Scope and ownership; Locators of 4.23 and 4.26) that InterpolationAtRetainedPlaces §3.13(b) and §2.10(b)–(c) are their one-input cases and that §3.14(c) is a parallel bound, not a case. No Part I section is derived from this part. Proposed below for Part I's design: state §13(b) and §10(b)–(c) in the J-input form.
- **G6.** Applied as 1.2(c), T1, with its own route (Mathlib `NumberField.Embeddings.card`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`).
- **G7.** Applied: the six hypotheses stay hypotheses; the square root of −1 in 2.13 is explained by a Check; L nonempty and K Galois are kept in Layer 4.
- **G8.** Applied: the Conventions list the letters with two meanings; plan.json proposes Lean names not used by the library (e.g. card_retainedPlaces, finite_commonPrice_lt, retail_pick). The README backticks no own Lean name.
- **G9.** Applied: every T2 comparison in 1.1, 1.8, 2.10–2.12, 2.15 and 5.28 names the two compared terms and the clause of HyperfiniteLengthCategoriesPartII §5.14 that decides it.
- **G10.** Applied: manuscripts by printed number and page (checked below), library by path and declaration name.
- **G11.** Applied as the Conventions bullet "Formal statements" (1.2(c), 3.16(a), 3.18, 3.19(a), 3.19(b), 4.22(c)); `Suggested.lean` is not a deliverable of this lane.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 levels | mid, high | level(mid) = EjS_17 and level(high) = EjS_50, the two ends of [EjS_17, EjS_50] | holds with equality at the ends | none |
| 1.1 T⁴ ≺_v(sharp) n | T = QN_(7·10^8); T = QN_(4·10^8) | 7·10^8 > K + 1 = 510000001, so Ej_54^k < Q_(K+1) ≤ T; 4·10^8 < K − 1 puts T below Q_(K−1) < Slack_i ≤ Ej_0 | holds; fails for the smaller index | Check added |
| 1.1 order of scales | floorG against EjS_17 | Slack_(6·10^8) ≤ Slack_0 = Q_K = Ej_0 < Ej_17 | floorG < both views; params(EjS_54, EjS_50) undefined | Check added |
| 1.1 testable L | Cloud index 6.4·10^8 against 0 | Cloud_i below the horizon for i > 0; Cloud_0 = exp(Q_K) above it | holds (index > 0) | none |
| 1.2(c) count | ℚ(i), Π = {2, 3}; ℚ; Π = ∅; ℚ(2^(1/3)) | 4 places, groups 2·(1/2) = 1; 1 place per prime, weight 1; 0 places; 3 per prime, 3·(1/3) = 1 | holds; Galois not needed; prime-ideal count gives 2 for ℚ(i) | clause added (G6), Checks |
| 1.2 stage | pad = 0 | ratio 0 ∉ [1, G_I] | excluded by pad ≠ 0 | none |
| 1.3(b) keys | U = ∅ | keys = mask(none), tables (ℤ-valued maps on a finite type: countable), win(j), nil(a) | countable | none |
| 1.5 Runnable at logHorizonCore | A = logHorizonCore | 1 ≤ A and A ≺ N0^6 = J (2.10) | holds | none |
| 1.6(a) pick/poke | one slot, one row, pad = 2 | pick_1∘poke_1(x) = x; poke_1∘pick_1(x_0, x_1) = (0, x_1) | left inverse only | Check added |
| 1.6(a) vol(Raw) | W = (1/pad)·Σ over slots × Pad × Rows of ω | W = Σ over slots × Rows of ω, so vol(Raw) = width | holds | none |
| 1.6(a) strut | Rows = {1, 2}, M the swap | strut(M)² = strut(M²) = strut(1) = id | holds | Check added |
| 1.6(b) s ≺ 1 | s ≤ 1/N, N ≥ G_I^10000 | 1 ≺_v(G) G_I gives N not moderate | holds | none |
| 1.7(c) rates | full, gate | rate(full) = 2·volume = vol(Pair r); rate(gate) = volume = vol(S r) | holds; doubling the gates violates Quality | Check added |
| 1.8 airy | volume = Ej_14·width ≤ Ej_14·Q_(5·10^8) | 5·10^8 < K, so Q_(5·10^8) < Ej_0; product below Ej_17² | moderate at level(v) | route corrected to these terms |
| 1.9 base | n = 10 | logUnit = ⌊14.427⌋ = 14, base = 16384 ≤ e^10 ≈ 22026 < 32768 = 2^15 | floor needed | Check added |
| 2.10 logHorizonCore ≤ N0^5 | exponents 5 and 4 | 57/10^5 = 0.00057 ≤ 640/2^20 = 0.000610; 512/2^20 = 0.000488 < 0.00057 | 5 is least | Check added |
| 2.10 width ≤ M | N0 ≥ 2^40 | (2N0^5)^(17/16) ≤ N0^6/2 ⟺ 2^2.0625 ≤ N0^0.6875 (≥ 2^27.5) | holds | none |
| 2.10 H^10000 ≤ hexp(N0^40) | log H = N0^30·log 2 | 10000·0.6931·N0^30 ≤ N0^40 ⟺ 6931 ≤ N0^10 | holds | none |
| 2.11 logUnit bounds | x = 1, 2, 3, 10 | logUnit = 1, 2, 4, 14; products 0.693, 1.386, 2.773, 9.704 in [x − 1, x]; nearest integer at x = 2 gives 3·0.693 = 2.079 > 2 | floor needed | Checks added |
| 2.11 rolls/2 ≤ W | n = 1 (standard, degenerate), n ≥ 2 | W = 0.693·rolls at n = 1; ((n − 1)/n)·rolls ≥ rolls/2 for n ≥ 2 | holds | none |
| 2.11 dial clauses | d^10000 ≤ N; n ≤ H; s^(−1000) ≤ z | 2·10^6·Qb/2^13 ≤ Qb^76; 2^(idx^(10^9+1)) ≤ 2^(30·Qb/2^13); 1000·2^(40·Qb/2^13) ≤ 2^(Qb^21) | hold (Qb = 2^(idx^(K+1)) infinite) | none |
| 2.11 bell large | Ej_20, Ej_4 | 20 > 4; 1 ≺_(Ej_4) Ej_4 false | Ej_20 large, Ej_4 not | Check added |
| 2.12 capacities | padCard; 2·bar | Ej_14·Cloud_(6.4·10^8)² < Cloud_(6.3·10^8); 2·Q_(3·10^8) ≤ Q_K ≤ Ej_1 | hold | none |
| 2.13 premises | field ★ℚ(√−3) | Galois, totally complex, no i; Uniform speaks only of fields with i | no claim made, as stated | Check added |
| 2.15 Runnable clauses | ★L_I = Ej_16; ★G_I = EjN_55 | Ej_16 < Ej_17 moderate; 1 ≺_(Ej_50) Ej_55 | hold | letters L_I, G_I made explicit |
| 3.16(a) form | ℚ, one lane, A = (1/2); d = 2 and d = 1 | form = 2y − x = 2(y − x/2); with d = 1, act((1/2)) = 0 and form = y ≠ y − x/2 | hypothesis needed | Check added |
| 3.16(b) place | pad = 2 | letters (x_0, x_1; y) and (x_0, x_1′; y) have different places | injective | Check added |
| 3.17 tix | n = 0, 1 | tix = 1, 1/4 | positive | Convention witness |
| 3.17 Print | ε < 0 | widths of sku(d) equal the flyer's; w ≤ w + ε false | Print(sku(d), ε) fails | Check added |
| 3.18 pick | U = {u, w}, (e_u, h_u) = (1, 1), (e_w, h_w) = (0, 0), query (1, 1/2) | regret(u) = 1/2, regret(w) = 1; height-only selection picks w with entropy shortfall 1 > 1/2 + tix | both shortfalls needed | Check added |
| 3.19(a) finiteness | ℚ, r = 1; r = log 2; σ empty | a ∈ {0, ±1, ±2, ±1/2} (7); a ∈ {0, ±1} (3); one family | finite; without clearing 1/2^k infinite | Check added |
| 3.19(b) boxes | ε = 1/4, b = 1; ε = 1/2, x = ±0.4 | nine values −4..4; ⌊−0.8⌋ = −1 ≠ ⌊0.8⌋ = 0, truncation gives 0, 0 with gap 0.8 > ε | floor needed | Check, witness |
| 3.19(c) runbits | Ejbits_30 − 1 | Ejbits_30 = Qb^31 ≥ 1, so no natural-number truncation | defined | none |
| 4.20 par = base | ℚ(i), #L = 2, pad = 3 | #D = 12, base = 12n/3 = 4n = rods·n (rods = 4) | holds; n·deg = 2n would be #L times too small | Check added |
| 4.21(a) fresh inputs | u_j < 0 | Fits forces 0 coordinates; α a point, e_x = 0 ≥ C·Σ u_j | holds | Check added |
| 4.22(b) curtain | ℚ, kit (1) (surcharge 1), x_j = −1, y = 1, q = 0 | form coordinate 1 + #J ≤ e^(8 + log(#J + 1)) = (#J + 1)·e^8; without log(#J + 1): e^8 ≈ 2981 | log(#J + 1) needed for #J ≥ 2981 | Check added (a first draft assumed surcharge 0, impossible since surcharge ≥ 1; corrected) |
| 4.22(c) blurring | A = (2), (1); x = 3 | act = 6 ∈ 2ℤ; 3 odd | holds; (1) not blurred by 2 | Check added |
| 4.23 roller | ℚ(i), #L = 1; ℚ(2^(1/3)) | #Gal = 2 = D, Σ_σ #L·p = 2p = C·p; #Aut(ℚ(2^(1/3))) = 1 ≠ 3 | Galois needed for the sum | none (K Galois kept) |
| 4.24(i) value bound | g = 1 | 2·e^(−5) ≤ e^(−1) as 2 ≤ e^4 ≈ 54.6; with forms of size e^(W − g): 1 + 2e^(−1) ≈ 1.736 > e^(e^(−1)) ≈ 1.445 | slack 4 needed | Check added |
| 4.24(iv) gap ≥ 0 | m = 1, g ≤ W | H(output) ≤ H(supplement_1) ≤ #I·C·D·(W + 2e^(−g)) | holds | none |
| 4.25 cost identity | C = D·#L | D²·#L = C·D | holds | none |
| 4.26 utility | one input; A = 0, u = v = 0 | utility = u + 2 + max(0, v − n·t·ℓ) + slush, Part I's cap; entropy #J·C·log 3 ≤ C·(2#J + slush) | holds; 2#J needed once #J·log 3 > slush | Check added |
| 4.27(iv) | depth = 0 | the term #primes·depth·(boxOffice − entry) vanishes | consistent with (iii) | a draft Check claiming that a sale at depth 0 saves nothing was removed: it depends on how Q treats exact reads at depth 0, which I did not verify |
| 5.28 frost and tix | N0^40 against 1000·Qb^76·log 2; n = Ej_74 | 2^(40·Qb/2^13) ≫ Qb^76; Ej_74^(−2) = 2^(−2·Qb^75) > 2^(−100·Qb^76) = trim | holds for n = Q_(10^9); fails for n = Ej_74 | Check added |
| 5.29 earn | x = y = 0, slot (1, 2) of thickness 1, A = 0 | Fit holds (1, 2, 1 ≤ master); total = 0, earn = −log 2 ≈ −0.693 | earn may be negative | Check added |
| 5.30(a) m(n)/n | n = 10, s.t = 1/4 | m = ⌈2.5⌉ = 3, m/n − s.t = 0.05 ∈ [0, 0.1); floor gives −0.05 | ceiling needed | Check added |
| 5.30(c) widths | master against n, rolls | master ~ Q_(3·10^8)² < Q_(5·10^8)/2 = rolls/2 and < n | holds | none |
| 5.30(d) factor | m = 8, 3 | discFactor = 1, 4 | as stated | Check added |
| 5.30(e) X | y = 0, overhead = 0 | X = 4 + 0 + 0 + 2(n·s.t + 1) > 6 | X ≥ 6 | none |
| 5.32 nil sale | ℚ(i) | Σ diff = diff(2) = log 2 = rd | matches the discriminant term | Check added |
| 5.33 cube | slot (1, 2), t = 1 | μ = log 2, ν = 1/2; stock at total x, not x − log 2 | as stated | Check added |
| 5.34 1/N tiny | Ej_75 against Ej_50 | Ej_50^k < Ej_75 for every standard k | holds | none |
| 5.36 stock theorem | a = max(min(e, r/par), 0), e moderate at Ceiling | 0 ≤ a ≤ Ej_50^k < Ej_55^4 = ceiling | caps met | none |
| Context (every Layer 4 statement) | L empty | C = 0, every bound 0 ≤ … trivial | kept L nonempty as filed | none |

## Notions moved down from later roadmaps

None. Every notion this roadmap uses is stated by a supplier earlier in the family's supply direction or in the libraries.

## Proposed Part IIs and proposals to other designs

- For the design of InterpolationAtRetainedPlaces (Part I): state §13(b) (the spin) and §10(b)–(c) (masked cap and coat) for a finite family J of inputs with a common denominator in O_K. Then 4.23 and 4.26 here would be citations of Part I, and the roller of 4.23 a wheel with J inputs (triage G5, preferred settlement). This needs a revision of 4.23 and 4.26 once Part I's design exists.

## Gaps

None (plan.json `gaps` is empty).

## Ownership against open work

`roadmaps grep -i --readme-only 'soundstage|playhouse|minimax regret|InterpolationAtRetainedPlaces|NilSale|nil sale|OffBook|Choreography'` (main and the open heads, 2026-12-26): no other roadmap states these objects; the hits are the suppliers' consumer notes naming this family, and OnlineConvexOptimization's minimax regret of a game (another object). `roadmaps overlaps InterpolationAtRetainedPlacesPartII`: "No roadmap InterpolationAtRetainedPlacesPartII on main or in an open roadmap pull request". The 154 open roadmap pull requests listed for this job were searched through `roadmaps grep` at their heads.

## Sources

All three sources are recorded in sources.toml under the family's keys (OAI26TSF, OAI26BSD, OAI26lib; `sources check`: 0 problems). cited_for now names README ids. Locators checked in the cached extractions:

| Locator | Witness |
| --- | --- |
| OAI26TSF Section 8.2, p. 171 | OAI26TSF line 8440, under the page marker 171 |
| OAI26TSF Theorem 8.19, p. 175 | OAI26TSF lines 8641–8643 (running head 175) |
| OAI26TSF Section 15.1.1, p. 398 | OAI26TSF line 19872 |
| OAI26TSF Theorem 15.1, p. 399 | OAI26TSF line 19906 |
| OAI26TSF Section 15.1.4, p. 401 | OAI26TSF line 20017 |
| OAI26TSF "Cancellation of the discriminant in the height bound", p. 412 | OAI26TSF line 20565 (running head 412 at line 20547) |
| OAI26BSD Definitions 3.29, 3.30 (pp. 50, 51); Section 3.5.1 (p. 62); Definition 3.42, Proposition 3.43 (p. 63) | OAI26BSD lines 2451, 2480, 3054, 3067, 3077 |

The OAI26lib files cited were all read at commit 25d68c0: 36 of them were missing from the cache and were fetched through the sources service without a manifest (no new key). Declarations named on the Locators lines were checked against the files; examples with file lines: AM/Budget.lean StageData :41, StageLimits :55, Soundstage :70, params :84 (the filed lines); AM/Scenery.lean retain_card :61, group_mass :93, group_disjoint :97; AM/Drum.lean core :25, width :38, gap :63, On :67, start :75; AM/Premises.lean Premises :24, premises :32 (the filed range 19–90); AM/Provisions.lean Provisions :22, runnable :45; AM/Playhouse.lean Playhouse :16, airy :55, coin :63; AM/Menu/Retail.lean Box :17, Retail :31, index_spec :61; AM/Menu/Baskets.lean baskets :10 (it uses `NumberField.Embeddings.finite_of_norm_le`); ER/Dense/Canopy.lean logUnit :11, Canopy :21. Witnesses: OAI26lib line = file line + 4 in each extraction.

No text is missing; no needs-references file was written.

## Statements new with the sources

The references are the collection's manuscripts and its library only. The classical inputs are cited to Mathlib and Tau Ceti: the number of embeddings of a number field (`NumberField.Embeddings.card`), the algebraic closure of ℂ_p, the order of a Galois group, Northcott finiteness (DiophantineApproximationAndTranscendence §0.3). Every object of 1.1–5.36 (soundstages, sceneries, productions, playhouses, the drum and the pitch, premises, booking, provisions, flyers, Retail, finite menus, batches, rollers, looms, discounts, the guest ceiling, the four supplies, adverts, stock, nil sales, keys) and every theorem about them is, as far as I can tell, new with the collection's library; 4.27 is its form of OAI26TSF Theorem 8.19, compared in 5.35. The minimax selection of 3.18 and the box lemma of 3.19(b) are elementary.

## Checks run

- Dependency check (`gate --candidate … --only InterpolationAtRetainedPlacesPartII`):

  ```
  candidate: InterpolationAtRetainedPlacesPartII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
  depcheck: 153 roadmaps, 802 edges, 0 problem(s)
  ```

- Section check (`gate --sections … --name InterpolationAtRetainedPlacesPartII`):

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); GlobalAndLocalRegisters (#9167 at 7c69287); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1)
  sections: 0 finding(s) against 560e1bfa50db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- `roadmaps resolve` lists only the board-only suppliers (InterpolationAtRetainedPlaces, HyperfiniteLengthCategories I/II/V, SimultaneousArithmeticRealization, RestrictionSpacesOfStationsPartII, ObstructionToMixingPartIII) and GlobalAndLocalRegistersPartV (named under Downstream consumers), each found in the board texts listed above; Lean names found nowhere: none. The Mathlib and Tau Ceti names were checked at the pins by hand: `NumberField.Embeddings.card` and `NumberField.Embeddings.finite_of_norm_le` (NumberTheory/NumberField/InfinitePlace/Embeddings.lean lines 61, 109), `PadicComplex.charZero` and `PadicComplex.isAlgClosed` (NumberTheory/Padics/Complex.lean lines 248, 252), `IsGalois.card_aut_eq_finrank` (FieldTheory/Galois/Basic.lean line 106), `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow` and `TauCeti.finite_setOf_absMulHeight₁_le` (TauCeti/NumberTheory/Height/Absolute.lean lines 161, 190), `NumberField.house` (Mathlib).
- The worker's `depgraph.supplier_edges` finds exactly the 18 suppliers above and no consumer (the Downstream consumers section creates no edge); `depgraph.sign_problems`: 0. Residue scans (`scan_process_residue`, `scan_tex_residue`, `scan_latex`, `scan_private_paths`, `scan_pr_numbers`, `scan_target_ids`): 0 hits.

## Filed text

| Filed § | Here | Status |
| --- | --- | --- |
| Scope (family, headline, six hypotheses, page classes) | Summary; Conventions (WAPI and PrismAPI); Downstream consumers; Scope and ownership | reworded; the six hypotheses and their suppliers are carried under Downstream consumers (Part III/V compose them), and WAPI/PrismAPI in Conventions |
| Statuses (T1, T2, given cited) | Conventions, "Sources and statuses" | reworded |
| Owned elsewhere | Conventions (suppliers' numbering table); Scope and ownership; Exact supplier contracts | reworded, ids mapped (G2) |
| Notation | Conventions, "Notation" and "Letters with two meanings" | reworded |
| §1 | 1.1 | reworded (T2 comparisons named) |
| §2 | 1.2 | reworded; new clause 1.2(c) beside it (G6) |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
| §6 | 1.6 | reworded |
| §7 | 1.7 | reworded |
| §8 | 1.8 | reworded |
| §9 | 1.9 | reworded |
| §10 | 2.10 | reworded |
| §11 | 2.11 | reworded |
| §12 | 2.12 | reworded |
| §13 | 2.13 | reworded (WAPI kept, as filed) |
| §14 | 2.14 | reworded (WAPI kept) |
| §15 | 2.15 | reworded (WAPI kept) |
| §16 | 3.16 | reworded |
| §17 | 3.17 | reworded |
| §18 | 3.18 | reworded |
| §19 | 3.19 | reworded; the route through DiophantineApproximationAndTranscendence §0.3 kept as filed, with the Mahler-measure step written out |
| §20 | 4.20 | reworded |
| §21 | 4.21 | reworded |
| §22 | 4.22 | reworded |
| §23 | 4.23 | reworded |
| §24 | 4.24 | reworded |
| §25 | 4.25 | reworded |
| §26 | 4.26 | reworded |
| §27 | 4.27 | reworded |
| §28 | 5.28 | reworded |
| §29 | 5.29 (definitions, total and earn) and 5.36 (the theorem) | moved: the theorem stands in 5.36, since 5.29 and 5.30 would otherwise need each other |
| §30 | 5.30 | reworded |
| §31 | 5.31 | reworded |
| §32 | 5.32 | reworded |
| §33 | 5.33 | reworded |
| §34 | 5.34 | reworded |
| §35 | 5.35 | reworded (comparison) |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- 1.2(c), the count of retained places for every number field, with its route and Checks.
- 5.36 as a section of its own for the §29 theorem.
- The Conventions: the two numbering tables, the citation form, the letters with two meanings, the conventions with witnesses, the formal-statements bullet.
- Checks in 1.1, 1.2, 1.6, 1.7, 1.9, 2.10, 2.11, 2.13, 3.16–3.19, 4.20–4.22, 4.24, 4.26, 5.28–5.30, 5.32, 5.33, and the Examples of each layer.
- Supplier contracts with the declarations used: Mathlib `PadicComplex.charZero`, `NumberField.Embeddings.finite_of_norm_le`; Tau Ceti `TauCeti.finite_setOf_absMulHeight₁_le`, `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow`.
- Needs lines name PressureLawsAndTaggedPackets §2.1 (WAPI), §2.3 (Grading), §2.12 (Packets) and PressureLawsAndTaggedPacketsPartIII §3.7 (PrismAPI) at the sections that assume them; the filing names these only in its Scope or in some sections.

## Doubts about the filed text

- **§19(a), route.** The filing says the algebraic integers of degree ≤ [K : ℚ] and house ≤ e^r form a finite set "by DiophantineApproximationAndTranscendence §0.3". That section on main states finiteness for bounded naive height and for bounded absolute height at bounded degree, not for bounded house. The citation is carried; the route adds the step from house to absolute height for algebraic integers (Mahler measure). Not a doubt about truth.
- **§29 and §30(c).** The filed theorem of §29 uses §30(c), which uses §29's definitions; carried by moving the theorem to 5.36 (above). The statement is unchanged.
- **§10, n₀.** The filing writes n₀ = 2^⌊Qbits_K/2^20⌋; ObstructionToMixingPartIII's design writes the exact quotient. They agree, since 2^20 divides Qbits_K = 2^(idx^(K+1)) (ObstructionToMixingPartIII §6.20(a)). Recorded as a plain clarification.
- None of the filed statements was found false in the adversarial pass; every status is carried as filed.
