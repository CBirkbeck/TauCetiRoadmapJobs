<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39539#issuecomment-7867333620 -->
Review (claude) of 3bad074

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points) are carried only by LSABC26, a GitHub Lean repository whose README says no person has read the proof in full; no refereed source found in the README. Maintainers' decision 1 names the Alpöge–Anonymous–Claude repository; LSABC26 is a rewriting of that release in another repository, and I could not confirm that the release carries these notions.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 26 passages compared with 1 source (the 19 locator blocks and 7 further passages of prose, and a scan of the whole README against 22 files of the source), one shared (R01); largest share LSABC26, 19 of 19 locator blocks; contents compared with LSABC26's file tree: independent. Layer 2 gathers definitions from ten files; 5.1–6.3 follow the five theorems of one file in order, an order the needs force (5.2 needs 5.1, 6.1 needs 5.2, 6.2 needs 6.1, 6.3 needs 6.2).

**Research link:** The README places Layer 1 in Malle's conjecture (the index of ArithmeticStatisticsPartV §3.9) and in counts of number fields and torsion of class groups; LSABC26's README lists these as applications of its short tangent theorem. Both rest on the README and on LSABC26, which is unrefereed.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sentence of 2.2 that defines the size of an integer polynomial reproduces the source's sentence, clause by clause, with one verb changed

   A roadmap is published under the project's licence, so its sentences must be its own; a definition can share its mathematics with a source but not the source's sentence. The opening sentence of 2.2 (README line 138, "An integer polynomial … *has size g* … always means 'size at most g'") stands beside the head of LSABC26 Definitions/Size/Polynomial.lean (lines 11–12 of the worker's text of that file). The two share a run of 14 consecutive words (from "degree is at most g" through "of its coefficients"), then, after one verb ("add up" for "sum"), a further run of 13 words that includes the whole aside on what "size g" always means, in the same order and with the same semicolon. A scan of the README against the 22 source files I read found no other shared run that the mathematics does not force (the next longest are statements of a dozen words or fewer: the index as moved points minus nontrivial cycles, the bound of 4.1).

   The smallest change is to write the sentence again, for instance: "Fix g ∈ ℕ. An integer polynomial, in any set of variables, *has size g* when two bounds hold at once: its total degree does not exceed g, and the ℓ¹-norm of its coefficient vector does not exceed 2^g. Size is an upper bound, so a polynomial of size g has every size g′ ≥ g." The Checks of 2.2 (2X² + 2X + 2, X − 12, X² − 2) read the same under this wording: I recomputed them against it (ℓ¹-norms 6, 13, 3 against 2^g).

**Summary.** Possibly out of scope: the only source is an unrefereed Lean repository that rewrites the release a maintainers' decision names, and is not that release. The mathematics of the design is sound: every statement, route, Check and worked example I recomputed holds, all fifteen sampled locators and the headline 𝒮 match the source, and every supplier section and library name resolves. One finding blocks: the opening sentence of 2.2 reproduces the source's sentence. There are four small corrections and two format notes, none blocking.

## C01 — Ownership is given to a Part II and a Part III that exist nowhere

The scope paragraph (README line 577) says that derivative minors, relative minima, discriminant bounds, the count of fields unramified outside m and the final statements "belong to its Part II", and the comparison "to its Part III"; the downstream consumers say the same. Neither roadmap is on main, in an open pull request, or among the board's packages (I read the list of packages under review and the list of open roadmaps; only target requests exist). A reader would take the count of number fields and the class-group bounds of the title as owned work. Say instead that these are outside this roadmap and planned, and name what the planned continuation still needs that nobody owns: a proof of 𝒮 (no roadmap plans one; I searched the open roadmaps and main for the short tangent theorem, Witt vanishing and log tangent vectors and found nothing) and the passage from fields to rigid points. The same sentence could say that Layer 1 is consumed only by that continuation, which the layer's opening already admits.

## C02 — Hermite's theorem is cited for intermediate fields of an arbitrary A, and the supplier states it for subfields of a fixed separable closure

In 1.2(ii) (line 86) the finiteness of U(d, m) is "Hermite's theorem of ArithmeticGaloisDuality §R02.3.1 … applied to the intermediate fields of A over ℚ", and the contract (line 611) paraphrases the supplier as counting "intermediate fields of a fixed extension of K". The supplier's statement counts the subfields L ⊆ K^s of a fixed separable closure. For A = AlgebraicClosure ℚ the two agree; for a general algebraically closed A of characteristic 0 one step is missing. Add it, as the route of 1.1(iii) already does: every embedded field lies in the relative algebraic closure of ℚ in A (Mathlib `algebraicClosure`), which is an algebraic closure of ℚ, and Hermite is applied there. Correct the contract's wording to the supplier's.

## C03 — The needs of 5.1 and 5.2 omit §2.4, which their statements use

The hypothesis of 5.1 ("has no relation of degree κ and height L/Q") and the conclusion of 5.2 are notions of 2.4, and both `*Needs:*` lines (lines 462 and 482) list 2.4 only through 3.1 and 5.1. An implementer scheduling 5.2 from its own line would not see it. Add §2.4 to both lines.

## C04 — The contract for the index of a permutation should say that conjugation is by an arbitrary element of S_n

Section 1.1 proves that ind(K, γ) does not depend on the numbering of Hom(K, A) "since the index of a permutation is invariant under conjugation (ArithmeticStatisticsPartV §3.9)". The supplier's unit is written for a nontrivial transitive G ≤ S_n and lists `ind(h g h⁻¹) = ind(g)` without saying where h ranges; a change of numbering conjugates by an arbitrary h ∈ S_n, and 1.1 also uses n = 1 (K = ℚ), where the group is trivial. The supplier's bullet "ind(g) = #support(g) − #cycles(g) for g ∈ S_n" covers both, since the cycle type is a conjugacy invariant in S_n. Cite that bullet for the independence of the numbering, and say so in the contract (line 607).

## N01 — The letters in the headings refer to a list the reader does not have

Headings read "1.1 (a)", "1.2 (c)", and the Conventions explain that item (b) of Layer 1 "is the convention above". The letters follow a numbering from outside the README. Would the headings read better without them, citing sections by number only?

## N02 — The letter k changes meaning between 5.2 and 6.1

In 5.2, k = σ(s+4) and the points are y_0, …, y_k; in 6.1, k = σ(s+4) + 1 is the number of points. The route of 6.1 says so, but a different letter in one of the two would spare the reader the check.

## Questions for the author

- 1.2(i) says every K is unramified outside 0, and the Check makes U(2, 0) infinite. I did not open the source's definition of the set of primes dividing m at m = 0, so I could not tell whether the source's set at m = 0 agrees. If it does not, would one sentence saying that the convention at m = 0 is this roadmap's be useful to the continuation?

## Verified sound

Elaboration: not available (this lane does not elaborate); a design has no Lean file, so the one-tactic probe and the `#check` comparison do not apply. Headline theorems, from the Summary: the statement 𝒮 (3.1), small hypersurfaces cover no large grid (4.1), rigid points are few (6.3); each is stated in a layer with the same hypotheses as in the Summary.

Dependency check: `candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsion is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)`; `depcheck: 50 roadmaps, 175 edges, 0 problem(s)`. No UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. All four suppliers are on main. The planned supplier statement (the step normalisation of places) is 2.1, a section of its own, with the sentence naming the completed roadmap GlobalNumberFields and its layer, as the rule for a completed supplier asks; the README has no gap token and no "must provide" line.

**Sources, the seeded sample (15 targets) and 3.1.** All read in LSABC26 at the cited file and declaration; the name, the hypotheses and the conclusion agree in each.

- 1.1: `NumberSubfield`, `NumberSubfield.index` (sum over the cycle type of length − 1, for the algebraic closure of ℚ; the README's general A is its own, and says so); `sum_cycleType_sub_one_eq_zero`.
- 1.2: `NumberField.unramifiedOutside`, `IsUnramifiedOutside` (ramification index 1 outside S); constants in Statements.lean: tower 4 of (n+1)^2^(d+40)^2 and of (n+1)^2^(d·l+41)^2.
- 2.1: `Place.abs` (adicAbv with base exp of the step), `valueGroupStep` = log p / e, `abs_algebraMap`, `isIntegral_iff_abs_finite_le_one`, `Place.ord`.
- 2.2: `PolySizeLE`, `smallPolyValues`, `smallPolysOver`, `HasSmallRelation`, `mem_smallPolyValues_range`.
- 2.3: `relationTangentSpace_anti`, `apply_eq_zero_of_eq_zero` (g ≥ 1), `relationTangentSpace_eq_top`, `pointsAndDifferences`, `eq_pointsAndDifferences` (the source at one size of a scale; g ≥ 2 is the README's, and its route proves it), `comp_mem_relationTangentSpace_of_comp_eq_zero`.
- 2.4: `HasBoundedHeightRelation` and `.mono`.
- 2.5: `logTangentNorm` (forms: coordinates and minors; side: the step where the order is a unit), `logTangentNorm_le_iff`, `logTangentNorm_comp_le`, `AdelicNorm.lattice`, `localNorm`.
- 2.7: `IsSlowLogTangent`, `rigidPoints`, `rigidPoints_mono`, `IsShort.isSlowLogTangent` (0 < g), `IsSlowLogTangent.comp`.
- 2.8, 2.9: `GrowthScale` (four axioms as in 2.9), `slowest` (dim 2^(s+1)), `polySameDim` (size (X + dim 0)^(dim s ^ s)), so the size at s is (X+2)^(2^(s(s+1))) = σ_X(s); `two_pow_mul_tower_le`, `mul_tower_le`.
- 3.1: `hasBoundedHeightRelation_or_hasShortFamily`, hypotheses 1–6 and the standing variables (Λ ≥ 0, C inside the integers of log house at most Λ, the class `HasSmallInterpolants` with its instance for every number field); `degreeDiscrError` = (1 + log d)^κ + log of the root discriminant.
- 4.1: `cardLE_of_forall_hasBoundedHeightRelation` (k ≠ 0, 1 ≤ H, constant 49). 4.2: `Real.exists_classes_mul_abs_sub_le` (18·L·P).
- 5.1, 5.2, 6.1, 6.2, 6.3: the five theorems of New/Corollaries/FieldCount/RigidPoints.lean, with thresholds tower 2 of σ(s+8), tower 2 of σ(s+16), tower 3 of σ(s+22), and the bound tower 4 of σ(s+26)·exp(H/σ s)·exp(Σ e).

**Adversarial table.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(i)–(iii), Checks | ℚ(∛2), cyclic cubic, ℚ(√2), ℚ | transposition 1, 3-cycle 2; n − 1 = 2; Hom(ℚ, A) one point, index 0; for n ≥ 2 a γ with 1 ≤ ind ≤ n − 1 < a | holds; Ind(2) fails for ℚ(∛2), holds for the cyclic cubic, Ind(3) fails for both | none |
| 1.2(i)–(iii), Checks | m = 0, 1, 2; d = 0, 1, 2; n = 0, 1 | disc −4, 8, −8 have only the prime 2, so #U(2,2) = 4; U(d,1) = {ℚ}; T₄(1): 2, 4, 16, 65536; 40² = 1600, 41² = 1681; (d·l+1)+40 = d·l+41 | holds | C02 (route for general A) |
| 2.1 API, Checks | ℚ(i) at (1+i); 12 over ℚ | step (log 2)/2; abs(1+i) = 2^(−1/2); abs(2) = 1/2; N(𝔭)^(−2) = 1/4; (1/4)(1/3)(12) = 1 | holds; the two normalisations differ at 2 | none |
| 2.2 API, Checks | 2X²+2X+2, X−12, X²−2, 3a²−b; g = 0 | ℓ¹ = 6 (≤ 8, > 4), 13 (≤ 16, > 8), 3 (≤ 4), 4 (≤ 4); at g = 0 only constants of absolute value ≤ 1, so "members of S have size g" needs g ≥ 1 | holds | R01 (wording only) |
| 2.3(i)–(v), Checks | 12; (12, 144); g = 1…4 | lowest coefficient −12·q(0), at least 12 > 8; X₂ − X₁² has ℓ¹ 2, degree 2; derivative along u is u₂ − 24u₁; at g = 4, X₁ − 12 (ℓ¹ 13 ≤ 16) and X₂ − X₁² force u = 0; X_d − X_a + X_b has ℓ¹ 3 ≤ 4 | holds: 𝒯₁ = ℚ², 𝒯₂ = 𝒯₃ = line (1, 24), 𝒯₄ = 0 | none |
| 2.4 API, Checks | empty tuple; 12 with X/4 − 3; κ = 0 | 12/4 − 3 = 0, heights log 4 and log 3; a nonzero constant has no zero | holds | none |
| 2.5(i)–(v), Checks | x = (3, 9) at 3; (2, 4) at 2; x = 12; x = 0 | ξ = (1/3, 2/3): coordinates 3·(1/3) = 1, minor 0, norm 1; ξ = (1/3, 0): minor 2/3 of absolute value 3; at 2, abs(o₂) = 1/2 so ξ₂ integral; Λ_12 = (1/3)ℤ; Λ_0 = ℤ | holds | none |
| 2.6 API, Checks | x = 12, u = 4; empty τ | u/x = 1/3, least nonzero of (1/3)ℤ; total length ≥ −log 3; empty sum 0 | holds | none |
| 2.7(i)–(iii), Checks; Layer 2 example | y = 12; y = 0; ι = ∅; y = (12, 144) | slow iff v ∈ 4ℤ and abs(v) ≤ 12e^(−η), so rigid iff e^η > 3; v/y = (q/12, q/6), q ∈ 4ℤ from the condition at 2, minor 2q/12 − q/6 = 0 at 3; box abs(q) ≤ 12e^(−η₁), 6e^(−η₂) | holds; monotone in g in the stated direction (𝒯_(g′) ⊆ 𝒯_g) | none |
| 2.8(i)–(v), Checks | X = 0, 1, 2; s = 0, 1, 2; k = 0, 1 | σ₀ = 2, 16, 2^64; (s+1)(s+2) − s(s+1) = 2s+2; σ₁(0) = 3 > 1; 2·T₂(0) = 4 = T₂(1); T_j(y) + t ≤ T_j(y+t) by 2^t·a ≥ a + t | holds | none |
| 2.9(i)–(iv), Checks | σ = 2; s ↦ 2^(s+1) | (8σ)^20(σ+1) ≤ σ^80·σ² at σ = 2 (16 = 2⁴); σ(s+8) ≥ σ^256; 16 > 8 refutes the false scale; s(s+1)+s+1 ≤ (s+1)(s+2) | holds | none |
| 3.1 and (a)–(d), Checks | ℚ; ℚ(i); τ = ∅; B = 0 | bracket ≥ 1, so B·ℓ ≥ 1 and B = 0 is impossible; ℚ: 0 + 1 + 0 = 1; ℚ(i): log 4 / 2 = log 2 | holds; agrees with the source's theorem | none |
| 4.1, route and Checks | κ = 0; k = 0; k = κ = 1 | at most 3e^(2H) rationals of height ≤ H; #S ≤ (3e^(2H))^T; κ < T ≤ e^(TH); log 3 < 2H; total exp(5TH); k = κ = 1: 3e^(4H) ≤ e^(98H) | holds with 5, so with 49 | none |
| 4.2, route, Checks, example | R = Y = 1; R = 4; r = 2, s = −2; r = 0 | values 2·5 + 1 = 11 ≤ 18; 8RY + 5 ≤ 13RY; e^(1/2) − 1 ≈ 0.65 ≤ 1; ⌊8 log 1.1⌋ = 0, ⌊8 log 1.2⌋ = 1; 4R > 2 | holds | none |
| 5.1, route | α = ∅; n = 3; x_l = 0 | #M ≥ e^((n−1)L)(2n)^(−n); values ≤ (2e^((2b+1)L))^(#α); exponent gap n − 1 − #α(2b+1) ≥ 2 against n·log(4n) < 2L; abs(v_l) ≤ e^L/2; hypothesis 4 from the 2.9 Check | holds; the pigeonhole route is complete | C03 |
| 5.2, route, Checks | η = 0, L = log 2; all points equal | M₀ ≤ σ(s+4)², M₀ + M₀² ≤ σ(s+4)^5 ≤ σ(s+8); σ(2σ+1)+2 = 12 ≤ 16 at σ = 2; 2·abs(2−1) ≤ 2 but 2·abs(1−2) > 1 | holds | C03 |
| 6.1, route | single point | log₂(Q^κ) ≤ κ(6 + κ²) ≤ κ⁴ = T₂(σ(s+16)+2); 49(κ+1)^k·L/Q = L | holds | N02 |
| 6.2, route, Checks | ι = ∅ | 18σL ≤ L²/2 ≤ e^L for L ≥ 36σ; e^(#ι·L)·∏e^(η+2L) = e^(3#ιL + Ση); empty: bound 1, set {()} | holds | none |
| 6.3, route, Checks, example | y = 0 with η → −∞; ι = ∅; y = 12 | B₀ = 3σ² ≤ σ⁴ ≤ σ(s+2); 3σ·H/(3σ²) = H/σ; e^(3σL₀) ≤ 2^(6σL₀); 6σ ≤ 2^(σ(s+25)) | holds; η ≥ 0 is needed | none |
| Conventions | h(12), h(−3/4); a count with y < 0 | log 12, log 4; both sides of the "if and only if" on counts fail for y < 0 | holds | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 1.2 | ArithmeticStatisticsPartI §0.7 | yes, on main | yes: embedded fields as finite-dimensional intermediate fields of a field A of characteristic 0 | the italic title in the contract is the unit's bold label |
| Conventions | ArithmeticStatisticsPartIV §3.1 | yes, on main | yes: h_m(K), 1 ≤ h_m(K), invariance under isomorphism | used for the continuation only |
| 1.1 | ArithmeticStatisticsPartV §3.9 | yes, on main | yes: ind as points minus orbits, as support minus cycles for g ∈ S_n, conjugation invariance | C04 |
| 1.2 | ArithmeticGaloisDuality §R02.3.1 | yes, on main | yes for A an algebraic closure of ℚ: the convention through `Algebra.IsUnramifiedIn`, and Hermite for subfields of K^s | C02 |

**Library declarations opened at the pins** (name and file): Mathlib `AlgHom.card` (FieldTheory/PrimitiveElement), `algebraicClosure.isAlgClosure` (FieldTheory/AlgebraicClosure), `AlgHom.liftNormal` (FieldTheory/Normal/Basic), `Equiv.Perm.cycleType`, `NumberField.discr_ne_zero`, `NumberField.discr_eq_discr_of_algEquiv`, `Rat.numberField_discr` (NumberTheory/NumberField/Discriminant/Defs), `NumberField.not_dvd_discr_iff_isUnramifiedIn` (for a prime p of ℤ and the ideal it spans), `NumberField.exists_not_isUnramifiedIn` (degree ≠ 1), `NumberField.house`, `IsDedekindDomain.HeightOneSpectrum.adicAbv` (any base above 1), `NumberField.HeightOneSpectrum.adicAbv`, `mem_integers_of_valuation_le_one`, `Ideal.ramificationIdx_tower`, `padicNorm`, `IsNonarchimedean`, `NumberField.absLogHeight₁` (any field of characteristic 0), `Rat.logHeight₁_eq_log_max`, `Height.logHeight₁_sub_le` (with the total weight times log 2), `NumberField.totalWeight_eq_finrank`, `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` (finite variables, a domain). Tau Ceti `Nat.tower` (tower 0 h = h, tower (c+1) h = 2^tower c h), `Nat.tower_succ`, `Nat.monotone_tower` (Data/Nat/Tower); `TauCeti.GlobalNumberFields.Place` (the sum of the primes and the infinite places) and `normalizedAbsValue` (the adic absolute value of the number field at a prime, w(x)^mult at an infinite place); `NumberField.zero_le_absLogHeight₁`, `NumberField.absLogHeight₁_ratCast`; `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`. Tau Ceti has no declaration of the roadmap's objects (I searched for sizes of polynomials, relations of bounded height, growth scales, the log tangent norm, and a tower inequality beside `Nat.tower`: none).

**Duplication audit.** By object, on main and at the open heads: no roadmap states the short tangent statement, log tangent vectors, rigid points in this sense, sizes of integer polynomials, relations of bounded degree and height, growth scales, the step normalisation of places, the index of an automorphism on embeddings or the sets U(d, m). ExplicitConsequencesOfAbc and its Part II (open) cite the related release for abc-type predicates and own heights split into finite and infinite parts, radicals and constants built on towers: different objects. No id this README cites is dropped by an open pull request, and no open pull request changes this roadmap.

Overlap check: read ExplicitConsequencesOfAbcPartII, SubspaceTheorem, ExplicitConsequencesOfAbc, DiophantineApproximationAndTranscendence, GlobalFields, ArithmeticStatistics, EffectiveBoundsPartII; nothing shared.

Downstream use: the count of rigid points (6.3, the Summary's third headline), 8 clauses: 𝒮 → 3.1; growth scale and level → 2.9; #ι ≤ σ(s), g ≤ σ(s) → 2.9; C ⊆ ℚ, η ≥ 0, H ≥ 0 → stated in 6.3; R(g, C, η, H) → 2.7 (through 2.3, 2.5, 2.1); height → Mathlib `NumberField.absLogHeight₁`; "at most" → Conventions; T₄ → Tau Ceti `Nat.tower`.

Downstream use: the statement 𝒮 (3.1), 7 clauses: number field, x, j → stated; C of algebraic integers of bounded house → Mathlib `NumberField.house`; hypotheses 1–6 → Mathlib `NumberField.discr`, heights; relation of degree κ and height ℓ/Q → 2.4; 𝒯_g(x; C) → 2.3; short family → 2.6; no proof route → by design, see the human reviewers' section.

Downstream use: the continuation's count "#U(d, m) ≤ A(d, n)·m^(1/n)" (the title's subject, from the source's Statements.lean), 3 clauses: U(d, m) → 1.2; A(d, n) → 1.2; its proof → no roadmap (C01).

Source independence: 26 passages compared with 1 source (the 19 locator blocks and 7 further passages of prose, and a scan of the whole README against 22 files of the source), one shared (R01); largest share LSABC26, 19 of 19 locator blocks; contents compared with LSABC26's file tree: independent. Layer 2 gathers definitions from ten files; 5.1–6.3 follow the five theorems of one file in order, an order the needs force (5.2 needs 5.1, 6.1 needs 5.2, 6.2 needs 6.1, 6.3 needs 6.2).

Research link: The README places Layer 1 in Malle's conjecture (the index of ArithmeticStatisticsPartV §3.9) and in counts of number fields and torsion of class groups; LSABC26's README lists these as applications of its short tangent theorem. Both rest on the README and on LSABC26, which is unrefereed.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points) are carried only by LSABC26, a GitHub Lean repository whose README says no person has read the proof in full; no refereed source found in the README. Maintainers' decision 1 names the Alpöge–Anonymous–Claude repository; LSABC26 is a rewriting of that release in another repository, and I could not confirm that the release carries these notions.

## Not verifiable

- LSABC26 Lib/Elimination/Polynomial/Combination.lean (cited in 2.2) and Lib/Polynomial/Derivative/Jacobian.lean (cited in 2.3): not opened; the statements they are cited for were checked by computation and in the other cited files.
- Whether the release that LSABC26 rewrites states the same notions: its text was not read.
- Elaboration: not available in this lane.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: the sole source, LSABC26, is an unrefereed Lean repository (lsernau/abc-lean), a rewriting of the release that maintainers' decision 1 names; the decision names another repository. Does it cover this roadmap?
- Scope: every theorem of Layers 5 and 6 assumes the proposition 𝒮 of 3.1; the README plans no proof of it, and no roadmap on main or open does.
- Licence: LSABC26's README states Apache-2.0, copyright Anthropic PBC, with proofs credited to Alpöge et al.; the manifest records it as an author's page.
- Personal mathematics: the source's owner and credited authors do not match any author named to me for this work.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3bad074519532bb55afe058318cdc21cdd0a5f21", "job": "REV-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsion", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
