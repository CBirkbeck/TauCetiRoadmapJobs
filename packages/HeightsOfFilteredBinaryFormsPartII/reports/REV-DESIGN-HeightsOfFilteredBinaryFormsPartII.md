<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39316#issuecomment-7862678047 -->
Review (claude) of 782ffe2

Verdict: accepted

**Source independence:** 20 passages compared with 1 source, none shared; largest share AAC26, 28 of 28 source lines; contents compared with AAC26 (the file lists of its folders MapDegreeDefects, FiltrationHeights, BoundedStepFiltrations, PrimeWeightedDegrees, BoundedFiltrationIntegrals): independent.

**Research link:** Layers 5–10 state, as mathematics, the ten estimates for an Arakelov degree on an arithmetic Gaussian geometry that the Alpöge–Anonymous–Claude Lean proofs (Alpöge; readable edition Sutherland, 2026), project 11-abc-roth-subspace-class-groups, prove at C = 2000 and use for their abc, Roth, subspace and class-group results; rests on the README's References and the source files read. No refereed statement found.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository whose files, read here, carry all four headlines. Field: mathematics (heights of filtrations, arithmetic geometry). No cited author matches the submitting account.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. Every sampled locator opens on the cited file of AAC26 and supports the statement, the six clauses and the three imported estimates agree term by term with the source's structure of ten estimates, every recomputed constant and Check agrees with its theorem, and every cited supplier section exists and states what is used. There are three small corrections and two format notes, none blocking. One fact for the maintainers: the base roadmap HeightsOfFilteredBinaryForms is still a board design under repair and is not in the merge order, so the dependency check draws no edge to it.

Source independence: 20 passages compared with 1 source, none shared; largest share AAC26, 28 of 28 source lines; contents compared with AAC26 (the file lists of its folders MapDegreeDefects, FiltrationHeights, BoundedStepFiltrations, PrimeWeightedDegrees, BoundedFiltrationIntegrals): independent.

Research link: Layers 5–10 state, as mathematics, the ten estimates for an Arakelov degree on an arithmetic Gaussian geometry that the Alpöge–Anonymous–Claude Lean proofs (Alpöge; readable edition Sutherland, 2026), project 11-abc-roth-subspace-class-groups, prove at C = 2000 and use for their abc, Roth, subspace and class-group results; rests on the README's References and the source files read. No refereed statement found.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for AAC26, an unrefereed GitHub repository whose files, read here, carry all four headlines. Field: mathematics (heights of filtrations, arithmetic geometry). No cited author matches the submitting account.

## C01 — In the route of (5a) of 6.5 the bound for the primes outside the allocated sets is the bound for one point, not "in all"

A reader who recounts the error of (5a) cannot tell from the sentence as written whether the contribution of these primes is 2k²R²·log(2H) for one point or for all k of them, and the total 364·k³R² of the next sentence needs the second reading to be recomputed. For one v the terms of m(u_v(p); y, z_v) at the primes outside 𝔓_v are at most 2k·log(2H)·r(z_v)·r(y) ≤ 2k·log(2H)·R·kR = 2k²R²·log(2H), by 4.1(d) and 4.2(b); over the k points this is 2k³R²·log(2H). With that value the count is the one the route gives: 360·k²R² + 2k³R² (from the L_v) + 2k³R² ≤ 364·k³R², and 360 + 160 = 520 for the second term. Write "at most 2k·log(2H)·r(z_v)·r(y) ≤ 2k²R²·log(2H) for each v, so 2k³R²·log(2H) in all". No stated result changes: the threshold 520 stands.

## C02 — The source lines of 6.5 and 10.2 do not say where the source's statement is narrower

A reader who opens the cited file expects the statement of the README and finds another. In AAC26 the clause behind (5) is stated for data whose radii all equal R, and its third part for a point whose matrix is the identity (ScalarColumnImage.lean, lines 101 and 108 of the worker's extraction); the README states it for every R within which the z_v have integer steps and for a first row ±(1, 0). The source's estimates (1) and (3), and so its ten estimates, are stated on the mixed alphabet only (same file, lines 80 and 87; DegLog4.lean), while 10.2(a), (b) are stated for rich alphabets and for every coordinate alphabet. The README's forms are correct and imply the source's (the routes of 6.5 and 10.2 show it, through HeightsOfFilteredBinaryForms §§1.2(c) and 5.5(b) and the generality of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§5.2, 6.3 and 7.4), and 6.2 and 6.3 already carry such a sentence for their constants. Add one to the source line of 6.5 ("the source states the clause for equal radii R and, in (5c), for the identity matrix") and one to the source line of 10.2 or to the *Sources* convention ("the source works on the mixed alphabet"), as the Conventions of ArakelovDegreesOnArithmeticGaussianGeometriesPartII do.

## C03 — The route of 4.3 takes both division matrices from a route that builds one of them

The left inverse of m_p needs s and s′ for the same p, with s·m_p = p₂^e·1 and s′·m_p = (−p₁)^e·1. The route of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.6 builds s when abs(p₁) ≤ abs(p₂) and s′ otherwise, because it wants the bound on the entries. Both exist as integer matrices for every p: division from the leading coefficient, respectively from the constant coefficient, never uses the comparison of sizes (for e = 1, m_p = (−p₁, p₂)ᵀ, s = (0 1) and s′ = (1 0)). Say so in one clause ("both divisions of that route give integer matrices for every p; the comparison of abs(p₁) and abs(p₂) there serves only the entry bound"), so that an implementer does not look for a case distinction that the statement of 4.3 does not have.

## N01 — Four letters carry two or three meanings each, twice inside one formula

a is the integer of Layer 9, the quantity a(y, z; R′, R, x) and the bound of estimate (3); in 9.2 and 9.3 the term `a(z_3, z_0; R₁, R₀, c/a)` has both. H is the entry bound, the hull families H_e, the subspace H of 2.3 and the chain H_i of 1.3(e); in 8.2 `H = jets^1_(2R′)(H_e)`. P is a prime and, in 6.3, the point P_(v₀). The *Names* convention covers m only. A sentence there for a and H, or other letters in 2.3 and 1.3(e), would do.

## N02 — The Needs line of 8.1 omits ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.1

The route of 8.1 turns the bound for δ(S(e+1), c₀) into a bound for gdef through the definition of δ, which is §2.1 there; the line lists §2.3 only. No cycle arises.

## Verified sound

**Principles.** No route-specific shortcut: clauses 6 and 7 speak about every prime with reduced data and bound the errors over every finite set of primes, and no statement is restricted to good primes. No re-planned roadmap: forms, sections, hull families and the bounds with 90 are cited from the base, never restated. Supply runs one way. No copied passage, no algorithm. The five statements planned for suppliers (1.1, 1.2, 1.3, 2.2, 3.1) are each a section of this roadmap with a sentence naming the roadmap and layer where it belongs; their suppliers are open pull requests or a board package, so that is the rule. The text has no gap token and no contract of the form "must provide". I searched the suppliers for each: ContinuousRankLatticesAndFiltrations §5.2 bounds the levelwise integral by the distance, not the converse; LatticeSystemsWithRealScalingAndPlaces §13.1 has the bracket and its limit but not the containment form, and §§5.2, 5.3 have none of the rules of 1.3; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.2 and 4.1–4.2 have neither the image bound at a point nor controlled subspaces; ArithmeticGaussianGeometriesPartII §§3.2, 4.5 have neither.

**Dependency check** (output):

    candidate: HeightsOfFilteredBinaryFormsPartII is not in the merge order yet; checked as if placed after ArakelovDegreesOnArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)
    depcheck: 48 roadmaps, 168 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The base draws no edge because it is not in the merge order (see Not verifiable and the last section).

**Sources: the sample.** All fifteen sampled targets were read against the cited files of AAC26 (line numbers are those of the worker's extractions).

- 1.1: DistLeMeasure.lean lines 772–794 have ∫ abs(s − t) dν = 2∫ rel under equal first moments and d² ≤ 2R·∫ abs(s − t) dν for filtrations bounded by R. Supports (a), (b).
- 1.3: RelLeENNReal.lean lines 24–26 (a), 38–39 (b), 45–47 (c), 54–55 (d), 68–70 (e); hypotheses as in the README (the source's (a) is at a prime, the README's at a v-scalar condition, which the route covers).
- 4.2: ScalarColumnImage.lean lines 41–43 (the definition, with v_ℓ(u)·z and b^ℓ_y); PadicValIntLog.lean lines 81–82 (the termwise bound of (b)).
- 5.1, 5.2: EHp.lean lines 40–47 (the rank jumps over 1 ≤ j ≤ 2ΣR, 0 where no reduced data exist), 58–59 ((a)), 65–66 ((b)), 74–76 and 93–94 (the levelwise bound and the distance with 4ΣR).
- 5.3: ScalarColumnImage.lean lines 114–121; HpSumLeSum2.lean line 102 (C ≥ 90).
- 6.1: RangeEqLog.lean lines 20–25; PadicValIntLog.lean lines 60–62 and 72–75 (the local terms, with (R_v − m(z_v))·v_ℓ(u_v(p))).
- 6.5: ScalarColumnImage.lean lines 97–112; PrimesIsCoprimeCondition.lean lines 26–38; ArithmeticDataShare2.lean line 290 (4·90 + 200 + 10).
- 7.1: MatrixMatrix.lean lines 50–51, 62–64, 93, 107–108 (generated sections as an image of a power, the levels of the fibre, the bound (2H)^(2ΣR)).
- 8.1: Range.lean lines 52–53, 91, 95–96, 112–114; ArithmeticFinRange2.lean line 53 (90 + 96).
- 9.1: Disjoint.lean lines 20–23, 71; LogLeComapSubmodule.lean lines 29–31, 54–55; ExistsIdealMvPolynomial.lean lines 117–118, 151–152, 158.
- 9.2: AevalIdentity.lean lines 92–99: the statement with (n + Σ m(z_v))·(R₁ − m(z_3)) + 8R₁², and the error log 2·4R₁(n + R₀) + λ(2n + 2R₁) + 2R₁·(m + 3λ(4R₀ + 3)) + 3λ((2R₀ + 2)(2R₁) + 2n + 2R₁), which is Err₉ with m = 120·R₀²·log(2R₀) and (2R₀ + 2)(2R₁) + 2n + 2R₁ = 4R₀R₁ + 6R₁ + 2n. The local term of the route agrees with lines 72–79: Σ_(j<2R₁) (1 − rank (z_3)_(R₁−j)) = R₁ − m(z_3).
- 9.3: ScalarColumnImage.lean lines 140–149; Disjoint.lean lines 77–80 (the upper bound); ArithmeticFinRange2.lean line 116 (200 + 8·90 + 2·160 + 329).
- 10.1: ScalarColumnImage.lean lines 80–92 and 151–161: estimates (0)–(3) and the structure with ten fields, in the README's order.
- 10.2: DegLog4.lean lines 15–20 (both thresholds, 16·90 + 416), DegLog3.lean lines 19–29 (C = 2000), HpSumLeSum2.lean lines 25, 56, 102, ArithmeticBox2.lean line 192 (18·96 + 33).

The author flagged no locator as unverified. Further locators opened: MDvdMul.lean lines 37–40 and 59–62 (4.1(c), (d), with the identity for Δ_vw), ToTowerConstantsImpl.lean line 130 (the constant 200), RangeEqLog.lean lines 83–88 and 95–98 (6.3).

**Library declarations opened at the pin.** `Real.log_zero` and `Real.log_nat_eq_sum_factorization` (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`); `padicValInt`, `padicValInt.zero`, `padicValInt.eq_zero_of_not_dvd`, `padicValInt.mul` (`Mathlib/NumberTheory/Padics/PadicVal/Basic.lean`; `mul` asks both factors nonzero and a prime, which 2.1 has); `IsCoprime` (`Mathlib/RingTheory/Coprime/Basic.lean`), `IsCoprime.pow` (`Mathlib/RingTheory/Coprime/Lemmas.lean`), `Int.gcd_eq_gcd_ab` (`Mathlib/Data/Int/GCD.lean`), `Matrix.adjugate_fin_two` (`Mathlib/LinearAlgebra/Matrix/Adjugate.lean`), `Real.pi_le_four` (`Mathlib/Analysis/SpecialFunctions/Trigonometric/Basic.lean`), `Real.sqrt` (`Mathlib/Analysis/Real/Sqrt.lean`). All twelve exist where cited. The pinned Tau Ceti has no arithmetic Gaussian geometry, no Arakelov degree in this sense, no filtration height and no residue data; its only "Arakelov degree" is that of hermitian bundles over a number field (`TauCeti/Examples/NumberTheory/NumberField/HermitianBundle/Degree/Basic.lean`), another object, as the *From Tau Ceti* paragraph says.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a), (b) | two lines of K², R; x = const_1, y = const_0, R = 1 | d² = 4R², 2R·∫rd = 2R·2R, 4R·∫rel = 4R·R; second: d² = 1, ∫rel(y_a, x_a) = 0, 2·1·∫rd = 2 | (a) sharp; (b) fails without equal moments, as the Check says | none |
| 1.1(c) | integer steps within R | y_a = ⊥ for a > R, ⊤ for a ≤ −R; sum over −R < i ≤ R | holds | none |
| 1.3(a)–(e) | (a) t = (2), t′ = (0), c = 2; (b) I = o, Y = 0; (d) I = o, Y = scale_a(o); (e) 0 ⊆ o ⊆ o, Z = scale_q(o) | scale_1(o) ⊆ scale_1(o); q + 0 = q; min(a, nq) ≤ n·min(a, q); q + 0 ≤ q | hold; each route step recomputed from axioms (ii)–(iv) and purity | none |
| 1.2 | S = o, n = shift_c(o) = scale_(−c)(o); the sign reversed at φ = 1 | min(φ, c) ≤ c; reversed: 1 − 0 = 1 > h(o, o) = 0 | holds; the direction is pinned | none |
| 2.3 | e = n = 1, 𝔫 = r(U_0) + scale_ω(o); ω = 0 | ω − ω·rank U_0 + ω·rank U_0 = ω; 0 ≤ n·ldef | equality; the row ev_u·(u − σ) = (0, …, 0, u^n) recomputed | none |
| 4.1(c), (d) | rows (1, 0), (1, −2), p = (2, 3) | u = 2, −4; Δ = −2; identity for Δ expands to (ad − bc)(αp₁ + βp₂); log 2 ≤ 4·log 4 | holds | none |
| 4.2 | u = 0, ±1, 12; y = z; z = const_c | 0; 2·log 2 + log 3 = log 12; b_z(ev(ξz)) = ξ·r(z)² from 12.3(d), (e); (ω·const_c)° = const_0 | holds | none |
| 4.3 | p = (0, 1); p = (2, 0); e = 1 | left inverse = deletion; ldef_2 = e ≠ 0; s = (0 1), s′ = (1 0) | holds; coprimality needed | C03 |
| 5.1 | k = 1; ΣR = 0 | e_P = 0; 2e_P = difference of the identities of §5.4(d), moments equal | holds | none |
| 5.2 | k = 1; k = P + 1 | distance 0; no admissible p̄; rel(y_i, x_i) ≤ rank E′.S(j) − rank E.S(j) recomputed by rank–nullity | holds | none |
| 5.3 (clause 6) | ΣR = 0; C = 90 | 0 ≤ 0; 2ΣR·(ΣD + 90·(ΣR)²·log(2HΣR)) | holds for C ≥ 90 | none |
| 6.1 | j = 0; no primes | −2λ(1) + Σ(brackets ≤ ldef((1), S(1)) = 0) ≤ 0 | holds | none |
| 6.2 | one point, z = const_c; ΣR = 1 | Σ_j (rank S(j) − j·rank Y_j) = (c − R)(c + R) = ‖z‖² − R²; ε_a = 10·log 2 + 12·log 6 ≈ 28.43 ≤ 40·log 10 ≈ 92.1 ≤ 160·log 2 ≈ 110.9 | holds | none |
| 6.3 | j = 2, R = 1, p = (1, 2) | t = (1/2, 1, 2), t·g = (2, 1, 1/2), q = 2, q·t·g = (4, 2, 1) = ev_p; R = 0 gives a = 0 | holds; errors 2λ(2j + 1) + 2λ(2R + j + 2) ≤ 4λ(4ΣR + 1) | none |
| 6.4 (clause 4) | ΣR = 0; constants | 0 ≤ 0; 90·(2ΣR)²·log(4HΣR) ≤ 720·(ΣR)²·log(2HΣR); 720 + 160 = 880 ≤ 920 | holds for C ≥ 920 | none |
| 6.5 (clause 5) | k = 0; R = 0; k = 1; H′ ≥ H | all terms 0; Σc_v = k²R² − m(y)², c_v ≤ 4kR²; error 360k²R² + 2k³R² + 2k³R² ≤ 364k³R², 360 + 160 = 520; the clause at H = max implies it at any bound H′ (Err on the left with a minus sign) | holds for C ≥ 520; implies the source's form | C01, C02 |
| 7.1 | k = 1 at 0; ΣR = 0 | V = X^(2R), level z_(R−j); no j | holds; coefficients of V at most (2H)^(2ΣR) | none |
| 7.2 (clause 7) | constants; k = 0 | arguments of λ: 4R² + 6R, 10R, 8R ≤ 4(R + 1)²; λ(4m²) = 4m²·log(8m²) ≤ 12m²·log(2m); 4·24 + 8 = 104; 4R(2R + 1)·2 ≤ 16(R + 1)²; 16·90 + 416 = 1856; Λ₇ = C·ht p ≥ 0 | holds for C ≥ 1856 | none |
| 8.1 | one point at ∞; ΣR = H = 1 | c_j = ±f_(e−1−j), ldef = 0; 2λ(e + 2) + 2λ(2e + 1) ≤ 4λ(2e + 2); 8λ(4) = 32·log 8 = 96·log 2 | holds; 90 + 96 = 186 | none |
| 8.2, 8.3 (clause 8) | ω = 0; ΣR = 0 | rel ≤ 2R′·ldef + ω(R′ρ_e − j_1), then φ = (R′ − m(z′))ω; Σ_e j_1 = J_1 + ΣR·m(z′), Σ_e ρ_e = ΣR + Σm(z_v) | the sum is the clause | none |
| 9.1 | (a, b, c) = (1, 1, 2); R₁ = 1, e = 3 | minors 1, 1, −a, −1, −b, −c; values 1, −2, −1, a + c; g₃⁻¹ = [[1/c, a], [0, c]]; g_1γ = [[−1, b], [−1, −a]], g_2γ = [[0, c], [−1, −a]]; image rank 2R₁; a², 2a | holds | none |
| 9.2 | trivial filtrations; R₀ = R₁ = 1 | Err₉ = 13.86 + 29.96 + 166.36 + 110.84 + 193.51 ≈ 514.5; 1191·64·log 8 ≈ 1.58·10⁵ | statement is the source's | none |
| 9.3 (clause 9) | (1, 1, 2); trivial filtrations; n ≥ 4 | log(a + c) ≤ log 2 + log c; 1 + 160 + 720 + 8 + 2 + 240 + 24 + 36 = 1191 ≤ 1569, each of the four bounds for Err₉ recomputed (R₀ ≤ (n − 1)/3, 4R₀R₁ ≤ n²/3); left side ≤ 2R₁λ(R₀ + 2) ≤ 2n²·log(2n) | holds for C ≥ 1569 | none |
| 10.1 | zero path in (1); B = 0 and trivial change in (3); each estimate | 0 ≤ C·δ; (3) empty for B = 0; multipliers of C: ‖F x‖ + δ > 0, R·log(2R/δ) ≥ R·log 2, log(2 + RBa) ≥ log 2, (ΣR)²·log(2HΣR) ≥ 0, Err₅ ≥ 0 on both sides of (5a), n³·log(2n) > 0 | monotone in C | none |
| 10.2 | thresholds | 2·log 2 + 4·3^(1/2) ≈ 8.31; 24·log 24 ≈ 76.27; 18·76.27 + 33 ≈ 1405.9 < 1761 < 1856; (3 + 4·3^(1/2))·π ≈ 31.19 ≤ 44; max(0, 9, 77, 1406, 920, 570, 90, 1856, 186, 1569) = 1856 | holds | C02 |
| Headlines of the Summary | against 5.1–5.3, 6.4, 6.5, 7.2, 10.2 | 90; 920; Λ with 1856 and (ΣR + 1)²; 4ΣR·e_P and 4ΣR·err_P | same hypotheses and constants as the layers | none |

**Supplier citations.** HeightsOfFilteredBinaryForms was read at its board design as submitted, ArakelovDegreesOnArithmeticGaussianGeometriesPartII at its board package, ArithmeticGaussianGeometries at its board design, the others at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §§3.1, 3.2, 4.3, 5.1, 5.2 | yes | yes | 5.1(a) at r = 0, 5.1(b), 5.2 |
| 1.2 | LatticeSystemsWithRealScalingAndPlaces §§4.1, 4.4, 13.1, 13.2 | yes | yes | 13.1(a): the bracket increases to h; (C2): scale_t = shift_(−t) on lattices |
| 1.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | rel decreasing in the second argument |
| 1.3 | LatticeSystemsWithRealScalingAndPlaces §§3.1, 4.1, 4.2, 4.4, 5.3 | yes | yes | (L1), (C2), the v-scalar condition, 5.3(b) |
| 1.3 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (ii)–(iv), the triangle inequality |
| 2.1 | ArithmeticGaussianGeometriesPartII §1.1; ArithmeticGaussianGeometries §2.1 | yes | yes | (R1) |
| 2.1 | LatticeSystemsWithRealScalingAndPlaces §§4.2, 4.4, 11.1, 12.2 | yes | yes | Λ(y) as a least upper bound for finite-step y; ev = scale_(m(y))(Λ(y)) |
| 2.1 | ContinuousRankLatticesAndFiltrations §§3.3, 4.4 | yes | yes | dilation |
| 2.2 | ArithmeticGaussianGeometries §2.1; ArithmeticGaussianGeometriesPartII §§1.1, 3.2 | yes | yes | (R1), (R4); 3.2(e) for the Check |
| 2.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 2.3 | ArithmeticGaussianGeometries §2.1; ArithmeticGaussianGeometriesPartII §§1.1, 3.1 | yes | yes | (R1), (R4), 2.1(d), 3.1(a) |
| 2.3 | LatticeSystemsWithRealScalingAndPlaces §§4.1, 4.2; ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | (C1), axiom (iv) |
| 3.1 | ArakelovDegreesOnArithmeticGaussianGeometries §§2.1, 2.2, Conventions | yes | yes | (D1)–(D3), 2.2(a), (b) |
| 3.1 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.3, 3.4 | yes | yes | 2.3(a), 3.4(a) |
| 3.1 | ArithmeticGaussianGeometriesPartII §§4.1, 5.1, 5.3; ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | (N1), (N4), 4.1(a), (b), (d); 5.3(a) for the Check |
| 4.1 | HeightsOfFilteredBinaryForms §8.1 | yes | yes | non-proportional first rows, reduced data |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces §§12.2, 12.3 | yes | yes | 12.2(b), (d); 12.3(a), (b), (d), (e) |
| 4.2 | ArithmeticGaussianGeometriesPartII §5.1; ContinuousRankLatticesAndFiltrations §§3.3, 4.4 | yes | yes | (A3) |
| 4.3 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.1, 2.6, 3.3, Conventions | yes | yes | see C03 for the route of 2.6 |
| 4.3 | ArithmeticGaussianGeometriesPartII §§3.1, 3.2, 5.1, 5.3; LatticeSystemsWithRealScalingAndPlaces §13.3 | yes | yes | 3.1(b), 3.2(a), 13.3(c) |
| 4.3 | HeightsOfFilteredBinaryForms Conventions | yes | yes | l_p and Form_e; same matrix as m_p |
| 5.1 | HeightsOfFilteredBinaryForms §§5.4, 8.1–8.4 | yes | yes | 5.4(d), 8.2(b), 8.3(B), 8.4(D) |
| 5.1 | ArithmeticGaussianGeometriesPartII §§4.1, 5.1 | yes | yes | 4.1(e) |
| 5.2 | HeightsOfFilteredBinaryForms §§4.4, 5.4, 8.1, 8.4 | yes | yes | 4.4(a), (d), 8.4(C) |
| 5.2 | ArithmeticGaussianGeometriesPartII §4.1; ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | (N1), (N5) |
| 6.1 | HeightsOfFilteredBinaryForms §§1.2, 4.1, 4.4, 8.1 | yes | yes | 4.4(a) |
| 6.1 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.4; ArithmeticGaussianGeometriesPartII §§3.1, 5.1; LatticeSystemsWithRealScalingAndPlaces §§4.1, 12.2 | yes | yes | 3.4(a) with s disjoint from supp ν |
| 6.2 | HeightsOfFilteredBinaryForms §§4.1, 4.4, 5.4 | yes | yes | |
| 6.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.3, 3.1, 3.3; ArakelovDegreesOnArithmeticGaussianGeometries §§2.2, 2.3 | yes | yes | 3.3(b), (d) |
| 6.2 | ArithmeticGaussianGeometriesPartII §5.1; LatticeSystemsWithRealScalingAndPlaces §§12.2, 13.5 | yes | yes | 13.5 asks ind n = 0, which ev has |
| 6.3 | HeightsOfFilteredBinaryForms §1.2; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.1, 2.4, 2.7, 8.1 | yes | yes | 2.4(b) with N = 1: all four hypotheses checked |
| 6.4 | HeightsOfFilteredBinaryForms §8.3 | yes | yes | (A) at e = 2ΣR |
| 6.5 | HeightsOfFilteredBinaryForms §§5.4, 5.5, 8.3; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §1.2 | yes | yes | 5.5(b); 1.2(e) |
| 7.1 | HeightsOfFilteredBinaryForms §§4.1, 4.5, 5.1, 5.3, 5.4, 8.1 | yes | yes | 5.3(c), 5.4(b) |
| 7.2 | HeightsOfFilteredBinaryForms §§5.4, 8.1, 8.3, 8.4 | yes | yes | 8.3(B) for 1 ≤ e ≤ 2ΣR + 1 |
| 7.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1; ArithmeticGaussianGeometriesPartII §§4.1, 5.1 | yes | yes | 3.1(f) |
| 8.1 | HeightsOfFilteredBinaryForms §§4.4, 8.3; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.3; ArakelovDegreesOnArithmeticGaussianGeometries §2.1; ArithmeticGaussianGeometriesPartII §§3.1, 5.1 | yes | yes | N02 |
| 8.2 | HeightsOfFilteredBinaryForms §§1.2, 2.3, 4.4, 5.1, 5.3, 6.2 | yes | yes | 2.3(a), 5.1(c), 5.3(a) |
| 8.2 | ArithmeticGaussianGeometriesPartII §5.1; ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | |
| 8.3 | HeightsOfFilteredBinaryForms §§4.3, 4.4, 5.1, 6.2, 6.4 | yes | yes | 6.4(a), (g) |
| 8.3 | LatticeSystemsWithRealScalingAndPlaces §§12.2, 13.5; ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | |
| 9.1 | HeightsOfFilteredBinaryForms §§1.1, 1.2, 4.1, 4.3, 4.6, 5.5, 8.1; ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | 4.3(b), 4.6(a), 5.5(b) |
| 9.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.2, 2.4, 2.7, 3.3, 3.4, 8.1 | yes | yes | 2.7(c) with 120 |
| 9.2 | LatticeSystemsWithRealScalingAndPlaces §§13.1, 13.5; ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | |
| 9.3 | HeightsOfFilteredBinaryForms §§5.4, 8.3; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.3 | yes | yes | |
| 10.1 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.1, 3.3, 5.2, 6.1, 7.4, Conventions; EntropyProfilesAndGaussianModels §§4.1, 4.3 | yes | yes | 6.1(c) for the finiteness in (2) |
| 10.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§5.2, 6.3, 7.4 | yes | yes | 24·log 24; 18·C₀ + 33 with the factor 3 |
| 10.2 | ArithmeticGaussianGeometriesPartII §5.2; EntropyProfilesAndGaussianModels §§1.1, 8.5, 10.3 | yes | yes | 5.2(b) |
| Conventions | ContinuousRankLatticesAndFiltrationsPartII §7.2; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.7, 8.1 | yes | yes | the definition of a agrees with the source (ScalarColumnImage.lean lines 66–72) |

No citation uses a shorthand or a list after a bare opener; every list of another roadmap's sections carries the roadmap's name and `§§`.

**Duplication audit.** Nothing here is stated by Mathlib, by the pinned Tau Ceti, by a roadmap on main or by an open roadmap pull request: the search of the open roadmaps and of main for the ten estimates, the local pairing, controlled subspaces and integral data at points finds no other owner. The suppliers name this roadmap as the planned owner of the ten estimates (the Downstream consumers of the base and of ArakelovDegreesOnArithmeticGaussianGeometriesPartII) and own none of them. The roadmaps named under "nearby words" exist on main (ContinuumRandomTrees, NeronModelsAndSemistableAbelianVarieties, HeightsRationalPointsAndObstructions). No open pull request changes this roadmap, none drops an id it cites, and it is no second copy of a roadmap on main.

Overlap check: read ArakelovDegreesOnArithmeticGaussianGeometries, ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, LatticeSystemsWithRealScalingAndPlaces, GaussianModelsFromPlanarPricesPartII; nothing shared.

**Completeness.** 28 targets in 10 layers; each has its hypotheses, a route, a Needs line, a source line and Checks; every layer ends with Examples and Dependencies. All 62 Checks were evaluated and are true; each tests something (sharpness of 2R in 1.1, the direction of the scaling in 1.2, coprimality in 4.3, the constants in 6.2, 7.2, 8.1, 9.2). The only outlined route is 9.2, which names its three inputs and the step that carries the difficulty; its statement is the source's. The layers are the roadmap's own: general lemmas, one-prime lemmas, reduction errors, values at integer points, then one layer for each estimate in the order their dependency lines force (5 before 7 through 5.1; 6 before 9 through 6.2), and no layer is named after a folder of the source. No process words, pull-request numbers, LaTeX delimiters or machine paths. A design has no `Suggested.lean`; nothing was elaborated (this lane does not elaborate).

**Headline theorems.** Good reduction of sections (5.3), heights at coprime points (6.4, 6.5), fibres at coprime points (7.2), the ten estimates (10.2). Each is stated in the Summary with the hypotheses and constants of its layer. At the package stage none is statable at the pins without the carriers of the suppliers (arithmetic Gaussian geometries, Arakelov degrees, integral data), which the module docstring will have to say.

Downstream use: the ten estimates at C = 2000 for every Arakelov degree on the mixed alphabet (10.2(a), (c); the consumers named in the README and the plan), 6 clauses: 𝔄 on the mixed alphabet → ArithmeticGaussianGeometriesPartII §5.1 and EntropyProfilesAndGaussianModels §1.1; deg → ArakelovDegreesOnArithmeticGaussianGeometries §2.1; estimates (0)–(3) → 10.1 with ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§5.2, 6.3, 7.4; the hypotheses of (3) → EntropyProfilesAndGaussianModels §1.1 and ArithmeticGaussianGeometriesPartII §5.2(b); estimates (4)–(9) → 6.4, 6.5, 5.3, 7.2, 8.3, 9.3; the constant → 10.2 (1856 ≤ 2000).

Downstream use: clause 6 at C ≥ 90 and the one-prime lemmas at other places (the third consumer), 3 clauses: integral and reduced data → HeightsOfFilteredBinaryForms §8.1; e_P with its three properties → 5.1, 5.2; a saturated realisation in a closed system with the scalar condition at ℓ → Layer 2 with ArithmeticGaussianGeometries §2.1 and LatticeSystemsWithRealScalingAndPlaces §4.2.

## Not verifiable

- The base HeightsOfFilteredBinaryForms at its repaired head: only its design as first submitted could be read here. Its two reviews, which I read, ask for changes in its Examples of Layers 6 and 7, in 2.2(g), 2.5, 6.2(e), 6.8, 7.1, 7.3 and 7.4 and in two source lines; this roadmap cites none of those items (it uses 6.2 for the definition of j_1 and for (b), (c), and 5.3(a) for rank H_e = ρ_e, which the first review confirms). Whether the repair kept the numbering of §§1.1, 1.2, 2.3, 4.1, 4.3–4.6, 5.1, 5.3–5.5, 6.2, 6.4 and 8.1–8.4 could not be checked.
- Ownership against open pull requests was checked by search of their READMEs, not by reading each of the 411.
- The route of 9.2 beyond its outline: the README locates its archimedean step in AAC26, EvalIff.lean, which I did not open; the statement of 9.2 itself was checked against AevalIdentity.lean.

## Source issues

- none

## For the human reviewers

- Order: the base HeightsOfFilteredBinaryForms is a board design under repair and absent from the merge order; the dependency check therefore places this roadmap after ArakelovDegreesOnArithmeticGaussianGeometriesPartII without an edge to its base. The base must enter the order first.
- Licence: AAC26 is an Apache-2.0 GitHub repository, machine-written and unrefereed; the README uses none of its identifiers. Its manifest entry classes the raw file host as an author's page (A. V. Sutherland's repository).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "782ffe2ab82af3dfa9ef5e370ca7fe9db21276e4", "job": "REV-DESIGN-HeightsOfFilteredBinaryFormsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
