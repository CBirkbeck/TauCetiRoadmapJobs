# Review of PressureLawsAndTaggedPacketsPartX (pull request #8814 at da3edb7)
**Verdict:** accepted

**Summary.** Accepted: no finding. The three remarks of the previous review are repaired: Layer 3 and 3.10(f) now state the layout supply for totally complex fields only, the description says the same, and the circle constant no longer shares the letter π with the element of a layer structure. Every numerical claim I recomputed holds, `Suggested.lean` elaborates with `sorry` as its only warning, and all 101 supplier citations exist and state what is used. There is one small correction (the title of the new Check of 3.10 says more than the Check shows), not blocking. One licence question is left for the human reviewers.

## C01 — The Check "Layouts needs K totally complex" shows failure only in odd degree

A reader takes the title of the last Check of 3.10 (line 447) as saying that what 3.10(f) gives fails at every field that is not totally complex. The body shows less: a design needs an owner map Arch K → J with fibres of two elements, so n_K is even, and the conclusion fails at ℚ and in every odd degree. For a field of even degree with a real place, such as ℚ(√2), the argument says nothing: its two embeddings form one fibre, so owner maps exist, and whether a good design with a valid layout exists there is settled neither by the text nor by the library, which builds its designs under total complexity only.

The title would be right as "Layouts fails in odd degree" or "The restriction of 3.10(f) cannot be dropped"; the body can stay as it is.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a), (a′) rational ideals | M = ℤ, K = ℚ, I = 2ℤ; M = ℤ/2 | rational(2ℤ) = ℚ ∋ ι(1), 1 ∉ 2ℤ; K ⊗ ℤ/2 = 0, 𝔹_M = (ℤ/2)^n, only saturated ideal 𝔹_M | holds; Checks true | none |
| 1.1(d)(iii) coding | α = β = Z = ∅; β ≠ ∅ | no map O_K → ∅; a map β → Z forces Z ≠ ∅ | holds with Z nonempty | none |
| 1.2 tags | n = 0 | tags(v, 0) = 𝔹, port everything, Tagged(v, b, 0, x) true as Tag of order 0 | holds | none |
| 1.3 depths, Paid ⇔ Hit | d ≤ 0 | bound exp(−p^j d) ≥ 1, so gauge = 𝕎, digit = 𝔹; library `paid_hit` is the same equivalence | holds | none |
| 1.4 decoders | ℚ at 2; ℚ(i); 1 on a nonzero world | π = 2, r = 1; −i(1 + i)² = 2 ∈ L_2, 4·hear x at level 4; 1 on hue, 1 ∉ L_1 ⊇ noise | holds | none |
| 1.5(c) depth transfer | m ≤ L, λ ≥ 0 | m·fee = λr_o(rate + (m/L)ε) ≤ λr_o(rate + ε); λr_s·aμ ≤ fee gives the inclusion into T(1, r_s) | holds | none |
| 1.5(e) seed routing | ε = 1/10, a = 1, b = (0.9, 1.1), c = (0.8, 1.3); ε = 1 | δ ≈ 2.57·10⁻⁶⁰ ≤ 10⁻³; w·b ⊆ (0.8775, 1.1275); 1.7·0.8 = 1.36; ε = 1 forces b_c ≥ 5a/2 > 2a | holds | none |
| 1.6 purchases | q = 0 | both sides Q_z(v, 0, t + t′); library Gift, Funded, free agree with (a), (c), (d) | holds | none |
| 2.7(f) split bound | g = 1, t = 0 | cost 0.000503018; bound 10e⁻³² + 4e⁻⁷ = 0.00364753 < e⁻¹; #Pad(e⁸) = 5961, #Pad(e + e⁸) = 5967 | holds | none |
| 2.7(g) liveness sizes | g = 1 | log(e + e⁸) = 8.00091 ≤ 8 + log 2 = 8.69315 ≤ 32 | holds | none |
| 2.8 gates | C_f = 10⁶ + 1, W = 0 | B_f = 1000·16000017 = 16000017000 ≥ 1 | holds | none |
| 3.9(a′), (a″) chip systems | 9 × 9 grid; 5 × 5 grid | √2/4 = 0.353553 < e⁻¹ = 0.367879; ±(0.24 + 0.24i) are 0.678823 apart; 4e² = 29.5562 | holds | none |
| 3.9(d), (e) geometric bound, charge | n = 1, h = 1/2; H = 1, N = 324 | e^b ≤ 1.5e^b but not ≤ 0.5e^b; (H + 1)κ − i = D − 1; 972e⁻⁹⁷² ≤ 1 | holds | none |
| 3.9(f), (f′) digit supply | grid; ℚ(i) wide | charge(1, 324) = 1945 (also by `norm_num`); 4·81² = 26244, charge 157465 | holds | none |
| 3.10(a) units | K = ℚ; one infinite place | u = 2^(j+1), w = (j + 1)log 2 − h > W once 2^j > e^(W+h); no σ off v | holds | none |
| 3.10(c) signed cells | n = 0, 1; W = 0 | n = 1: inside (0, +) ⇔ 0 < x < 1/2; abs(axis) ≤ (e^W/2)(1 − 2^(−n)) | holds | none |
| 3.10(d) parcels | K = ℚ, k = 0, 1 | 1 class; 2 classes, representatives bounded by 2r_ℚ, r_ℚ ≥ 1 | holds | none |
| 3.10(f) generality | K = ℚ; ℚ(√2); totally complex K | ℚ: no design, Scale(1, 2, 1) and Fit(1, (1, 1.5)) hold, so it fails; ℚ(√2): owner map exists, undecided | holds as stated | C01 (title) |
| 3.10(f) constants | A = g = 1; library overhead | 14400 + 960 = 15360 ≤ 250000; 1 + H(1000H·AH)(3000A) + H = 1 + 3·10⁶A²H³ + H | holds | none |
| 4.11(c), (c′) constant | grid, #𝒞 = 81; #𝒞 = 30 | C₀ = 324000973000649; log₁₀(10⁴⁰C₀) = 54.51 < 434294; 4.00002·10⁵²/10⁵³ = 0.400002 < 0.41; C₀ > 10¹⁴ | holds | none |
| 4.11(a)–(b) GateStepAll, GateStep | library `transmission`, `gates` | conclusion for every F; `gates` restricts to Galois F; Games premise asked under Laws | consistent | none |
| Headline: `digitizes_focus`, `digitizes_wide` | S = ∅; `simp`, `rfl`, empty family | empty family proves the S = ∅ instance; all three one-tactic probes leave the goal open | not padding | none |
| Headline: `digitSupply` | K : Type, no Galois | library `supply` asks NumberField only; its `digitSupply` introduces Galois and totally complex and does not use them | holds | none |
| Headline: layout supply | A = 1 | library C := 1000000·A·A, so C = 10⁶; quantified over Galois totally complex K | holds | none |
| Headline: gate step | closed terms | PrismAPI (III 3.8), Local (III 4.10(a)), DigitSupply (3.9(f)), Layouts (3.10(f)); library composes them in two proofs | holds, parts T2 | none |
| Headline: tests read the world | d = 0; constant map | Paid(0, x) and Hit at depth 0 both hold; constant maps quiet and frozen; docstring names it not statable | consistent | none |

- Previous findings: R01 repaired (line 339 "Layouts for every totally complex number field"; 3.10(f) "for (K, π, B) with K totally complex"; a negative-control Check added); C01 repaired (the description now says "the layout supply over every totally complex one"); N01 repaired (3.9(a″) compares areas without the circle constant).
- Source locators checked against the text: OAI26RHE 3.6.3 (p. 244), Lemma 3.122 with "Reduction to bits" (p. 251), 3.6.6 (p. 255), 3.6.8 (p. 257) and its five paragraphs (pp. 258–260), Definitions 3.139 (p. 278) and 3.140 with "Encoding the archimedean coordinates" (p. 279); printed page equals page position; all as cited.
- OAI26lib at 25d68c0: 59 files opened, and the declarations named in the eleven Locators paragraphs found in them; statements read in full for charge, supply, digitSupply, layouts, high_exists, overhead, Digits, DigitSupply, Layouts, Scale, Fit, Engines, GateStep, transmission, gates, beacon, mix, Inside, Parcel, peel_one, Strip.peel, gauge, depth, Paid, paid_hit, Routed, Seeded, Gift, Funded, free, Localized, Step.e_zero.
- Library declarations at the pins: eleven of Mathlib (`IsCompact.finite_cover_balls`, `Ideal.absNorm_span_natCast`, `NumberField.Units.dirichletUnitTheorem.exists_unit`, `NumberField.Embeddings.card`, `NumberField.Embeddings.pow_eq_one_of_norm_le_one`, `Real.add_one_le_exp`, `Finite.exists_infinite_fiber`, `Nat.nth`, `IsLocalization.mem_map_algebraMap_iff`, `NumberField.RingOfIntegers.basis`, `NumberField.IsTotallyComplex`) and one of Tau Ceti (`MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two`, for any bounded set), each opened in its file.
- Cross-roadmap citations: 101 on the needs lines, resolved at the open heads of the eight parts of the family and on main for Isoperimetry (table below); the compared-only sections (GlobalFields §§3.3, 3.5; GeometryOfNumbersAndQuadraticArithmetic §4.4; IrreducibilityCriteriaAndPrimeDivisors §2.1; RankAndOrderOfVanishing §4.1) exist. No part of the family cites this roadmap on a needs line.
- Automatic checks: every check passed at this head. Re-run here: `depcheck: 121 roadmaps, 585 edges, 0 problem(s)`; `sections: 0 finding(s)`; no change outside the folder; `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Elaboration of `Suggested.lean`: three `declaration uses sorry` warnings (lines 108, 117, 128), no error; the nine elaborated types match README 3.9(a), (e), (f), (f′), and no binder is dropped.
- Filed text: 11 sections compared, with the scope, the notation, "Why it matters" and "Known sources"; departures: none. "With K totally complex" in 3.10(f) states precisely the range that Layouts of PressureLawsAndTaggedPacketsPartV §4.8(c) already has (board issue 40992, §10(f)).

Downstream use: GateStep and GateStepAll (4.11(b)–(c′)), consumed by PressureLawsAndTaggedPacketsPartXII through Engines; 8 clauses: C ≥ 1 → 4.11(c); F a number field, Galois or not → Mathlib `NumberField`, `IsGalois`; scene with tripods → PressureLawsAndTaggedPacketsPartV §2.3; setup over (F, S) → PressureLawsAndTaggedPackets §1.9; Laws → PressureLawsAndTaggedPackets §2.5; Engines(P, C) → PressureLawsAndTaggedPackets §2.10; the four premises → PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.10(a), 3.9(f), 3.10(f); Games → 2.7(g). Not statable at the pins, as the docstring says.
Downstream use: DigitSupply (3.9(f)), consumed by PressureLawsAndTaggedPacketsPartVI §3.12(a); 6 clauses: H ≥ 1 → ℝ; D ≥ 1 → charge ≥ 1; chip system → 3.9(a); K a number field → Mathlib `NumberField`; modes and Digitizes → PressureLawsAndTaggedPacketsPartV §4.8(b), transcribed as `Mode`, `Digitizes`; wide D′ → 3.9(e). Stated in Lean as `digitSupply`.
Downstream use: Layouts (3.10(f)), consumed by 4.11 and PressureLawsAndTaggedPacketsPartV §4.9; 7 clauses: A and C = 10⁶A² → 3.10(f); K totally complex → Mathlib `NumberField.IsTotallyComplex`; D → 3.10(f); Scale, Fit → PressureLawsAndTaggedPackets §2.9; designs, Good, Cube → PressureLawsAndTaggedPackets §§1.10 and 2.10; layouts, Valid, response tables → PressureLawsAndTaggedPacketsPartV §4.8(c); the chip system → 3.9(a)–(b). Not statable at the pins (no designs).

Overlap check: read PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartVI and PressureLawsAndTaggedPacketsPartXII (no roadmap on main was listed). Shared: DigitSupply, Layouts, Transmission, ConsoleSupply and the claims of PartV §§3.6(a)(v)–(vii), 3.6(c) and 3.7(a)–(b): PressureLawsAndTaggedPacketsPartV owns the statements and leaves their proofs to this roadmap, and both READMEs say so. The other four name this roadmap as the owner of the tests at stations, the two supplies and the proof of the gate step. Nothing is owned twice.

Source independence: 12 passages compared with 2 sources (OAI26RHE: Lemma 3.122, "Reduction to bits", "Multiplying the order at a prime P", "Encoding the archimedean coordinates"; OAI26lib: the comments and docstrings of Zoom, Roster, Seeding, Reports, DepthGauge, Gates, Encoder and Routing), none shared; largest share OAI26lib, in the locators of all 11 sections (OAI26RHE in 7, Neukirch99 in 1); contents compared with the OAI26lib folders Sharp/Test and Sharp/Payload and with OAI26RHE 3.6: independent. Sections merge several files each (1.1 four, 3.10 seventeen), 2.7 draws on two folders, and the order is the one the needs lines of 1.5, 2.7, 2.8 and 4.11 force; the manuscript's order 3.6.3, 3.6.5, 3.6.6, 3.6.8, 3.6.14 is not the layers'.

Research link: 4.11 proves the gate step that the packet estimates behind the OpenAI (2026) manuscript take as input (OAI26RHE 3.6), in a chain toward zeros of L-functions of elliptic curves over ℚ, rank equal to order of vanishing and finiteness of Ш; 3.10(a) rests on Dirichlet's unit theorem (Neukirch 1999). Rests on the README and on OAI26RHE 3.6.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance through OAI26lib (github.com/openai/math, 25d68c0), where I read digitSupply, layouts, transmission and gates. Field: number theory, which passes. No cited author or owner (OpenAI, Neukirch) matches the pull request's author.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scenes, frames, cells, slab_F(b) |
| 1.1 | PressureLawsAndTaggedPackets §1.3 | yes | yes | signal models and their projections |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | yes | yes | two-sided ghost sequences, Deep_k, branch(v, j), signal, A_inf |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Hit, Quiet, Tag, Carries, forward worlds |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, ports, All, hues, rates, markers, slopes; (d), (f) |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.5 | yes | yes | (c) germ stage, ports of preserved subgroups |
| 1.1 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, blind, frozen, (v)–(vii); (b) stations; (c) steps |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (d) slab laws; (e) markers from ceilings |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (d) Matches, separation of slopes |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | (e) product of positive elements on a hue |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | (d)(ii) finite interpolation; (d)(iii) separation on forward worlds |
| 1.2 | PressureLawsAndTaggedPackets §1.4 | yes | yes | two-sided ghost sequences, Deep_k, branch(v, j), signal, A_inf |
| 1.2 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Hit, Quiet, Tag, Carries, forward worlds |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes | yes | setups, desks on finite sets, PowerTag, Vanish |
| 1.2 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the tag rule along carries |
| 1.2 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Sound with its digit clause; Probing: quiet law, cold limit |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | (c) depth as an ideal; (e) linearity over A_inf |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | Witt prisms, PrismAPI with its fine clause |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (a) branch kernel; (b) tag rule under PrismAPI |
| 1.2 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, blind, frozen, (v)–(vii); (b) stations; (c) steps |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks, On, Window, Like |
| 1.3 | PressureLawsAndTaggedPackets §1.4 | yes | yes | two-sided ghost sequences, Deep_k, branch(v, j), signal, A_inf |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Hit, Quiet, Tag, Carries, forward worlds |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | (c) depth as an ideal; (e) linearity over A_inf |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks, On, Window, Like |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Hit, Quiet, Tag, Carries, forward worlds |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | layer structures at 2 and at p (strictness for m ≥ 2), padding, Local, (a) |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.5 | yes | yes | (c) germ stage, ports of preserved subgroups |
| 1.4 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, blind, frozen, (v)–(vii); (b) stations; (c) steps |
| 1.4 | PressureLawsAndTaggedPacketsPartVII §2.5 | yes | yes | (a) layers: twice, strict; levels; (b) Pure: quiet, level, next |
| 1.4 | PressureLawsAndTaggedPacketsPartVII §3.9 | yes | yes | (a) Decode; (b) transfer; (c) recovery; (d) decoding a prefix |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (d) slab laws; (e) markers from ceilings |
| 1.5 | PressureLawsAndTaggedPackets §1.9 | yes | yes | setups, desks on finite sets, PowerTag, Vanish |
| 1.5 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit (a/2 ≤ a_b, b_b ≤ 2a, b_b ≤ 1.7a_b), rate, SeedGate |
| 1.5 | PressureLawsAndTaggedPackets §2.10 | yes | yes | designs (owner fibres of two elements), Good, works, Gates, Engines over Galois totally complex K |
| 1.5 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | layer structures at 2 and at p (strictness for m ≥ 2), padding, Local, (a) |
| 1.5 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, blind, frozen, (v)–(vii); (b) stations; (c) steps |
| 1.5 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b) modes, Digits, DigitSupply; (c) Supplies, tint, layouts, Valid, Layouts for Galois totally complex K |
| 1.5 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks, On, Window, Like |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §2.5 | yes | yes | (a) layers: twice, strict; levels; (b) Pure: quiet, level, next |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §3.8 | yes | yes | (a) Prefix: track and specialize clauses, tint |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §3.9 | yes | yes | (a) Decode; (b) transfer; (c) recovery; (d) decoding a prefix |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §4.12 | yes | yes | g_ε = 32 − log ε, e^(−4g_ε) ≤ ε/100; (b) win at 0.9·Lε |
| 1.5 | PressureLawsAndTaggedPacketsPartIX §4.10 | yes | yes | (a) Supplies; (b) lane upshot; (e) targetWidth |
| 1.6 | PressureLawsAndTaggedPackets §1.6 | yes | yes | reads, tests and their order |
| 1.6 | PressureLawsAndTaggedPackets §1.7 | yes | yes | flows, contexts, Q, Dom |
| 1.6 | PressureLawsAndTaggedPackets §1.8 | yes | yes | flow laws: t ≤ u + reveals(s) gives Q(t) ≤ Q(u) |
| 1.6 | PressureLawsAndTaggedPackets §1.9 | yes | yes | setups, desks on finite sets, PowerTag, Vanish |
| 1.6 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Sound with its digit clause; Probing: quiet law, cold limit |
| 1.6 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit (a/2 ≤ a_b, b_b ≤ 2a, b_b ≤ 1.7a_b), rate, SeedGate |
| 1.6 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, blind, frozen, (v)–(vii); (b) stations; (c) steps |
| 2.7 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Hit, Quiet, Tag, Carries, forward worlds |
| 2.7 | PressureLawsAndTaggedPackets §1.7 | yes | yes | flows, contexts, Q, Dom |
| 2.7 | PressureLawsAndTaggedPackets §1.9 | yes | yes | setups, desks on finite sets, PowerTag, Vanish |
| 2.7 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Sound with its digit clause; Probing: quiet law, cold limit |
| 2.7 | PressureLawsAndTaggedPackets §2.3 | yes | yes | Grading: desk with e = log #α and ht = 0; merge |
| 2.7 | PressureLawsAndTaggedPackets §2.4 | yes | yes | Angular, flankFee |
| 2.7 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit (a/2 ≤ a_b, b_b ≤ 2a, b_b ≤ 1.7a_b), rate, SeedGate |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, ports, All, hues, rates, markers, slopes; (d), (f) |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches, games, sizes; (b) live |
| 2.7 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, blind, frozen, (v)–(vii); (b) stations; (c) steps |
| 2.7 | PressureLawsAndTaggedPacketsPartV §3.7 | yes | yes | (a) barriers, fee, Pad; (b) compact move; (c)–(d) machine game, consoles, Games; (e) ConsoleSupply |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (d) slab laws; (e) markers from ceilings |
| 2.8 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Sound with its digit clause; Probing: quiet law, cold limit |
| 2.8 | PressureLawsAndTaggedPackets §2.3 | yes | yes | Grading: desk with e = log #α and ht = 0; merge |
| 2.8 | PressureLawsAndTaggedPackets §2.4 | yes | yes | Angular, flankFee |
| 2.8 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws contains Probing, Grading, Angular, Sensors |
| 2.8 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit (a/2 ≤ a_b, b_b ≤ 2a, b_b ≤ 1.7a_b), rate, SeedGate |
| 2.8 | PressureLawsAndTaggedPackets §2.10 | yes | yes | designs (owner fibres of two elements), Good, works, Gates, Engines over Galois totally complex K |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | Witt prisms, PrismAPI with its fine clause |
| 2.8 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches, games, sizes; (b) live |
| 2.8 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, blind, frozen, (v)–(vii); (b) stations; (c) steps |
| 2.8 | PressureLawsAndTaggedPacketsPartV §3.7 | yes | yes | (a) barriers, fee, Pad; (b) compact move; (c)–(d) machine game, consoles, Games; (e) ConsoleSupply |
| 2.8 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b) modes, Digits, DigitSupply; (c) Supplies, tint, layouts, Valid, Layouts for Galois totally complex K |
| 2.8 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel(z, C); (a) fuel supply from DigitSupply |
| 2.8 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes | yes | (b) prefix fuel, B = 1000(16C + W + 1) |
| 2.8 | PressureLawsAndTaggedPacketsPartVII §4.12 | yes | yes | g_ε = 32 − log ε, e^(−4g_ε) ≤ ε/100; (b) win at 0.9·Lε |
| 2.8 | PressureLawsAndTaggedPacketsPartIX §3.9 | yes | yes | (c) Vocabulary; (e) response table |
| 2.8 | PressureLawsAndTaggedPacketsPartIX §4.10 | yes | yes | (a) Supplies; (b) lane upshot; (e) targetWidth |
| 2.8 | PressureLawsAndTaggedPacketsPartIX §4.11 | yes | yes | (d) lane transaction |
| 3.9 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b) modes, Digits, DigitSupply; (c) Supplies, tint, layouts, Valid, Layouts for Galois totally complex K |
| 3.9 | Isoperimetry Layer 2 | yes | yes | its introduction records the isodiametric inequality for bounded sets |
| 3.10 | PressureLawsAndTaggedPackets §1.10 | yes | yes | Cube(w): abs(har_σ y) ≤ e^w/2 |
| 3.10 | PressureLawsAndTaggedPackets §2.8 | yes | yes | Forecast |
| 3.10 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit (a/2 ≤ a_b, b_b ≤ 2a, b_b ≤ 1.7a_b), rate, SeedGate |
| 3.10 | PressureLawsAndTaggedPackets §2.10 | yes | yes | designs (owner fibres of two elements), Good, works, Gates, Engines over Galois totally complex K |
| 3.10 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F ≥ 1, radius of the chosen tiling |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §4.8 | yes | yes | tilings of har(O_K), radius, (c) box counts |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b) modes, Digits, DigitSupply; (c) Supplies, tint, layouts, Valid, Layouts for Galois totally complex K |
| 4.11 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws contains Probing, Grading, Angular, Sensors |
| 4.11 | PressureLawsAndTaggedPackets §2.10 | yes | yes | designs (owner fibres of two elements), Good, works, Gates, Engines over Galois totally complex K |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | Witt prisms, PrismAPI with its fine clause |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | PrismAPI holds |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | layer structures at 2 and at p (strictness for m ≥ 2), padding, Local, (a) |
| 4.11 | PressureLawsAndTaggedPacketsPartV §3.7 | yes | yes | (a) barriers, fee, Pad; (b) compact move; (c)–(d) machine game, consoles, Games; (e) ConsoleSupply |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b) modes, Digits, DigitSupply; (c) Supplies, tint, layouts, Valid, Layouts for Galois totally complex K |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.9 | yes | yes | (a) GateStep, GateStepAll; (b) Transmission; (c) composition |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel(z, C); (a) fuel supply from DigitSupply |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes | yes | (b) prefix fuel, B = 1000(16C + W + 1) |
| 4.11 | PressureLawsAndTaggedPacketsPartIX §2.6 | yes | yes | reserve(C) = max(e^(10^6), 10^40·C); (c) ≥ 1000 |
| 4.11 | PressureLawsAndTaggedPacketsPartIX §3.9 | yes | yes | (c) Vocabulary; (e) response table |

## Not verifiable

- Neukirch99, Chapter I (7.3): paywalled; the manifest settles it as uncertified, so the text was not opened.
- The import-closure counts in the Conventions (125 and 54 files, no file of RC/Analytic/Zeta or DES): the library's import graph was not computed; only the import lines of SH/Flowering.lean and SH/Gates.lean were read.
- The proofs inside the library's files, and so the T2 routes of 1.2(a), 1.3(a) and 3.10(f) step by step: the statements and the named declarations were read, and nothing was built.

## Source issues

- none

## For the human reviewers

- `Suggested.lean`'s `charge` (binders H, N; same value), `Digitizes` (z, H, D) and `digitSupply` share names and binders with OAI26lib Sharp/Payload/Supply.lean and Sharp/Zoom.lean (openai/math at 25d68c0, Apache-2.0 per the filed text); the statements are recast.
