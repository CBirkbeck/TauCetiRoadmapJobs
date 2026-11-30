# Review of PeckOrdersAndGaussianUnimodality (pull request #3326 at 873bcac)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired, and every statement, proof route, formula and Check that I recomputed at this head is true, including the completed strongly Sperner route of 2.2, the sl₂ argument of 3.2, the operators of 4.3 (recomputed exactly for `L(m, n)` with `m, n ≤ 4`) and all listed Gaussian coefficients. There are four small corrections and three format notes, none blocking; the main one is that the pinned Tau Ceti already has the commutation formula and the dimension symmetry that the outline of 3.2 derives by hand. The primary papers of Stanley (1980) and Proctor (1982) are behind paywalls and were not read; that is left to the human reviewers.

## C01 — The converse that [Pr82a, Theorem 1] proves is not the converse of 3.3 as stated here

In 3.3 (line 129) the criterion is cited as "[Pr82a, Theorem 1], which also proves the converse". A reader takes this to mean that every Peck order carries a Proctor structure in this roadmap's sense, with `D` order-lowering. In the statement the README points to ([Len14], Definition 3.2 and Theorem 3.3, its text lines 185–206), only the raising operator respects the covering relation; the lowering operator is only required to send level `i` into the span of level `i − 1`. So the equivalence quoted there is for a wider class of pairs than the Proctor structures of the Conventions, and the converse with an order-lowering `D` is not what is cited. The direction 3.3 states is unaffected, since an order-lowering `D` is in particular level-lowering.

The smallest change: "which also proves a converse, for lowering operators that need only lower the grade by one".

## C02 — The outline of 3.2 derives by hand two facts the pinned Tau Ceti already proves

3.2 has "*Needs:* nothing earlier in this roadmap" and the supplier contracts have no Tau Ceti subsection, so an implementer would prove again:

- the commutation formula `f eʲ = eʲ f − j e^{j−1}(h + j − 1)`: this is `TauCeti.Sl2.f_mul_e_pow_succ` (`TauCeti/Algebra/Lie/Sl2/Associative.lean`, line 130 at the pin), stated in an arbitrary ring with ring commutators as hypotheses, exactly the form of 3.2, with `j = n + 1`;
- the equality of the dimensions of the `k`- and `(−k)`-eigenspaces: this is `TauCeti.finrank_eigenspace_toEnd_neg` (`TauCeti/Algebra/Lie/Sl2/WeightMultiplicity.lean`, line 167), for an `IsSl2Triple` acting on a finite-dimensional Lie module over a field of characteristic zero.

The same folder has one-step statements (`IsSl2Triple.disjoint_ker_toEnd_e_eigenspace` and `IsSl2Triple.map_toEnd_e_eigenspace`, `Sl2/EigenspaceMap.lean`, lines 90 and 188). None of them is the bijectivity of `e^k` from the `(−k)`- to the `k`-eigenspace, so 3.2 stays a target. Add a `### From Tau Ceti` subsection naming these, and list them on the `*Needs:*` line of 3.2.

## C03 — [Ek18, §3] does not contain the operators it is cited for

In 4.3 (line 180): "Explicit raising and lowering operators of this kind on `L(m, n)` are the linear-algebra proof of [Pr82b] (see the account in [Ek18, §3])". Section 3 of Ek's paper (its text, lines 241–244) says in two sentences that Proctor gave the first elementary proof in 1982, by describing the coefficients as partitions in a box and finishing with linear algebra; it mentions no raising or lowering operator, and the reference list's "secondary account of [Pr82b]" promises more than is there. A reader who follows the pointer to check the coefficients finds nothing to check them against. Cite [Ek18, §3] only for the attribution of the linear-algebra proof to Proctor, and give a page of [Pr82b] for the operators.

## C04 — 3.4 and 3.5 cite no source, and [Pr82b] is cited without a page

The product construction (3.4) and the chain structure (3.5) carry no reference at all, and the two citations of [Pr82b] (4.3, 4.4) give no page or section. The statements themselves were recomputed and are correct; a locator at each claim would let a reader compare hypotheses.

## N01 — The summary's sl₂-triple needs `H ≠ 0`

"Then `(H, U, D)` is an sl₂-triple" (line 14) holds for Mathlib's `IsSl2Triple` only when `H_R ≠ 0`, as 3.1 says; `H_R = 0` when every element has grade `R/2`. A clause "when `H ≠ 0`" in the summary would make the two agree.

## N02 — The first step of the strongly Sperner route uses 2.1 at `i = j`

For `k = 1` and `R` even, `c = R − c`, and 2.1 is stated for `i < j`. The chains are then the singletons of level `c`; a clause saying so closes the case.

## N03 — One line of `Suggested.lean` exceeds 100 characters

Line 55 (the body of `levelSpan`) has 102.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Definition, index `(R+1−j)/2` | `R = 2r`, `j = 1..4`; `R = 2r+1`, `j = 1..3`; `k = 0` | `r, r−1, r−1, r−2`; `r, r, r−1`; empty sum forces `s = ∅` | sound | none |
| 1.2 Sperner property and Checks | clause 4 at `k = 1`; two-element chain; levels `2, 1, 2` | bound `N_{R/2}`; bounds 1 and 2 hold; `N₀ = 2 > N₁ = 1` | true | none |
| 2.1 Disjoint chains | Cauchy–Binet on product of level matrices; `j = i + 1` | nonzero `Nᵢ × Nᵢ` minor gives `Nᵢ` perfect matchings between chosen subsets; reduces to [St13, Lemma 4.5] | true | none |
| 2.1 Check (seven elements) | `U² e_{a₁}`; family of 6; two largest levels | `U e_{b₁} = 0`; only 3-chain `a₂ < b₂ < c₂` avoided; `3 + 2 = 5 < 6` | true, not Peck | none |
| 2.2 Stanley's criterion (headline) | `c = (R+1−k)/2` both parities; `R = 2`, `k = 2, 3`; `k = 1`, `R` even | `c + k − 1 = R − c` or `R − c − 1`; sums `N₁+N₀`, `N₁+2N₀`; `c = R − c` | true; route closes | N02 |
| 3.1 sl₂ relations | `U e_x`, `D e_x` at grade `g` | `(2(g+1)−R) − (2g−R) = 2`; `−2`; Mathlib fields `h ≠ 0`, `⁅e,f⁆ = h`, `⁅h,e⁆ = 2•e`, `⁅h,f⁆ = −(2•f)` | true | N01 |
| 3.2 Bijectivity (headline) | formula at `j = 1`, inductive step; `(−h, f, e)`; `k = 0` | `ef − h`; `(h+j−1)e = e(h+j+1)` gives `(j+1)eʲ(h+j)`; relations `2f`, `−2e`, `−h`; identity | true | C02 |
| 3.3 Proctor's criterion (headline) | element of grade `g > R`; one point of grade `g` | level `R − g < 0` empty, so impossible; forces `R = 2g`, Peck | true | C01 |
| 3.4 Products | commutator on `e_{(a,b)}` | `(2 grade a − R) + (2 grade b − S)`; cross terms commute | true | C04 |
| 3.5 Chains | general `v`; `t = 2` | `v(t−v+1) − (v+1)(t−v) = 2v − t`; weights `2, 2`; `−2, 0, 2` | true | C04 |
| 4.1 Young's lattice | `L(1, n)`, `L(m, 1)`, `m = 0` | `n + 1` and `m + 1` element chains; one point of rank 0 | true | none |
| 4.2 Rank-generating function (headline) | all `m, n ≤ 4`; `[m m]`; recursion `N = m+n`, `K = m` | rank numbers equal coefficients in all 25 cases; `[m m] = 1`; split `λ_m = 0` or shift by `m` | true | none |
| 4.3 sl₂ structure (headline) | all `m, n ≤ 4`, exact; `m = 1`; `L(2,2)` at `∅` | `UD − DU = diag(2|λ| − mn)` in all 25 cases; `c(n−c+1)`; `4`, `−4` | true | C03 |
| 4.4 `L(m, n)` is Peck (headline) | from 4.3 and 3.3 | total rank `mn`; [St13, Cor. 6.10] gives the three weaker properties | true | none |
| 4.5 Sylvester (headline) | `[4 2]`, `[7 3]`, `[6 3]`, `[8 4]` | `1,1,2,1,1`; `1,1,2,3,4,4,5,4,4,3,2,1,1`; `1,1,2,3,3,3,3,2,1,1`; `1,1,2,3,5,5,7,7,8,…` (sum 70) | true | none |
| `gaussianPolynomial` stand-in | recursion against the supplier's §3.2 | `[n 0] = 1`, `[0 k+1] = 0`, `[n+1 k+1] = [n k] + t^{k+1}[n k+1]` on both sides | same | none |

- Previous findings: R01 repaired (2.1 now reads "If `U^{j−i}` restricted to `V_i → V_j` is injective, there are `Nᵢ` pairwise disjoint saturated chains", and 2.2 writes the route out); R02 repaired (`gradeOp` has `map_add' := by intros; ext; simp [mul_add]`, no instance is declared for `YoungBox`); R03 repaired (the change outside the folder is empty).
- Source locators checked against the text: 7 of 9. St13 Lemma 4.5 (line 1263), Proposition 6.2 (line 2073), Theorem 6.6 (line 2292), Corollary 6.10 and the remark after it (lines 2414–2428); Len14 Theorem 3.3 (line 206); Ek18 §3 (lines 241–244, see C03). Not read: St80 Lemma 1.1, Pr82a Theorem 1.
- Library declarations opened at the pin: `Prod.mk_covBy_mk_iff` (`Mathlib/Order/Cover.lean:624`), `LieRing.ofAssociativeRing` and `LieRing.of_associative_ring_bracket` (`Mathlib/Algebra/Lie/OfAssociative.lean:47, 54`), `IsSl2Triple` and `IsSl2Triple.HasPrimitiveVectorWith` (`Mathlib/Algebra/Lie/Sl2.lean:38, 79`), `TauCeti.Sl2.f_mul_e_pow_succ` (`TauCeti/Algebra/Lie/Sl2/Associative.lean:130`), `TauCeti.finrank_eigenspace_toEnd_neg` (`TauCeti/Algebra/Lie/Sl2/WeightMultiplicity.lean:167`), `IsSl2Triple.disjoint_ker_toEnd_e_eigenspace` and `IsSl2Triple.map_toEnd_e_eigenspace` (`TauCeti/Algebra/Lie/Sl2/EigenspaceMap.lean:90, 188`). No Peck, Sperner-for-graded-orders or Gaussian-polynomial object, and no `GradeOrder ℕ` instance on `Fin n` or on products, at the pins.
- Cross-roadmap citations resolved: 2 (*Arithmetic statistics, Part IV* §3.2 on main: polynomial in `ℕ[t]`, successor recursion, symmetry, value at 1; *Symmetric chain decompositions* at its open head: scope leaves `L(m, n)` and the linear-algebraic proofs to others).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line; the roadmap stands after its one supplier in the merge order.
- Automatic checks: all passed on this head. Elaboration: `Suggested.lean` elaborates at the pins with 10 `sorry` warnings and nothing else. The 18 elaborated signatures were compared with the README; the six lost binders are unused `[Fintype α]`, `[DecidableEq α]` or `[GradeOrder ℕ α]` on definitions whose bodies do not need them; nothing changes.
- One-tactic probe on a copy of the file (`rfl`, `simp`, `infer_instance`, `simp_all`): none of the 10 sorried theorems closes. `IsPeck.card_le_of_isAntichain` is marked in its docstring as a sanity check of the index.
- Headlines: Stanley's criterion, Proctor's criterion, the bijectivity theorem, the rank numbers, the sl₂ structure and Peck property of `L(m, n)` and both halves of Sylvester's theorem are stated; the product and chain structures are named in the module docstring as not stated, with the missing instances.
- Pull request text: agrees with the head (a new roadmap, one supplier, no change outside the folder).

Overlap check: read SymmetricChainDecompositions, ArithmeticStatisticsPartIV, QuantumEnvelopingAlgebras; nothing shared (the Gaussian polynomial is owned by ArithmeticStatisticsPartIV §3.2 and cited; SymmetricChainDecompositions owns the grading on `(i : ι) → Fin (t i + 1)` and the chain-decomposition proofs, and declares no Peck predicate, no grading on `α × β` or `Fin (t + 1)`, and no `L(m, n)`).

Source independence: 8 passages compared with 3 sources (St13, Len14, Ek18), none shared; largest share St13, 5 of 9 locators; contents compared with St13: independent (its Chapters 4 and 6 treat the Boolean algebra and reach `L(m, n)` through group quotients; it has no Peck, Stanley-criterion or sl₂ layer, and its proof of Theorem 6.6 splits on the first row where 4.2 splits on the last part). St80, Pr82a and Pr82b could not be read.

Research link: The headline targets are Stanley's linear-algebraic criterion (Stanley, 1980) and Proctor's sl₂ criterion (Proctor, 1982), with Sylvester's 1878 unimodality theorem as application; Lenart (2014, §3) places sl₂-posets in combinatorial representation theory beside differential posets and crystals. Rests on the README's references and on Len14 §3.

## Not verifiable

- [St80, Lemma 1.1]: the journal copy is behind a paywall (the publisher's page refuses the request); 2.2 was checked mathematically, not against the text.
- [Pr82a, Theorem 1]: paywalled; checked only through its restatement in [Len14, Theorem 3.3].
- [Pr82b]: paywalled and cited without a page; the operators of 4.3 were checked by computation, not against the text.
- Sylvester (1878) and Engel's book: cited as general references without locators; not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Stanley 1980 and both Proctor 1982 papers (the primary sources of Layers 2 and 3 and of 4.3) could not be read; wording was compared only with St13, Len14 and Ek18.
- **Licence.** The description says the roadmap and `Suggested.lean` were drafted with an AI model under the author's direction; no public formalisation resembling the Lean statements was found in the pinned libraries or the roadmaps searched.
