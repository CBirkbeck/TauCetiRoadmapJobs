# Review of PlaneTreesAndDissections (pull request #6060 at 4610b53)
**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route was found false, every supplier citation resolves to a section that states what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections (the unlisted reliance on TransferMatrixMethod's two definitions, a clause about a Tau Ceti implementation that the pin does not have, and the convention of one cited lemma) and three format notes, none blocking. Stanley's EC2, the most cited source, could not be read, which is left to the human reviewers.

## C01 — §§1.1–1.2 state their targets with `freeHull` and `IsVeryPure`, which the Scope section gives to TransferMatrixMethod, while no `*Needs:*` line lists it and the description says nothing depends on it

A reader cannot tell whether the two definitions are this roadmap's or imported. The Scope section (line 600) says "The definitions `freeHull` and `IsVeryPure` here are those of its §§4.1–4.2", and the module docstring of `Suggested.lean` calls them copies of TransferMatrixMethod §§4.1–4.2; I read that roadmap at its open head and its §4.1 and §4.2 do define them, with the same cut-point condition. But the `*Needs:*` lines of §1.1 (line 114) and §1.2 (line 150) cite only §1.1, BienaymeGaltonWatsonTrees and Mathlib, and the pull request's description says of the transfer-matrix method "nothing here depends on either". The prose of §1.2 and of the Conventions states both notions in full, so no target is unsupported.

Either choice is consistent: add `TransferMatrixMethod §§4.1 and 4.2` to the two `*Needs:*` lines and change the description's sentence to say that §§1.1–1.2 take those two definitions from it; or say in the Scope section that the two definitions are stated here (in the Conventions and §1.2) and agree with TransferMatrixMethod §§4.1–4.2, without calling that roadmap their owner.

## C02 — The Conventions say `IsForestCode w r` takes the word first "as Tau Ceti's implementation does", and the pinned Tau Ceti has no such implementation

The clause (line 53) reads as a fact about the library a reader can check. At the pin, `TauCeti/Combinatorics/Tree/Plane/` holds only `Basic.lean` and `Address.lean`, and neither `lukasiewiczPath` nor `IsForestCode` occurs anywhere in the pinned Tau Ceti; the module docstring of `Suggested.lean` says so itself ("which the pinned Tau Ceti does not contain"). BienaymeGaltonWatsonTrees §2.1 writes `IsForestCode r w`. Say in the Conventions what the docstring says: the argument order is that of the Tau Ceti implementation, which is later than the pin.

## C03 — Gessel's Lemmas 4.5.1 and 4.5.2 are cited for §1.1 and §1.3 without saying that they use the reversed code

A reader who opens Gessel §4.5 finds a different statement from the prefix criterion of §1.1: his code lists the children's codes before the parent's letter, and Lemma 4.5.1 (ii) asks that every partial sum from the left be negative, with Lemma 4.5.2 counting the rotations with all partial sums negative. Reversing the word turns these into the statements of §§1.1 and 1.3, so the citation is sound; a clause "in the reversed (children-first) convention" after each of the two citations (lines 112 and 186) would say so.

## N01 — "the open roadmap TransferMatrixMethod" (Summary, line 34; Scope, line 600) describes the state of a pull request; "TransferMatrixMethod" alone stays true.

## N02 — The route of §4.4 derives `L = 1 + tL + tL²` from `Nat.largeSchroder_succ`; the pinned Mathlib already states it as `PowerSeries.largeSchroderSeries_eq_one_add_X_mul_largeSchroderSeries_add_X_mul_largeSchroderSeries_sq` (`Mathlib/RingTheory/PowerSeries/Schroder.lean`), which the route and the list of Mathlib inputs could name.

## N03 — Two docstrings of `Suggested.lean` give an EC2 page without its edition ("Stanley, EC2, p. 32" at line 126, "p. 34" at line 143), while the References say every page is marked with its edition.

## Questions for the author

- §§1.2 and 1.3 give second-edition pages 32, 33 and 36 for Lemmas 5.3.6, 5.3.7 and Theorem 5.3.10, the same pages on which the Axiom labels place this material in the first edition, while Proposition 6.2.1 moves from first-edition p. 170 to second-edition p. 184. Are the §5.3 pages those of the second edition? No copy of either edition could be read legally.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | BienaymeGaltonWatsonTrees §1.1 | yes (main) | yes | plane trees and forests |
| 1.1 | BienaymeGaltonWatsonTrees §1.2 | yes (main) | yes | equivalence with `PlaneTree Unit`, size preserved |
| 1.1 | BienaymeGaltonWatsonTrees §2.1 | yes (main) | yes | degrees, path, `IsForestCode r w`, coding theorem with decoder, any `r` |
| 1.3 | BienaymeGaltonWatsonTrees §2.4 | yes (main) | yes | `w.sum + r = n`, `r ≥ 1`: exactly `r` indices |
| 2.1 | BienaymeGaltonWatsonTrees §§1.1, 2.1 | yes (main) | yes | injectivity and image of `PlaneTree.degrees` |
| 3.1 | BienaymeGaltonWatsonTrees §2.1 | yes (main) | yes | forests ↔ codes |
| 3.1 | FormalLagrangeInversion §4.1 | yes (this head) | yes | existence and uniqueness for every `φ`, commutative ring |
| 3.1 | FormalLagrangeInversion §4.3 | yes (this head) | yes | `n [Xⁿ] fᵏ = k [Xⁿ⁻ᵏ] φⁿ` for `1 ≤ k ≤ n` |
| 3.1 | FormalLagrangeInversion §5.2 | yes (this head) | yes | tree, forest and word expansions, all `k, n ≥ 0` |
| 3.1 | FormalLagrangeInversion §5.3 | yes (this head) | yes | weights in a commutative semiring, all `k, n ≥ 0`, `v.sum + k = n` |
| 3.2 | BienaymeGaltonWatsonTrees §§1.1, 2.1 | yes (main) | yes | root decomposition; codes |
| 3.2 | FormalLagrangeInversion §§4.1, 5.2, 5.3 | yes (this head) | yes | over `R[t]` and `ℕ[t]`; both are covered |
| 3.3 | FormalLagrangeInversion §4.1 | yes (this head) | yes | uniqueness |
| 3.3 | FormalLagrangeInversion §7.1 | yes (this head) | yes | `fussCatalan s n = C(sn+1, n)/(sn+1)`, `C_s = 1 + X C_sˢ` over every commutative ring |
| 4.2 | SymbolicMethodAndCombinatorialClasses §6.1 | yes (main and this head) | yes | `Polygon.IsDiagonal`, `Polygon.Crosses` on `Fin N × Fin N` |
| 4.3 | SymbolicMethodAndCombinatorialClasses §6.1 | yes (main and this head) | yes | `Polygon.IsTriangulation`, maximal noncrossing sets |

Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 tree words, prefix criterion | `[2,0,0]`, `[0,2,0]`, `[2,0]`, `[]` | prefix heights `0,1,0,−1`; `[0]` has `−1`, not `> −1`; `[]` has `0`, not `> 0`; empty: `k = 0` | holds | none |
| 1.1 first visits | `[1,0,2,0,0,0]` | heights `0,0,−1,0,−1,−2,−3`; first visits `2,5,6`; last visit to `−1` at `4` gives `[1,0,2,0]`, prefix `[1,0]` at `−1` | holds | none |
| 1.1 first letter | `j = 0` | `[0] ++ v ∈ B` iff `v = []`; `IsForestCode v 0` fails for `v ≠ []` at `j = 0` | holds | none |
| 1.2 cyclic cuts | `[1,0,0]`; `u=[1], v=[0]`; `{aa}` | rotation by 2 `[0,1,0] ∈ B*`; by 1 `[0,0,1]`, prefix `[0,0]` at `−2`; `[0,1]` prefix `[0]` at `−1` | holds; route's inequality rechecked | none |
| 1.2 `IsVeryPure (finTreeWords M)` | `M = 0`, `k = 0` | `B = ∅`, `B* = {[]}`, no `i < 0` | holds | none |
| 1.3 rotations | `[]`, `[1,0,1,0]`, `[2,0]`, `k = 0` | height `−2`, indices `0, 2`, one word; `k = 0`: left `{[]}`, right all words of height 0 | holds with `w ≠ []`, `k ≥ 1` | none |
| 1.3 `n f = k g` | `n = 3, k = 1`, type (2,0,0) | `g = 3`, `f = 1`, `3·1 = 1·3` | holds | none |
| 2.1 codes | `S={2}, n=5`; `S={1,2}`; `S={1}` | 2 trees; `1,1,2,4,9,21,51`; one path per `n` | holds | none |
| 2.2 step sequences, diagonal paths | `S={2}, n=5, m=3`; `[1,0]`; `n=0`, `m=0` | paths end `(2,2)`; `a − b` = prefix height; step `(0,0) ≠ (0,1)`; both sides empty | holds | none |
| 2.3 bracketings | `n=0, m=1`; `S={2}`; `(xx)(x)` | `count ( + 1 = 0` impossible; 2 and 5 bracketings; one factorization | holds | none |
| 3.1 functional equation, uniqueness | `D=ℕ`, `{0,1,2}`, `{2}` | `1,1,2,5,14`; Motzkin; `T = 0` | holds | none |
| 3.1 Lagrange count | `D={0,1}, k=2, n=3`; `{0,1,2}, n=4`; `k=0`; `k>n`; `n=0` | `3·2 = 2·3`; `4·4 = 16 = [x³](1+x+x²)⁴` (4 + 12); `0 = 0`; no word; `0 = 0` | holds | none |
| 3.2 `u_S`, count | `S={2}, n=5, m=3`; `S=ℕ≥1, n=4`; `n=0` | `5·2 = 10 = C(5,2)`; `t+3t²+t³`; `0 = 0` | holds | none |
| 3.2 `v_S` | `S={2,3,…}`; `S={1,2}`; `S=∅` | `1,1,3,11,45,197`; `1,3,6,10 = C(r+1,2)`; `v = t` | holds under `S ⊆ {2,…}` | none |
| 3.3 one outdegree | `k=3`, `k=1`, `k=0` | `1,1,3,12,55`; `1`; `k=0, j=2`: `1 ≠ fussCatalan 0 2 = 0` | holds for `k ≥ 1` | none |
| 3.3 route | `x C_k(xᵏ)` | `x + x^(k+1) C^k = x(1 + (xC)^k)` | holds | none |
| 4.1 binary trees | `n=2`, `n=3` | words `[2,2,0,0,0]`, `[2,0,2,0,0]`; 5 binary trees against 2 plane trees with 3 vertices | holds | none |
| 4.2 side count | hexagon `{(0,2),(0,4)}`; `N=2` | regions `{0,4,5}`, `{0,2,3,4}`, `{0,1,2}`; `10 = 6+4` | holds | none |
| 4.2 dissection bijection | triangle `S={1,2}`; `S={3}`; `S={1}`; `r=0` | `1,3,6,10`; `1,3,12,55`; none on both sides; none on both sides | holds | none |
| 4.3 triangulations | `N=1,2,3`; `n=0,1,2` | `N=2`: region `{0,1}` has 2, so `N ≥ 3` needed; counts `1,1,2` | holds | none |
| 4.4 all dissections | `N=3,4,5`; Mathlib index | `smallSchroder 2,3,4 = 1,3,11`; `w₂ = 2, w₃ = 6`; `t(1+L)` solves `w² − (1+t)w + 2t = 0` (expanded) | holds | none |

Downstream use: circular decoding (`isVeryPure_treeWords`, `isVeryPure_finTreeWords`), 5 clauses: tree words → §1.1 `treeWords`; `B*` → Conventions `freeHull`; free generation → Mathlib `InformationTheory.IsUniquelyDecodable`; rotation → Mathlib `List.rotate`; cut points → `List.take`, `List.flatten`. Stated in `Suggested.lean`, elaborates.

Downstream use: dissections and trees (`card_sDissections`), 6 clauses: `S` → `Set ℕ`; the `(m+1)`-gon → `Fin (m+1)`, SymbolicMethodAndCombinatorialClasses §6.1; regions with `k+1` sides → §4.2 `Polygon.regionVertices`; two-sided regions → finitely supported `μ`; `r` regions → `Polygon.regionCount`; trees with `m` leaves and `r` internal vertices → §2.1 `sTrees S (m + r) m`. Stated as an equality of cardinalities, as the docstring says.

Downstream use: Lagrange count (`mul_card_degreeForests`), 4 clauses: outdegree set `D` → `Set ℕ`; forests → §3.1 `degreeForests` on `TauCeti.PlaneTree Unit`; words → `Fin n → ℕ`; `∑ w + k = n` without subtraction. Stated, elaborates.

- Source locators checked against the text: 14 in Flajolet–Sedgewick (printed page = page of the file − 16: §I.5.1 pp. 65–66, Prop. I.5 p. 66, Ex. I.13 p. 67, Note I.38 and (70) p. 68, Ex. I.15 and Note I.41 pp. 69–70, §I.5.3 pp. 73–76, Note I.47 pp. 75–76), 3 in Gessel (arXiv:1609.05988v1 lines 1614, 1682, 1693), 1 in EC1 (Prop. 4.7.12, pp. 582–583, lines 26778–26790; §4.7.4 heading line 26679).
- EC2 numbers compared second-hand with the labels of the Axiom files at commit 21382f1: Lemmas 5.3.6, 5.3.7, 5.3.9, Theorem 5.3.10, Proposition 6.2.1 (five parts), 6.2.2, Corollary 6.2.3, Proposition 6.2.4, first-edition pages 30–34 and 170–174: all agree.
- Library declarations opened at the pin: `InformationTheory.IsUniquelyDecodable` (`Mathlib/InformationTheory/Coding/UniquelyDecodable.lean`), `List.rotate_append_length_eq`, `BinaryTree.numLeaves_eq_numNodes_succ`, `BinaryTree.treesOfNumNodesEq_card_eq_catalan`, `DyckWord.card_dyckWord_semilength_eq_catalan`, `Nat.largeSchroder_succ`, `Nat.smallSchroder`, `Nat.two_mul_smallSchroder_succ` (needs `n ≠ 0`), `TauCeti.PlaneTree`, `TauCeti.PlaneTree.size`.
- Cross-roadmap citations resolved: 16 rows above; the four copied definitions of SymbolicMethodAndCombinatorialClasses and FormalLagrangeInversion agree with those roadmaps' `Suggested.lean` character for character.
- Elaboration: `Suggested.lean` elaborates, 35 warnings, all `sorry`. One-tactic probe (`rfl`, `simp`, `simp` with the four word definitions) closes none of the 35 theorems.
- Duplication: nothing of §§1–4 is in the pinned Mathlib or Tau Ceti; FormalLagrangeInversion §7.1 mentions the count of `s`-ary trees only as a prose corollary and its Scope hands plane trees with prescribed outdegrees here; SymbolicMethodAndCombinatorialClasses §6.1 has the numbers `1, 1, 3, 11, 45, 197` only as a Check.
- Overlap check: read TransferMatrixMethod, RandomMappingsAndFunctionalGraphs, PlanarMaps, FormalLagrangeInversion, BienaymeGaltonWatsonTrees, SymbolicMethodAndCombinatorialClasses; `freeHull` and `IsVeryPure` are shared with TransferMatrixMethod, owner TransferMatrixMethod §§4.1–4.2 (C01); plane trees, codes and the cycle lemma: BienaymeGaltonWatsonTrees; polygon diagonals and triangulations: SymbolicMethodAndCombinatorialClasses §6.1; nothing else shared.
- The pull request's text: the table row for this roadmap agrees with the head; the one sentence at odds with it is in C01.

Source independence: 10 passages compared with 4 sources (Flajolet–Sedgewick, Gessel, EC1, the Axiom files' docstrings), none shared; largest share Stanley EC2, 17 of 42 locators; contents compared with EC2: not possible, its text and table of contents could not be read; by its cited numbers the layers do not map onto a run of its sections (Layer 3 draws on §5.4 and §6.2, Layer 4 takes part (vi) of Proposition 6.2.1 away from parts (i)–(v) in Layer 2).

Research link: Layer 1 is the circular-factorization input of Stanley's proof of the count of plane forests by type (EC2 Theorem 5.3.10) and of Raney's proof of Lagrange inversion (Gessel 2016, §4.5); Layers 2–4 are EC2 Proposition 6.2.1 and the Schröder count (Flajolet–Sedgewick 2009, Example I.15). Rests on the README and on Gessel and Flajolet–Sedgewick as read.

Scope: mainstream mathematics — Stanley, Enumerative Combinatorics vol. 2 (Cambridge University Press, 1999; venue from the bibliographies of Flajolet–Sedgewick and Gessel); Flajolet–Sedgewick, Analytic Combinatorics (Cambridge University Press, 2009, from its copyright page); Stanley EC1 (author's version read). Field: combinatorics. No cited manuscript or repository is the pull request author's.

## Not verifiable

- Stanley, EC2, both editions: no legal copy; every EC2 number and page (§§5.3, 5.4, 6.2) is checked only against the Axiom labels, and the second-edition pages not at all.
- Stanley, *Catalan Numbers*, Theorem 1.5.1, p. 8: no legal copy.
- Graham–Knuth–Patashnik, §7.5, pp. 360–363, (7.67): no legal copy.
- Drmota, *Random Trees*, §1.2.7, p. 9: the author's page has a 26-page survey, not the book.
- The References' sentence that no correction in the EC2 supplement changes a statement used here: not checked.

## Source issues

- none

## For the human reviewers

- Not tested: Stanley's EC2 carries 17 of the README's 42 source locators and could not be read; its wording and table of contents were not compared with the roadmap.
- Licence: `Polygon.IsSDissection` represents two-sided regions by a finitely supported multiplicity on chords, as the Axiom formalization (Apache-2.0, cited in the Provenance section) does in `Tree/Dissection/Basic.lean`; no declaration name coincides with one of its eight cited files.
