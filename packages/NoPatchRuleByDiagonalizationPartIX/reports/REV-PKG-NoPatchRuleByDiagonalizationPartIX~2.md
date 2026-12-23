<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44089#issuecomment-8008143754 -->
Review (claude) of 75c88c2

Verdict: accepted

**Source independence:** 22 passages compared with 1 source (the 15 sampled sections, the two repaired Checks, and the module headers of D/SeparatorGraded.lean, D/SeparatorMeso.lean, D/PhaseALoom.lean, D/PhaseABus.lean and D/PhaseALoomHost.lean), none shared: the source is Lean code with short headers and the README is prose in its own words; largest share OAI26lib, 37 of 37 sections; contents compared with the module list of OAI26lib: Layers 1–11 correspond closely to its modules, in an order the dependency lines force (2.2 needs 1.2 and 1.3; 3.1 needs 2.2; 5.3 needs 4.1; 6.4 needs 5.1; 7.1 needs 6.1–6.4; 8.3 needs 7.3; 9.1 needs 8.3; 10.1 needs 9.2; 11.1 needs 10.1), a Lean library having no linear contents; Layer 0 and the split of D/PhaseA.lean over Layers 8 and 11 are the roadmap's own.

**Research link:** the routes of (GA), (MS) and "compression implies phase A" are three of the terms of the failure of the patch rule (OAI26lib, FunctionFieldBSD/SpectralPrices/NoPatch.lean, `no_patch`, read here), which the README's Summary says serves the statements on divisor classes of surfaces over finite fields and on Ш and rank of the OpenAI Math Release preprints (2026); rests on the README and that file.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is carried by the OpenAI mathematics collection (openai/math, commit 25d68c0, unrefereed), which meets the tests of published mathematics, personal mathematics and importance and fit; the field is mathematics (combinatorics of maps and Boolean circuit complexity); no cited repository is the pull request author's.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the one finding of the earlier review (the sign in the Check "One bonus" of 6.3) and its three small corrections are repaired, the repaired passages recompute, and no repaired pattern recurs in a form that makes a sentence false. The fifteen sampled sections agree with the formal library at the declarations named, the Lean file elaborates with `sorry` as its only warning, and the filed text is carried without departure. There is one small correction (a one-term corollary kept in `Suggested.lean`) and no format note; nothing blocks.

## The earlier review, finding by finding

- **F01 (P2), the Check "One bonus" of 6.3 — repaired.** The Check now reads "6.5(i) would compare the cost with N·l(δ) + N·g(δ)·i instead of the limit l(δ) + g(δ)·i that the gate accepts (at g(δ) = 1, l(δ) = 0 and i = 2, the cost would be compared with 2N instead of 2)". NoPatchRuleByDiagonalization §3.4 accepts (j, c) when c(δ) + g(δ)·j ≤ l(δ); at j = −i this is c(δ) ≤ l(δ) + g(δ)·i. The library agrees (OAI26lib, D/PhaseABus.lean, `offset` = slope·shift − limit with shift i = −i, and `accepted_iff`).
- **C01, the two statements of Layer 11 in the Lean file — repaired.** `phaseA_of_compressionProperty_of_sparseMinorClass` is gone from `Suggested.lean`; the module docstring lists 11.2 among the targets stated in the README only, "which follows in one step from `gaClass`, `msClass_of_gaClass` and `phaseA_of_compressionProperty`"; README 11.2 keeps its id, statement, needs and route. The one-step claim was elaborated here (below).
- **C02, "Proved in" of 6.1 — repaired.** The line now adds "The library proves the bounds: the pin takes at most 2L + 1 digits and ℓ_h ≤ 3L + 2; the equality ℓ_h = 3L + 2 is the witness ⌈log₂(D + 1)⌉ = 2L + 1 of the Conventions". OAI26lib, D/HostCodec.lean has `pid_len` (an equality, L), `pin_len` (≤ 2L + 1) and `header_len` (≤ 3L + 2).
- **C03, the citation in the Check of 4.2 — repaired.** The parenthesis now reads "(NoPatchRuleByDiagonalization §1.4: an emission at cost 0 has no slot)". That section defines an emission at cost k by at most k slots and proves "the zero charge is emitted at cost 0, with no slots".

The repaired patterns in the rest of the package. *Sign of the offset:* the definition in 6.3 (u(i) = −g(δ)·i − l(δ)), 6.5(i) (total charge cost(δ) − g(δ)·i − l(δ)), the Check "The sign of the offset" of 6.5 and the bound |bonus| ≤ 2D of 9.3 all agree with acceptance at c ≤ l + g·i. *"Proved in" where the library has a weaker form:* every other such line read in the sample already says how the library's form differs (budgets in Layers 1–3, cross(κ) + 1 in 5.2, finite Y and Z in 4.3, the mesoscopic constants in 5.3 and 5.4). *A supplier section cited for what it does not state:* the citations of the four changed sections were opened (table below). *A Lean statement that follows from the others in one term:* one more instance, C01 below.

## C01 — In `Suggested.lean`, `gaClass` follows in one term from `gradedArithmeticAt_of_isCubicBudget`

The earlier round removed the Lean form of 11.2 because it closed in one term from the other theorems of the file. The same holds of `gaClass`: on a copy of the file,

    example : GAClass := fun w f hf => gradedArithmeticAt_of_isCubicBudget w f
      (fun n => ⟨(hf n).1, (Nat.pow_le_pow_right (by have := (hf n).1; omega) (by norm_num)).trans (hf n).2⟩)

elaborates with no error: a budget is a cubic budget, as the Conventions say. So the second theorem of 1.3 asks an implementer for nothing beyond the first. The two cases are not quite alike: here the corollary is the filed statement ("(GA) holds") and the class that NoPatchRuleByDiagonalization §4.1 names, and `GAClass` must stay as a definition because `msClass_of_gaClass` takes it as a hypothesis. Either course is sound: delete the declaration `gaClass` (README 1.3 keeps the statement; its "Lean: …" sentence, the Conventions' "Formal statements" and the module docstring would then list the class beside 11.2 as following in one step from the cubic theorem), or keep it and say in its docstring that it is the corollary of the theorem above for budgets. No statement changes either way.

## Questions for the author

- Still open from the earlier round: the Checks "Random multisets (computed)" of 4.1 (5,000 multisets, 3,820 balanced) and "Random maps (computed)" of 4.3 (3,000 maps, equality in 1,280) do not say how the samples were drawn, so their counts cannot be recomputed. Would one clause on the sampling be possible? The statements they test were checked on the two-term instances and against the library's proofs.

## Adversarial pass

Rows for the passages the repair changed, the sampled sections and the headline theorems. For sections that neither the repair nor the sample touches, the rows of the earlier review carry computed values (Layer 0, 2.2, 3.3, 4.3, 5.3, 6.5, 7.1, 8.2, 8.3) and are relied on; the suppliers' heads are the ones that review read.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 6.3 Check "One bonus" (repaired) | g = 1, l = 0, i = 2; g = −1, l = 0, i = 2; i = 0 | gate: c + 1·(−2) ≤ 0 ⇔ c ≤ 2 = l + g·i; with N bonuses the charge is c − 2N, so c ≤ 2N ≠ 2 as N ≥ 2. g = −1: gate c ≤ −2, N copies c ≤ −2N. i = 0, l = 0: both limits 0, no discrepancy, which is why the Check takes i = 2 | true | none |
| 6.3 the loom of a bus (sampled) | definition against D/PhaseABus.lean `Bus.loom`, `offset`, `bonus`, `Bridge`, `Linked` | charge = χ(ρ, δ) + bonus(−g·i − l); exponent = bonus(−i) + χ(ρ, τ); bridge joins slot k to slot n − 1 − k, equal bits, own socket self-reverse; bonus only at marked records at the origin | as the library | none |
| 6.1 added sentence (repaired) | L ≥ 1; L = 0 | D + 1 = 2^(2L) + 1, 2^(2L) < D + 1 ≤ 2^(2L+1), so ⌈log₂(D + 1)⌉ = 2L + 1 and ℓ_h = L + 1 + 2L + 1 = 3L + 2; at L = 0, D + 1 = 2 and the count is 1 = 2L + 1 | true | none |
| 4.2 Check (repaired citation) | k = 0, k = 1 | k = 0: no slot, empty sum 0 ≠ e_(a,b) − e_(b,a); k = 1: two single entries at cost 1 each, sum 2, four ports 8 = 8k | true | none |
| 11.2 (README only) and 11.1, `phaseA_of_compressionProperty` | one-term probe | `phaseA_of_compressionProperty φ hSR (msClass_of_gaClass gaClass)` elaborates as `CompressionProperty φ → PhaseA φ`; `rfl`, `trivial`, `simp`, `infer_instance`, `exact?` fail on 11.1 | 11.2 follows; 11.1 no padding | none |
| 1.1 growth of the fuels (sampled) | f(n) = 4096^(3^n); f(n) = 2^(3^n); sums at F = 4096 | 4096·f(0) = 2^24 ≤ 2^36 = f(1), f(0)^32 = 2^384 > 2^36; 4096·2 = 8192 > 8; 3F + 1 = 12,289 ≤ 4096·F; f(n) + 1 ≤ f(n)² gives k(f(n) + 1) ≤ f(n)³ | holds for cubic budgets; library names `pow'` … `repeats` all present, for budgets | none |
| 1.2 rules of grades (sampled) | each rule's cost at f = f(n′) = 4096 | ∧: 2f + 1 = 8193; ¬: f + 1; ∀ over #I ≤ f(0): f(0)(f + 1); selector 3f + 1 = 12,289; g = g′: f(2f + 2) = 33,562,624; all ≤ f³ = 68,719,476,736 ≤ f(n′ + 1). Costs as NoPatchRuleByDiagonalizationPartIV §§1.3(ii)–(iv), 1.4, 1.8(a) state them | holds; the 30 library rules named all exist | none |
| 1.3 `gradedArithmeticAt_of_isCubicBudget`, `gaClass` | f = 4096 with NoPatchRuleByDiagonalizationPartIV §3.3; one-tactic probes | 4099·8194 = 33,587,206; 8194·28,678 = 234,987,532; 4099·8195 = 33,591,305; 4098·8194 = 33,579,012; each factor ≤ 32f = 131,072, (32f)² = 1024f² < f³; probes fail on the cubic theorem; `gaClass` closes from it in one term | holds | C01 |
| 2.1 environment presentation (sampled) | len c = 3; cost k | 3 + 4·(3 + 2) = 23; port fast at 3, c × port at k + 4, four copies 4(k + 5), with c: k + 4k + 20 + 1 = 5k + 21 ≤ 5k + 24; 2 + 3·1024 = 3074 | as D/MesoSpec.lean `len_env`, `Fast.env`, `easy_env_iff` | none |
| 3.1 cheap separator (sampled) | hypotheses against `Separator.Fast.cheap` | 4M + 1 ≤ 2^(f(0)), 1024Q ≤ 2^(f(0)), t + 1 ≤ f(0), f(34) ≤ k; labels at grade 8, inputs at 9, test at 34; f(8) ≤ f(34) | the same four hypotheses and three conclusions | none |
| 3.2 mesoscopic budget (sampled) | n = 0, 1 | f°(0) = B(10^24) ≥ 2^12; f°(0)^32 = 2^(32·10^24·T) = B(32·10^24) = f°(1) | holds with equality | none |
| 3.3 `msClass_of_gaClass` | constants against D/SeparatorMeso.lean `meso` | Q = B(10^902), depth 10^905·T, the seven hypotheses of `meso` are (M2)–(M8); 4096·log₂ 1025 ≈ 40,965.77, so the constant is about 2^(4.1·10^909·T) against B(10^950) | holds; probes fail | none |
| 4.1 balance (sampled) | (a,b),(b,a),(c,c),(c,c); (a,b),(a,b),(b,a),(c,c) | charges 1 − 1 = 0 at (a,b) and (b,a), balanced; 2 − 1 = 1 > 0 at (a,b), not balanced | iff holds both ways; `socketCharge_le_iff` has no finiteness on the keys | none |
| 5.1 neat, regular (sampled) | one vertex, test always true | involutions of 4 darts: 1 + 6 + 3 = 10 maps, all woven: not neat | Check true; `Neat`, `Regular`, `Checks` as the library | none |
| 5.2 values of a connected partition (sampled) | V empty; two stub vertices; one edge | 0 values ≤ 0/2 + 1; disconnected pair: 2 values > 0/2 + 1; edge with two keys: cross = 2, 2 values = 2/2 + 1 | sharp bound holds; library has cross + 1 | none |
| 5.4 `Loom.value_soupOfCut`, `Loom.smallA_soupOfCut` (sampled) | M = 0; the receipts; (L1), (L2) | M = 0: no label, the empty multiset fails at (0, p, x(p)) with charge +1 in the soup and at the marks in the loom: 0 = 0. Receipts 2 − 1, 1 − 0, 2 − 0 > 0. (L1): 2N·B(peak + 10^20) ≤ N·B(peak + 5·10^899); (L2): 8N·B(peak − 15·10^899 + 1) ≤ N·B(peak − 10^900), margin 2^((5·10^899 − 1)T − 3) | hold; probes fail | none |
| 7.2 runs (sampled) | n = 2, contents [k = 0] | c_p(j, 0) = 1 against c_ν(j, 1) = 0: not a wiring, while c_p(j, k) = c_ν(j, k) holds | Check true; `Run.neat` uses (SR) on a map limited by N·L | none |
| 7.3 every bus is correct (sampled) | statement against `Bus.correct` | (neat) from a run of every deal, (extract) from 7.1; the class is `SparseGenus`: limited by k implies k-sparse | as the library | none |
| 9.3 the loom of a small bus (sampled) | the link and the costs, from the library's steps | link: inner 1 + (3L + 2)·2 + 1 = 6L + 6; outer 1 + (3L + 4L + 2 + 1) + 1 = 7L + 5, ∃ over L: L(7L + 6); total 7L² + 12L + 7. (C5) 3(Q₉ + 2); (C6) (Q₉ + 2)((Q₉ + 2)(R₁₀ + 3(Q₉ + 2)) + 3) from the product and difference rules; 18 goals counted in the file: 2 + 6 + 10 | reconstructions agree with the rules cited | none |
| 10.1 the soup of a fast regular loom (sampled) | costs from the library's steps | rows: 5(k_L + k° + 1) + 24 + (k_L + k° + 1) + 1 = 6k_L + 6k° + 31; charges (2k_L + 2) + k_L + 8 = 3k_L + 10; 11 goals counted: 2 + 8 + 1; 2^(len c) ≤ 2^(k_L) = M° | agree | none |

Context of the Lean statements: the six theorems carry every hypothesis as an explicit binder; their elaborated types were printed with `#check @name` on a copy of the file and agree with the README (1.3 for every width and every cubic budget; 3.3 `GAClass → MSClass`; 5.4(ii) for every (M, a, K), injective ν, regular loom, every reading and input; 5.4(iii) with #Δ ≤ B(1) at the mesoscopic constants; 11.1 `SparseMinorClass → MSClass → CompressionProperty φ → PhaseA φ`). Nothing changed since the earlier round except the deleted declaration.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | at most k slots; the zero charge at cost 0 with no slots |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §§2.3 and 4.2 | yes | yes | easiness into a product componentwise; a single entry at cost k for k ≥ 1; sums at k + k′ and #I·k |
| 6.1 | NoPatchRuleByDiagonalization §§1.3, 1.4 and 3.1 | yes | yes | scales and processors; binary digits by `Nat.clog`; wirings and pin counts |
| 6.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | products and numerals by juxtaposition, with lengths |
| 6.3 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms: finitely many labels, weights in {−1, 0, 1}, charges in ℤ^Δ; the gate of the Check is its §3.4 |
| 11.2 | none (1.3, 3.3, 11.1 of this roadmap) | — | — | |

Every other citation is as the earlier review's table resolved it; the nine supplier roadmaps stand at the same heads, and the sampled routes were reread against NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 3.3, 3.4 and 4.2 and NoPatchRuleByDiagonalization §§1.4, 3.4, 3.5, 4.1–4.3.

## Checks run

Dependency check: `depcheck: 98 roadmaps, 425 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.

Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED block); the citations of the nine roadmaps not on main were read against the heads of the open pull requests that add them.

Elaboration of `packages/NoPatchRuleByDiagonalizationPartIX/Suggested.lean` from the content repository: six warnings "declaration uses `sorry`" (the six theorems), nothing else. No `set_option`, no sorry'd definition, no `lemma`, no `#eval`; every import is a Mathlib module that exists at the pin.

## Duplication and ownership

By object, on main and at the open heads: no other roadmap's Lean file declares socket charges, the soup of a cut, cubic budgets, graded arithmetic at a budget or the classes (GA) and (MS) under these names (searched; no match), and the pinned Mathlib and Tau Ceti have none of them. NoPatchRuleByDiagonalization §§3.5, 4.1 and 4.3 name (GA), (MS), (I3_φ) and the regularity of looms and assign their routes to this part; NoPatchRuleByDiagonalizationPartIII, PartV, PartVII and PartVIII name this part as a consumer of exactly the sections it cites. The package adds nothing to a supplier (`additions.json` is empty, and the plan declares no supplier statement). The end goals of the Summary name roadmaps that exist (DivisorClassesOnSurfacesOverFiniteFields, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing in the merge order or as open pull requests; TateShafarevichFiniteness and NoPatchRuleByDiagonalizationPartX as packages on the board).

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalizationPartV, NoPatchRuleByDiagonalizationPartIII; shared: the classes (GA) and (MS) and the input (I3_φ), owned as named statements by NoPatchRuleByDiagonalization with their routes owned here, as both texts say; nothing else shared.

## Headline theorems

From the Summary: phase A (11.1, the input (I3_φ), with its form given (SR) alone, 11.2); graded arithmetic at every cubic budget and the class (GA) (1.3); the mesoscopic separator (3.3); the soup of a cut, value and smallness (5.4(ii), (iii)). Each is stated in `Suggested.lean`: phase A in the form 11.1, from which the form given (SR) alone follows in one term with the two theorems on the classes, as the module docstring says. None is declared not statable. Padding: the one-tactic probe (`rfl`, `trivial`, `simp`, `infer_instance`, `exact?`) fails on all six theorems; C01 is the only remark. Every backticked name the README gives as its own is declared in the Lean file.

## Copyright, licences and scope

Source independence: 22 passages compared with 1 source (the 15 sampled sections, the two repaired Checks, and the module headers of D/SeparatorGraded.lean, D/SeparatorMeso.lean, D/PhaseALoom.lean, D/PhaseABus.lean and D/PhaseALoomHost.lean), none shared: the source is Lean code with short headers and the README is prose in its own words; largest share OAI26lib, 37 of 37 sections; contents compared with the module list of OAI26lib: Layers 1–11 correspond closely to its modules, in an order the dependency lines force (2.2 needs 1.2 and 1.3; 3.1 needs 2.2; 5.3 needs 4.1; 6.4 needs 5.1; 7.1 needs 6.1–6.4; 8.3 needs 7.3; 9.1 needs 8.3; 10.1 needs 9.2; 11.1 needs 10.1), a Lean library having no linear contents; Layer 0 and the split of D/PhaseA.lean over Layers 8 and 11 are the roadmap's own.

Research link: the routes of (GA), (MS) and "compression implies phase A" are three of the terms of the failure of the patch rule (OAI26lib, FunctionFieldBSD/SpectralPrices/NoPatch.lean, `no_patch`, read here), which the README's Summary says serves the statements on divisor classes of surfaces over finite fields and on Ш and rank of the OpenAI Math Release preprints (2026); rests on the README and that file.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): every headline is carried by the OpenAI mathematics collection (openai/math, commit 25d68c0, unrefereed), which meets the tests of published mathematics, personal mathematics and importance and fit; the field is mathematics (combinatorics of maps and Boolean circuit complexity); no cited repository is the pull request author's.

## Verified sound

- Sources: the 15 sampled sections (1.1, 1.2, 2.1, 3.1, 3.2, 4.1, 5.1, 5.2, 5.4, 6.3, 7.2, 7.3, 9.3, 10.1, 11.2) read against OAI26lib at the declarations named, in D/SeparatorGraded.lean, MesoSpec.lean, SeparatorMeso.lean, SocketCharge.lean, PhaseALoom.lean, SeparatorSpec.lean, PhaseABus.lean, HostCodec.lean, PhaseAWeave.lean, DiskCable.lean, DiskSpec.lean, PhaseALoomHost.lean, PhaseASpeed.lean, PhaseA.lean, Final.lean and SpectralPrices/NoPatch.lean: every declaration named exists, and statements, hypotheses and constants agree; where the README states more than the library (cubic budgets, any keys, any scheme, cross/2 + 1, equality of ℓ_h, 11.2) it says so. No locator was flagged as unverified by the author.
- The counts of budget goals were recounted in the library: 18 in D/PhaseALoomHost.lean and 11 in D/PhaseASpeed.lean, as 0.4 and 0.5 say.
- Library declarations opened at the pin: `SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one` (Mathlib/Combinatorics/SimpleGraph/Acyclic.lean; it concludes Nat.card V ≤ Nat.card G.edgeSet + 1), `Finsupp.support_add` (Mathlib/Algebra/Group/Finsupp.lean), `Multiset.map_univ_coe` (Mathlib/Data/Multiset/Fintype.lean), `Nat.clog` and `Nat.le_pow_clog` (Mathlib/Data/Nat/Log.lean), `Nat.testBit_eq_false_of_lt` (Mathlib/Data/Nat/Bitwise.lean).
- No process residue, machine path, pull-request number or source line number in the README, the Lean file or the manifest; `metadata.toml` has `core = true` under math.CO, which fits a roadmap on combinatorial maps and circuit costs.
- Downstream use: (I3_φ), 6 clauses: reading → NoPatchRuleByDiagonalization §1.1 (`Reading`); (SR) → its §4.1 (`SparseMinorClass`); (MS) → 3.3 (`MSClass`); CP_φ → its §3.4 (`CompressionProperty`); PA_φ → its §4.2 (`PhaseA`); fast hosts, soups of type A and nearness → ArithmeticTensorPricesPartII §8.1 and NoPatchRuleByDiagonalization §§1.2, 3.1. Stated in Lean and elaborated; the form given (SR) alone was written on a copy of the file and elaborates from the three theorems.
- Downstream use: the class (GA), 3 clauses: budgets → NoPatchRuleByDiagonalization §4.1 (`IsBudget`); the four clauses → 1.1 (`GradedArithmeticAt`); costs → NoPatchRuleByDiagonalizationPartIV §§3.3, 3.4. Stated in Lean and elaborated.
- Downstream use: the class (MS) given (GA), 4 clauses: separator schemes → PlanarPricesInPositiveCharacteristic §2.2(e) (`SeparatorScheme`); the constants → NoPatchRuleByDiagonalization §4.1; fast, easy, derivable → its §1.4; the environment presentation → 2.1 (`Presentation.env`). Stated in Lean and elaborated.
- Filed text: 11 sections compared; departures: none. The repair touched only Checks and one "Proved in" line beyond the filed statements; §6(a) of the filed text of board issue 40917 has ℓ_h ≤ 3L + 2, which the README's equality implies and now names as the library's form; the Lean form of 11.2, which the filed text does not have, left the Lean file and stays a README target. The generalisations (cubic budgets, any scheme in 5.3 and 5.4(i), (ii), (iv), any keys in Layer 4, the sharp count of 5.2) each keep the filed case beside them, as the earlier rounds recorded.

## Not verifiable

- The counts of the two random Checks (4.1 and 4.3): the sampling is not described.
- The cost clauses of 9.3 and 10.1 are outlines by the roadmap's own statement: their cost formulas were recomputed from the library's steps and the rules of NoPatchRuleByDiagonalizationPartIV, not printed by a built library (the library was read as text).
- Automatic checks set aside as false positives: the 23 names reported as occurring nowhere in the pinned libraries are this roadmap's own declarations in `Suggested.lean` (they elaborate).

## Source issues

- none

## For the human reviewers

- **Scope.** Every headline rests on the unrefereed formal library openai/math (commit 25d68c0); in scope by maintainers' decision 1, as the `Scope:` line records.
- **Arrangement.** Layers 1–11 match the library's modules nearly one to one (README Dependencies; OAI26lib folder Diagonal); judged forced by the dependencies, since a Lean library has no contents order.
- **Licence.** The source is Apache-2.0 with an unfilled copyright placeholder (manifest `version_note`); the manifest classes the repository's raw files as an author's page; the README restates and quotes no line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "75c88c2b40e05679c18a1f4e6e8d34242789c266", "job": "REV-PKG-NoPatchRuleByDiagonalizationPartIX~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
