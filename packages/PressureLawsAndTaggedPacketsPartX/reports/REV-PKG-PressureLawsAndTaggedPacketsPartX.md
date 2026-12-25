<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44995#issuecomment-8050925206 -->
Review (claude) of c225919

Verdict: accepted

**Source independence:** 6 manuscript passages (OAI26RHE 3.6.3, "Reduction to bits", "Multiplying the order at a prime P", "Encoding the initial digits", "Encoding the archimedean coordinates", Definition 3.139–3.140) and 12 library files (OAI26lib Test/{Transmission, DepthGauge, Purchase, Reports}, Payload/{Supply, Peel, Complete, Roster, Intervals}, Gates, Flowering, Zoom) compared with 2 sources, none shared beyond the names of objects and formulas the mathematics forces; largest share OAI26lib, located in all 11 sections (OAI26RHE in 7, Neukirch99 in 1); contents compared with the file tree of OAI26lib and the section order of OAI26RHE 3.6: independent (Layer 3 needs nothing of Layers 1 and 2; the order 1 → 2 → 4 and 3 → 4 is forced by the needs lines of 2.7, 2.8 and 4.11; the manuscript's order 3.6.3, 3.6.5, 3.6.6, 3.6.8, 3.6.14 is not the layers'). Neukirch99 was not read (paywalled, uncertified).

**Research link:** the gate step proved here is the input of the propagation theorem behind the OpenAI (2026) manuscript on zeros of L-functions of elliptic curves over ℚ and its formal library, which the Summary ties to ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness; classical inputs are Dirichlet's unit theorem and Kronecker's theorem. Rests on the README and on OAI26RHE 3.6.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, commit 25d68c0), where I read the headlines digitSupply, layouts, transmission, gates and paid_hit. Field: number theory. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. Every statement I recomputed holds, `Suggested.lean` elaborates with `sorry` as its only warning, every cited supplier section exists at its open head and states what is used, every cited Mathlib and Tau Ceti declaration exists at the pins, and all eleven filed sections are carried with their statuses. There is one small correction (a clause label of Part V in 4.11(b)) and one format note, neither blocking, and one question on the unread Neukirch locator.

Source independence: 6 manuscript passages (OAI26RHE 3.6.3, "Reduction to bits", "Multiplying the order at a prime P", "Encoding the initial digits", "Encoding the archimedean coordinates", Definition 3.139–3.140) and 12 library files (OAI26lib Test/{Transmission, DepthGauge, Purchase, Reports}, Payload/{Supply, Peel, Complete, Roster, Intervals}, Gates, Flowering, Zoom) compared with 2 sources, none shared beyond the names of objects and formulas the mathematics forces; largest share OAI26lib, located in all 11 sections (OAI26RHE in 7, Neukirch99 in 1); contents compared with the file tree of OAI26lib and the section order of OAI26RHE 3.6: independent (Layer 3 needs nothing of Layers 1 and 2; the order 1 → 2 → 4 and 3 → 4 is forced by the needs lines of 2.7, 2.8 and 4.11; the manuscript's order 3.6.3, 3.6.5, 3.6.6, 3.6.8, 3.6.14 is not the layers'). Neukirch99 was not read (paywalled, uncertified).

Research link: the gate step proved here is the input of the propagation theorem behind the OpenAI (2026) manuscript on zeros of L-functions of elliptic curves over ℚ and its formal library, which the Summary ties to ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness; classical inputs are Dirichlet's unit theorem and Kronecker's theorem. Rests on the README and on OAI26RHE 3.6.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, commit 25d68c0), where I read the headlines digitSupply, layouts, transmission, gates and paid_hit. Field: number theory. No cited author matches the pull request's author.

## C01 — Part V 4.9(b) states the gate step for Galois fields; the form for every number field that 4.11(b) attributes to it is Part V 4.9(c)

A reader who follows the label of 4.11(b), "Theorem (PressureLawsAndTaggedPacketsPartV §4.9(b))" (line 466), finds there the named statement "the prism statement, Local, DigitSupply and Layouts give GateStep", not the statement with GateStepAll that 4.11(b) makes. In PressureLawsAndTaggedPacketsPartV at its open head, 4.9(b) is that statement together with Transmission, and 4.9(c), the composition, is where the four premises give GateStepAll "and hence GateStep". The route of 4.11(b) already says "This is the composition of PressureLawsAndTaggedPacketsPartV §4.9(c)", so only the label is off. The smallest change: label the theorem "(PressureLawsAndTaggedPacketsPartV §4.9(b) and (c))", or keep (b) for the conclusion GateStep and name (c) for GateStepAll. No statement changes: 4.11(b) is true as written (the library's `gates` derives the Galois form from `transmission`, which is stated for every number field).

## N01 — The first headline bullet of the Summary carries the grid of 81 buckets, which the module docstring of `Suggested.lean` classes among the lemmas that are not headlines

The Summary's bullet on the digit supply ends "the grid of 81 buckets is a chip system", while the docstring says that the grid is a target of the README and not a headline. The grid statement is statable with `IsChipSystem`, so a later reader may ask why it is absent. Either would do: drop the clause from the bullet (3.9(a′) keeps the statement), or say in the docstring that the grid is the worked instance behind the constants and is left to the README.

## Questions for the author

- Neukirch99 is cited in 3.10(a) and in the References as "Chapter I, (7.3), Dirichlet's unit theorem". As I recall the book, (7.3) is the theorem that the logarithms of the units form a complete lattice in the trace-zero hyperplane, which is what the route uses, and the statement named Dirichlet's unit theorem is (7.4). I could not open the text (it is recorded as uncertified), so this is a question: should the reference entry read "(7.3), the lattice of logarithms of units" without the name, or cite (7.3)–(7.4)?

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a), (a′) rational ideals | M = ℤ, K = ℚ, I = 2ℤ; M = ℤ/2; M = 0 | rational(2ℤ) = ℚ ∋ ι(1), 1 ∉ 2ℤ (2 not saturated); K ⊗ ℤ/2 = 0, 𝔹_M = (ℤ/2)^(n_K), only saturated ideal is 𝔹_M (2y = 0 ∈ I); kernel of ι_M = ℤ-torsion, so n·ι(x) = ι(y) gives mn·x = m·y ∈ I | holds; both Checks true | none |
| 1.1(d)(ii) finite interpolation | f constant; α = {a, b}, M = K·1_{a} | f constant: χ_a = empty product = 1, E_c = 1, f = c·1 ∈ M; E_c(a′) = 1 − 0 = 1 on f⁻¹(c), 1 − 1 = 0 off it; the line K·1_{a} separates a, b and lacks 1 | holds; the Check is a true negative control | none |
| 1.3(a)–(c) gauges and depths | d ≤ 0; track laws | Deep_k(d, x) asks ‖ghost_j(D^m x)‖ ≤ exp(−p^j d) ≥ 1, met since entries of W(A) have norm ≤ 1; T(0, 0) = depth(0) = ⋂_(b<0) port(𝔹) = everything; (ad − j·fee) + (bd − k·fee) = (a + b)d − (j + k)fee | holds | none |
| 1.3(d) Paid ⇔ Hit | d = 0 | both sides hold for every x (depth(0) everything; Hit(l, 0, 0, ·) asks Deep_k(c, ·) with c ≤ 0) | consistent | none |
| 1.4 decoders | K = ℚ, π = 2, r = 1; K = ℚ(i), π = 1 + i, r = 2; the hue law with "lies on" | (1 + i)² = 2i, −i·2i = 2, so 2 ∈ L_2; 4·hear x at level 2·2 = 4; 1 ∈ port_0, 1 − 2x has ghost norm 1 so 1 ∉ L_1 on a nonzero algebra, while every slice of 1 is 0 | holds; the third Check separates membership from "lies on" | none |
| 1.5(c) depth transfer | λ = 0; m = L; m < L | fee = λ(r_o/L)(aμ_c + ε); input: r_s(λD − h) − λ r_s aμ_i ≥ r_s(λD − h) − fee; output: m·fee = λ r_o(m/L)(aμ_c + ε) ≤ λ r_o(rate + ε) since rate = (m/L)aμ_c and m ≤ L | holds | none |
| 1.5(d) window lemma | L = 1, t = 1, δ = 0; t ≤ 0 | w = r_s L/r_o, log w − log t = log r_s − (log r_o − log L + log t); at δ = 0, w = 1 and r_s = r_o; for t ≤ 0 the statement is about Mathlib's log\|t\| and stays true | holds | none |
| 1.5(e) seed routing | ε = 1/10, a = 1, b = (0.9, 1.1), c = (0.8, 1.3); ε = 1 | δ = ε⁴e^(−128) = 10^(−4)e^(−128) ≤ ε/100; \|w − 1\| ≤ 2\|log w\| ≤ ε/50 ≤ ε/4; w·b ⊆ (0.8775, 1.1275) ⊂ c; Fit: 1.1 ≤ 1.53, 1.3 ≤ 1.36; (w − 1)aμ_c ≤ (ε/4)·2; at ε = 1: b_c > a_c + 2a ≥ 2.5a > 2a, no band | holds; vacuous at ε = 1, as the Check says | none |
| 2.7(f) split bound | g = 1, t = 0; general g ≥ 1 | ⌊e^8⌋ = 2980, price = log 5961 ≈ 8.69299; ⌊e + e^8⌋ = 2983, log 5967 ≈ 8.69400; cost ≈ (8.69400 − 8.69299)/2 ≈ 0.000503; bound 10e^(−32) + 4e^(−7) ≈ 0.003648 < e^(−1); fee′ = (s² + 1)^(−3/2)/2 ≤ 1/2; ⌊r + s⌋ − ⌊s⌋ ≤ r + 1 ≤ 2r, 2⌊s⌋ + 1 ≥ s; e^31 ≥ 20, e^6 ≥ 8 | holds | none |
| 3.9(a), (a′), (a″) chip systems | grid 9 × 9; grid 5 × 5; constant bucket | √2/4 ≈ 0.353553 < e^(−1) ≈ 0.367879; 0.24 + 0.24i and its negative share (0, 0), distance 0.48·√2 ≈ 0.678823 > e^(−1); constant bucket at w = 0, x = 1, y = −1 would need 2 ≤ e^(−1); 4e² ≈ 29.556 so #𝒞 ≥ 30 | holds; `IsChipSystem` rejects the trivial model | none |
| 3.9(b)–(c) peel | x = 0; x = q; q not bounded | zero flag forces coef(tag 0) = 0; target flag forces coef(tag q) = q when Bound_w(q); earlier errors stay 0 through the zero flag | holds | none |
| 3.9(d) geometric bound | n = 0, 1; h = 1/2 | n = 0: 0 ≤ (1 + h)e^b; n = 1: e^b ≤ (1 + h)e^b; 1/(1 − e^(−1/h)) ≤ 1 + h ⇔ e^(1/h) ≥ 1 + 1/h; variant h·e^b fails at h = 1/2 | holds | none |
| 3.9(e), `digitizes_focus`, `digitizes_wide` | H = 1, N = 324; N = 26244 | (H + 1)κ(i, j) − i = (H + 1)N(H + 2) = D − 1, so each term ≤ e^(D + w − 1)e^(−κ); Σe^(−κ) ≤ N(H + 2)e^(−N(H+2)) ≤ 1/e; charge(1, 324) = 1945 (also checked in Lean by `norm_num`); charge(1, 26244) = 157465; 972·e^(−972) ≤ 1 | holds | none |
| 3.9(f), `digitSupply` | restriction to Galois, totally complex K | the restricted statement follows by specialising K (elaborated in a scratch file: `obtain ⟨D, hD, h⟩ := digitSupply H hH; exact ⟨D, hD, fun K _ _ _ _ => h K⟩`) | README and Lean agree; the Lean form implies Part V's DigitSupply | none |
| 3.10(a), (a′) units | K = ℚ; one infinite place; N = 2 | u = 2^(j+1), w = (j + 1)log 2 − h > W once 2^j > e^(W+h); in general \|u\|_v ≥ N^(j+1), \|σu\|/e^(w−q) = (\|σe\|/\|e\|_v)^n e^(h+q) → 0 | holds | none |
| 3.10(c) signed cells | n = 0, 1; W = 0 | \|axis\| ≤ (e^W/4)(2 − 2^(1−n)) = e^W/2 − e^W 2^(−n)/2, so \|x\| < e^W/2; a_0 = + gives axis ≥ e^W 2^(−n)/2, so x > 0; step(0, 0, +) = 1/4, step(0, 1, −) = −1/8; inside (0, (+)) ⇔ 0 < x < 1/2 | holds | none |
| 3.10(d), (e) parcels | K = ℚ, k = 0, 1 | 2^(k·1) = 1, 2 classes; \|σz\| ≤ \|Re\| + \|Im\| = max(\|har_σ z\|, \|har_σ̄ z\|); r_ℚ ≥ 1 by the definition of the radius | holds | none |
| 3.10(f) Layouts, constants | A = 1, g = 1; library's `overhead` | C = 10⁶A² ≥ A; 14400 + 960 = 15360 ≤ 250000 = 10⁶/4; overhead A H = 1 + H·(1000·H·(A·H))·(3000·A) + H = 1 + 3·10⁶A²H³ + H ≥ B | holds | none |
| 3.10 comparison of covering radii | real and complex places | \|z\| ≤ \|Re z\| + \|Im z\| ≤ √2\|z\|, so μ_M ≤ μ_H ≤ √2μ_M; max ≤ Euclidean ≤ √(r₁ + r₂)·max | holds | none |
| 4.11(c), (c′) the constant | grid; #𝒞 ≤ e^(10⁶)/10^53 | (10⁶ + 1)(10⁶ + 2) = 1000003000002; ×324 = 324000972000648; charge = …649; C₀ = 324000973000649 < 10^15; 10⁴⁰C₀ < 10^55 < e^(10⁶) ≈ 10^434294; in general 10⁴⁰C₀ < 10^47 + 4.00002·10^52·#𝒞 ≤ 10^47 + 0.400002·e^(10⁶) | holds | none |
| 4.11(a), (b) Transmission and gates | Galois versus all F | the library's `transmission` concludes for every number field F; `gates` restricts to Galois F; ℚ(2^(1/3)) is covered by the first only | README agrees (see C01 for the label) | C01 |
| Headline "tests read the world" | — | 1.3(d) with Hit_w(l, 0, d, ·) and 1.4(d) are the statements; the library's `paid_hit` reads `u.Paid d x ↔ ∀ i l, u.w.Hit l 0 d (coeff i ∘ x)` | agrees | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5 | yes | yes | scenes and cells, signal models, W(A) with entries of norm ≤ 1, signal, worlds and forward |
| 1.1 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.5 and 3.6 | yes | yes | 3.6(a)(ii) injectivity, (v)–(vii) stated there with outlines and left to this roadmap by its Scope |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4 and 1.5 | yes | yes | 1.3(d) slab laws and s_p(1) = 0; 1.4(d) the two Matches clauses; 1.5(e) product on a hue |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | (d)(ii) finite interpolation, (d)(iii) separation with integer-valued maps |
| 1.2 | PressureLawsAndTaggedPackets §§1.4, 1.5, 1.9, 2.1 and 2.2 | yes | yes | branch(v, j), Tag, PowerTag, the tag rule, Probing |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §§2.4, 3.7 and 4.9 | yes | yes | 2.4(e) A_inf-linearity; 4.9(a) kernel generated by the image of β(i), its powers; 4.9(b) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | (b) stations and home stations |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks |
| 1.3 | PressureLawsAndTaggedPackets §§1.4 and 1.5 | yes | yes | Deep_k, Hit |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | (c) Deep_k and the ideal (t, p^k); (e) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Quiet |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | layer structures at 2 and at every prime (strictness for every m ≥ 2), each clause used |
| 1.4 | PressureLawsAndTaggedPacketsPartV §§2.5 and 3.6 | yes | yes | germs at U-most indices; frozen maps |
| 1.4 | PressureLawsAndTaggedPacketsPartVII §§2.5 and 3.9 | yes | yes | 2.5(a) layers (twice and strict at 2); 3.9(a) Decode |
| 1.5 | PressureLawsAndTaggedPackets §§1.9, 2.9 and 2.10 | yes | yes | Scale, Fit (a/2 ≤ a_b, b_b ≤ 2a, b_b ≤ 1.7a_b), rate = (m/L)aμ_b, designs |
| 1.5 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | the padding clause with 2a_b < b_b |
| 1.5 | PressureLawsAndTaggedPacketsPartV §§3.6 and 4.8 | yes | yes | 4.8(c) Supplies, layouts, the clauses of Valid used in (h) |
| 1.5 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | On, Window, Like |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §§2.5, 3.8, 3.9 and 4.12 | yes | yes | Pure; Prefix (track, specialize) as transcribed; 3.9(b)–(d); g_ε = 32 − log ε |
| 1.5 | PressureLawsAndTaggedPacketsPartIX §4.10 | yes | yes | (a) Supply, (b) Upshot with the three clauses as transcribed |
| 1.6 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9, 2.2 and 2.9 | yes | yes | Sound's digit clause on the band (a, pa) with d ≥ h; the limit law of Probing; Free |
| 1.6 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | stations |
| 2.7 | PressureLawsAndTaggedPackets §§1.5, 1.7, 1.9, 2.2, 2.3, 2.4 and 2.9 | yes | yes | Carries, Dom, Vanish, the quiet law, Grading's merge, Angular's flank, Upgrade |
| 2.7 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4, 3.6 and 3.7 | yes | yes | 3.6(c) steps; 3.7(a)–(e): the claims proved here are stated there with outlines |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) the marker law under the ceiling (tilt_l(t), 0) |
| 2.8 | PressureLawsAndTaggedPackets §§2.2, 2.3, 2.4, 2.5, 2.9 and 2.10 | yes | yes | SeedGate clause by clause (D = 10 in the free read), Works |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | PrismAPI |
| 2.8 | PressureLawsAndTaggedPacketsPartV §§2.4, 3.6, 3.7 and 4.8 | yes | yes | 3.7(d) consoles and one play |
| 2.8 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel |
| 2.8 | PressureLawsAndTaggedPacketsPartVII §§4.11 and 4.12 | yes | yes | B = 1000·β(C, W) with β = 16C + W + 1; 4.12(b) as quoted |
| 2.8 | PressureLawsAndTaggedPacketsPartIX §§3.9, 4.10 and 4.11 | yes | yes | 3.9(c); 4.10(e) targetWidth; 4.11(d) as quoted |
| 3.9 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b) modes, Digits, DigitSupply; the Lean transcription matches clause by clause |
| 3.9 | Isoperimetry Layer 2 | yes (main) | yes | the isodiametric inequality for bounded sets |
| 3.10 | PressureLawsAndTaggedPackets §§1.10, 2.8, 2.9, 2.10 and 2.12 | yes | yes | Cube, Forecast, Good; r_F ≥ 1 the radius of the chosen tiling |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §4.8 | yes | yes | (c) tilings in Hartley coordinates and the box counts |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (c) Layouts with C ≥ A and D ≥ B |
| 4.11 | PressureLawsAndTaggedPackets §§2.5 and 2.10 | yes | yes | Laws contains Angular and Grading; Gates, Engines |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.10 | yes | yes | PrismAPI holds; Local holds with r = e_2 |
| 4.11 | PressureLawsAndTaggedPacketsPartV §§3.7, 4.8 and 4.9 | yes | yes | 4.9(a)–(c); see C01 for the clause label |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | (a) the fuel supply |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes | yes | (b) a prefix fuel exists from Fuel(wide, C) |
| 4.11 | PressureLawsAndTaggedPacketsPartIX §§2.6 and 3.9 | yes | yes | reserve(C) = max(e^(10⁶), 10⁴⁰C) ≥ 1000; 3.9(e) |

All family roadmaps were read at the heads of the open pull requests that add them; Isoperimetry, GlobalFields §§3.3 and 3.5, GeometryOfNumbersAndQuadraticArithmetic §4.4 and IrreducibilityCriteriaAndPrimeDivisors §2.1 on main.

## Verified sound

- **Principles.** No route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no copied passage, no algorithm, no sorry'd data, no `set_option`. No machine path, pull-request number or process word in `README.md`, `Suggested.lean`, `sources.toml` or `metadata.toml`. `additions.json` is empty and the package changes no supplier.
- **Elaboration.** `Suggested.lean` elaborates with three `sorry` warnings and nothing else. 9 declarations (6 definitions with real bodies, 3 theorems); each elaborated type compared with its README statement: no binder lost, `4 * Fintype.card 𝒞 ^ Module.finrank ℚ K` parses as 4·(#𝒞)^(n_K), `digitSupply` quantifies over `K : Type`.
- **Padding probe, all 3 theorems.** `simp`, `rfl`, `infer_instance`, `exact?` and `simp` with the definitions unfolded close none of `digitizes_focus`, `digitizes_wide`, `digitSupply`. No definition is restated, no Check mirrored, no value computed.
- **Headline theorems.** Digit supply: stated (`digitizes_focus`, `digitizes_wide`, `digitSupply`). Layout supply, gate step, tests read the world, and the Layer 2 theorems: named in the module docstring as not statable, each with the carriers it lacks (designs, Good and Cube; setups, Laws and Engines; worlds, ghost rings and radios); none of these carriers is at the pins or on main, and the family's roadmaps are open pull requests whose files may not be imported.
- **Names.** All 9 backticked names the README gives as this roadmap's own are declared. Library names opened at the pins: `IsCompact.finite_cover_balls` (alias, Mathlib/Topology/MetricSpace/Pseudo/Basic.lean), `NumberField.Embeddings.card` and `NumberField.Embeddings.pow_eq_one_of_norm_le_one` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean), `NumberField.Units.dirichletUnitTheorem.exists_unit` (Mathlib/NumberTheory/NumberField/Units/DirichletTheorem.lean; statement as the contract says), `Ideal.absNorm_span_natCast` (Mathlib/RingTheory/Ideal/Norm/AbsNorm.lean), `Real.add_one_le_exp` (Mathlib/Analysis/Complex/Exponential.lean), `IsLocalization.mem_map_algebraMap_iff` (Mathlib/RingTheory/Localization/Ideal.lean), `NumberField.RingOfIntegers.basis`, `NumberField.IsTotallyComplex`, and Tau Ceti `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` (TauCeti/MeasureTheory/Measure/Lebesgue/Isodiametric.lean; bounded sets, no measurability, as the contract says).
- **Sources, the sample (all 11 sections).** OAI26RHE: 3.6.3 on p. 244 (OAI26RHE line 12469), Lemma 3.122 and "Reduction to bits" on p. 251 (lines 12806, 12826), 3.6.6 on p. 255 (line 13042), 3.6.8 on p. 257 (line 13123), "Combining tags on a packet" on p. 258 (line 13206), "Multiplying the order at a prime P" on p. 259 (line 13231), "Encoding the initial digits" on pp. 259–260 (line 13246), "A uniform construction at order m" and "Specializing the masks" on p. 260 (lines 13281, 13292), 3.6.14 and Definition 3.139 on p. 278 (lines 14181, 14213), Definition 3.140 and "Encoding the archimedean coordinates" on p. 279 (lines 14235, 14249); printed page numbers equal page positions (running head read on p. 245). What the README says each passage does agrees with the text. OAI26lib at commit 25d68c0: every declaration located in Test/Transmission, Test/DepthGauge, Test/Purchase, Test/Reports, Payload/Supply, Payload/Peel, Payload/Complete, Gates, Flowering and Zoom exists there under the name given; `transmission`, `gates`, `digitSupply`, `layouts`, `supply`, `paid_hit`, `high_exists` and `overhead` have closed terms and the statements the README gives (`charge`, `geometric`, `Chips`, `Digits`, `DigitSupply`, `GateStep`, `step`, `axis`, `Inside` read as definitions).
- **Dependency check.** Output: `depcheck: 124 roadmaps, 570 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check.** Output: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED all clear), the family's citations read at the heads of the open pull requests that add each roadmap.
- **Duplication.** Mathlib and Tau Ceti have none of the 9 declarations (no library hit for `charge`, `IsChipSystem`, `Mode`, `Digitizes`). No other roadmap, on main or open, mentions chip systems or declares these names. The claims 1.1(d)(i), (ii) first part, (v) and 2.7(d)–(f) are stated by PressureLawsAndTaggedPacketsPartV 3.6–3.7, whose Scope leaves to this roadmap "the proofs through the calculus on one stage of the claims of 3.6 and 3.7 whose routes are outlines", and this README's Scope says the same: one owner for each statement, the proofs here.
- Overlap check: read the scope and consumer sections of PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartIX, and every passage of PressureLawsAndTaggedPacketsPartXII that names this roadmap (no roadmap on main is close); shared objects: radios, stations, steps, barriers, consoles, DigitSupply, Layouts, GateStep and Transmission as statements — owner PressureLawsAndTaggedPacketsPartV; their proofs, the tests at stations, the two gates and the gate step — owner this roadmap, as PressureLawsAndTaggedPacketsPartV, PartVI, PartVII, PartIX and PartXI each say in their consumer or scope sections.
- **Completeness.** Every section has a `*Needs:*` line, a locator line and a status; all 22 Checks recomputed and true; each separates something except "the empty gift" of 1.6 and "order 0" of 1.2, which are honest boundary cases. `metadata.toml` has `topic = "math.NT"` and `core = true`, right for number theory. Every cited work is in the manifest.
- Downstream use: DigitSupply for every number field (PressureLawsAndTaggedPacketsPartV 4.8(b), PressureLawsAndTaggedPacketsPartVI 3.12(a)), 5 clauses: modes and admissibility → `Mode`, `Mode.Admissible`; active embeddings → `Mode.active`; digit expansions with costs → `Digitizes`; the constant D ≥ 1 uniform in K for focus modes → `digitSupply`, with `charge` and 3.9(e); D′ ≥ 1 per field in the wide mode → `digitizes_wide`. The scratch specialisation to Galois, totally complex K elaborated with no extra hypothesis.
- Downstream use: the gate step with its constant (PressureLawsAndTaggedPacketsPartXII through Gates and Engines), 6 clauses: PrismAPI → PressureLawsAndTaggedPacketsPartIII 3.7–3.8; Local → PartIII 4.10(a); DigitSupply → 3.9(f); Layouts → 3.10(f); Games for Laws → 2.7(g); Engines(P, C) for every F with C = 10⁶A² → 4.11(a)–(c′). Not statable in Lean at the pins, as the docstring says.
- Filed text: 11 sections compared; departures: none. Rows: §1 → 1.1 reworded ("Part VI §1(a)" followed to PressureLawsAndTaggedPacketsPartV 2.3(f), which Part VI cites); §§2–8 → 1.2–1.6, 2.7(a)–(c), 2.8 reworded with statuses as filed; §9 → 3.9 with (f) as filed; §10 → 3.10 with (f) for every admissible H; §11 → 4.11 with (b) stated for GateStepAll and the filed GateStep following from it, and the filed bound #𝒞 ≥ 30 in 3.9(a″). The census of import closures in the filed §11 (125 and 54 files) is a count of the library's files, neither a definition nor a theorem; its mathematical content, that no section uses a zero of a zeta function, stands in the Conventions. The Summary carries the filed end goals.
- **Beyond the filed text**, each recomputed above: 1.1(a′), 1.1(d), 1.3(b′), 1.4 at every prime, 2.7(d)–(g), 3.9(a′), (a″), (f′), 3.10(a′), (b′), (d′), (e′), 4.11(c′), the Checks, and the citation of Neukirch99.

## Not verifiable

- Neukirch99, Chapter I, (7.3): paywalled and recorded as uncertified; the locator was not read (see the question above). The route of 3.10(a) rests on Mathlib's `exists_unit`, which I opened.
- OAI26lib files not opened this round: Test/{Radio, Channel, Slots, Frozen, Tags, Station, Decoder, Routing, Seeding, Homing, SeedGate, Perturbation}, Realize/*, Payload files other than the five named above, Gate/*, W/*, Analytic/Box, Spindle/Prism, EllipticRank/* and BSD/RADCOM/C02/Market/Sources. Their declaration names in the locator lines of 1.1, 1.2, 1.4, 1.5, 2.7, 2.8 and 3.10 were not rechecked; the statements of those sections were checked on the mathematics and against the suppliers instead.
- Nothing of the library was built: "proved in the collection's Lean development" was checked by reading closed terms in the twelve files opened, not by compiling them.
- The route of 3.10(f) is an outline (status T2, as filed); its ten steps were checked for internal consistency and for the constants, not as a proof.

## Source issues

- none

## For the human reviewers

- Licence: `charge`, `Digitizes` and `digitSupply` in `Suggested.lean` carry the names, and `IsChipSystem` the statement, of declarations in openai/math (lean/OAI/NumberTheory/RankCircuits/Sharp/Payload/Supply.lean, Peel.lean, Sharp/Zoom.lean; Apache-2.0, no copyright line).
- Licence: `sources.toml` records both OpenAI texts with `licence_class = "author-page"` at raw.githubusercontent.com of the publisher's repository; both are machine-written and unrefereed, as the manifest says.
- Scope: in scope only by the maintainers' decision 1; no refereed source states the headline targets (the manuscript OAI26RHE is an unrefereed preprint).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c225919b0d80ec232d375da985a1b314e0dc5b5d", "job": "REV-PKG-PressureLawsAndTaggedPacketsPartX", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
