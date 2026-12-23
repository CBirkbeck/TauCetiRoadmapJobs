<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43558#issuecomment-7999458310 -->
Review (claude) of de5517a

Verdict: accepted

**Source independence:** 11 passages compared with 1 source (the module headers and comments of D/PhaseALoom, PhaseABus, PhaseAWeave, PhaseA, PhaseALoomHost, PhaseASpeed, SeparatorMeso, SeparatorGraded and MesoSpec against the Summary, the layer openings and the definitions of 5.3 and 6.4), none shared beyond five consecutive words of a definition; largest share OAI26lib, 37 of 37 locators; contents compared with OAI26lib: a folder of Lean modules with no table of contents; Layers 1–10 use ten of its modules in the order the dependency lines force, Layers 0 and 11 cut across them: independent.

**Research link:** The headline targets are the input "compression implies phase A" and the classes (GA) and (MS) of the diagonal argument against the patch rule in the OpenAI formal library (OpenAI, 2026), which the README's Summary places under statements on divisor classes of surfaces over finite fields and on Ш over function fields; README and OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries every headline target here. Field: mathematics (combinatorics of port maps and circuit costs). No cited author or owner matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: both findings of the first round are repaired, and the repairs introduce nothing false. The fifteen sampled sections agree with the formal library declaration by declaration, the budget inequalities and cost formulas they close were recomputed, and every cited supplier section exists at its open head and states what is used. There are two small corrections and one format note, none blocking.

## Earlier findings, one by one

- **F01 (unsigned citations of Part III and Part VII): repaired.** The Needs lines now read, for example, "NoPatchRuleByDiagonalizationPartIII §§1.2, 2.2, 7.1, 7.2 and 7.3" (2.1), "NoPatchRuleByDiagonalizationPartIII §7.3" (3.1, 3.3), "NoPatchRuleByDiagonalizationPartVII §§0.1 and 1.3" (6.5) and "NoPatchRuleByDiagonalizationPartVII §§0.1 and 1.1" (7.2), and the Dependencies paragraphs of Layers 2, 3, 5, 6 and 7 follow. The section check now lists both roadmaps among the suppliers it read and reports 0 findings (output below). I searched the README for a roadmap name followed by a bare id and found none. I opened the nine cited sections of Part III and the three of Part VII myself (rows below).
- **F02 (the false link 2D ≤ D + 2^(B(1)) in the route of 0.4): repaired.** The route now reads "each of D, 2D, D + 2^(B(1)) and 2D + 2^(B(1)) is at most 2D + 2^(B(1)) ≤ 3·2^(2L) ≤ 2^(2L+2), since D = 2^(2L) and 2^(B(1)) ≤ 2^(2L), as B(1) ≤ 2L". Recomputed: B(1) = 2^T ≤ 2^(10^6·T + 1) = 2L, so 2D + 2^(B(1)) ≤ 3·2^(2L) < 4·2^(2L). The same direction is used in the route and the Check of 9.3; no other passage has the old link.
- **C01 ("planned" suppliers): applied**, for Part VII and also for Part III, which is now an open roadmap; "planned" remains only for NoPatchRuleByDiagonalizationPartX, which exists nowhere yet.
- **C02 (the Check on the reversal in 7.2): applied.** It now reads "need not be wirings", with the contents c_p(j, k) = [k = 0]: they satisfy c_p(j, k) = c_(ν(p,j))(j, k), and a wiring would ask c_p(j, 0) = c_(ν(p,j))(j, n − 1), that is 1 = [n − 1 = 0] = 0 for n ≥ 2. True.
- **N01 (the definitions of pulse and socket charge): applied.** They open 4.1, and 5.3 cites "(4.1)".

## C01 — Section 1.2 takes as a hypothesis a notion that 1.3 defines, while 1.3 lists 1.2 among its needs

The last rule of 1.2 begins "Given (GA) at (w, f) (1.3)", but what it means for (GA) to hold at a cubic budget is defined in the opening of 1.3 ("Say that (GA) holds at a cubic budget (w, f) when …"), and the Needs line of 1.2 does not list 1.3. It cannot, as the text stands, because the Needs line of 1.3 lists 1.2. An implementer who takes the sections in order meets a hypothesis in 1.2 that has no definition yet. The route of 1.3 uses only 1.1 and NoPatchRuleByDiagonalizationPartIV §§3.3 and 3.4 (I checked each of its four steps against those), so nothing of 1.2 is needed there. The formal library has the same order as the fix would give: the class is declared in D/SeparatorGraded.lean before the rules that assume it. Either move the four-clause definition into 1.1, beside the four words it is written in, or drop 1.2 from the Needs line of 1.3 and say in 1.2 that the hypothesis is the four clauses stated in 1.3. No statement changes.

## C02 — The value 2 − 1 in the Check on receipts of 5.4 is the charge in one of three cases

The Check says that two marked labels for one processor fail at a receipt, "the charge there is 2 − 1 = 1 > 0". That is the case where both labels carry the bit x(p). With the labels (p, 0) and (p, 1) the failing receipt is (1, p, 1 − x(p)), with charge 1 − 0 = 1; with both labels (p, 1 − x(p)) the charge there is 2 − 0 = 2. The claim that the multiset fails is true in all three cases; say which case the value is for, or give the three.

## N01 — "Proved in OAI26lib at …" stands under sections that only define

The Conventions say that this phrase means the section's statement has a declaration with a closed term. Under 5.3, 6.2, 6.3, 6.4 and 9.2, which hold definitions only, the declarations named are definitions; "Defined in OAI26lib at …" would say that.

## Adversarial table

Values computed in this round, by hand on exponents or from the library's text; T > 10^5000, gap/2 = 5·10^899. Rows of the first round that carry computed values and whose text is unchanged (0.2, 0.5, 2.1, 2.2, 3.1, 4.1, 4.3, 5.1, 5.2, 8.3 and the Checks of 0.1, 1.1, 1.3) are relied on; the Checks among them that I recomputed are marked.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 (M1)–(M8) (sampled) | the eight goals of `budget` and `meso` | 4096 ≤ B(10^24); 2·mesoShrink ≤ Q; 4Q ≤ 2^depth; 1025^(4096·depth)·(4Q + 1) ≤ mesoSize; B(10^24·32^34) ≤ mesoBudget; 4·mesoNames + 1, 1024·Q ≤ 2^(B(10^24)); 4096·depth + 1 ≤ B(10^24). (M4): 11·4096 = 45056, ratio 10^950/4.5056001·10^909 = 2.2195·10^40. (M5): 10^24·2^170 = 1.4966·10^75 | as stated; hold | none |
| 0.3 (A1)–(A6) (sampled) | goals of `arity_bound`, `calls`, `bounded`, `near`, `host_slab` | 2 written, 1 + 1 + 3 closed silently = 7 with (A6) two. (A1) 3L + 2 + B(peak + 10^6) ≤ 2·B(peak + 10^6) ≤ B(peak + 10^10); (A2) exponent 2L + 1 + N·B(peak + 10^6) ≤ N·B(z); (A4) X + 2 ≤ 2X for X = N·B(z) ≥ 2; (A6) 3^4·B(4·10^1200) = 81·B(4·10^1200) ≤ B(10^1300) | hold; the count 46 = 8 + 2 + 7 + 18 + 11 | none |
| 0.4, repaired route | D = 2^(2L), B(1) = 2^T, 2L = 2^(10^6·T + 1) | 2D + 2^(B(1)) ≤ 3·2^(2L) ≤ 2^(2L+2); 2L + 2 ≤ B(10^9) | holds | none |
| 0.4 costs against the library | the 18 goals of D/PhaseALoomHost.lean counted | narrow 1, preamble 1, link 2, test 1, exp_bound 1, charge_bound 1, fast 11. (C2) (6L + 6) + L·(7L + 6) + 1 = 7L² + 12L + 7; (C3) Q + 4(R + 1) + 1; (C4) 1 + 2L + 1; (C5) (Q + 2)(0 + 3); (C6) product then difference, (Q + 2)((Q + 2)(R + 3(Q + 2)) + 3); (C9) (Q + 2)((Q + R + 1) + 1 + 2); (C10) (Q + 2)(1 + (Q + Z + 1) + 2); 4·Q²·R = 2^(2 + 1.2·10^10·T) ≤ B(10^12) | the stated forms, each from the cost rules of Part IV §§1.3, 1.4, 1.8, 2.2, 3.3 | none |
| 1.1 (sampled) | cubic f; f = 4096^(3^n); f = 2^(3^n) | 4096·f ≤ f² ≤ f³; 3F + 1 ≤ 4096·F; k·l′ ≤ f·f²; k(f + 1) ≤ f·f² as f + 1 ≤ f². 2^384 > 2^36; 8192 > 8 | holds for cubic budgets; Checks true | none |
| 1.2 (sampled) | every rule at a cubic budget | ¬: f + 1; ∧, ∨, →: 2f + 1; ∀, ∃, families: f(0)(f + 1); g = g′: f(2f + 2) ≤ f·f² as 2f + 2 ≤ f²; g = y₀: f(f + 2); selector: 3f + 1; each ≤ f(n + 1) by 1.1 | holds; the thirty library lemmas named exist with these grades | C01 |
| 1.3 (headline) | f = 4096; cost formulas of Part IV §3.3 at n = f + 1, 2f, f | 4099·8194 = 33,587,206; 8194·28678 = 234,987,532; (f + 3)(2f + 3) = 33,591,305; (f + 2)(2f + 2) = 33,579,012; all < 1024·f² < f³ | holds | none |
| 3.2 (sampled) | f°(n) = B(10^24·32^n) | f°(n)^32 = 2^(32·10^24·32^n·T) = f°(n + 1); f°(0) = B(10^24) ≥ 2^12 | holds, with equality | none |
| 3.3 (headline) | hypotheses of Part III §7.3 and of 3.1 | 2a° ≤ Q°, 4Q° ≤ 2^(b°), 1025^(4096·b°)(4Q° + 1) ≤ K°, t° = 4096·b° are (M2)–(M4); (M6), (M7), (M8), (M5) are those of 3.1; 4096·log₂1025·10^905 ≈ 4.0966·10^909 | holds | none |
| 4.2 and its Check | k = 0 and k = 1 | two single entries at k each, sum 2k, four ports 8k; at cost 0 there is no slot and only 0 is emitted (Part IV §4.1, Check), while χ = e_(a,b) − e_(b,a) ≠ 0 | k ≥ 1 needed; holds | none |
| 5.3 (sampled) | the soup of the library | rows = good environments of colours; coordinates receipts ⊔ Δ ⊔ sockets; ticket_y = y at (1, p, β), −y at (0, p, β); processor charge ticket_(−1); thresholds 0; cap N·B(peak + 10^20) | the definition, at general (M, a, K) | none |
| 5.4 (sampled, headline) | receipts; the bound of (iv); (iii) | at (1, p, β): count − [x(p) = β]; at (0, p, β): its negative; both ≤ 0 iff count = [x(p) = β]. (iv): (c + 1)(1 + #Δ) + 2N + 2c, the library's bound. (iii): margin 2^((5·10^899 − 1)·T − 3). Empty multiset: 0 + 1 > 0 | holds | C02 |
| 6.1, 6.4 (sampled) | header length; a deal | L + 1 + (2L + 1) = 3L + 2, ⌈log₂(2^(2L) + 1)⌉ = 2L + 1; offset = g·(−i) − l; accepted iff cost(δ) − g(δ)·i ≤ l(δ); bounded: Σ_p #t_p ≤ N·B(peak + 10^20), exponent in [−D, 0] | as the library defines them | none |
| 7.1, 7.2, 7.3 (sampled) | each step against `Snapshot`, `Run`, `correct` | a bridge leaves to ν(p, j₁) ≠ p and carries a socket that is its own reverse; one marked vertex per processor; π constant from n ≥ 1; uniqueness from distinct sockets at distinct darts; (SR) used once, for sparseness from limitation by N·L | holds; (SR) enters only in 7.2(iv) | none |
| 7.2 Check, repaired | c_p(j, k) = [k = 0], n ≥ 2; constant contents | unreversed: satisfied; wiring: 1 = 0 fails; constants satisfy both | "need not be" is right | none |
| 8.2 (sampled) | `sum_host` | F_φ(x) = Σ over calls of ω_φ(−i)·Π_p S(query at p), with ω_φ(−i) the library's weight at the shift −i | holds | none |
| 9.3 (sampled) | bounds | exponents ≤ D + 2^(B(1)) ≤ 2^(2L+1); charges ≤ 2^(B(1)) + 2D ≤ 3·2^(2L); 2L + 2 ≤ B(10^9); labels = header code followed by ⌈log₂ #records⌉ bits | holds | none |
| 10.1 (sampled) | the 11 goals of D/PhaseASpeed.lean counted | row_fast 1, tiny_fast 2, fastA 8; money (k + 1) + (k + 1), dense emission k, sockets 8·1: 3k_L + 10; 2^(len c) ≤ 2^(k_L) = M° | as stated; holds | none |
| 11.1, 11.2 (sampled, headline) | `final`; the default reading; `no_patch` | CP at (10^1300, peak + 10^10, 100), t = 100 ≥ 100, A ≥ 1 terminals; the default instance of the reading is the dyadic one; `no_patch` supplies the terms for (GA), (MS) and the phase together | holds; no single declaration has the form of 11.2, as the section says | none |

## Verified sound

- **Sampled sections against the source** (15 of 15 agree; OAI26lib at commit 25d68c0, each file read in full). 0.1, 3.2: D/SeparatorMeso.lean (`base`, `budget`, `fuel_low`, `meso`) with the constants of D/MesoSpec.lean. 0.3, 8.2, 11.1: D/PhaseA.lean (`arity_bound`, `calls`, `bounded`, `near`, `host_slab`, `sum_host`, `final`, `CompressionImpliesPhaseA.stepFlavor` and `assemblyStep`) with `CompressionImpliesPhaseA` of D/Final.lean. 1.1, 1.2: D/SeparatorGraded.lean, every declaration the two sections name, with the stated grades, for budgets. 5.3, 5.4: D/PhaseALoom.lean (`CutParams.soup`, `money_le_iff`, `soup_valid_iff`, `lift_neat`, `bijective_flatten`, `soup_val`, `sparsity_le`, `sparse_result`, `smallA`). 6.4: D/PhaseABus.lean (`Deal`, `records`, `cost`, `Accepted`, `exponent`, `Bounded`, `Correct`). 7.1–7.3: D/PhaseAWeave.lean (`Snapshot` to `extract`, `Run` to `neat`, `correct`). 9.3: D/PhaseALoomHost.lean. 10.1: D/PhaseASpeed.lean (`exists_soup` takes the class of (MS)). No locator was flagged by the author as unverified.
- **Supplier citations resolved at the open heads** (each section opened; it exists and states what is used). NoPatchRuleByDiagonalization §1.2(b)(ii) (sums of at most 2^k terms, k + l ≤ n), §1.3 (10^5000 ≤ f < T), §2.3 (a·c ≤ #V + K·k for k-sparse maps), §3.4 (the bounds of a compression used in 8.3 and 9.1; CP_φ for t ≥ 100 and slabs with at least one terminal), §3.5 (the clauses of validity that 5.1 calls the checks), §§4.1–4.3. NoPatchRuleByDiagonalizationPartII §§4.3, 5.1(a)–(c). NoPatchRuleByDiagonalizationPartIII §§1.2, 2.1, 2.2 (rows for (M, 4M, 4M + 1) at B = 4), 5.1, 6.1, 6.2, 7.1, 7.2, 7.3 (exactly the three hypotheses with t = 4096b, injective names in [M]). NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 2.3, 3.3, 3.4, 3.5, 4.1, 4.2, 4.6, 6.4 (size (b + k + 6)⁴, width w + 10), 8.1. NoPatchRuleByDiagonalizationPartV §0.1. NoPatchRuleByDiagonalizationPartVII §§0.1, 1.1, 1.3. NoPatchRuleByDiagonalizationPartVIII §0.1. PlanarPricesInPositiveCharacteristic §2.2 (amounts, (f), (g)), §2.4 (d_m). ArithmeticTensorPricesPartII §8.1 (smallness of type A).
- **Library declarations opened at the pin.** Mathlib `SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one` (`Mathlib/Combinatorics/SimpleGraph/Acyclic.lean`), `Finsupp.support_add` (`Mathlib/Algebra/Group/Finsupp.lean`), `Finsupp` (`Mathlib/Data/Finsupp/Defs.lean`), `Multiset.map_univ_coe` (`Mathlib/Data/Multiset/Fintype.lean`), `Nat.clog` (`Mathlib/Data/Nat/Log.lean`): all exist. The pinned Tau Ceti has no soups, looms or port maps.
- **Duplication.** Socket charges, regular looms, the soup of a cut, cubic budgets and the count of values of a connected partition are stated by no other roadmap I can read; the suppliers hand them to this part (NoPatchRuleByDiagonalization §§3.5, 4.1, 4.3; the consumers' lists of Parts III, IV and VIII).
- Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalizationPartV, NoPatchRuleByDiagonalizationPartIII; looms and the named classes and inputs: NoPatchRuleByDiagonalization (routes here); the tests and the separator at general constants: NoPatchRuleByDiagonalizationPartIII; cost rules and the order of monomials: NoPatchRuleByDiagonalizationPartIV; presentations of headers and arguments: NoPatchRuleByDiagonalizationPartV; environment sockets: NoPatchRuleByDiagonalizationPartVIII; nothing has two owners.
- **Dependency check:**

      candidate: NoPatchRuleByDiagonalizationPartIX is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartV (the intake inserts it when its design is accepted)
      note: supplier NoPatchRuleByDiagonalizationPartIII of NoPatchRuleByDiagonalizationPartIX is not in the merge order; it must be inserted before NoPatchRuleByDiagonalizationPartIX
      depcheck: 96 roadmaps, 421 edges, 0 problem(s)

  No UPWARD or CYCLE line. The note is about the copy of the merge order this review was given, which does not list Part III; Part III is an open pull request that adds its folder, which a roadmap may consume.
- **Section check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartV (#8014 at a594509)
      sections: 0 finding(s) against fe8a8774204d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **The plan.** 12 layers, 37 targets, no gaps; the prerequisites of each target are the items of its Needs line; the consumers are those of the README.
- **Completeness.** Every target has its hypotheses, a locator by file and declaration, a Needs line and a route with its level of detail; every layer ends with Examples and Dependencies. The Checks I evaluated are true and each tests something (C02 is about the wording of one). The order of the layers is forced by the dependency lines up to the place of Layer 4 beside Layers 1–3. No machine path, pull-request number or date stands in the README. This lane does not elaborate, and a design has no Lean file.
- **Headline theorems** (from the Summary): phase A (11.1, 11.2), graded arithmetic (1.3), the mesoscopic separator (3.3), the soup of a cut (5.4); the Conventions plan a formal statement of each.
- Downstream use: (I3_φ) of NoPatchRuleByDiagonalization §4.3, 6 clauses: reading → its §1.1; (SR), (MS) → its §4.1; CP_φ → its §3.4; PA_φ → its §4.2; fast hosts and soups of type A → ArithmeticTensorPricesPartII §8.1; the implication → 11.1.
- Downstream use: (MS) of NoPatchRuleByDiagonalization §4.1, 6 clauses: scale → its §1.3; separator scheme and cuts → PlanarPricesInPositiveCharacteristic §2.2(e), NoPatchRuleByDiagonalization §2.3; the scheme → NoPatchRuleByDiagonalizationPartIII §7.3; the fast presentation → 2.1, 3.1; the easy key → 3.1; the derivable test → 2.2(xi), 3.1; the constants → 0.1, 3.2.
- Downstream use: (GA) of NoPatchRuleByDiagonalization §4.1, 3 clauses: budgets and the four words → 1.1; the four clauses → 1.3; the costs → NoPatchRuleByDiagonalizationPartIV §§3.3, 3.4.
- Filed text: 11 sections compared; departures: none. The statements made more general here (cubic budgets, any set of keys, every separator scheme, cross(κ)/2 + 1, the form of 11.2) keep the filed form beside them in the same section; the statuses are carried (in full, and an outline for the cost clauses of 9.3 and 10.1 only); the 46 budget inequalities are those of the filed text, sections 3, 5, 8, 9 and 10 (board issue 40917), counted 8 + 2 + 7 + 18 + 11 with 14 written in the library. The repairs touched no filed statement: the route of 0.4 returns to the argument of the filed section 9.

## Not verifiable

- The counts of the random-sample Checks of 4.1 and 4.3: the sample is not given. The statements they test are proved by their routes.
- Ownership against board packages other than this one: the list of packages under review is empty, so main, the open pull requests and the merge order were searched.
- Automatic checks set aside as false positives: none.

Source independence: 11 passages compared with 1 source (the module headers and comments of D/PhaseALoom, PhaseABus, PhaseAWeave, PhaseA, PhaseALoomHost, PhaseASpeed, SeparatorMeso, SeparatorGraded and MesoSpec against the Summary, the layer openings and the definitions of 5.3 and 6.4), none shared beyond five consecutive words of a definition; largest share OAI26lib, 37 of 37 locators; contents compared with OAI26lib: a folder of Lean modules with no table of contents; Layers 1–10 use ten of its modules in the order the dependency lines force, Layers 0 and 11 cut across them: independent.

Research link: The headline targets are the input "compression implies phase A" and the classes (GA) and (MS) of the diagonal argument against the patch rule in the OpenAI formal library (OpenAI, 2026), which the README's Summary places under statements on divisor classes of surfaces over finite fields and on Ш over function fields; README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries every headline target here. Field: mathematics (combinatorics of port maps and circuit costs). No cited author or owner matches the pull request's author.

## Source issues

- none

## For the human reviewers

- NoPatchRuleByDiagonalizationPartIII, a supplier of Layers 2 and 3, is an open pull request that adds its folder; the copy of the merge order given to this review does not list it. This roadmap must be placed after it.
- Licence: `packages/NoPatchRuleByDiagonalizationPartIX/sources.toml` records OAI26lib with licence class "author-page" for a raw file of github.com/openai/math; the filed text says the repository is Apache-2.0. I did not open its LICENSE file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "de5517a6fd25d1070bac19af8d2285c0d87f34b3", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartIX~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
