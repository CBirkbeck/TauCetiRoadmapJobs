# Review of MatricesOverFiniteFields (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons: the proof route of the injective-map count in §3.1 places the summands in the wrong order and fails as written (the stated formula is correct), and the identity of successive Durfee squares of §3.2 is claimed as owned here although ArithmeticStatisticsPartIV §3.3 on main already states it at `q = 1/p` with the same proof. Every stated count and identity that was recomputed in small cases holds, the file elaborates with `sorry` as the only warning, and the correction of Corollary 1.10.11(a) is right. There are five small corrections and two format notes, none blocking; two questions are left for the human reviewers (a single-source scope, and the relation to the Axiom formalization).

## R01 (P2) — The injective-map count of §3.1 is obtained by placing the summands in order of decreasing exponent, not increasing as the route says

An implementer who follows "by adding the summands in order of increasing exponent" (§3.1, line 394) cannot reach the stated product, because with that order the number of ways to add the next summand depends on the choices already made. Take `e = (1, 2)` and `W = ℤ/2 × ℤ/4` (`Q = 2`, `T_1 = 4`, `T_2 = 8`). The formula gives `(4 − 2·1)(8 − 1·4) = 8`, the correct number of injective maps. Placing `ℤ/2` first there are 3 choices, not `T_1 − Q·T_0 = 2`, and the generator of `ℤ/4` then has 0 choices when the first image is `(0, 2)` and 4 otherwise: the total is 8, but it is not a product of the stated factors.

The factor `T_k − Q^(#{i : e_i > k} + j) T_(k−1)` itself says which order is meant: the excluded subspace is spanned by the socle vectors of the summands with exponent greater than k and of j summands with exponent k, so those are placed first. In that order the socle vectors already chosen lie in `f^(k−1) W[f^k]`, which is what makes the count `T_k − Q^s T_(k−1)` independent of the choices. Stanley's proof of Theorem 1.10.7 (EC1 pp. 95–97), cited as the source, also starts from the largest exponent. The repair is one word: "in order of decreasing exponent".

## R02 (P2) — The identity of successive Durfee squares has two owners: §3.2 here and ArithmeticStatisticsPartIV §3.3 on main

§3.2 proves Stanley's (1.111) by the decomposition into successive Durfee squares, and Scope and ownership says this roadmap owns "the identity of successive Durfee squares" (line 595), while leaving to ArithmeticStatisticsPartIV §3.3 only "Hall's identity at `q = 1/p`". But the item "Hall partition identity" of ArithmeticStatisticsPartIV §3.3 states exactly this identity at `q = 1/p` (the generating function of partitions with largest part n equals `Σ_(μ ⊢ n) q^(Σ μ_i²) ∏_i ψ(…)`, telescoping to `∏ 1/(q)_(μ_i − μ_(i+1))`) and proves it by the same decomposition; and PartitionFunctionAsymptotics on main names that section as the owner ("Hall's identity for successive Durfee squares is [ArithmeticStatisticsPartIV] 3.3", in its scope paragraph). A reader of the three roadmaps finds two owners and two copies of one proof.

What §3.2 adds is real: the identity for every field element u with `uⁱ ≠ 1` for `1 ≤ i ≤ n`, and the form in `ℤ⟦u⟧`. The smallest repair is to say so: in §3.2 and in Scope, state that the identity at `u = 1/p` and its Durfee-square decomposition are ArithmeticStatisticsPartIV §3.3, that §3.2 owns the extension to general u and the formal form, and list ArithmeticStatisticsPartIV §3.3 on the `*Needs:*` line of §3.2 for the decomposition.

## C01 — The Summary says the roadmap is built "following Stanley … §1.10", which it is not, and which a roadmap does not say

The first paragraph ends "This roadmap builds both sides of that analogy, following Stanley, *Enumerative Combinatorics* vol. 1, §1.10." The organisation is the roadmap's own: Layer 1 is the end of Stanley's section (flags, Bruhat cells, trace zero), Layer 2 its beginning, and Layer 3 reorders the rest and puts a principal-ideal-domain statement first that the book does not have. Dropping the clause ("This roadmap builds both sides of that analogy.") makes the sentence true; the locators already carry the attribution.

## C02 — Kung's paper is cited under a title it does not have

§3.4 (line 505) and the References (line 720) give "J. P. S. Kung, *The cycle index of linear transformations*". Stanley's bibliography (EC1, Chapter 1, reference [50]) gives *The cycle structure of a linear transformation over a finite field*, Linear Algebra Appl. 36 (1981), 141–155. The volume and pages in the README are right; the title should be replaced in both places.

## C03 — Two statements of `Suggested.lean` follow from their neighbours by a library lemma and ask an implementer for nothing more

`natCard_GL_eq_sum_pow_length` (Stanley's (1.117)) closes from `natCard_GL_eq_mul_qFactorial` by rewriting with Tau Ceti's `TauCeti.sum_pow_permCoxeterSystem_length` and `TauCeti.qFactorial_def` and reindexing the product (checked on a copy of the file); the last Check of §1.4 says as much. `natCard_orbit_conjAct_mul` (Stanley's (1.107)) is the orbit–stabilizer theorem applied to `natCard_stabilizer_conjAct`. If they are kept as sanity checks, their docstrings could say so; otherwise the README statements suffice.

## C04 — Two Tau Ceti results that are special cases of targets are not named

`TauCeti.nilpotentMass_eq_qPochhammer` (`LinearAlgebra/Matrix/Nilpotent/Mass.lean`) evaluates the sum of `1/|C(g)|` over the nilpotent classes of an n-dimensional space as `q⁻ⁿ / (q⁻¹; q⁻¹)_n`: this is Lemma 1.10.9 of §3.6 at `f = X`, in orbit-mass form. `TauCeti.glTitsSystem` with `TauCeti.TitsSystem.existsUnique_mem_bruhatCell` gives uniqueness in the Bruhat decomposition of `GL_(n+1)(k)` when `kˣ` is nontrivial, indexed by the Weyl group of the Tits system; §1.4 mentions the Tits system only to say that it fails over 𝔽_2. Neither proves a target as stated, but an implementer should start from both: name them in §3.6 and §1.4 and under "From Tau Ceti".

## C05 — The pull request's description calls the cycle index that of `GL_n(F_q)`

The table row for this roadmap reads "centralizers, Hall's identity over a PID, the cycle index of `GL_n(F_q)`". §3.4 defines the cycle index of the matrix algebra `Mat_n(𝔽_q)` (the sum runs over all matrices), and says so in its title. The row would be right as "the cycle index of `Mat_n(F_q)`".

## N01 — Four `variable` lines put `[Fintype F] [DecidableEq F]` beside `[Field F]`

The statements under them count with `Nat.card`, so every theorem there carries two instance arguments it does not use (the elaborated type of `natCard_conjClasses_matrix` has both). `[Finite F]` is enough; only the sum over matrices in `cycleIndex` needs a `Fintype`, which it can obtain locally.

## N02 — Leftovers in the References and one section title

The HTML comments `<!-- UNVERIFIED: … -->` are process notes in the text: Stong's volume and pages agree with EC1's bibliography (reference [72]) and Hall's with reference [37] (dated 1938/39 there), so those two can go; Macdonald's section numbers were not checked. The sentence on EC2 page numbers refers to nothing this README cites. The title of §3.6 is a list of the book's item numbers; a title by its mathematics ("Specializations: sums over partitions, characteristic polynomials and the product for `1/(1 − x)`", say) would match the other sections.

## Questions for the author

- Is there a published locator for the injective-map count of §3.1 into an arbitrary finite module W, and for the automorphism count over a general principal ideal domain? The `*Source:*` line gives EC1 Theorem 1.10.7, which is the case `R = 𝔽_q[X]`, `W = M_e`, and Hillar–Rhea, which is `R = ℤ`. Macdonald, Chapter II, §1 is the likely reference; I could not read it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 interval and complement counts | 𝔽_2³, line W; `k < dim W` | planes ⊇ line: `[2,1]_2 = 3`; complements `2² = 4 = 7 − 3`; truncated index gives 1, true count 0 | holds; hypothesis needed | none |
| §1.2 flags, `|B|`, Prop 1.10.1 | n = 0, 2, 3 over 𝔽_2 | `[0]! = 1`; 3 flags, `|B| = 2`, `2·1·3 = 6`; `1·3·7 = 21` | holds | none |
| §1.3 partial flags, cleared Lean form | `a = (1,1,1)`, `(1,0,2)`, `k = 0` | 21; `7·[1]![0]![2]! = 7·3 = 21 = [3]!`; `1·[n]! = [n]!` | holds | none |
| §1.4 relative position, `U_w`, dictionary | `g = P_w`; w = 231, n = 3; 𝔽_2, n = 2 | `E_j ∩ P_w E_i` has dimension `#{k<i : w k<j}`; `U_w` entries (0,1),(0,2) = inversions of `w⁻¹`; cosets 2 + 4 = 6 | holds; matches EC1 p. 101 conditions | C04 |
| §1.4 (1.117) | n = 3, q = 2 | `1+2+2+4+4+8 = 21 = [3]_2!` | holds; follows from Prop 1.10.1 | C03 |
| §1.5 Lemma 1.10.14, Prop 1.10.15 | n = 0, 1, 2; q = 2, 3 | `a_0 = 1`, `a_1 = 0`, `a_2 = q − 1`; `γ_0(2,2) = 4`; `γ_0(2,3) = (48+6)/3 = 18 = 27 − 9` by direct count | holds | none |
| §2.1 orbit type, Lean `orbitType` | 0 on K², Jordan block, rotation over ℝ, V = 0 | `(1,1)`, `(2)`, `Φ(X²+1) = (1)`; multiplicity `(λ′_i − λ′_(i+1))` from kernel differences; V = 0 gives ∅ | holds | none |
| §2.2 classification, existence | `diag(1,1)` vs unipotent; Φ(X²+1) = (1), n = 1; n = 0 | types `(1,1)` ≠ `(2)`; degree sum 2 ≠ 1; unique partition of 0 | holds | none |
| §2.3 Prop 1.10.2 | n = 0, 1, 2; q = 2 | 1; q; `q² + q` = 6 classes listed, sizes `1+1+3+3+6+2 = 16` | holds | none |
| §3.1 automorphism count, both forms | `e = (2,1)`, `(1,1)`, Q = 2 | `(4−2)(8−4) = 8`; `2⁵·(1/2)² = 8`; `(Q²−Q)(Q²−1) = 6` | holds | none |
| §3.1 injective-map count and its route | `e = (1,2)` into `ℤ/4×ℤ/4` and `ℤ/2×ℤ/4` | 24 = 12·2 by direct count; 8, but increasing order gives 3·(0 or 4) | formula holds; route false | R01 |
| §3.2 (1.111) | n = 0, 2; u = 0 | `u²/(1−u) + u⁴/((1−u)(1−u²)) = u²/((1−u)(1−u²))`; 0 = 0 | holds; owner on main | R02 |
| §3.2 Hall over a PID | n = 0, 2; Q = 2 | `1/2 + 1/6 = 2/3 = Q/((Q−1)(Q²−1))` | holds | none |
| §3.2 Euler product | coefficient of x; u = 0 | `Σ_r u^r = u/(1−u)`; both sides 1 | holds; EC1 Prop 1.8.6(a) | none |
| §3.3 Thm 1.10.7, (1.107), Lemma 1.10.5 | `(1)`, `(2)`, `(1,1)`; 𝔽_2 classes | `q−1`; `q^(2d) − q^d`; `(q^(2d)−1)(q^(2d)−q^d)`; class sizes 6, 2, 3 | holds | C03 |
| §3.4 Thm 1.10.4 | coefficient of x; all weights 1, q = 2, x² | `Σ_a t/(q−1)` both sides; `16/6` | holds; converges for any topology (coefficients eventually constant) | none |
| §3.5 Cor 1.10.6 | q = 2, n = 2 | `6·(1 + 2/6) = 8` = 0, 1, six conjugates of `diag(0,1)` | holds | none |
| §3.6 Lemma 1.10.9 | d = 1, k = 2, q = 2 | `1/2 + 1/6 = 2/3 = 2/((2−1)(4−1))` | holds | C04 |
| §3.6 Cor 1.10.11(a), corrected | q = 2, coefficients of x and x² | `(q−1)·q⁻¹/(1−q⁻¹) = 1`; `2/3 + 1/3 = 1`; printed exponent diverges | corrected form holds | none |
| §3.6 nilpotent count | n = q = 2 | `q^(n choose 2)/∏(qⁱ−1) · |GL_n| = q^(n(n−1)) = 4` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 | PermutationStatistics §5.1 | yes (this pull request) | yes: `Multiset.qMultinomial`, product with q-factorials | not at the pins, as the Lean docstring says |
| §2.2 | ClassicalArithmeticCompletion §3.56 | yes (main) | yes: companion block as `Algebra.leftMulMatrix` of the power basis | |
| §2.2, Scope | DeligneLusztigTheory §2.1 | yes (open pull request adding the roadmap) | yes: classes of `GL_n(𝔽_q)` and their generating function | a deferral, no `*Needs:*` edge; named in the description |
| §§3.1–3.2 | ArithmeticStatisticsPartIV §3.3 | yes (main) | yes: automorphism count and Hall identity for p-groups | also states the Durfee identity: R02 |
| Scope | ArithmeticStatisticsPartIV §3.2; ClassicalArithmeticCompletion §§3.49, 3.59; HabiroCyclotomicCompletions §1.1; CountingBundlesAndHallAlgebrasOfCurves §1.4; GradedPosetsAndGeometricLattices §1.4; PPartitionsAndBinomialPosets §1.4 | yes (main, or this pull request for the last two) | yes | deferrals |

- Source locators checked against the text: 22 in EC1 (Props 1.7.2, 1.8.6(a), 1.10.1, 1.10.2, 1.10.12, 1.10.15; Thms 1.10.4, 1.10.7, 3.13.3; Lemmas 1.10.5, 1.10.9, 1.10.14; Cors 1.10.6, 1.10.10, 1.10.11; (1.101), (1.103), (1.107), (1.111), (1.112), (1.115)–(1.117); pp. 90–91), all supporting the statements; bibliography entries [37], [50], [72].
- Library declarations opened at the pin: every Tau Ceti name the README cites resolved (among them `TauCeti.permutationGL` in `LinearAlgebra/Matrix/GeneralLinearGroup/Diagonal/Normalizer.lean`, `TauCeti.unitriangularInversionGroup` and `TauCeti.bruhatCell` in `UpperUnitriangular/BruhatCell.lean`, `TauCeti.qPochhammer`, `TauCeti.qFactorial`, `TauCeti.qPochhammerInvSeries`, `TauCeti.natCard_GL`, `TauCeti.SimilarityClass.ofEnd_eq_iff`); none proves a target as stated.
- Cross-roadmap citations resolved: 11 sections in 8 roadmaps (table above).
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, 33 `sorry` warnings and nothing else; no `set_option`, no sorried data. Elaborated types compared with the README statements; the four definitions that lose an instance binder (`orbitType`, `centralizerCount`, `cycleMonomial`, `cycleIndex`) do not need it.
- One-tactic probes: `simp` closes none of `natCard_upperTriangularGroup`, `natCard_GL_eq_mul_qFactorial`, `existsUnique_mem_doubleCoset_permutationGL`, `isUnit_iff_orbitType_X`, `centralizerCount_X_sub_C_ones`; (1.117) closes from its neighbour (C03).
- Downstream use: partial-flag count for PPartitionsAndBinomialPosets §1.4, 4 clauses: finite field → Conventions; chain of prescribed dimensions → §1.3; q-multinomial → PermutationStatistics §5.1; `[n]_q!` for complete flags → §1.2.
- Downstream use: cycle index theorem (Kung, Stong), 6 clauses: `I(F)` → `MonicIrreducible`; partitions → `Σ m, Nat.Partition m`; `Φ_M` → §2.1 `orbitType`; `c_f(λ)` → §3.3 `centralizerCount`; `Z_n` → §3.4 `cycleIndex`; convergent product → Mathlib `HasProd` with `PowerSeries.WithPiTopology`.

Overlap check: read FactorizationStatisticsOfRandomPolynomials, CommutingMatricesAndSchursBound (no roadmap on main is listed as close); nothing shared with either (factorization types of polynomials; the dimension of the centralizer algebra, not the order of its unit group). Found outside the lists: the Durfee-square identity, owner ArithmeticStatisticsPartIV §3.3 (R02).

Source independence: 27 passages compared with 1 source (22 locators and 5 further passages: the Summary, the definition of §2.1, the Schubert-cell paragraph of §1.4, the route of §1.5, the docstring of `orbitType`), none shared beyond formulas; largest share StanleyEC1, all of about 30 locators; contents compared with StanleyEC1 §1.10: independent (Layer 1 ↔ §§1.10.2–1.10.3 with Props 1.7.2 and 1.10.1, Layer 2 ↔ first half of §1.10.1, Layer 3 ↔ second half reordered, with §§3.1–3.2 not in the book in that generality).

Research link: The cycle index of `Mat_n(𝔽_q)` is due to Kung (1981), developed by Stong (1988) and Fulman, with Theorem 1.10.7 going back to P. Hall and Green (1955); it rests on EC1's Notes to Chapter 1 (p. 111) and the README's References. Hall's identity feeds Cohen–Lenstra masses (ArithmeticStatisticsPartIV §3.3).

## Not verifiable

- Kung 1981: paywalled (Elsevier); title, volume and pages checked only against EC1's bibliography.
- P. Hall 1938: paywalled; volume and pages checked only against EC1's bibliography.
- Macdonald, *Symmetric Functions and Hall Polynomials*, Chapters II §1 and IV §2: no legal copy found; section numbers not checked.
- Stong 1988, Green 1955, Hillar–Rhea 2007, Fine–Herstein 1958: not opened; the README gives no locator inside them.
- The Axiom formalization: not read; the names and statements of `Suggested.lean` were not compared with it.

## Source issues

- **Error** in StanleyEC1 at Corollary 1.10.11(a), p. 99: the source says the factors are `(1 − q^(rn) xⁿ)` to the power `−β*(n, q)`; it should be `(1 − q^(−rn) xⁿ)`, which the proof derives before an invalid substitution of `1/q` (β* depends on q); affects a stated result.
- **Misprint** in StanleyEC1 at the proof of Lemma 1.10.9, p. 97: the source says the expansion of the product of `(1 − x/q^r)⁻¹` follows from Proposition 1.8.6(c); it should be Proposition 1.8.6(a), as cited in the proof of Corollary 1.10.11(b); affects nothing.
- **Misprint** in StanleyEC1 at the proof of Corollary 1.10.11(a), p. 100: the source says the specialization sets `t_f = 1` if `f ≠ 0`; it should be if `f ≠ z`; affects nothing.

## For the human reviewers

- Scope: the roadmap covers one section (§1.10) of one textbook, which is the source of every locator; the research use the README points to is Kung 1981, Stong 1988 and Hall 1938, none of which could be read.
- Licence: the README cites the Axiom Math formalization (Apache-2.0, commit 21382f1) as a reading aid for every section; `Suggested.lean` was not compared with that repository.
- Not tested: Macdonald's book, the likely published source for the general statements of §§3.1–3.2, could not be read.
