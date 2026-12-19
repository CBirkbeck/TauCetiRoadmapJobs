<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39565#issuecomment-7868837905 -->
Review (claude) of de73b5c

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. The headline targets (the counts given 𝒮, torsion from fields unramified outside m) and the central notions (derivative minors, arithmetic derivation, slow sets) are carried only by LSABC26, a GitHub Lean repository; the README cites no refereed source. Maintainers' decision 1 names the Alpöge–Anonymous–Claude repository; LSABC26 is a rewriting of it in another repository, and the 808 files of that release held locally contain none of these notions.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 24 passages compared with 1 source (the 15 sampled statements and 9 further passages: the opening of Layer 7, the definitions of 7.2, 7.3 and 8.1, the first Check of 7.2, the statement and route of 7.5, the form over ℚ of 10.2, the second Summary headline, the downstream sentence on Malle), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 35 of 35 locator blocks; contents compared with LSABC26's file tree: independent.

**Research link:** 13.4 is the upper bound of Malle's conjecture over ℚ (ArithmeticStatisticsPartV §3.9), 13.5 the l-torsion conjecture for class groups and 13.2 the discriminant multiplicity conjecture, as LSABC26's Statements.lean names them (Brumer–Silverman, Duke, Zhang, Ellenberg–Venkatesh; Malle 2002), each here under 𝒮. Rests on the README and on LSABC26, which is unrefereed.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean repository rewriting the release a maintainers' decision names; that release's files show none of these notions. The design is accepted: the false sentence of round 1 (the fibre count in the route of 12.3) is repaired, its six small corrections are applied, and the base roadmap is now an accepted design placed in the board's merge order, which settles the order finding. I recomputed every passage the repair changed, the fifteen sampled targets against the source and the headline theorems, and found nothing false. Three small corrections and one format note remain, none blocking.

## Round 1, remark by remark

- **F01 (the base is not yet a roadmap): settled.** The repair marked it not actionable in this package, because the placement is the intake's. The reason holds: the base's design was accepted on the board (commit bf90486ab, review of 380f902), and the board's merge order on its main branch lists EffectiveCountsOfNumberFieldsAndClassGroupTorsion at line 128, directly after ArithmeticStatisticsPartIV. I re-resolved all 53 citations of the base against that accepted text (table below): every section exists under the cited number and states what is used.
- **F02 (12.3, fibre count): repaired.** The route now reads "A field M with K ⊆ M ⊆ A and [M:K] ≤ l contains y_c for at most l^l classes c", followed by "Every M_c is such a field, as [M_c:K] ≤ l by 10.2, and every class c′ with M_(c′) = M_c has y_(c′) ∈ M_c. So each fibre of c ↦ M_c has at most l^l elements". The instance ℚ(√−420), l = 2 is a Check.
- **C01 (10.2 and Tau Ceti): repaired.** The route is the rescaling x = y/u followed by `TauCeti.NumberField.isUnramifiedIn_adjoin_simple_of_pow_eq_of_valuation_eq_one`; the scope calls 10.2 "a kept variant of Tau Ceti's statement for a radicand that is a unit at v".
- **C02 (second Check of 8.2): repaired.** "for a different reason on each side of m. At p ∣ m the coordinate ∗ gives |c|_p ≤ 1 … At p ∤ m … the coordinate a_0 then gives |u_(a_0)/α|_p ≤ 1 when p ∤ α and ≤ p when p ∣ α".
- **C03 (the continuation): repaired.** "lies outside this roadmap and is planned for the third part of this family, EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII"; that roadmap is a triaged target on the board (commit d7a048092).
- **C04 (Malle downstream sentence): repaired.** "bounds the count in its upper clause with an explicit constant once one further step is added … No roadmap states that step".
- **C05 (needs lines): repaired.** 7.6 and 7.10 list §7.2, 7.12 lists §7.1 and the base's §2.3; 7.9, 8.2, 8.4, 11.1, 11.2 were completed in the same way.
- **C06 (normal closures): repaired.** 10.3 takes the closure inside an algebraic closure Ω and cites `IsGalois.normalClosure_of_isSeparable`; 12.1 and 12.3 cite `isNormalClosure_normalClosure` and `IsNormalClosure.normal`.
- **N01 (letters in headings): kept by the author**, with the reason that the Conventions define the scheme. A matter of taste; not held.
- **N02 (8.1, decimals): repaired.** "abs(N(β)) < (1 + √3)·(√3 − 1) = 2".

## C01 — The unit case of 10.2 is also a statement of ArithmeticGaloisDuality §R02.3.1, which the scope does not name

A reader of the scope paragraph learns that the ramification of an l-th root of a unit at v is "already in Tau Ceti", and that ArithmeticGaloisDuality §R02.3.1 supplies only a convention. That section on main also states the result: for an S-unit u and xⁿ = u, K(x)/K is unramified outside S ∪ {v : v ∣ n} (its item on the containment of roots of S-units; Tau Ceti realises it as `TauCeti.NumberField.isUnramifiedIn_adjoin_simple_of_pow_eq_of_mem_unit`, in the same file as the declaration 10.2 cites). So the roadmap that owns the unit case is on main and already among this roadmap's suppliers.

Add a clause to the scope line on 10.2, and to the entry for ArithmeticGaloisDuality in the supplier contracts, saying that §R02.3.1 states the case of S-units and that 10.2 differs from it as it differs from the Tau Ceti declaration (an order at v divisible by l, and the form over ℚ). No statement changes.

## C02 — The Dependencies sentence of Layer 10 still says that 10.2 rests on Mathlib alone

After the change of route, the needs line of 10.2 (line 464) lists the Tau Ceti declaration on radical extensions, but the layer's Dependencies paragraph (line 492) reads "10.2 needs EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 for its form over ℚ, with Mathlib", while the sentence on 10.1 beside it says "with Mathlib and Tau Ceti". Write "with Mathlib and Tau Ceti" for 10.2 as well.

## C03 — Layer 13 says its ten statements "are those of the source's Statements.lean", and they differ from them in two ways the text does not state there

The opening of Layer 13 (line 644) identifies the ten statements with the source's. In LSABC26 they are stated for subfields of the fixed algebraic closure of ℚ (LSABC26 Definitions/NumberField/Subfield.lean, `NumberSubfield`; Statements.lean lines 722–795) and without a hypothesis, the source proving its short-tangent theorem; here they are stated for every algebraically closed field A of characteristic 0 and under 𝒮. The source lines of 8.4 and 11.1 say "stated there for A the algebraic closure of ℚ"; those of 11.2, 11.3, 12.1, 12.2 and 13.1–13.6 do not, though the same holds (LSABC26 Lib/NumberField/Discriminant/FieldCounts.lean line 36, `unramifiedOutside : Set NumberSubfield`).

Say it once, in the opening of Layer 13 (and of Layers 11 and 12): the source states these for the algebraic closure of ℚ and as theorems; here the field A is arbitrary and 𝒮 is a hypothesis. The generalisation itself is sound: every route is carried out in A.

## N01 — The Check of 7.7 reads as if the inequality were known only for n ≤ 6

"At the threshold m = 50(n+1)² and g′ = 8m, (i) holds for n ≤ 6, as an exact computation confirms" (line 183): (i) is proved for every n in the route, and the same computation succeeds at n = 7 and 8. "For instance for n ≤ 6" would say what is meant.

## Questions for the author

- LSABC26's file on relative minima (Lib/NumberField/House/SmallGenerator.lean, line 20) names Akhtari, Vaaler and Widmer, *Small integral generators of totally complex number fields* (2023), and Voronoi (1896) for relative minima. I did not read either. Would 8.1 and 9.1 cite them, so that the notion and the generating element of small height rest on published literature as well?

## Verified sound

Elaboration: not available (this lane does not elaborate). A design has no Lean file, so the one-tactic probe, the `#check` comparison and the import rules do not apply. The author flagged no locator as unverified. No maintainer's note was left for this roadmap.

**Checks of direction and of sections.** The dependency check prints `candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)` and `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`: no UPWARD and no CYCLE line. The check of section needs prints `sections: 53 finding(s) against dc0e3e44195d`, all 53 of the form `UNRESOLVED: … EffectiveCountsOfNumberFieldsAndClassGroupTorsion §x: no roadmap has that name` (§1.2 sixteen times, §3.1 ten, §§1.1 and 2.3 five each, §§2.2 and 2.9 four each, §2.1 three, §§2.7 and 2.8 two each, §§2.5 and 6.3 once); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. They are set aside below. The README has no gap token and no "must provide" line; the planned supplier statement (further rules for sizes) is 7.4, a section of its own naming the base's §2.2, as the rule for a supplier that is not on main asks.

**Sources, the seeded sample (15 targets), all read in LSABC26 at the cited file and declaration.**

- 7.4: Lib/Elimination/Ball.lean lines 225 (sum of at most 2^g′ elements: size g′ + g), 230 (product of n: n·g), 280 (at most 2^((g+2)(g+1)^#S)), 375 (determinant: n·(g + n)); Polynomial/Ball.lean lines 65, 231 (coefficients); Root/Derivative.lean line 59 (derivatives: g(g+1), with g = 1 + 2d in RootVelocity/Main.lean line 104); TotalDegree.lean line 36 ((D+1)^n monomials).
- 7.5: TangentLifting/MovingSpaces.lean line 63, `IsSlow.exists_isSlow_vecMul`: minors over all maps of rows to columns, one with nonzero position, bound (#rows)^arch·r, positions of the lift equal to y. The README's route (largest minor, adjugate, Cramer) is that proof's.
- 7.9: ScalingFactors.lean line 267, `exists_hasSlowEvaluation_of_card`: u polynomials of size g and degree ≤ d, 200(#V+1)² ≤ b, (ud+1)(u(g+1)+ud+1) ≤ b, at most (ud+2)^(u+1)·b polynomials of size 2b, loss exp(2^(4b)·arch); SlowFamilies.lean line 222 (`exists_isSlow_scaled_maximalMinor`) and line 156 (`exists_isSlow`, the statement of 7.8).
- 7.11: RootVelocity/Main.lean lines 95 (b = (2d+4)^5, at most (2d+4)^(4d+7) polynomials of size 2b), 148, 156, 172, 456 (`exists_isSlow_arithmeticDerivation`: |c|_q ≤ exp(step_w)·r, |c′|_w ≤ exp(arch·G)·|c|_q, both j, under [F:k] ≤ d).
- 7.12: Main.lean line 515 (`abs_arithmeticDerivation_le`: r ≥ 0, bound exp(arch·G)·r); (ii) is the step of RelativeMinimum.lean lines 101–105.
- 7.13: Main.lean line 418, stated before the degree hypothesis is introduced (line 445), as the README says.
- 8.2: FieldCount/RelativeMinimum.lean lines 55 and 74 (degree ≤ d, squarefree m, unramified outside m, tangent, lattice, u zero at m, α integral).
- 10.1: Discriminant/Bounds.lean lines 81 (growth (Σ_(v∈S) log N(v))/[K:ℚ] + 6[L:K]), 98 (14·[L:ℚ]), 171 (abs(disc) ≤ (N·3^(6n))^n for N ≠ 0).
- 10.3: Ideal/Kummer.lean line 50, `cardLE_Iic`, under `IsGalois K E`, as the README reports.
- 11.2: FieldCount/UnramifiedOutside.lean line 1038 (velocityLoss(2d) ≤ σ s, m > 0, T₄(σ(s+38))·m^(1/σ s)); also lines 838, 924, 1104, 1178, 1194 for 8.4, 11.1, 11.3, 11.4.
- 12.3: Discriminant/FieldCounts.lean lines 62 and 90 (B·l^l; l^l·l^ε·C·abs(D)^ε); Kummer.lean lines 102 (at most l^[L:K] indices), 130, 153.
- 13.1, 13.2, 13.5, 13.6: Statements.lean lines 791, 776, 729, and 784, 770, 737, 755, 722; hypotheses (n > 0, m > 0, D > 0, X ≥ 1, a > 0, l > 0) and constants agree. In (d′) the source chooses C after a; "C can be taken independent of a" is the README's addition and follows from its route (C = A(d, n)).

**Adversarial table** (changed passages, sampled targets, headlines).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 12.3 route, fibre step (repaired) | K = ℚ(√−420), l = 2; ℚ(√−5), l = 2; l = 3, c of order 3 | −420 = −4·105, 105 ≡ 1 mod 4, four ramified primes, #Cl[2] = 2³ = 8; the z_c span at least 8 classes of K^×/K^×², so the compositum has degree ≥ 8 and contains 8 > 4 roots; each M_c has [M_c:K] ≤ 2 and at most 2² maps ρ ↦ ±1; (2, 1+√−5)² = (2), M = ℚ(√−5, √2), unramified outside 40; y_(c²) = y_c², one field for two classes, 2 ≤ 27 | holds | none |
| 10.2 route (repaired) | z = −1, 18, 12, 3 with l = 2 over ℚ; l = 1; z = 0 | ord_3(18) = 2, u = 3, x² = 2 a 3-unit, ℚ(√2) of discriminant 8; ord_3(12) = 1 odd, excluded, ℚ(√3) ramified at 3; l ∉ v exactly when the residue characteristic does not divide l; l = 1 gives K(y) = K; z = 0 gives y = 0 | holds; the Tau Ceti declaration asks (n : 𝓞 K) ∉ v and v(a) = 1, both supplied | C01, C02 |
| 10.3 (repaired route) | ℚ(√2, √3)/ℚ; ℚ(∛2)/ℚ; 𝔽_p(s,t)(s^(1/p), t^(1/p)) | 5 ≤ 16; N of degree 6, H of order 2, cosets 3 = [L:k], subgroups above H: 2 ≤ 8; inseparable: infinitely many | holds | none |
| 8.2, second Check (repaired) | m = 6; p = 5, α = 5; p = 2, α = 4; α = 0 | p ∤ m: abs_5(u/5 − c) ≤ 1 with abs_5(c) ≤ 5 gives abs_5(u) ≤ 1; p ∣ m: abs_2(c) ≤ 1, abs_2(u) ≤ 1/4; α = 0: z_(a_0) = 0 forces u_(a_0) = 0 | holds | none |
| 8.2 statement and route | m = p²; p ∤ m ramified? | at ∗: abs_p(2c) ≤ 1, so abs_2(c) ≤ 2 > 2^(1/e); p ∤ m is unramified, step = log p | holds; squarefree needed | none |
| 7.4 (i)–(iv) | n = 0 determinant; S = ∅; l-th derivative, l = 0 and l = d − 1 | det of the empty matrix 1, size 0; integers of absolute value ≤ 2^g: 2^(g+1) + 1 ≤ 2^(g+2); Σ_(i≥l) i!/(i−l)! = (d+1)!/((l+1)(d−l)!) ≤ (d+1)! ≤ 2^((2d+1)(2d+2)) | holds | none |
| 7.5 | n = 1; κ not injective | entries themselves; γ ≠ 0 forces κ injective; entry at κ(l) has position x_l; n terms each ≤ r | holds | none |
| 7.6 (used by 7.9) | ι = ∅, N = 0; y = 0 | row (1, [η]_c); l₀ = 0, η = 1; unit columns have positions y^l/y^(l₀), of absolute value ≤ 1, so a = 1 is allowed | holds | none |
| 7.9, route and Check | d = 0, …, 8; d = 1 | (N+1)(n_ι + N + 1) ≤ b bounds log₂ of the (2^(n_ι) + N + 1)^(N+1) choices; minor at κ is [τ]_c·ψ(Δ_κ) with τ fixed on a class; (N+1)·exp(2^(3b)) ≤ exp(2^(4b)); 1800 ≤ 7776 and 87 ≤ 7776; (2d²+1)(8d³+14d²+6d+1) ≤ t⁵ exact for d ≤ 8 | holds | none |
| 7.10 (own route, used by 7.11) | d = 1; rows of T; first column | rows (a(y−j), a/γ₁, 0, …), (0, 1, …, 1), C(s_m, s_(i−1)); T_(i,π(i)) = ℓ_i(y) ∈ {a(y−j), 0, 1}; first column (−ϑ·vel Z₀, 0, …); minor triangular with diagonal C(s_i, s_(i−1)); vel E(x̂) = d!·θ | holds | none |
| 7.11 | d = 0, …, 8; x = 3 over ℚ at w = 3 | 3·t^(4d+7) ≤ g_d, 4b + 1 < g_d, 2b ≤ t⁶ exact for d ≤ 8 (3·6^11 = 1088391168 ≤ 6^12 = 2176782336); c′·ord_w = (d!)²·c·ord_q; L²·(d!)^arch ≤ exp(arch·2^(g_d+1)); pole 1/3 gives 3 > 1 at a = 1/3 | holds | none |
| 7.12, 7.13 | x = j; c = 0; u = (−2, 0, 1) at √2; deg μ > d | c′ = 0, every a allowed, δ = 0; a = 1 gives ord_w(1) = 0; ν = X² − 2 excluded by the relation X_(a_2) − 1 of size 1; no index i with deg μ ≤ i ≤ d | holds | none |
| 9.1 (headline) | ℚ; ℚ(√2); ℚ(i) over ℚ | ∏ Y^(mult) = e^(m₀)·√abs(D) > (2/π)^(r₂)·√abs(D); Y(w₀) = e²√8 ≈ 20.9, norms ±1, ±2 only, minimum 3 + 2√2 (5.83, 0.17), h = 0.881 ≤ 1.520; e√2 ≈ 3.84, α = 1 does not generate | holds | none |
| 10.1 | ℚ(ζ₈)/ℚ(i); ℚ(√2); m = 1, ℚ(√p) | 4 ≤ 2·√2·2; N(𝔇) = 16, exponent 4 ≤ 1 + 4; exponent 3 = 1 + 2; (log p)/2 > 12 for p > e^24; tame sum ≤ (n−1)·log N(v) | holds | C03 (source line) |
| 11.2 | U(2, 2); m = 1 | ℚ(i), ℚ(√2), ℚ(√−2) inside ℚ(ζ₈), five subfields; (2m)^(1/σ) ≤ 2·m^(1/σ); 2^(2d+1) ≤ 2^(σ(s+37)) | holds | none |
| 11.3 (headline) | d ≤ 60; m ≤ 2310 | 2·(4d+4)^(8d+8) ≤ 2^((d+1)(d+79)), least margin 62 bits at d = 0; (d+1)(d+79) + 39² = (d+40)²; #U(2, m) = 1, 4, 2, 8, 16, 32, 64 | holds | none |
| 12.1 (used by 13.4) | disc 49, −23, −108 | orbits ≥ Σ f, so ind ≤ Σ (e−1)·f; floor roots 7 (a = 2), index 1 forced at 23, 108 (a = 1) | holds | none |
| 13.1, 13.2 | d = 0, 1; degree ≤ 2 | empty set; ℚ alone; 2^r ≤ 2^(2^n)·m^(1/n) (fewer than 2^n primes below 2^n, the others contribute at most m^(1/n)); first pair of equal abs(disc) at 8 | holds | C03 |
| 13.3, 13.4 (headline) | X = 10, 10², 10³, 10⁴; a = 1; a ≥ 2 in degree 2 | 6, 61, 607, 6086 fundamental discriminants ≠ 1 (recomputed); at most X^(1/a) moduli r with C·r^ε ≤ C·X^ε | holds | none |
| 13.5 (headline), 13.6 | l = 1; discriminants −15, −84, −420, −5460; l = 2, 3 | 2^(t−1) = 2, 4, 8, 16, each the first with t primes (−1155 has four, 5460 = 4·1365, 1365 ≡ 1 mod 4); 45² = 2025, 47² = 2209; l^(1/n) ≤ l; C = l^l·l^ε·A(d·l, n) | holds | C03 |
| Summary, four headlines | a = 0; X < 1; K = ℚ(i) over ℚ | each bullet carries the hypotheses of its section (n, m ≥ 1; a ≥ 1, X ≥ 1; φ(k) not real unless w₀ real) | holds | none |

**Supplier citations** (base = EffectiveCountsOfNumberFieldsAndClassGroupTorsion, read in its accepted design; the others on main).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | base §2.2 | yes, accepted design | yes: size of an integer polynomial | — |
| 7.2 | base §2.1 | yes | yes: ord, step, the value group exp(step·ℤ), integers of absolute value ≤ 1 | — |
| 7.4 | base §2.2 | yes | yes: sum of two (max + 1), product, renaming | — |
| 7.11 | base §2.1 | yes | yes: restriction, ord_w = e(w ∣ q)·ord_q | — |
| 7.11 | base §2.2 | yes | yes | — |
| 7.11 | base §2.3 | yes | yes: (ii) for g ≥ 1 | — |
| 7.12 | base §2.3 | yes | yes: 𝒯_g(y) | added in the repair |
| 7.13 | base §2.2 | yes | yes | — |
| 7.13 | base §2.3 | yes | yes: the definition, with the relation X − 1 of size 1 | — |
| 8.2 | base §1.2 | yes | yes: unramified outside m | — |
| 8.2 | base §2.1 | yes | yes: integrality as abs ≤ 1 at every prime | — |
| 8.2 | base §2.3 | yes | yes | added in the repair |
| 8.2 | base §2.5 | yes | yes: (i) with ρ = 1; Λ_x | — |
| 8.3 | base §2.3 | yes | yes: (i), (ii), (v) | — |
| 8.3 | base §2.7 | yes | yes: slow vectors, R(g, C, η, H) | — |
| 8.4 | base §2.7 | yes | yes | — |
| 8.4 | base §2.9 | yes | yes: (i), (iii) | — |
| 8.4 | base §3.1 | yes | yes: 𝒮 as a proposition | — |
| 8.4 | base §6.3 | yes | yes: #ι ≤ σ(s), g ≤ σ(s), C ⊆ ℚ, η ≥ 0, H ≥ 0 | — |
| 10.1 | base §1.2 | yes | yes | — |
| 10.2 | base §1.2 | yes | yes | — |
| 10.3 | ArithmeticStatisticsPartI §0.7 | yes, on main | yes: embedded fields in a field of characteristic 0 | — |
| 11.1 | base §1.2 | yes | yes: U(d, 1) = {ℚ} | — |
| 11.1 | base §2.9 | yes | yes: (ii) | — |
| 11.1 | base §3.1 | yes | yes | — |
| 11.2 | base §1.2 | yes | yes | — |
| 11.2 | base §2.9 | yes | yes: (iii) | — |
| 11.2 | base §3.1 | yes | yes | — |
| 11.3 | base §1.2 | yes | yes: A(d, n) | — |
| 11.3 | base §2.8 | yes | yes: (i), (iii) for X ≥ 2 | — |
| 11.3 | base §2.9 | yes | yes: (iv) | — |
| 11.3 | base §3.1 | yes | yes | — |
| 11.4 | base §1.2 | yes | yes: (iii), B = A(d·l + 1, n), A(d, 0) = 65536 | — |
| 11.4 | base §2.8 | yes | yes: (v) | — |
| 12.1 | base §1.1 | yes | yes: ind(K, γ), Ind(a) | — |
| 12.1 | base §1.2 | yes | yes: (i) | — |
| 12.2 | base §1.1 | yes | yes: (iii) | — |
| 12.2 | base §1.2 | yes | yes: (i), (ii) | — |
| 12.2 | ArithmeticStatisticsPartI §0.7 | yes, on main | yes | — |
| 12.3 | ArithmeticStatisticsPartIV §3.1 | yes, on main | yes: h_m(K) on Mathlib's `ClassGroup` | — |
| 12.3 | base §1.2 | yes | yes: (i), (ii) | — |
| 13.1 | base §1.2 | yes | yes | — |
| 13.1 | base §3.1 | yes | yes | — |
| 13.2 | base §1.2 | yes | yes | — |
| 13.2 | base §3.1 | yes | yes | — |
| 13.3 | base §1.1 | yes | yes: Ind(1) | — |
| 13.3 | base §1.2 | yes | yes | — |
| 13.3 | base §3.1 | yes | yes | — |
| 13.4 | base §1.1 | yes | yes: no Ind(a) for a ≥ [K:ℚ] ≥ 2 | — |
| 13.4 | base §1.2 | yes | yes | — |
| 13.4 | base §3.1 | yes | yes | — |
| 13.5 | ArithmeticStatisticsPartIV §3.1 | yes, on main | yes | — |
| 13.5 | base §1.2 | yes | yes | — |
| 13.5 | base §3.1 | yes | yes | — |
| 13.6 | ArithmeticStatisticsPartIV §3.1 | yes, on main | yes | — |
| 13.6 | base §1.1 | yes | yes | — |
| 13.6 | base §1.2 | yes | yes | — |
| 13.6 | base §3.1 | yes | yes | — |

Citations outside the needs lines, resolved on main: ArithmeticGaloisDuality §R02.3.1 (the convention; C01), ArithmeticStatisticsPartV §3.3 (quadratic fields and fundamental discriminants D ≠ 1) and §3.9 (MalleWeak(k, G)), ImaginaryQuadraticClassNumber §§1.3 and 2.3, ExplicitNumberFields §0.7, the completed NumberFieldArithmetic.

**Library declarations at the pins.** All 83 code spans of the README resolve to declarations of the pinned Mathlib and Tau Ceti (82 names and the type `DualNumber F`). Opened this round, for the routes the repair changed: Tau Ceti `TauCeti.NumberField.isUnramifiedIn_adjoin_simple_of_pow_eq_of_valuation_eq_one` (TauCeti/NumberTheory/NumberField/Kummer/Ramification.lean line 116: x in any field E over K, xⁿ = a, (n : 𝓞 K) ∉ v, v(a) = 1); Mathlib `IsGalois.normalClosure_of_isSeparable` (Mathlib/FieldTheory/Galois/Basic.lean line 608: `[Algebra.IsSeparable k K] [Normal k F]`), against `IsGalois.normalClosure` (line 616, which needs `[IsGalois k F]`); `isNormalClosure_normalClosure` (Mathlib/FieldTheory/Normal/Closure.lean line 104, under the splitting of every minimal polynomial) and `IsNormalClosure.normal` (line 60); `IsAlgClosure.normal` and `IsAlgClosure.ofAlgebraic` (Mathlib/FieldTheory/IsAlgClosed/Basic.lean lines 290 and 439).

**Duplication audit.** By object, on main and at the open heads: no roadmap states derivative minors, an arithmetic derivation, slow sets or slow evaluations, relative minima of a number field, a count of fields unramified outside m with an exponent 1/n, the discriminant-multiplicity count, or a bound for #Cl(K)[l] through fields unramified outside l·disc K. The nearest statements are different theorems: ArithmeticStatisticsPartV §3.28 (a small generator from the trace-zero lattice, under a no-intermediate-field hypothesis; 9.1 has no such hypothesis and produces a relative minimum), ExplicitConsequencesOfAbcPartII (a primitive element with small coefficients), EffectiveBoundsPartII (Couveignes's unconditional count by discriminant), ExplicitNumberFields §0.7 (Serre's bound, named in the scope). ArithmeticGaloisDuality §R02.3.1 states the S-unit case of 10.2 (C01). No open pull request changes this roadmap or drops an id it cites, and the base's scope hands exactly these subjects to this continuation ("Derivative minors, relative minima, discriminant bounds, the passage from number fields to rigid points, the count of fields unramified outside m and the final statements … are planned for its Part II").

Overlap check: read ArithmeticTensorPrices, SubspaceTheorem, ExplicitConsequencesOfAbcPartII, TruncatedCountingAndTheAbcConjecture, NumberFieldArithmetic, EffectiveBoundsPartII; nothing shared.

**Organisation.** The layers are the roadmap's own: Layer 7 gathers some fifteen files of four folders of the source, Layers 10 and 12 divide two files between them, and the order of 11.1–11.3 is forced (11.2 needs 11.1, 11.3 needs 11.2).

Downstream use: fields unramified outside m (11.3; the Summary and the plan's consumers), 6 clauses: 𝒮 → base §3.1; d, n ≥ 1, m ≥ 1 → stated; embedded fields in A → ArithmeticStatisticsPartI §0.7; unramified outside m and U(d, m) → base §1.2; A(d, n) → base §1.2 with Tau Ceti `Nat.tower`; "at most" → the base's convention on counts.

Downstream use: class-group torsion (13.5), 5 clauses: 𝒮 → base §3.1; number field of degree ≤ d → Mathlib `NumberField`; #Cl(K)[l] → ArithmeticStatisticsPartIV §3.1; abs(disc K)^(1/n) → Mathlib `NumberField.discr`; B(d, l, n) → base §1.2.

Downstream use: Malle's upper bound (13.4), 5 clauses: 𝒮 → base §3.1; abs(disc K) ≤ X with X ≥ 1 → stated; Ind(a) → base §1.1; A(d, n)·X^(1/a+1/n) → base §1.2; the form for a given Galois group → a consumer's statement, which the README now says no roadmap states and names as planned.

Source independence: 24 passages compared with 1 source (the 15 sampled statements and 9 further passages: the opening of Layer 7, the definitions of 7.2, 7.3 and 8.1, the first Check of 7.2, the statement and route of 7.5, the form over ℚ of 10.2, the second Summary headline, the downstream sentence on Malle), none shared beyond formulas and statements of a dozen words; largest share LSABC26, 35 of 35 locator blocks; contents compared with LSABC26's file tree: independent.

Research link: 13.4 is the upper bound of Malle's conjecture over ℚ (ArithmeticStatisticsPartV §3.9), 13.5 the l-torsion conjecture for class groups and 13.2 the discriminant multiplicity conjecture, as LSABC26's Statements.lean names them (Brumer–Silverman, Duke, Zhang, Ellenberg–Venkatesh; Malle 2002), each here under 𝒮. Rests on the README and on LSABC26, which is unrefereed.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. The headline targets (the counts given 𝒮, torsion from fields unramified outside m) and the central notions (derivative minors, arithmetic derivation, slow sets) are carried only by LSABC26, a GitHub Lean repository; the README cites no refereed source. Maintainers' decision 1 names the Alpöge–Anonymous–Claude repository; LSABC26 is a rewriting of it in another repository, and the 808 files of that release held locally contain none of these notions.

## Not verifiable

- Elaboration: not available in this lane.
- The base's sections were read in its accepted design on the board (commit bf90486ab); it is not yet a folder of the roadmap repository, so the citations must be resolved once more when it is.
- LSABC26 TangentLifting/OneVariable.lean and Lib/Valuation/Polynomial/TaylorRelation.lean (7.10) were not opened: 7.10 says its form and route are the roadmap's own, and the route was recomputed step by step (table). The files of 7.7, 7.14 and 9.1 are outside the sample; I rely on round 1's rows for their locators and recomputed their routes.
- Akhtari–Vaaler–Widmer (2023) and Voronoi (1896), named in LSABC26's file on relative minima: not read.
- Whether the release that LSABC26 rewrites carries these notions under other names: its 808 cached files were searched by name only (derivative minors, relative minima, fields unramified outside m, Malle's bound, torsion of class groups: no occurrence).

Automatic checks set aside as false positives: the 53 `UNRESOLVED: … EffectiveCountsOfNumberFieldsAndClassGroupTorsion §x: no roadmap has that name` lines of the check of section needs. That check reads the roadmap repository's main branch and its open pull requests; the base is an accepted design on the board, and each cited section was found in it under its number.

## Source issues

- none

## For the human reviewers

- Scope: the sole source, LSABC26 (lsernau/abc-lean), is an unrefereed Lean repository rewriting the release that decision 1 names; that release's 808 cached files show none of the roadmap's notions. Does the decision cover it?
- Scope: every count of 8.4, 11.1–11.3 and 13.1–13.6 assumes the proposition 𝒮 of the base's §3.1; no roadmap plans its proof.
- Scope: LSABC26 Lib/NumberField/House/SmallGenerator.lean (line 20) names Akhtari–Vaaler–Widmer 2023 and Voronoi 1896 for relative minima; the README cites neither, and neither was read here.
- Licence: the manifest records LSABC26 as an author's page; its README credits the proofs to Alpöge et al. and the rewriting to Luke Sernau, with Claude. The repository's licence was not read.
- Personal mathematics: the repository's owner and credited authors match no author named to me for this work.
- Order: the base is an accepted board design, in the board's merge order but not yet in the roadmap repository; the 53 unresolved section citations clear only when it is.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "de73b5c2b6672649637e2427527e297ff089505a", "job": "REV-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
