<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44135#issuecomment-8007898903 -->
Red team round 1 pass b (claude) of 3b7d188

Verdict: accepted

**Source independence:** 7 passages compared with 1 source (OAI26lib: the header and the comments of PhaseBProfile.lean on public coordinates, on executions and on profiles, the docstring of the output soup in PhaseBOutput.lean, the header of PatchCrossing.lean, and the two assembly files Final.lean and NoPatch.lean, which carry no prose), none shared; largest share OAI26lib, 11 of 11 Locator lines; contents compared with OAI26lib (its files PhaseBProfile, PhaseBSlabs, PhaseBRows, PhaseBOutput, Final, NoPatch): the sections run in the order of these files, which the Needs lines force (1.3 needs 1.1 and 1.2; 2.1 needs 1.3; 2.2 needs 2.1; 3.1 needs 2.2; 3.2 needs 3.1; 3.3 needs 3.2; 3.4 needs 3.3; 4.1 needs 3.4; 4.2 needs 4.1), and the layers cut across the files (2.1 draws on two files, Layer 2 and Layer 3 each span two): independent.

**Research link:** Layers 1–3 prove the input (I4_φ) and Layer 4 closes the failure of the patch rule and of the two-error crossing rule, as the formal library of OpenAI (2026, unrefereed) does; the README's Summary names the statements on divisor classes, Ш, rank and zeros these serve. Rests on the README and OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math at commit 25d68c0, unrefereed), which carries every headline here; all were opened. Field: mathematics (finite combinatorics of weighted multisets and tensor networks). No source author matches the package's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Two small corrections and one format note, none blocking. Every statement of the README was instantiated or recomputed, every supplier section was opened at its current head, every declaration named on a Locator line was found in the formal library at the cited commit, and the restated Lean definitions were compared text for text with the siblings' files.

Source independence: 7 passages compared with 1 source (OAI26lib: the header and the comments of PhaseBProfile.lean on public coordinates, on executions and on profiles, the docstring of the output soup in PhaseBOutput.lean, the header of PatchCrossing.lean, and the two assembly files Final.lean and NoPatch.lean, which carry no prose), none shared; largest share OAI26lib, 11 of 11 Locator lines; contents compared with OAI26lib (its files PhaseBProfile, PhaseBSlabs, PhaseBRows, PhaseBOutput, Final, NoPatch): the sections run in the order of these files, which the Needs lines force (1.3 needs 1.1 and 1.2; 2.1 needs 1.3; 2.2 needs 2.1; 3.1 needs 2.2; 3.2 needs 3.1; 3.3 needs 3.2; 3.4 needs 3.3; 4.1 needs 3.4; 4.2 needs 4.1), and the layers cut across the files (2.1 draws on two files, Layer 2 and Layer 3 each span two): independent.

Research link: Layers 1–3 prove the input (I4_φ) and Layer 4 closes the failure of the patch rule and of the two-error crossing rule, as the formal library of OpenAI (2026, unrefereed) does; the README's Summary names the statements on divisor classes, Ш, rank and zeros these serve. Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math at commit 25d68c0, unrefereed), which carries every headline here; all were opened. Field: mathematics (finite combinatorics of weighted multisets and tensor networks). No source author matches the package's author.

## C01 — The convention on formal statements places `Scale.inputBits` in §1.3 of NoPatchRuleByDiagonalization, which names it in §4.2

In the convention "Formal statements" (line 31) the list "scales as `Scale`, with `Scale.B`, …, `Scale.Input` and `Scale.inputBits` (its §1.3)" sends a reader to a section that does not mention the last name. NoPatchRuleByDiagonalization §1.3 lists `Scale`, `Scale.B`, `Scale.L`, `Scale.N`, `Scale.n`, `Scale.D`, `Scale.Processor`, `Scale.Input` and `Scale.neighbour`; the bits of a processor with its bit, `Scale.inputBits`, are named in its §4.2, with the fastness of soups that reads them. The definition itself is the same in both files (compared text for text). Smallest change: "… `Scale.Processor` and `Scale.Input` (its §1.3) and `Scale.inputBits` (its §4.2)".

## C02 — In the Comparison of 4.2, "NoPatchRuleByDiagonalizationPartIX §11.1 and 3.4(a)" reads as two sections of Part IX

The sentence "its inputs (a), (c), (d) and (e) are …, the input (I3_φ) of NoPatchRuleByDiagonalizationPartIX §11.1 and 3.4(a) in the dyadic reading" (line 409) lists this part's own 3.4(a) directly after a signed section of another roadmap, so the unsigned id attaches to that roadmap for a reader, and for the content repository's reader as well: run on the README it reads the id as a section 3.4 of NoPatchRuleByDiagonalizationPartIX and then discards it because this roadmap has a 3.4 of its own. Part IX has no section 3.4 (its Layer 3 ends at 3.3), and the input (e) is this part's 3.4(a), as the parallel sentence in the Comparison of 4.1 says without ambiguity ("and (e_m) is 3.4(a)"). The paragraph is a Comparison, not a statement of dependency, so no supplier edge is affected. Smallest change: "…, the input (I3_φ) of NoPatchRuleByDiagonalizationPartIX §11.1, and 3.4(a) of this part, in the dyadic reading".

## N01 — The citations of NoPatchRuleByDiagonalizationPartIX on the *Needs:* and Dependencies lines carry no section sign, while the prose, the table of 4.1 and the supplier contracts write "§"

On the Needs lines of 3.1, 3.3 and 4.1 and in the Dependencies of Layers 3 and 4 the five sections of Part IX are written "NoPatchRuleByDiagonalizationPartIX 4.1" and so on, each id after the roadmap's full name. I ran the content repository's reader on the README: it reads all five (1.3, 3.3, 4.1, 4.2, 11.1) as sections of Part IX on those lines and drops none, although this roadmap has sections 1.3, 3.3, 4.1 and 4.2 of its own, because each id follows its own opener. So no edge is lost today. The two forms should become one ("§" everywhere) when Part IX has a README in the roadmap repository.

## Verified sound

**Counts.** Declarations read: 87 of 87 in `Suggested.lean` (every line of the file). README targets read: 11 sections with 36 lettered clauses, every line of the README. Locators verified: 224 declaration names in 28 files of OAI26lib at commit 25d68c0, none missing. Checks tested: 39 read, the numerical ones recomputed (table below). Sibling citations checked: 16 rows below, each section opened. Mathlib names checked at the pin: `Fintype.orderIsoFinOfCardEq`, `Finset.sort`, `Finset.sortedLT_sort` (Mathlib/Data/Finset/Sort.lean), `StrictMono.orderIsoOfSurjective` (Mathlib/Order/Hom/Set.lean), `Multiset.filterMap` (Mathlib/Data/Multiset/Filter.lean); the four imported modules exist at the pin.

**Headline theorems (step 8).** Phase B from one clause (3.4(b), `phaseB_of_compressionClause`); the input (I4_φ) (3.4(a), `phaseB_of_compressionProperty`, proved in the file from the previous one); the exact factorisation (1.3(d) in the form 1.3(f), `value_eq_sum_profiles`); the failure of the patch rule in every reading (4.1(b)) and of the crossing rule (4.2). The last two are statable and are not restated: NoPatchRuleByDiagonalization's file states `not_patchRule` and ArithmeticTensorPricesPartII's states `not_crossingRule` (both opened), and the module docstring names both owners. Every definition of the file is used by one of the three theorems (checked name by name); none has a `sorry` body; there is no `set_option`, no `lemma`, no `#eval`. No padding found.

**Lean against the siblings.** The declarations that restate objects of NoPatchRuleByDiagonalization (`Reading`, `weight`, `modulus`, `Near`, `Scale` and its fields, `inputBits`, `Derivable`, `IntDerivable`, `Presentation`, `bitSet`, `Fast`, `Easy`, `Emits`, `Soup`, `exponentSum`, `Valid`, `value`, `groupSparsity`, `SmallA`, `SmallB`, `Soup.Fast`, `FastA`, `FastB`, `PhaseB`, `PortMap`, `wedge`, `area`, `totalArea`, `IsFlow`, `IsDisk`, `LocalRule`, `LocalRule.Small`, `sockets`, `Balanced`, `PortMap.Realises`) are identical to that roadmap's file up to a bound variable's name. `IsPanel`, `IsRootMark`, `Assembles`, `IsConfiguration`, `CostGate`, `Accepts`, `coeff`, `bundleValue`, `Slab`, `Slab.value`, `Within` and `HasCompression` are identical to those of NoPatchRuleByDiagonalizationPartVIII's file; `Kit` is that file's without the field `heat`, which `HasCompression` does not read. `IsPanel` in Parts II, IV and VII is written with "exactly one vertex per terminal" and a universally quantified enumeration; the two forms are equivalent, the enumeration being unique. Each definition was also compared with the prose of NoPatchRuleByDiagonalization §§2.1, 3.2, 3.3 and 3.4: same quantifiers, same bounds (#Δ ≤ B(1), |g| ≤ 1, |l| ≤ D, 2^(B(t+100)) records and keys, charges at most 2^(B(1)), lists with at most N·B(z) terminals, j ≤ 0, error err(N·B(z)·B(1))).

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Check, every small vector once | C of 3 elements, b = 0 and b = 1 | C(3, n)·2^n = 1, 6, 12, 8, sum 27 = 3³; C(3, n)·4^n = 1, 12, 48, 64, sum 125 = 5³ | holds | none |
| 1.1(a), (b) negative controls | ((c, 0)) against the empty list; ((c, 1), (c, 1)) | summary 0 with load 0 ≠ length 1; summary 2·e_c, entry 2 ≠ a_0 = 1 | both exclude the wrong variant | none |
| 1.2(a), `Soup.Admits` | count, exp, negexp at any x | offsets summed over processors: −cap, 0, −D (only the all-zero processor contributes), so the clauses are #μ ≤ cap, e(μ) ≤ 0, −e(μ) ≤ D | equals `Soup.Valid` | none |
| 1.2 Check, load (b) | two rows (1, −1), (1, −1); two rows (1, 0), (−1, 0) | π = (2, 2, −2, 2), load 4 = 1 + 3; π = (0, 2, 0, 0), load 1 < 3 | holds | none |
| 1.2 Check, exponents | k = B(10^200) | b₀·k + 3 = B(10^950 + 10^200) + 3 < B(10^960); log₂(b₀·k·2^k) = (10^950 + 10^200)·T + B(10^200) ≤ 3·B(10^200) < B(10^220) | holds at every scale | none |
| 1.2(d) | a valid μ | nonempty group: load π ≤ load q + 3 ≤ 3·(1 + load q); sum ≤ 3·(group sparsity) ≤ 3·N·B(peak − gap) = Q | holds | none |
| 1.3(d), computed instance | the five-row soup, inputs 00, 01, 10, 11, both readings, by brute force over all multisets of at most 3 rows and over all profiles | left = right = −5/2, −5/4, 1/4, −1/2 dyadic; −2, −1, −1, −1 modulo 3; largest grouped load 8 | holds | none |
| same, Q = 7 | same | right side −2, −5/4, 5/4, −1/2 dyadic; −1, −1, 0, −1 modulo 3 | as the Check says | none |
| same, offsets from both processors | same | −47/8, −69/16, −1, −3/2 dyadic | as the Check says | none |
| 1.3(f), `value_eq_sum_profiles`, degenerate | a soup with no row | left [∅ valid at x]; right: ∅ allowed exactly when 0 is admitted, that is when ∅ is valid; a nonempty profile has a job with no execution (π(∅) = 0 has load 0, a sorted summary has load n + 1 ≥ 1), product 0 | equal | none |
| 1.3(f), injectivity controls | one row with charge 1 at c, c and count numbered alike; two rows of charge 0 with cap 2, numbered alike | left 2, right 1; left 6, right 1 + 2 + 3 = 6 with injective numbering, 1 + 2 + 4 = 7 without | both hypotheses needed | none |
| `value_eq_sum_profiles`, finiteness of both sums | any soup | valid multisets have at most cap rows; jobs are finitely many (finite keys, index < P, packets in a finite set), so finitely many profiles | no junk value of `finsum` | none |
| 1.3(e) | exponents | log₂(#keys·P·#packets + 1) ≤ B(10^200) + 10^960·T + B(10^225) + 1 ≤ B(10^226); Q·B(10^226) = 3N·B(peak − gap + 10^226) < N·B(z₀) as B(gap/2 − 10^226) > 3 | holds | none |
| 2.1(a), sizes | the slab theorem of NoPatchRuleByDiagonalizationPartIV §6.4 at b = terminals(n), k = B(10^1100), w = B(1000) | (b + k + 6)^4 ≤ (3·B(10^1100))^4 = 81·B(4·10^1100) < B(4·10^1100 + 1) ≤ B(10^1400), using 2^T > 81; w + 10 ≤ B(10000) | holds | none |
| 2.1(b) | exponents | Q·t₀ = 3N·B(peak − gap + 10^230) < N·B(peak − gap/2) | holds | none |
| 2.2(c) | rule (ii) of nearness with k = Ω, l = 2, n = Ω·B(1) | Ω + 2 ≤ Ω·B(1); err(2) = 1/4 | holds | none |
| 2.2 Check, empty profile | r = 0, j = 0 | left side 1; bundle value κ_φ(0, 0) ∈ {0, 1}; \|1 − 0 − μz\| ≥ 1 for μ ≥ 2, so the gate accepts (0, 0) | holds | none |
| 3.1(b) and its Check | n = 1, t₀ = 2, bits(j) = (1, 0 ; 0, 1), x = (0, 0 ; 1, 1) | total at (0, 0, 0): [x = 0] − [bits = 0] = 1 − 0 = 1 > 0; with the slot forgotten the four totals at (b, z) are 0 | the address is needed | none |
| 3.1, lemma on socket charges | any multiset | charge at κ is #κ − #κ̄; ≤ 0 at κ and at κ̄ forces equality | equivalent to balance | none |
| 3.2(a), cap | constants | Ω·B(1) = N·B(z₀ + 1); z₀ + 1 = 10^1000 − 5·10^899 + 1 ≤ 10^1000 − 10^899 | small of type B, and equal to `SmallB` in Lean | none |
| 3.2(c), Δ coordinate | an aggregate | Σ(χ + g·post(exp)) = cost(c)(δ) + g(δ)·temperature(J) ≤ l(δ), which is acceptance of (temperature(J), cost(c)) | holds | none |
| 3.3 Check, exponents | constants | 10^960·T + B(10100) < B(20000); 3·(B(20000) + 3) < B(21000); N·B(peak + 10^20) = 2^(B(10^6) + (10^1000 + 10^20)·T) ≤ 2^(B(10^200)) | holds | none |
| 3.4(b), `phaseB_of_compressionClause` | the constants as natural numbers | 10^1000 − 5·10^899 > 0, no truncation; the clause's slabs are within B(10^1400) and B(10000), those of 2.1(a) | consistent | none |
| 3.4 Check, caps | ratio | N·B(peak + 10^20) / (N·B(z₀ + 1)) = B(10^20 + 5·10^899 − 1) | holds | none |
| 3.4 Comparison, "any ω and any μ > 0" | the route step by step | 1.3(d) and 3.2(e) re-index; 2.2(c) uses only the triangle inequality modulo μ; no step uses a value of ω | holds | none |
| 4.1(b) | modulus μ ≥ 2 | 1/4 + 1/4 = 1/2; \|1 − μz\| ≥ 1 > 1/2 | contradiction as stated | none |
| 4.2 Check | the clauses D = 1 and A = 0 | as NoPatchRuleByDiagonalizationPartVI §1.1, Checks: 2^w terms of height 1; at A = 0, z the indicator | consistent | none |

**Supplier citations (each section opened at the head named by the section check, or on main).**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2, 3.3 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes: loads; for a soup fast at cost k, load ≤ #μ·k, entries ≤ #μ·k·2^k, \|e(μ)\| ≤ #μ·2^k; monotonicity in w and k | |
| 1.2, 1.3, 3.2, 3.3, 4.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes: soups, validity, group sparsity, types A and B with the same constants; inputs (a)–(e); step 1 of its route; its statement | |
| 1.2 | NoPatchRuleByDiagonalization §§1.3 and 1.4 | yes | yes: the two sections read against the use in 1.2 | |
| 1.3 | NoPatchRuleByDiagonalization §§1.1 and 3.1 | yes | yes: both read against the use in 1.3 | |
| 2.1 | NoPatchRuleByDiagonalization §§1.4 and 3.4 | yes | yes: §3.4 has the Check that the gate accepts (0, 0) | |
| 2.2 | NoPatchRuleByDiagonalization §§1.2 and 3.4 | yes | yes: both read against the use in 2.2 | |
| 3.1 | NoPatchRuleByDiagonalization §§2.1, 3.3 and 3.4 | yes | yes: each read against the use in 3.1 | |
| 3.2 | NoPatchRuleByDiagonalization §3.1 | yes | yes: read against the use in 3.2 | |
| 3.3 | NoPatchRuleByDiagonalization §§1.4 and 3.4 | yes | yes: both read against the use in 3.3 | |
| 3.4 | NoPatchRuleByDiagonalization §§1.2, 3.4, 4.2 and 4.3 | yes | yes: each read against the use in 3.4 | |
| 4.1 | NoPatchRuleByDiagonalization §§1.2, 1.3, 4.1, 4.2, 4.3, 5.1 and 5.2 | yes | yes: each read; §5.2 names `not_patchRule` | |
| 1.3, 2.1, 3.3 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.1, 2.2, 2.3, 3.3, 3.4, 3.5, 4.1, 4.2, 4.3, 4.5, 7.4, 8.2 | yes | yes: §2.1 gives the lengths used (sum 2 + len c + len d, signed n + 2); §3.4 the cost 3(⌈log₂ #Y⌉ + 3); §3.5 an injective numbering of codes | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §6.4 | yes | yes: size (b + k + 6)^4, width w + 10, for \|γ\| ≤ 1 | |
| 1.3, 3.1, 3.2 | NoPatchRuleByDiagonalizationPartV §§6.1, 6.2, 6.3 | yes | yes: §6.1 for any linear order on rows with none; §6.2(i), (iii), (iv) with the hypotheses 1.3 and 3.2 supply; §6.3 the bound (#K·e·#Q + 1)^t | |
| 4.1 | NoPatchRuleByDiagonalizationPartV §8.1 | yes | yes: HD_φ in every reading | |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §§1.1, 1.3 | yes | yes: realisations are panels; a nonzero balanced multiset with at most one root is a configuration at exactly one x; roots in its Conventions; the two-root Check | |
| 3.1, 3.3 | NoPatchRuleByDiagonalizationPartIX 4.1, 4.2 | accepted design on the board only | yes in that design: balance as inequalities for every set of keys; emission at cost 8k for k ≥ 1 | see Not verifiable |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 1.3, 3.3, 11.1 | accepted design on the board only | yes in that design: (GA); (MS) given (GA); (I3_φ) given (SR) and (MS), with outlines in its 9.3 and 10.1 | see Not verifiable |
| 4.1 | NoPatchRuleByDiagonalizationPartII §§3.2, 4.3 | yes | yes: §3.2(b) is (OL), §4.3 is (SR) | |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4, 7.4 | yes | yes: (NS), (PC), (CS) | |
| 4.1 | NoPatchRuleByDiagonalizationPartVIII §§12.1, 13.1 | yes | yes: (I2_φ) given the four classes; threshold not explicit | |
| 4.2 | NoPatchRuleByDiagonalizationPartVI §§1.1, 5.4 | yes | yes: CR, (a) its equivalence with the rule of ArithmeticTensorPrices §5.1; §5.4(b) CR implies the dyadic patch rule | |
| 4.2 | ArithmeticTensorPrices §5.1 | yes (main) | yes: terms of height C and the two-error crossing rule | |
| 3.4, 4.1, 4.2 (comparison) | PlanarPricesInPositiveCharacteristic §§2.4, 2.5, 3.2, 3.3 | yes | yes: inputs at m with an outline naming the library's steps; failure at every m; residue step; no exact resolution | |

**Ownership and duplication.** Searched the open roadmaps and main for sorted packet lists, public sums, allowed profiles, decorated records and the output soup: no other roadmap states them; the two hits on main are unrelated. The pinned Tau Ceti has no soup, kit, patch rule or phase B. No declaration of `Suggested.lean` shares a fully qualified name with another roadmap's file (all are in this roadmap's namespace). The end-goal roadmaps the Summary names exist (TateShafarevichFiniteness on main; the others as open roadmaps or in the merge order) and are named as goals, not as suppliers.

**Policy.** The pull request changes only this package's folder; `additions.json` is empty and the README has no gap and no "must provide". No pull-request number, date or process narrative in the README or the docstrings; every section has a Locator line and a Needs line; no computational algorithm.

**Dependency check.**

```
depcheck: 98 roadmaps, 428 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartV (#8014 at a594509); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartVI (#8013 at 65875e2)
sections: 0 finding(s) against d1725e35a542 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Sources.** In OAI26lib at commit 25d68c0 I opened PhaseBProfile, PhaseBSlabs, PhaseBRows, PhaseBOutput, SocketCharge, Jobs, Soup, SoupFast, Flavor, Final, GrammarKnit, DiskRouting, DiskPanel, SeparatorTree, SeparatorConstruction, SeparatorNumeric, SeparatorMeso, HostSimulate, GrammarStep, PhaseA, PatchFinish, PatchSpec, PatchCrossing, the files NoPatch and Exact of the folder FF, and the three files of 4.2. The statements the README draws from them are borne out: the constants (block B(10^950), packet limit B(10^960), amount size B(10^220), quota 3·N·B(peak − gap), slot B(10^230), index peak − gap/2); the three added coordinates with count as the added element and exp, negexp as the bits 1 and 0; the offsets supplied by the all-zero processor; `Stage.obtain_stage`, which applies the compression property at (10^1400, peak − gap/2, 10000) only and returns its threshold (OAI26lib, PhaseBSlabs.lean, lines 243–249 of the extraction); `Recut.stepFlavor`, which returns that threshold (PhaseBOutput.lean, lines 540–548); the output soup's four blocks, thresholds and cap; `no_patch`, which supplies seven class terms and then the four inputs (NoPatch.lean, lines 23–35); `NoCrossing.assemblyStep` (Final.lean, lines 50–59); the default dyadic instance (Flavor.lean, line 21). The header of PhaseBProfile.lean names the write-up on stabilizer rank, as the Scope section says, and NoPatchRuleByDiagonalization records it in the last paragraph of its Scope and ownership.

Filed text: 11 sections compared (board issue 40922, §§1–11, with its scope, conventions and "Why it matters"); departures: none. Every filed statement, status (T1 as "in full", T2 as "an outline") and citation is carried; the filed citations in lettered numbering follow their texts to the sections those have now (checked for each part); the socket lemma of filed §6 and the theorems of filed §§10 and 11 are carried as citations of their owners, as the filed text itself places them. Beyond the filed text the package adds 1.1(d), 1.3(f), 2.2(e), 3.4(b), the Comparisons and Checks, all checked above.

## Not verifiable

- The five sections of NoPatchRuleByDiagonalizationPartIX (1.3, 3.3, 4.1, 4.2, 11.1) and the two the route of 4.1 names in prose (9.3, 10.1): that roadmap is earlier in the merge order but exists only as an accepted design on the board, with no README on main and no open roadmap pull request. I read the design: the seven headings exist and state what is used. The section check cannot read them, and the ids are the design's until its package is written.
- The cost clauses of 2.1 and 3.3 (the outlines): the individual costs B(10^980), B(10^990), B(10^1000), B(10^1100), B(10^250), B(10^260), B(10^300), B(10^600) are the library's budget goals, closed there by an automated procedure; I checked the declarations exist and recomputed only the inequalities the Checks state.
- The random-multiset Check of 3.1 (3,000 multisets) was not rerun; the equivalence it samples is proved in two lines (table above).
- Nothing was elaborated in this pass (no Lean build is allowed here); the elaborated signatures supplied with the brief were compared with the README.

## Source issues

- none

## For the human reviewers

- Licence: about fifteen definitions of `Suggested.lean` (`publicRow`, `publicExt`, `publicThreshold`, `Admits`, `Packet`, `Job`, `summary`, `net`, `temperature`, `Allowed`, `factor`, `block`, `packetLimit`, `quota`, `Extra`) carry the names of openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PhaseBProfile.lean, with bodies rewritten on other carriers.
- Licence: the manifest records OAI26lib as Apache-2.0 in the publisher's repository; the Lean files I opened carry no licence header, and I did not open the repository's LICENSE file.
- Supplier not yet written: NoPatchRuleByDiagonalizationPartIX, cited for five sections, is an accepted design on the board only; its section numbers are not yet fixed by a package.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3b7d18805c372235c7ce931eb3892f83908745db", "job": "RT-NoPatchRuleByDiagonalizationPartX~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
