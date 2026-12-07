# Review of SymbolicMethodAndCombinatorialClasses (pull request #4335 at 4a7d67d)

**Verdict:** needs changes

**Summary.** Needs changes, for two findings. The divisor poset of 1.5 is a second copy of a structure the pinned Tau Ceti already has (`TauCeti.RamificationIndex`), and the Summary's headline `SET(A) = exp A` is statable at the pins but is not in `Suggested.lean`. No stated result was found false: every identity and every numerical Check was recomputed and agrees. There are two small corrections and three format notes; the humans who approve have three points to read (unread sources, the prior formalization, the level of Layers 1 and 6).

## R01 (P2) — The divisor poset of 1.5 is the structure `TauCeti.RamificationIndex` of the pinned Tau Ceti under another name

An implementer following 1.5 would add to the library a second wrapper of `ℕ+` ordered by divisibility, and every later user would have to choose between two copies with no map between them. The Scope says the divisor poset is "Owned here", and the description says no roadmap owns it; neither mentions the library.

At the pinned Tau Ceti, `TauCeti/RingTheory/LaurentSeries/RamificationIndex.lean` declares `structure RamificationIndex` with the single field `toPNat : ℕ+`, the instance `PartialOrder RamificationIndex` with `n ≤ m ↔ n.toPNat ∣ m.toPNat` (`le_iff_dvd`), and `OrderBot` with `⊥ = ⟨1⟩` (`toPNat_bot`). `DivisorPoset` in `Suggested.lean` (the structure, `PartialOrder` and `OrderBot`, lines 159–206) is the same object, field name included. On main, FormalLaurentPuiseux (Conventions, item 9) already uses it as "positive integers ordered by divisibility". What the pin lacks, and 1.5 really adds, is `DecidableEq`, `DecidableLE`, the `LocallyFiniteOrder` instance and the Möbius function `mu_apply`.

The smallest change: cite `TauCeti.RamificationIndex` in "From Tau Ceti" and state 1.5 on it (the `LocallyFiniteOrder` instance and `mu_apply` only). If a neutral name is wanted for combinatorics, say in 1.5 that the target is to rename or alias the existing structure, not to build a second one; and change "Owned here … the divisor poset" and the description's ownership sentence to match.

## R02 (P2) — The headline `SET(A) = exp A` of the Summary is statable at the pins and is not in `Suggested.lean`

The Summary lists, for labelled classes with no object on the empty label set, "`SEQ(A) = 1/(1 − A)`, `SET(A) = exp A` and `CYC(A) = log (1/(1 − A))`". The first and third are `egf_seq` and `egf_cyc`; for the second the file has only `count_set`, the count by block products, and its docstring lists the exponential form among the results "stated there in prose". So the acceptance test never asks for the one labelled translation that needs the exponential formula.

It is statable with what the file already declares. This elaborates against the pins, next to `egf_cyc`:

```lean
theorem egf_set (R : Type*) [CommRing R] [Algebra ℚ R] (hA : A.FiniteSizes)
    (h0 : A.count 0 = 0) :
    A.set.FiniteSizes ∧ A.set.egf R = (PowerSeries.exp R).subst (A.egf R) := by
  sorry
```

The smallest change is to add it (its route is the one 4.3 gives: `count_set`, then ExponentialFormulaAndLabelledStructures 1.1 with `c = A.count`, `c(0) = 0`). `count_set` can stay; it is not a consequence of unfolding (one `simp` with the definitions does not close it, the finiteness of the fibres has to be supplied). The other prose corollaries are corollaries and are not asked for.

## C01 — The compositional formula of 4.5 is the Faà di Bruno formula that the open roadmap BellPolynomialsAndRiordanArrays states as its 5.1, and neither text names the other

4.5 gives `h(n) = ∑_π f(#π) ∏_{B ∈ π} g(#B)` with `egf h = (egf f).subst (egf g)`. BellPolynomialsAndRiordanArrays 5.1 (`TauCetiRoadmap/BellPolynomialsAndRiordanArrays/README.md`, line 533 at its head) states `n! [tⁿ] f(g) = ∑_k k! [tᵏ] f · B_{n,k}(g)` over every commutative ring, with `B_{n,k}` defined (its 4.1) as the sum over the partitions of `Fin n` into `k` blocks of the product of the variables indexed by the block sizes. Summing over `k` gives 4.5. This roadmap is the earlier of the two, so nothing has to move; a line under "Nearby owners" saying that 4.5 is the set-partition form of that statement, and which of the two is the owner, would keep one owner.

## C02 — The description lists ExponentialFormulaAndLabelledStructures as an open pull request this one depends on, and it is on main

"Open PRs: - ExponentialFormulaAndLabelledStructures (#3561), 1.1 … - depends on: #3561" describes an earlier state: the roadmap is on main, with `egf`, `blockProductSum` and `exponential_formula` in its 1.1 as cited (the two copied definitions agree with it verbatim). The text that would be right: list it under "On main" with the other three suppliers and drop the dependency line. The README could then link it as it links the other suppliers.

## N01 — `Suggested.lean` opens with `module` and 25 `public import Mathlib.<submodule>` lines; the house form is the single line `import Mathlib`, then the `TauCeti.*` modules used.

## N02 — The last section of `Suggested.lean`, "Route tools from the pinned libraries", is a header over 49 `#check` lines and no declaration; the pins could stand without a section header, or go with the layer that uses them.

## N03 — The necklace count carries one locator in the README (Flajolet–Sedgewick, (64)–(65), p. 64) and another in the docstring of `card_cycle_length_mul` (Theorem I.1, p. 27); (64)–(65) is the one that states the count. Likewise the displayed formula for `MSET₂` is on p. 83, just before Theorem I.3.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 subset inversion | `f(U) = (#U+1)² + 7[0∈U]` on a 3-set; `g ≡ 1` | `f({0,1,2}) = 23`; sign `(−1)^{#U}` gives `−23`; `g ≡ 1` gives `[T = ∅]` | true | none |
| 1.2 binomial inversion, `egf_mul_egf` | `a ≡ 1`; unsigned inverse; `1 · 1` | `b = 2ⁿ`; unsigned gives `3ⁿ`; product `2ⁿ` vs convolution `n+1` (4 vs 3 at `n = 2`) | true | none |
| 1.3 fixed points | `n = 4` | `1 + 0 + 6 + 8 + 9 = 24`; `n![xⁿ] eˣ/(1−x) = 1, 2, 5, 16, 65` | true | none |
| 1.4 `sum_Iic_eq_iff` | `ℕ` chain; `ℤ`; probe of (⇐) | `μ = 1, −1, 0`; `f(x) = g(x) − g(x−1)`; (⇐) closes in one line from Tau Ceti; (⇒) new, Mathlib needs `OrderBot` | true | none |
| 1.5 `mu_apply` (sampled) | `(2,12)`, `(1,12)`, `(5,30)`, `(3,5)`; `φ` recovery | `1, 0, 1, 0`; `1, 1, 2, 2, 4, 2, 6, 4`; carrier equals `TauCeti.RamificationIndex` | true | R01 |
| 2.1 `exists_mul_mk_eq_iff` (sampled) | Fibonacci; `Q = 1`; `Q = 2 − x`; zero ring; `(1+x)/(1−2x)` | `Q·F = x`; `d = 0`: `P = 0`, `f = 0`; reverse `2x − 1`, product `2, 1, 1, …`; `f(1) − 2f(0) = 1` | true | none |
| 2.2 closed form (sampled) | `Q = (1−x)²`; `d = 0` | reverse `(x−1)²`, constant term `1 ≠ 0`; `f = a + bn`; Tau Ceti lemma needs `Splits`, `coeff 0 ≠ 0`: both hold | true | none |
| 2.3 polynomial case, `P(1)` (sampled) | `3n² − n + 5`; `p = 0`; `2ⁿ`; `nʳ`, `r ≤ 4` | `P = 5 − 8x + 9x²`, `P(1) = 6 = 2!·3`; `0 = 0!·0`; `1, −1, 1, 1, 2, 4`; `P(1) = r!` | true | none |
| 3.1 sum, product | atoms; infinite size class | counts `0,2,0…`; `0,0,2,2,…`; `Nat.card` gives `0`, `FiniteSizes` fails | true | none |
| 3.2 `ogf_seq` (sampled) | one object per size; one object of size 0 | `1, 1, 2, 4, 8, 16`; infinitely many lists of size 0 | true | none |
| 3.3 `MSET`, `PSET` (sampled) | one object per size; two atoms; count `0` factor | `1,1,2,3,5,7,11,15,22`; `1,1,1,2,2,3,4,5,6`; `exp(2 log 1/(1−x)) = ∑(n+1)xⁿ`; `multichoose 0 0 = 1` | true | none |
| 3.4 `two_mul_ogf_sym2` | one object per size; two atoms | `0,0,1,1,2,2,3,3,4`; `3` (ordered `4`, distinct `1`) | true | none |
| 3.5 necklaces, `ogf_cyc` (sampled) | `k = 2, 3`; `n = 0`; `k = 0`; one object per size | `2,3,4,6,8,14,20,36`; `(2187+18)/7 = 315`; `0·1 = 0`; `0 = 0`; `1,2,3,5,7,13,19,35` by enumeration | true | none |
| 4.1 labelled sum, product (sampled) | `U ⋆ U`; `Z ⋆ Z` | `2ⁿ − 2 = 0,0,2,6,14,30,62`; `2` | true | none |
| 4.2 `egf_seq` (sampled) | `U`; `A = 1 + Z` | `1,1,3,13,75,541,4683`; `n!` with `1 − A = −x` not invertible | true | none |
| 4.3 `count_set` (sampled) | `U`, `Z`; one-tactic probe; exp form | Bell `1,1,2,5,15,52,203`; `1`; `simp` leaves the goal open; exp form elaborates | true | R02 |
| 4.4 `egf_cyc` (sampled) | `Z`; `U`; `n = 0`; one block | `(n−1)!`; `0,1,2,6,26,150,1082`; `0` by the nonempty clause; identity is a cycle on `univ` | true | none |
| 4.5 composition | `f(k) = (k−1)!`, `g ≡ 1` | `0,1,2,6,26,150,1082`; `h(0) = f(0)` | true | C01 |
| 5.1 tree classes | `n ≤ 7` | rooted `1,1,2,4,9,20,48`; free `1,1,1,2,3,6,11`; edge `0,1,1,3,6,16,37`; arc `0,1,2,5,12,30,74` | true | none |
| 5.2 Pólya | `n ≤ 14` | `1,1,2,4,9,20,48,115,286,719,1842,4766,12486,32973`; first ten equal `θ_1..θ_10` of the supplier | true | none |
| 5.3 dissymmetry | `n ≤ 7` | both sides `1,2,3,7,15,36,85` | true | none |
| 5.4 Otter (sampled) | `n ≤ 14`; without `T(x²)` | `1,1,1,2,3,6,11,23,47,106,235,551,1301,3159`; `1/2` at `n = 2` | true | none |
| 6.1 triangulations | Lean definitions, `N = 2..7`, brute force | diagonals `0,0,2,5,9,14`; noncrossing sets `1,1,3,11,45,197`; maximal `1,1,2,5,14,42` | true | none |
| 6.2 `card_avoids_231` (sampled) | Lean definition, `n ≤ 7`; consecutive; `1342` | `1,1,2,5,14,42,132,429`; `16`; `23`; `2413` contains, identity avoids | true | none |
| 6.3 tableaux `(n, n)` (sampled) | hooks; `3 × 3` | `(2n)!/((n+1)! n!) = C_n`; `42` | true | none |
| 6.4 Narayana (sampled) | Dyck words `n ≤ 7`; `(0,0)`, `(1,0)`; quadratic | peaks equal `narayana` in every cell; `1`, `0`; `G = 1 + x(G−1+t)G` gives it; `x` for `xt` leaves `1 − t` | true | none |

Downstream use: Otter's formula `2t = 2T − T² + T(x²)`, 5 clauses: free trees → 5.1; rooted trees → 5.1; series → 3.1; `T(x²)` → Mathlib `PowerSeries.subst`, `HasSubst.X_pow`; route → 5.3, 3.4, 3.1.
Downstream use: Pólya's equation, 4 clauses: rooted trees → 5.1; exponent → 3.3 (`polyaExponent`); `exp` → Mathlib `PowerSeries.exp`, `subst`; route → 3.3 (`ogf_mset`), 3.1.
Downstream use: `SET(A) = exp A`, 4 clauses: labelled set class → 4.3; `egf` → ExponentialFormulaAndLabelledStructures 1.1 (on main, copied verbatim); block count → 4.3 (`count_set`); exponential formula with `c(0) = 0` → that roadmap's 1.1. In Lean: absent (R02).

- Source locators checked against the text: 8, all in Flajolet–Sedgewick (Theorem I.1, p. 27, with its hypothesis on size 0; (64)–(65), p. 64; (73), p. 71; Note I.44, (76), p. 72; Theorem I.3, p. 84; Theorem II.1, pp. 103–104; (57), p. 481; Note VII.26, (59), pp. 481–482); all match.
- Library declarations opened at the pins: 16 (Tau Ceti `IncidenceAlgebra.sum_Iic_sum_Iic_mu_mul`, `LinearRecurrence.isSolution_iff_exists_eq_sum_eval_mul_pow`, `PowerSeries.logOf_one_sub_C_mul_X`, `PowerSeries.hasProd_expand`, `TauCeti.standardCount`, `TauCeti.StandardYoungTableau`, `TauCeti.NoncrossingPartition.card_fin_mul_card_parts_eq`, `TauCeti.RamificationIndex`; Mathlib `IncidenceAlgebra.moebius_inversion_bot`, `IncidenceAlgebra.sum_Icc_mu_left`, `Nat.Partition.hasProd_genFun`, `Polynomial.fwdDiff_iter_degree_eq_factorial`, `Equiv.Perm.card_of_cycleType_singleton`, `PowerSeries.logOf_eq`, `PowerSeries.expand_apply`, `PowerSeries.coeff_expand`); all 49 names the file pins elaborate under `#check`.
- Cross-roadmap citations resolved: 20 (4 suppliers on main with their sections; 16 neighbours named in the Scope, on main or at their open heads); none missing.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates against the pins with 30 `sorry` warnings and nothing else; no `set_option`, no sorried data; the elaborated signatures were compared with the README statements, no binder lost.
- Probes on a separate copy of the file: `count_set` not closed by `simp` with the definitions; the (⇐) half of `sum_Iic_eq_iff` closes in one line from Tau Ceti; `egf_set` elaborates.
- Duplication: no other target found in the pinned Mathlib or Tau Ceti (searched for necklaces, Narayana and peaks, triangulations, pattern containment, rectangular diagrams, `ofMonic`, exponential generating functions, the polynomial case).

Overlap check: read ExponentialFormulaAndLabelledStructures, SymmetricFunctions, NonintersectingPathsAndLGV (main) and StirlingLahAndBellNumbers, PartitionFunctionAsymptotics, FormalLagrangeInversion, HadamardProductsAndDFiniteSeries, BellPolynomialsAndRiordanArrays, MobiusFunctionsOfLattices, TransferMatrixMethod (open); shared: the compositional formula with BellPolynomialsAndRiordanArrays 5.1, owner this roadmap as the earlier (C01); nothing else shared.

Source independence: 9 passages compared with 1 source (flajolet-sedgewick), none shared (longest common run 7 words, forced phrases); largest share flajolet-sedgewick, 20 of 57 locators; contents compared with flajolet-sedgewick: independent (Layers 3 and 4 touch its Chapters I and II, Layers 1, 2, 5, 6 have no counterpart run); Stanley's three books, Bergeron–Labelle–Leroux, Aigner, Graham–Knuth–Patashnik and Kauers–Paule could not be read.

Research link: Layers 3–5 are the exact translations (Flajolet–Sedgewick 2009, Theorems I.1 and II.1; Otter's formula, their (57)) from which the singularity analysis of tree classes in their §VII.5 starts; the README's "Beyond this roadmap" names that asymptotic theory as the continuation. Rests on the README and on flajolet-sedgewick as read.

## Not verifiable

- Stanley, *Enumerative Combinatorics 1* (Example 3.8.4; Theorem 4.1.1; Example 4.1.3; Corollary 4.3.1 and the remark after it; all of Layer 1): no legal copy found (publisher paywalled; the copy on the author's host was refused because its address names no author).
- Stanley, *Enumerative Combinatorics 2*, 2nd ed. (Proposition 5.1.1, Theorem 5.1.4): no legal copy found.
- Stanley, *Catalan Numbers* (Theorem 1.5.1; items 1, 116, 168; A46): publisher page only.
- Bergeron–Labelle–Leroux §4.1 ((3b), (5), Theorem 1): publisher page only.
- Kauers–Paule, Theorem 4.3: paywalled, uncertified.
- Aigner; Graham–Knuth–Patashnik (7.75): not in the sample, not fetched.

Automatic checks set aside as false positives: a Mathlib declaration whose name ends in an apostrophe (`PowerSeries.coeff_subst'`, cited in 4.4 and pinned in the Lean file) was read as a name of this roadmap's own that the Lean file fails to declare.

## Source issues

- **Misprint** in flajolet-sedgewick at Note VII.26, (59), printed p. 481: the source says vertex-pointed plus edge-pointed trees correspond to unrooted trees plus ordered pairs of unrooted trees; it should be unrooted trees plus ordered pairs of rooted trees (sizes 4: 7 against 5); affects nothing.
- **Misprint** in flajolet-sedgewick at Note VII.26, printed p. 481: the source says edge-pointed unlabelled trees are sets of two rooted trees; it should be multisets of two, the halves may be isomorphic, as (57) requires; affects nothing.

## For the human reviewers

- Not tested: wording and page numbers against Stanley's *Enumerative Combinatorics 1* and *2* and *Catalan Numbers*, Bergeron–Labelle–Leroux, Aigner, Graham–Knuth–Patashnik, Kauers–Paule (37 of 57 locators); no legal copy was readable. Flajolet–Sedgewick, the largest share, was read.
- Licence: the README's "Prior formalization" section says most headlines are proved in the author's lean-COMB (Apache-2.0, commit 8341dcc) under matching names (`sum_choose_eq_iff`, `standardCount_rect_two`, …); that repository was not opened in this review.
- Scope: Layer 6 cites items 1, 116, 168 and A46 of the problem lists of Stanley's *Catalan Numbers*; Layers 1 and 2 are textbook material of *Enumerative Combinatorics 1*, Chapters 2–4. Layers 3–5 follow refereed monographs.
