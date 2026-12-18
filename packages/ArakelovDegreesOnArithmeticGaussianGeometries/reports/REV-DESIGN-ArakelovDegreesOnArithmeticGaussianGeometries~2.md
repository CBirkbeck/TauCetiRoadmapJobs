<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38901#issuecomment-7853620000 -->
Review (claude) of ce186d4

Verdict: accepted

**Source independence:** 11 passages compared with 1 source, none shared; largest share AAC26, 23 of 23 locators; contents compared with AAC26 (a tree of Lean files, no table of contents; layers against its two folders): independent.

**Research link:** the definition and the existence theorem are those of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by Sutherland), project 11 (abc, Roth, subspace theorem, class groups), where degrees on arithmetic Gaussian geometries feed its height estimates; rests on the README's consumers and the AAC26 files read. No refereed text is cited.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for AAC26 (a GitHub Lean repository, unrefereed, read at commit 91ea0fd), which carries the cocycle identity, the separation theorems and existence; the line estimate is derived here from its definition. Field: mathematics. No cited author is the design's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. All seven remarks of the first round (one finding, three small corrections, three format notes) are repaired, and the repaired passages hold on the instances I recomputed. The fifteen sampled sections were rederived in full, their source files reread and every supplier citation resolved again at the suppliers' present texts; no stated result, route or Check is false. There are one small correction and two format notes, none blocking.

## C01 — The Check "Images are needed" of 4.1 is false when W = 0

Section 4.1 is stated for every submodule system N over ℚ with module W, and its first Check says that the property "relabelling of a product of members of 𝒰" fails for the diagonal `(1, 1)·W ∈ Sub(2)`, because a product containing every `(w, w)` "is W² and not the diagonal". For W = 0 the diagonal is `W²`, the property holds for every member of the family, and the sentence is untrue; the theorem itself is trivially true there. The Check is meant for a nonzero W (in an arithmetic Gaussian geometry W has mass 1). Add "for W ≠ 0" to the sentence. The Examples of Layer 4, which speak of the step family of 𝔄, need no change.

## N01 — In 7.3 the ambient product runs "over all pairs (ι, S)" with ι every finite type, which is not a set-indexed product. Since 6.1 already notes that the index sets `{1, …, n}` suffice, would 7.3 say the same (or speak of the family of functions `deg_ι`, with pointwise convergence)?

## N02 — The Summary's sentence "At each prime ℓ the data are a closed system T_ℓ …, a saturated realisation r_ℓ …, and the prime defect bound" reads as the whole definition, while ArithmeticGaussianGeometriesPartII §5.1 also asks for the action at ℓ with (A13) and the residue data (A15)–(A21). "Among the data at each prime are …" would be exact.

## Repairs of the first round, one by one

- **F01 (P2), repaired.** Layer 2, Examples now reads "The zero family, which satisfies (D2)–(D6) and fails (D7) and (D8)". The new Check of 2.1 ("The zero family fails (D7) too") and the new sentence in the last Check of 2.3 were recomputed (table below).
- **C01, repaired.** The locator of 2.3 now reads "MDD/AddBound.lean, which bounds the degree defect of a rational matrix on a step-generated subspace above by the size of its entries, and below for the multiplication matrix of a coprime pair; the cited files state no bound for deg(v·W) itself", followed by "The estimate … is this roadmap's, derived from (D4), (D7), (D8) and 1.4". I reread MDD/AddBound.lean: its statements concern `rationalMapDegreeDefect` and `integralMapDegreeDefect`, none bounds `deg` of a line.
- **C02, repaired.** Scope: "These lie outside this roadmap and are planned for ArakelovDegreesOnArithmeticGaussianGeometriesPartII". No roadmap of that name exists on main, among the open roadmaps, in the merge order or on the board, and the text no longer says otherwise.
- **C03, repaired.** 7.2 cites "(move), (normal), (add) and (prod), defined in GaussianModelsFromPlanarPricesPartII §5.2" and lists §5.2 on its `*Needs:*` line; 6.3 lists EntropyProfilesAndGaussianModelsPartII §5.3. The same addition was made in 2.1, 3.4, 6.1 (Checks) and 4.1. Both sections exist and state what is used (citation table).
- **N01, repaired.** "where the definition is a structure bundling the function with its eight conditions" (AAC26, LSD/ArakelovDegree.lean lines 49–62: `deg` and eight conditions).
- **N02, repaired.** The Conventions, 1.4 and the Mathlib contract cite `tsum_eq_iSup_sum` and `tsum_add`; both are in `Mathlib/Topology/Algebra/InfiniteSum/Order.lean` at the pin, and the `ENNReal` forms are deprecated there in their favour.
- **N03, repaired.** The Summary's invariant separation now has the form of 5.2: an action on ℬ and on constraints p, `c(p) ∈ ℤ^(ℬ)` equivariant, `γ(p)` invariant, (K) and (Sp), an invariant f.

The repaired patterns were looked for in the rest of the text: the six other Examples paragraphs were evaluated against their layers (all true); every `*Needs:*` line was read against its route and Checks (nothing missing); every cited Mathlib name was looked up for a deprecation at the pin (none).

## Verified sound

**Principles.** No route-specific shortcut: 1.1–1.3 for every saturated realisation over a commutative ring, 2.3 for every nonzero integer column, 4.1 for every generated family over ℚ, Layer 5 for every abelian group and every locally finite group, 7.1 on every coordinate alphabet. No re-planned roadmap, no upward or cyclic supply, no algorithm, no copied passage, no machine path, no pull-request number, no LaTeX delimiter. The README has no gap token and no "must provide" line: the three statements whose natural home is a supplier that is still a pull request (1.1–1.3, 3.3, 4.1) are stated here in sections of their own, each with the sentence naming the roadmap and layer it belongs with, and the plan records them with this roadmap as their place.

**Dependency check.** Output:

    candidate: ArakelovDegreesOnArithmeticGaussianGeometries is not in the merge order yet; checked as if placed after ArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)
    depcheck: 45 roadmaps, 157 edges, 0 problem(s)

No UPWARD or CYCLE line. The seven suppliers all precede the place it takes. All supplier ids on `*Needs:*` lines and in Dependencies paragraphs carry the roadmap's full name and a sign.

**Adversarial table** (the repaired passages, the fifteen sampled sections, the headlines).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 Check, zero family fails (D7) (new) | `S = (1,q)·W`, `g = [[q,−1],[0,q]]`, q = 6, 7 | `g(1,q)ᵀ = (0,q²)ᵀ`, `gS = 0 ⊕ W`; cocycle: `2·log q + 0 = gdef(g,S) + 0`; `cost(g) = log 3 + log 2`, `max(g) = q`; (D7) for 0: `0 ≥ log(q/6)`; q = 6 gives `0 ≥ 0` (holds), q = 7 gives `0 ≥ log(7/6)` (fails) | true for q ≥ 7 as stated | none |
| 2.3 Check, last sentence (new) | same instance, any degree | `deg(S) ≤ −log q + 2·log 2`; right side of (D7) `≤ log 4 − log 6 = log(2/3) < 0 = deg(0 ⊕ W)` | true | none |
| 2.1 Check, multiples of rank (reworded) | `deg = c·rank` | (D2) at W: `c ≤ 0`; (D6) at W: `c ≥ −h(1) = 0` | true | none |
| Layer 2 Examples (repaired) | zero family | (D2)–(D6) hold with `0 ≥ −h ≥ −log 2`; (D8) at `(5,1)·W`: `0 ≥ log 5 − 2·log 2 = log(5/4)` fails; (D7) as above | true | none |
| Summary, invariant separation (repaired) | ℬ = {b}, `c(p±) = ±e_b`, γ = x, y | (K) ⇔ `x + y ≤ 0`; solutions `f(b) ∈ [x, −y]` | agrees with 5.2 | none |
| 1.1(b) cocycle (headline) | route; `s = 0`; `t = diag(1,ℓ)`, `s = (1 0)`, `S = W²` | `Y ∩ ker s = r(t(S ∩ ker st))`, `X ∩ ker s = t·r(S ∩ ker st)`; `ldef(t,S) = ldef(t,S)`; `0 + 1 = 0 + 1` | holds | none |
| 1.3 elimination maps | both identities in T; transport of rel; κ empty; `u = (q)`, `S = W ⊕ 0` | `ker M_u ∩ o^ι = e(u)·o`; `M_u P = Y₁`, `M_u(P ∩ Q) = Y₁ ∩ B₁`, kernel term `rel(e(u)o, e(u)o) = 0`; `0 = 0`; `rel(o², o ⊕ q·o) = v(q) = rel(o, q·o)`; (c) `rank Y + 1` | holds | none |
| 2.1 definition | against the source structure; `g = (q)` on W; `W ⊕ W` | (D1)–(D8) are the eight conditions of AAC26 LSD/ArakelovDegree.lean lines 51–62, in sense and sign; (D7): `deg W ≥ deg W − log 2`; (D8): `2·deg W ≥ deg(W ⊕ W) − 2·log 2` | the intended object | none |
| 2.3 lines (headline) | general v; `n = 1`, `v = (q)`; `(0,1)`; `e_1` | lower: `log d − log m − z·log 2`; upper: `gdef(pr,u·W) = log m − log d`, so `deg ≤ −log(m/d) + n·log 2`; `−log 2 ≤ 0 ≤ log 2`; `[−log 2, 2·log 2] ∋ 0`; `[−log 2, n·log 2] ∋ 0` | holds | none |
| 3.1 chains | one coordinate; `W ⊕ U`, `v = (q)`; (c) | `(0, a_k·rank U − log(1 + c_k))`; `X = (1−u)·log abs q`, `y = a₁u + a₂ − log 2`; `log(1+m+n) ≤ log(1+m) + log(1+n)` | holds; relation equals AAC26 MDD/Count.lean lines 25–33 | none |
| 3.2 unfolding | induction step; the two-coordinate chain | y: `Σa − a_k + a_k(rank S − rank M_vS) − log(1 + c_k) − …`, `c′_j + n_j(v′) = c_j + n_j(v)`; `v = [[1,0],[q,1]]`, `X = (1−u)·log abs q`, `y = a₁ + a₂ − a₁(1−u) − log 2` | holds | none |
| 3.3 entropy estimate | `ρ = κ = 1`, `v = (q)`; `v = (1 1)`, `u = 0`; a zero row | both sides `h(u) + (1−u)·log abs q`; `log 2 = h(0) + log 2`; contributes `0 ≤ log c_j`; Jensen: `Σ η(w_i) ≤ η(s) + s·log n` | holds | none |
| 3.5 joining | (a) induction; (b) `g = (q)`, `S = W` | `gdef(M̃_v,S) + gdef(pr′,M̃_vS) = gdef(pr,S) + gdef(M_v, flat S)`, so `X″ = X + X′ + gdef(pr,S)`; `gdef(N, S ⊕ 0) = gdef(g,S)`, rank drops 0, counters `n_k(g)`; `X′ ≥ log abs q`, `y′ ≥ −log 2` | holds | none |
| 4.1 induction principle | closure steps; the Check; `W = 0` | `tS = pr([t;1]S)`; `S ∩ t⁻¹S′ = flat(G(S ⊕ S′))`, `G(x,z) = (tx − z, x)`; diagonal `≠` any product when `W ≠ 0`; for `W = 0` diagonal `= W²` | theorem holds; Check needs `W ≠ 0` | C01 |
| 4.2 domination | `U` with weight 0, μ empty; (d) constants; `g = (q)` on W | only chain `(0, 0)`, so `d ≤ 0`, least constant `h(rank U)`; total `−cost(g) − r(rank S + rank V) + E(U,a⁰) − B + r(Σ rank U_i + rank V)` `= E_new − (B + r·rank S + cost(g))`; `log abs q + log 2` | holds | none |
| 5.1 separation (headline) | `ℕ(1,0) + ℕ(−1,−1)`; the (H2) control | `ca + (1−c)b ≥ 0` for all a, b ⇔ `c ∈ [0,1]`; no f with `t ≤ f(1)` for all t | holds | none |
| 5.2 invariant separation (headline) | route of (H1); swap of two | trace kills `e_(gb) − e_b` for `g ∈ s`; `card(H)·t ≤ 0`; solutions `[0,1]²` | holds | none |
| 6.2 composites | (a) with κ₂ empty; (b); rescaling; (d); a line | value = γ of (image); `gdef(pr,S) − card·log 2`; `(R′g, R′R)` unchanged; `−card(ι)·log 2`; `−log abs q − 2·log 2` | holds | none |
| 6.3 amplification | Step B recursion; Step C | `σ_(k+1) = L^(k+1) + (L−1)σ_k`, excess `L^k·H ≥ 0`; `σ_k ≥ k·L^k/2` for `L = 2k`, so `val·k/2 ≤ B` | holds | none |
| 6.4 consistency | the five kinds in 𝒩; (cut)+(add) on `W ⊕ W`; the line | (neg): `t = b`; (step): `u = [U]`, `γ = −h`; `−2·log 2`; `(−log abs q − 2 log 2) + (log abs q − 2 log 2) + 0 = −4·log 2`; `kv + w ≤ kh` | holds | none |
| 7.1 existence (headline) | (Sp) for (i)–(v) | `e_[flat S] = (cut) + e_[S] + (neg) of [pr S]`; `e_[gS] = (image) + e_[S]`; `e_[S ⊕ S′] = (add) + e_[S] + e_[S′]` | holds | none |
| 7.2 one geometry | clause comparison at the suppliers | same data and the clauses (move), (normal), (add), (prod), (prime defect) in GaussianModelsFromPlanarPricesPartII §§5.2, 11.2 and EntropyProfilesAndGaussianModelsPartII §3.1 | holds | none |
| 7.3 convexity | scaling by λ | `deg(L_5) ∈ [−log 20, log(4/5)]`, so `λ·deg` fails the upper bound for `λ < log(5/4)/log 20` | holds | N01 |

For the nine sections outside the sample that no repair touched (1.2, 1.4, 2.2, 3.4, 4.3, 5.1, 5.2, 6.1, 6.3) the first round's rows carry computed values; I recomputed the Checks of 1.2, 1.4, 3.4 and 6.1 as well and they agree.

**Sampled locators** (the author flagged none as unverified). The files were read through the sources service at the commit the manifest records; none contains `sorry`.

- 1.1: MDD/RedBound.lean line 117 (the local identity with the kernel term), MDD/LogSum.lean lines 20 (restriction) and 90 (the global cocycle identity). For the realisations of an arithmetic Gaussian geometry, as the README says.
- 1.3: MDD/Index.lean lines 74, 79, 100 ((a), (b), (c)); MDD/ArithmeticCondition.lean line 96.
- 2.1: LSD/ArakelovDegree.lean lines 49–62.
- 2.3: MDD/AddBound.lean; the locator now describes it correctly.
- 3.1: MDD/Count.lean lines 25–33, 91, 109, 128; MDD/Matrix2.lean line 21.
- 3.2: MDD/Index.lean lines 107–116 and 133.
- 3.3: MDD/RelBound.lean lines 125–128 (without the hypothesis `c_j + n_j ≥ 1`, which the README adds; with `log 0 = 0` the bound holds either way).
- 3.5: MDD/ToFunElim2.lean lines 127–130 (the cut, with the inequality for X″); MDD/Matrix2.lean line 72 (the injective image).
- 4.1: LSD/SubHI.lean lines 44–53.
- 4.2: MDD/Bound.lean lines 19–22, 27, 42–64, 86, 108.
- 6.2: MDD/WordOneLe.lean lines 43–66, 85, 104.
- 6.4: MDD/GrothendieckAddGroupSuccNsmul.lean lines 40, 59, 75, 81–102.
- 7.1, 7.2: LSD/NonemptyArakelovDegree.lean lines 18–51.
- 7.3: no locator; the statement is the roadmap's own.

**Supplier citations**, resolved again: at the supplier's open head, or, for ArithmeticGaussianGeometries, in its design on the board (it is in the merge order and is not yet a pull request).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticGaussianGeometriesPartII §1.1 | yes | yes | a system read over A |
| 1.1 | ArithmeticGaussianGeometriesPartII Layer 3 | yes | yes | the image defect; §3.2(b), (e) |
| 1.1, 1.2, 1.3 | ArithmeticGaussianGeometries §2.1 | yes (board) | yes | (R2), (R4), kernel law (a), preimages at mass 1 (d) |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §§3.1, 3.3, 7.2 | yes | yes | §3.3(a) for distinguished D ⊆ Y and any matrix |
| 1.1, 1.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (ii), (iii) |
| 1.2 | ArithmeticGaussianGeometriesPartII §§3.1, 3.2 | yes | yes | §3.1(b), §3.2(a), (e) |
| 1.2, 1.3 | LatticeSystemsWithRealScalingAndPlaces §§3.3, 4.1, 7.2 | yes | yes | closed systems are lattice systems by §4.1 |
| 1.3 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | column image; rank–nullity |
| 1.4 | ArithmeticGaussianGeometriesPartII §§3.2, 5.1, 5.3 | yes | yes | §3.2(a), (c), (d); (A13); §5.3(a) |
| 2.1 | ArithmeticGaussianGeometriesPartII §§5.1, 5.3 | yes | yes | gdef for integer matrices |
| 2.1 | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3 | yes | yes | §5.2: the step family mapped onto itself; §5.3: F(zero) = const_0 |
| 2.1 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4 | yes | yes | generated family: least with 𝒰 and 0, closed under ∩, +, images, preimages |
| 2.2 | EntropyProfilesAndGaussianModelsPartII §5.3; ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | |
| 2.3 | ArithmeticGaussianGeometriesPartII §5.3; ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 3.1 | ArithmeticGaussianGeometries §1.2; ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | truncation identity (c) for pure S ⊆ S′; (A5); Check only |
| 3.2 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 3.3 | EntropyProfilesAndGaussianModels §8.2 | yes | yes | w ≥ 0, zero where v is, row sums 1, E over nonzero entries |
| 3.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A14) with exactly the flag and column sums of 3.2 |
| 3.4 | EntropyProfilesAndGaussianModels §8.2; EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | the second in a Check |
| 3.5 | ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrations §§9.1, 9.2, 9.4 | yes | yes | |
| 4.1, 4.2 | EntropyProfilesAndGaussianModelsPartII §5.3 | yes | yes | W and 0 are step subspaces |
| 4.2, 4.3 | ContinuousRankLatticesAndFiltrations §§9.2, 9.4 | yes | yes | |
| 6.1 | EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2, 5.3 | yes | yes | |
| 6.1 | ContinuousRankLatticesAndFiltrations §§9.2, 9.3 | yes | yes | |
| 6.2 | ArithmeticGaussianGeometriesPartII §5.3; ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 6.3 | EntropyProfilesAndGaussianModelsPartII §5.3; ContinuousRankLatticesAndFiltrations §§9.2, 10.2 | yes | yes | |
| 7.1 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (c): 𝒢 is locally finite |
| 7.2 | GaussianModelsFromPlanarPricesPartII §§5.2, 11.2, 11.3 | yes | yes | §5.2 defines the four clauses; §11.3: a binary model exists |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §3.1 | yes | yes | a binary model there is a seed model on the binary alphabet |
| 7.2 | ArithmeticGaussianGeometriesPartII §6.2 | yes | yes | (c), from a binary seed model, on the mixed alphabet |
| 7.2 | ContinuousRankLatticesAndFiltrations §13.3 | yes | yes | |
| Conventions, Scope | ArakelovGeometryAndAbelianHeights §1.3 | yes (main) | yes | a different object, named as such |

The one citation an automatic resolver does not find, ArithmeticGaussianGeometries §2.1, is real: that roadmap is in the merge order and its design is on the board, with §2.1 as cited.

**Library names at the pin** (each opened): `tsum_eq_iSup_sum`, `tsum_add` (`Mathlib/Topology/Algebra/InfiniteSum/Order.lean`); `Real.binEntropy`, `Real.binEntropy_nonneg`, `Real.binEntropy_le_log_two` (`Mathlib/Analysis/SpecialFunctions/BinaryEntropy.lean`); `Real.negMulLog`, `Real.concaveOn_negMulLog` (`Mathlib/Analysis/SpecialFunctions/Log/NegMulLog.lean`); `ConcaveOn.le_map_sum` (`Mathlib/Analysis/Convex/Jensen.lean`); `zorn_le_nonempty₀` (`Mathlib/Order/Zorn.lean`); `Finset.gcd_eq_sum_mul` (`Mathlib/RingTheory/PrincipalIdealDomain.lean`); `one_add_mul_le_pow` (`Mathlib/Algebra/Order/Ring/Pow.lean`, hypothesis `−2 ≤ a`); `Algebra.GrothendieckAddGroup` (additive form in `Mathlib/GroupTheory/MonoidLocalization/GrothendieckGroup.lean`); `AddSubmonoid.LocalizationMap.eq_iff_exists` (additive form in `Mathlib/GroupTheory/MonoidLocalization/Basic.lean`); `Fintype.induction_empty_option` (`Mathlib/Data/Fintype/Option.lean`); `Matrix.fromRows`, `Matrix.fromCols` (`Mathlib/Data/Matrix/ColumnRowPartitioned.lean`), `Matrix.fromBlocks` (`Mathlib/Data/Matrix/Block.lean`); `Nat.Primes`; `Finsupp.mapDomain`, `Finsupp.linearCombination`; `riesz_extension`, `exists_extension_of_le_sublinear` (`Mathlib/Analysis/Convex/Cone/Extension.lean`). None is deprecated. The pinned Tau Ceti has no submodule system, saturated realisation, image defect or degree in this sense.

**Duplication.** Searched the roadmaps on main, the open roadmaps and the board by object: no other text states join defects, elimination chains, the amplification lemma, an induction principle for generated families, or a separation theorem by a maximal submonoid. ArithmeticGaussianGeometriesPartII keeps subadditivity (its §3.2(b)) and says in its scope that this roadmap states the cocycle identity; EntropyProfilesAndGaussianModels and its Part II and ArithmeticGaussianGeometriesPartII name this roadmap as a consumer of exactly the sections it cites. No open pull request changes this roadmap or drops an id it cites, and main has no copy of it.

Overlap check: read ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII, EntropyProfilesAndGaussianModels, LatticeSystemsWithRealScalingAndPlaces (no roadmap on main and none by results is listed as close); image defects and their subadditivity: ArithmeticGaussianGeometriesPartII, with the cocycle identity, joins and elimination maps owned here; binary models and their existence: GaussianModelsFromPlanarPricesPartII, with seed models in EntropyProfilesAndGaussianModelsPartII, used here only; rank–nullity for nested subspaces: LatticeSystemsWithRealScalingAndPlaces, used here only; nothing else shared.

**Completeness and organisation.** Every theorem has its hypotheses and, except 7.3 (the roadmap's own), a locator; every layer has its dependencies; every Check was evaluated, is true (C01 apart) and tests something. The layers are named by their mathematics and their order is forced: Layer 2 needs 1.4, Layer 3 needs 1.3 and 1.4, Layer 4 needs 3.1, 3.4 and 3.5, Layer 6 needs 4.3, Layer 7 needs 5.2 and 6.4; Layer 5 is free and stands before its first use.

**Lean.** A design has no `Suggested.lean`; this lane does not elaborate. Headlines for the package stage, from the Summary: the cocycle identity (1.1(b)), lines (2.3), separation (5.1, 5.2), existence (7.1, 7.2). 5.1 and 5.2 are statable against Mathlib alone.

Downstream use: every arithmetic Gaussian geometry has an Arakelov degree (7.1; named by all six planned consumers), 6 clauses: arithmetic Gaussian geometry on a coordinate alphabet → ArithmeticGaussianGeometriesPartII §5.1 and EntropyProfilesAndGaussianModels §1.1; step-generated → ContinuousRankLatticesAndFiltrations §9.4 with the steps of the Conventions; gdef and its finiteness → ArithmeticGaussianGeometriesPartII §5.1 and 4.3; direct sums, `e·S`, `flat`, `pr`, `gS` → Conventions over ContinuousRankLatticesAndFiltrations §§9.1, 9.2; the action of 𝒢 → EntropyProfilesAndGaussianModelsPartII §§5.1, 5.2; `h`, `max`, `cost` → Mathlib `Real.binEntropy` and the Conventions.

Downstream use: an arithmetic Gaussian geometry with an Arakelov degree exists (7.2), 4 clauses: a binary model exists → GaussianModelsFromPlanarPricesPartII §11.3; it is a seed model on the binary alphabet → GaussianModelsFromPlanarPricesPartII §§5.2, 11.2 and EntropyProfilesAndGaussianModelsPartII §3.1; a geometry on the mixed alphabet → ArithmeticGaussianGeometriesPartII §6.2(c); a degree → 7.1.

Downstream use: the two-sided estimate for `deg(v·W)` (2.3; used by the planned Part II), 4 clauses: `v·W` step-generated → ContinuousRankLatticesAndFiltrations §9.2; `gdef(v, W) = log d` → 1.4(b), ArithmeticGaussianGeometriesPartII §5.3(a), Mathlib `Finset.gcd_eq_sum_mul`; lower bound → (D7), 2.2(a); upper bound → (D4), (D8), 1.4(a).

**Copyright.** The source is Lean code without prose. I set eleven statements beside it (1.1, 2.1, 3.1, 3.2, 3.3, 3.5, 4.1, 4.2, 6.2, 6.4, 7.1, at the lines given above): each is prose in the roadmap's own notation, none of the source's identifiers is used, and what agrees is the list of conditions the mathematics forces. The source has no table of contents; its two folders are each cited across Layers 1–7 and no layer follows a folder. Nothing is taken over as it stands.

Source independence: 11 passages compared with 1 source, none shared; largest share AAC26, 23 of 23 locators; contents compared with AAC26 (a tree of Lean files, no table of contents; layers against its two folders): independent.

Research link: the definition and the existence theorem are those of the Alpöge–Anonymous–Claude Lean development (2026, readable edition by Sutherland), project 11 (abc, Roth, subspace theorem, class groups), where degrees on arithmetic Gaussian geometries feed its height estimates; rests on the README's consumers and the AAC26 files read. No refereed text is cited.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit for AAC26 (a GitHub Lean repository, unrefereed, read at commit 91ea0fd), which carries the cocycle identity, the separation theorems and existence; the line estimate is derived here from its definition. Field: mathematics. No cited author is the design's author.

## Not verifiable

- The files cited only for sections outside the sample were not reopened this round: MDD/KerCongr.lean, MDD/MvPolynomial.lean, MDD/AddNeTopNeTopOfLeNeTop.lean, MDD/SumSumSumCommFlat.lean, MDD/BlockDiagonalApplyToRealNatCast.lean, MDD/SubS.lean, MDD/IdealInclusion.lean, LSD/GramEqDet.lean, LSD/AddSubmonoidMaximal.lean and SRI/ArithmeticGaussianGeometry.lean.
- Elaboration: not available in this lane, and a design has no Lean file.
- ArithmeticGaussianGeometries is read from its design on the board, not from a pull request of the roadmap repository; its §§1.2 and 2.1 may still change before it is ported.

## Source issues

- none

## For the human reviewers

- Scope: these statements are the roadmap's own, in neither Lean development as stated: 1.1–1.3 for every saturated realisation over a commutative ring, 2.3 for every integer column, 4.1 for every generated family over ℚ, 7.1 on every alphabet, 7.3.
- Licence: AAC26 is an Apache-2.0 GitHub repository of machine-written Lean, unrefereed, recorded as an author's page. (D1)–(D8) follow, one for one and in the same order, the eight conditions of its structure in LSD/ArakelovDegree.lean; no identifier is reused.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ce186d41d0284246db1c1b8319051ded447d7540", "job": "REV-DESIGN-ArakelovDegreesOnArithmeticGaussianGeometries~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
