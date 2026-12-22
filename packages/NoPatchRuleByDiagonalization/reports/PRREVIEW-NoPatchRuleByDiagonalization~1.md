# Review of NoPatchRuleByDiagonalization (pull request #7807 at bc4377d)
**Verdict:** accepted

**Summary.** Accepted. I found no error in the mathematics, the source locators or the supplier citations. The three Lean theorems state what the README states, and they agree with the library's `no_patch`, `diagonal_impossible` and `bal_tab` at commit 25d68c0. There is one small correction (the *Needs:* lines of 3.2 and 4.1 leave out 2.1, which their Checks use) and one format note on the pull request's description; neither blocks. There is one question for the author, and one licence question is left to the human reviewers.

## C01 — The *Needs:* lines of 3.2 and 4.1 omit 2.1, although both sections use it

A scheduler reading these lines could start 3.2 or 4.1 before 2.1. That would leave the implementer of 3.2 without `PortMap.IsDisk` and `PortMap.Connected`, which the Lean `Piece` is built on, and both sections' Checks without the facts they cite:

- The Check "Why s > 0" of 3.2 (line 283) uses the empty map of 2.1(c), as a connected piece for 0 legs that is a disk along the empty list. The *Needs:* line of 3.2 (line 275) lists 1.1 and the suppliers only.
- The Check "b ≥ 1 in (PC)" of 4.1 (line 396) uses the panel with no terminal of 2.1. The *Needs:* line of 4.1 (line 390) lists 1.4 and 2.3.

The fix is to add 2.1 to both *Needs:* lines and to their entries under Dependencies (lines 370 and 457). This creates no cycle, since 2.1 needs only ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.2.

## N01 — One sentence of the description ends in a colon with nothing after it

The paragraph after the summary block ends "the dyadic one and the one modulo every m ≥ 2:", and the next paragraph begins "Roadmap folder …". Either complete the list or end the sentence with a full stop.

## Questions for the author

- The Summary (line 3) and Downstream consumers (line 510) say that the failure reaches the zeros, rank and Ш statements in the dyadic reading "through ArithmeticTensorProductFormula". Which section of that roadmap, or of a planned later part of it, uses the failure? I searched its README at the head of its open pull request. It cites neither this roadmap, nor ArithmeticTensorPricesPartII §8.1, nor the crossing rule. The filed text gives the same chain, so I have not raised this as a correction.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 readings, expansion | modulo 2 vs dyadic; x = 3; J empty | ω(−1): 1/2 vs 0; 2·1 + 1 = 3 dyadic only; 3 ≡ 1 mod 2 only; empty: x = 0 vs m ∣ x | holds; = Flavor.lean | none |
| 1.2 nearness (a), (b)(ii)–(iv) | m = 1, 2, 3, 4; a = b = c = 1 | m = 1: (iv) fails; m = 2: \|1 + 2z\| ≥ 1; m = 4: \|2 − 4z\| ≥ 2; dist(2.6, 3ℤ) = 0.4 | holds; matches `AddCircle.norm_eq` | none |
| 1.3 scales | t = 0; T = f + 1 | t = 0: T^f = 2^(4·10^10000) < 2^T; T = f + 1: T^f ≥ 2^(16609 f) > 2^T | holds; = Scale.exists_large | none |
| 1.4 bit language | {0,…,4}; {0}; z = −1 | 3 digits, invalid words b₂∧(b₁∨b₀); clog 2 1 = 0; all digits of −1 are 1 | holds; `Derivable` = Makes | none |
| 2.1 flows, disks | square in orders 0123, 0213, reversed; repeated dart; non-stub list | areas 2, 0, −2; repeated dart: only flow 0, no open lift; sum along ((v,0)) is a | holds; `area` = Σ_(i<j) wedge | none |
| 2.2 combinatorial maps, minors | α = (01)(23), (02)(13); σ = (0123); empty map; path | χ = 1 − 2 + 3 = 2; χ = 1 − 2 + 1 = 0; empty: n ≠ 0 fails; 2 arcs, 1 edge | holds | none |
| 2.3 cuts | repeated names; K = 0; keys 2,2,0 vs 0,0,2 | 0 ≤ 2 + 2k; K = 0 only on empty map; key-2 block named 0, 1 fails; 0,0,2 is a cut | holds; = Cut | none |
| 3.1(a) pins (Summary lemma) | pin counts C₀ = 0, C₁ = 1; valid μ | dyadic 1/2 vs 0 mod 2; −D ≤ e(μ) ≤ 0 gives one i; 2^(nNL/2) wirings | holds; = val_eq_one_add | none |
| 3.2 patch rule | weight −1 vertex, s = 0; w = 0, 1; weight-2 rule | −1 vs Σ 2^e ≥ 0; mod m: m − 1 empty pieces; (−L+M)w < 0 < Hw | holds; = PatchSpec | C01 |
| 3.3(a) sockets (Summary lemma) | (a,b),(b,a),(c,c)²; (0,0)³,(1,1); lone (a,b) | 2 realisations; 1 + 3 = 4 involutions; none | holds; = bal_tab | none |
| 3.4 compression | r = 0, j = 0; c(τ) = 1, j = −1, −2; one-vertex slab; Δ = ℕ | 1 vs κ(0,0), so l ≥ 0; κ: 1 vs 1, 1/2 vs 0; slab ±1; bundle 0 | holds; = Compression | none |
| 3.5 looms | no marks; empty multiset | no valid μ, value 0; empty multiset weavable, valid at no input | holds; = Loom.Valid | none |
| 4.1 classes (touched by C01) | (PC) at b = 0; (MS) budget; (CS) | b = 0: clauses clash; f(n)^32 = f(n+1); K = 1025^(32768a)(8a+1) from Q = 2a, b = 8a | holds | C01 |
| 4.2 phases, host diagonal | caps A vs B; fast A ⇒ fast B | factor B(10^20 + 10^899); B(1000) ≤ B(30000), B(10^200) ≤ B(10^600) | holds; = Final, Host | none |
| 5.1(a) diagonal (headline) | m = 2, z = 1; every μ ≥ 2 | 1/4 + 1/4 = 1/2 < 1 ≤ \|1 − μz\| | holds; = diagonal_impossible; probe fails | none |
| 5.2 `not_patchRule` (headline) | K = 0, 1; dyadic vs modulo m | K = 0 vacuous, K = 1 satisfiable; ¬PatchRule φ = no_patch for every flavour | holds; probe fails | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ArithmeticTensorPricesPartII §8.1 | yes, at its open head | yes: ε-nearness modulo 2 | |
| 1.2 | PlanarPricesInPositiveCharacteristic §2.1 | yes, at its open head | yes: (iv) and the composition API | |
| 1.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes: scales | |
| 1.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes: derivability, presentations, fastness | |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes: maps, area identity | signed areas, factor 2 |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes: flows, open lifts, panels b ≥ 1 | |
| 2.2 | PlanarMaps §1.1 | yes, main | yes: combinatorial maps, φ = σα | |
| 2.2 | PlanarMaps §1.2 | yes, main | yes: connectedness (n ≠ 0) | |
| 2.2 | LaplacianSpectraAndSpanningTrees §11.3 | yes, main | yes: minor models, connected branch sets | |
| 2.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes: 200(#s + k) arcs, limited maps | |
| 2.3 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes: cuts, distinct names, K ≥ 1 | |
| 3.1 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.1 | yes | yes: soups, hosts; (i), (ii), integrality | |
| 3.2 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §§2.1, 2.3 | yes | yes: patch rule; (v); pieces, masks 2.3(f) | |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes: kits, balance of configurations | |
| 3.4 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.1 | yes | yes: compression; (iii) | |
| 3.5 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.2 | yes | yes: tests on environments | |
| 4.1 | PlanarPricesInPositiveCharacteristic §2.2; ArithmeticTensorPricesPartII §8.1 | yes | yes: (a)–(g) | |
| 4.2 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.4 | yes | yes: (a), (d), (e); (a_m), (d_m), (e_m) | |
| 4.3 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §§2.2, 2.4 | yes | yes: inputs, classes | |
| 5.2 | ArithmeticTensorPricesPartII §8.1; PlanarPricesInPositiveCharacteristic §2.5 | yes | yes: (a)–(e), route step 1; failure at m | |

- Source locators: 16 Locator lines (the 15 sampled sections and 4.1) checked against 20 OAI26lib modules read at 25d68c0, and OAI26 §16 (p. 77). About 60 declarations opened; all match the README's statements.
- Library declarations opened at the pins: Mathlib `AddCircle` (Topology/Instances/AddCircle/Defs.lean), `AddCircle.norm_eq` (Analysis/Normed/Group/AddCircle.lean), `round_le` (Algebra/Order/Round.lean), `norm_add_le` (Analysis/Normed/Group/Basic.lean), `Nat.clog` (Data/Nat/Log.lean); Batteries `Int.testBit`; Tau Ceti `TauCeti.PermutationTriple.IsConnected` (asks n ≠ 0). Tau Ceti has no port maps, soups or patch rule.
- Cross-roadmap citations resolved: 26 *Needs:* citations (table above), on main for PlanarMaps and LaplacianSpectraAndSpanningTrees and at the open heads for the two other suppliers.
- Automatic checks: all passed. Dependency check: `depcheck: 72 roadmaps, 258 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4e3ab09dde15`, with ArithmeticTensorPricesPartII read at its open head.
- Elaboration: `lake env lean` of Suggested.lean gives three `sorry` warnings only (lines 484, 516, 522). `#check @` of 37 declarations matches the README, and no section binder is lost. A one-tactic probe (`simp`, `aesop`, `exact?`) closes none of the three theorems.
- Ownership against open pull requests: checked through the closest-roadmap lists and the open heads of the suppliers. No two `Suggested.lean` files declare these objects, and PlanarPricesInPositiveCharacteristic's states no patch rule.
- Filed text: 13 sections compared; departures: none.
- Fingerprints: no unit of the folder changes; this is a new roadmap, with `core = true` under math.CO.

Downstream use: 5.2 `not_patchRule`, 4 clauses: reading φ → 1.1 `Reading`; PR_φ → 3.2 `PatchRule` (on 2.1 `PortMap.IsDisk`, `PortMap.Connected`, 1.1 `Reading.Expands`, Mathlib `Filter.atTop`); the four inputs → ArithmeticTensorPricesPartII §8.1(a), (c), (d), (e) and PlanarPricesInPositiveCharacteristic §2.4 through 4.3(a); contradiction → 5.1(a).
Downstream use: 5.1(a) `not_hostDiagonal_and_phaseA_and_phaseB`, 4 clauses: HD_φ, PA_φ, PB_φ → 4.2 (values 3.1; smallness and fastness of ArithmeticTensorPricesPartII §8.1, restated); scale beyond both thresholds → 1.3; composing nearness → 1.2(b)(i); final inequality → 1.2(b)(iv).
Downstream use: (I1_φ) for the planned Part V, 3 clauses: hosts and soups at a scale → 3.1 and 1.3; fast host, small and fast soups → 4.2 (Lean `Host.Fast`, `Soup.SmallB`, `Soup.FastB`); equality of values from pin counts → 4.2(b) with 3.1(a).

Overlap check: I read the scopes of PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, BooleanCircuitsAndBitArithmetic, EdgeSeparatorsOfMinorSparseGraphs and RankTestsAndBlockApproximation. The shared objects and their owners:
- the dyadic definitions and inputs: owned by ArithmeticTensorPricesPartII §8.1 and cited here;
- the residue reading, the classes, and the inputs and failure modulo m: owned by PlanarPricesInPositiveCharacteristic §§2.1–2.5 and cited here;
- derivations and presentations: owned by ArithmeticTensorPricesPartII §8.1. BooleanCircuitsAndBitArithmetic, later in the merge order, restates them (its 1.5 and 7.2) and lists this roadmap as their consumer; that is for its own review.

Nothing else is shared.

Source independence: 22 passages compared with 2 sources: the 16 Locator sections against their OAI26lib modules; the docstrings of Map.lean, Disk.lean, PatchSpec.lean, PatchLocal.lean and GrammarKnit.lean against Layer 2, 2.1, 3.2 and 3.3; and OAI26 §16 (OAI26 lines 3579–3594) against Scope and ownership. No wording is shared beyond the standard name "spectral flat(s) over a finite field" (6 words). The largest share is OAI26lib, with 28 of 30 source citations (55 file locators). Contents compared with OAI26lib's folder D: independent. A folder of modules has no chapter order, and the layers follow the *Needs:* lines.

Research link: by the README's Summary and its suppliers, 5.2 is the step of the OpenAI collection's diagonal argument (OAI26lib, FF/NoPatch.lean and D/Final.lean, OpenAI 2026). From it, PlanarPricesInPositiveCharacteristic §3.3 derives that the crossing has no exact resolution modulo m, and from that its planar dual-test prices in characteristic p (§6.3). ArithmeticTensorPricesPartII §8.1 derives from it the failure of the two-error crossing rule.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments …") meets the tests of published mathematics, personal mathematics and fit. Every headline and central notion is carried by openai/math lean/OAI (folder Diagonal, FF/NoPatch.lean), read at 25d68c0. Field: combinatorics of port maps and Boolean circuits, which is mathematics. No cited author matches CBirkbeck.

## Not verifiable

- 1.1 says exactly two proofs of the library's folder D split by the reading (Clip.lean, GrammarExpand.lean). Checking that needs all 76 modules, and I read 22.
- 4.3 says the threshold of `PatchImpliesCompression.stepFlavor` is not made explicit. D/GrammarStep.lean was not read.
- That the library's assembly steps named in 4.1 and 4.3 are free of `sorry`: the library was read as text, not built. FF/NoPatch.lean uses each of them.

## Source issues

- **Error** in OAI26lib at D/SeparatorSpec.lean, module header: the source says the block size K is polynomial in the shrink parameter; it should be exponential, since the library's own term (D/SeparatorConstruction.lean, `HasSeparator.assemblyStep`) is 1025^(32768a)·(8a + 1); affects nothing.
- **Misprint** in OAI26lib at D/Near.lean, module header: the source says nearness approximates modulo even integers; it should be modulo the flavour's modulus, any m ≥ 2 in the residue flavour, as the definition's own docstring says; affects nothing.

## For the human reviewers

- Licence: `Suggested.lean` follows OAI26lib's Lean closely. `Reading` mirrors `Flavor`, `Soup` keeps D/Soup.lean's field names, `Piece` and `PatchRule` follow D/PatchSpec.lean, and the three theorems are `bal_tab`, `diagonal_impossible` and `no_patch`. The openai/math repository is Apache-2.0, with its copyright placeholder unfilled.
