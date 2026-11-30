# Review of HallAlgebraOfFiniteAbelianPGroups (pull request #3344 at 08cbcff)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated result (symmetry, associativity, the two explicit counts, unitriangularity, Steinitz's theorem, Hall polynomials) was recomputed by an independent enumeration of all subgroups of the groups of type λ at p = 2 (|λ| ≤ 5), p = 3 (|λ| ≤ 4) and p = 5 (|λ| ≤ 3), in the indexing of the Lean statements, with no discrepancy, and every locator into the three readable sources supports the statement it is attached to. There are two small corrections and four format notes, none blocking. For the humans who approve: Macdonald's book is cited without locators and was not read, and the descriptions of two of the three outside Lean repositories were not checked.

## C01 — The route of 2.1 proves again an embedding count that ArithmeticStatisticsPartIV §3.3 already states

An implementer who follows the route of 2.1 (README lines 158–168) counts the injective homomorphisms `A_ν → A_λ` anew, although the supplier already has that count as a target. ArithmeticStatisticsPartIV §3.3, "Exact surjection count formula", states `|Sur(A_ξ, A_α)| = ∏_i p^{x_i a_{i+1}} ∏_{j=a_{i+1}}^{a_i−1} (p^{x_i} − p^j)` with `x = ξ'`, `a = α'`, and its route identifies `Sur(X, A)` with `Inj(A, X)` by duality and counts the injections by the same socle argument. With `ξ = λ`, `α = ν` this is the `|Inj(A_ν, A_λ)|` of 2.1, and dividing by the case `λ = ν` gives the displayed product: factor by factor, `∏_{s<b_i−b_{i+1}} (p^{a_i−b_{i+1}} − p^s)/(p^{b_i−b_{i+1}} − p^s)` is the Gaussian coefficient `[a_i − b_{i+1}; b_i − b_{i+1}]_p`. I checked the identity `|Sur(A_λ, A_ν)| / |Sur(A_ν, A_ν)| =` the product of 2.1 exactly for all 110 pairs `ν ⊆ λ` with `|λ| ≤ 5` at p = 2 and all 52 with `|λ| ≤ 4` at p = 3.

The smallest change: in the route of 2.1, replace the derivation of `|Inj(A_ν, A_λ)|` by a citation of that item (and of the automorphism count of the same section for the denominator), add it to the *Needs* line of 2.1, and name the surjection count beside the automorphism count in the first bullet of "Taken from elsewhere" (line 369). The fourth Check of 2.1 can stay as it is.

## C02 — The Examples of Layer 4 call `u_{(1)} u_{(2)}` a product of elementary classes

Line 351 introduces `u_{(1)} u_{(1)} = …` and `u_{(1)} u_{(2)} = u_{(3)} + p u_{(2,1)}` as "Hall's multiplication of elementary classes", but `(2)` is the cyclic group of order p², not an elementary abelian one, and the README uses "elementary" for the classes `u_{(1^r)}` everywhere else. Both identities are correct (I get `u_{(3)} + 2u_{(2,1)}`, `+ 3u_{(2,1)}`, `+ 5u_{(2,1)}` at p = 2, 3, 5) and agree with Schiffmann's Example 2.5. "Two small Hall products" or the like would describe them.

## N01 — Two library names in Layer 3 do not match the supplier contracts

`Nat.Partition.dominates_iff_forall_sum_map_min_le`, used in the route and *Needs* of 3.1, is missing from "From Tau Ceti"; it is in `TauCeti/Combinatorics/Enumerative/Partition/Conjugate.lean`. The Dependencies of Layer 3 (line 312) write `Nat.Partition.ones` for the declaration whose name is `TauCeti.Nat.Partition.ones`, as the contracts have it.

## N02 — `Suggested.lean` reaches two of the Tau Ceti modules it uses only through another module's imports

The file imports `TauCeti.Combinatorics.Young.VerticalStrip` alone, but also uses `TauCeti.Nat.Partition.ones` (`TauCeti/Combinatorics/Enumerative/Partition/Basic.lean`) and `Nat.Partition.Dominates` (`TauCeti/Combinatorics/Enumerative/Partition/Dominance.lean`). Importing those two modules by name would keep the file elaborating if the imports of `VerticalStrip` change.

## N03 — "Degree n" in the route of 3.2 is a weighted degree that the text does not define

The route (lines 286–289) and the second Check of 3.2 put `X_0²` and `X_1` in the same degree, so `X_{r−1}` has weight r. One clause saying so would remove the ambiguity with the ordinary degree of a monomial.

## N04 — The *Needs* lines of 2.1 and 2.2 omit ArithmeticStatisticsPartIV §3.2

Both routes use Gaussian coefficients as subspace counts, and the supplier contracts say §3.2 is "used in the routes of 2.1, 2.2 and 4.1", but only the *Needs* of 4.1 and the Dependencies of Layer 2 name it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 symmetry, `hallNumber_comm` | all λ, all (μ, ν): p=2 \|λ\|≤5; p=3 \|λ\|≤4; p=5 \|λ\|≤3 | 131 + 57 + 23 pairs equal; `G^{(2,1)}_{(2)(1)} = G^{(2,1)}_{(1)(2)}` = 2, 3, 5 | holds | none |
| 1.1 without `[Finite G]` | G = ℤ, A = ZMod 2, B = ℤ | left 1 (only 2ℤ), right 0 (ℤ has no subgroup of order 2) | hypothesis needed; Check true | none |
| Convention: second index cotype, third type | same ℤ instance; V line 1090 | `hallNumber ℤ (ZMod 2) ℤ = 1`, swapped model gives 0; source: type ν, cotype μ for `g^λ_{μν}` | pinned | none |
| 1.2 associativity, `hallCoeff_assoc` | all (λ, μ, ν, ρ) with \|μ\|+\|ν\|+\|ρ\| ≤ N, λ of any size ≤ N | 3686 (p=2, N=5), 1032 (p=3, N=4), 245 (p=5, N=3) equalities; flags in 𝔽_p³: 21, 52, 186 both sides | holds | none |
| 1.2 at p = 1 (prime needed) | μ=(2), ν=ρ=∅ | every Hall number 1; left = #partitions of 2 = 2, right = #partitions of 0 = 1 | false at p=1; Check true | none |
| 2.1 `card_addSubgroup_of_type`, Lean indexing (colLen j, ℕ-subtraction, range rowLen 0) | all ν ⊆ λ | 110 + 52 + 22 cases equal; λ=(2,1): 1, p+1, p, 1, 1; `[4;2]_p` = 35, 130 | holds | none |
| 2.1 without `ν ⊆ λ` | λ=(1), ν=(2) | product 1, count 0 | hypothesis needed; Check true | none |
| 2.1 route, embedding count | λ=ν=(2,1) | `(p−1)p²·(p²−p)` = 8, 108 = `\|Aut\|` at p = 2, 3; ratio to supplier's surjection formula exact in 162 cases | holds | C01 |
| 2.2 `hallCoeff_columnClass`, formula | all vertical strips with \|λ\|=\|μ\|+m | 74 + 38 + 18 cases equal; `(1,1)/(1)`: p+1; `(2,1)/(2)`: p; `(2,1)/(1,1)`: 1; m=0: 1 | holds | none |
| 2.2 vanishing clause | every other (λ, μ, m) | 2092 + 682 + 178 cases, all 0; `G^{(2,2)}_{(2)(1,1)}` = 0 | holds | none |
| `partitionN`, exponent in ℤ | (1,1): 1; (2,1): 1; (1^m): m(m−1)/2; m=0: `0·(0−1)/2 = 0` in ℕ | exponent ≥ 0 in all 130 nonzero cases | no junk value | none |
| `IsVerticalStrip λ μ` argument order | pin: `∀ i, ν.rowLen i ≤ μ.rowLen i ∧ μ.rowLen i ≤ ν.rowLen i + 1`, larger first | Lean passes λ first; reversed order fails `(1,1)/(1)` | matches README | none |
| 3.1 `elementaryProduct_unitriangular` | every λ: 19 + 12 + 7 classes | coefficient of `u_λ` = 1; support of size \|λ\|, dominated by λ; `e_{(2)}`: 1, p+1; `e_{(2,1)}`: 1, p²+p+1 = 7, 13, 31 | holds | none |
| Dominance direction | `e_{(2)}` has `u_{(1,1)}` with coefficient 3 | (2) dominates (1,1), not conversely; pin: `μ.Dominates ν` is partial sums of μ ≥ those of ν | `A.2.Dominates B.2` correct | none |
| 3.2 `steinitzMap_bijective_mul` | degrees ≤ 5 (p=2), ≤ 4 (p=3) | matrices unitriangular, determinant 1; `u_{(1)}u_{(1,1)} = u_{(1,1)}u_{(1)}` = `u_{(2,1)} + 7u_{(1,1,1)}` at p=2 | holds | N03 |
| 4.1 `existsUnique_hallPolynomial` | the six polynomials of the Check at p = 2, 3, 5 | t+1: 3, 4, 6; t: 2, 3, 5; 1; t²+t: 6, 12, 30; t²: 4, 9; 1 | agree | none |
| 4.1 with \|λ\| ≠ \|μ\|+\|ν\| | order count | all values 0, g = 0 unique | not vacuous, true | none |
| Layer 4 Examples | `u_{(1)}u_{(2)}` | `u_{(3)} + p·u_{(2,1)}`: 2, 3, 5 | true; label wrong | C02 |
| Empty partition | λ = ∅ in 2.1, 3.1 | empty product 1 = one subgroup; `e_∅ = u_∅`, `Nat.Partition 0` subsingleton | holds | none |

- Source locators checked against the text: 11 (S lines 299, 1300–1370, 1389–1392, 1411–1451, 1466–1499, 1626–1635; TT lines 68–89; V lines 1079–1106), all supporting the statement cited.
- Library declarations opened at the pin: `YoungDiagram.IsVerticalStrip` (`TauCeti/Combinatorics/Young/VerticalStrip.lean:69`), `Nat.Partition.Dominates` (`.../Partition/Dominance.lean:70`), `Nat.Partition.dominates_iff_forall_sum_map_min_le` (`.../Partition/Conjugate.lean:241`), `TauCeti.Nat.Partition.ones` (`.../Partition/Basic.lean:50`), `Nat.Partition.indiscrete` (`Mathlib/Combinatorics/Enumerative/Partition/Basic.lean:159`), `YoungDiagram.ofPartition` (`.../Partition/YoungDiagram.lean:36`), `rowLen`, `colLen` (`Mathlib/Combinatorics/Young/YoungDiagram.lean:278, 326`), `AddChar.card_eq`, `zmodAddEquiv`, `doubleDualEquiv` (`Mathlib/Analysis/Fourier/FiniteAbelian/PontryaginDuality.lean:105, 116, 178`), `AddCommGroup.equiv_directSum_zmod_of_finite` (`Mathlib/GroupTheory/FiniteAbelian/Basic.lean:135`). Neither library has Hall numbers, a Gaussian binomial or `FinAbPGroupClass`.
- Cross-roadmap citations resolved on main: ArithmeticStatisticsPartIV §3.2 and §3.3 (the two copied definitions are identical to its `Suggested.lean` lines 36–40, in a different namespace); CountingBundlesAndHallAlgebrasOfCurves Layer 3; IntegralRepresentationsOfGeneralLinearGroups Layer 4; FiniteReductiveGroups scope (line 2366); SmoothRepresentationsOfLocalGroups (Hall–Littlewood polynomials).
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `TauCetiRoadmap/HallAlgebraOfFiniteAbelianPGroups/Suggested.lean`: seven `sorry` warnings, nothing else. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`): none of the seven theorems closes. Elaborated signatures compared with the README: same hypotheses, no binder lost. All headline theorems of the README are stated; none is forced through a stand-in.
- Pull request text read against the head: no sentence contradicted (18 declarations, 7 theorems, 11 definitions, one Tau Ceti import, the suppliers named).

Overlap check: read ArithmeticStatisticsPartIV, CountingBundlesAndHallAlgebrasOfCurves, SchurWeyl, NonintersectingPathsAndLGV, L1MetricsAndTheCutCone, DeligneLusztigTheory; nothing shared (ArithmeticStatisticsPartIV owns the classes, the automorphism count and the surjection count, which this roadmap cites or should cite, see C01).

Source independence: 16 passages compared with 3 sources, none shared (routes of 1.1, 2.2, 3.1 and 4.1 use the ideas of S in different words); largest share S, 8 of 11 locators; contents compared with S: independent (Layer 1 draws on Lecture 1 and §2.3, Layer 2 on §2.2 and TT, Layers 3 and 4 both on §2.3; the order is forced by the *Needs* of 3.1 and 4.1). Macdonald [M] could not be read.

Research link: Hall polynomials are the structure constants of the spherical Hecke ring of GL_n(ℚ_p) used by Venkateswaran (2014, V §4); the classical Hall algebra is the first example in Schiffmann's lectures (2009) on Hall algebras of quivers and curves; rests on V, S and the README's scope section.

## Not verifiable

- Macdonald [M]: no legal copy read. The three places that lean on it carry no locator: "as in Macdonald" (Conventions; the convention itself is confirmed by V line 1090), "the form at `p⁻¹` is Macdonald's" (2.2; the formula itself is confirmed by computation), and the statements listed under "Not treated here".
- The descriptions of `lean-pool` and `atlas-lean` under "Prior formalization" were not checked. The description of `alpoge-rh-replay` was checked once against the named file (complex functions on similarity classes, a `CommRing` instance, no `sorry`, nothing on abelian groups); its licence was not checked.
- Ownership against open pull requests was checked by searching all open heads for Hall numbers, Hall polynomials, the Hall algebra and subgroup counts by type; only the four closest open roadmaps were read in more detail.

## Source issues

- none

## For the human reviewers

- **Licence / not tested.** Macdonald's *Symmetric functions and Hall polynomials* is cited three times in the README without locators and was not read by the author or by this review; no statement of the roadmap depends on it alone.
- **Licence.** The README describes three outside Lean repositories (README lines 394–425) and says nothing is taken from them; the seven Lean statements here share no name or carrier with the one file checked. The stated licences were not verified.
