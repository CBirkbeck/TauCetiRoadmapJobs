<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37472#issuecomment-7815991156 -->
Red team round 1 pass a (claude) of 594f85f

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: probability and lattice theory, mathematics. The headline targets (Gram formula, box inequality, Gaussian chain law) and the central notions (entropy profile, column functional axioms, integrated column rank) are carried only by AAC26, a GitHub repository of machine-written Lean (venue read from the fetched files' addresses and the manifest: no journal, no publisher); no refereed source found in the README. Authors of AAC26 do not match the pull request's author. Lowest rung is close to the pins (Mathlib `Setoid`, Tau Ceti `labelEntropy`).
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 11 passages compared with 1 source (statement against code; the cited files have no prose), none shared beyond formulas; largest share AAC26, 86 of 86 locators; contents compared with AAC26's folder structure: independent.

**Research link:** none found. The README's only source is AAC26 (Alpöge, Anonymous and Claude, readable edition by Sutherland, 2026), a machine-written Lean development; the README names only planned roadmaps of the same family as users, and no published result that states or uses the headline targets.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline target rests on one machine-written, unrefereed Lean repository (AAC26); no refereed source states the central notions. No finding (P1, P2). Five small corrections and one format note, none blocking. All 47 sections and all 51 declarations were read and recomputed; the mathematics held everywhere, including in the places where the README states more than its source proves (lifts for negative shifts, the Gram formula on every alphabet with negative times, Layers 9–10 over a commutative ring). What is left concerns the supplier addition's Lean carrier and descriptions of the source.

## C01 — The Lean declaration of the supplier addition is stated on Tau Ceti's entropy, while the supplier's own file defines and uses its own `labelEntropy` and its README says it consumes nothing from Tau Ceti

A reader of EntropyAndSourceCoding after the port would find one theorem of Layer 1 about a different constant from the other theorems of that layer, and a contracts line that is no longer accurate. `TauCetiRoadmap/EntropyAndSourceCoding/Suggested.lean` on main imports only Mathlib and declares `labelEntropy` in its namespace (its line "Copied from ProbabilisticAndMetricNumberTheory §5.1a"), and its README has "### From Tau Ceti — Nothing is consumed." The unit `packages/EntropyProfilesAndGaussianModels/additions/entropy-coarsening-equality.lean` adds `import TauCeti.InformationTheory.LabelEntropy` (and a second `import Mathlib`) and states the theorem for `TauCeti.labelEntropy`. The two bodies are the same sum of `negMulLog` of fibre masses, so the statement is true on either carrier; I recomputed its three Checks (0 < log 2; log 2 = log 2 with g injective on the two charged values only; log 3 − (2/3) log 2 ≈ 0.6365 < 1.0986).

Either of two small changes would do. State the declaration on the supplier's own `labelEntropy` (fully qualified, no Tau Ceti import), and change the clause "whose statement is on this carrier" in the Tau Ceti contracts of this README to say that the bodies agree. Or keep the Tau Ceti carrier and add, with the unit, one sentence to the supplier's "From Tau Ceti" list naming `TauCeti.labelEntropy` as used by 1.4.

## C02 — Several source lines cite AAC26 for statements that the cited files prove only under stronger hypotheses, without the words "this roadmap's" used elsewhere

A reader who opens the cited file expects the statement and finds a narrower one; an implementer who plans to port the source's proof is short of the general case. The README already marks 2.4(b), 6.2, 7.3(b), 8.6 and 10.4 as its own; the following are not marked, though the Generality paragraph of the Conventions states the wider form:

- 4.4, 4.5 and 5.3(d), lifts for every real ϱ: the source proves preservation of filtrations, the sum law and the common-chain statements for ϱ ≥ 0 (AAC26, PP/BlockCopies.lean lines 78 and 131; PP/PartitionPathNorm.lean lines 32–42).
- 5.6, the Gram formula: the source's chain data and its times are on the binary alphabet, for filtrations that are ⊥ at times t ≤ 0, with ξ_i ≥ 0 (AAC26, PP/AntitoneCastSucc.lean lines 82–90 and 122–131).
- 4.6 and 4.7, block copies and weighted copy sums "on any coordinate alphabet": the source's structures are on the mixed alphabet (AAC26, PP/BlockCopies.lean lines 254–270 and 292–300).
- Layers 9 and 10 "over every commutative ring": the cited files of SRI and GM/BinaryGaussianModel.lean work over a field (AAC26, SRI/AtTopGe.lean line 21, SRI/CardIdentity.lean line 20, SRI/BotLtStep.lean line 19, SRI/GaussianRealSub.lean line 20, SRI/IntegralCongrAeOfForallEq.lean lines 21 and 132, GM/BinaryGaussianModel.lean line 24).
- 8.7: the source's theorem takes the Gaussian functional axioms and a further package of hypotheses on f (AAC26, SRI/CoordLeWithZero.lean lines 170–172), where 8.7 assumes only CA(Q, f) and f ≤ J.

I checked each wider statement directly (rows 4.4, 4.5, 5.4, 5.6, 8.7, 9.2–9.6 of the table below): the routes use no sign of ϱ, no property of the binary alphabet, no division, and only add, diag, mono, triangular and raise. So nothing is false. The repair is a clause at each source line, in the form the README already uses: "the source proves this for ϱ ≥ 0 / on the binary alphabet for nonnegative filtrations / on the mixed alphabet / over a field / under the Gaussian functional axioms; the general form is this roadmap's."

## C03 — The source line of 9.3 names SRI/CardIdentity.lean, which holds only the equality case of the box inequality

A reader looking there for the identity-matrix or one-row formula finds one theorem, the equality icr(v, (y_i ⊞ z), β) = icr(v, y, β) + card(ρ)·m(z) under independence (AAC26, SRI/CardIdentity.lean lines 23–25), which 9.5 already cites correctly. Remove that file from the source line of 9.3, or name the file that holds the identity-matrix formula.

## C04 — The sentence "None of its machine-made identifiers is used, no declaration or field name of the companion Lean file is one of its declaration or field names" is not exact

The sentence, in the Sources item of the Conventions (line 52), is what a licence reader relies on. Two field names of the companion file, `strict` and `val_bot` (in the structures restated from ContinuousRankLatticesAndFiltrations), are field names of the source (AAC26, P/Framework/SubmoduleSystems/MeasuredSystems/RealValuedLattice.lean lines 20 and 34). And the README's axiom labels add, diag, mono, triangular, move, context, raise, prime, le, star, unit, scale, convex and pair are the field names of the source's three axiom structures (AAC26, PP/PartitionPathsAndColumnAxioms.lean lines 157–199). No declaration name coincides (I compared all 51 against the 4544 declaration names of the 343 cached files of the source). Say instead that no declaration name of the companion file is one of the source's, that the axiom labels are the source's field names, and that `strict` and `val_bot` come with the supplier's definitions.

## C05 — Layer 6 is said to belong with ContinuousRankLatticesAndFiltrations 7.2, but the route of 6.2(b) goes through ContinuousRankLatticesAndFiltrationsPartII

The opening of Layer 6 (line 639) and the Scope paragraph (line 1254) say the layer belongs with the laws of convolution of the base roadmap. 6.2(b) takes (a·z) ∗ (b·z) = (a + b)·z from Part II 4.2(d) and 7.2, which rest on the base roadmap; moved as it stands to the base roadmap it would cite a later roadmap. The identity has a direct proof from the base alone: for a, b > 0 the values (a·z)_s ⊓ (b·z)_(c−s) = z_(max(s/a, (c−s)/b)), and the join over s is z_(c/(a+b)), attained at s = ac/(a + b); left-continuity gives the regularisation, and a scalar 0 gives const_0, the unit of ∗. Either give this route (then the whole layer rests on the base roadmap), or say that 6.1 and 6.2(a) belong with 7.2 there and 6.2(b) with Part II.

## N01 — The section comments of the Lean file are not in README order

"Layer 8" (the closure conditions) stands before "Layer 6"; the renaming predicate of 2.1 stands under "Layer 4"; G of 8.4 under "Layer 10"; the unit-column condition of the Conventions under "Layer 9". The order is forced by use (a definition before the first statement that needs it); a word in the comments saying so would spare a reader the search.

## Verified sound

Counts: 51 declarations read (9 theorems, 41 definitions and structures, 1 instance); 47 README sections read, with every Check and Example; 86 file locators into AAC26 in 47 source lines: all 20 cited files exist in the worker's copy of the source, the declarations of 19 were listed and read, and for 17 sections (4.1, 4.2, 4.4–4.6, 5.1, 5.3, 5.6, 8.1–8.4, 8.6, 8.7, 9.2, 9.5, 10.1) the statement was matched to a declaration of the cited file; 79 Check bullets evaluated, none false and none vacuous; 74 supplier citations in needs lines resolved at the suppliers' current texts (table below); 21 Mathlib and 15 Tau Ceti names opened at the pins.

Dependency check, as run: `depcheck: 39 roadmaps, 131 edges, 0 problem(s)`. No UPWARD or CYCLE line. Suppliers: ContinuousRankLatticesAndFiltrations (place 6 of the merge order), RealisationOfMatrixRankFunctionals (8), ContinuousRankLatticesAndFiltrationsPartII (498), this roadmap (499); ProbabilisticAndMetricNumberTheory, EntropyAndSourceCoding and GaussianTailsAndOrthantProbabilities are on main.

Lean file. It has no `variable`, `include` or `set_option` line, so no declaration can lose a section binder; every binder is in the declaration's own signature, and I compared each of the 51 elaborated types the worker supplied with its README statement (no Lean was run in this pass). The 15 definitions restated from suppliers were compared, whitespace-normalised, with the suppliers' companion files at their open heads: all 12 from ContinuousRankLatticesAndFiltrations, `constFiltration` and `filtrationDilation` from Part II and `colSpan` from RealisationOfMatrixRankFunctionals are identical. No declaration is padding: each definition is used by a headline, and no theorem follows from one library lemma. The four headlines of the Summary (5.6, 6.2, 9.5, 10.3) are all stated; none is replaced by a stand-in.

Ownership. Searched the roadmaps on main and the open roadmap pull requests, by object, for the entropy profile, the coordinate alphabet, the renaming group, the profile pairing, row allocations, the integrated column rank and the Gaussian chain law: no other roadmap states them (the two supplier roadmaps mention this roadmap as a planned user only). The equality case of relabelling is stated nowhere else (main, the open revision of EntropyAndSourceCoding, the pinned Tau Ceti, whose `labelEntropy_comp_of_injective` is the injective case only). The planned consumers named in the README are neither on main, nor open, nor on the board, and the README says "planned" for each.

Supplier addition. The unit 1.4 belongs to Layer 1 of EntropyAndSourceCoding (its 1.1 has the relabelling lemma and the nonnegativity of conditional entropy, both used); 1.4 is the next free id after 1.3 and is cited nowhere in that README; the unit has the form of 1.3 (heading, statement, Route, Checks, needs line last), no record line and no source line, and its route derives the statement from 1.1 and the chain rule of ProbabilisticAndMetricNumberTheory §5.1a. The second record (Layer 6 of this roadmap, for a supplier that is still a pull request) is stated here with the sentence saying where it belongs.

### Declarations of `Suggested.lean`

Context for all: namespace `TauCetiRoadmap.EntropyProfilesAndGaussianModels`, no section variables, universes `u v` declared.

| declaration | binders that matter | instances tried and values | result |
|---|---|---|---|
| `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `supConv`, `degreeIntegral`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem` (12) | as in the supplier | text identical to ContinuousRankLatticesAndFiltrations' file; `filtrationDist`² = E[((s−t)⁺)²] + E[((t−s)⁺)²] = E[(s−t)²]; `degreeIntegral val` = ∫_(a>0) μ[a,∞) − ∫_(a≤0) μ(−∞,a) = m | sound |
| `constFiltration`, `filtrationDilation` | `ℝ≥0` scalar | identical to Part II's file; t = 0 gives const_0 | sound |
| `colSpan` | any index type | identical to RealisationOfMatrixRankFunctionals' file; κ empty gives 0 | sound |
| `Alphabet`, `instance NeZero`, `Space`, `Block`, `zeroExtend` | `card n ≥ 2` | binary I = {0,1}: 4 points; 0 exists since 2 ≤ card | sound |
| `agreeOn`, `agreeOff` | kernels of restrictions | I = ∅: ⊤ and ⊥; meet ⊥, join ⊤ | sound |
| `fullEntropy`, `traceEntropy` | uniform law on `Block I`, class label of the comap along `zeroExtend` | size 3, classes {0,1},{2}: (2 log(3/2) + log 3)/3; `agreeOn I`: Σ log card = `fullEntropy` | sound |
| `IsPartitionFiltration` | fields (i)–(vii) | zero on every I; the path ⊥, π_({1}), ⊤ fails the last field at t = 0 (π^({0}) ≠ π_({1})) | sound |
| `IsOnCommonChain`, `zeroPath`, `pathDilation`, `pathSum`, `IsRenamingOn` | — | F(π_0)+F(π_1) = F(π_({0,1})); x + zero = x; renaming on I has an inverse of the same kind (induced map on Ω_I is a bijection) | sound |
| `profileQuantile`, `profilePairing`, `profileDist` | sSup over all t; integral over (0, H(I)] | F(π_I): q = 1; N_I(⊤): q = −1; pairing −log 2; dist² = 4 log 2; I = ∅: 0 | sound |
| `profilePairing_eq_sum` | `Y : Fin (r+1) → Setoid`, strict, `Y 0 = π_I`, `Y last = ⊤`, levels in `range Y` | I = {0,1}, chain π_I < π_0 < ⊤, x = F(π_0): ξ = (0,1), sum log 2 = pairing; x′ = N_I(⊤): ξ′ = (−1,−1), sum −log 2; r = 0 forces I = ∅, both sides 0; dropping `hxY` (chain π_I < ⊤) gives 0 ≠ log 2, so the hypothesis is used | true as typed |
| `IsStablePathPredicate` | five fields | "nonnegative" and "finitely supported" satisfy it; "filtration on {0}" fails `transport` (swap of 0 and 1); Q = {zero} satisfies it | sound |
| `supConv_assoc_of_comparable` | `CompleteLattice L`, `hL`, three L² hypotheses, `hxy` | three lines in K²: without `hxy`, (x∗y)∗z = shift_1(1_ℓ₃) ≠ shift_1(1_ℓ₁) at level 3/2; with `hxy` the family x_a ⊓ y_(e−a) is a chain, 6.1 applies | true as typed |
| `supConv_filtrationDilation_add` | `a b : ℝ≥0` | a = b = 0: const_0 ∗ y = y both sides; a = 0: both (b·z) ∗ y; z = const_c: both shift_((a+b)c) y | true as typed |
| `DistOneCoord`, `oneCoordRank`, `rectangleProduct`, `IsClosedClass`, `AreIndependentClasses` | `ι : Type`, `Finite ι` | κ = Unit: S ⊠ U = S ∩ U^ι; W ⊠ W in one coordinate gives mass = mass² | sound |
| `HasUnitColumns` | `DecidableEq ρ` | (1 1): yes; (0): no; ρ empty: vacuous | sound |
| `colRankIntegral` | `ρ κ : Type`, `Fintype ρ`, Bochner integral | identity: Σ (m + β); (1 1) with const_0, shifts (0, ϑ): max(0, ϑ); (0): integrand −1 on (−∞,0), junk 0 | sound |
| `colRankIntegral_supConv_le` | `hM`, `hmass`, `e : L ≃o DistOneCoord D`, `hv`, `hz`, `hy` | z = const_c: equality by raise, card(ρ)·c; ρ empty: 0 ≤ 0 | true as typed |
| `colRankIntegral_supConv_eq_of_independent` | adds `h𝒲`, `h𝒲'`, `hind`, `hyW`, `hzW` | z = const_c (steps W, 0 in every closed class): equality; route via 7.2 fourth identity | true as typed |
| `antitone_colRankIntegral_supConv_filtrationDilation` | adds `hz₀` | ϱ = 0 gives icr(v, y, β); (ϱ+η)·z ∗ y = η·z ∗ (ϱ·z ∗ y), then the inequality with m(η·z) = 0 | true as typed |
| `gaussianExcess` | — | G(0, ϑ) = max(−ϑ, 0); G(1, 0) = 1/√(2π) ≈ 0.399 | sound |
| `Alphabet.IsGaussianOnChains` | `Lattice L`, all I, all (p, q, r) with the three equations | sign changes of p, q, r and rotations of (q, r) at p = 0 give the same law; (x, x′) against (x′, x) consistent; different I consistent by 5.4; satisfiable (Q = {zero}, F ≡ const_0) | sound |
| `IsGaussianOnChains.apply_zeroPath` | `hQ`, `hM`, `hmass`, `e`, `hF`, `hG` | I = ∅, p = q = r = 0: rank 1 for a ≤ 0, 0 after; strictness gives ⊤, ⊥ | true as typed |
| `IsGaussianOnChains.single` | adds `hQx`, `hx` | p = q = ‖x‖, r = 0; dilation: rank(F(D_ξ x)_a ⊓ (F x)_(a/ξ)) = P(ξ‖x‖Z ≥ a) = both ranks | true as typed |
| `IsGaussianOnChains.pair` | adds `hx'`, `hc` | ∫ st dγ = pq; d² = (p−q)² + r² = d_I²; ∫ max(s, t+ϑ) dγ = ϑ + G(d, ϑ); x = x′: max(ϑ, 0) | true as typed |

### README targets

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 | binary I = {0,1}; I = ∅; mixed (0,b), (1,b) | 4 points; one point, slice {0}; sizes 2, 3 | holds | none |
| 1.2 | I = ∅; binary {0}, {1}; tail relation | π_∅ = ⊤, π^∅ = ⊥; π_0 ⊔ π_1 = ⊤; above every π^I, supported on no finite I; 15 partitions on {0,1} | holds | none |
| 1.3 (a)–(c) | P = ⊤; non-disjoint I = I′ = {0}; P = ⊥ unsupported; empty family | π^J ⊔ π_I = π_(I∖J); π^0 against ⊥; π_0 against ⊥; ⊥ = ⊥ | holds, both controls separate | none |
| 2.1 | size 3, 3-cycle, classes {0,1},{2} | g·Y: {1,2},{0}; comap along g: {0,2},{1} | holds | none |
| 2.2 | binary {0}, {0,1}; flip of all coordinates | orders 2 and 24; not in 𝒢 | holds | none |
| 2.3 | f = ω_0, f′ = ω_1; f constant, f′ an indicator | g the swap; counts (#Ω_I, 0) against (#Ω_I − 1, 1), no g | holds | none |
| 2.4 | r_σ r_τ; ι with ι(I) meeting I | r_(στ); (ι(I)∖I)_q and (I∖ι(I))_q equinumerous | holds | none |
| 3.1 | binary {0}; size 3 | log 2, H_I(π^0) = 0; (2 log(3/2) + log 3)/3 | holds | none |
| 3.2 | π_({0,1}) < π_0; ⊥ < π_0 on I = {0} | 2 log 2 > log 2; log 2 = log 2 with ⊥ unsupported | holds | none |
| 3.3 | I = I′ = {0}; π^0 on {0} ⊂ {0,1} | log 2 against 2 log 2; 0 against log 2 | holds, controls separate | none |
| 4.1 | ⊥, π_1, ⊤ on I = {0} | (i)–(vi) hold, (vii) fails | holds | none |
| 4.2 | N_I(⊤), I = {0} | ⊥, π^0, ⊤; restricted π_0 then ⊤ from −1 | holds | none |
| 4.3 | I = ∅; I ∩ I′ at t ≤ 0 | only zero; the relation depends on the J-parts only, x_t = P ⊓ π^J | holds | none |
| 4.4 | L_(−1) zero; L_(−1) F(π_I); sums across t = 0 | N_I(⊤); zero; x_j(s) ≤ π^(A_j) ≤ π_(A_k) ≤ x_k(t) | holds for every real ϱ | none (C02) |
| 4.5 | ϱ = −1, x = F(π_0), x′ = F(π_1); D_ξ L_ϱ | zero = zero + zero; x^I_(t/ξ − ϱ) both sides | holds for every real ϱ | none (C02) |
| 4.6 | q_j = 1; one block q = 2 | pow_c = Σ x_j; norm² 2·(1/2)·‖x‖² | holds | none |
| 4.7 | ι_0 = ι_1 = id; t ≤ 0 clause of (a) | D_(1/√2) x, norm ‖x‖/√2; both sides "agree off ι(I)" | holds | none |
| 5.1, 5.2 | F(π_I); N_I(⊤); upper quantile at 1 − h/H(I) | q = 1, μ = log 2·δ_1; q = −1; sup{t : P(X<t) ≤ u} = inf{x : P(X≤x) > u} | holds | none |
| 5.3 | F(π_I) with N_I(⊤); F(Y), F(Y′), Y ≤ Y′ | −log 2, d² = 4 log 2 = log 2·W₂², W₂ = 2; H_I(Y′) | holds | none |
| 5.4 | J = {0}, I = {0,1}, F(π_J), N_J(⊤) | −log 2 over J, 0 over I (π_0, π_1 incomparable); on a common chain over I, c₊ ≤ c′ so no mixed-sign region | holds | none |
| 5.5 | zero; disjoint sums; T_W | ‖x‖ = 0 iff x = zero; h adds; Σ w_c² ‖x‖² = ‖x‖² | holds | none |
| 5.6 | as in the Lean row; nonnegativity iff ξ_0 ≥ 0 | log 2; −log 2 (agrees with 5.3(c)); 0 against log 2 on the short chain | holds | none (C02) |
| 6.1 | three lines in K² | hypothesis fails: ℓ₃ against 0; conclusion fails at level 3/2 | holds | none |
| 6.2 | comonotone values; z = const_c | chain, directed; shift_((a+b)c) y | holds | C05 |
| 7.1 | generated by ∅; 𝒲 = 𝒲′ | least class; mass = mass² | holds | none |
| 7.2 | U = W, U = 0; S = U = ℓ in K² | rank S, 0; 1/2 against 1/4 | holds over any commutative ring | none |
| 7.3 | z = z′ = const_c | translate by (c, c), d unchanged, cross term 0 | (b), (c) hold; (a) outline, not recomputed beyond finite steps | none |
| 7.4 | n = 1 | reduces to the hypotheses | outline; see Not verifiable | none |
| 8.1, 8.2 | (1 1); (2); (0) | allocations (λ, 1−λ), E ≤ log 2 at λ = 1/2; E = log 2; no allocation | holds | none |
| 8.3, 8.4 | β = (1); β = (1, −1); d = 0 | 1; 0; max(ϑ, 0) = 9.3 at const_0 | holds; matches the source's structures field by field | C04 |
| 8.5 | swap on F(π_0) | F(π_1), not on {0} | holds | none |
| 8.6 | no rows; Id; (1 1) | 0 ≤ f ≤ 0; equality; max(β_1, β_2) ≤ f | holds | none |
| 8.7 | the block matrices C, C′ = pC, X | Σβ + f(s) ≤ f(C) = f(C′) ≤ f(X) = f(s′) + Σ f(T_i) + Σβ; x′ = x gives 0 ≤ 0 | holds from CA alone | none (C02) |
| 9.1, 9.2 | ρ empty; v = (0); lax φ | 0; integrand −1; v[φ∘U] ⊆ φ(v[U]) of equal rank | holds | none |
| 9.3 | const_0, const_0, shifts (0, ϑ) | max(0, ϑ) directly and by the formula | holds | C03 |
| 9.4 | ξ = 0; the convexity inclusion | 0 = 0; u = (b−a)/(1−λ) − β′_i with a = λ(u + β_i) | holds | none |
| 9.5 | z = const_c; m(z) = 0 | equality; decrease | holds | none |
| 9.6 | ℤ/2 over ℤ, const_0, const_1 | icr((1 1)) = 1, icr((1 2)) = 0 | holds | none |
| 9.7 | v = (1 1) with one column const_0 | derivative in ϑ of ∫ max(s, ϑ) dμ gives μ[ϑ, ∞) | consistent; outline | none |
| 10.1, 10.2 | x = x′; p = q = r = 0 | diagonal law; δ_0, const_0; d² = (p−q)² + r² | holds | none |
| 10.3 | as in the Lean rows; Sheppard at a = b = 0 | 1/4 + arcsin(ρ)/(2π); binary example correlation −1 | holds | none |
| 10.4 | δ_(−1/i, 0) → δ_0; γ = 0 | orthant mass 0 against 1 at (0,0), so only null-boundary orthants are used; ν = 0 | holds | none |
| EntropyAndSourceCoding 1.4 (addition) | g constant; g merging an uncharged value; three values, two merged | 0 < log 2; log 2 = log 2; 0.6365 < 1.0986 | holds | C01 |

### Supplier citations of the needs lines

ContinuousRankLatticesAndFiltrations, its Part II and RealisationOfMatrixRankFunctionals were read at the heads of their open pull requests, ProbabilisticAndMetricNumberTheory and EntropyAndSourceCoding on main. The last two rows are the needs line of the supplier addition, section 1.4 of EntropyAndSourceCoding.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | ProbabilisticAndMetricNumberTheory §5.1a | yes | yes | finite-label entropy |
| 3.2 | EntropyAndSourceCoding §1.4 | added by this package | yes | the addition; see C01 |
| 6.1 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (d): complete lattice |
| 6.1 | ContinuousRankLatticesAndFiltrations 7.1 | yes | yes | definition and N_c ≤ (x∗y)_c |
| 6.1 | ContinuousRankLatticesAndFiltrations 7.2 | yes | yes | (b): additivity of m |
| 6.1 | ContinuousRankLatticesAndFiltrations 8.1 | yes | yes | (d): x ≤ y, m(y) ≤ m(x) give x = y |
| 6.2 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (d): meets distribute over directed joins |
| 6.2 | ContinuousRankLatticesAndFiltrations 3.3 | yes | yes | (b): dilation, 0·x = const_0 |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes | (d): (a·x) ⊞ (b·x) = (a+b)·x, on a CAT(0) cone |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII 7.2 | yes | yes | (a) Hadamard, (b) ⊞ = ∗ |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | submodule systems |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | rectangle product |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | generated families, (b) least system |
| 7.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank |
| 7.1 | ContinuousRankLatticesAndFiltrations 12.5 | yes | yes | closure of a generated family |
| 7.1 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes | independence, (a) mass 0 or 1 |
| 7.2 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | products, powers |
| 7.2 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | modularity, rank–nullity, strictness |
| 7.3 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | directed joins |
| 7.3 | ContinuousRankLatticesAndFiltrations 4.1 | yes | yes | uniqueness by quadrants |
| 7.3 | ContinuousRankLatticesAndFiltrations 4.2 | yes | yes | ν_(x,y) |
| 7.3 | ContinuousRankLatticesAndFiltrations 4.3 | yes | yes | marginals |
| 7.3 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | d² = ∫ (s−t)² dν |
| 7.3 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | (a): approximants with values ⊤, ⊥, values of x |
| 7.3 | ContinuousRankLatticesAndFiltrations 7.1 | yes | yes | steps of a convolution |
| 7.3 | ContinuousRankLatticesAndFiltrations 7.2 | yes | yes | shift |
| 7.4 | ContinuousRankLatticesAndFiltrations 12.3 | yes | yes | sub-quotients |
| 7.4 | ContinuousRankLatticesAndFiltrations 12.4 | yes | yes | (a) lax morphisms, (b) graded system |
| 9.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | column span |
| 9.1 | ContinuousRankLatticesAndFiltrations 3.1 | yes | yes | L² filtrations |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.3 | yes | yes | Sub(ι) as continuous rank lattices |
| 9.2 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | (c): joins do not increase rd |
| 9.2 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | limits |
| 9.2 | ContinuousRankLatticesAndFiltrations 3.1 | yes | yes | conditions (5), (6) |
| 9.2 | ContinuousRankLatticesAndFiltrations 3.4 | yes | yes | image under a rank-preserving monotone map |
| 9.2 | ContinuousRankLatticesAndFiltrations 4.3 | yes | yes | m |
| 9.2 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | images do not increase rd |
| 9.2 | ContinuousRankLatticesAndFiltrations 10.3 | yes | yes | as above |
| 9.2 | ContinuousRankLatticesAndFiltrations 12.4 | yes | yes | (a): t(φA) ⊆ φ(tA), rank preserved |
| 9.2 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | monotone in U |
| 9.3 | ContinuousRankLatticesAndFiltrations 4.3 | yes | yes | (c), (d) |
| 9.3 | ContinuousRankLatticesAndFiltrations 5.2 | yes | yes | ∫ abs(s−t) dν ≤ val(⊤)^(1/2) d |
| 9.3 | ContinuousRankLatticesAndFiltrations 7.2 | yes | yes | (b): m of a shift |
| 9.4 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | (c) |
| 9.4 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | left limits |
| 9.4 | ContinuousRankLatticesAndFiltrations 3.3 | yes | yes | dilation |
| 9.4 | ContinuousRankLatticesAndFiltrations 5.2 | yes | yes | as above |
| 9.4 | ContinuousRankLatticesAndFiltrations 7.1 | yes | yes | convolution |
| 9.4 | ContinuousRankLatticesAndFiltrations 7.2 | yes | yes | (a), (b) |
| 9.4 | ContinuousRankLatticesAndFiltrations 8.1 | yes | yes | (d): monotonicity of m |
| 9.5 | ContinuousRankLatticesAndFiltrations 3.3 | yes | yes | dilation |
| 9.5 | ContinuousRankLatticesAndFiltrations 3.4 | yes | yes | power map (its third case) |
| 9.5 | ContinuousRankLatticesAndFiltrations 7.1 | yes | yes | convolution |
| 9.5 | ContinuousRankLatticesAndFiltrations 7.2 | yes | yes | (b) |
| 9.5 | ContinuousRankLatticesAndFiltrations 8.1 | yes | yes | (d) |
| 9.5 | ContinuousRankLatticesAndFiltrations 10.3 | yes | yes | images commute with joins |
| 9.5 | ContinuousRankLatticesAndFiltrationsPartII 7.2 | yes | yes | through 6.2(b) |
| 9.6 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank–nullity |
| 9.7 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | (c) |
| 9.7 | ContinuousRankLatticesAndFiltrations 4.2 | yes | yes | μ_x([a, ∞)) = val(x_a); continuity without atoms follows in one line |
| 9.7 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank–nullity |
| 10.2 | ContinuousRankLatticesAndFiltrations 4.1 | yes | yes | uniqueness |
| 10.2 | ContinuousRankLatticesAndFiltrations 4.2 | yes | yes | ν |
| 10.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | (c) |
| 10.2 | ContinuousRankLatticesAndFiltrationsPartII 7.2 | yes | yes | pairing = M, norm |
| 10.3 | ContinuousRankLatticesAndFiltrations 4.3 | yes | yes | (b): ν_(x,x) |
| 10.3 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | (c) |
| 10.3 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | strict monotonicity |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes | (b): ⟨a·x, b·y⟩ = ab⟨x, y⟩ |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 7.2 | yes | yes | as above |
| 10.4 | ContinuousRankLatticesAndFiltrations 4.1 | yes | yes | n = 2 uniqueness |
| 1.4 | EntropyAndSourceCoding 1.1 | yes | yes | relabelling; nonnegativity of conditional entropy (section 1.4 is the unit this package adds to EntropyAndSourceCoding) |
| 1.4 | ProbabilisticAndMetricNumberTheory §5.1a | yes | yes | chain rule; already in that roadmap's supplier list (section 1.4 is the unit this package adds to EntropyAndSourceCoding) |

Outside needs lines: GaussianTailsAndOrthantProbabilities 2.4 (Sheppard, a Check of 10.3) exists on main and states the formula; RealisationOfMatrixRankFunctionals 3.2 (a Check of 9.7) exists and its own Check has the remark on integer matrices over ℚ; ContinuousRankLatticesAndFiltrationsPartII 4.4(a) exists (comparison only); the roadmaps named in the Scope section for comparison all exist on main (Exchangeability under `Completed/`).

Pinned names opened: Mathlib `Setoid.completeLattice`, `Setoid.ker`, `Setoid.comap`, `Setoid.le_def`, `Setoid.bot_def`, `Setoid.top_def`, `OrderIso`, `Submodule.pi`, `Equiv.Perm`, `Nat.pairEquiv`, `Matrix.fromBlocks`, `Matrix.map`, `Real.negMulLog`, `ProbabilityTheory.uniformOn`, `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.multivariateGaussian`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`, `MeasureTheory.tendsto_measure_of_null_frontier`, `MeasureTheory.ProbabilityMeasure.le_liminf_measure_open_of_tendsto`, `MeasureTheory.Measure.countable_meas_level_set_pos`, `MeasureTheory.ext_of_generate_finite`, each in the file the README names; Tau Ceti `TauCeti.labelEntropy`, `condLabelEntropy`, `labelEntropy_nonneg`, `labelEntropy_nonneg_le_log_card`, `labelEntropy_comp_of_injective`, `labelEntropy_pair_eq_add`, `labelEntropy_pair_of_indepFun`, `condLabelEntropy_nonneg`, `sum_mul_log_div_le_of_nonneg`, `sum_mul_log_div_eq_iff`, `countablePartitionEntropy`, `MeasureTheory.Measure.quantile`, `upperQuantile`, `map_quantile_volume_Ioo`, `TauCeti.WassersteinSpace.isometry_quantileLp`.

Copyright. The cited files of AAC26 contain no prose (no docstring in any of the 19 files whose declarations I listed), so the comparison of wording is statement against code. Compared: the definition of a filtration in 4.1 with the source's structure; the operations of 4.2; the axioms of 8.3 and 8.4; the row allocation and E of 8.2; the chain law of 10.1; and the docstrings of `IsPartitionFiltration`, `profileQuantile`, `IsStablePathPredicate`, `colRankIntegral` and `IsGaussianOnChains`. The README states these in its own prose; what coincides is the mathematics (the seven conditions, the seven plus four plus four axioms). One line of `Suggested.lean` coincides with a line of the source after normalising whitespace, the body of `pathSum`, which is the formula itself. Arrangement: the source is a tree of Lean files, not a text with chapters; Layers 1–5 and 8 all draw on one file (PP/PartitionPathsAndColumnAxioms.lean, 21 of 86 file locators), Layers 6, 7, 9 and 10 on files of three other folders in no fixed order, so no run of layers maps onto a run of files.

Source independence: 11 passages compared with 1 source (statement against code; the cited files have no prose), none shared beyond formulas; largest share AAC26, 86 of 86 locators; contents compared with AAC26's folder structure: independent.

Research link: none found. The README's only source is AAC26 (Alpöge, Anonymous and Claude, readable edition by Sutherland, 2026), a machine-written Lean development; the README names only planned roadmaps of the same family as users, and no published result that states or uses the headline targets.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: probability and lattice theory, mathematics. The headline targets (Gram formula, box inequality, Gaussian chain law) and the central notions (entropy profile, column functional axioms, integrated column rank) are carried only by AAC26, a GitHub repository of machine-written Lean (venue read from the fetched files' addresses and the manifest: no journal, no publisher); no refereed source found in the README. Authors of AAC26 do not match the pull request's author. Lowest rung is close to the pins (Mathlib `Setoid`, Tau Ceti `labelEntropy`).

## Not verifiable

- 7.3(a) beyond finite-step filtrations, 7.4 for n ≥ 2 and 9.7 in general: the README gives outlines and names the difficult step; I checked the statements on the instances in the table and that the cited source files exist with theorems of these shapes (AAC26, GM/HSInf.lean, GM/LowSub.lean, SRI/AtTopGe.lean lines 62–65), not the proofs.
- Elaboration of `Suggested.lean` and of the addition's declaration: no Lean was run in this pass; I relied on the elaborated types supplied by the worker and on reading the signatures against the pins.
- For 30 of the 47 source lines I did not match the statement to a single declaration of the cited file: the files' names are machine-made and say nothing of their content, so I read the declaration lists and stopped there (among them 1.2, 1.3, 2.2–2.4, 3.2, 3.3, 7.x, 9.3, 9.4, 9.6, 9.7, 10.2–10.4); FM/FiniteMassSubmoduleSystemLaxHom.lean was confirmed to exist only.

## Source issues

- none

## For the human reviewers

- Scope: every source locator (86 of 86) is into AAC26, a GitHub repository of machine-written, unrefereed Lean (`packages/EntropyProfilesAndGaussianModels/sources.toml`, version note); no refereed source states the headline targets or the central notions.
- Licence: AAC26 is recorded as Apache-2.0 with a NOTICE (Alpöge; Sutherland). Several definitions of `Suggested.lean` (`agreeOn`, `agreeOff`, `zeroExtend`, `IsPartitionFiltration`, `pathSum`, `profileQuantile`, `gaussianExcess`, `IsGaussianOnChains`) have the bodies of AAC26's PP/PartitionPathsAndColumnAxioms.lean and GM/BinaryGaussianModel.lean under other names.
- Licence: the manifest classes the repository as an author's page; the repository is the readable edition's (Sutherland), who is one of the two named authors.
- Ownership: Layer 6 states results that the README says belong to ContinuousRankLatticesAndFiltrations 7.2, an open pull request; whether they move there later is the maintainers' choice (C05 for 6.2(b)).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "594f85f0f0d969c48ce51b11b74d27ecc637c40b", "job": "RT-EntropyProfilesAndGaussianModels~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
