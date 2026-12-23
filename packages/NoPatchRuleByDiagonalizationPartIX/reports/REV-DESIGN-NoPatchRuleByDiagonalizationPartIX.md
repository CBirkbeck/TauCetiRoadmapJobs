<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43558#issuecomment-7989945162 -->
Review (claude) of 880e7a4

Verdict: needs_changes

**Source independence:** 11 passages compared with 1 source (the docstrings and comments of D/SeparatorMeso, MesoSpec, SocketCharge, PhaseALoom, SeparatorSpec, PhaseALoomHost, PhaseASpeed, PhaseAWeave, SeparatorGraded, SeparatorFast and PhaseA against the layer openings and definitions), none shared; largest share OAI26lib, 37 of 37 locators; contents compared with OAI26lib: it is a folder of Lean modules with no table of contents; Layers 1–10 correspond to ten of its modules, in the order the dependency lines force, Layer 0 and Layer 11 cut across them: independent.

**Research link:** The headline targets are the input "compression implies phase A" and the classes (GA), (MS) of the diagonal argument against the patch rule in the OpenAI formal library (OpenAI, 2026), which the README's Summary places under statements on divisor classes of surfaces over finite fields and on Ш over function fields; README and OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries every headline target here. Field: mathematics (combinatorics of port maps and circuit costs). No cited author or owner matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Needs lines and Dependencies paragraphs cite NoPatchRuleByDiagonalizationPartIII and NoPatchRuleByDiagonalizationPartVII without a section sign, so both supplier edges are lost to the tools that build the merge order

   The schedule is read from the Needs lines. Written as `NoPatchRuleByDiagonalizationPartVII 0.1` or `NoPatchRuleByDiagonalizationPartIII 7.3` (44 places: the Needs lines of 2.1, 2.2, 3.1, 3.3, 5.4, 6.5, 7.1 and 7.2, lines 262, 293, 333, 361, 517, 618, 655 and 670, and the Dependencies paragraphs of Layers 2, 3, 5, 6 and 7), the ids carry no sign and the tools record no edge to either roadmap. I ran the section check on the README as it stands: it lists the seven suppliers it read, and neither Part III nor Part VII is among them; the dependency check places the roadmap "after NoPatchRuleByDiagonalizationPartV" on the strength of the other edges alone. So the headline (MS) (3.3), which stands on Part III §7.3, and the bijection of 5.4(ii), the injectivity of 6.5(ii) and the weaving of Layer 7, which stand on Part VII §§0.1, 1.1 and 1.3, are scheduled as if they needed neither.

   For Part VII the edge is real and resolvable today. NoPatchRuleByDiagonalizationPartVII is an open roadmap pull request and stands in the merge order (before Part VIII). On a copy of the README with `§` restored before the twelve Part VII ids, the section check reads Part VII at its open head (a61e54b) and reports 0 findings, and the dependency check still reports 0 problems. I opened the three cited sections there: §0.1 states (M1)–(M6), §1.1 the realisations of a configuration with distinct sockets at distinct darts, §1.3 that a nonzero balanced multiset with at most one root is a configuration at exactly one input; each states what 5.4, 6.5, 7.1 and 7.2 use. The smallest change: write `NoPatchRuleByDiagonalizationPartVII §0.1`, `NoPatchRuleByDiagonalizationPartVII §§0.1 and 1.3`, `NoPatchRuleByDiagonalizationPartVII §§0.1 and 1.1` on those lines and in the Dependencies paragraphs.

   For Part III the edge is real and cannot be resolved yet. No roadmap of that name is on main, in an open roadmap pull request or in the merge order; with the sign restored the section check answers "no roadmap has that name" for each of the nine cited sections. The unsigned form does not remove that dependency, it only stops the tools from seeing it, and a roadmap whose Layers 2 and 3 are then scheduled, or merged, ahead of the tests and the certified separator they instantiate is exactly what the single direction of supply forbids. The smallest change is again the sign (`NoPatchRuleByDiagonalizationPartIII §§1.2, 2.2, 7.1, 7.2 and 7.3` in 2.1; `§§1.2, 2.1, 2.2, 5.1, 6.1, 6.2, 7.1, 7.2 and 7.3` in 2.2; `§7.3` in 3.1 and 3.3), so that the edge is recorded and the roadmap is held behind Part III until that roadmap exists; the plan's supplier entry for Part III should then drop the clause "cited in the family's bare form on Needs lines". The unresolved lines that the section check prints for Part III after that change state the true position and are for the board to order, not for the README to hide (see the last section). I could not open Part III's design, so whether its sections state what Layers 2 and 3 use is listed under "Not verifiable".

2. **F02** (P2) The route of 0.4 asserts 2D ≤ D + 2^(B(1)), which is false at every scale

   In the route of 0.4 (line 114) the side conditions are closed by the chain "D ≤ 2D ≤ D + 2^(B(1)) ≤ 2D + 2^(B(1)) ≤ 3·2^(2L)". The second link says D ≤ 2^(B(1)), that is 2L ≤ B(1). But L = B(10^6), so 2L = 2^(10^6·T + 1) > 2^T = B(1), and D = 2^(2L) > 2^(B(1)): the link fails, with D + 2^(B(1)) < 2D. The same route uses the true direction, "B(1) ≤ 2L", in its next clause, and the Check of 9.3 uses it too (D + 2^(B(1)) ≤ 2^(2L) + 2^(2L)), so the section contradicts itself. A route marked "in full" should not contain a false step, and an implementer who follows the chain literally is asked to prove it.

   No stated inequality is affected: (S2)–(S5) only need each left side to be at most 2D + 2^(B(1)). The smallest change: "(S2)–(S5): each of D, 2D, D + 2^(B(1)) and 2D + 2^(B(1)) is at most 2D + 2^(B(1)) ≤ 3·2^(2L) ≤ 2^(2L+2), since D = 2^(2L) and B(1) ≤ 2L; and 2L + 2 ≤ B(10^9)." Tested on the instance: D ≤ 3·2^(2L), 2D ≤ 3·2^(2L), D + 2^(B(1)) ≤ 2·2^(2L), 2D + 2^(B(1)) ≤ 3·2^(2L), all true.

**Summary.** The design needs changes, on two points that a fix round can settle quickly. The Needs lines write their citations of Part III and Part VII without the section sign, so both supplier edges are invisible to the scheduling tools (Part VII resolves as soon as the sign is written; Part III exists as a roadmap nowhere yet), and the route of 0.4 contains one false inequality. The mathematics is otherwise sound: all fifteen sampled sections agree with the formal library declaration by declaration, the 46 budget inequalities and the ledger of grades were recomputed, and every supplier section that can be opened states what is used. There are two small corrections and one format note, none blocking.

## C01 — NoPatchRuleByDiagonalizationPartVII is called "planned", but it is an open roadmap

The Conventions ("the planned NoPatchRuleByDiagonalizationPartVII §0.1", line 29), the Dependencies paragraphs of Layers 5, 6 and 7, the scope section (line 897) and its supplier contract ("A planned roadmap", line 950) describe Part VII as planned. It is an open roadmap pull request and stands in the merge order, so a reader is told that a supplier he can open does not exist yet. Say "NoPatchRuleByDiagonalizationPartVII" without "planned" in those places; "planned" stays correct for Part III and Part X.

## C02 — The Check on the reversal in 7.2 says that contents with c_p(j, k) = c_(ν(p,j))(j, k) "are not wirings" for n ≥ 2, which holds for some such contents only

In the first Check of 7.2 (line 676) the unreversed constraint is said to give contents "which for n ≥ 2 are not wirings". Contents constant in k satisfy both constraints and are wirings. What the Check means is that the unreversed constraint is a different one: for n = 2, the contents with c_p(j, 0) = 1 and c_p(j, 1) = 0 at every p satisfy c_p(j, k) = c_(ν(p,j))(j, k) and are not a wiring, since a wiring asks c_p(j, 0) = c_(ν(p,j))(j, 1). Write "which for n ≥ 2 need not be wirings", with that instance.

## N01 — Pulses and socket charges are defined in the opening of Layer 4, not in a numbered section

5.3 and 10.1 use the socket charge and cite 4.1 or "Layer 4" for it, while the definition stands in the paragraph before 4.1. Moving the two definitions into 4.1 would let the citations of 5.3, 5.4 and 10.1 name the place where the object is defined. A matter of taste.

## Questions for the author

- NoPatchRuleByDiagonalizationPartIII: the design report says its design was read at a board commit after two review rounds. I could not open that text. Do its §§1.2, 2.1, 2.2, 5.1, 6.1, 6.2, 7.1, 7.2 and 7.3 carry these ids at its present head, and does its §7.3 state the separator scheme under exactly 2a ≤ Q, 4Q ≤ 2^b and 1025^(4096b)·(4Q + 1) ≤ K with t = 4096b, for names in [M] and a finite alphabet?
- The computed Checks on random samples (4.1: 5,000 multisets, 3,820 balanced; 4.3: 3,000 maps, equality in 1,280) cannot be recomputed without the sample. Would the README give the exhaustive form of one of them (as 5.2 does), or drop the counts that depend on the sample?

## Adversarial table

Values computed by me, with exact integer arithmetic or by hand on exponents; T > 10^5000 throughout, gap/2 = 5·10^899.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 (M1)–(M3) | exponents of 2 | 12 ≤ 10^24·T; 1 + 2·10^900·T ≤ 10^902·T; 2 + 10^902·T ≤ 10^905·T | hold | none |
| 0.1 (M4) | 1025 < 2^11 | left ≤ 2^((45056·10^905 + 10^902)·T + 3); ratio of coefficients 10^950 / 4.5056001·10^909 = 2.2195·10^40 | holds | none |
| 0.1 (M5) | grades 34, 50, 51 | 10^24·2^170 = 1.4966·10^75; 10^24·2^250 = 1.809·10^99 ≤ 10^100; 10^24·2^255 = 5.79·10^100 > 10^100 | holds; Check true | none |
| 0.1 (M6)–(M8) | exponents | B(10^20) + 3 ≤ B(10^24); 10 + 10^902·T ≤ (10^902 + 10)·T ≤ T² ≤ 2^T; 4096·10^905·T + 1 ≤ T² | hold | none |
| 0.2 (L1) | v at its bound | B(10^950)·N·L = N·B(10^950 + 10^6); left ≤ N·2^(1 + (peak + 10^20)·T); right N·2^((peak + 5·10^899)·T); 2·gap − 15·10^899 = 5·10^899 | holds | none |
| 0.2 (L2) | c = 0 and c = C, d = B(1) | left ≤ 8C·B(1) = N·2^(3 + (peak − 15·10^899 + 1)·T); right N·2^((peak − 10^900)·T); needs 3 + T ≤ 5·10^899·T | holds | none |
| 0.4 route, side conditions | D = 2^(2L), B(1) = 2^T, 2L = 2^(10^6·T + 1) | 2D = 2^(2L+1); D + 2^(B(1)) < 2^(2L) + 2^(2L) = 2D | the link 2D ≤ D + 2^(B(1)) is false; (S2)–(S5) hold | R02 |
| 0.4 (C2), (C6), (C9), (C10) | cost formulas rebuilt from the rules | link: (6L + 6) + L·(7L + 6) + 1 = 7L² + 12L + 7; (Q₉ + 2)((Q₉ + 2)(R₁₀ + 3(Q₉ + 2)) + 3) ≤ 4·Q₉²·R₁₀ = 2^(2 + 1.2·10^10·T) ≤ B(10^12) | hold, equal to the stated forms | none |
| 0.5 (D1), (D5), (D8) | cost formulas rebuilt | rows: 5(k_L + k° + 1) + 24 + (k_L + k° + 1) + 1 = 6k_L + 6k° + 31; coordinates: 3(k_L + 3(k_L + 2k_L + 2k° + 11) + 5) + 5 = 30k_L + 18k° + 119; charges: (2k_L + 2) + k_L + 8 = 3k_L + 10; all ≤ 64·B(10^100) ≤ B(10^200) | hold | none |
| 0.5 count | goals closed in D/PhaseASpeed.lean | 11 budget goals, 2 written (B(1) ≤ w°, k_L ≤ B(10^200)) | as stated | none |
| 1.1 growth, cubic budgets | f = 4096^(3^n); f = 2^(3^n) | f(0)³ = 2^36 = f(1), f(0)^32 = 2^384 > 2^36; 4096·2 = 8192 > 8 | holds; both Checks true | none |
| 1.1 sums and products | F = f(max) | 3F + 1 ≤ 4096·F ≤ F² ≤ F³; k·l′ ≤ F·F²; k(F + 1) ≤ F·F² as F + 1 ≤ F² | hold | none |
| 1.3 (GA) at cubic budgets | f = 4096 | (f + 3)(2f + 2) = 33,587,206; (2f + 2)(7f + 6) = 234,987,532; (f + 3)(2f + 3) = 33,591,305; (f + 2)(2f + 2) = 33,579,012; 1024·f² = 17,179,869,184 < f³ = 68,719,476,736 | holds; cubic growth suffices | none |
| 2.1 environment presentation | len c = 3; cost | 3 + 4·5 = 23; (k + 3 + 1), then 4(k + 5), then k + 4k + 20 + 1 = 5k + 21 ≤ 5k + 24 | holds | none |
| 2.2 ledger (i)–(xi) | every step recomputed by max and + 1 against D/SeparatorFast.lean | (i) 2, 3, 5, 6, 8; (ii) 15, 16, 17, 17, 18, 18, 20, 21, 22 → 23; (iii) 17, 18, 21, 25, 26, 16, 16 → 28; (iv) 13 → 14; (v) 13 → 14; (vi) 13, 13, 15, 16, 17, 18 → 19; (vii) 14, 20, 21 → 24; (viii) 13, 14, 15, 16, 17 → 18; (ix) 19, 15, 18, 20, 21, 22, 23 → 24; (x) 12, 15, 14, 29, 24, 30 → 31; (xi) 10, 11, 32, 33 → 34 | all as stated; slack in (ii) only | none |
| 3.1 cheap separator | k = f(34) | labels at f(8) ≤ f(34); inputs recognised at max(1, 8) + 1 = 9; test at 34 | holds | none |
| 3.3 (MS) | the eight budgets | (M2)–(M4) are the scheme's three hypotheses, (M6), (M7), (M8), (M5) those of 3.1; 4096·log₂ 1025 = 40965.77 | holds | none |
| 4.1 balance iff | (a,b),(b,a),(c,c),(c,c); (a,b),(a,b),(b,a),(c,c); the empty multiset | charge 0 everywhere, balanced; charge 2 − 1 = 1 at (a,b), not balanced; both sides true | holds | none |
| 4.3, edge Check | two vertices, one edge | distinct keys: loads 2 + 2 = 4 = 2·2; one key: 0 = 0 | holds | none |
| 5.1 neat | one vertex, test always true | 10 involutions of 4 darts, all woven | not neat, as stated | none |
| 5.2 values of a partition | every connected port map on 1, 2, 3 vertices, every κ into 3 values | 10, 664, 119,232 connected maps of 10, 764, 140,152; 30 + 5,976 + 3,219,264 cases, 0 violations of cross/2 + 1; equality in 30 + 3,528 + 910,656 = 914,214 | holds; the README's counts reproduced | none |
| 5.2 non-example | two vertices, all stubs, κ = (0, 1) | 2 values, cross = 0, bound 1 | connectedness needed | none |
| 5.4(i) receipts | two marks at p; the empty multiset | charge 2 − 1 = 1 at (1, p, x(p)); charge 0 + 1 = 1 at (0, p, x(p)) | invalid, as stated | none |
| 5.4(iii), (iv) | c at its bound | a°·c ≤ #V + K°·N·L gives c ≤ N·B(peak − 15·10^899) by (L1); sparsity ≤ (c + 1)(1 + #Δ) + 2N + 2c ≤ N·B(peak − gap) by (L2) | holds | none |
| 6.5(i) sign of the offset | g = 1, l = 0, i = 2 | gate: c − 2 ≤ 0; total charge c − 2; wrong sign c + 2 | forced | none |
| 7.2 reversal Check | n = 2, contents (1, 0) at every p | satisfies the unreversed constraint, fails c_p(j, 0) = c_(ν(p,j))(j, 1); constant contents satisfy both | "are not wirings" is too strong | C02 |
| 8.2 regrouping | definitions | F_φ(x) = Σ_i ω_φ(−i)·Σ_c Π_p F(p, x(p), i, c_p), with F = S∘q | holds | none |
| 8.3 error budget | counts | (D + 1)·2^(n·L·N) ≤ 2^(2L + 1 + N·B(peak + 10^6)) ≤ 2^(N·B(z)); N·B(z) + 2 ≤ N·B(z)·B(1); err(2) = 1/4 | holds | none |
| 9.1 small buses | t = 100 | 2^(B(t + 100)) = 2^(B(200)); #Δ ≤ B(1), slopes ≤ 1, limits ≤ D, charges ≤ 2^(B(1)): the clauses of a compression | holds | none |
| 11.1, 11.2 phase A | thresholds and classes | CP_φ at (10^1300, peak + 10^10, 100), t ≥ 100; (SR) only through 7.3, (MS) only through 10.1; 11.2 = 1.3, then 3.3, then 11.1 | holds | none |

## Verified sound

- **Sampled sections against the source** (15 of 15 agree; OAI26lib at commit 25d68c0, each file read in the worker's cache). 0.1: the eight goals of `budget` and `meso` in D/SeparatorMeso.lean are (M1)–(M8) as stated, the constants those of D/MesoSpec.lean. 0.2: the two implicit goals of `sparse_result` in D/PhaseALoom.lean have the forms (L1), (L2). 0.5: the eleven goals of D/PhaseASpeed.lean, two written. 1.1: `Budget`, `Recognize`, `Access`, `Query`, `Amount` and the lemmas `pow'` to `repeats` of D/SeparatorGraded.lean. 2.2: `recognize` to `test` of D/SeparatorFast.lean, grades 8, 23, 28, 14, 14, 19, 24, 18, 24, 31, 34 with the stated hypotheses. 3.1: `Separator.Fast.cheap`. 3.3: `meso`, `HasMeso.assemblyStep`, `MesoScheme`, `HasMeso`. 4.1: `socketCharge_le_iff` (no finiteness of the keys there, as the README says). 5.1: `Neat`, `Regular`, `Checks`, `Valid`. 5.2: `Map.card_range_le_cross_add_one`, in the form cross + 1. 5.3: `CutParams.soup` with thresholds 0 and the cap N·B(peak + 10^20). 5.4: `soup_valid_iff`, `sparsity_le`, `sparse_result`, `smallA`. 7.2: `Run`, `link_forward`, `link_back`, `unique`, `neat` of D/PhaseAWeave.lean, with `joinCables_preconn` and `joinCables_limited` of D/DiskCable.lean. 8.2: `Works`, `sum_host`. 9.1: `Bus.Small` and `PhaseA.small`.
- **Beyond the sample.** The eighteen goals of D/PhaseALoomHost.lean (two written) match 0.4 one by one; `PhaseA.final`, `CompressionImpliesPhaseA.stepFlavor` and `assemblyStep` match 11.1; the three terms named in 11.2 are the ones `no_patch` supplies in FunctionFieldBSD/SpectralPrices/NoPatch.lean; `SepScheme` of D/SeparatorSpec.lean has a finite alphabet, as the Conventions say.
- **Statements written here and not in the library** (cubic budgets in 1.1–1.3, 2.2, 3.1; any set of keys in 4.1 and 4.3; the count cross/2 + 1; every separator scheme in 5.3 and 5.4(iv); 11.2): each route was checked step by step; rows above.
- **Library declarations opened at the pin.** Mathlib `SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one` (`Mathlib/Combinatorics/SimpleGraph/Acyclic.lean`), `Finsupp.support_add` (`Mathlib/Algebra/Group/Finsupp.lean`), `Multiset.map_univ_coe` (`Mathlib/Data/Multiset/Fintype.lean`), `Nat.clog` (`Mathlib/Data/Nat/Log.lean`): all exist. Tau Ceti at the pin has no port maps, looms or soups.
- **Supplier citations resolved at the open heads** (every cited section exists and states what is used): NoPatchRuleByDiagonalization §§1.1–1.4, Layer 2, 2.3, 3.1, 3.3, 3.4, 3.5, 4.1, 4.2, 4.3 (the compression's bounds are those 9.1 and 8.3 use; §1.2(b)(ii) is the sum rule of 8.3; (I3_φ) is "given (SR) and (MS)"); NoPatchRuleByDiagonalizationPartII §§4.3, 5.1; NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.5, 1.8, 2.1–2.3, 3.3–3.5, 4.1, 4.2, 4.6, 6.4, 8.1 (the costs of 1.2, 1.3, 9.3 and 10.1 are those sections' formulas; the slab theorem gives size (b + k + 6)⁴ and width w + 10); NoPatchRuleByDiagonalizationPartV §0.1; NoPatchRuleByDiagonalizationPartVII §§0.1, 1.1, 1.3; NoPatchRuleByDiagonalizationPartVIII §0.1; PlanarPricesInPositiveCharacteristic §§2.2, 2.4; ArithmeticTensorPricesPartII §8.1.
- **Duplication.** No roadmap on main or open states socket charges, regular looms, the soup of a cut, cubic budgets or the count of values of a connected partition; NoPatchRuleByDiagonalizationPartIV leaves "the budgets of hosts and phases" to the later parts, so Layer 0 has one owner; NoPatchRuleByDiagonalization §3.5 leaves the regularity of looms and their passage to soups to this part, and its §§4.1 and 4.3 leave the routes of (GA), (MS) and (I3_φ) to it.
- Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalizationPartV, NoPatchRuleByDiagonalizationPartVII; looms and the named classes and inputs: NoPatchRuleByDiagonalization (cited here, routes owned here); environment sockets: NoPatchRuleByDiagonalizationPartVIII §0.1; budgets of the presentations of headers and arguments: NoPatchRuleByDiagonalizationPartV §0.1; the order of monomials: NoPatchRuleByDiagonalizationPartIV §8.1; multisets of values and configurations: NoPatchRuleByDiagonalizationPartVII; nothing has two owners.
- **Dependency check**, on the README as it stands:

      candidate: NoPatchRuleByDiagonalizationPartIX is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartV (the intake inserts it when its design is accepted)
      depcheck: 91 roadmaps, 380 edges, 0 problem(s)

- **Section check**, on the README as it stands (Part III and Part VII are absent from the list of roadmaps read: R01):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartV (#8014 at a594509)
      sections: 0 finding(s) against a8818295c53b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Completeness.** 37 targets in 12 layers; each has its hypotheses, a locator by file and declaration, a Needs line and a "Route detail" line; every layer ends with Examples and Dependencies. The 33 Checks were evaluated: all true except the wording of C02, and each tests something. The order of the layers is the one the dependency lines force, up to the placement of Layers 1–3 beside Layer 4: 3 needs 2 needs 1; 5 needs 4; 6 needs 5.1; 7 needs 6; 8.3 needs 6.5 and 7.3; 9 needs 8.3 and 2.1; 10.1 needs 5.4 and 9.2; 11 needs the rest. No machine path, pull-request number or date stands in the README. This lane does not elaborate, and a design has no Lean file.
- **Headline theorems** (from the Summary): phase A (11.1, 11.2), graded arithmetic (1.3), the mesoscopic separator (3.3), the soup of a cut (5.4). The Conventions plan a formal statement for each.
- Downstream use: (I3_φ) of NoPatchRuleByDiagonalization §4.3, 6 clauses: reading → NoPatchRuleByDiagonalization §1.1; (SR) and (MS) → its §4.1; CP_φ → its §3.4; PA_φ → its §4.2; the implication → 11.1 (through 8.1, 8.3, 9.1, 9.3, 6.5(iv), 7.3, 10.1).
- Downstream use: (MS) of NoPatchRuleByDiagonalization §4.1, 6 clauses: scale → its §1.3; separator scheme for (M°, a°, K°) → PlanarPricesInPositiveCharacteristic §2.2(e) with the cuts of NoPatchRuleByDiagonalization §2.3; the scheme itself → NoPatchRuleByDiagonalizationPartIII §7.3 (not opened, see below); the presentation of the labels, fast → 2.1, 3.1; the key, easy → 3.1; the test, derivable from the environment bits → 2.1, 2.2(xi), 3.1; the constants → 0.1, 3.2.
- Downstream use: (GA) of NoPatchRuleByDiagonalization §4.1, 3 clauses: budgets and the four words → 1.1; the four clauses → 1.3; the costs → NoPatchRuleByDiagonalizationPartIV §§3.3, 3.4.
- Filed text: 11 sections compared (with the preamble, the conventions, the "Why it matters" paragraph and the sources); departures: none. Every filed statement is carried with its status: the statements proved in the library carry "Proved in OAI26lib at …", the filed T1 and T2 are "in full" and "an outline", and the cost clauses of 9.3 and 10.1 alone are outlines, as filed. Statements made more general (cubic budgets, any keys, every separator scheme, cross/2 + 1, 11.2) keep the filed form beside them, named in the section. Two points noted and not counted as departures: the filed text, section 6(a) (board issue 40917), has ℓ_h ≤ 3L + 2 where 6.1 states the exact length 3L + 2 of the presentation it defines (L + 1 + (2L + 1) bits); and the filed citation "PlanarPricesInPositiveCharacteristic §1(b)(d_m)" in section 11 is carried as §2.4 (d_m), where that roadmap has the statement, a wrong section number that the design report lists. The filed citations of Part I, II, IV, V, VII and VIII follow those roadmaps to their present section ids, each of which I opened.

## Not verifiable

- NoPatchRuleByDiagonalizationPartIII §§1.2, 2.1, 2.2, 5.1, 6.1, 6.2, 7.1, 7.2, 7.3: no roadmap of that name is on main or in an open pull request, the list of packages under review names none, and the board checkout holds only its filed text and two earlier reviews. The definitions that 2.1–2.2 present and the theorem 3.3 instantiates were checked against the formal library (D/SeparatorFast.lean, D/SeparatorMeso.lean, D/SeparatorConstruction.lean), not against Part III's text.
- The counts of the random-sample Checks of 4.1 and 4.3 (the sample is not given); the statements they test are proved.
- Ownership against the board's packages other than this one: the list of packages under review is empty, so only main, the open pull requests and the merge order were searched.
- Automatic checks set aside as false positives: none. The one lead on citations (NoPatchRuleByDiagonalizationPartIII §1.2, found nowhere) is true and is part of R01.

Source independence: 11 passages compared with 1 source (the docstrings and comments of D/SeparatorMeso, MesoSpec, SocketCharge, PhaseALoom, SeparatorSpec, PhaseALoomHost, PhaseASpeed, PhaseAWeave, SeparatorGraded, SeparatorFast and PhaseA against the layer openings and definitions), none shared; largest share OAI26lib, 37 of 37 locators; contents compared with OAI26lib: it is a folder of Lean modules with no table of contents; Layers 1–10 correspond to ten of its modules, in the order the dependency lines force, Layer 0 and Layer 11 cut across them: independent.

Research link: The headline targets are the input "compression implies phase A" and the classes (GA), (MS) of the diagonal argument against the patch rule in the OpenAI formal library (OpenAI, 2026), which the README's Summary places under statements on divisor classes of surfaces over finite fields and on Ш over function fields; README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries every headline target here. Field: mathematics (combinatorics of port maps and circuit costs). No cited author or owner matches the pull request's author.

## Source issues

- none

## For the human reviewers

- NoPatchRuleByDiagonalizationPartIII, a supplier of Layers 2 and 3 (nine sections cited), is on the board only, with two reviews asking for changes; it is not in the merge order. This roadmap must be ordered after it once it exists (R01).
- Licence: OAI26lib is recorded in `packages/NoPatchRuleByDiagonalizationPartIX/sources.toml` with licence class "author-page" for a raw file of github.com/openai/math; the filed text says the repository is Apache-2.0. I did not open its LICENSE file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "880e7a4c26d9745fc572efc22c24819db807a20d", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartIX", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
