<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44089#issuecomment-8012836707 -->
Red team round 2 pass b (claude) of 9c439ea

Verdict: accepted

**Source independence:** 9 passages compared with 1 source (the module comments of nine files of OAI26lib against the Summary and the openings of Layers 1–7, 9 and 10), none shared beyond a run of four words (C02); largest share OAI26lib, 316 of 316 locators; contents compared with OAI26lib's file list: Layers 1–7, 9 and 10 each rest mainly on one or two files, Layer 0 gathers goals of five, D/PhaseA.lean is split over Layers 8, 9 and 11, and the order is forced by the needs lines (2.2 needs 1.2; 3.1 needs 2.2; 5.3 needs 4.1; 6.4 needs 5.1; 7.1 needs 6.4; 8.3 needs 7.3; 9.1 needs 8.3; 10.1 needs 9.2 and 5.4; 11.1 needs 10.1): independent, with the mapping reported to the human reviewers.

**Research link:** phase A, (GA) and (MS) are three of the terms that the formal proof of the failure of the patch rule assembles in the OpenAI Math Release library (OpenAI, 2026), which its statements on divisor classes of surfaces over finite fields and on Ш and rank over function fields use; rests on the README's Summary and on NoPatch.lean of OAI26lib, read here.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed), which carries the four headline targets (D/PhaseA.lean, SeparatorNumeric.lean, SeparatorMeso.lean, PhaseALoom.lean, read). Field: mathematics (combinatorics of maps, circuit size). No source author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and three format notes, none blocking. Every remark of round 1 is repaired at this head, one of them (the clause that tracked the library's description of a loom) in the Summary only: the same clause still opens Layer 5 (C02). The repair introduced no error: I recomputed every count of the two Checks it rewrote (4.1 and 4.3) by exhaustive enumeration and all agree. The full pass was run again on `packages/NoPatchRuleByDiagonalizationPartIX/README.md` (969 lines, 37 sections) and `packages/NoPatchRuleByDiagonalizationPartIX/Suggested.lean` (925 lines, 105 declarations), with every supplier section opened at its current head and the cited library statements read at commit 25d68c0.

## Round 1 remarks, verified at this head

Round 1 had no finding (no R). Its small corrections and format notes:

| round 1 remark | state | witness at this head |
|---|---|---|
| a/C01, bare section numbers of NoPatchRuleByDiagonalizationPartIV in the route of 1.2 | repaired | route of 1.2: "(NoPatchRuleByDiagonalizationPartIV §1.3(iii))", "§1.3(ii)", "§1.4", "§1.3(iv)", "§1.8(a)", "§2.2", "§2.3"; each cost re-read in that roadmap at ebd31d1 and equal |
| a/C02, 4.3 Checks use NoPatchRuleByDiagonalizationPartVIII §0.1 | repaired | needs of 4.3 now list "NoPatchRuleByDiagonalizationPartVIII §0.1"; Dependencies of Layer 4: "its Checks use the environment sockets of NoPatchRuleByDiagonalizationPartVIII §0.1"; that section (843b75d) states "for every labelling ℓ of G, G realises the family of environments of ℓ" |
| a/C03, contract use-lists | repaired | NoPatchRuleByDiagonalizationPartII §5.1: "(7.1, 7.2)"; NoPatchRuleByDiagonalizationPartIV: "§§4.2 and 4.6"; I compared all 29 use-lists of the contracts with the 37 needs lines: each now equals them |
| a/C04, "(GA) at a budget is the class Graded.Numeric" | repaired | 1.1: "The class (GA) is the class Graded.Numeric there, whose clauses range over every budget; (GA) at one budget is defined here."; OAI26lib, D/SeparatorGraded.lean, class Numeric: field `fin (b : Budget)`, the other six over every `Source` |
| a/C05, "Tau Ceti has no derivations" | repaired | Tau Ceti contract: "no derivations of bits by Boolean gates … (the `TauCeti.Propositional.Derivable` of Tau Ceti is derivability of clauses by resolution, another notion)"; found at the pin in `TauCeti/Logic/Propositional/Resolution.lean` |
| a/C06, Summary clause tracking the library | partly repaired | Summary: "its value at an input adds one weighted term for each multiset of labels that meets the loom's checks there and labels some port map with the loom's local test holding at every vertex" (own words, true against NoPatchRuleByDiagonalization §3.5); the same clause remains in the opening of Layer 5: C02 below |
| a/N01, DiskSpec missing from the file lists | repaired | References: "…, DiskCable, DiskSpec and Final"; manifest locator: "PhaseAWeave, DiskCable and DiskSpec (Layer 7)" |
| a/N02, API of 1.1 pointing forward to 1.2 | repaired | the API of 1.1 holds two items, neither about monotonicity in the grade; 1.2 opens with it |
| a/N03 and b/N01, unreproducible random Checks | repaired | 4.1 and 4.3 now state exhaustive enumerations; every count recomputed here (table below) |

No repair introduced an error. The filed Check of §4 (board issue 40917: "3,000 random multisets … 3,000 random port maps") is carried as an exhaustive test of the same two statements; it is a computation, not a statement, and no stated result changed.

## C01 — Four sections use a notion whose defining section their needs lines do not list

A reader who builds a section from its needs line does not find these notions there, although each is owned and named in the Conventions. (a) 7.1 (line 647) takes "G_p the induced map"; induced maps are defined in the opening of NoPatchRuleByDiagonalization Layer 2 (at 665c444: "the induced map on U keeps the partners lying in U and makes stubs of the darts whose partner leaves U") and in no section that the needs of 7.1 (line 657) cite: PlanarPricesInPositiveCharacteristic §2.2 and ArithmeticTensorPricesPartII §8.1 do not use the word. The filed text, §7, board issue 40917, cites Part I §4 for it. (b) 5.4(ii) (line 513) and 10.1 (line 811) state equalities of values S_φ(x) "in every reading"; the value of a soup in a reading is NoPatchRuleByDiagonalization §3.1 (ArithmeticTensorPricesPartII §8.1 has the dyadic value only), which neither needs line (519, 815) lists, and the contract for §3.1 names 6.1 and 8.2 only. (c) 2.1 (line 256) defines "informed at grade n (of a cubic budget …)" by "accessible at grade n", which is 1.1; its needs (line 262) list no section of Layer 1. No direction of supply changes (the base roadmap is already a supplier of each section, and 1.1 needs suppliers only). Add "NoPatchRuleByDiagonalization Layer 2" to the needs of 7.1, "NoPatchRuleByDiagonalization §3.1" to those of 5.4 and 10.1, and "1.1" to those of 2.1, with the Dependencies paragraphs and the §3.1 contract line to match.

## C02 — The opening of Layer 5 keeps the clause that the repair of the Summary removed

"A loom (NoPatchRuleByDiagonalization §3.5) sums over multisets of labels that can be woven into some map" (line 454) is the first item of the module comment of D/PhaseALoom.lean with words dropped (OAI26lib, that file's text, line 21; the shared runs are "over multisets of" and "can be woven into", four consecutive words at most). It is one clause of fifteen words describing a definition, so it is not copying, but it is the same clause that round 1 remarked on in the Summary and the repair rewrote there only. In the roadmap's own terms, as the Summary now has it: "The value of a loom (NoPatchRuleByDiagonalization §3.5) adds one term for each multiset of labels that passes its checks and labels some port map on which its test holds at every vertex."

## N01 — "the one-vertex loom" in the Check of 5.1

A loom has labels, not vertices (line 472). "For the loom with one label whose test accepts every environment, the labelling of one vertex is woven on all ten port maps on one vertex" says what is meant.

## N02 — A missing "and" in the module docstring of `Suggested.lean`

"The objects of NoPatchRuleByDiagonalization (…), of PlanarPricesInPositiveCharacteristic §2.2 (…) that these statements use" (lines 29–34) lacks "and" between the two roadmaps.

## N03 — The scale facts named in the common route of Layer 0

The route (line 40) says the scale facts used are "T > 10^5000, B(1) = 2^T ≥ 2T and L, N, n ≥ 1", while the routes of (M7) and (M8) use T² ≤ 2^T, which holds for T ≥ 4 and does not follow from 2^T ≥ 2T. Naming it there (or writing "2^T ≥ T²") makes the list complete.

## Verified sound

Counts: 105 declarations read (all of `Suggested.lean`); 37 targets read (all of `README.md`); 316 library locators verified by name in the 19 cited files at commit 25d68c0, and the statements behind the headline locators read (below); 46 budget inequalities and 25 Checks recomputed; 9 supplier roadmaps opened at their heads, 74 citation rows; 6 pinned Mathlib declarations and 1 Tau Ceti declaration opened at the pins.

### Declarations of Suggested.lean

Context: one namespace `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIX`; `noncomputable section`, `open Classical`; no `set_option`; six `sorry`, all in theorem bodies; no `def`, `abbrev`, `instance` or `opaque` with a `sorry` body. Section variables: `(s : Scale)` in `Scale`; `{X}` in the bit language; `{Y Z} (P : Presentation Y)`; `{V} (G : PortMap V)`; `{s} (S : Soup s)`; `{s} (F : Host s)`; `{R κ V}`; `{b Δ} (U : Kit b Δ)`; `{Δ} (Γ : CostGate Δ)`; `{b} (S : Slab b)`; `{s} (ℒ : Loom s)`. The elaborated types on record show no hypothesis lost; I compared each with its README sentence.

| declarations | context | compared with | values computed | result |
|---|---|---|---|---|
| `Reading`, `Reading.weight`, `Reading.modulus`, `Reading.Near`, `err` | none | NoPatchRuleByDiagonalization §§1.1–1.2 | ω(−1) = 1/2 dyadic, 0 modulo 2; μ = 2 in both; err(2) = 1/4; modulo m needs 2 ≤ m (carried by `hm`) | equal to the base file, token for token |
| `Scale`, `Scale.B`, `Scale.L`, `Scale.N`, `Scale.n`, `Scale.D`, `Scale.Processor`, `Scale.Input`, `Scale.neighbour`, `Scale.Cables`, `Scale.IsWiring`, `Scale.inputBits`, `Scale.argumentBits` | `(s : Scale)` | §1.3, §3.1 of the base | D + 1 = 2^(2L) + 1, `Nat.clog 2 (D + 1)` = 2L + 1; wiring c_p(j, k) = c_(ν(p,j))(j, n − 1 − k) (`k.rev`) | equal to the base file |
| `Derivable`, `IntDerivable`, `Presentation`, `Presentation.bitSet`, `Presentation.Fast`, `Presentation.Easy`, `Presentation.Emits`, `Presentation.fin`, `Presentation.prod`, `Presentation.pi` | `{X}`, `{Y Z} (P)` | §1.4 of the base | `fin 0`: empty set, no index; `fin 1`: `Nat.clog 2 1` = 0 digits; `fin 5`: 3 digits; injectivity proof uses `Nat.le_pow_clog`, `Nat.testBit_eq_false_of_lt` (both at the pin) | equal to the base file; real bodies |
| `Presentation.env` | `(P)` | README 2.1 | index set P.Index ⊕ (Fin 4 × (P.Index ⊕ Fin 2)): length len c + 4(len c + 2); 23 at len c = 3 | as README |
| `PortMap`, `PortMap.Connected`, `PortMap.IsFlow`, `wedge`, `area`, `totalArea`, `IsRootMark`, `PortMap.IsDisk`, `PortMap.IsPanel`, `PortMap.LimitedBy`, `PortMap.IsConnectedPartition`, `PortMap.SparseUpTo`, `PortMap.IsCut`, `PortMap.env`, `PortMap.Passes` | `{V} (G)`; `[Fintype V]` explicit where used | Layer 2 and §2.3 of the base, PlanarPricesInPositiveCharacteristic §2.2 | empty map connected; ten port maps on one vertex; unit square has `area` 2; cut size counts darts, so it is even | equal to the base file; `IsPanel` is the base's form (∃ r), equivalent to the ∃!-form of Parts II, IV, VII |
| `SeparatorScheme`, `SparseMinorClass` | none | PlanarPricesInPositiveCharacteristic §2.2(e), (b) | M = 0 forces V empty: the empty labelling is unique and is the empty cut, a·0 ≤ 0 + K·k | equal to the base file |
| `Soup`, `Soup.exponentSum`, `Soup.Valid`, `Soup.value`, `Soup.groupSparsity`, `Soup.SmallA`, `Soup.Fast`, `Soup.FastA`, `Host`, `Host.pinCount`, `Host.value`, `Host.Fast`, `PhaseA` | `{s} (S)`, `{s} (F)` | ArithmeticTensorPricesPartII §8.1, §§3.1, 4.2 of the base | type A: cap N·B(10^1000 + 10^20), sparsity N·B(10^1000 − 10^900), B(10^950) rows a key; fast A: B(1000), B(10^200); fast host: B(50), B(10^1200); natural subtraction 10^1000 − 10^900 is exact | equal to the base file and to §8.1 |
| `sockets`, `Balanced`, `PortMap.Realises`, `Assembles`, `IsConfiguration`, `LocalRule`, `LocalRule.Small`, `Kit`, `Kit.Assembles`, `Kit.IsConfig`, `Kit.cost`, `Kit.weightOf`, `CostGate`, `CostGate.Accepts`, `CostGate.coeff`, `bundleValue`, `Slab`, `Slab.value`, `Slab.Within`, `HasCompression`, `CompressionProperty` | `{R κ V}`, `{b Δ} (U)`, `{Δ} (Γ)`, `{b} (S)` | §§3.2–3.4 of the base | accept (j, c): c(δ) + g(δ)·j ≤ l(δ), at g = 1, l = 0, j = −2: c ≤ 2; records and keys ≤ 2^(B(t + 100)), 2^(B(200)) at t = 100; `Kit` without heat, as the docstring and the README say | equal to the base file |
| `IsBudget`, `IsCubicBudget` | none | README Conventions | 4096^(3^n): cubic, f(0)^32 = 2^384 > 2^36 = f(1), not a budget; 2^(3^n) fails f ≥ 4096 | as README |
| `IsAmount`, `GradedArithmeticAt`, `GAClass` | `{X}` | README 1.1, PlanarPricesInPositiveCharacteristic §2.2(f), OAI26lib class Numeric | clause (2) asks `Nat.clog 2 k ≤ f n`, the length bound of "accessible"; clause (1) outside the quantifier over X, as `Numeric.fin` | the four clauses, in order |
| `gradedArithmeticAt_of_isCubicBudget` | none | README 1.3 | w = 0 (gates of ≤ 4 arguments), f = 4096: costs 33,587,206, 234,987,532, 33,591,305, 33,591,306, 33,579,012, each < 1024·f² = 17,179,869,184 < f³ = 68,719,476,736; new amounts ≤ 2^(f+1), 2^(2f) ≤ 2^(f³); k = 0 and k = 1 in clause (1) | true as typed |
| `gaClass` | none | README 1.3 | f^3 ≤ f^32 as f ≥ 1 | true; the filed statement beside the general one |
| `MSClass`, `msClass_of_gaClass` | none | README 3.3, §2.2(g), OAI26lib MesoScheme | (M1)–(M8) below; label length ≈ 4096·10^905·T·10^4·B(10^20) ≤ B(10^100) | fields in the library's order: fast, key easy, test derivable from the environment bits |
| `Loom`, `Loom.Weavable`, `Loom.exponentSum`, `Loom.Valid`, `Loom.value` | `{s} (ℒ)` | §3.5 of the base | empty multiset: weavable on the empty map, invalid (N ≥ 1 marks needed) | as §3.5 |
| `Loom.Neat`, `Loom.Regular` | `(ℒ)`, `[Fintype V]` explicit | README 5.1, OAI26lib Loom.Neat, Loom.Regular | one label, test true: woven on 10 maps, not neat | five clauses, as README |
| `Loom.Receipt`, `Loom.ticket`, `Loom.money`, `Loom.socketCharge`, `Loom.IsGoodRow`, `Loom.soupOfCut` | `(ℒ)`; `socketCharge` keeps `{κ}` only | README 4.1, 5.3 | (a, b), (b, a), (c, c), (c, c): charge 0; (a, b), (a, b), (b, a), (c, c): +1 at (a, b); `ticket (-1)`: −1 at (1, p, β), +1 at (0, p, β); thresholds 0; cap N·B(10^1000 + 10^20) | as README; real bodies |
| `Loom.value_soupOfCut` | `(ℒ)`; `S`, `ν`, `hν`, `hℒ`, `φ`, `x` explicit | README 5.4(ii) | no label and M = 0: both values 0; loom with no valid multiset: the soup has none either (the "into" half needs no regularity); empty multiset fails the receipt (0, p, x(p)) by +1 | true as typed, generality (M, a, K) as README |
| `Loom.smallA_soupOfCut` | `(ℒ)`; `hΔ`, `S`, `ν`, `hν`, `hℒ` explicit | README 5.4(iii) | (L1): c ≤ N·B(peak − 15·10^899); (L2): 8·N·B(peak − 15·10^899 + 1) ≤ N·B(peak − 10^900), margin 2^((5·10^899 − 1)·T − 3) | true as typed |
| `phaseA_of_compressionProperty` | none; `φ`, `hSR`, `hMS` explicit | README 11.1, (I3_φ) of §4.3 of the base, OAI26lib PhaseA.final | p = 10^1300, z = peak + 10^10, t = 100 ≥ 100; err(N·B(z)·B(1) − N·B(z)) ≤ err(2) = 1/4 | same hypotheses and conclusion |

Headline theorems of the README: phase A (11.1, and 11.2 given (SR) alone), graded arithmetic (1.3), the mesoscopic separator (3.3), the soup of a cut (5.4(ii), (iii)). All are statable at the pins and stated, except 11.2, which is the term `phaseA_of_compressionProperty φ hSR (msClass_of_gaClass gaClass)` and is rightly left to the README, as the module docstring says. No padding found: no declaration restates a definition, mirrors a Check or computes a value. No fully qualified name of the file is declared in another roadmap (each sibling uses its own namespace); of the 105 declarations, 49 are restated definitions of NoPatchRuleByDiagonalization, and I compared them with that roadmap's file at 665c444 mechanically: 49 identical, 0 different.

### The adversarial pass: statements of the README

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 (M1)–(M8) | exponents of 2 at T > 10^5000 | M2: 1 + 2·10^900·T ≤ 10^902·T; M3: 2 + 10^902·T ≤ 10^905·T; M4: (45056·10^905 + 10^902)·T + 3 ≤ 10^950·T, ratio ≈ 2.22·10^40; M5: 10^24·2^170 ≈ 1.4966·10^75 ≤ 10^100, 10^24·2^250 ≈ 1.809·10^99, 10^24·2^255 ≈ 5.79·10^100; M6: B(10^20) + 3 ≤ B(10^24); M7, M8: via T² ≤ 2^T | hold; each is a goal of `budget` or `meso` in D/SeparatorMeso.lean (OAI26lib, that file's text, lines 53–79) | N03 |
| 0.2 (L1), (L2) | v at its bound; d = B(1) | 2N·B(peak + 10^20) ≤ N·B(peak + 5·10^899); 8C·B(1) = N·2^(3 + (peak − 15·10^899 + 1)T) ≤ N·B(peak − 10^900) iff 3 ≤ (5·10^899 − 1)T | hold | none |
| 0.3 (A1)–(A6) | A at B(z) | A1: ≤ 2·B(peak + 10^6); A2: 2L + 1 + N·B(peak + 10^6) ≤ N·B(peak + 10^10); A6: 81·B(4·10^1200) ≤ B(10^1300) | hold; A1, A2 are `arity_bound`, `calls` (OAI26lib line 46, line 54) | none |
| 0.4, 0.5 | leading monomials | C6 ≤ 4·Q₉²·R₁₀ = 2^(2 + 1.2·10^10·T) ≤ B(10^12); C10 ≤ 2^(2 + (10^9 + 10^12)T) ≤ B(10^20); S5: 3·2^(2L) ≤ 2^(2L+2); D5 ≤ 64·B(10^100) | hold | none |
| Layer 0 count | recount | 8 + 2 + 7 + 18 + 11 = 46; written 8 + 2 + 2 + 2 = 14 | as stated | none |
| 1.1 growth | f at 4096, j = 0, n = m | 2F + 1, 3F + 1 ≤ 4096F ≤ F² ≤ f(max + 1); k·l′ ≤ F³; F(F + 1) ≤ F³ | hold for cubic budgets | none |
| 1.1 Checks | evaluate | 4096·2 = 8192 > 8; 2^384 > 2^36 | as stated | none |
| 1.2 rules | each rule's cost against NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 2.3 | ∧: 2F + 1; ∀: f(0)(F + 1); g = g′: F(2F + 2) ≤ F³; family: length #I·len c ≤ f(0)·F, cost #I(k + 1) | hold at cubic budgets | none |
| 1.3 | costs against §3.3 there with n = f + 1, 2f, f | (f + 3)(2f + 2); (2f + 2)(f + 3(2f + 2)); (f + 3)(2f + 3), +1; (f + 2)(2f + 2); 3(⌈log₂ k⌉ + 3) ≤ 4096·f(0) | equal to the cited formulas; each < (32f)² < f³ | none |
| 2.1 | len c = 3; cost k | 23; (k + 4), 4(k + 5), 5k + 21 ≤ 5k + 24; length 5·len c + 8 ≤ 5k + 24 | hold | none |
| 2.2 (ii), (iii), (v), (viii), (ix) | ledger rebuilt by max and + 1 | (ii) 15, 16, 17; 17; 18; 22 → 23; (iii) 18, 21, 25, 26, 28; (v) 13, 14; (viii) 13, 14, 15, 16, 13, 18; (ix) 19, 15, 18, ≤ 20, 21, 24 | stated grades reached | none |
| 2.2 (i) | f(0) = 4096 | 4, 1024, 3074 ≤ 4096; sum rows 3, headers ≤ 5, round labels 6, labels 8 | holds | none |
| 3.1–3.3 | budget B(10^24·32^n) | f°(n)^32 = f°(n + 1); f°(8) ≤ f°(34) ≤ k°; conditions = M2–M8 | hold; equal to NoPatchRuleByDiagonalizationPartIII §7.3 | none |
| 3.3 Check | evaluate | 4096·log₂ 1025 ≈ 40965.77, so ≈ 2^(4.1·10^909·T) | as stated | none |
| 4.1 | empty multiset; self-reverse sockets; all multisets of ≤ 2 records over 3 keys | 1 + 6,561 + 21,526,641 = 21,533,203 multisets; balanced 1 + 495 + 576,639 = 577,135; pairs of two unbalanced records 453,879; inequalities ⇔ balanced in all | true; counts as stated | none |
| 4.2 | k = 0, k = 1 | 8 slots ≤ 8k for k ≥ 1; at k = 0 no slot | holds; Check true | none |
| 4.3 | every port map on ≤ 3 vertices (10, 764, 140,152), 2 labels, 3 keys | cases 60 + 26,592 + 29,988,816 = 30,015,468; equality 22,473,516 (17,978,760 with a crossing dart); strict 7,541,952; violations 0; without the factor 2: 20,997,816 failures; edge: 4 ≤ 4; strict witness: 0 < 4 | true; counts as stated | none |
| 5.1 Check | one label, test true | 10 involutions of 4 darts | as stated | N01 |
| 5.2 | V empty; disconnected pair; all connected maps on ≤ 3 vertices, κ into 3 values | connected 10, 664, 119,232; 0 violations of cross/2 + 1; equality in 30 + 3,528 + 910,656 = 914,214 | true; sharp | none |
| 5.4 (i) | receipts at (1, p, β) and (0, p, β) | #marked(p, β) − [x(p) = β] ≤ 0 and its negative ≤ 0; two marks: +1, +1, +2; empty: +1 at (0, p, x(p)) | true; Check true | none |
| 5.4 (ii) | into, onto, injective; repeated rows | bases of a valid multiset are ⟦f⟧ with f injective, so rows are distinct and (M3) applies | sound | none |
| 5.4 (iii), (iv) | c at its bound | a°·c ≤ N·B(peak + 5·10^899); keys ≤ c + 1; money ≤ 2N; sockets ≤ 2c | sound | none |
| 6.1 | D + 1 = 2^(2L) + 1 | ℓ_h = L + 1 + 2L + 1 = 3L + 2 | true (the filed "≤ 3L + 2" made exact) | none |
| 6.3, 6.5 Checks | g = 1, l = 0, i = 2 | charge c(δ) − 2; gate c(δ) − 2 ≤ 0; N bonuses would give 2N; pin 3, cost 1: exponent −2, ω = 1/4 dyadic, 0 modulo m | as stated | none |
| 6.5 (ii) | two deals with equal records | headers give the pin; t_p is a configuration at one bit vector (NoPatchRuleByDiagonalizationPartVII §1.3) | sound | none |
| 7.1 | stub at a slot dart; stub at another dart | bridge to itself needs p = ν(p, j₁): impossible; internal link to itself: socket its own reverse | sound | C01 |
| 7.2 Check | n = 2, c_p(j, k) = [k = 0] | same-order constraint holds, wiring asks 1 = 0 | as stated | none |
| 8.1 | NoPatchRuleByDiagonalizationPartIV §6.4 with b = A, k = B(10^1200), w = B(50) | size (A + B(10^1200) + 6)⁴, width B(50) + 10 | equal to the cited statement | none |
| 8.3 | error budget | ≤ 2^(N·B(z)) calls, each err(N·B(z)·B(1)); N·B(z) + 2 ≤ N·B(z)·B(1) | err(2) = 1/4; OAI26lib line 98 | none |
| 9.1, 9.3 bounds | t = 100 | 2^(B(200)) records; D + 2^(B(1)) ≤ 2^(2L+1); 2D + 2^(B(1)) ≤ 3·2^(2L) | hold; OAI26lib Bus.Small has the five fields | none |
| 10.1 | len c ≤ k_L | 2^(len c) ≤ 2^(B(10^20)) = M° | holds | C01 |
| 11.1, 11.2 | composition | (SR) through 7.3, (MS) through 10.1; OAI26lib lines 130–139, and no_patch supplies the three terms named in 11.2 | sound | none |

### Supplier citations

Heads read: NoPatchRuleByDiagonalization 665c444; its parts II 43e69c7, III 8427a1f, IV ebd31d1, V a594509, VII a61e54b, VIII 843b75d; PlanarPricesInPositiveCharacteristic 031ad26; ArithmeticTensorPricesPartII 571f6d5.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, 10^5000 ≤ f < T |
| 0.1 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b), order at a scale |
| 0.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 0.2 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 0.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 0.3 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 0.4 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 0.4 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 1.1 | NoPatchRuleByDiagonalization §§1.4, 4.1 | yes | yes | recognised, accessible, query; budgets |
| 1.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | amounts, (f) |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 2.3 | yes | yes | costs k + l + 1, k + 1, #I(k + 1), k + l + m + 1, len c(k + l + 2) |
| 1.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §§3.3, 3.4 | yes | yes | (n + 2)(k + l + 2), (n + 2)(k + l + 3(n + 2)), (n + 3)(k + l + 3); 3(⌈log₂ m⌉ + 3) |
| 1.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (GA), Part IX named for its route |
| 1.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (f) |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §§2.1, 2.2, 2.3 | yes | yes | short presentation at len c + 1; product, family |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §§1.2, 2.2, 7.1, 7.2, 7.3 | yes | yes | rows for (M, 4M, 4M + 1); header [M] × [M + 1] × [4M + 1] × [M]^1024; 3074 |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §§1.2, 2.1, 2.2, 5.1, 6.1, 6.2, 7.1, 7.2, 7.3 | yes | yes | each test as graded |
| 3.1 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | key κ_t |
| 3.2 | NoPatchRuleByDiagonalization §§1.3, 4.1 | yes | yes | the Check of §4.1 is this budget |
| 3.3 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)(4Q + 1) ≤ K, t = 4096b |
| 3.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (MS) |
| 3.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (g): names in binary, ports in two bits |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §§2.3, 4.2 | yes | yes | single entry for k ≥ 1, sums at k + k′ |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | no slot at cost 0 |
| 4.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation |
| 4.3 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | for finite coordinate sets; `Finsupp.support_add` covers any set |
| 4.3 | NoPatchRuleByDiagonalizationPartVIII §0.1 | yes | yes | Checks only |
| 5.1 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms; "regularity … planned for Part IX" |
| 5.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | sparse up to k |
| 5.2 | NoPatchRuleByDiagonalization Layer 2 | yes | yes | opening: connectedness |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | crossing number |
| 5.3 | NoPatchRuleByDiagonalization §§2.3, 3.3, 3.5, 4.1 | yes | yes | |
| 5.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups |
| 5.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (e) |
| 5.4 | NoPatchRuleByDiagonalization §§2.3, 3.3, 3.5 | yes | yes | (a)(i) of §3.3; §3.1 is used and not listed (C01) |
| 5.4 | NoPatchRuleByDiagonalizationPartVIII §0.1 | yes | yes | realises ⇔ environments |
| 5.4 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M3); the section now has (M1)–(M6) |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | type A |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | loads |
| 6.1 | NoPatchRuleByDiagonalization §§1.3, 1.4, 3.1 | yes | yes | |
| 6.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | |
| 6.2 | NoPatchRuleByDiagonalization §§3.3, 3.4 | yes | yes | kits on b ≥ 1 terminals; A ≥ 1 |
| 6.3 | NoPatchRuleByDiagonalization §3.5 | yes | yes | |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | |
| 6.5 | NoPatchRuleByDiagonalization §§3.4, 3.5 | yes | yes | |
| 6.5 | NoPatchRuleByDiagonalizationPartVII §§0.1, 1.3 | yes | yes | one x for a nonzero balanced multiset with ≤ 1 root |
| 7.1 | NoPatchRuleByDiagonalization §§3.3, 3.4 | yes | yes | induced maps are in Layer 2, not listed (C01) |
| 7.1 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | (a) constancy |
| 7.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | |
| 7.1 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M2) |
| 7.2 | NoPatchRuleByDiagonalization §§3.3, 3.4, 4.1 | yes | yes | (SR) |
| 7.2 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | (b) for n ≥ 1; (c) limited by 2^L·L; terminal a + i·n + j |
| 7.2 | NoPatchRuleByDiagonalizationPartVII §§0.1, 1.1 | yes | yes | panels, distinct sockets, injective f |
| 7.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | |
| 8.1 | NoPatchRuleByDiagonalizationPartIV §6.4 | yes | yes | (b + k + 6)⁴, w + 10, |γ| ≤ 1 |
| 8.1 | NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | B(peak + 10^9); "a cost clause that names no width holds at every width" (its Conventions) |
| 8.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast hosts |
| 8.1 | NoPatchRuleByDiagonalization §§1.4, 3.4 | yes | yes | |
| 8.2 | NoPatchRuleByDiagonalization §3.1 | yes | yes | pin counts, F_φ |
| 8.3 | NoPatchRuleByDiagonalization §§1.2, 3.4 | yes | yes | (b)(ii): ≤ 2^k terms, k + l ≤ n |
| 9.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | |
| 9.2 | NoPatchRuleByDiagonalization §§1.4, 3.5 | yes | yes | |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 3.3, 3.4 | yes | yes | §1.8(b): one gate when len c ≤ r |
| 9.3 | NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | headers at B(10^9) |
| 9.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | |
| 10.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | §3.1 is used and not listed (C01) |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §§1.5, 2.2, 2.3, 3.4, 3.5, 4.2 | yes | yes | §3.5: ν∘g easy iff g is, for m ≥ 2^(len c) |
| 10.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | |
| 11.1 | NoPatchRuleByDiagonalization §§3.4, 4.2, 4.3 | yes | yes | (I3_φ): "Given (SR) and (MS): CP_φ implies PA_φ. Part IX." |

11.2 cites this roadmap only. The contracts name two further places, PlanarPricesInPositiveCharacteristic §2.4 (d_m) and NoPatchRuleByDiagonalizationPartII §4.3 (the class (SR)): both found, both state what is said. No roadmap of the excluded list is cited. `additions.json` is `{"additions": []}`, the README holds no gap, and the pull request changes this folder only.

Ownership against open work: searched main, the open heads and the board's packages for socket charges, regular looms, the loom of a bus, the soup of a cut and graded arithmetic by object. NoPatchRuleByDiagonalization §3.5 and §4.1 name them and leave them to this part; no second owner.

### Tool outputs

Dependency check:

    depcheck: 103 roadmaps, 454 edges, 0 problem(s)

Sections check:

    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

read against the suppliers' heads named above.

Filed text: 11 sections compared; departures: none

The README states more than the filed text in six places (cubic budgets, any key set in 4.3, the bound cross(κ)/2 + 1, schemes for every (M, a, K), 5.4(iv), 11.2), each beside the filed statement and implying it; the filed budgets of §§3, 5, 8–10 are moved to Layer 0; the filed slip "PlanarPricesInPositiveCharacteristic §1(b)(d_m)" follows the text to §2.4; statuses T1 and T2 are carried as "in full" and "an outline", and "proved in the collection's Lean development" as "Proved in OAI26lib at …" in every section.

## Not verifiable

- That the library's terms are closed: the 19 files were read as text at commit 25d68c0, not built.
- That `Suggested.lean` elaborates: no Lean was run in this pass, as the pass is read-only; the file is unchanged since the elaborated signatures on record.
- The cost clauses of 9.3 and 10.1 are outlines by their filed status; I checked their inequalities and the cost formulas they name, not a full derivation.

Source independence: 9 passages compared with 1 source (the module comments of nine files of OAI26lib against the Summary and the openings of Layers 1–7, 9 and 10), none shared beyond a run of four words (C02); largest share OAI26lib, 316 of 316 locators; contents compared with OAI26lib's file list: Layers 1–7, 9 and 10 each rest mainly on one or two files, Layer 0 gathers goals of five, D/PhaseA.lean is split over Layers 8, 9 and 11, and the order is forced by the needs lines (2.2 needs 1.2; 3.1 needs 2.2; 5.3 needs 4.1; 6.4 needs 5.1; 7.1 needs 6.4; 8.3 needs 7.3; 9.1 needs 8.3; 10.1 needs 9.2 and 5.4; 11.1 needs 10.1): independent, with the mapping reported to the human reviewers.

Research link: phase A, (GA) and (MS) are three of the terms that the formal proof of the failure of the patch rule assembles in the OpenAI Math Release library (OpenAI, 2026), which its statements on divisor classes of surfaces over finite fields and on Ш and rank over function fields use; rests on the README's Summary and on NoPatch.lean of OAI26lib, read here.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, unrefereed), which carries the four headline targets (D/PhaseA.lean, SeparatorNumeric.lean, SeparatorMeso.lean, PhaseALoom.lean, read). Field: mathematics (combinatorics of maps, circuit size). No source author matches the pull request's author.

## Source issues

- none

## For the human reviewers

- Licence: `packages/NoPatchRuleByDiagonalizationPartIX/sources.toml` records OAI26lib with `licence_class = "author-page"`, while its `version_note` and the README's References say Apache-2.0.
- Licence: `Loom`, `Loom.Weavable`, `Loom.Valid`, `Loom.Neat`, `Loom.Regular`, `Loom.Receipt`, `Loom.ticket`, `Loom.money`, `Loom.socketCharge` of `Suggested.lean` share names and statement shape with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PhaseALoom.lean and SocketCharge.lean.
- Arrangement: Layers 1–7, 9 and 10 correspond closely to single modules of the library (SeparatorGraded, SeparatorFast, SeparatorMeso, SocketCharge, PhaseALoom, PhaseABus, PhaseAWeave, PhaseALoomHost, PhaseASpeed); the order is forced by the needs lines.
- The only source is machine-written and unrefereed; the statements beyond it (cubic budgets, any key set, the bound cross/2 + 1, general schemes, 5.4(iv), 11.2) rest on the README's routes alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9c439ea24b7f2c0ccee1125494946ed8a3669bf0", "job": "RT-NoPatchRuleByDiagonalizationPartIX~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
