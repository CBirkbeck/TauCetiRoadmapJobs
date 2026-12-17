<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37472#issuecomment-7818398779 -->
Red team round 2 pass b (claude) of 0a03263

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: probability and lattice theory, mathematics. The headline targets (Gram formula, box inequality, Gaussian chain law) and the central notions (entropy profile, column functional axioms, integrated column rank) are carried only by AAC26, a GitHub repository of machine-written Lean (venue read from the fetched files' addresses and the manifest: no journal, no publisher); no refereed source found in the README or the manifest. The authors of AAC26 do not match the pull request's author. The lowest rung is close to the pins (Mathlib `Setoid`, Tau Ceti `labelEntropy`).
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 13 passages compared with 1 source (statement against code; the cited files have no prose), none shared beyond formulas and the axiom labels; largest share AAC26, 86 of 86 locators; contents compared with AAC26's folder structure: independent.

**Research link:** none found. The README's only source is AAC26 (Alpöge, Anonymous and Claude, readable edition by Sutherland, 2026), a machine-written Lean development; the README names only planned roadmaps of the same family as users and no published result that states or uses the headline targets. Rests on the README.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline target rests on one machine-written, unrefereed Lean repository (AAC26); no refereed source states the central notions. No finding (P1, P2) in this round. The one finding of round 1 and its fourteen small corrections and format notes are repaired at this head, and no repair introduced an error (section below). The whole README (47 targets), the whole Lean file (51 declarations) and the supplier addition were read and recomputed again, with instances the first round did not use; nothing false was found. Accepted; one small correction and three format notes, none blocking.

## Round 1: each earlier remark at this head

| round-1 remark | state | witness at this head |
|---|---|---|
| pass b, F01 (P2): the limit step of 7.3(a) used facts no cited section states | repaired | The density step is gone. The route of 7.3(a) (README lines 753–758) now defines n_c = ⨆ {y_b ⊓ z_(c₁) : b, c₁ ∈ ℚ, b + c₁ > c} and has three steps, "Finite joins", "Countable joins", "Regularisation", citing 7.2, ContinuousRankLatticesAndFiltrations 1.3(b), (d), 7.1 and 4.1. The *Needs* line (762) no longer lists 6.4. I recomputed the new chain: the union of the products Q(b, b′) × Q(c₁, e₁) over rational pairs with b + c₁ > c and b′ + e₁ > e is {s + u > c, t + w > e}; n_c ⊓ n′_e = ⨆_(F,F′) n_F ⊓ n′_(F′) by 1.3(d) applied twice; the meets over c′ < c, e′ < e give {s + u ≥ c, t + w ≥ e}. For one pair in F and one in F′ the rank is rank(y_b ∩ y′_(b′))·rank(z_(c₁) ∩ z′_(e₁)) by the first identity of 7.2, as claimed. The inclusion–exclusion for larger F stays an outline, and the Conventions say so. |
| pass a C01, pass b C01: the added declaration was on Tau Ceti's entropy | repaired | `additions/entropy-coarsening-equality.lean` has `import Mathlib` only and states the theorem on the unqualified `labelEntropy` under the supplier's namespace. The Tau Ceti contract (README line 1314) reads "EntropyAndSourceCoding §1.4 is stated on that roadmap's finite-label entropy, whose body is that of `TauCeti.labelEntropy`". Both bodies are `∑ a, negMulLog (μ.real (X ⁻¹' {a}))` (supplier file on main; `TauCeti/InformationTheory/LabelEntropy.lean`). |
| pass b C02: the unit misdescribed 1.1 | repaired | The unit now says "Relabelling (1.1) is the case where `g` is injective on the values of `X`", which is what 1.1 of EntropyAndSourceCoding states. |
| pass a C02: wider statements not marked as this roadmap's | repaired | Source lines of 4.4, 4.5, 4.6, 4.7, 5.3, 5.5, 5.6, 8.7 and the openings of Layers 9 and 10 carry the clause (for example line 627: "on the binary alphabet for filtrations that are ⊥ at times t ≤ 0, with all ξ_i ≥ 0; the form on every coordinate alphabet with negative times is this roadmap's"). Checked against the source: AAC26, PP/PartitionPathNorm.lean lines 32–42 and 73 (lifts for 0 ≤ ϱ), PP/AntitoneCastSucc.lean line 16 (binary index), SRI/AtTopGe.lean line 21 (a field). |
| pass a C03: 9.3 cited SRI/CardIdentity.lean | repaired | Line 1031: "(AAC26, SRI/IntegralCongrAeOfForallEq.lean, SRI/GaussianRealSub.lean.)"; the two formulas are at AAC26, SRI/IntegralCongrAeOfForallEq.lean lines 67 and 90. |
| pass b C03: 7.2 located two identities in the wrong file | repaired | Line 741: "GM/Closed.lean for the first and fourth identities, GM/HSInf.lean for the second and third"; found at AAC26, GM/Closed.lean lines 125 and 128, GM/HSInf.lean lines 42 and 50. |
| pass a C04, pass b C05: the sentence on reused names | repaired | Conventions, Sources (line 52) now says the axiom labels are the source's field names, that no declaration name is the source's, and that `strict` and `val_bot` coincide. I compared the 51 declaration names with the 4446 distinct declaration names of the 337 cached files of the source (none in common) and the field names (in common: `strict`, `val_bot`, nothing else). |
| pass a C05: 6.2(b) went through Part II | repaired | Route of 6.2(b) (line 674) proves (a·z) ∗ (b·z) = (a + b)·z directly; *Needs* (676) cites the base roadmap only. Recomputed: max(s/a, (c − s)/b) ≥ c/(a + b) with equality at s = ac/(a + b); const_0 ∗ w = w from 7.2(a) there. |
| pass b C04: `pair` carried the closure conditions | repaired | `Alphabet.IsGaussianOnChains.pair` has no `hQ`; README 10.3 says "`pair` does not assume the closure conditions". Still true as typed: p, q, r exist by Cauchy–Schwarz without Q(zero). |
| pass a N01, pass b N01, N02, N03 | repaired | Lean sections are in README order (Conventions, Layers 1–10); 9.5 *Needs* lists 10.2; 9.7 names `ConvexOn.slope_mono_adjacent` (found in `Mathlib/Analysis/Convex/Slope.lean`); the Check of 4.4 says "as for Y = ⊤ and I ≠ ∅". |

No repair changed a statement other than the hypothesis dropped from `pair`.

## C01 — The Scope paragraph lists the equality case of relabelling among "statements placed here", though it is stated in EntropyAndSourceCoding §1.4 and only cited here

Under "Statements placed here whose natural home is elsewhere" (Scope and ownership, lines 1259–1262) the second item is the equality case of entropy under relabelling. It is not placed here: the same item says "It is EntropyAndSourceCoding §1.4", 3.2 cites that section, and the package adds the unit to that roadmap. A reader of the heading takes this roadmap for a second owner of the statement, and the item goes on to give a route for it (the chain rule with the terms p_ab·log(p_b/p_ab)), which is the route of the supplier's unit written a second time. Layer 6, the first item, really is placed here. The smallest change: move the second item out from under that heading into the list "Stated elsewhere and used here, not restated" as one sentence (the statement and "EntropyAndSourceCoding §1.4, used in 3.2"), without the route.

## N01 — Four *Needs* lines omit an earlier section their route or statement uses: 3.3 uses 1.1 (restriction maps the uniform law to the uniform law); 5.5 uses the restricted sums of 4.5; 8.3 uses 𝒢 and filtrations (2.1, 4.1), which the Dependencies paragraph of Layer 8 does name; 10.3 states its third item with T of 8.1 and G of 8.4. All are earlier sections, so no order changes.

## N02 — In 8.4 the list opened by "For every prime ℓ:" also holds (star), which is one statement about a finite set P of primes and not one per ℓ. Stating (star) after the list would match its quantifiers.

## N03 — The normalisation step of 10.4 derives convergence on continuity sets for finite measures from the form for probability measures. Tau Ceti has the finite-measure form, `MeasureTheory.FiniteMeasure.tendsto_measure_of_null_frontier_of_tendsto` in `TauCeti/MeasureTheory/Measure/Portmanteau.lean`, which also covers the zero limit; the route would be shorter with it. The route as written is correct.

## Verified sound

Counts: 51 declarations read (9 theorems, 41 definitions, structures and abbreviations, 1 instance) and the 1 declaration of the addition; 47 README targets read with every Check and Example; 86 file locators in 47 source lines, all 20 cited files opened in the worker's copy of the source and the statement matched to a declaration for 23 sections (list under the tables); the 79 Check bullets of the README and the 3 of the addition evaluated, none false, none vacuous; 74 supplier citations in *Needs* lines (72 of the README, 2 of the addition) resolved at the suppliers' current texts (table below), plus 5 citations outside *Needs* lines; 25 Mathlib and 16 Tau Ceti names opened at the pins.

Dependency check, as run:

    depcheck: 39 roadmaps, 131 edges, 0 problem(s)

No UPWARD or CYCLE line. ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and ContinuousRankLatticesAndFiltrationsPartII are earlier in the merge order (places 6, 8, 498; this roadmap 499); ProbabilisticAndMetricNumberTheory, EntropyAndSourceCoding and GaussianTailsAndOrthantProbabilities are on main.

Lean file. It has no `variable`, `include` or `set_option`; every binder is in the declaration's own signature, so no declaration can lose a section binder. I read each of the 51 elaborated types against its README statement (no Lean was run in this pass). The 15 definitions restated from suppliers were compared again, whitespace-normalised, with the suppliers' files at their current heads: the 12 of ContinuousRankLatticesAndFiltrations, `constFiltration` and `filtrationDilation` of its Part II, and `colSpan` of RealisationOfMatrixRankFunctionals are identical. No fully qualified name is declared by another roadmap's file (the namespaces differ). Every Lean name occurs in the README. Headlines of the README: the Gram formula (5.6), associativity along a chain (6.2), the box inequality (9.5), the consequences of the chain law (10.3); all four are stated, none through a stand-in. No declaration is padding: every definition is used by a headline, and no theorem follows from one library lemma (the nearest library statements are `TauCeti.labelEntropy_comp_of_injective`, the injective case only, and the portmanteau lemmas).

Ownership. Searched the roadmaps on main and the open roadmap pull requests by object (entropy profile, integrated column rank, column system, renaming group, Gaussian chain law, profile pairing, row allocation): no other owner. RealisationOfMatrixRankFunctionals names this roadmap as a planned user of its 1.3 only. The planned consumers named in the README are neither on main, nor open, nor on the board, nor in the merge order, and the README says "planned" for each.

Supplier addition. Layer 1 of EntropyAndSourceCoding on main ends with 1.3; 1.4 is free and occurs nowhere in that README; the unit has the form of 1.3 (heading, statement, route, Checks, *Needs* last), no record line, no source line, no gap. Its route derives the statement from the relabelling and the nonnegativity of conditional entropy of 1.1 and the chain rule of ProbabilisticAndMetricNumberTheory §5.1a, both of which are there. The statement is not in the pinned Tau Ceti (its `labelEntropy_comp_of_injective` asks for an injective map; `countablePartitionEntropy_comp_le` is the inequality only, on another carrier). `additions.json` has a record for each of the two planned statements; the second is Layer 6 of this roadmap, stated here with the sentence saying where it belongs.

### Declarations of `Suggested.lean`

Context for all: namespace `TauCetiRoadmap.EntropyProfilesAndGaussianModels`, universes `u v`, no section variables, no instance arguments beyond those written in each signature.

| declaration | binders that matter | instances tried and values on each side | result |
|---|---|---|---|
| `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `supConv`, `degreeIntegral`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem` | as in the supplier's file | text identical to the supplier's; `supConv (constFiltration 0) w c` = ⨅_(c′<c) ⨆_(b≤0) w(c′ − b) = ⨅_(c′<c) w(c′) = w(c) for left-continuous w | sound |
| `constFiltration`, `filtrationDilation` | scalar in `ℝ≥0` | identical to Part II's file; ξ·const_0 at a: a/ξ ≤ 0 iff a ≤ 0, so const_0 | sound |
| `colSpan` | any index type | identical to the supplier's file | sound |
| `HasUnitColumns` | `DecidableEq ρ` | (1 1): yes; (1 2): yes; (0): no; ρ empty: vacuous | sound |
| `Alphabet`, instance `NeZero`, `Space`, `Block`, `zeroExtend`, `agreeOn`, `agreeOff` | `two_le_card` | a finite coordinate type N with I = N: `agreeOn` = ⊥ and `agreeOff` = ⊤; I = ∅: ⊤ and ⊥ | sound |
| `IsRenamingOn` | two clauses | a permutation with these clauses is ω ↦ (σ(ω on I), ω off I) with σ a bijection of the block; the inverse has the same form | sound |
| `fullEntropy`, `traceEntropy` | uniform law on `Block I`, class label of the comap along `zeroExtend` | size 3, classes {0, 1}, {2}: (2/3) log(3/2) + (1/3) log 3; `agreeOff {0}` on I = {0, 1}: two classes of two points, log 2 | sound |
| `IsPartitionFiltration`, `IsOnCommonChain` | seven fields | N finite, I = N, the path ⊥, Y, ⊤ (steps at −1 and 0): last field reads Y = (Y ⊔ ⊥) ⊓ ⊤, true; a filtration is on a common chain with itself (monotone) | sound |
| `zeroPath`, `pathDilation`, `pathSum` | — | x + zero = x levelwise; D_ξ of a sum is the sum of the D_ξ for ξ > 0 (sign of t/ξ) | sound |
| `profileQuantile`, `profilePairing`, `profileDist` | sup over all t; integrals over (0, H(I)] | I = {0}: F(π_I) has q = 1, N_I(⊤) has q = −1, pairing −log 2, dist² = 4 log 2; I = ∅: empty interval, 0 | sound |
| `profilePairing_eq_sum` | `hY`, `hY₀`, `hYr`, `hxY`, `hx'Y` | I = {0}, r = 1, x = F(π_I), x′ = N_I(⊤): ξ_0 = 1, ξ′_0 = −1, e_0 = log 2, sum −log 2 = pairing; I = {0, 1}, chain π_I < π_({0}) < ⊤, x = F(π_({0})), x′ = N_I(⊤): 0·(−1)·log 2 + 1·(−1)·log 2 = −log 2 = −∫ q_x; I = ∅ forces r = 0, both sides 0; both suprema are over nonempty sets bounded above for i < r | true as typed |
| `supConv_assoc_of_comparable` | `hL`, three L² hypotheses, `hxy` | K², normalised dimension, x = y = 1_(ℓ₁), z = 1_(ℓ₂) (z incomparable with x, y): x ∗ y = 2·1_(ℓ₁), (x ∗ y) ∗ z is ⊤ for c ≤ 1, ℓ₁ on (1, 2], 0 after; y ∗ z = const_1 and x ∗ const_1 = shift_1(1_(ℓ₁)), the same; without `hxy` (three distinct lines) the two sides are ℓ₃ and ℓ₁ at level 3/2 | true as typed |
| `supConv_filtrationDilation_add` | `a b : ℝ≥0` | a = 0: left (b·z) ∗ y, right const_0 ∗ ((b·z) ∗ y), equal by the first row; a = b = 0: y on both sides; a, b > 0: (a·z) ∗ (b·z) = (a + b)·z, then the previous theorem with values of a·z, b·z in the chain of z | true as typed |
| `rectangleProduct`, `IsClosedClass`, `AreIndependentClasses` | `ι : Type`, `Finite ι` | κ = `Unit`: S ⊠ U = S ∩ U^ι; W ⊠ W in one coordinate: mass = mass² | sound |
| `gaussianExcess` | — | G(0, ϑ) = max(−ϑ, 0); ϑ + G(0, ϑ) = max(ϑ, 0); G(d, 0) = abs(d)/√(2π) | sound |
| `Alphabet.IsStablePathPredicate` | five fields | "nonnegative" passes `sum` (⊥ ⊔ ⊥ at t ≤ 0); "filtration on {0}" fails `transport` under the swap of 0 and 1 | sound |
| `DistOneCoord`, `oneCoordRank` | `Unit`-indexed power | top element W has rank `rel Unit ⊤ ⊥`, the mass | sound |
| `colRankIntegral` | `Fintype ρ`, Bochner integral | (1 1), const_0, const_0, shifts (0, ϑ): max(0, ϑ); (0): integrand −1 on (−∞, 0), junk value 0 | sound |
| `colRankIntegral_supConv_le` | `hM`, `hmass`, `e`, `hv`, `hz`, `hy` | K², mass 1, v = (1 1), y = (1_(ℓ₁), 1_(ℓ₂)), β = 0. z = 1_(ℓ₁): columns 2·1_(ℓ₁) and const_1, D_b = ⊤ for b ≤ 1, ℓ₁ on (1, 2], left side 3/2; right side 1 + 1/2 = 3/2. z = 1_(ℓ₃): both columns const_1, left side 1 < 3/2 | true as typed |
| `colRankIntegral_supConv_eq_of_independent` | adds `h𝒲`, `h𝒲'`, `hind`, `hyW`, `hzW` | z = const_c (steps W, 0 in every closed class): both sides icr + card(ρ)·c; in general z_b^ρ ∩ D_c = Σ_i v_i·((y_i)_(c−β_i) ∩ z_b) ⊆ E_(b+c) by the fourth identity of 7.2 | true as typed |
| `antitone_colRankIntegral_supConv_filtrationDilation` | adds `hz₀` | same K², z = shift_(−1/2)(1_(ℓ₁)) (m = 0), v = (1 1): values 1, 1, 1 at ϱ = 0, 1, 2 (weakly decreasing); in general (ϱ + η)·z ∗ y_i = η·z ∗ (ϱ·z ∗ y_i) and m(η·z) = 0 | true as typed |
| `Alphabet.IsGaussianOnChains` | all I, all (p, q, r) | sign changes of p, q, r give the same set mass; different I agree by 5.4; at p = q = r = 0 the set is {a ≤ 0, b ≤ 0} | sound |
| `IsGaussianOnChains.apply_zeroPath` | `hQ` for Q(zero) | I = ∅, p = q = r = 0: rank of (F zero)_a is 1 for a ≤ 0 and 0 for a > 0; strictness gives ⊤ and ⊥ | true as typed |
| `IsGaussianOnChains.single` | `hQ` for Q(D_ξ x) | p = q = √⟨x, x⟩, r = 0; for (D_ξ x, x): rank(F(D_ξ x)_a ⊓ (F x)_(a/ξ)) = P(ξpZ ≥ a) = both ranks; p = 0 forces x = zero, both sides const_0 | true as typed |
| `IsGaussianOnChains.pair` | no `hQ` | ∫ st dγ = pq; d² = (p − q)² + r²; ∫ max(s, t + ϑ) dγ = ϑ + G(d, ϑ); p = 0 gives ⟨x, x′⟩ = 0 by Cauchy–Schwarz, q, r free with q² + r² fixed, same law | true as typed |
| addition: `labelEntropy_comp_le_and_eq_iff` | `hX : Measurable X`, `g` arbitrary | fair bit, g constant: 0 < log 2, g not injective on the two charged values; X uniform on {0, 1} in {0, 1, 2}, g merging 1 and 2: log 2 = log 2, g injective on the charged values; three values, two merged: log 3 − (2/3) log 2 = 0.6365 < 1.0986 | true as typed |

### README targets

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 | binary I = {0, 1}; I = ∅ | 4 points; one point, slice {0} | holds | none |
| 1.2 | I = ∅; N finite and I = N; tail relation | ⊤, ⊥; π_I = ⊥, π^I = ⊤; above every π^I, supported on no finite I | holds | none |
| 1.3 | (b) with ω″ = ω′ on I, ω elsewhere; I = I′ = {0}; P = ⊥ unsupported; empty family | both inclusions; π^({0}) against ⊥; π_({0}) against ⊥; ⊥ = ⊤ ⊓ π^∅ | holds, controls separate | none |
| 2.1 | size 3, 3-cycle, classes {0, 1}, {2} | g·Y: {1, 2}, {0}; comap along g: {0, 2}, {1} | holds | none |
| 2.2 | binary {0}, {0, 1}; J ⊇ I and J disjoint from I | orders 2, 24; π_J, π^J fixed in both cases | holds | none |
| 2.3 | f = ω_0, f′ = ω_1; f = 0, f′ an indicator | the swap; f′ ∘ g takes the value 1, f does not | holds | none |
| 2.4 | r_σ r_τ; r_σ·π_J | ω ∘ (στ)⁻¹; agreement of ω ∘ σ on J is agreement on σ(J) | holds | none |
| 3.1 | binary {0}; size 3 | log 2, H_I(π^({0})) = 0; (2 log(3/2) + log 3)/3 | holds | none |
| 3.2 | π_({0,1}) < π_({0}); ⊥ < π_({0}) on I = {0} | 2 log 2 > log 2; log 2 = log 2 with ⊥ unsupported | holds | none |
| 3.3 | (d): σ(I) ⊆ I ∪ S; I = I′ = {0}; π^({0}) on {0} ⊂ {0, 1} | H_(σ(I)) = H_(I∪S) = H_(I∪S) = H_I; log 2 against 2 log 2; 0 against log 2 | holds | N01 |
| 4.1 | the path ⊥, π_({1}), ⊤ on I = {0} | (i)–(vi) hold; at t = 0, ⊤ ⊓ π^({0}) ≠ π_({1}) | holds | none |
| 4.2 | N_I(⊤), I = {0}; N finite, I = N | ⊥, π^({0}), ⊤; ⊥, Y, ⊤ | holds | none |
| 4.3 | I ∩ I′ at t ≤ 0; I = ∅ | the relation on pairs agreeing off J depends on neither I ∖ J nor I′ ∖ J; only zero | holds | none |
| 4.4 | sums across t = 0; L_(−1) zero; L_(−1) F(π_I) | x_j(s) ≤ π^(A_j) ≤ π_(A_k) ≤ x_k(t); N_I(⊤); zero | holds for every real ϱ | none |
| 4.5 | D_ξ L_ϱ; ϱ = −1 with F(π_({0})), F(π_({1})) | x^I_(t/ξ−ϱ) on both sides; zero = zero + zero | holds | none |
| 4.6 | q_j = 1; one block, q = 2 | Σ_j x_j; norm² 2·(1/2)·‖x‖² | holds | none |
| 4.7 | (a) at t ≤ 0; (d); ι_0 = ι_1 = id | both sides "agree off ι(I)"; a permutation carrying π_I, π^I to π_J, π^J is a product bijection (α, β), and conjugation gives (α σ α⁻¹, id), a renaming on J; D_(1/√2) x of norm ‖x‖/√2 | holds | none |
| 5.1, 5.2 | F(π_I); upper quantile | q = 1, μ = log 2·δ_1; sup {t : P(X < t) ≤ u} = inf {x : P(X ≤ x) > u}, the body of `upperQuantile` | holds | none |
| 5.3 | F(π_I) with N_I(⊤); F(Y), F(Y′) | −log 2, d² = 4 log 2 = log 2·2²; min(H_I(Y), H_I(Y′)) = H_I(Y′) | holds | none |
| 5.4 | J = {0}, I = {0, 1}, F(π_J), N_J(⊤); the mixed-sign region | −log 2 over J, 0 over I; for D > 0, x′^I_0 ≤ x_t is the only possible order, so h_x(t) ≤ h_(x′)(0) and the region is empty | holds | none |
| 5.5 | ‖x‖ = 0; disjoint sums | μ = H(I)·δ_0, levels π_I and ⊤ by 3.2; h adds by 3.3(b) | holds | N01 |
| 5.6 | as in the Lean row; short chain π_I < ⊤ | −log 2 twice; 0 against log 2 | holds | none |
| 6.1 | the chain of inequalities; three lines | N_(c′)(x ∗ y, z) ≤ N_(c′−δ)(x, y ∗ z) for all δ > 0; ℓ₃ against ℓ₁ at 3/2, hypothesis fails (ℓ₃ against 0) | holds | none |
| 6.2 | as in the Lean rows; z = const_c | shift_((a+b)c)(y) on both sides | holds | none |
| 7.1 | 𝒲 = 𝒲′ generated by ∅ | mass = mass² | holds | none |
| 7.2 | second and third identities; S = U = ℓ in K² | ranks (r(S) + r(S′) − r(S ∩ S′))·r(U) on both sides; r(U)·(r(S) − r(S ∩ ker t)) on both sides; 1/2 against 1/4 | holds | none |
| 7.3 | one pair in F, F′; z = z′ = const_c; (b) | product of two ranks = product mass of Q(b, b′) × Q(c₁, e₁); translate by (c, c); cross term 2(m(y) − m(y′))(m(z) − m(z′)) | (b), (c) hold; (a) outline | none |
| 7.4 | n = 1 | gr(S) = S, the hypotheses | outline | none |
| 8.1, 8.2 | (1 1); (2); (0) | E ≤ log 2 at λ = 1/2; log 2; no allocation; E ≥ 0 always, since abs(v) ≥ 1 | holds | none |
| 8.3, 8.4 | the axioms against the source's three structures; scale against pair | field by field the same hypotheses (AAC26, PP/PartitionPathsAndColumnAxioms.lean lines 156–200); ξϑ + G(ξd, ξϑ) = ξ(ϑ + G(d, ϑ)) | holds | N02 |
| 8.5 | swap on F(π_({0})) | F(π_({1})) | holds | none |
| 8.6 | no rows; (1 1) | 0 ≤ f ≤ 0; max(β_1, β_2) ≤ f | holds | none |
| 8.7 | the matrices C, C′ = pC, X; f = J = icr with the chain law on (1 1) | Σβ + f(s) ≤ f(C) = f(C′) ≤ f(s′) + Σ f(T_i) + Σβ; d₁₂ − d₁′₂′ ≤ d₁₁′ + d₂₂′ after dividing by √(2π) | holds from CA alone | none |
| 9.1, 9.2 | v = (0); lax φ | integrand −1; v[φ∘U] ⊆ φ(v[U]) of equal rank | holds | none |
| 9.3 | const_0, const_1 over ℤ/2; ϑ = 0, m(y′) = 0 | max(0, 1) = 1; ∫ t + ∫ (s − t)⁺ ≤ d | holds | none |
| 9.4 | convexity index; ξ = 0 | (b − a)/(1 − λ) − β′_i = u for a = λ(u + β_i); 0 = 0 | holds | none |
| 9.5 | as in the Lean rows | 3/2 = 3/2; 1 < 3/2; 1, 1, 1 | holds | none |
| 9.6 | ℤ/2 over ℤ | icr((1 1)) = 1, icr((1 2)) = 0 | holds | none |
| 9.7 | v = (1), label (a, ϑ); v = (1 1), two labels | derivative of E max(X, ϑ) gives μ[ϑ, ∞) where there is no atom; E max(X + β₁, X′ + β₂, ϑ) for all shifts gives the joint distribution function; hypotheses match AAC26, SRI/IntegralCongrAeOfForallEq.lean lines 102–109 | consistent; outline | none |
| 10.1, 10.2 | x = x′; p = q = r = 0 | diagonal law; δ_0 | holds | none |
| 10.3 | Sheppard at ρ = 1 and ρ = −1; the dilation | 1/2 and 0 from the closed quadrant, 1/4 ± 1/4 from the formula (the supplier states the open quadrant; the boundary is null when ‖x‖, ‖x′‖ > 0); d² = ξ²‖x‖² + ξ²‖x‖² − 2ξ²‖x‖² = 0 | holds | N01 |
| 10.4 | δ_(−1/i, 0) → δ_0; γ = 0 | orthant mass 0 against 1 at (0, 0); ν = 0 | holds | N03 |
| EntropyAndSourceCoding 1.4 (addition) | as in the Lean row | 0 < 0.6931; 0.6931 = 0.6931; 0.6365 < 1.0986 | holds | none |

Source locators matched to a declaration of the cited file in this pass (AAC26, file and line of the worker's copy): 4.1, 4.2, 5.1, 8.1–8.4 (PP/PartitionPathsAndColumnAxioms.lean lines 67–100, 104–200); 5.3, 5.4, 5.5 (PP/PartitionPathNorm.lean lines 26–169); 5.6 (PP/AntitoneCastSucc.lean lines 180–181, 222); 7.1, 7.2, 7.3 (GM/Closed.lean lines 27–32, 114–116, 125, 128, 145–149; GM/HSInf.lean lines 42, 50); 7.4 (GM/HSInf.lean lines 78, 129, 138); 9.1, 10.1 (GM/BinaryGaussianModel.lean lines 19–51); 9.2, 9.5 (SRI/AtTopGe.lean lines 26–35; SRI/CardIdentity.lean line 23); 9.3, 9.4, 9.6, 9.7 (SRI/IntegralCongrAeOfForallEq.lean lines 53–109, 144–181).

### Supplier citations of the sections

ContinuousRankLatticesAndFiltrations, its Part II and RealisationOfMatrixRankFunctionals were read at the heads of their open pull requests, the others on main. One row holds the citations of one section into one roadmap.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | ProbabilisticAndMetricNumberTheory §5.1a | yes | yes | finite-label entropy |
| 3.2 | EntropyAndSourceCoding §1.4 | the unit this package adds; 1.4 is free after 1.3 | yes | equality case |
| 6.1 | ContinuousRankLatticesAndFiltrations 1.3, 7.1, 7.2, 8.1 | yes | yes | 7.2(b) m(x ∗ y) = m(x) + m(y) in any total rank; 8.1(d) |
| 6.2 | ContinuousRankLatticesAndFiltrations 1.3, 3.1, 3.3, 7.1, 7.2 | yes | yes | 1.3(d) directed distributivity; 3.3(b) (t·x)_a = x_(a/t), 0·x = const_0; 7.2(a) |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 9.4, 10.2, 12.5, 13.3 | yes | yes | 9.4(b) least system; 13.3(a) mass 0 or 1 |
| 7.2 | ContinuousRankLatticesAndFiltrations 9.2, 10.2 | yes | yes | rank–nullity for every matrix, strict monotonicity |
| 7.3 | ContinuousRankLatticesAndFiltrations 1.3, 4.1–4.3, 5.1, 7.1, 7.2 | yes | yes | 7.1's own route uses the same n_c |
| 7.4 | ContinuousRankLatticesAndFiltrations 12.3, 12.4 | yes | yes | 12.4(b) is the map gr |
| 9.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | column span |
| 9.1 | ContinuousRankLatticesAndFiltrations 3.1, 10.2, 10.3 | yes | yes | |
| 9.2 | ContinuousRankLatticesAndFiltrations 1.2, 1.3, 3.1, 3.4, 4.3, 10.2, 10.3, 12.4 | yes | yes | 12.4(a): rank(φA) = rank(A), t(φA) ⊆ φ(tA) |
| 9.2 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | monotone in U |
| 9.3 | ContinuousRankLatticesAndFiltrations 4.3, 5.2, 7.2 | yes | yes | 7.2(b) m(shift_c x) = m(x) + c·val(⊤) |
| 9.4 | ContinuousRankLatticesAndFiltrations 1.2, 1.3, 3.3, 5.2, 7.1, 7.2, 8.1 | yes | yes | |
| 9.5 | ContinuousRankLatticesAndFiltrations 3.3, 3.4, 7.1, 7.2, 8.1, 10.2, 10.3 | yes | yes | 10.2 rank(U^ι) = card(ι)·rank(U); 10.3 images commute with joins |
| 9.6 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | |
| 9.7 | ContinuousRankLatticesAndFiltrations 1.2, 4.2, 10.2 | yes | yes | |
| 10.2 | ContinuousRankLatticesAndFiltrations 4.1, 4.2, 5.1 | yes | yes | |
| 10.2 | ContinuousRankLatticesAndFiltrationsPartII 7.2 | yes | yes | ⟨x, y⟩ = M(x, y), ‖x‖² = M(x, x) |
| 10.3 | ContinuousRankLatticesAndFiltrations 4.3, 5.1, 10.2 | yes | yes | |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 7.2 | yes | yes | 4.1(b) ⟨a·x, b·y⟩ = ab⟨x, y⟩ |
| 10.4 | ContinuousRankLatticesAndFiltrations 4.1 | yes | yes | uniqueness for n = 2 |
| EntropyAndSourceCoding 1.4 (the addition) | EntropyAndSourceCoding 1.1 | yes | yes | relabelling for f injective on the values of X; nonnegativity of conditional entropy |
| EntropyAndSourceCoding 1.4 (the addition) | ProbabilisticAndMetricNumberTheory §5.1a | yes | yes | chain rule; that roadmap is already in the supplier's own list |

Outside *Needs* lines: GaussianTailsAndOrthantProbabilities 2.4 (Check of 10.3) exists on main; RealisationOfMatrixRankFunctionals 3.2 (Check of 9.7) exists and its Check has the remark on integer matrices over ℚ; ContinuousRankLatticesAndFiltrationsPartII 4.4(a) exists (comparison only); ArithmeticDynamics 2.6–2.7 exist; the other roadmaps named in the Scope section for comparison exist on main (Exchangeability under `Completed/`).

Pinned names opened: every Mathlib declaration of the contracts list in the file the list names (25, among them `Setoid.completeLattice`, `Matrix.map` in `LinearAlgebra/Matrix/Defs.lean`, `ConvexOn.slope_mono_adjacent`, `MeasureTheory.tendsto_measure_of_null_frontier`, `ProbabilityTheory.multivariateGaussian`); Tau Ceti `labelEntropy`, `condLabelEntropy`, `labelEntropy_nonneg`, `labelEntropy_nonneg_le_log_card`, `labelEntropy_comp_of_injective`, `labelEntropy_pair_eq_add`, `labelEntropy_pair_of_indepFun`, `condLabelEntropy_nonneg`, `sum_mul_log_div_le_of_nonneg`, `sum_mul_log_div_eq_iff`, `countablePartitionEntropy`, `MeasureTheory.Measure.quantile`, `upperQuantile` (body inf {x : t < cdf μ x}), `map_quantile_volume_Ioo`, `TauCeti.WassersteinSpace.isometry_quantileLp`, and `MeasureTheory.FiniteMeasure.tendsto_measure_of_null_frontier_of_tendsto` (N03).

Copyright. The cited files of the source are Lean code without prose, so the comparison of wording is statement against code. Compared in this pass: the definition of a filtration (4.1), the operations (4.2), the column axioms (8.3), the prime-defect and Gaussian functional axioms (8.4), row allocations and E (8.2), closed classes and independence (7.1), the chain law (10.1), and the docstrings of `IsPartitionFiltration`, `IsStablePathPredicate`, `colRankIntegral`, `IsClosedClass` and `IsGaussianOnChains`. The README's prose is its own; what coincides is the mathematics and, as the README now says, the axiom labels and several short Lean bodies. Arrangement: the source is a tree of Lean files; Layers 1–5 and 8 draw on one file and its neighbours, Layers 6, 7, 9 and 10 on files of three other folders in no fixed order, so no run of layers maps onto a run of files; the order of Layers 1–5 is forced by the *Needs* lines (1.2 → 2.1 → 3.3 → 4.4 → 5.1).

Source independence: 13 passages compared with 1 source (statement against code; the cited files have no prose), none shared beyond formulas and the axiom labels; largest share AAC26, 86 of 86 locators; contents compared with AAC26's folder structure: independent.

Research link: none found. The README's only source is AAC26 (Alpöge, Anonymous and Claude, readable edition by Sutherland, 2026), a machine-written Lean development; the README names only planned roadmaps of the same family as users and no published result that states or uses the headline targets. Rests on the README.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: probability and lattice theory, mathematics. The headline targets (Gram formula, box inequality, Gaussian chain law) and the central notions (entropy profile, column functional axioms, integrated column rank) are carried only by AAC26, a GitHub repository of machine-written Lean (venue read from the fetched files' addresses and the manifest: no journal, no publisher); no refereed source found in the README or the manifest. The authors of AAC26 do not match the pull request's author. The lowest rung is close to the pins (Mathlib `Setoid`, Tau Ceti `labelEntropy`).

## Not verifiable

- 7.3(a) for more than one pair in F or F′, 7.4 for n ≥ 2, and the induction of 9.7: the README gives outlines and names the difficult step. I checked the statements on the instances in the table and that the source has theorems of these shapes (AAC26, GM/Closed.lean line 145, GM/HSInf.lean lines 78–139, SRI/IntegralCongrAeOfForallEq.lean line 102), over a field for 9.7; I did not check the proofs, nor 9.7 over a general commutative ring beyond its instances.
- Elaboration of `Suggested.lean` and of the addition's declaration: no Lean was run in this pass; I read the signatures and the elaborated types supplied with the package.
- For 24 of the 47 source lines the statement was not matched to a single declaration (the file names are machine-made); the files exist and their declaration lists were read.
- Ownership against open pull requests was checked through the search of the open roadmaps' files and the four supplier heads; the open revision of EntropyAndSourceCoding was not read as a file in this pass (the overlap search reports no second adder of its 1.4).

## Source issues

- none

## For the human reviewers

- Scope: all 86 source locators go to AAC26, a GitHub repository of machine-written, unrefereed Lean (`packages/EntropyProfilesAndGaussianModels/sources.toml`, version note); no refereed source states the headline targets or the central notions.
- Licence: AAC26 is recorded as Apache-2.0 with a NOTICE. Several definitions of `Suggested.lean` (`agreeOn`, `agreeOff`, `zeroExtend`, `IsPartitionFiltration`, `pathSum`, `profileQuantile`, `gaussianExcess`, the set in `IsGaussianOnChains`) have the bodies of its PP/PartitionPathsAndColumnAxioms.lean and GM/BinaryGaussianModel.lean under other names; the README says so.
- Licence: the manifest classes the repository as an author's page; it belongs to the readable edition's editor (Sutherland), one of the two persons the NOTICE names.
- Ownership: Layer 6 states results that the README says belong with ContinuousRankLatticesAndFiltrations 7.2, an open pull request; whether they move there is the maintainers' choice. Layer 6 now rests on that roadmap alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0a032636c70618c86cc64375d6e1c9a76b87f07d", "job": "RT-EntropyProfilesAndGaussianModels~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
