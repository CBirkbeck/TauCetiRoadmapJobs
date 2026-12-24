# PORT-NoPatchRuleByDiagonalizationPartIX

- Branch: `roadmap/no-patch-rule-by-diagonalization-part-ix`, from main at 5006ff2.
- Head commit: `e99fe8b8cd74780ec2dbde11db4cec2f0ba0824a` (e99fe8b8c), "NoPatchRuleByDiagonalizationPartIX: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIX/README.md`, `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIX/Suggested.lean`, `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIX/metadata.toml`. Nothing outside the folder changed; the package adds nothing to a supplier (`additions.json` is empty, and no supplier statement was planned).

## Build

`lake build TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIX.Suggested`:

    Build completed successfully (2290 jobs).

Warnings: 5, all "declaration uses `sorry`" (the five theorems `gradedArithmeticAt_of_isCubicBudget`, `msClass_of_gaClass`, `Loom.value_soupOfCut`, `Loom.smallA_soupOfCut`, `phaseA_of_compressionProperty`); no other warning.

## Gate

    gate NoPatchRuleByDiagonalizationPartIX: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Dependency check (`gate --depcheck … --movable`):

    depcheck: 104 roadmaps, 477 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Section check (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartV (#8014 at a594509)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

The end goals this roadmap serves are statements made given named inputs: that for smooth projective schemes of dimension at most 2 over finite fields the classes of line bundles span the Frobenius-fixed part of ℓ-adic H²(1), and that for abelian varieties over global function fields Ш is finite and the rank and leading-coefficient formula holds (DivisorClassesOnSurfacesOverFiniteFields), together with the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. They are reached through the failure of the patch rule, which NoPatchRuleByDiagonalization proves given named classes and inputs and NoPatchRuleByDiagonalizationPartX assembles, modulo a prime through PlanarPricesInPositiveCharacteristic for the first two and in the dyadic reading through ArithmeticTensorProductFormula for the others. This ninth part writes the route of one of those inputs, (I3_φ): given the classes of sparse minors (SR) and of mesoscopic separators (MS), the compression property CP_φ implies phase A, PA_φ, in the dyadic reading and modulo every m ≥ 2 at once; and it closes two of the classes, graded arithmetic (GA), proved at every cubic budget, and, given (GA), the mesoscopic separator (MS), the certified separator of NoPatchRuleByDiagonalizationPartIII at Q = B(10^902) and depth 10^905·T, whose labels, key and test cost B(10^100) at width B(1000). The route reads a fast host as one slab (by the slab theorem of NoPatchRuleByDiagonalizationPartIV), compresses it into a kit, places one copy of the kit at every processor of the cube wired across the cables (the loom of a bus, whose valid multisets weave in exactly one way on a connected (N·L)-sparse map, given (SR)), and labels that map by the certified separator to turn the loom into a soup with the same value, small and fast of type A. Along the way it proves socket charges, which turn the balance of sockets into linear inequalities and bound group sparsity by cut darts (used again by NoPatchRuleByDiagonalizationPartX for phase B), the soup of a cut for every separator scheme, and the 46 budget inequalities at a scale that the cost routes close with.

## Dependencies still in pull requests

All nine suppliers are open new-roadmap pull requests, each earlier than this roadmap in the merge order: NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartIII, NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartV, NoPatchRuleByDiagonalizationPartVII, NoPatchRuleByDiagonalizationPartVIII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorPricesPartII. No citation uses an id that only an open revision defines (overlaps: none). Roadmaps named only in the Summary, in Downstream consumers or in Scope and ownership, and not as suppliers: NoPatchRuleByDiagonalizationPartX and ZerosOfEllipticLFunctions (later in the merge order), DivisorClassesOnSurfacesOverFiniteFields, RankAndOrderOfVanishing and ArithmeticTensorProductFormula (open pull requests), TateShafarevichFiniteness (on main).

## What moved from the Lean to the README

- `gaClass` (the class (GA): (GA) holds at every budget) is deleted from `Suggested.lean`, applying the non-blocking remark C01 of the accepted review: it closes in one term from `gradedArithmeticAt_of_isCubicBudget`, every budget being cubic (the term of the review, `fun w f hf => gradedArithmeticAt_of_isCubicBudget w f (fun n => ⟨(hf n).1, …⟩)`, was elaborated again here on a temporary copy, together with phase A given (SR) alone as `phaseA_of_compressionProperty φ hSR (msClass_of_gaClass _)`; both elaborate). The statement stays in README 1.3, whose "Lean:" sentence now says it follows in one step and is stated in the README only; the Conventions' "Formal statements" bullet and the module docstring list it beside 11.2. `GAClass` stays as a definition, since `msClass_of_gaClass` takes it as a hypothesis.
- Nothing else moved: the package's file already had the form the brief asks for (headline theorems, the simple definitions they need, no sorry'd data, no `set_option`, imports of individual Mathlib modules).

Signature check: `#check @name` for all 104 remaining declarations was appended temporarily to the file and elaborated once (then removed). The elaborated types of the five theorems are `∀ w f, IsCubicBudget f → GradedArithmeticAt w f`; `GAClass → MSClass`; `∀ {s} ℒ {M a K} S ν, Injective ν → ℒ.Regular → ∀ φ x, (ℒ.soupOfCut S ν).value φ x = ℒ.value φ x`; `∀ {s} ℒ, card ℒ.Coord ≤ s.B 1 → ∀ S ν, Injective ν → ℒ.Regular → (ℒ.soupOfCut S ν).SmallA` at the mesoscopic constants; and `∀ φ, SparseMinorClass → MSClass → CompressionProperty φ → PhaseA φ`. Each agrees with its README statement (1.3, 3.3, 5.4(ii), 5.4(iii), 11.1); no binder was lost, and no type changed relative to the package.

## Supplier replacements and duplication removals

- None. The definitions in `Suggested.lean` that restate suppliers' objects (readings, nearness, scales, the bit language, port maps, panels, cuts, separator schemes, soups, hosts, phase A, sockets, kits, slabs, compressions, CP_φ, looms) are the simple definitions the headline statements need, since a roadmap file imports no other roadmap. They were compared with NoPatchRuleByDiagonalization's `Suggested.lean` at the head of its pull request: every definition both files have (`Reading`, `Reading.weight`, `Reading.modulus`, `Reading.Near`, `Scale` and its fields and constants, `Derivable`, `IntDerivable`, `Presentation` with `bitSet`, `Fast`, `Easy`, `Emits`, `PortMap`, `IsFlow`, `wedge`, `area`, `totalArea`, `IsDisk`, `Soup` with `exponentSum`, `Valid`, `value`, `groupSparsity`, `SmallA`, `Fast`, `FastA`, `Host` with `pinCount`, `value`, `Fast`, `LocalRule`, `sockets`, `Balanced`, `PortMap.Realises`, `PhaseA`) has the same body there; only docstrings differ. They live in this roadmap's namespace, so no declaration shares a fully qualified name with another roadmap's.
- Mathlib and Tau Ceti at the pins have none of the roadmap's targets: the bit language, presentations by codes, soups, looms, port maps and socket charges are absent; `TauCeti.Propositional.Derivable` (TauCeti/Logic/Propositional/Resolution.lean) is derivability of clauses by resolution, another notion, as the README says. The 2 same-name hits of the library-match list are not matches of statements.
- Duplication sweep by object (`roadmaps grep` over main and the 472 open pull requests: socket charge, pulse, soup of a cut, regular loom, graded arithmetic, cubic budget, mesoscopic, loom of a bus, cheap separator, environment presentation): socket charges occur only in NoPatchRuleByDiagonalizationPartX, which cites 4.1 and 4.2 of this roadmap; "pulse" elsewhere is unrelated (signals); the soup of a cut, regular looms, cubic budgets, the loom of a bus, the cheap separator and the environment presentation occur nowhere else; "graded arithmetic" and "mesoscopic" occur in NoPatchRuleByDiagonalization §4.1 (named statements, routes assigned to this part), NoPatchRuleByDiagonalizationPartIII, PartIV, PartVII (consumer notes naming this part), PlanarPricesInPositiveCharacteristic §2.2 and LocalCertificationOfGraphProperties (which says PlanarPricesInPositiveCharacteristic §2.2 owns the classes on maps with four ports). Nothing deleted.
- Ownership of (GA), (MS) and (I3_φ): NoPatchRuleByDiagonalization owns them as named statements (§§4.1, 4.3) and assigns their routes, and the regularity of looms (§3.5), to this part; PlanarPricesInPositiveCharacteristic §2.2(f) and (g) state (GA) and (MS) with route outlines of the formal library's steps, and §2.4 (d_m) and ArithmeticTensorPricesPartII §8.1(d) state the implication without the classes. This roadmap writes the routes in full and cites those sections; the paragraph that says so now stands in Scope and ownership (see the fixes below). No second owner of a route was found.

## Fixes from the read-through

1. **Downstream consumers listed suppliers.** The package's Downstream consumers had bullets for NoPatchRuleByDiagonalization and for PlanarPricesInPositiveCharacteristic §§2.2(f), 2.2(g), 2.4 with ArithmeticTensorPricesPartII §8.1(d). All three roadmaps are suppliers, earlier in the merge order, and none of them cites this roadmap. The bullets are moved, reworded, into a paragraph of Scope and ownership, "Statements of the suppliers whose routes are written here". The new wording also corrects one claim: NoPatchRuleByDiagonalization §4.3(b) derives the two inputs ((d_m) and (d)) from (I3_φ) and the classes, and not (GA) and (MS). Downstream consumers keeps NoPatchRuleByDiagonalizationPartX and the end goals.
2. **Phase A in the Summary.** The Summary said that phase A makes every fast host near a soup. It now says this holds at every scale beyond some threshold on T, which is the quantifier of PA_φ in NoPatchRuleByDiagonalization §4.2 and 11.1.
3. **Graded arithmetic in the Summary.** The headline said that "sums, scalings … and comparisons … are derivable". It now states (GA)(3)–(4) exactly: for x, y at most 2^(f(n)) with digits of cost f(n), the binary digits of x + y and of c·x (c ≤ 2^(f(0))), and x < y, x ≤ y, x = y, are derivable with cost f(n + 1).
4. **Ownership of budgets.** The Layer 1 bullet of Scope and ownership claimed "budgets … in the words of NoPatchRuleByDiagonalization §4.1", which that section defines. It now claims cubic budgets, the growth of the fuels, (GA) at one width and fuels, the rules of grades and (GA) at every cubic budget, and says budgets and the words of a grade are those of NoPatchRuleByDiagonalization §4.1.
5. **C01 of the accepted review.** Applied as above.

No statement, id, layer, Check or locator changed otherwise; the README was already in the upstream order (Summary, How to read the build, Conventions, Layers 0–11, Downstream consumers, Scope and ownership, Exact supplier contracts, References).

## Supplier citations checked

Every cross-roadmap citation of the README was read against the cited roadmap at the head of its open pull request (the sibling checkouts). Cited sections were confirmed to exist and to state what is used:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.3, 3.2, 3.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets, grades, (GA), (MS) with the constants and the budget B(10^24·32^n) |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 2.3 | yes | yes | costs k + l + 1, k + 1, k + l + m + 1 (1.3(ii)–(iv)); len c·(k + l + 2), len c·(k + 2) (1.8(a)) |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §§3.3, 3.4 | yes | yes | natural-valued x + y at (n + 2)(k + l + 2), xy at (n + 2)(k + l + 3(n + 2)), x < y at (n + 3)(k + l + 3), x = y at (n + 2)(k + l + 2); numerals fast at 3(⌈log₂ m⌉ + 3) |
| 1.1, 1.3, 3.3, Layer 5 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, connected partitions, sparseness, cuts, separator schemes (e), amounts, (b), (f), (g) |
| 2.1, 2.2, 3.1, 3.3 | NoPatchRuleByDiagonalizationPartIII §§1.2, 2.1, 2.2, 5.1, 6.1, 6.2, 7.1, 7.2, 7.3 | yes | yes | §7.3: labels for (M, t), test for Q, key κ_t; separator scheme for (M, a, K) when 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)(4Q + 1) ≤ K, t = 4096b |
| Layer 0 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | (b) at a scale with h = 10^5000 |
| 4.2, 10.1 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes | single entries at cost k for k ≥ 1, dense emissions, sums |
| 4.3, 5.4 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | load subadditive, single entry load ≤ 1 |
| 4.3, 5.4 | NoPatchRuleByDiagonalizationPartVIII §0.1 | yes | yes | realisation of environment sockets iff environments of the labelling by centres |
| 5.4, 7.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) balance iff some realisation |
| 5.4, 6.5, 7.1, 7.2 | NoPatchRuleByDiagonalizationPartVII §§0.1, 1.1, 1.3 | yes | yes | (M1)–(M5); configurations' realisations are panels with distinct sockets; 1.3 nonzero balanced with ≤ 1 root is a configuration at exactly one x |
| 7.1, 7.2 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | (a) constancy, (b) connected for n ≥ 1, (c) limited by N·L at a scale |
| 8.1, 9.3 | NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | pins at B(10^8), headers at B(10^9), arguments at B(peak + 10^9) |
| 8.1 | NoPatchRuleByDiagonalizationPartIV §6.4 | yes | yes | slab within size (b + k + 6)⁴ and width w + 10 |
| 8.3 | NoPatchRuleByDiagonalization §1.2 | yes | yes | (b)(ii): 2^k terms err(n)-near, k + l ≤ n, sum err(l)-near |
| 8.3, 9.1, 11.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | compression bounds, CP_φ with t ≥ 100 and slabs with ≥ 1 terminal |
| 11.1 | NoPatchRuleByDiagonalization §§4.2, 4.3 | yes | yes | PA_φ with its threshold; (I3_φ), relations (a)–(b) |
| 5.3, 5.4, 8.1, 10.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, hosts, types A and B; input (d) |
| Downstream consumers | NoPatchRuleByDiagonalization §5.2 | yes | yes | the failure of the patch rule in every reading |

NoPatchRuleByDiagonalizationPartX, the consumer, cites this roadmap's 1.3, 3.3, 4.1, 4.2 and 11.1; all keep their ids and subjects.

Library declarations named in the README, opened at the pins (Mathlib 9a422c5b43, Tau Ceti f98bd9c3c2): `SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one` (Mathlib/Combinatorics/SimpleGraph/Acyclic.lean:468, `Nat.card V ≤ Nat.card G.edgeSet + 1`), `Finsupp.support_add` (Mathlib/Algebra/Group/Finsupp.lean:63), `Multiset.map_univ_coe` (Mathlib/Data/Multiset/Fintype.lean:194), `Nat.clog` and `Nat.le_pow_clog` (Mathlib/Data/Nat/Log.lean:336, 444), `Nat.testBit_eq_false_of_lt` (Mathlib/Data/Nat/Bitwise.lean:161), `TauCeti.Propositional.Derivable` (TauCeti/Logic/Propositional/Resolution.lean:157).

## Adversarial pass

Every statement was rechecked by instances whose values are computed below. The scripts are in the job's scratch directory (`checks_small.py`, `checks_maps.py`); they recompute every computed Check of the README.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 (M1)–(M8) | exponents at a scale, T > 10^5000 | (M2) 1 + 2·10^900·T ≤ 10^902·T; (M3) 2 + 10^902·T ≤ 10^905·T; (M4) factor 10^950/(45056·10^905 + 10^902) ≈ 2.2195·10^40; (M5) 32^34 = 2^170 ≈ 1.4966·10^51, 10^24·32^50 ≈ 1.8093·10^99 ≤ 10^100, 10^24·32^51 ≈ 5.7896·10^100 > 10^100; (M7) 10 + 10^902·T ≤ T² ≤ 2^T | hold; Checks exact | none |
| 0.2 (L1), (L2) | floors 3·gap/2, gap/2 | 3·gap/2 = 15·10^899 and gap/2 = 5·10^899 exactly; 2·gap + peak − 3·gap/2 = peak + gap/2; 10^950 + 10^6 ≤ peak + 10^20; margin of (L2) 2^((5·10^899 − 1)T − 3) | hold | none |
| 0.3 (A1)–(A6) | exponents | (A1) 2·B(peak + 10^6) = 2^(1 + (peak + 10^6)T) ≤ B(peak + 10^10); (A6) (3·B(10^1200))⁴ = 81·B(4·10^1200) ≤ 2^(7 + 4·10^1200·T) ≤ B(10^1300) | hold | none |
| 0.4, 0.5 margins | (S1)/(F1), (W1) | B(1000)/B(200) = B(800), B(1000)/(2B(200) + 4) ≈ B(800)/2; B(1000)/B(1) = B(999); (S5) 2D + 2^(B(1)) ≤ 3·2^(2L) ≤ 2^(2L+2), as 2^T ≤ 2L | hold | none |
| 1.1 growth; Checks | 4096^(3^n); 2^(3^n); F = 4096 | f(0)^32 = 2^384 > 2^36 = f(1); 4096·f(0) = 8192 > 8 = f(1); 3F + 1 = 12,289 ≤ 4096F | hold; cubic is wider and the floor is needed | none |
| 1.3 (GA) at cubic budgets; Check | f = 4096 with PartIV §3.3 | (f + 3)(2f + 2) = 33,587,206; (2f + 2)(f + 3(2f + 2)) = 234,987,532; (f + 3)(2f + 3) = 33,591,305, +1 = 33,591,306; (f + 2)(2f + 2) = 33,579,012; 1024f² = 17,179,869,184 < f³ = 68,719,476,736; every factor ≤ 32f | hold | Lean: `gaClass` removed (one term) |
| 2.1 env presentation | len c = 3; cost k = 7 | 3 + 4·5 = 23; route 7 + 4·((7 + 4) + 1) + 1 = 56 = 5·7 + 21 ≤ 5·7 + 24; 2 + 3·1024 = 3074 | hold | none |
| 3.2, 3.3 | n = 0, 1; separator constant | f°(0)^32 = B(32·10^24) = f°(1); 4096·log₂ 1025 = 40965.77, constant ≈ 2^(4.0966·10^909·T) ≤ B(10^950) | hold | none |
| 4.1 balance iff charge ≤ 0 | all multisets of ≤ 2 records over 3 keys | 6,561 records; 1 + 6,561 + 21,526,641 = 21,533,203 multisets; balanced: 1 + 495 + 576,639 = 577,135; pairs neither balanced alone 453,879; the two small Checks: 1 − 1 = 0 at (a, b), and 2 − 1 = 1 > 0 | hold; Checks exact | none |
| 4.2 emission at 8k | k = 0, 1 | k = 0: no slot, zero vector ≠ e_(a,b) − e_(b,a); k = 1: 2 slots per port, 8 | holds; k ≥ 1 needed | none |
| 4.3 sparsity across groups | all port maps on ≤ 3 vertices, 2 labels, all key maps of occurring records | maps 10, 764, 140,152; cases 30,015,468; equality 22,473,516 (17,978,760 with a crossing dart); strict 7,541,952; violations 0; bound without factor 2 fails in 20,997,816; edge example 4 ≤ 4; strict example 0 < 4 | holds; Checks exact | none |
| 5.1 neat, regular | one-label loom, one vertex | 10 involutions of 4 darts, all woven: not neat | Check true | none |
| 5.2 values ≤ cross/2 + 1 | all connected maps ≤ 3 vertices, κ into 3 values; disconnected pair | connected 10, 664, 119,232; cases 3,225,270; equality 914,214; violations 0; disconnected: 2 values > 0/2 + 1 | holds; Checks exact; connectedness needed | none |
| 5.4 soup of a cut | receipts; M = 0 | (p, x(p)) twice: 2 − 1 = 1 > 0; (p, 0), (p, 1): 1 − 0 > 0; (p, 1 − x(p)) twice: 2 > 0; empty: 0 + 1 > 0 at (0, p, x(p)); M = 0 forces no label, both values 0 (P nonempty) | hold | none |
| 6.1 ℓ_h = 3L + 2 | D + 1 = 2^(2L) + 1 | 2^(2L) < D + 1 ≤ 2^(2L+1), so 2L + 1 digits, ℓ_h = L + 1 + 2L + 1 | holds | none |
| 6.3, 6.5 offset sign | g = 1, l = 0, i = 2 | gate: c − 2 ≤ 0; charge c + u(2) = c − 2; with N bonuses c − 2N; with +g·i: c + 2, passes only c ≤ −2; exponent −3 + 1 = −2, ω = 1/4 dyadic, 0 mod 2 | hold | none |
| 7.2 reversal | n = 2, c_p(j, k) = [k = 0] | c_p(j, 0) = 1 against c_ν(j, 1) = 0: not a wiring under k ↦ n − 1 − k, though it satisfies k ↦ k | Check true | none |
| 8.3 error budget | (A2), (A4) | 2^(N·B(z)) calls, each err(N·B(z)·B(1))-near; N·B(z)·B(1) − N·B(z) ≥ 2; err(2) = 1/4 | holds | none |
| 9.3 bounds | absolute values of bonuses and of χ | D + 2^(B(1)) ≤ 2^(2L+1); 2D + 2^(B(1)) ≤ 2^(2L+2) ≤ 2^(B(10^9)) as 2L + 2 ≤ B(10^9) | hold | none |
| 10.1 naming | len c ≤ k_L | 2^(len c) ≤ 2^(k_L) = 2^(B(10^20)) = M° | holds | none |
| 11.1, 11.2 | one-term probes in Lean | `GAClass` from the cubic theorem and 11.2 from `phaseA_of_compressionProperty φ hSR (msClass_of_gaClass _)` elaborate | 11.2 follows; 11.1 not padding | Lean docstring updated |

Context of the Lean statements: every theorem carries its hypotheses as explicit binders (the elaborated types above), and the file has no section `variable` that a theorem needs and could lose.

## Unresolved

- The accepted review asked how the samples of two "random" Checks of 4.1 and 4.3 were drawn. The package already replaced them by exhaustive enumerations, and these are recomputed exactly above (same counts), so the question no longer applies.
- PlanarPricesInPositiveCharacteristic §2.2(f) and (g) state (GA) and (MS) as targets with route outlines, while NoPatchRuleByDiagonalization §4.1 assigns their routes to this part, which writes them in full. This roadmap cites both and claims only the routes in full (the cubic generality is its own). Nothing in this folder needs to change; the maintainers may wish to note in PlanarPricesInPositiveCharacteristic that the full routes stand here.
- Ownership against open pull requests was checked with the sibling checkouts of the brief and `roadmaps grep` over all 472 open roadmap pull requests.
- No suspicious instruction was found in the untrusted texts read (the package, the reports, the suppliers' READMEs and Lean files).

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope, statuses, notions of earlier parts, conventions (the opening paragraphs) | Summary, How to read the build, Conventions (scales, constants, bit language, grades, maps, values, classes, numbering, reading the library, routes) | reworded; the statuses T1/T2 and "proved in the collection's Lean development" are carried as each section's "Proved in OAI26lib at …" or "Defined in OAI26lib at …" line and its "Route detail" line |
| §1 grades; (GA): (a) growth, (b) rules, (c) (GA) holds | 1.1 (a), 1.2 (b), 1.3 (c); Lean `gradedArithmeticAt_of_isCubicBudget` | same; stated for cubic budgets, which include the budgets, with the filed form for budgets kept beside it; (c) "(GA) holds" is stated in README 1.3 and follows in one step from the cubic theorem in the Lean |
| §2 the separator tests: (a) presentations, (b)(i)–(xi) | 2.1 (Lean `Presentation.env`), 2.2 | same grades and cost 5k + 24; stated at cubic budgets with the filed form "given (GA), at every budget" |
| §3 (a) cheap lemma, (b) mesoscopic budget, (c) (MS) given (GA) | 3.1, 3.2, 3.3 (Lean `msClass_of_gaClass`); budgets M1–M8 in 0.1 | same |
| §4 socket charges (a), (b), (c) | 4.1, 4.2, 4.3 | same; (a) and (c) for every set of keys, the filed case included; the filed random Check is carried as exhaustive enumerations |
| §5 (a) neat, regular, checks; (b) values; (c) soup of a cut; (d)(i)–(iii) | 5.1, 5.2, 5.3, 5.4 (Lean `Loom.Neat`, `Loom.Regular`, `Loom.soupOfCut`, `Loom.value_soupOfCut`, `Loom.smallA_soupOfCut`); L1, L2 in 0.2 | same; 5.2 adds the sharp cross/2 + 1 beside the filed cross + 1; 5.3–5.4 for every separator scheme with the filed constants as the named case, and the general bound 5.4(iv) added |
| §6 (a)–(e) buses and deals | 6.1–6.5 | same; ℓ_h = 3L + 2, which gives the filed ℓ_h ≤ 3L + 2, the library's form named in 6.1 |
| §7 theorem, (a) extraction, (b) runs | 7.3, 7.1, 7.2 | same |
| §8 (a) host as slab, (b) regrouping, (c) loom of a compression | 8.1, 8.2, 8.3; A1–A6 in 0.3 | same |
| §9 (a) small buses, (b) fast looms, (c) the loom of a small bus is fast | 9.1, 9.2, 9.3; the 18 inequalities in 0.4 | same; bounds in full, costs an outline, as filed (T1, T2) |
| §10 fast soups from fast regular looms | 10.1; the 11 inequalities in 0.5 | same; value and smallness in full, fastness an outline, as filed |
| §11 compression implies phase A | 11.1 (Lean `phaseA_of_compressionProperty`) | same; in full given the cost clauses of 9.3 and 10.1 |
| Citations of Part I, II, III, IV, V, VII, VIII by lettered ids | NoPatchRuleByDiagonalization §§1.1–1.4, Layer 2, §§2.3, 3.1, 3.3–3.5, 4.1–4.3; NoPatchRuleByDiagonalizationPartII §§4.3, 5.1; NoPatchRuleByDiagonalizationPartIII §§1.2, 2.1, 2.2, 5.1, 6.1, 6.2, 7.1–7.3; NoPatchRuleByDiagonalizationPartIV §§1.3–1.8, 2.1–2.3, 3.3–3.5, 4.2, 4.6, 6.4, 8.1; NoPatchRuleByDiagonalizationPartV §0.1; NoPatchRuleByDiagonalizationPartVII §§0.1, 1.1, 1.3; NoPatchRuleByDiagonalizationPartVIII §0.1 | moved: each filed lettered id follows its text to the numbered section that holds it in those roadmaps (the design's mapping, rechecked against the heads here) |
| ArithmeticTensorPricesPartII §8.1(d) | 11.1; Scope and ownership; contracts | same |
| PlanarPricesInPositiveCharacteristic §1(b)(d_m) | PlanarPricesInPositiveCharacteristic §2.4 (d_m), in 11.1 and Scope and ownership | corrected plain slip (the section number; see Doubts) |
| Part X §10, §§6–8; "Not in this part" | Downstream consumers; Scope and ownership | same |
| "Why it matters": end goals | Summary, first two sentences; the draft pull request body | reworded |

## Beyond the filed text

Carried from the accepted package (not added by this port): Layer 0 as exact theorems at every scale (46 inequalities); the cubic-budget forms of Layers 1–3; socket charges over any set of keys; the sharp count cross(κ)/2 + 1; the soup of a cut for every separator scheme, with the general bound 5.4(iv); 11.2 (phase A given (SR) alone); the added Checks and their exhaustive counts; the Lean statements and the simple definitions they need. Added by this port: no new statement. The Scope paragraph "Statements of the suppliers whose routes are written here" restates, outside the layers, what NoPatchRuleByDiagonalization §§3.5, 4.1, 4.3(b), PlanarPricesInPositiveCharacteristic §§2.2(f), 2.2(g), 2.4 and ArithmeticTensorPricesPartII §8.1(d) say, all read here.

## Doubts about the filed text

- **The slip §1(b)(d_m).** The filed text cites PlanarPricesInPositiveCharacteristic §1(b)(d_m); that roadmap states (d_m) in §2.4. Corrected as a plain slip (carried from the design).
- **The cost of §2(a).** The filed cost 5k + 24 of the environment presentation is looser than the 5k + 21 the rules give; the README keeps 5k + 24 and shows 5k + 21 in the route.
- **The named development.** This port did not open openai/math again. The statuses stay as filed. The accepted review read the declarations named, at commit 25d68c0, for the fifteen sections it sampled, and found them as stated.

No filed statement was found false.


Pull request: #8418 (roadmap/no-patch-rule-by-diagonalization-part-ix at e99fe8b)
