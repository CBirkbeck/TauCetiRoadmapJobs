# Review of IncidenceAlgebrasAndBinomialPosets (pull request #6060 at 4610b53)
**Verdict:** needs changes

**Summary.** Changes are needed: three statements are false as written, each by a missing hypothesis or a wrong convention. The locality of inverses in §1.1 fails over a ring with one-sided inverses, the spanning-set count of §1.4 fails at `n = 0` under the convention the README states, and Lemma 3.19.1 in §4.5 fails when `0 ∈ S`. Each has a one-line repair. There are five small corrections and three format notes, none blocking; one question of reuse (declarations that coincide with the Axiom formalization) is left to the human reviewers.

## R01 (P2) — Locality of inverses is false over a ring in which a right inverse need not be a left inverse

§1.1 (README lines 112–117) states, "Over a ring, if `f f' = 1` and `g g' = 1` and `f(x, y) = g(x, y)` whenever `s ≤ x ≤ y ≤ u`, then `f'(s, u) = g'(s, u)`", and `inv_apply_eq_of_eqOn_Icc`, `inv_apply_eq_of_orderIso_Icc` (Suggested.lean lines 99–109) state it for `[Ring R]` with right inverses only. An implementer cannot prove these.

Take `P` a one-point poset, so the incidence algebra is `R`, and `R = End_ℤ(ℤ[X])` with `a(p) = (p − p(0))/X`, `b(p) = X p`, `b'(p) = X p + p(0)`. Then `a b = 1` and `a b' = 1`, while `b ≠ b'`. With `f = g = a`, `f' = b`, `g' = b'` the hypotheses hold and `f'(s, s) ≠ g'(s, s)`. The route (line 121) says "inverses are two-sided by §1.2", but §1.2 proves that only over a division ring; over a ring it characterises units, and `f f' = 1` gives only a right-invertible diagonal.

Smallest repair: assume two-sided inverses (`f' f = 1` and `g' g = 1` as well, or `IsUnit f`, `IsUnit g`), or take `R` commutative, in the README and in both Lean statements. With two-sided inverses the route is uniqueness of the inverse of the restriction to `[s, u]` and no longer uses §1.2. That also removes a dependency the text hides: the route of §1.1 uses §1.2, the *Needs:* line of §1.1 does not list it, and §1.2 lists §1.1.

## R02 (P2) — The spanning-set formula of §1.4 is false at `n = 0` under the convention the README states

§1.4 (lines 216–219) gives the count `Σ_(k ≤ n) [n k]_q (−1)^(n−k) q^((n−k) choose 2) (2^(q^k) − 1)` "with the convention that `∅` spans `0`", as Möbius inversion "of the count `2^(q^k)` of subsets of a `k`-dimensional subspace". At `n = 0` both `∅` and `{0}` span `F^0` under that convention, so the count is `2`, while the formula gives `2^1 − 1 = 1`. Inverting the count `2^(q^k)` gives the sum with `2^(q^k)` in place of `2^(q^k) − 1`; the two sums differ by `Σ_k [n k]_q (−1)^(n−k) q^((n−k) choose 2)`, which is `1` at `n = 0` and `0` for `n ≥ 1`.

EC1 Example 3.10.3 (p. 318) takes the opposite convention: the empty set spans no subspace, and the number of sets with span inside `W` is `2^(q^(dim W)) − 1`. Write that convention and that count (then the statement holds for every `n`, with value `1` at `n = 0`), or keep the README's convention and replace `2^(q^k) − 1` by `2^(q^k)`. The Checks at `n = 1, 2` hold either way; a Check at `n = 0` would separate the two.

## R03 (P2) — Lemma 3.19.1 in §4.5 needs `0 ∉ S`

§4.5 (line 647) opens "For `S ⊆ ℕ`", and (3.94) (lines 652–653) has the factor `1 + Σ_(n ∈ S) μ_S(n) xⁿ / B(n)`. If `0 ∈ S` the sum contains the term `μ_S(0) = 1`, and the identity fails. In `ℕ` with `S = {0}`: `[s, t]_S = {s, t}`, so `μ_S(n) = −1` for `n ≥ 1`; the left side is `x/(1 − x)` and the right side is `(x/(1 − x)) · (1 + 1)`.

EC1 §3.19 (p. 371) takes `S` a set of positive integers. Write "For `S ⊆ ℕ` with `0 ∉ S`" (the poset `[s, t]_S` does not change), or sum over `n ∈ S`, `n ≥ 1` in (3.94).

## C01 — The predicate `IsBinomialPoset` does not carry the least element or local finiteness

The elaborated type is `IsBinomialPoset : (P : Type u_1) → [PartialOrder P] → [GradeMinOrder ℕ P] → (ℕ → ℕ) → Prop`: the section variables `[OrderBot P]` and `[LocallyFiniteOrder P]` are dropped because no field mentions them (Suggested.lean lines 393–398). §4.1 says a binomial poset has both. Two disjoint copies of `ℕ` satisfy the predicate with `B = 1` and have no least element. Every theorem of the file carries the two instances, so no stated result changes; putting the binders in the structure's own header makes the predicate the definition of §4.1.

## C02 — Three statements of §1.1 hold by unfolding the definitions

`restrict_zeta` and `transport_zeta` close with `ext a b; simp [restrict, zeta_apply]` (respectively `transport`), and `restrict_one` reduces the same way to `↑a = ↑b ↔ a = b`. As targets they ask an implementer for nothing. If they are kept as the API of the two definitions, say so in their docstrings; the statements with content are `restrict_mul`, `restrict_mu` and `transport_mul`.

## C03 — `isReducedFun_mu` is attached to Prop. 3.18.5 but states only its corollary

§4.3 (lines 590–591) gives the name to "the inverse of an invertible reduced function is reduced; in particular `μ` is reduced", and the docstring (Suggested.lean line 458) repeats both; the declaration states only that `μ` is reduced. Either state the proposition (`f * g = 1`, `g * f = 1`, `IsReducedFun f` imply `IsReducedFun g`) or attach the name to the last clause alone.

## C04 — Ehrenborg–Readdy (2.1) is not a source for §4.3 as cited

The Source line of §4.3 (line 600) cites "Ehrenborg–Readdy 2007, (1.1) and (2.1)". Equation (2.1) there is the Euler–Poincaré relation `Σ_k (−1)^k B(n)/(B(k) B(n−k)) = 0` of an Eulerian binomial poset, the case `μ(k) = (−1)^k` of Example 3.18.7, and not (3.90) or Theorem 3.18.4. Say that it is this special case, or cite Definition 2.1 and the paragraph after it, which give the count `B(n)/(B(k) B(n − k))` and the atom function.

## C05 — The overview says Layer 4 uses §2.2, and no section of Layer 4 does

The overview (lines 55–57) says "Layer 4 uses Layers 1 and 2 throughout" and that "the zeta polynomial of an interval is that of §2.2". No *Needs:* line of Layer 4 lists a section of Layer 2: §4.4 takes `Z(s, t; λ)`, the pair polynomial, from §1.3. Replace §2.2 by §1.3 in that sentence, or add §2.2 to the *Needs:* line of §4.4 if the comparison `Z([s, t], x) = Z(s, t; x)` is meant to be used.

## N01 — The `UNVERIFIED` comments are process notes in the text; two of them can go

Fourteen Source lines and reference entries carry an HTML comment marking a locator as unverified. "Stanley 1974, §3" is right: §3 of that paper is titled "Zeta polynomials". The pages of Ehrenborg–Readdy, J. Combin. Theory Ser. A 114 (2007), are 339–359 by the publisher's metadata. The others could not be read (below).

## N02 — Form of `Suggested.lean`

`charPoly_submodule` takes `[Fintype F]` beside `[Field F]`; `[Finite F]` with `Nat.card F` is the usual form. `restrict_one`, `restrict_zeta`, `transport_mul`, `transport_zeta` and `IsBinomialPoset.bijOn_phi` have no docstring.

## N03 — `Suggested.lean` imports another roadmap's module

The file imports `TauCetiRoadmap.EulerianPosetsAndCdIndex.Suggested` for `numChains` and `zetaPoly`, which keeps a single chain count. The import rule for these files names Mathlib and Tau Ceti modules only. The module docstring already explains the choice; it is for the maintainers to say whether the import stays.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 restriction multiplicative on convex `S` | chain `0<1<2`, `S={0,2}` | `ζ²(0,2)`: 3 in `P`, 2 in `S` | convexity needed; holds | none |
| 1.1 locality of inverses | one-point `P`, `R=End(ℤ[X])` | `a b = a b' = 1`, `b ≠ b'` | false over `Ring R` | R01 |
| 1.1 Check, `Finset (Fin 4)` | `[∅,{1,2}]`, `[{3},{1,2,3}]` | `η² = c_2 = 2` on both | holds | none |
| 1.2 units over a ring | two-chain, diagonal `2,3`; diagonal `−1` | over ℚ inverse `1/2, −1/6, 1/3`; `−1` unit in ℤ | holds | none |
| 1.2 recursion (3.13) | `s<u` two-chain | `f(0,0)g(0,1) = −f(0,1)g(1,1)`: `2·(−1/6) = −1·(1/3)` | holds | none |
| 1.3 `η^k = c_k`, `(2−ζ)⁻¹` | `B_2`; 3-chain; `k=0` | `1+2=3`; `1+1=2`; `η⁰ = [s=t] = c_0` | holds | none |
| 1.3 relation indicator | `ℕ`, `x+2 ≤ y`, `n=0..5` | compositions into parts ≥ 2: `1,0,1,1,2,3` | holds | none |
| 1.3 vanishing, Lean form | `s ≰ t`; `s = t`, `k=1` | `krullDim ∅ = ⊥ < k`, value 0; `η(s,s)=0` | holds | none |
| 1.4 `μ` of chains, `Finset α` | `ℕ`: `(2,3)`, `(2,4)`; `Fin 3` | `−1`, `0`; `(−1)³ = −1` | holds | none |
| 1.4 spanning sets | `n=0`; `F_2^1`; `F_2^2` | `n=0`: count 2, formula 1; `−1+3=2`; `2−9+15=8` | false at `n=0` | R02 |
| 2.1 Hall, simplicial form | `P=∅`; 2-antichain; 2-chain; `(∅,[3])` | `−1`; `−1+2=1`; `−1+2−1=0`; `−1+6−6=−1` | holds | none |
| 2.2 `Z(P,x)` | point; 2-antichain; 3-chain; empty | `1`; `2`, `Z(1)=2=1+μ`; `Z(2)=3, Z(3)=6, Z(1)=1`; `0` | holds | none |
| 2.2 bounded: `Z(P,x)=Z(⊥,⊤;x)` | point; `B_d`; 3-chain | `1=ζ^m(⊥,⊥)`; `n^d`; `m + C(m,2)` | holds | none |
| 2.2 simplicial form | digon complex | `1+2(x−1)+2(x−1)² = 2x²−2x+1`, `Z(2)=5=#P` | holds | none |
| 3.1 Möbius algebra | two-chain, meet and join | `(1̂−0̂)² = 1̂−0̂`; with join `0̂−1̂` | holds | none |
| 3.1 `θ(δ_t)` | general | `Σ_(u≤s≤t) μ(s,t) = [u=t]` | holds | none |
| 3.2 crosscut | `M₃`; one point; `X ∪ {⊤}`; `B_3` dual | `3−1=2`; `1=μ(⊥,⊥)`; `0≠2`; `(−1)³` | holds | none |
| 3.2 interval form, Lean | `s=t` | only `Y=∅`, fold `= t = s`, sum 1 | holds | none |
| 3.3 falling factorial | `n=0,1,3` | `1`; `X`; `X³−3X²+2X` | holds | none |
| 3.4 characteristic polynomial | `Π_3`; `F_2²`; 3-chain; `B_3`; `Π_1` | `X²−3X+2`; same; `X²−X`; `(X−1)³`; `X·1 = X` | holds | none |
| 4.1 (3.89), `B(0)=B(1)=1` | `𝔹` `n=2,k=1`; `𝔹(2)`; `ℕ×ℕ` | `2·1·1=2`; `3·1·1=3`; 2 vs 1 maximal chains | holds | none |
| 4.1 predicate in Lean | two disjoint copies of `ℕ` | satisfies fields with `B=1`, no `⊥` | type lacks two instances | C01 |
| 4.2 examples | butterfly; Veronese of `𝔹`, `k=2`; `𝔹×𝔹` | `2^(n−1)`; `1, 6`; 2 vs 4 maximal chains | holds | none |
| 4.3 `φ`, `μ` reduced | `𝔹`; `ℕ`; butterfly | `e^(−x)`; `1−x`; `(1−x/2)/(1+x/2)` gives `μ(n)=(−1)ⁿ` | holds | none |
| 4.4 chain enumeration | `ℕ`; `𝔹` | `c=2^(n−1)`, `d=1,0,1,1,2,3`; `c=1,1,3,13,75`, `d(4)=1+6=7` | holds | none |
| 4.5 (3.94) | `ℕ`, `S={0}`; coefficient check, `0∉S` | `x/(1−x)` vs `2x/(1−x)`; `−μ_S(n) = 1 + Σ C_B(n,k)μ_S(k)` | needs `0∉S` | R03 |
| 4.5 Prop. 3.19.4 | `k=1`; `k=2,n=3`; `q=1,k=2` | Gauss sum `=1`; `−(q+q²)+[3 2]_q = 1`; `1,1,2,5`, `tanh x + 1 − sech x` | holds | none |

- Source locators checked against the text: 31 in EC1 (every theorem, equation and page the Source lines give), 9 in Ardila, 3 in Wachs, 3 in Ehrenborg–Readdy, 1 in Stanley 1974.
- Library declarations opened at the pins: 24 (Mathlib `IncidenceAlgebra.eulerChar`, `mu_prod_mu`, `moebius_inversion_bot`, `algebraRight`, `Set.Icc.lattice`, `Finset.instGradeMinOrder_nat`, `AbstractSimplicialComplex`, `fwdDiff`, `GaloisField.card`, `Nat.stirlingSecond`, `Polynomial.eq_of_infinite_eval_eq`; Tau Ceti `OrderIso.mu_map`, `orderComplex`, `gaussianBinomial`, `qFactorial`, `Finset.inversions`, `Submodule.iccOrderIsoQuotientOfMapEq`, and others). No object of the roadmap is in either library.
- Cross-roadmap citations resolved: 27, table below.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- `Suggested.lean` elaborates with `sorry` as the only warning. `#check @name` on 20 declarations: types agree with the README except `IsBinomialPoset` (C01); `chainCount` drops `[Fintype P]`, harmlessly.
- One-tactic probes on 9 statements: `restrict_zeta`, `transport_zeta` close by unfolding, `restrict_one` nearly (C02); `mu_finset`, `mu_linearOrder`, `isBinomialPoset_nat`, `stanleyZeta_eval_two`, `eval_one_charPoly`, `isReducedFun_mu` do not close.
- Headline theorems: all stated except `𝔹(q)`, the Segre and Veronese posets and the rank-selected Möbius function, which the module docstring names with what each lacks.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | MobiusFunctionsOfLattices §1.1 | yes | yes | isomorphic intervals |
| 1.3 | EulerianPosetsAndCdIndex §1.1 | yes | yes | `c_k`, multichains, `Z(a,b;±m)`, finite `P`, applied in `[s,t]` |
| 1.3 | GradedPosetsAndGeometricLattices §1.1 | yes | yes | maximal chains are `c_n(⊥,⊤)` |
| 1.4 | MobiusFunctionsOfLattices §§1.1, 1.2 | yes | yes | intervals, finite products |
| 1.4 | MobiusFunctionsOfLattices §3.1 | yes | yes | `μ(W,W') = (−1)^m q^(m choose 2)` |
| 1.4 | SymbolicMethodAndCombinatorialClasses §1.4 | yes | yes | inversion with finite principal ideals |
| 1.4 | MatricesOverFiniteFields §1.1 | yes | yes | subspaces of given dimension in an interval |
| 2.1 | EulerianPosetsAndCdIndex §1.1 | yes | yes | Hall's theorem at `m = 1` |
| 2.2 | EulerianPosetsAndCdIndex §1.1 | yes | yes | pair polynomial |
| 2.2 | EulerianPosetsAndCdIndex §2.6 | yes | yes | `Σ_i W_i m^i` monotone maps; added by this pull request |
| 3.3 | GradedPosetsAndGeometricLattices §1.2 | yes | yes | `Finpartition s ≃o Setoid s` |
| 3.3 | MobiusFunctionsOfLattices §4.1 | yes | yes | product formula on `Setoid α` |
| 3.3 | SymbolicMethodAndCombinatorialClasses §1.4 | yes | yes | dual form |
| 3.3 | StirlingLahAndBellNumbers §§1.1–1.2 | yes | yes | `s(n,k)` are the coefficients of `descPochhammer` |
| 3.4 | GradedPosetsAndGeometricLattices §§1.1, 1.2 | yes | yes | uniqueness of gradings; grading of `Π_n` |
| 3.4 | GradedPosetsAndGeometricLattices §§1.4, 1.5 | yes | yes | grading by `finrank`; product grading |
| 3.4 | MobiusFunctionsOfLattices §§1.2, 3.1 | yes | yes | |
| 3.4 | MatricesOverFiniteFields §1.1 | yes | yes | |
| 4.1 | GradedPosetsAndGeometricLattices §1.1 | yes | yes | uniqueness, lengths of intervals |
| 4.2 | GradedPosetsAndGeometricLattices §§1.1, 1.4 | yes | yes | §1.4 is for finite-dimensional `V`; used inside each `U` |
| 4.2 | MatricesOverFiniteFields §§1.1–1.2 | yes | yes | interval isomorphism; `[n]_q!` complete flags |
| 4.5 | LabelledPosetsAndRankSelection §3.1 | yes | yes | (3.54) for every finite `S` |
| 4.5 | LabelledPosetsAndRankSelection §§3.2, 3.3 | yes | yes | `β_n(S)`; `Σ Q^(inv w)` |
| 4.5 | WordAndPermutationStatistics §§1.1–1.2 | yes | yes | descents, inversions |
| Scope | WordAndPermutationStatistics §2.5 | yes | yes | periodic descent classes at `q = 1` |
| 3.2, Scope | MobiusFunctionsOfLattices §5.1 | yes | yes | vanishing for atoms, every interval |
| Conventions | GradedPosetsAndGeometricLattices §2.1 | yes | yes | finite meet-semilattice with top is a lattice |

Downstream use: FiniteGroupInvariants §5.1, `μ(H, G) = Σ_k (−1)^k N_k` over sets of maximal subgroups containing `H` with intersection `H`, 4 clauses: locally finite lattice → Mathlib `Subgroup` with `LocallyFiniteOrder`; coatoms of `[H, G]` → §3.2 interval form; meet with `⊤` → same; signed sum → `mu_eq_sum_coatoms_Icc`. The scratch statement for `Subgroup G`, `G` finite, elaborates as an instance of `mu_eq_sum_coatoms_Icc le_top` with no extra hypothesis.

Downstream use: Theorem 3.18.4(b), `R(P, K) ≃ K⟦x⟧` for a commutative `ℚ`-algebra, 5 clauses: binomial poset → §4.1 `IsBinomialPoset`; reduced functions → §4.3 `IsReducedFun`; the subalgebra → `exists_subalgebra`; `φ` → `phi` with a choice `t n` of grade `n`; multiplicative and bijective → `phi_mul`, `bijOn_phi`.

Downstream use: Proposition 3.19.4, 4 clauses: `f_(n,k)` → `periodicDescentPoly`; Gaussian binomials → Tau Ceti `TauCeti.gaussianBinomial`; inversions → Tau Ceti `Finset.inversions`; the cleared identity → `sum_gaussianBinomial_periodicDescentPoly`.

Overlap check: read MobiusFunctionsOfLattices, EulerianPosetsAndCdIndex, TuttePolynomialAndArrangements, CombinatorialConvexPolytopes, FiniteOperatorCalculus, DifferentialPosets; nothing shared. Characteristic polynomials of matroids and arrangements are TuttePolynomialAndArrangements', those of graded posets are this roadmap's, and each README says so; the pair zeta polynomial is EulerianPosetsAndCdIndex's and Stanley's `Z(P, x)` of an unbounded poset is this roadmap's.

Source independence: 26 passages compared with 5 sources, none shared beyond formulas and standard names; largest share EC1, 34 of 74 citations; contents compared with EC1 Chapter 3: independent (Layer 1 draws on §§3.6, 3.8, 3.10, Layer 2 on §§3.8, 3.12, 3.16, Layer 3 on §§3.9–3.10; §§4.1–4.5 run in the order of §§3.18–3.19, which the *Needs:* lines §4.1 → §4.3 → §§4.4, 4.5 force). Rota 1964, Stanley 1976 and Doubilet–Rota–Stanley could not be read.

Research link: Binomial posets and reduced incidence algebras are the setting of Ehrenborg–Readdy 2007 (classification of Eulerian binomial posets, which starts from (1.1), the identity of §4.3); Philip Hall's theorem and rank-selected Möbius invariants open Wachs 2007 on poset topology. Rests on the README's sources, read here.

Scope: mainstream mathematics — every headline is in Stanley, Enumerative Combinatorics 1, Cambridge University Press 2012 (author's version read); also Ardila, Handbook of Enumerative Combinatorics, CRC 2015 (arXiv text read), and Ehrenborg–Readdy, J. Combin. Theory Ser. A 114 (2007) 339–359 (Crossref). No cited author is the pull request's author.

## Not verifiable

- Rota 1964 (Z. Wahrscheinlichkeitstheorie 2): the propositions and pages cited in §§1.1, 1.2, 1.4, 2.1, 3.2, 3.3, 3.4; the publisher's copy is paywalled and no open copy was found.
- Stanley 1976 (J. Combin. Theory Ser. A 20), cited in §§4.1, 4.4, 4.5: paywalled; not found on the author's page under the numbers tried.
- Doubilet–Rota–Stanley 1972, cited in §§4.1–4.3: the Project Euclid page returned a bot-block page instead of the text.
- Greene 1973 §1 (§3.1): paywalled.
- Aigner, Combinatorial Theory, Chapter IV (§1.2); Aigner, A Course in Enumeration, Thm. 5.5, p. 194 (§4.3); Kung–Rota–Yan pp. 106–107, 121 (§1.3): books, no legal copy.

Automatic checks set aside as false positives: the report of a change outside the roadmap's folder is the file under `goals/fingerprint-changes/` that classifies the pull request's edits to roadmaps already on main, which the repository's own rule requires and which concerns the other folders.

## Source issues

- none

## For the human reviewers

- Reuse: `crosscut_iff_coatoms_subset`, `mu_bot_top_eq_zero_of_inf_coatoms_ne_bot`, `mu_finset` and `mu_linearOrder` in `Suggested.lean` agree in name, binders and statement with `IncidenceAlgebra/MoebiusAlgebra.lean` and `MoebiusComputation.lean` of AxiomMath/EnumerativeCombinatorics (commit 21382f1, Apache-2.0), which the README cites.
- Not tested: Rota 1964, the second most cited source, could not be read; its locators and wording were not compared.
