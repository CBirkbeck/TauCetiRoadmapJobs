# Review of NoPatchRuleByDiagonalizationPartIX (pull request #8418 at e99fe8b)
**Verdict:** accepted

**Summary.** Accepted. Every headline statement checks out: graded arithmetic at cubic budgets, (MS) given (GA), the value and smallness of the soup of a cut, and (I3_φ). Each one matches the formal library at the cited declarations, and the restated carriers agree with NoPatchRuleByDiagonalization's and its siblings' Lean files. The 46 budget inequalities and the exhaustive counts of 4.1, 4.3 and 5.2 recompute exactly. Two small corrections (a numbering bullet that describes citations no roadmap makes, and one sentence of the description) and one format note, none blocking; the human reviewers have only the arrangement and the licence of the source to look at.

## C01 — The Numbering bullet of the Conventions says that the other parts cite this roadmap as "Part IX §N(x)", and none does

A reader who looks for these lettered citations finds none, so the bullet points at a practice that does not exist. The bullet (Conventions, line 31) maps "Part IX §N(x)" onto the sections N.m. But NoPatchRuleByDiagonalizationPartX, the only part that cites this one by section, writes NoPatchRuleByDiagonalizationPartIX §§1.3, 3.3, 4.1, 4.2 and 11.1. NoPatchRuleByDiagonalization names "Part IX" with no section, and a search of the open heads and of main finds no "Part IX §" anywhere. The lettered labels belong only to the text this roadmap was written from. One option is to drop the bullet. Another is to keep the concordance and replace "the statement that the other parts of this roadmap cite as Part IX §N(x)" with wording that claims no citations, for example "the statement lettered §N(x) in the outline of the ten parts".

## C02 — The description says the sparse-minor class "remains open", while the README gives its route in NoPatchRuleByDiagonalizationPartII

The summary block's paragraph **Why Tau Ceti wants it.** ends: "Only the sparse-minor class remains open." A reader takes this to mean that (SR) is unproved in the plan. The README's Conventions (Classes bullet) instead say that its route is NoPatchRuleByDiagonalizationPartII §4.3, which writes that route in full. In this roadmap (SR) is only the remaining hypothesis of 11.2. A correct version would be: "Only the sparse-minor class remains a hypothesis here; NoPatchRuleByDiagonalizationPartII §4.3 gives its route."

## N01 — `Nat.testBit` and `Int.testBit` are listed under "From Mathlib" but come from Lean core and Batteries

At the pin, `Nat.testBit` is defined in Lean core (`Init/Data/Nat/Bitwise/Basic.lean`) and `Int.testBit` in Batteries (`Batteries/Data/Int.lean`); both reach the file through Mathlib's imports. NoPatchRuleByDiagonalization §1.4 writes "Batteries' `Int.testBit`, through Mathlib". The same wording would fit here.

## Verified sound

Adversarial pass (one row per sampled target, per headline and per target a remark touches):

| statement | instances tried | values computed (README side / check side) | result |
| --- | --- | --- | --- |
| 0.2 (L1), (L2) | general T > 10^5000; exponents compared | L1: left ≤ N·2^(1+(peak+10^20)T), right N·2^((peak+5·10^899)T). L2: left ≤ N·2^(3+(peak−15·10^899+1)T) < N·2^((peak−10^900)T) | holds; library sparse_result closes both by diag_bound |
| 0.4 (S1)–(S5), (C6), (C10), (F1), (F2) | D = 2^(2L), B(1) ≤ 2L | 2D+2^(B(1)) ≤ 3·2^(2L) ≤ 2^(B(10^9)); C6 ≤ 4·Q₉²R₁₀ = 2^(2+1.2·10^10·T) ≤ Z₁₂; 18 diag_bound goals counted in PhaseALoomHost (S2 twice) | holds; count 18 confirmed |
| 0.5 (D1)–(D9), (W1), (W2) | library cost composition in PhaseASpeed | D1: 5(k+k°+1)+24+(k+k°+1)+1 = 6k+6k°+31; D5: 3(k+9k+6k°+38)+5 = 30k+18k°+119; D8: (2k+2)+k+8 = 3k+10 | all match README |
| 1.1 growth | f(n) = 4096^(3^n); f(n) = 2^(3^n) | first is cubic, not a budget: 2^384 > 2^36; second fails the jump: 4096·2 = 8192 > 8 | Checks true |
| 3.2 mesoscopic budget | f°(n) = B(10^24·32^n) | f°(n)^32 = 2^(32·10^24·32^n·T) = f°(n+1); f°(0) = B(10^24) ≥ 4096; library budget, fuel_low identical | holds |
| 4.1 balance as inequalities | (a,b),(b,a),(c,c),(c,c); (a,b),(a,b),(b,a),(c,c); all ≤ 2 records over 3 keys | charge 0, balanced; +1 at (a,b), unbalanced; 21,533,203 multisets, 577,135 balanced, 453,879 pairs neither alone (recomputed) | Checks true |
| 4.2 emission | k = 0, constant socket (a,b) | χ = e_(a,b) − e_(b,a) ≠ 0, while Emits at cost 0 has no slot, so q = 0; library emits_socketCharge gives 4(k+k) with 1 ≤ k | holds; k ≥ 1 needed |
| 4.3 sparsity across groups | edge λ ≠ μ; strict two-vertex case; all maps ≤ 3 vertices | 4 ≤ 4; 0 ≤ 0; 0 ≤ 4; 30,015,468 cases, 0 violations, 22,473,516 equal (17,978,760 crossing), 7,541,952 strict, 20,997,816 fail without 2 | Checks true (recomputed) |
| 5.2 values of a connected partition | all connected maps ≤ 3 vertices, κ into 3 values; disconnected pair | 10, 664, 119,232 maps; 3,225,270 cases, 0 violations of cross/2+1, 914,214 equalities; disconnected: 2 values, cross 0 | holds; connectedness needed |
| 5.3 soup of a cut | M = 0 (no labels); coordinates against library CutParams.soup | empty multiset fails at (0,p,x(p)): 0+1 > 0, so soup and loom values are both 0; Coord = Receipt ⊕ Δ ⊕ sockets in both | matches |
| 6.2 buses | Bridge clause; offset sign | library Bridge has Fits d d (self-reverse slot socket); offset = slope·(−i) − limit = −g(δ)i − l(δ) | matches README |
| 6.3 loom of a bus | g(δ)=1, l(δ)=0, i=2, bonus at all N marks | one bonus: cost compared with 2; N bonuses: with 2N | Check true |
| 6.4 deals | Bounded, Correct against library | records ≤ N·B(peak+10^20), exponent −i+cost(τ) ∈ [−D,0]; Correct = neat ∧ extract | identical |
| 6.5 value of the loom | g=1, l=0, i=2; pin 3, cost(τ)=1 | accept ⇔ c−2 ≤ 0 ⇔ charge c+u(2) ≤ 0; exponent −2: ω = 1/4 dyadic, 0 mod 2 | holds |
| 8.2 regrouping | library sum_host | F_φ(x) = Σ_(i,c) ω_φ(−i)·Π_p S(query): same sum over Fin(D+1) × wirings | identical |
| 9.3 loom of a small bus | library exp_bound, charge_bound | exponents ≤ D + 2^(B(1)) ≤ 2^(2L+1); charges ≤ 2D + 2^(B(1)) ≤ 2^(2L+2) ≤ 2^(B(10^9)) | holds |
| 11.1 phase A | library PhaseA.final, Final.PhaseA | CP at (10^1300, peak+10^10, 100); Lean PhaseA identical to NoPatchRuleByDiagonalization's and to the library's | holds |
| Lean gradedArithmeticAt_of_isCubicBudget | f = 4096; w = 0 (4-ary gates) | costs 33,587,206; 234,987,532; 33,591,305; 33,591,306; 33,579,012, all < f³ = 68,719,476,736; adders need 3-ary gates | true; no one-tactic close |
| Lean msClass_of_gaClass | M2–M8 at Q° = B(10^902), b° = 10^905·T | M4 room 2.219·10^40; 10^24·32^34 ≈ 1.497·10^75 ≤ 10^100; Lean MSClass = library MesoScheme field by field | true; no one-tactic close |
| Lean Loom.value_soupOfCut | M = 0; realisation of environment sockets | both values 0; rows realised ⇔ environments of own colours (NoPatchRuleByDiagonalizationPartVIII §0.1); uniqueness gives bijection | true; no one-tactic close |
| Lean Loom.smallA_soupOfCut | L1, L2 above; cut clause | ≤ K° rows per key; keys ≤ cross/2+1; sparsity ≤ (c+1)(1+B(1)) + 2N + 2c ≤ N·B(peak−gap) | true; no one-tactic close |
| Lean phaseA_of_compressionProperty | error budget | 2^(N·B(z)) calls × err(N·B(z)·B(1)) ≤ err(2) = 1/4 by A4 | true; no one-tactic close |
| 1.3 class (GA), 11.2 (README only) | budget ⇒ cubic | f³ ≤ f^32 for f ≥ 1; 11.2 composes 1.3, 3.3, 11.1 | one-step corollaries, as the docstring says |
| Conventions, Numbering bullet (C01) | lettered citations | 0 occurrences of "Part IX §" in open heads and main; Part X cites §§1.3, 3.3, 4.1, 4.2, 11.1 | out of date |

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), T > 10^5000 |
| 0.1 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials at a scale, h = 10^5000 |
| 0.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales |
| 0.2 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials |
| 0.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales |
| 0.3 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials |
| 0.4 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(1) ≤ 2L |
| 0.4 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials |
| 0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales |
| 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials |
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, easy maps |
| 1.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets; recognised, accessible, query |
| 1.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | amounts at grades |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | connectives k+l+1, ¬ k+1, selector k+l+m+1 |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | quantifiers #I·(k+1) |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | g = g′ at len·(k+l+2), g = y₀ at len·(k+2) |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product k+l+1, family #I·(k+1) |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easy maps into products |
| 1.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | formats |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | (n+2)(k+l+2), (n+2)(k+l+3(n+2)), (n+3)(k+l+3), (n+2)(k+l+2) |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | [m] fast at 3(⌈log₂ m⌉+3); value of easy map |
| 1.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | the class (GA) |
| 1.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (f) |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | juxtaposition, binary digits |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | short presentation at len+1 = 3 for ports |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | componentwise easiness |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | presentations |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §1.2 | yes | yes | parent labels [M] × [4] |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §2.2 | yes | yes | rows for (M, 4M, 4M+1) |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §7.1 | yes | yes | headers [M]×[M+1]×[4M+1]×[M]^1024 |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §7.2 | yes | yes | round labels, 3074 rows |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | labels for (M, t) |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §1.2 | yes | yes | parent test, three clauses |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §2.1 | yes | yes | sum check |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §2.2 | yes | yes | sum scheme for (M, 4) |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §5.1 | yes | yes | Hit_C at C = 1024 |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §6.1 | yes | yes | masked environments |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §6.2 | yes | yes | the test of a system |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §7.1 | yes | yes | counts, weights, check |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §7.2 | yes | yes | round test |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | separator test |
| 3.1 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | key κ_t |
| 3.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales |
| 3.2 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budget definition |
| 3.3 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | scheme when 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)(4Q+1) ≤ K, t = 4096b |
| 3.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (MS) constants |
| 3.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (e), (g) |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, reverse, balance |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | swapped components at same cost |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes | single entries for k ≥ 1; sums k+k′ |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions |
| 4.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation |
| 4.3 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | loads subadditive |
| 4.3 | NoPatchRuleByDiagonalizationPartVIII §0.1 | yes | yes | environment sockets (Checks only, so marked in Dependencies) |
| 5.1 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, validity |
| 5.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | sparseness |
| 5.2 | NoPatchRuleByDiagonalization Layer 2 | yes | yes | port maps, connectedness |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | crossing number |
| 5.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts |
| 5.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets |
| 5.3 | NoPatchRuleByDiagonalization §3.5 | yes | yes | loom data |
| 5.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (MS) scheme |
| 5.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups |
| 5.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | separator schemes (e) |
| 5.4 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cut bound a·c ≤ #V + K·k |
| 5.4 | NoPatchRuleByDiagonalization §3.1 | yes | yes | soup values |
| 5.4 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) balanced ⇒ realised |
| 5.4 | NoPatchRuleByDiagonalization §3.5 | yes | yes | loom values |
| 5.4 | NoPatchRuleByDiagonalizationPartVIII §0.1 | yes | yes | realisation ⇔ environments of centres |
| 5.4 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M3) |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | smallness of type A |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | loads |
| 6.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | D = N², processors |
| 6.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | binary presentation |
| 6.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | wirings |
| 6.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | juxtaposition |
| 6.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets of kit records |
| 6.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | kits, cost gates |
| 6.3 | NoPatchRuleByDiagonalization §3.5 | yes | yes | loom |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, acceptance, exponent j + c(τ) |
| 6.5 | NoPatchRuleByDiagonalization §3.4 | yes | yes | bundle values |
| 6.5 | NoPatchRuleByDiagonalization §3.5 | yes | yes | loom values |
| 6.5 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | multisets of values |
| 6.5 | NoPatchRuleByDiagonalizationPartVII §1.3 | yes | yes | nonzero balanced, ≤ 1 root ⇒ one x |
| 7.1 | NoPatchRuleByDiagonalization Layer 2 | yes | yes | induced maps |
| 7.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation |
| 7.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | assembly condition, configurations |
| 7.1 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | (a) constancy |
| 7.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | panels |
| 7.1 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M2) |
| 7.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) |
| 7.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations |
| 7.2 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (SR) |
| 7.2 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | cable assembly k ↦ n−1−k, (b), (c) N·L |
| 7.2 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M1) |
| 7.2 | NoPatchRuleByDiagonalizationPartVII §1.1 | yes | yes | realisations are panels, distinct sockets |
| 7.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (SR) |
| 8.1 | NoPatchRuleByDiagonalizationPartIV §6.4 | yes | yes | size (b+k+6)⁴, width w+10 |
| 8.1 | NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | arguments fast at B(peak+10^9) |
| 8.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast hosts |
| 8.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | monotonicity |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | slabs |
| 8.2 | NoPatchRuleByDiagonalization §3.1 | yes | yes | F_φ, pin counts |
| 8.3 | NoPatchRuleByDiagonalization §1.2 | yes | yes | (b)(ii) |
| 8.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | compressions |
| 9.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | bounds of a compression |
| 9.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | formats |
| 9.2 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | connectives |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | quantifiers |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | one gate on short codes |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | products |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | negation, product, difference |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | numerals |
| 9.3 | NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | headers fast at B(10^9) |
| 9.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | formats |
| 10.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | values |
| 10.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (MS) |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §1.5 | yes | yes | composition with easy maps |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product, sum, subtype costs |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easy maps |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | key presentation 3(⌈log₂ M°⌉+3) |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | number of a code, m ≥ 2^len |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes | dense emission, single entries |
| 10.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fastness of type A |
| 11.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | CP_φ |
| 11.1 | NoPatchRuleByDiagonalization §4.2 | yes | yes | PA_φ |
| 11.1 | NoPatchRuleByDiagonalization §4.3 | yes | yes | (I3_φ), relations (a)–(b) |

- Source locators: the 15 sampled sections checked against OAI26lib at commit 25d68c0, reading 20 of its files in full (PhaseA, PhaseABus, PhaseALoom, PhaseALoomHost, PhaseASpeed, SocketCharge, SeparatorSpec, SeparatorMeso, SeparatorFast grades, MesoSpec, GrammarSpec, GrammarKnit, HostCodec, Final, DSLGrid, NoPatch.lean and others). Every named declaration was found there, with the stated hypotheses.
- Library at the pins: `SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one` (Combinatorics/SimpleGraph/Acyclic.lean), `Finsupp.support_add` (Algebra/Group/Finsupp.lean), `Multiset.map_univ_coe` (Data/Multiset/Fintype.lean), `Nat.clog`, `Nat.le_pow_clog` (Data/Nat/Log.lean), `Nat.testBit_eq_false_of_lt` (Data/Nat/Bitwise.lean) opened. `TauCeti.Propositional.Derivable` (Logic/Propositional/Resolution.lean) is resolution, and Tau Ceti has no port maps, looms or bit-gate derivations, as the README says.
- Cross-roadmap citations: 129 rows above, all resolved at the open heads (Parts I–V, VII, VIII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII). The restated Lean carriers are identical to NoPatchRuleByDiagonalization's (Reading through PhaseA), NoPatchRuleByDiagonalizationPartIII's (SeparatorScheme, IsCut, SparseUpTo) and NoPatchRuleByDiagonalizationPartX's (Kit, HasCompression, CompressionProperty).
- Automatic checks: all passed at this head. Dependency check: "depcheck: 106 roadmaps, 481 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against 5006ff29e224", citations read at the heads of #7807, #7992, #7654, #8230, #8049, #6991, #8160, #7944, #8014. No change outside the folder.
- Elaboration: `lake env lean` of Suggested.lean gives only the five `sorry` warnings (lines 752, 773, 900, 908, 921). `#check @` of the five theorems, `Loom.soupOfCut` and `MSClass` matches the README statements; no binder lost. A one-tactic probe (rfl, simp, infer_instance, trivial, decide) closes none of the five.
- Exhaustive Checks recomputed by independent enumeration: 4.1, 4.3 and 5.2 (all counts equal); 1.3 costs at f = 4096, Layer 0 Checks (2^170, 1.809·10^99, 5.79·10^100, 2.219·10^40, 4096·log₂ 1025 = 40965.77) equal.
- Filed text: 12 sections compared (§§1–11 and the end goal of "Why it matters"); departures: none. The cubic-budget forms, 5.2's cross/2 + 1, socket charges over any keys and the soup of a cut for every scheme are added generality, with the filed forms kept beside them. Lettered citations follow their texts to the current ids (Part III §10 → §7.3, Part II §5(c) → §4.3, PlanarPricesInPositiveCharacteristic §1(b)(d_m) → §2.4).
Downstream use: (I3_φ) (Summary, Part X §4.1), 5 clauses: reading → `Reading` (NoPatchRuleByDiagonalization §1.1); (SR) → `SparseMinorClass` (PlanarPricesInPositiveCharacteristic §2.2(b)); (MS) → `MSClass` (3.3); CP_φ → `CompressionProperty` (NoPatchRuleByDiagonalization §3.4, same in Part X's Lean); PA_φ → `PhaseA` (NoPatchRuleByDiagonalization §4.2, identical Lean).
Downstream use: (GA) (1.3, cited by Part X §4.1), 4 clauses: budget → `IsBudget` (NoPatchRuleByDiagonalization §4.1); amount → `IsAmount` (PlanarPricesInPositiveCharacteristic §2.2); derivability → `Derivable` (NoPatchRuleByDiagonalization §1.4); [k] → `Presentation.fin` (NoPatchRuleByDiagonalizationPartIV §3.4).
Downstream use: (MS) given (GA) (3.3, cited by Part X §4.1), 5 clauses: scale → `Scale` (NoPatchRuleByDiagonalization §1.3); scheme → `SeparatorScheme` (PlanarPricesInPositiveCharacteristic §2.2(e)); cut → `PortMap.IsCut` (NoPatchRuleByDiagonalization §2.3); environment presentation → `Presentation.env` (2.1); (GA) → `GAClass` (1.3).

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartX, NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartVIII and NoPatchRuleByDiagonalizationPartV; no roadmap on main is close. Looms, kits, compressions, the classes and PA_φ are owned by NoPatchRuleByDiagonalization (§§3.4–4.3), cited here and restated only in Lean. The bit-language calculus is owned by NoPatchRuleByDiagonalizationPartIV and environment sockets by NoPatchRuleByDiagonalizationPartVIII §0.1, both cited. Socket charges and the routes of (GA), (MS) and (I3_φ) are owned here; Part X cites §§1.3, 3.3, 4.1, 4.2 and 11.1. PlanarPricesInPositiveCharacteristic §2.2(f), (g) state the classes with library-step outlines. This roadmap cites them and writes the full routes, as NoPatchRuleByDiagonalization §4.1 assigns, so it is not a second owner.

Source independence: 21 passages compared with 1 source (the 15 sampled sections plus 0.5, 3.1, 6.1, 9.1, 9.2 and 11.2 against OAI26lib's Lean text), none shared, since the source is Lean code and the README prose. Largest share OAI26lib, 51 of 51 file locators. Contents compared with OAI26lib's module structure: Layers 1–11 track its modules in the import order that the Needs lines force (2←1, 3←2, 5←4, 6←5.1, 7←6, 8.3←7.3, 9.1←8.3, 10.1←5.4 and 9.2, 11.1←all); there is no expository contents order to follow; independent.

Research link: the headline targets are the phase-A input (I3_φ) and the classes (GA) and (MS) of the diagonal argument against the patch rule. They come from the formal library accompanying the OpenAI Math Release preprints (OpenAI, 2026), whose final assembly (FunctionFieldBSD/SpectralPrices/NoPatch.lean, no_patch) feeds conditional Tate-for-surfaces and function-field BSD statements. Rests on the README's Summary and on OAI26lib (PhaseA.lean, NoPatch.lean), both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the tests of published mathematics, personal mathematics and importance and fit: every headline and central notion is carried by openai/math, folder Tensor/Diagonal at 25d68c0 (PhaseA, PhaseALoom, SeparatorGraded, SeparatorMeso). Field: combinatorics of port maps and circuit costs, which is mathematics. No cited author or owner matches the pull request's author.

## Not verifiable

- The exact goal forms of the reconstructed cost inequalities (C1)–(C10) of 0.4: the library prints no such goal, and the cost formulas of its rules (outside the files read) were not composed step by step. Each inequality was checked as stated, and the 18 goals were counted at the library's closing calls. For comparison, the costs (D1)–(D9) of 0.5 all match the library's cost composition in PhaseASpeed.lean.

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module docstring: the source says the separator's block size K is polynomial in the shrink parameter; it should be exponential in it (the scheme it builds has K = 1025^(4096b)·(4Q + 1) with b = 8a); affects nothing.

## For the human reviewers

- **Arrangement.** Layers 1–11 follow the library's modules (SeparatorGraded/Numeric, SeparatorFast, SeparatorMeso, SocketCharge, PhaseALoom, PhaseABus, PhaseAWeave, PhaseA, PhaseALoomHost, PhaseASpeed) nearly one to one, in their import order; the README's Dependencies force that order.
- **Licence.** OAI26lib is Apache-2.0 with its copyright placeholder unfilled (manifest `version_note`). Several `Suggested.lean` definitions share names and content with its declarations (`Loom.Weavable`, `Loom.Valid`, `Loom.Neat`, `Loom.Regular`, `Receipt`, `ticket`, `money`, `socketCharge`; PhaseALoom.lean, SocketCharge.lean); the encodings differ.
