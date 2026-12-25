# Review of PressureLawsAndTaggedPacketsPartX (pull request #8814 at 95d3644)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding. The introduction of Layer 3 and the opening of 3.10 present the layout supply as proved for every number field. Over ℚ, and over every field of odd degree, no design exists, so Layouts is false there; its route, and the library behind it, use total complexity. Every other statement I recomputed holds: `Suggested.lean` elaborates with `sorry` as its only warning, and all 101 supplier citations exist and state what is used. There is one small correction (the description repeats the claim) and one format note. One licence question is left for the human reviewers.

## R01 (P2) — Layer 3 presents the layout supply as proved for every number field, but Layouts fails over ℚ and its route uses total complexity

A reader, or a later part of the family, will take 3.10(f) as a theorem for every number field and may apply it outside its range. The introduction of Layer 3 (line 339) says "DigitSupply and Layouts of PressureLawsAndTaggedPacketsPartV §4.8, proved for every number field". Section 3.10 opens "Let K be a number field" (line 391), and its theorem (f) (line 413) adds no restriction on K.

The statement is false at K = ℚ. Layouts asks for a design d at all large v, for every band b with Fit(a, b). A design (PressureLawsAndTaggedPackets §2.10, at its open head) has an owner map Arch K → J whose fibres have two elements, so n_K = 2·#J is even. ℚ has one embedding, so it has no design. Yet Scale(1, 1, 1) and b = (1, 1.5) meet the hypotheses (Fit: 1/2 ≤ 1, 1.5 ≤ 2, 1.5 ≤ 1.7·1). The route of (f) assumes the same thing: its step 3 posts "the signs of its two embeddings" at each infinite place. In OAI26lib, Sharp/Payload/Trial.lean (`design`, `deliver`) builds the design under `[IsTotallyComplex K]` and fills the pairing field with `row_pair` (Sharp/Payload/Places.lean). The structure itself is `Owners.pair` in Sharp/Encoder.lean. PressureLawsAndTaggedPacketsPartV §4.8(c) states Layouts for Galois totally complex K, and that is all 4.11 uses (step 3 of its route).

The smallest change is in two places:
- Line 339: say that DigitSupply is proved for every number field and Layouts for every totally complex number field. None of the nineteen Payload files of the library carries a Galois hypothesis, so "Galois or not" may stay if the author wants it.
- 3.10(f): write "for (K, π, B) with K totally complex".

Clauses (a)–(e), their primed forms and the Checks over ℚ are unaffected.

## C01 — The description says the layout supply holds over every number field

The summary block of the description says "Both supplies hold over every number field, Galois or not." This is false for the layout supply, for the reason given in R01. The right text would be: "The digit supply holds over every number field, and the layout supply over every totally complex one, Galois or not." The block is written from the README, so the repair of R01 followed by a new block settles it.

## N01 — π names both the element of a layer structure and the circle constant

The Conventions reserve π for the element of a layer structure. The route of 3.9(a″) (line 370) uses π for the area of the unit disc ("π(e^(−1)/2)²", "#𝒞·πe^(−2)/4 ≥ π"). Writing "the area of the unit disc" in words there, or using another symbol, would remove the clash.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a), (a′) rational ideals | M = ℤ, K = ℚ, I = 2ℤ; M = ℤ/2 | rational(2ℤ) = ℚ ∋ ι(1), 1 ∉ 2ℤ; K ⊗ ℤ/2 = 0, only saturated ideal 𝔹_M; ker ι_M = ℤ-torsion | holds; both Checks true | none |
| 1.1(c)–(d) slots, frozen maps | trivial hue; interpolation on {a, b}; empty coding | 1 lies on every port (PartVI 1.3(d)); the line K·1_{a} lacks 1; no map O_K → ∅ | holds; Checks true | none |
| 1.2 tags | n = 0; band j inside b, E = [a_j, b_j] | tags(v, 0) = 𝔹; slab_F(j) ⊆ {a_j ≤ q₁ ≤ b_j}, those rates lie in b | holds | none |
| 1.3 depths, Paid ⇔ Hit | d ≤ 0; d = 0 | Deep_k(d, ·) asks ‖ghost‖ ≤ exp(−p^j d) ≥ 1, met (entries of W(A) have norm ≤ 1); both sides true | holds | none |
| 1.4 decoders | ℚ at 2 (π = 2, r = 1); ℚ(i) (π = 1 + i, r = 2); third Check | −i(1 + i)² = 2 ∈ L_2; 4·hear x at level 4; 1 lies on hue, 1 ∉ L_1 ⊇ noise | holds | none |
| 1.5(d)–(e) window, seed routing | ε = 1/10, a = 1, b = (0.9, 1.1), c = (0.8, 1.3); ε = 1 | δ = 10⁻⁴e⁻¹²⁸ ≤ 1/1000; w·b ⊆ (0.8775, 1.1275) ⊂ c; ε = 1 forces b_c ≥ 5a/2 > 2a | holds | none |
| 1.5(c) depth transfer | m = L; λ = 0 | m·fee = λr_o(m/L)(aμ_c + ε) ≤ λr_o(rate + ε), rate = (m/L)aμ_c | holds | none |
| 1.6 purchases | q = 0; q′ ≤ q | Q(t + t′ + 0) = Q(t + t′); monotone Q (PLTP 1.8) | holds | none |
| 2.7(f) split bound | g = 1, t = 0 | cost ≈ ½log(5967/5961) ≈ 0.000503; bound 10e⁻³² + 4e⁻⁷ ≈ 0.003648 < e⁻¹ | holds | none |
| 2.7(g) liveness sizes | g = 1 | log(e + e⁸) ≈ 8.0009 ≤ 32; e⁸ ≤ e³² | holds | none |
| 2.8 gates | C_f = 10⁶ + 1, W = 0 | 16C_f + W + 1 = 16000017, B_f ≈ 1.6·10¹⁰ ≥ 1; Layouts gives D ≥ B_f | holds | none |
| 3.9(a), (a′), (a″) chip systems | grid {−4..4}²; grid {−2..2}² | √2/4 ≈ 0.353553 < e⁻¹ ≈ 0.367879; ±(0.24 + 0.24i) gives 0.678823 > e⁻¹; 4e² ≈ 29.556 | holds | none |
| 3.9(e)–(f) digit supply | H = 1, N = 324; ℚ(i) wide | charge(1, 324) = 1945 (norm_num); 4·81² = 26244, charge 157465; 972e⁻⁹⁷² ≤ 1 | holds | none |
| 3.10(a)–(e) arithmetic lemmas | K = ℚ units; n = 1, W = 0; parcels k = 1 | u = 2^(j+1); inside (0, (+)) ⇔ 0 < x < 1/2; reps 0, ±1 ≤ 2r_ℚ, r_ℚ ≥ 1 | holds | none |
| 3.10(f) Layouts, generality | K = ℚ against totally complex K | no owner map Arch ℚ → J with fibres of two elements, so no design; library design needs IsTotallyComplex | fails for ℚ | R01 |
| 3.10(f) constants | A = g = 1, thin call; D | 14400 + 960 = 15360 ≤ 250000; overhead A H = 1 + 3·10⁶A²H³ + H (Roster.lean) | holds | none |
| 4.11(c), (c′) constant | grid, #𝒞 = 81 | C₀ = 324000973000649 (norm_num); 10⁴⁰C₀ ≈ 3.24·10⁵⁴ < e^(10⁶); C = 10⁶e^(2·10⁶) | holds | none |
| 4.11(a)–(b) GateStepAll, GateStep | ℚ(2^(1/3)); F = ℚ | non-Galois F covered by GateStepAll; Engines vacuous over ℚ (no totally complex K → ℚ) | consistent | none |
| Headline: `digitizes_focus`, `digitizes_wide` | S = ∅; simp and empty-family probe | empty family serves S = ∅; probe fails for nonzero x ∈ S | not padding | none |
| Headline: `digitSupply` | K : Type number field, no Galois | library `supply` needs only NumberField; Galois and totally complex unused | holds | none |
| Headline: tests read the world | constant f; β = ∅ | constant maps quiet and frozen; docstring names it not statable (no worlds, Hit, radios) | consistent | none |
| Headline: layout supply | A = 1 | C = 10⁶ (library C := 1000000·A·A); valid as PartV's Layouts only | holds with R01 | R01 |
| Headline: gate step | premises' closed terms | PrismAPI (III 3.8), Local (III 4.10(a)), DigitSupply (3.9(f)), Layouts (3.10(f)) | holds, parts T2 | none |

- Source locators checked against the text: OAI26RHE 3.6.3 (p. 244), Lemma 3.122 with "Reduction to bits" (p. 251), 3.6.6 (p. 255), 3.6.8 (p. 257) and its five paragraphs (pp. 258–260), Definitions 3.139 (p. 278) and 3.140 with "Encoding the archimedean coordinates" (p. 279). Printed page equals page position; all found as cited.
- OAI26lib at 25d68c0: 47 files opened. The declarations confirmed include: charge, supply, digitSupply, geometric, Chips, has_chips, Chip, focus_count, peel_one, Strip.peel, Zoom, Digits, Digitizes, DigitSupply, layouts, high_exists, overhead, reserve, Fuel, fuel_supply, prefix-fuel B, transmission, ConsoleSupply, gates, GateStep, Owners.pair, Layouts, design, deliver, row_pair.
- Library declarations at the pins:
  - Mathlib: `Ideal.absNorm_span_natCast` (RingTheory/Ideal/Norm/AbsNorm.lean:516); `NumberField.Units.dirichletUnitTheorem.exists_unit` (NumberTheory/NumberField/Units/DirichletTheorem.lean:294); `NumberField.Embeddings.card` and `pow_eq_one_of_norm_le_one` (InfinitePlace/Embeddings.lean:61, 124); `IsCompact.finite_cover_balls` (Topology/MetricSpace/Pseudo/Basic.lean:261); `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean:659); `Finite.exists_infinite_fiber` (Data/Fintype/Pigeonhole.lean:87); `Nat.nth` (Data/Nat/Nth.lean:59); `IsLocalization.mem_map_algebraMap_iff` (RingTheory/Localization/Ideal.lean:64); `NumberField.RingOfIntegers.basis` (NumberTheory/NumberField/Basic.lean:338).
  - Tau Ceti: `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` (MeasureTheory/Measure/Lebesgue/Isodiametric.lean:82).
- Cross-roadmap citations: all 101 *Needs:* citations resolved at the heads the section check named, and on main for Isoperimetry. The compared-only roadmaps (GlobalFields §§3.3, 3.5; GeometryOfNumbersAndQuadraticArithmetic §4.4; IrreducibilityCriteriaAndPrimeDivisors §2.1) exist on main. TateShafarevichFiniteness is on main; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open.
- Automatic checks: every check passed at this head. I re-ran the dependency check (`depcheck: 126 roadmaps, 588 edges, 0 problem(s)`) and the section check (`sections: 0 finding(s) against 057a6a62aebe`).
- Elaboration of Suggested.lean: three `declaration uses sorry` warnings (lines 108, 117, 128) and no error. The elaborated types match the README's 3.9(e)–(f), and no binder was dropped. The one-tactic probe (`simp`, the empty family) fails on all three theorems.
- Filed text: 11 sections compared, together with the scope and notation, "Why it matters" and "Known sources"; departures: none. R01 concerns a sentence the filed text does not make.
- Ownership: only this roadmap declares `Digitizes`, `IsChipSystem` and `Mode` (searched at all open heads). PressureLawsAndTaggedPackets' `charge` lies in another namespace. PartV's Suggested.lean declares nothing.

Downstream use: GateStep (4.11(b)–(c)), consumed by PressureLawsAndTaggedPacketsPartXII through Engines; 8 clauses: C ≥ 1 → 4.11(c); F Galois number field → Mathlib `IsGalois`; scene with tripods → PressureLawsAndTaggedPacketsPartV §2.3(a); setup over (F, S) → PressureLawsAndTaggedPackets §1.9; Laws → PressureLawsAndTaggedPackets §2.5; Engines(P, C) → PressureLawsAndTaggedPackets §2.10; premises → PressureLawsAndTaggedPacketsPartIII §§3.8, 4.10(a), 3.9(f), 3.10(f) (totally complex K suffices); Games → 2.7(g).
Downstream use: DigitSupply (3.9(f)), consumed by PressureLawsAndTaggedPacketsPartVI §3.12(a); 6 clauses: H ≥ 1 → ℝ; D ≥ 1 → charge ≥ 1 (3.9(e)); chip system → 3.9(a) with `IsCompact.finite_cover_balls`; K number field → Mathlib `NumberField`; modes and Digitizes → PressureLawsAndTaggedPacketsPartV §4.8(b), transcribed as `Mode`, `Digitizes`; wide D′ → 3.9(e). Stated in Lean as `digitSupply`.
Downstream use: Layouts (3.10(f)), consumed by 4.11 and PressureLawsAndTaggedPacketsPartV §4.9; 7 clauses: A, C = 10⁶A² → 3.10(f); K Galois totally complex → PressureLawsAndTaggedPacketsPartV §4.8(c) (the README's opener says any number field: R01); D → 3.10(f) with `overhead`; Scale, Fit → PressureLawsAndTaggedPackets §2.9; designs, Good, Cube → PressureLawsAndTaggedPackets §§1.10, 2.10; valid layouts, response tables → PressureLawsAndTaggedPacketsPartV §4.8(c). Not statable at the pins (no designs), as the docstring says.

Overlap check: read PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartVI and PressureLawsAndTaggedPacketsPartXII (no roadmap on main was listed). Shared: DigitSupply, Layouts, Transmission, ConsoleSupply and the claims of PartV §§3.6(a)(v)–(vii), 3.6(c) and 3.7(a)–(b). PressureLawsAndTaggedPacketsPartV states them and leaves their proofs to this roadmap, and both READMEs say so. PartVI, PartVII and PartIX are suppliers cited by section, and PartXII consumes Engines. Nothing is owned twice.

Source independence: 12 passages compared with 2 sources: OAI26RHE 3.6.3, 3.6.5 (Lemma 3.122), 3.6.8 and 3.6.14; OAI26lib Payload/{Supply, Peel, Complete, Roster}, Zoom, Gate/{Selector, Reserve, Lane}, Test/Transmission and Gates. None is shared beyond the names and formulas the mathematics forces. Largest share: OAI26lib, cited in the locators of all 11 sections (OAI26RHE in 7, Neukirch99 in 1). Contents compared with the OAI26lib folders Sharp/Test and Sharp/Payload and with OAI26RHE 3.6: independent. The order is the one the needs lines of 1.5, 2.7, 2.8 and 4.11 force, and the manuscript's order 3.6.3, 3.6.5, 3.6.6, 3.6.8, 3.6.14 is not the layers'.

Research link: 4.11 proves the gate step that the packet estimates behind the OpenAI (2026) manuscript take as input (OAI26RHE 3.6). That chain leads to the zeros of L-functions of elliptic curves over ℚ, rank equal to order of vanishing, and finiteness of Ш. 3.10(a) rests on Dirichlet's unit theorem (Neukirch 1999). Rests on the README and on OAI26RHE 3.6.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance through OAI26lib (github.com/openai/math, 25d68c0), where I read digitSupply, layouts, transmission and gates. Field: number theory, which passes. No cited author or owner (OpenAI, Neukirch) matches the pull request's author.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scenes, frames, cells, slab_F(b) |
| 1.1 | PressureLawsAndTaggedPackets §1.3 | yes | yes | signal models, projections e_(F,U) |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | yes | yes | W(A), Deep_k, e^W, branch(v, j), signal |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Hit, forward, Quiet, Tag, Carries |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, ports, All, hues, (d) slices commute, (f)(ii) equal cuts |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.5 | yes | yes | (c) germ stage; ports of preserved subgroups are All |
| 1.1 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, frozen, (v)–(vii); (b) stations; (c) steps |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (d) slab criterion, s_p(1) = 0; (e) markers, ceiling gives Mark |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (d) separation of slopes |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | (e) product of positive elements on a hue |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | (d)(ii) finite interpolation; (d)(iii) separation on forward worlds |
| 1.2 | PressureLawsAndTaggedPackets §1.4 | yes | yes | W(A), Deep_k, e^W, branch(v, j), signal |
| 1.2 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Hit, forward, Quiet, Tag, Carries |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes | yes | desks on finite nonempty α, PowerTag, Vanish |
| 1.2 | PressureLawsAndTaggedPackets §2.1 | yes | yes | tag rule along carries |
| 1.2 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Sound (digit clause), quiet law, cold law |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | (c) Deep_k as ideal (t, p^k); (e) A_inf-linearity |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms, PrismAPI |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (a) branch kernel generated by β(i), powers; (b) tag rule |
| 1.2 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, frozen, (v)–(vii); (b) stations; (c) steps |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like, tracks, On, Window |
| 1.3 | PressureLawsAndTaggedPackets §1.4 | yes | yes | W(A), Deep_k, e^W, branch(v, j), signal |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Hit, forward, Quiet, Tag, Carries |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | (c) Deep_k as ideal (t, p^k); (e) A_inf-linearity |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like, tracks, On, Window |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Hit, forward, Quiet, Tag, Carries |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | layer structures at 2 and at p (strictness for m ≥ 2), padding, Local (a) |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.5 | yes | yes | (c) germ stage; ports of preserved subgroups are All |
| 1.4 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, frozen, (v)–(vii); (b) stations; (c) steps |
| 1.4 | PressureLawsAndTaggedPacketsPartVII §2.5 | yes | yes | (a) layers (twice, strict); (b) Pure |
| 1.4 | PressureLawsAndTaggedPacketsPartVII §3.9 | yes | yes | (a) Decode; (b) transfer; (c) recovery; (d) decoding a prefix |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (d) slab criterion, s_p(1) = 0; (e) markers, ceiling gives Mark |
| 1.5 | PressureLawsAndTaggedPackets §1.9 | yes | yes | desks on finite nonempty α, PowerTag, Vanish |
| 1.5 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit, rate, SeedGate |
| 1.5 | PressureLawsAndTaggedPackets §2.10 | yes | yes | designs (owner fibres of two elements), Good, Works, Gates, Engines |
| 1.5 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | layer structures at 2 and at p (strictness for m ≥ 2), padding, Local (a) |
| 1.5 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, frozen, (v)–(vii); (b) stations; (c) steps |
| 1.5 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b) modes, Digits, DigitSupply; (c) Supplies, tint, layouts, Valid, Layouts |
| 1.5 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like, tracks, On, Window |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §2.5 | yes | yes | (a) layers (twice, strict); (b) Pure |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §3.8 | yes | yes | (a) Prefix with tint |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §3.9 | yes | yes | (a) Decode; (b) transfer; (c) recovery; (d) decoding a prefix |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §4.12 | yes | yes | (a) g_ε = 32 − log ε; (b) seed transaction |
| 1.5 | PressureLawsAndTaggedPacketsPartIX §4.10 | yes | yes | (a) Supply; (b) Upshot; (e) targetWidth |
| 1.6 | PressureLawsAndTaggedPackets §1.6 | yes | yes | reads, tests, ≤ |
| 1.6 | PressureLawsAndTaggedPackets §1.7 | yes | yes | flows, Q, Dom |
| 1.6 | PressureLawsAndTaggedPackets §1.8 | yes | yes | flow laws (monotonicity of Q) |
| 1.6 | PressureLawsAndTaggedPackets §1.9 | yes | yes | desks on finite nonempty α, PowerTag, Vanish |
| 1.6 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Sound (digit clause), quiet law, cold law |
| 1.6 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit, rate, SeedGate |
| 1.6 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, frozen, (v)–(vii); (b) stations; (c) steps |
| 2.7 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Hit, forward, Quiet, Tag, Carries |
| 2.7 | PressureLawsAndTaggedPackets §1.7 | yes | yes | flows, Q, Dom |
| 2.7 | PressureLawsAndTaggedPackets §1.9 | yes | yes | desks on finite nonempty α, PowerTag, Vanish |
| 2.7 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Sound (digit clause), quiet law, cold law |
| 2.7 | PressureLawsAndTaggedPackets §2.3 | yes | yes | Grading: fresh desk, merge |
| 2.7 | PressureLawsAndTaggedPackets §2.4 | yes | yes | Angular: flankFee, walls |
| 2.7 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit, rate, SeedGate |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, ports, All, hues, (d) slices commute, (f)(ii) equal cuts |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches, games, (b) live |
| 2.7 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, frozen, (v)–(vii); (b) stations; (c) steps |
| 2.7 | PressureLawsAndTaggedPacketsPartV §3.7 | yes | yes | (a) barriers, fee, Pad; (b) moves; (c)–(d) machine game, consoles; (e) ConsoleSupply |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (d) slab criterion, s_p(1) = 0; (e) markers, ceiling gives Mark |
| 2.8 | PressureLawsAndTaggedPackets §2.2 | yes | yes | Sound (digit clause), quiet law, cold law |
| 2.8 | PressureLawsAndTaggedPackets §2.3 | yes | yes | Grading: fresh desk, merge |
| 2.8 | PressureLawsAndTaggedPackets §2.4 | yes | yes | Angular: flankFee, walls |
| 2.8 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 2.8 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit, rate, SeedGate |
| 2.8 | PressureLawsAndTaggedPackets §2.10 | yes | yes | designs (owner fibres of two elements), Good, Works, Gates, Engines |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms, PrismAPI |
| 2.8 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches, games, (b) live |
| 2.8 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (a) radios, ι injective, tune, still, frozen, (v)–(vii); (b) stations; (c) steps |
| 2.8 | PressureLawsAndTaggedPacketsPartV §3.7 | yes | yes | (a) barriers, fee, Pad; (b) moves; (c)–(d) machine game, consoles; (e) ConsoleSupply |
| 2.8 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b) modes, Digits, DigitSupply; (c) Supplies, tint, layouts, Valid, Layouts |
| 2.8 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel(z, C); (a) fuel supply |
| 2.8 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes | yes | (b) prefix fuel, B = 1000(16C + W + 1) |
| 2.8 | PressureLawsAndTaggedPacketsPartVII §4.12 | yes | yes | (a) g_ε = 32 − log ε; (b) seed transaction |
| 2.8 | PressureLawsAndTaggedPacketsPartIX §3.9 | yes | yes | (c) Vocabulary; (e) response table from focus fuel |
| 2.8 | PressureLawsAndTaggedPacketsPartIX §4.10 | yes | yes | (a) Supply; (b) Upshot; (e) targetWidth |
| 2.8 | PressureLawsAndTaggedPacketsPartIX §4.11 | yes | yes | (d) lane transaction |
| 3.9 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b) modes, Digits, DigitSupply; (c) Supplies, tint, layouts, Valid, Layouts |
| 3.9 | Isoperimetry Layer 2 | yes | yes | intro records Tau Ceti's isodiametric inequality |
| 3.10 | PressureLawsAndTaggedPackets §1.10 | yes | yes | Cube, Hartley coordinates |
| 3.10 | PressureLawsAndTaggedPackets §2.8 | yes | yes | Forecast |
| 3.10 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit, rate, SeedGate |
| 3.10 | PressureLawsAndTaggedPackets §2.10 | yes | yes | designs (owner fibres of two elements), Good, Works, Gates, Engines |
| 3.10 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_K ≥ 1, radius of the chosen tiling |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §4.8 | yes | yes | (c) tilings of har(O_K), radius r_K, box counts |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes, for K Galois totally complex | (c) Layouts asks totally complex K; 3.10 presents it for every number field (R01) |
| 4.11 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 4.11 | PressureLawsAndTaggedPackets §2.10 | yes | yes | designs (owner fibres of two elements), Good, Works, Gates, Engines |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms, PrismAPI |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | PrismAPI holds |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | layer structures at 2 and at p (strictness for m ≥ 2), padding, Local (a) |
| 4.11 | PressureLawsAndTaggedPacketsPartV §3.7 | yes | yes | (a) barriers, fee, Pad; (b) moves; (c)–(d) machine game, consoles; (e) ConsoleSupply |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b) modes, Digits, DigitSupply; (c) Supplies, tint, layouts, Valid, Layouts |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.9 | yes | yes | GateStep, GateStepAll, (b) Transmission, (c) composition |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel(z, C); (a) fuel supply |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes | yes | (b) prefix fuel, B = 1000(16C + W + 1) |
| 4.11 | PressureLawsAndTaggedPacketsPartIX §2.6 | yes | yes | (a) reserve = max(e^(10⁶), 10⁴⁰C); (c) ≥ 1000 |
| 4.11 | PressureLawsAndTaggedPacketsPartIX §3.9 | yes | yes | (c) Vocabulary; (e) response table from focus fuel |

## Not verifiable

- Neukirch99, Chapter I (7.3): paywalled; the manifest settles it as uncertified, so I did not open it.
- The import-closure counts in the Conventions (125 and 54 files, no file of RC/Analytic/Zeta or DES): I did not compute the library's import graph.
- The internal steps of the T2 routes in library files I did not open (RC/W/Depth.lean, RC/W/Branch.lean, Gate/Perturb.lean): I checked them only at the level of the supplier statements that carry them.

## Source issues

- none

## For the human reviewers

- `Suggested.lean`'s `charge` (binders H, N; same value), `Digitizes` (z, H, D) and `digitSupply` share names and binders with OAI26lib Sharp/Payload/Supply.lean and Sharp/Zoom.lean (openai/math at 25d68c0, Apache-2.0 per the filed text). Their statements are recast.
