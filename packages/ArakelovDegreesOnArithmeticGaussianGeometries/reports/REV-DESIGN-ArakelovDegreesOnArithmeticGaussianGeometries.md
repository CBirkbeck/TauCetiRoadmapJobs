<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38901#issuecomment-7851831125 -->
Review (claude) of 60463da

Verdict: needs_changes

**Source independence:** 8 passages compared with 1 source, none shared; largest share AAC26, 23 of 23 locators; contents compared with AAC26 (a tree of Lean files, no table of contents; layers against its two folders): independent.

**Research link:** the definition and the existence theorem are those of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by Sutherland), project 11 (abc, Roth, subspace theorem, class groups), where degrees on arithmetic Gaussian geometries feed its height estimates; rests on the README's consumers and the AAC26 files read. No refereed text is cited.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for AAC26 (a GitHub Lean repository, unrefereed, read at commit 91ea0fd), which carries the cocycle identity, the separation theorems and existence; the line estimate is derived here from its definition. Field: mathematics. No cited author is the design's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The zero family fails (D7) as well as (D8), so the Examples of Layer 2 state something false

   The Examples of Layer 2 (line 280) say "The zero family, which satisfies every condition except (D8)". A reader takes from this that (D7) alone cannot exclude a degree, and an implementer may write a test that the zero family passes (D7).

   It does not. Take `S = (1, q)·W ∈ Sub(2)` and `g = [[q, −1], [0, q]]` with an integer `q ≥ 7`. Then `det g = q²`, so `g` is injective on integer vectors, and `g·(1, q)ᵀ = (0, q²)ᵀ`, so `gS = 0 ⊕ W`. The cocycle identity 1.4(a) for `s = g`, `t = (1, q)ᵀ` and `W` reads `gdef((0, q²)ᵀ, W) + 0 = gdef(g, S) + gdef((1, q)ᵀ, W)`, that is `2·log q = gdef(g, S) + 0` (product formula; the column `(1, q)ᵀ` has the integral left inverse `(1 0)`). Further `rank(S)·log max(g) = log q` and `cost(g) = log 3 + log 2`. For `deg = 0`, (D7) would read `0 ≥ 0 + 2·log q − log q − log 6 = log(q/6)`, which is false for `q ≥ 7`. A true degree is consistent with the same instance: by 2.3, `deg(S) ≤ −log q + 2·log 2`, so the right side of (D7) is at most `log(4/6) < 0 = deg(0 ⊕ W)`.

   The Check of 2.1 (line 223) is correct as written: it claims (D2)–(D6) only. The smallest change is in line 280: "The zero family, which satisfies (D2)–(D6) and fails (D7) and (D8)." The instance above would serve as a second negative control in 2.1.

**Summary.** The design needs one change: the Examples of Layer 2 say that the zero family satisfies every condition except (D8), and it also fails (D7) on an explicit line. Every stated result, route and Check that I recomputed holds (all 24 sections, with the values below), every supplier citation resolves and states what is used, and the 23 source files I opened carry what the sampled sections cite, with one loose locator. There are three small corrections and three format notes, none blocking.

## C01 — The source files cited for 2.3 contain no estimate for the degree of a line

The locator of 2.3 (line 276) cites AAC26, MDD/AddBound.lean and LSD/ArakelovDegree.lean "for the lines L_q and coprime pairs". LSD/ArakelovDegree.lean holds only the helper definitions and the structure (AAC26, that file, lines 17–62). MDD/AddBound.lean has, for a coprime pair `p`, a lower bound `rank(S)·ht(p) − 2·lamBinEntropy(2e + 1)` for a rational map degree defect of `S ∈ Sub(Fin e)` under a multiplication matrix (line 202), and an upper bound of the same kind (line 151); neither is a statement about `deg(v·W)`. Since 2.3 is derived in full from (D4), (D7), (D8) and 1.4, nothing rests on the locator. Say what the file has (a two-sided bound for the degree defect of the matrix of a coprime pair), or name the file that states the estimate for `L_q`.

## C02 — The scope section gives ownership to a roadmap that exists nowhere

"These are ArakelovDegreesOnArithmeticGaussianGeometriesPartII" (line 893) reads as a citation of an existing owner. No roadmap of that name is on main, in an open pull request, in the merge order or among the board's packages. The Downstream consumers section already says "is planned"; say the same here ("outside this roadmap and planned for …").

## C03 — Two `*Needs:*` lines omit a section their route uses

The route of 7.2 compares the clauses (move), (normal), (add), (prod) of a binary model with those of a seed model; GaussianModelsFromPlanarPricesPartII defines them in its §5.2 (its §11.2 only refers to them), and line 817 lists §§11.2 and 11.3. The route of 6.3(iii) uses that 0 is a step subspace (EntropyProfilesAndGaussianModelsPartII §5.3), which line 727 does not list. Add the two sections.

## N01 — "a structure with eight fields" (line 226): the source's structure has nine, the function `deg` and eight conditions.

## N02 — `ENNReal.tsum_eq_iSup_sum` (lines 60 and 916) is deprecated at the pin in favour of the root `tsum_eq_iSup_sum` (`Mathlib/Topology/Algebra/InfiniteSum/Order.lean`); cite that name.

## N03 — The Summary states the invariant separation for a pair (V, M₀) ("acts compatibly"), while 5.2 states it for `ℤ^(ℬ)` with a generating family and (K), (Sp). The general form is true by the same trace argument; would the Summary say which form the layer proves?

## Questions for the author

- Where does the source state the two-sided estimate for `L_q`? I did not find it in the two files of the locator (C01), and did not search the other files of the folder.

## Verified sound

**Principles.** No route-specific shortcut (1.1–1.3 over every commutative ring, 2.3 for every nonzero column, 4.1 for every generated family over ℚ, Layer 5 for every abelian group). No re-planned roadmap. No copied passage, no algorithm. No gap token and no "must provide" line; the three statements whose natural home is a supplier that is still a pull request (1.1–1.3, 3.3, 4.1) are stated here in sections of their own, each with the sentence naming the roadmap and layer it belongs with (lines 110, 135, 167, 384, 475), as the rule for such suppliers asks. No machine path, pull-request number or LaTeX delimiter in the README.

**Dependency check.** Output: `candidate: ArakelovDegreesOnArithmeticGaussianGeometries is not in the merge order yet; checked as if placed after ArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)`; `depcheck: 44 roadmaps, 157 edges, 0 problem(s)`. No UPWARD or CYCLE line. All seven suppliers precede it in the merge order.

**Adversarial table** (sampled targets, headlines, and the target of R01).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(b) cocycle (headline) | `s = 0`; `t = diag(1, ℓ)`, `s = (1 0)`, `S = W²`; `s = (q)`, `t = (q′)` | `ldef(t,S) = ldef(t,S)`; `0 + 1 = 0 + 1`; `(v(q)+v(q′))·rank S` on both sides, kernel term 0 | holds; route rechecked step by step (`Y ∩ ker s = r(t(S ∩ ker st))`, `X ∩ ker s = t·r(S ∩ ker st)`) | none |
| 1.2(a) split maps | `E = E′ = F = 1`; `F = (ℓ)` over ℤ | `ldef = ldef`; `rank(S)` against 0, so the left inverse must be over A | holds | none |
| 1.2(b) joins | `W ⊕ 0` and `(1, ℓ)·W` | `r(S) + r(S′) = o ⊕ ℓ·o`, `rel(o², o ⊕ ℓ·o) = 1` | holds | none |
| 1.3 elimination maps | κ empty; `ι = {1,2}`, `u = (q)`, `S = W ⊕ 0` | `0 = 0`; left `rel(o², o ⊕ q·o) = v(q)`, right `rel(o, q·o) = v(q)`; both identities in T and the transport of rel rederived; (c) `rank Y + 1` | holds | none |
| 1.4 global forms | `gdef((q,1)ᵀ, W)`; `gdef((q), W)`; `gdef(pr, (q,1)·W)`; `jdef(W ⊕ 0, (1,ℓ)·W)` | `0`; `log abs q`; `log abs q`; `log ℓ` | holds | none |
| 2.1 definition | against the source structure; zero family; `c·rank` | (D1)–(D8) match the eight conditions of AAC26 LSD/ArakelovDegree.lean lines 51–62; zero family: (D8) at `(5,1)·W` gives `0 ≥ log(5/4)`, false; (D7) at `(1,q)·W`, `g = [[q,−1],[0,q]]` gives `0 ≥ log(q/6)`, false for `q ≥ 7`; `c ≤ 0` and `c ≥ 0` | definition is the intended object; Examples sentence false | R01 |
| 2.2 first consequences | ι empty; `W`, `0` in Sub(1); `J` empty | `2·deg = deg`; `−h(1) = −h(0) = 0 ≤ deg ≤ 0`; empty sum 0 | holds | none |
| 2.3 lines (headline) | `(q,1)`; `(0,1)`; `e_1 ∈ ℤ^n`; `v` and `d′v` | lower: `log d − log m − z·log 2` with `cost(v) = z·log 2`; upper: `gdef(pr, u·W) = log m − log d`; `[−log abs q − 2 log 2, −log abs q + 2 log 2]`; `[−log 2, 2 log 2] ∋ 0`; `[−log 2, n log 2] ∋ 0`; same bounds | holds | C01 (locator) |
| 3.1 chains | one coordinate; `W ⊕ U`, `v = (q)`; laws (a)–(d) | `(0, a_k·rank U − log(1+c_k))`; `X = (1−u)·log abs q`, `y = a₁u + a₂ − log 2`; relation equals AAC26 MDD/Count.lean lines 25–33 | holds | none |
| 3.2 unfolding | one coordinate; the two-coordinate chain; the induction step | `y = a_k − a_k(1 − rank U) − log(1+c_k)`; `v = [[1,0],[q,1]]`, `X = (1−u) log abs q`, `y = a₁+a₂ − a₁(1−u) − log 2`; step: `λ_0 = a_k`, `n_k = 1`, `c_j + n_j = c′_j + n_j(v′)` | holds | none |
| 3.3 entropy estimate | `ρ = κ = 1`, `v = (q)`; `v = (1 1)`, `u = 0`; a row with `n_j = 0` | both sides `h(u) + (1−u) log abs q`; `E = log 2 = h(0) + log 2`; contributes 0 against `log c_j ≥ 0` | holds; Jensen step `Σ η(w_i) ≤ η(s) + s·log n` checked | none |
| 3.4 chain bound | one coordinate; two coordinates | `a·u − log(1+c) ≤ a·u + h(u)`; `(1−u)(log abs q − a₁ + a₂) ≤ log 2 + h(u)` | holds | none |
| 3.5 joining | cut of `S₁ ⊕ S₂`; `g = (q)`, `S = W` | `gdef(pr) = 0`; `X′ ≥ log abs q`, `y′ ≥ −log 2`; induction of (a): `gdef(pr,S) + gdef(M_v, flat S) = gdef(pr′, M̃_v S) + gdef(M̃_v, S)` | holds | none |
| 4.1 induction principle | closure steps; P = "relabelled product of members of 𝒰" | `tS = pr([t;1]S)`; `S ∩ t⁻¹S′ = flat(G(S ⊕ S′))` with `G(x,z) = (tx − z, x)`; P passes (i)–(iii), (v) and fails at the diagonal | holds | none |
| 4.2 domination | `U` with weight 0; (d) for `g = (q)` on `W`; the four transports of (d) | `d = h − B ≤ 0` exactly; `log abs q + log 2`; total `E(U,a⁰) + r·Σ rank U_i − B − r·rank S − cost(g)` | holds | none |
| 4.3 finiteness | `m = 0`; column `v` | `X + y ≤ B + E(V,b)`; `gdef(t,S) ≤ gdef(pr, [t;1]S) < ∞`; `log d` | holds | none |
| 5.1 separation (headline) | `ℕ(1,0) + ℕ(−1,−1)`; `ℤ/2`; `ℕ(0,1)` on `V = 0`; the (H2) control | `c ∈ [0,1]`; `f = 0`, `t ≤ 0`; no `f`; no `f`; route: `k′s + ks′ = (0, k′ε + kε′)` | holds | none |
| 5.2 invariant separation | trivial group; one basis element; swap of two | reduces to 5.1; `f(b) ∈ [x, −y]` exactly under (K); solutions `[0,1]²`, invariant `(1/2,1/2)` | holds | N03 |
| 6.1 classes, dictionary | `[W ⊕ 0]`, `[0 ⊕ W]`, `[(1,1)W]`; (step) + (neg) of `W` | equal, equal, different; `(0, 0)` | holds | none |
| 6.2 composites | (a) with κ₂ empty; (b) `g = 1`; rescaling `(2g, 2R)`; (d) | value = γ of the (image) pair; `gdef(pr,S) − card·log 2`; unchanged; `−card(ι)·log 2` | holds | none |
| 6.3 amplification | Step A algebra; Step B induction; Step C; scalar on a step; line | `(α−r)N·rank S + q(s − NH) + (q+1)NG`; excess `L^k·H ≥ 0`; `(1 − 1/L)^j ≥ 1/2` for `j < k`, `L = 2k`; `−log 2`; `−2 log 2` | holds | C03 |
| 6.4 consistency | (step)+(neg); (cut)+(add) on `W ⊕ W`; (image)+(cut)+(neg) on `L_q` | `−h(u)`; `−2 log 2`; `−4 log 2`; cancellation `k(b+u)+e = k(a+t)+e` | holds | none |
| 7.1 existence (headline) | (Sp) for each of (i)–(v); the dictionary | `e_[flat S] = (cut) + e_[S] + (neg) of [pr S]` and the other four | holds | none |
| 7.2 one geometry | clause comparison | the four model clauses and (prime defect) agree in GaussianModelsFromPlanarPricesPartII §§5.2, 11.2 and EntropyProfilesAndGaussianModelsPartII §3.1; the first says so in its own scope section | holds | C03 |
| 7.3 convexity | midpoint; scaling | linear non-strict conditions; `deg(L_5) ≤ log(4/5) < 0`, and 0 is not a degree | holds | none |

**Sampled locators** (15 sections; the author flagged none as unverified). Each file was read through the sources service at commit 91ea0fd; none contains `sorry`.

- 1.3: MDD/Index.lean lines 74, 79, 100 (the two index identities and the rank of a preimage), MDD/ArithmeticCondition.lean lines 96–186. Supports (a)–(c) for the realisations of an arithmetic Gaussian geometry, as the README says.
- 2.1: LSD/ArakelovDegree.lean lines 49–62. Supports the definition on the mixed alphabet.
- 2.2: MDD/KerCongr.lean lines 191, 197, 226, 233; MDD/AddBound.lean lines 37–41.
- 2.3: see C01.
- 3.1: MDD/Count.lean lines 25–33 (relation), 91, 109, 128 (laws a–c); MDD/Matrix2.lean line 21 (d).
- 3.2: MDD/Index.lean lines 107–116 (the flag data with the two formulas), 133.
- 3.3: MDD/RelBound.lean lines 125–128; the source has no hypothesis `c_j + n_j ≥ 1` and relies on `log 0 = 0`, the README adds the hypothesis.
- 4.1: LSD/SubHI.lean lines 44–53; LSD/SubTopSumPermData.lean lines 112–155.
- 4.2: MDD/Bound.lean lines 19–22 and 27–108; MDD/Reindex.lean lines 48–112.
- 5.1: LSD/AddSubmonoidMaximal.lean lines 15, 36, 87–88.
- 6.1: MDD/IdealInclusion.lean lines 16–104; LSD/FinsuppLinearCombinationsInCompletion.lean lines 23–34; LSD/NonemptyArakelovDegree.lean line 18.
- 6.2: MDD/WordOneLe.lean lines 43–207.
- 6.4: MDD/GrothendieckAddGroupSuccNsmul.lean lines 40–106.
- 7.1: LSD/NonemptyArakelovDegree.lean line 18; LSD/FinsuppLinearCombinationsInCompletion.lean lines 93, 113, 135.
- 7.3: no locator; the statement is the roadmap's own and follows from the form of (D2)–(D8).
- Also opened, outside the sample: MDD/RedBound.lean line 117 and MDD/LogSum.lean lines 20, 90 (1.1), LSD/GramEqDet.lean line 157 (5.2), MDD/MvPolynomial.lean line 93 and MDD/AddNeTopNeTopOfLeNeTop.lean (6.3), MDD/ToFunElim2.lean line 127 (3.5).

**Supplier citations.** Every citation was resolved at the supplier's open head, or, for ArithmeticGaussianGeometries, in its package on the board (it is in the merge order and is not yet a pull request).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticGaussianGeometriesPartII §1.1 | yes | yes | (a): a system over R′ read over R |
| 1.1 | ArithmeticGaussianGeometriesPartII Layer 3 | yes | yes | the image defect; §3.2(b), (e) |
| 1.1 | ArithmeticGaussianGeometries §2.1 | yes (board package) | yes | (R4), kernel law in (a) |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §§3.1, 3.3, 7.2 | yes | yes | §3.3(a) for distinguished D ⊆ Y, any matrix; §7.2 in a Check |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axiom (iii) |
| 1.2 | ArithmeticGaussianGeometriesPartII §§3.1, 3.2 | yes | yes | §3.1(b), §3.2(a), (e) |
| 1.2 | ArithmeticGaussianGeometries §2.1 | yes (board package) | yes | (R2), monotone |
| 1.2 | LatticeSystemsWithRealScalingAndPlaces §7.2 | yes | yes | Check only |
| 1.3 | ArithmeticGaussianGeometries §2.1 | yes (board package) | yes | (d), at mass 1 |
| 1.3 | LatticeSystemsWithRealScalingAndPlaces §§3.3, 4.1, 7.2 | yes | yes | |
| 1.3 | ContinuousRankLatticesAndFiltrations §§9.2, 10.1, 10.2 | yes | yes | column image; axiom (ii); rank–nullity |
| 1.4 | ArithmeticGaussianGeometriesPartII §§3.2, 5.1, 5.3 | yes | yes | §3.2(a), (c), (d); (A13); §5.3(a) product formula |
| 2.1 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | gdef for integer matrices, every alphabet |
| 2.1 | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2 | yes | yes | action by rank-preserving morphisms; step family mapped onto itself |
| 2.1 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4 | yes | yes | |
| 2.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | F(zero) = const_0 |
| 2.2, 2.3 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | |
| 2.3 | ArithmeticGaussianGeometriesPartII §5.3 | yes | yes | |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 3.1 | ArithmeticGaussianGeometries §1.2; ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | truncation identity (c); (A5); Check only |
| 3.2 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 3.3 | EntropyProfilesAndGaussianModels §8.2 | yes | yes | allocations are ≥ 0, row sums 1, E over nonzero entries |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A14) with the flag of 3.2 |
| 3.4 | EntropyProfilesAndGaussianModels §8.2 | yes | yes | |
| 3.5 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrations §§9.1, 9.2, 9.4 | yes | yes | generated family: least family with 𝒰 and 0, closed under ∩, +, images, preimages |
| 4.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | |
| 4.2, 4.3 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4 | yes | yes | |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2 | yes | yes | |
| 6.1 | ContinuousRankLatticesAndFiltrations §§9.2, 9.3 | yes | yes | morphisms commute with images and preimages |
| 6.2 | ArithmeticGaussianGeometriesPartII §5.3 | yes | yes | |
| 6.2, 6.3 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 7.1 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (c), on every alphabet |
| 7.2 | GaussianModelsFromPlanarPricesPartII §§11.2, 11.3 | yes | yes | clauses defined in its §5.2 (C03) |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §3.1 | yes | yes | it calls a seed model on the binary alphabet a binary model |
| 7.2 | ArithmeticGaussianGeometriesPartII §6.2 | yes | yes | (c), on the mixed alphabet |
| 7.2 | ContinuousRankLatticesAndFiltrations §13.3 | yes | yes | |
| Conventions, Scope | ArakelovGeometryAndAbelianHeights §1.3 | yes (main) | yes | a different object, named as such |

**Library names at the pin** (file opened for each): `Real.binEntropy`, `Real.binEntropy_nonneg`, `Real.binEntropy_le_log_two` (`Mathlib/Analysis/SpecialFunctions/BinaryEntropy.lean`); `Real.negMulLog`, `Real.concaveOn_negMulLog` (`Mathlib/Analysis/SpecialFunctions/Log/NegMulLog.lean`); `ConcaveOn.le_map_sum` (`Mathlib/Analysis/Convex/Jensen.lean`); `zorn_le_nonempty₀` (`Mathlib/Order/Zorn.lean`); `Finset.gcd_eq_sum_mul` (`Mathlib/RingTheory/PrincipalIdealDomain.lean`); `one_add_mul_le_pow` (`Mathlib/Algebra/Order/Ring/Pow.lean`, hypothesis `−2 ≤ a`, met by `a = −1/L`); `ENNReal.tsum_add` (`Mathlib/Topology/Algebra/InfiniteSum/ENNReal.lean`); `Fintype.induction_empty_option` (`Mathlib/Data/Fintype/Option.lean`); `Algebra.GrothendieckAddGroup` (`Mathlib/GroupTheory/MonoidLocalization/GrothendieckGroup.lean`); `AddSubmonoid.LocalizationMap.eq_iff_exists` (additive form of the declaration in `Mathlib/GroupTheory/MonoidLocalization/Basic.lean`); `Matrix.fromRows`, `Matrix.fromCols`, `Matrix.fromBlocks`; `Nat.Primes`; `Finsupp.mapDomain`, `Finsupp.linearCombination`; `riesz_extension`, `exists_extension_of_le_sublinear` (`Mathlib/Analysis/Convex/Cone/Extension.lean`). One deprecated name, N02.

**Duplication.** Searched the roadmaps on main, the open pull requests and the board's packages by object: no other text states a cocycle identity for image defects, join defects, elimination chains, a separation theorem for submonoids of `V × ℝ`, or a degree in this sense. ArithmeticGaussianGeometriesPartII keeps subadditivity (its §3.2(b)) and its scope section says that this roadmap states the cocycle identity. The pinned Tau Ceti has only the classical Arakelov degree of hermitian bundles, a different object. Mathlib has no separation theorem over abelian groups; `riesz_extension` is for real vector spaces. No open pull request changes this roadmap or drops an id it cites, and main has no copy of it.

Overlap check: read ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII, EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals (no roadmap on main and none by results is listed as close); image defects and their subadditivity: ArithmeticGaussianGeometriesPartII, with the cocycle identity, joins and elimination maps owned here; binary models and their existence: GaussianModelsFromPlanarPricesPartII and EntropyProfilesAndGaussianModelsPartII, used here only; the sandwich theorem of GaussianModelsFromPlanarPricesPartII §3.2 and 5.1 here are different statements; nothing else shared.

**Completeness and organisation.** Every theorem has its hypotheses and, except 7.3 (the roadmap's own), a locator; every layer has Examples and Dependencies; every Check was evaluated and is true and discriminating. The layers are named by their mathematics, and their order is forced: Layer 2 needs 1.4, Layer 3 needs 1.3 and 1.4, Layer 4 needs 3.1 and 3.5, Layer 6 needs 4.3, Layer 7 needs 5.2 and 6.4; Layer 5 is free and stands where it is first used. All supplier ids on `*Needs:*` lines and in Dependencies carry the roadmap's full name and a sign.

**Lean.** A design has no `Suggested.lean`; this lane does not elaborate. Headlines for the package stage, from the Summary: the cocycle identity (1.1(b)), lines (2.3), separation (5.1, 5.2), existence (7.1, 7.2). 5.1 is statable against Mathlib alone.

Downstream use: every arithmetic Gaussian geometry has an Arakelov degree (7.1; the plan's consumers), 6 clauses: arithmetic Gaussian geometry on a coordinate alphabet → ArithmeticGaussianGeometriesPartII §5.1 and EntropyProfilesAndGaussianModels §1.1; step-generated → ContinuousRankLatticesAndFiltrations §9.4 with the steps of EntropyProfilesAndGaussianModelsPartII §5.1; gdef and its finiteness → ArithmeticGaussianGeometriesPartII §5.1 and 4.3; direct sums, `e·S`, `flat`, `pr`, `gS` → Conventions over ContinuousRankLatticesAndFiltrations §§9.1, 9.2; the action of 𝒢 → EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2; `h`, `max`, `cost` → Mathlib `Real.binEntropy` and the Conventions.

Downstream use: an arithmetic Gaussian geometry with an Arakelov degree exists (7.2), 4 clauses: a binary model exists → GaussianModelsFromPlanarPricesPartII §11.3; it is a seed model on the binary alphabet → the definitions in GaussianModelsFromPlanarPricesPartII §§5.2, 11.2 and EntropyProfilesAndGaussianModelsPartII §3.1; a geometry on the mixed alphabet → ArithmeticGaussianGeometriesPartII §6.2(c); a degree → 7.1.

Downstream use: the two-sided estimate for `deg(v·W)` (2.3; used by the planned Part II), 4 clauses: `v·W` step-generated → ContinuousRankLatticesAndFiltrations §9.2; `gdef(v, W) = log d` → 1.4(b), ArithmeticGaussianGeometriesPartII §5.3(a), Mathlib `Finset.gcd_eq_sum_mul`; lower bound → (D7), 2.2(a); upper bound → (D4), (D8), 1.4(a).

**Copyright.** The source is Lean code without prose. I set eight statements beside it (2.1, 3.1, 3.2, 3.3, 4.1, 4.2, 5.1, 6.2, at the lines given above): each is prose in the roadmap's own notation, no identifier of the source is used, and what agrees is the list of conditions the mathematics forces. The source has no table of contents; its two folders (MDD, LSD) are each cited across Layers 1–7, and no layer follows a folder.

Source independence: 8 passages compared with 1 source, none shared; largest share AAC26, 23 of 23 locators; contents compared with AAC26 (a tree of Lean files, no table of contents; layers against its two folders): independent.

Research link: the definition and the existence theorem are those of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by Sutherland), project 11 (abc, Roth, subspace theorem, class groups), where degrees on arithmetic Gaussian geometries feed its height estimates; rests on the README's consumers and the AAC26 files read. No refereed text is cited.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for AAC26 (a GitHub Lean repository, unrefereed, read at commit 91ea0fd), which carries the cocycle identity, the separation theorems and existence; the line estimate is derived here from its definition. Field: mathematics. No cited author is the design's author.

## Not verifiable

- The files cited for sections outside the sample were not opened: MDD/EvalDistinctElim.lean, MDD/SumSumSumCommFlat.lean, MDD/BlockDiagonalApplyToRealNatCast.lean, MDD/SubS.lean and SRI/ArithmeticGaussianGeometry.lean (3.4, 3.5, 6.3).
- Elaboration: not available in this lane, and a design has no Lean file.
- ArithmeticGaussianGeometries is read from its package on the board, not from a pull request of the roadmap repository; its §§1.2 and 2.1 may still change before it is ported.

## Source issues

- none

## For the human reviewers

- Scope: these statements are the roadmap's own, in neither Lean development as stated: 1.1–1.3 for every saturated realisation over a commutative ring, 2.3 for every integer column, 4.1 for every generated family over ℚ, 7.1 on every alphabet, 7.3.
- Licence: AAC26 is an Apache-2.0 GitHub repository of machine-written Lean, unrefereed. (D1)–(D8) follow, one for one and in the same order, the eight conditions of its structure in LSD/ArakelovDegree.lean; no identifier is reused.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "60463daf04fa58a2f42f214b598bb05737954ac5", "job": "REV-DESIGN-ArakelovDegreesOnArithmeticGaussianGeometries", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
