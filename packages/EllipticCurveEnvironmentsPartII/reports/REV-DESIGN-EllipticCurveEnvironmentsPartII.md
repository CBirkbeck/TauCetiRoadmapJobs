<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47498#issuecomment-8112246402 -->
Review (codex) of 11bcfa6

Verdict: needs_changes

**Source independence:** 20 passages compared with 4 sources; no copied narrative or source tables found. Largest share OAI26lib, 17 of 31 source-locator citation occurrences in the specification and comparison (excluding the bibliography and source-status convention). Contents compared with OAI26lib's module/import organization: mathematical dependency grouping, with no independent expository order imposed by a source.

**Research link:** The addition, theta-section and local-metric targets supply the elliptic transfer framework in OpenAI (2026), OAI26BSD §3.2, and the canonical-metric comparison in OAI26TSF Definition 2.9. The claimed programme toward L-functions and Tate–Shafarevich finiteness is recorded in the README; this review verifies these interfaces, not those end-goal proofs.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying the theta-model headlines, verified in EC/RR, Weierstrass and MetricExists. The field is arithmetic geometry; the inputs meet existing sigma, theta, Riemann–Roch and height APIs. The added field-general disc law and uniqueness are explicit elementary deductions within that theory.

1. **F01** (P1) The monomials in the summary are not a basis unless the exponent of Y is restricted.

   The headline in the README, line 9, promises a basis containing every monomial with 2a + 3b = i ≤ d and i ≠ 1. At d = 6 it contains seven elements: σ⁶, σ⁴X, σ³Y, σ²X², σXY, X³ and Y². Section 1.4(c) gives dimension 6, and 1.1(f) gives the nontrivial relation Y² − X³ − AXσ⁴ − Bσ⁶ = 0. Thus the summary and the correctly indexed basis in 1.6 disagree.

   Restrict the headline to a ∈ ℕ and b ∈ {0, 1}, or use the functions a(i), b(i) already defined in 1.6, line 217. The repaired degree-six list has six elements and omits Y². OAI26lib EC/Weierstrass.lean, xpow, ypow and monMap_bijective, uses this parity restriction.

2. **F02** (P2) An open ball of radius zero is not a subgroup.

   Section 2.7a(i), README line 286, asserts that both strict and closed balls are subgroups for every real r ≥ 0. At r = 0, nonnegativity of ρ makes {P : ρ(P) < 0} empty, whereas {P : ρ(P) ≤ 0} = {O}. In particular the asserted strict-ball subgroup does not contain its identity. The closed-ball statements in the summary, line 10, and the comparison in 2.7, line 269, also need a nonnegative radius: at r = −1 their sets are empty.

   State the closed-ball assertion for r ≥ 0 and the strict-ball assertion for r > 0; in the comparison use 0 ≤ r < 1. Carry these domains into the plan's statement and ball API at lines 482 and 511. With those restrictions, ρ(O) = 0, evenness and the ultrametric inequality prove precisely the claimed subgroup laws, including the closed ball {O} at radius zero.

3. **F03** (P2) The plan omits hypotheses that its point formulas require.

   An implementer following the plan's statement fields would be asked to prove false formulas even though most corresponding README clauses have the necessary restrictions. In the plan, line 430 omits P ≠ O from ρ²max(1,|x|) = 1 and omits P + Q ≠ O from the slope identity; line 482 repeats the latter omission. At O the first identity is 0 = 1. On y² = x³ − 2 over a place above 5, take P = (3,5), Q = −P: both radii are 1, but max(1,|m|)ρ(P + Q) = 0, not 1. The hypotheses arrays do not supply these restrictions.

   The same problem affects line 663: c_w(O) = 0, so neither c_w = 1 when ρ < 1 nor c_w ≥ |Δ|_w holds at O, and exp(R(2O) − 4R(O)) = 1 ≠ 0 = c_w(O). The archimedean x-bound at line 771 needs P ≠ O. The chord identity at line 872 needs P,Q ≠ O: with P = O and Q = (3,5) at the good place above 5, its sides are 0 and 1. That line also drops the restrictions on r in the slope estimate: for P = Q = (3,5), |m|₅ = 5, s_w = 1 and r = 1 would give 5 ≤ 1; the stated README domain instead requires r ≤ δ(2P) = 1/5, giving 1 ≤ 1.

   Copy the clause-specific hypotheses from README 2.7(b)–(c), 2.7a(iii), 3.10(a)–(d), 3.12(d)–(e) and 4.14(d)–(e) into the corresponding plan fields. Preserve the clauses that genuinely include O. In the same repair, make the zero case explicit in the safe-point argument of README 3.10(e), line 395: R(2O) = 4R(O) follows from R(O) = 0, not from c_w(O) = 1. Also include O explicitly in the plan's filtration Check, line 528, as the README comparison does. The source signatures retain these exclusions: EC/Disk.lean rho_x and slope_exact; EC/FiniteMetric.lean correction_exact, correction_lower and raw_double; EC/ArchMetric.lean arch_x; EC/Metric.lean chordal and slope_three.

4. **F04** (P2) The reciprocal-minimum formula in the finite-place proof fails when the slope is zero.

   The proof of 3.10(b), README line 395, writes ρ(P + Q) = min(s′, 1/|m|). Under the total-division convention of line 24 this is false at m = 0, so that step cannot justify the ensuing case split. On y² = x³ − 7x + 10, take P = (1,2) and Q = (2,2). Their slope is 0, P + Q = (−3,−2), and P − Q = (13,46); all four points required by the clause are nonzero. At a place above 5 all three radii ρ(P), ρ(Q), ρ(P + Q) are 1. The displayed formula therefore says 1 = min(1,0) = 0.

   Replace it by ρ(P + Q) = 1/max(1/s′, |m|), or split into |m| ≤ 1/s′ and |m| > 1/s′ before taking reciprocals. The first form gives 1/max(1,0) = 1 on this witness and leaves the intended proof unchanged. It is exactly the reciprocal form supported by 3.10(a) and OAI26lib EC/FiniteMetric.lean, slope_norm, line 35. This defect is inherited from the filed proof route; correcting it should be recorded against R04.

5. **F05** (P2) The proposed numerator and denominator represent only the constant one.

   The Check of 1.3, README line 166 and plan line 279, says that constants are elliptic with N = D = 1. The criterion in 1.3(c) requires N = fD. For f ≡ 2 this reads 1 = 2, so the stated witness does not establish the Check.

   For the constant c, use N ≡ c and D ≡ 1 in S(0,0). At c = 2 the criterion is then 2 = 2; at c = 0 it is 0 = 0, with the denominator still nowhere zero. This agrees with OAI26lib EC/Regular.lean, ell_const, line 104.

6. **F06** (P2) The formula for the doubling iterates omits the exceptional value at zero.

   The Check of 2.8, README line 330, defines f(0) = 0 and f(x) = x² + 1 for x ≠ 0, but subsequently gives f_n(x) = x² + 4⁻ⁿ without restricting x. At x = 0 the actual iterates 4⁻ⁿf(2ⁿx) are all zero; the written expression is 1 at n = 0 and 1/4 at n = 1.

   Write f_n(x) = x² + 4⁻ⁿ[x ≠ 0], or qualify the displayed formula by x ≠ 0 and state f_n(0) = 0 separately. The limit remains q(x) = x². At x = 1 the repaired values are 2, 5/4 and 17/16, while at x = 0 they are 0,0,0. No change to the theorem or the sharp B = 3 witness is needed.

7. **F07** (P2) The zeta expansion is filed on a neighbourhood including zero.

   Section 2(a) of the filed text, board issue 42588, states the expansion for t near 0 with the total value 1/0 = 0. README 1.2(a), line 117, changes that to “for t ≠ 0 near 0”, dropping the value at the centre. OAI26lib EC/Zeta.lean, zeta_near, lines 29–32, quantifies over the ordinary neighbourhood filter, and its proof treats t = 0 explicitly at line 38. Thus the filed stronger domain is supported by the named source.

   Restore “for t near 0”, including the centre under the stated convention. At P = 0, t = 0 the equality is 0 = 0 + g(0), with g(0) = 0; at P ≠ 0 it is ζ(P) = g(0). This is a fidelity correction to the quantified statement, not a request for a different analytic expansion.

8. **F08** (P2) The filed transport statement also includes the zero grid index.

   Section 11(d) of the filed text, board issue 42588, states the phase identity for n ∈ ℕ and its χ_n consequence on G_n without excluding n = 0. README 3.11(d), line 419, adds n ≥ 1 to the consequence. The source EC/Ratio.lean, chi_natural, lines 234–236, has n : ℕ and no nonzero-index hypothesis. At n = 0 the defining power is φ⁰ = 1, so the consequence is the valid identity g(1) = 1 on G₀ = T².

   Carry that case as well. The current Part I §1.3(c) defines its Weil pairing only for n ≥ 1 (`TauCetiRoadmap/EllipticCurveEnvironments/README.md`, line 92, pull request 9292 at 597216f), so simply deleting the inequality while retaining that citation would leave χ₀ unspecified. State the extension χ₀ ≡ 1 by the same power formula here, and keep the comparison with the native nonzero-index Weil pairing restricted to n ≥ 1. This restores the filed clause without claiming a nondegenerate pairing at index zero.

**Summary.** Changes are needed: eight findings concern the basis headline, missing boundary hypotheses, two false Checks, a division by zero in a proof route, and two departures from the filed statement. The metric-existence target has the claimed formal-source signature, and both dependency checks pass. There is one small correction to a printed-page locator and no format notes.

Throughout, “the README” means `packages/EllipticCurveEnvironmentsPartII/design/README.md` and “the plan” means `packages/EllipticCurveEnvironmentsPartII/design/plan.json`. Source-library locators below refer to OAI26lib at commit 25d68c071b4859f800ddbe07a3d51f37830104d2; EC abbreviates its `lean/OAI/NumberTheory/RankCircuits/EC` directory. These are source readings, not claims that that development was built in this review.

## C01 — The Fourier clause of Theorem 3.7 is on printed page 26.

The manuscript comparison in README line 573 locates both Definition 3.6 and Theorem 3.7(iv) on page 25. Definition 3.6 is there, but the theorem continues onto page 26, where clause (iv) occurs: OAI26BSD lines 1203 and 1213 identify the printed page and clause. Use “Definition 3.6, p. 25; Theorem 3.7(iv), p. 26”, and “pp. 25–26” for the whole theorem in README lines 570 and 680 and `packages/EllipticCurveEnvironmentsPartII/sources.toml`, line 11. The theorem number and the comparison's mathematical subject are correct. The manifest was left as recorded by the author.

## Verified sound

All 17 numbered design sections, their routes and Checks, the three planned additions, and all 16 numbered sections of the filed text were read. The 15 seeded targets were checked against the named source declarations or, for the general-field addition, against its derivation and the native point carrier. The two other targets, 1.5 and 2.8, were checked too. There was no previous review or maintainer note to reconcile.

The principles audit found a genuine Part II extension of Part I, no second copy on main, no route restricted to good primes, no computational algorithm as a target, and no upward or cyclic supplier edge. Section 2.7a permits bad reduction, singular Weierstrass equations through their nonsingular point groups, positive characteristic and noncomplete fields. Source imports and proofs support the existence assertion without an extra hypothesis beyond being a theta model. The uniqueness additions concern the functions δ and N; they correctly leave the bound C_geo nonunique. None of the three advertised end-goal theorems is claimed as proved by this roadmap.

The following computations are evidence for the adversarial pass, not substitutes for the proof readings. Absolute values in the table are normalized by |p|_p = p⁻¹. O denotes the identity. The numerical theta rows use the README's τ = 0.3 + 1.1i, s = 1.3 − 0.4i and trivial gauge; their agreement is numerical, not a proof certificate.

| Statement | Instances tried | Computed values on the two sides | Result and change |
|---|---|---|---|
| 0.17(a)–(d), integer normalization and loss | n = 12 at 2,3,5 and infinity; empty sum; x = y = 1 at infinity | Norms 1/4, 1/3, 1, 12, all between 1/12 and 12; empty sum 0 against bound 0 at infinity and r at a finite place; 2 = 2·max(1,1) | Bounds and the archimedean loss are correct; n = 0 is excluded from the reciprocal bound. |
| 0.17(e), phases and multipliers | ξ = −1, order 2, including p = 2 | |ξ|² = |ξ²| = 1; nonnegativity forces |ξ| = 1 | Root-of-unity argument also covers the multiplier. |
| 1.1(a), addition sign | u = (0.2,0.15), v = (0.35,−0.1) | LHS 0.039907989935412926 + 0.14429976943307982i; RHS 0.039907989935412856 + 0.14429976943307965i | Difference below 2·10⁻¹⁶; reversing x(v) − x(u) changes the sign. |
| 1.1(b)–(f), extension, duplication and 2-torsion | u = 0; the same nonzero u; three nonzero half-periods | At 0: X = 1, Y = −1, Y² = X³ = 1; duplication values 0.4919272229157996 + 0.09824076512532919i and 0.4919272229157984 + 0.09824076512532895i; three torsion values −1 within 8·10⁻¹⁶ | Sign and lattice extension agree; extension of Y by +1 has the wrong limit. |
| 1.1(g), sigma comparison | w = 0 and increment by τ | Both functions vanish at 0 with derivative 1; increment of L − ζ is −2πi − η(τ) = −η(1)τ | DLMF normalization and positively oriented Legendre relation agree. |
| 1.2(a)–(c), total values and filling | P = 0,t = 0; n = 0,P = 0; n = 1,P = 0,f = σ | Expansion 0 = 0 + 0; n = 0 vanishing hypothesis forces f = 0 and the filling is 0; at u = 0 the residue section has value Dσ(0) = 1 | Central value must be restored by R07; no division by n is used without the n = 0 branch. |
| 1.2(e)–(f), two-pole expression | f = ψ_aψ_b, [a] ≠ [b], away from the poles | f/(ψ_aψ_b) = 1; f(−a)/ψ_b(−a) = 0; RHS 1 + 0·(ζ-difference) = 1 | Nonzero denominator follows from the distinct labels. |
| 1.3, rational representation and closure | U empty; constants 0,1,2; x away from O | On the empty set N = 0,D = 1 imposes no values; correct constants have N/D = 0,1,2; proposed N = D = 1 gives 1 instead of 2; for x, X/σ² = x off O | Criterion and closure routes hold; R05 repairs the Check. The zero function is excluded when used as a denominator on a nonempty set. |
| 1.4, dimensions and sampling | d = −1,0,1; labels zero and nonzero | Dimensions 0; at d = 0, respectively 1 and 0; at d = 1, dimension 1. Sampling at the zero of ψ_z has rank 0, elsewhere rank 1 | The degree and label exclusions are necessary and present. |
| 1.5 and planned general pencil addition | d = e = 2, h₁ = σ²,h₂ = X; w ≠ 0 versus w = 0; also s = 0,t ≠ 0 in the general sequence | For w ≠ 0: domain dimension 4, kernel 0, target 4. For w = 0: kernel 1, image 3, target 4. For s = 0: kernel consists of (a,0), with c = a/t | Surjectivity condition and the general exact-sequence maps have the right signs and domains. |
| 1.6 and the basis headline | d = 0,2,3,6; i = 1 | Cardinalities 1,2,3,6; top values 1,1,−1 for d = 0,2,3. At i = 1, truncated a = 0,b = 1 gives weight 3, not 1. Headline at d = 6 gives 7 elements and a zero linear combination | Section 1.6 is correct; R01 repairs the headline. |
| 2.7(b), disc normalization | y² = x³ − 2, P = (3,5), 2P = (129/100,−383/1000), p = 5 | ρ(P) = 1, ρ(2P) = 1/5; at 2P, ρ²max(1,|x|) = (1/25)·25 = 1 and ρ³max(1,|y|) = (1/125)·125 = 1 | Correct off O; at O both products are 0, exposing R03. |
| 2.7(c), chord bounds and good primes | P = Q; y² = x³ + 1 at 3 and 5 | Differences are 0 and ρ(P−Q) = 0; |Δ|₃ = 1/27, |Δ|₅ = 1 | Bad primes remain in scope. The good-prime criterion implies the required discriminant unit. |
| 2.7 and 2.7a, exact point-pair check | O and ±nP for 1 ≤ n ≤ 6, on y² = x³ − 2 and y² = x³ + 1; p = 2,3,5,7,11,13,383 | 2,366 indexed ultrametric comparisons passed (repeated torsion points retained); e.g. at 5 on the first curve, ρ(2P) = 1/5 ≤ max(1,1) = 1. Chord upper bounds were also checked where their hypotheses hold | Exact rational arithmetic, including inverse pairs and O. This is a finite check, not an assertion about all points. |
| 2.7a, integrality and characteristic boundaries | Nonintegral b = 5⁻⁶; cuspidal curve y² = x³ over fields of characteristics 2 and 3 with the trivial absolute value | At P = (2/25,3/125), 2P = (0,1/125): ρ(P) = 1/5 but ρ(2P) = 1. On the cusp over 𝔽₂, P = (1,1) has 2P = O, giving 0 ≤ 1; over 𝔽₃, 2(1,1) = (1,2), giving 1 ≤ 1 | Nonintegral example violates the omitted coefficient bound, as intended. Characteristic 2,3 and Δ = 0 do not invalidate the actual statement. Singular affine point (0,0) is absent from Mathlib's carrier. |
| 2.7a(i), radii | r = 0 and r = −1 | Strict radius-zero ball ∅; closed radius-zero ball {O}; closed radius-minus-one ball ∅ | R02; positive strict radii and nonnegative closed radii repair all cases. |
| 2.8 and planned upper-parallelogram addition | f(x) = x² + [x ≠ 0] on ℤ; f(x) = x² + 1; trivial group | First example at x = 1: f(2) = 5, 4f(1) − 3 = 5, but 4f(1) − 2 = 6. Iterates 2,5/4,17/16 → 1; at 0 they are 0. Second example A = −2,B = 3: f(2) − 4f(1) = −3 = 3A/2 and f − B/3 = x² = f + A/2. On the trivial group a quadratic function has 2f(0) = 4f(0), hence f(0) = 0 | Constants and asymmetric bounds are correct; R06 repairs the iterate formula. For f = |x|, 4f(x) − f(2x) = 2|x| is unbounded, so the lower-doubling hypothesis cannot be dropped. |
| 3.9, metric datum and uniqueness | O; C = 1; bounded difference D with D(P) = 1 and bound 1 | At O, |σ| = δ exp N gives 0 = 0·1; C = 1 gives ρ ≤ δ ≤ ρ. Quadraticity gives D(2P) = 4 > 1 | Metric axioms determine δ,N; mere factorization would not. A rescaling δ ↦ 2δ would require N(0) = −log 2 rather than 0. |
| 3.10(c)–(e), bad-prime correction | y² = x³ + 1, P = (2,3), p = 3; O separately | 2P = (0,1), ρ(P) = ρ(2P) = 1; c(P) = max(1/3,1/3) = 1/3 ≥ 1/27; c(P)ρ(2P) = |2y|ρ⁴ = 1/3. At O: c = 0, R = 0, exp(R(2O)−4R(O)) = 1 | Bounds are correct off O; R03 restores the domains and the separate safe-origin argument. |
| 3.10(b), zero slope | y² = x³ − 7x + 10, P = (1,2), Q = (2,2), p = 5 | m = 0, ρ(P + Q) = 1, but min(1,1/0) = 0; corrected reciprocal maximum = 1 | R04. All nonzero-point hypotheses of the clause hold. |
| 3.11, ratio, bicharacter and torsion transport | Identity automorphism, diagonal pairs; period pair l = ((1,0),(0,0)); n = 0 and n = 2 | On diagonal pairs r = Ω = 1. At l, r(l) = −1 while r(2l) = 1 = r(l)⁴. For n = 0, both transported powers equal 1; at n = 2, χ₂ takes ±1, both fixed by automorphisms | The nontrivial period value excludes a constant-ratio substitute. R08 restores the zero-index consequence. |
| 3.12, archimedean metric and uniformity in g | Trivial gauge; P = O; identity automorphism | N∞ = 0, F(0) = 1, δ∞(O) = 0; δ∞²|x| → 1 near O but its total value at O is 0; for g = id, N_g = N∞ | Compactness applies to the positive regularized function, not the singular x-expression at O. The same C works after pulling back by every g. |
| 3.13, common constant | (a,b) = (0,1) | Δ = −432; |Δ|² = 186624; n₀ ≥ 186625 and C_geo = n₀ + 2 ≥ 186627 | One constant dominates the finite-place bound, the archimedean bound and the coefficients. The formal source constructs Geo from Model alone. |
| 4.14, chord, slope, slack and uniqueness | y² = x³ − 2 over 5, P = (3,5), Q = 2P; slope at P,P; z = 0; archimedean s = 2 | Chord LHS 1·(1/25)·25 = 1 = ρ(3P)ρ(−P); slope |m|r = 5·(1/5) = 1 = s²; at z = 0, F = H = 1 and |Y| = 1. Archimedean sum s³ + 2s⁴ = 40 ≤ s¹⁰ = 1024 | Correct with README domains; R03 concerns lost plan hypotheses. Uniqueness follows by the bounded quadratic difference of 3.9. |
| 4.15(a)–(c), signs and powers in weights | Algebraic fixture N(x) = x² on ℤ, d = 2,z = 3,x = 1,y = 2,m = −2 | Polar 2xz = 6; translation exponents 36 = 16 + 20; pullback exponents −4 = 8 − 12; W(d,z,0) = 1 | Translation uses z + dy, and pullback uses m²d and mz with their signs. |
| 4.15(d), factorization by zeros | f = σ; f ≡ 2 at d = 0,z = 0; f = 0 at d = −1 | For σ, n = 1,c = 1,P₁ = O and both sides are δ([x]); constant case 2 = 2·1; negative degree 0 = 0·1 | Zero functions, empty products and degree truncation are all accounted for. |

The nonabelian-group test is inapplicable to 2.8's stated carrier, which explicitly requires an abelian group; S₃ and Q₈ are not admitted. Fields exclude the zero ring; 2.7a does not introduce a DVR or completeness assumption. Its proof uses only the polynomial chord identities, nonarchimedean bounds and nonsingular points, so it applies to ramified, unramified, equal-characteristic and trivially valued fields without a choice of uniformizer. The uniformizer comparison is separately confined to the complete discrete case.

Source verification, including the seeded sample:

| Design target | Source opened at its locator | Hypotheses, numbering and support |
|---|---|---|
| 0.17 | EC/World.lean: v_rat_inf, v_rat_fin, v_int_unit, v_int_both, loss, v_sum, v_phase (lines 39,41,52,60,89,116,82); EC/MetricAt.lean World.v_eps | Rational restrictions, integer exclusions and loss convention match. |
| 1.1 | EC/Addition.lean add_sigma', sec_X, sigma_double, eps_double, sec_Y, homogeneous (lines 22,74,105,125,146,176); DLMF23 (23.6.9), extraction lines 355–357 | Addition excludes the two lattice classes; duplication includes them. In DLMF set 2ω₁ = 1, 2ω₃ = τ and η(1) = 2η₁; the exponential coefficient is −η(1)/2. |
| 1.2 | EC/Zeta.lean zeta_near, Mild, Sec.withZeta, Sec.residue, Sec.diff_mul, diff_psi, sec_zeta_pair, Sec.zeta_pair (lines 29,62,109,168,180,187,191,213) | Ordinary neighbourhood at zero, integer n with total division, and pole exclusions checked. R07 records the altered domain. |
| 1.3 | EC/Regular.lean Regular calculus; Ell and Ell.sections (lines 24–88,91,154–160); ell_x, ell_y, ell_zeta, ell_slope (165,171,177,194) | “Elliptic on U” is the global quotient-of-sections predicate restricted to U, not an arbitrary locally holomorphic function. The criterion is exactly this definition; R05 is confined to the Check. |
| 1.4 | EC/RR.lean sample, finite-dimensional instance, exists_sample, finrank_space, rr, interpolation (lines 23,32,39,97,103,106) | n = 0 requires nonzero label; positive-degree dimension and interpolation match. The alternative pinned dimension citation is valid. |
| 1.5 | EC/RR.lean pencil_trick, line 129 | No-common-zero condition, 0 < d ≤ e and unequal labels in the equality case are present. |
| 1.6 | EC/Weierstrass.lean weights, xpow, ypow, sec_mon, mon_top, monMap, monMap_bijective (lines 20,30,31,47,63,109,122) | Natural-number truncation and parity match the body of 1.6, not the unrestricted headline. |
| 2.7 | EC/Disk.lean rho, rho_x, rho_y, chord_rule, rho_ultra, xy_dist, jac, xy_lower (lines 29,64,70,80,87,146,159,176); EC/Good.lean not_dvd, unit, smooth (24,32,35) | Model and nonarchimedean-place scopes inspected; off-origin and nonvertical-sum hypotheses retained in the source. |
| 2.7a | EC/Disk.lean chord_rule, line 80, with Mathlib Affine.addPolynomial_slope | The source statement is specialized to ℂ and integer coefficients; the README explicitly marks its field-generalization as argued here. Its polynomial proof survives in characteristics 2 and 3. R02 concerns its subgroup corollary. |
| 2.8 | EC/Quadratic.lean exists_of_upper, lines 85–91, and its proof | f(0) = 0, upper parallelogram, uniform B and doubling-stable safe set match. The sharper general addition is justified from the pinned Tate limit, rather than attributed to this specialized source lemma. |
| 3.9 | EC/MetricAt.lean ExactAt and MetricAt, lines 31,35–42; MetricAt.mono | All fields and the finite-place exactness disjunction match. Uniqueness is expressly added and has the bounded-quadratic proof. |
| 3.10 | EC/FiniteMetric.lean slope_norm, dx_mul, chordal_upper, correction, correction_upper/exact/lower, raw, raw_double, finite_metric (lines 35,40,48,60,63,66,70,83,103,147) | The theorem supplies |Δ|² at every finite place. The source uses a reciprocal maximum, avoiding R04's zero-slope error. |
| 3.11 | EC/Ratio.lean ratio, ratio_double, ratio_parallelogram, cross, ratio_add, polar_self, ratio_nsmul, phase_natural, chi_natural (lines 47,102,120,142,186,196,212,219,234) | Matched-pair condition and nonzero lead are essential and included. Natural n includes zero in both transport statements; R08. |
| 3.12 | EC/ArchMetric.lean archQ, archQuad, archD, archFactor, archContinuous, arch_compare, arch_chord, arch_x, arch_transport, arch_metric (lines 22,27,36,46,67,83,107,115,137,176) | The constant is outside the quantifier over automorphisms; the chart factor has value 1 at zero; chord and x estimates exclude the appropriate zero arguments. |
| 3.13 | EC/MetricExists.lean Model.exists_geo, lines 17–50 | Signature: E : Model entails existence of G : Geo with G.toModel = E. No existence class or unmentioned premise was found; the proof chooses the metrics and a single natural bound. |
| 4.14 | EC/Metric.lean slack, delta_x, delta_compare, chordal, v_coeff, delta_xy, slope_three, X_bounds, Y_bound (lines 56,81,93,122,136,148,155,163,174) | Normalization and power s⁵ match. The bounded-difference uniqueness and Néron comparison are additions with their own arguments. |
| 4.15 | EC/Weight.lean polarN, weight, weight_translate, weight_pull, cost_psi, cost_psi_ratio, cost_factor, cost_bound_factor (lines 23,33,57,64,75,80,89,103) | The nonzero-section result has d = n and c > 0; the zero-inclusive result has n = d.toNat and c ≥ 0. |

All four cited works are represented once in the manifest. No remaining author-marked unverified locator was found. OAI26BSD §3.2, Definitions 3.4–3.6, Theorem 3.7 and §§3.2.2–3.2.4 were read at printed pages 24–28; OAI26TSF §2.2 and Definition 2.7 at page 20 and Definition 2.9 at page 22 were also read. Their uses in the comparison section are descriptions, not substitute proofs of the design's theorem. C01 is the page slip found.

The duplication audit used object searches in the pinned libraries, roadmaps on main, open-roadmap heads and the board packages. The pins are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. Selected declarations opened, with their actual domains, are recorded here; the file paths are relative to the respective library repository.

| Object | Pinned declarations and files opened | Audit result |
|---|---|---|
| Absolute values | Mathlib `Algebra/Order/AbsoluteValue/Basic.lean:36`, AbsoluteValue; `Algebra/Order/Ring/Basic.lean:108`, IsNonarchimedean; `NumberTheory/Padics/Complex.lean:199`, norm_extends', and :206, isNonarchimedean; `NumberTheory/Padics/PadicNumbers.lean:866`, norm_p, :930 norm_int_le_one, :935 norm_intCast_lt_one_iff, :1065 norm_eq_zpow_neg_valuation; `NumberTheory/Padics/PadicVal/Basic.lean:798`, padicValInt_dvd | The native absolute value includes positive definiteness, not completeness. Integer/place transport and loss remain the new section's assembly of these inputs. |
| Point carrier and chord | Mathlib `AlgebraicGeometry/EllipticCurve/Affine/Point.lean:477`, Point, and :674 add_some; `AlgebraicGeometry/EllipticCurve/Affine/Formula.lean:175`, slope, :245 addX, :269 addPolynomial_slope | Point consists of zero or an affine point with a Nonsingular proof. It does not require the whole equation to have nonzero discriminant. Native chord operations are cited, not redeclared. |
| Classical sigma and zeta | Tau Ceti `Analysis/SpecialFunctions/Elliptic/Weierstrass/Sigma.lean:84`, weierstrassSigma; :135 zero criterion, :167 oddness, :176 derivative at zero, :206 logarithmic derivative, :355 simple lattice zeros; `Zeta.lean:193`, weierstrassZeta_add_coe; `Addition.lean:262`, addition, :275 duplication; `ReducedSigma.lean:192` and :211, corresponding reduced-sigma laws | These owners provide the classical functions. Part II's X,Y and gauge-dependent σ are related by 1.1(g), not a second classical sigma construction. |
| Theta dimensions | Tau Ceti `NumberTheory/ModularForms/JacobiTheta/Sections.lean:372`, finrank_thetaSections; `Analysis/Complex/AppellHumbert/LatticeSigma.lean:120`, finrank_thetaSpace_nsmul_appellHumbertData; `Frobenius.lean:574`, IsPositive.finrank_thetaSpace_add_ofAddChar | Positive degree and Im τ > 0 are required. Part I 2.7(d) supplies the comparison to S(d,z). The design explicitly cites the dimension theorem. |
| Pole basis and pencil | Tau Ceti `FieldTheory/FunctionField/RiemannRoch/Pencil.lean:118`, mem_riemannRochSpace_add_poles_iff; `AlgebraicGeometry/EllipticCurve/Affine/FunctionField/Genus.lean:151`, mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff, and :220 dim_natCast_zsmul_ofPoint_infinity | Existing pencil is 1,z in the high-degree range. The planned general exact sequence also covers a base divisor and arbitrary s,t; no identical existing target was found. Native pole basis has the q = 0 alternative and at most one y. |
| Formal filtration | Tau Ceti `AlgebraicGeometry/EllipticCurve/FormalGroup/Point/Depth.lean:70`, formalPointFiltration, and :125 mem_formalPointFiltration_iff_valuation_xCoord | This file uses completion at a place and k ≠ 0 in its coordinate criterion. It is a comparison, not a source for Part II's all-field ultrametric law. |
| Quadratic forms and limit | Mathlib `LinearAlgebra/QuadraticForm/Basic.lean:97`, polar, and :115 polar_comm; `GroupTheory/OrderOfElement.lean:203`, generated addOrderOf_nsmul_eq_zero; `Topology/Order/MonotoneConvergence.lean:155`, tendsto_atTop_ciInf. Tau Ceti `LinearAlgebra/QuadraticForm/OfParallelogram.lean:112`, map_zero_of_parallelogram, :120 map_neg_of_parallelogram, :170 map_zsmul_of_parallelogram, :188 map_add_add_add_map_of_parallelogram, :211 polar_add_left_of_parallelogram, :229 ofParallelogram; `NumberTheory/Height/TateLimit.lean:82`, tateLimit, :108 abs_tateLimit_sub_le, :117 tateLimit_comp, :161 tendsto_tateLimit, :204 tateLimit_unique | Injectivity of doubling is required in the general quadratic-map conversion and holds in ℝ. The general Tate limit supplies bounded comparison and uniqueness, but not the planned upper-parallelogram-to-quadratic assertion. |
| Canonical height and Weil pairing | Tau Ceti `AlgebraicGeometry/EllipticCurve/CanonicalHeight/Basic.lean:207`, Point.canonicalHeight_parallelogram_law; `AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/WeilPairing/Galois.lean:104`, weilPairing_torsionGaloisAction | These are comparisons on native elliptic curves. The pairing file requires a nonzero index, unlike the source's total χ convention; R08 distinguishes the two. |
| Analytic and finite-dimensional inputs | Mathlib `Analysis/Calculus/DSlope.lean:41`, dslope, and :200 AnalyticAt.dslope; `Analysis/Analytic/Basic.lean:109`, AnalyticAt; `LinearAlgebra/Dimension/Finrank.lean:61`, Module.finrank; `LinearAlgebra/FiniteDimensional/Defs.lean:74`, FiniteDimensional; `LinearAlgebra/FiniteDimensional/Lemmas.lean:173`, finrank_range_add_finrank_ker | Finrank alone does not assert finite-dimensionality; 1.4(a) supplies it before rank-nullity. The filled difference quotient has the derivative as its central value. |
| Compactness and transport | Mathlib `Topology/Maps/Basic.lean:357`, Topology.IsQuotientMap.continuous_iff; `Topology/MetricSpace/ProperSpace.lean:40`, exported isCompact_closedBall; `Analysis/Normed/Group/Bounded.lean:94`, generated IsCompact.exists_bound_of_continuousOn; `Analysis/Normed/Operator/Basic.lean:234`, ContinuousLinearMap.le_opNorm; `FieldTheory/IsAlgClosed/Basic.lean:81`, IsAlgClosed.exists_pow_nat_eq | The uses are on finite-dimensional real spaces, the compact torus, and ℂ. No arbitrary normed space is assumed to have compact closed balls. |

Supplier resolution was against main except for the new Part I roadmap, read at pull request 9292, head 597216f. Its README is `TauCetiRoadmap/EllipticCurveEnvironments/README.md`: §§1.1 and 1.3 at lines 43 and 86 supply the torus and phase; §§2.4–2.7 at lines 122,146,177,199 supply normalized functions, theta data, calculus, division, factorization and the native dimension comparison; §§3.8–3.10 at lines 238,263,291 supply coordinates, native point comparison, the integral theta model and its automorphism action; §4.11 at line 327 supplies places and the exact metrized-model fields. These cover every Part I prerequisite cited in the design. Its §4.14 existence hypothesis is mentioned only as a boundary/consumer condition, not imported to prove 3.13.

| Other roadmap citation | Current file and place opened | What is supplied or compared |
|---|---|---|
| ModularCurvesPartII §1.4a | `TauCetiRoadmap/ModularCurvesPartII/README.md:254` | Lattice sigma, normalization and oriented Legendre relation. |
| SpecialFunctionsLame §5.1 | `TauCetiRoadmap/SpecialFunctionsLame/README.md:686`, especially line 718 | Logarithmic derivative σ′/σ = ζ off the lattice. |
| ThetaFunctionsAndUnitsOfCMLattices §§1.2,6.1 | `TauCetiRoadmap/ShortGRH/ThetaFunctionsAndUnitsOfCMLattices/README.md:176` and :1405 | Dimension and classical/reduced-sigma comparison, including addition and duplication. |
| EllipticFunctionsLiouvilleTheory §§2.1,3.1 | `TauCetiRoadmap/EllipticFunctionsLiouvilleTheory/README.md:219` and :384 | Entire lattice-periodic functions are constant; Hermite decomposition is a comparison. |
| AbelianSchemesWithThetaStructuresAndTheirCohomology §1.2 | `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/README.md:210` | Frobenius dimension formula, comparison only. |
| SpecialFunctionsTheta §1.5 | `TauCetiRoadmap/SpecialFunctionsTheta/README.md:235` | Half-integral characteristic basis, comparison only. |
| ModularCurves §1.3 | `TauCetiRoadmap/ModularCurves/README.md:1273` | Functions with prescribed pole order at the origin and the low-degree bases. |
| EllipticCurves §§1.10,4.2 | `TauCetiRoadmap/EllipticCurves/README.md:639` and :1117 | Formal group, kernel of reduction and complete-DVR filtration, comparison only. |
| CanonicalModelsAndGonality §3.7; planned §3.10 | `TauCetiRoadmap/CanonicalModelsAndGonality/README.md:730`; existing last unit §3.9 at line 795 | §3.7 names the pencil trick in Noether's route. The plan owns a new general exact-sequence statement at the end of Layer 3; §3.10 is not occupied. It is not treated as already delivered. |
| HeightsRationalPointsAndObstructions §§0.18,0.21,0.23,0.24; planned §0.36 | `TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md:383`, :417, :440, :452 and §0.35 at :568 | Tate limit, polarization, canonical metrics and normalized Néron function. The new upper-parallelogram section extends the existing limit theorem; it does not duplicate it. |

The three plan entries are legitimate design-stage additions: the place facts stand in this roadmap's 0.17 and identify their home in Part I; the general pencil sequence is assigned to CanonicalModelsAndGonality Layer 3; the approximate upper-parallelogram limit is assigned to HeightsRationalPointsAndObstructions Layer 0. Both external owners exist on main and the planned ids are available. Their explicit statements and routes are in README lines 670 and 675. No completed supplier is being edited at the design stage, and the absence of the future units is not a finding.

The closest-roadmap audit read the scopes of EllipticCurveEnvironments (pull request 9292, README line 469), EllipticFunctionsLiouvilleTheory (main line 669; pull request 9292 line 720; pull request 6810 line 669), SpecialFunctionsJacobiElliptic (main and pull request 6810, README line 885), TateShafarevichFiniteness (pull request 9248, README line 357), and the overview and ownership boundaries of ThetaFunctionsAndUnitsOfCMLattices (main, README lines 3–70). Part I owns the carriers; the Liouville and CM roadmaps own the classical function theory cited above; Jacobi elliptic functions and the Sha descent target are distinct. Part III's board target, especially its ownership discussion and §4.17(c), was also read: its environment-existence assertion remains conditional, and its general disc-law discussion assigns that object to Part II when Part II supplies it. No conflicting owner, dropped cited id, second copy or conflicting revision of this new roadmap was confirmed.

Overlap check: read EllipticCurveEnvironments, EllipticFunctionsLiouvilleTheory, SpecialFunctionsJacobiElliptic, TateShafarevichFiniteness and ThetaFunctionsAndUnitsOfCMLattices from the three closest-roadmap lists; torus/theta-model carriers belong to EllipticCurveEnvironments, classical elliptic functions and Liouville to EllipticFunctionsLiouvilleTheory, classical sigma addition and lattice theta dimensions to ThetaFunctionsAndUnitsOfCMLattices, and the model-specific metric construction and all-field disc law to this Part II; no shared ownership with the Jacobi or Sha targets was found.

The required checks produced:

```text
candidate: EllipticCurveEnvironmentsPartII is not in the merge order yet; checked as if placed after EllipticCurveEnvironments (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 954 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The downstream-use check takes the principal filed headline, the theta-section output used by the torsor family, and the general disc headline from the summary. Each is provided at the right level, subject to the findings above.

Downstream use: every theta model admits unique metric functions at all places with one bound, 7 clauses: theta model and automorphism action → EllipticCurveEnvironments §3.10; places and target metrized-model fields → its §4.11; finite-place metrics including bad primes → 3.10; archimedean metrics uniform in the automorphism → 3.12; one natural constant dominating both bounds and coefficients → 3.13; exactness at good primes and inside the finite disc → 3.9(b)–(c), 3.10(e), 4.14(c); uniqueness of δ,N → 3.9(e), 4.14(g). This does not provide the extra base laws of Part I §4.12 or discharge the hypothesis of Part III §4.17(c).

Downstream use: theta sections have finite-dimensional sampling, the restricted Weierstrass basis and weighted factorization by zeros, 7 clauses: spaces and multiplier calculus → EllipticCurveEnvironments §§2.5–2.6; positive-degree dimensions and interpolation → 1.4 and TauCeti.finrank_thetaSections via Part I §2.7(d); X,Y and their degrees → 1.1; parity-restricted basis and coefficient expansion → 1.6; generation under the no-common-zero and label hypotheses → 1.5; positive weight and its translation/pullback laws → 4.15(b); degree, zeros, constant and zero-inclusive factorization → 4.15(d) using Part I §2.7(b). R01 corrects the summary, not the section-level provider.

Downstream use: disc balls on integral short Weierstrass equations over every nonarchimedean valued field are subgroups, 5 clauses: field and absolute value → Mathlib AbsoluteValue plus IsNonarchimedean; coefficient bounds → explicit hypotheses of 2.7a; group and chord formulas → Mathlib Affine.Point and addPolynomial_slope; positive-definite even ultrametric radius and integer multiples → 2.7a(i); permitted ball radii → 2.7a(i), corrected by R02. No completeness or good-reduction provider is needed.

The README's four headline groups are metric existence/uniqueness, the addition law and X,Y, theta dimensions/basis/pencil, and the general disc law. This is a design, with no `Suggested.lean` supplied or required in this lane. Consequently there are no sorried declarations to probe, no data definitions or options to audit, and no signature elaboration result. At the package stage the general disc statement is expressible using the native point group and a real-bodied radius definition. The model-specific headlines depend on the Part I carriers and must be stated only if those carriers are at the pins; otherwise their missing carriers must be identified in the module docstring. An import of another roadmap's `Suggested.lean` would not resolve that restriction. No finding is based on an absent Lean file at this design stage.

Filed text: 16 sections compared; departures: R07, R08.

## Filed text

This table refers throughout to the filed text, board issue 42588. All T1 statuses of the numbered mathematical sections remain T1; the manuscript comparison remains a comparison of what the manuscripts state. The end-goal chain in the filing is present in the opening Summary.

| Filed section | Design location | Result |
|---|---|---|
| §1 | 1.1(a)–(f) | Reworded; all filed clauses retained. New comparison clause (g) is additional. |
| §2 | 1.2 | Reworded except the excluded central value in (a): NOT CARRIED, R07. Other clauses, including total division for n = 0, retained. |
| §3 | 1.3 | Reworded; definition, criterion and closure laws retained. R05 concerns an added Check. |
| §4 | 1.4 | Reworded; dimension cited through TauCeti.finrank_thetaSections and Part I 2.7(d), as filed. |
| §5 | 1.5 and planned CanonicalModelsAndGonality §3.10 | Reworded; specialized pencil and general supplier addition retained. The addition is planned at the end of the owner's layer. |
| §6 | 1.6 | Reworded; restricted monomial indexing retained. R01 concerns the added summary form. |
| §7 | 2.7 | Reworded; all finite places and the archimedean definition retained. General-field 2.7a is additional. Missing restrictions in the plan are R03. |
| §8 | 2.8 and planned HeightsRationalPointsAndObstructions §0.36 | Reworded; filed weaker f − B bound, safe clause and general sharper supplier addition all retained. |
| §9 | 3.9(a)–(d) | Reworded; fields and monotonicity retained. Uniqueness (e) is additional. |
| §10 | 3.10 | Reworded; filed statements retained in README. R04 corrects a false filed proof step; R03 identifies restrictions lost in the plan and the safe-origin explanation. |
| §11 | 3.11 | Reworded, including Ω_g in place of the overloaded β; n = 0 in the χ consequence NOT CARRIED, R08. |
| §12 | 3.12 | Reworded; uniform archimedean constant and all stated domains retained in README. |
| §13 | 3.13 | Reworded; unconditional existence over a theta model retained. No extra existence class introduced. |
| §14 | 4.14(a)–(f) and its Néron comparison | Reworded; normalization, bounds and limited non-2-primary identification retained. Uniqueness (g) is additional. |
| §15 | 4.15 | Reworded; integer weights, signs, nonzero and zero-inclusive factorizations retained. |
| §16 | Relation to the manuscripts | Moved to the closing comparison; eight distinctions and source identities retained. Source-code line locators replaced by public section/declaration or printed-page locators. C01 corrects one page. |

The conventions' place facts formerly cited from LocalDifferentsThroughEmbeddings §10 are made explicit in 0.17, as the stated design-stage supplier arrangement requires. They are not imported upward from that later roadmap; the new section identifies their home beside Part I's places. No other supplier citation was silently redirected to a different mathematical owner.

## Beyond the filed text

The additions are 0.17 (integer/place bounds, loss and root-of-unity norms), 1.1(g) (the explicit normalized theta/sigma comparison), 2.7a (the all-field disc law), 3.9(e) and 4.14(g) (uniqueness), and the added numerical and boundary Checks. The two external supplier additions were already requested by the filing; their placement and expected ids are made explicit here. The stronger generic statements are kept beside the filed forms rather than replacing those forms.

For source independence, I compared the 15 seeded passages, including the specialized source proof behind 2.7a, and five further passages: 1.5, 2.8, and items 1,2,7 of the manuscript comparison. The formal statements share necessary mathematical notation with their Lean sources, but no copied narrative passage or reused source table was found. The DLMF use is one mathematical identity. The formal-library module organization was inspected instead of a nonexistent book table of contents: World, Addition/Zeta/Regular/RR/Weierstrass, Disk/Quadratic, MetricAt/FiniteMetric/Ratio/ArchMetric/MetricExists, and Metric/Weight are grouped into layers by the required outputs. The metric layer needs both the disc/limit construction and sigma transport, and the weighted estimates need the metric datum; these dependency lines force the main order. The manuscript sections on transfer, discriminants and higher-dimensional torsors are not used as the roadmap's arrangement.

Source independence: 20 passages compared with 4 sources; no copied narrative or source tables found. Largest share OAI26lib, 17 of 31 source-locator citation occurrences in the specification and comparison (excluding the bibliography and source-status convention). Contents compared with OAI26lib's module/import organization: mathematical dependency grouping, with no independent expository order imposed by a source.

Research link: The addition, theta-section and local-metric targets supply the elliptic transfer framework in OpenAI (2026), OAI26BSD §3.2, and the canonical-metric comparison in OAI26TSF Definition 2.9. The claimed programme toward L-functions and Tate–Shafarevich finiteness is recorded in the README; this review verifies these interfaces, not those end-goal proofs.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying the theta-model headlines, verified in EC/RR, Weierstrass and MetricExists. The field is arithmetic geometry; the inputs meet existing sigma, theta, Riemann–Roch and height APIs. The added field-general disc law and uniqueness are explicit elementary deductions within that theory.

## Not verifiable

- Elaboration: not available (this lane does not elaborate; no Lean command was run). No claim is made about warning output, a passing `Suggested.lean`, a one-tactic probe or `#check` results.
- The external OpenAI development was read as source, including theorem signatures and proofs, but was not compiled or kernel-audited here. Its stated formal status is preserved; it is not replaced by a conditional status.
- No source text needed for the locator sample remains unreadable. No open-roadmap ownership claim was based on a missing checkout.

Automatic checks set aside as false positives: none. The two planned supplier-section ids are treated as future additions, not as existing sections and not as unresolved supplier defects.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "11bcfa6c1e86a63ab5474fed12cd61cec13f0da1", "job": "REV-DESIGN-EllipticCurveEnvironmentsPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
