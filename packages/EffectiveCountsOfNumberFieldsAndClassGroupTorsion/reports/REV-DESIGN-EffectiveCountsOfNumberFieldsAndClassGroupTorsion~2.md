<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39539#issuecomment-7868336440 -->
Review (claude) of 380f902

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points) are carried only by LSABC26, a GitHub Lean repository whose README says no person has read the proof in full; no refereed source in the README. Maintainers' decision 1 names the Alpöge–Anonymous–Claude repository; its README lists a statement on class groups and fields, but its 808 files held locally mention no tangent vectors, so I could not confirm that it carries these notions.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 25 passages compared with 1 source (the 19 locator blocks and 6 further passages of prose: the Summary, the opening of Layer 3, the definitions of 2.5 and 2.7, the first Check of 2.6, the gloss of 6.3), with a comparison of the whole README against 63 files of the source; none shared (longest common run 11 words, a formula); largest share LSABC26, 19 of 19 locator blocks; contents compared with LSABC26's file tree: independent. Layer 2 gathers definitions from ten files; 5.1–6.3 follow five theorems of one file in an order the needs force (5.2 needs 5.1, 6.1 needs 5.2, 6.2 needs 6.1, 6.3 needs 6.2).

**Research link:** The README places Layer 1 in Malle's conjecture (the index of ArithmeticStatisticsPartV §3.9) and in counts of number fields and torsion of class groups; LSABC26's README lists these as applications of its short tangent theorem (its step 9). Both rest on the README and on LSABC26, which is unrefereed.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean repository that rewrites the release a maintainers' decision names, and the release's cached files show none of these notions. The design is accepted: the one finding of the first round (the copied sentence of 2.2) is repaired, as are its four small corrections, and every statement, route and Check I recomputed holds, including all fifteen sampled targets read against the source. There are two small corrections and one format note, none blocking.

## Repairs of the first round

- **F01 (the opening sentence of 2.2 reproduced the source's sentence): repaired.** The sentence now reads "…*has size g* when two bounds hold together: its total degree is at most g, and Σ abs(c) ≤ 2^g, the sum running over its coefficients c. Size is a bound and not an exact value, so a polynomial of size g has size g′ for every g′ ≥ g." Beside the source's sentence (LSABC26 Definitions/Size/Polynomial.lean, lines 11–12 of the worker's text) the longest common run is now 8 words ("its total degree is at most g and"), which the mathematics forces. I looked for the pattern in the rest: a comparison of the whole README with the 63 files of the source that are held locally finds no common run longer than 11 words, and the longest are formulas and names of notions (the bound of 4.1; "tangent to the relations of size g of y over"; "has size g over S if it is the value").
- **C01 (ownership given to parts that exist nowhere): repaired.** The scope paragraph now says "It does not plan the proof of 𝒮, … and no other roadmap plans it: the theorems of Layers 5 and 6, and every count of number fields or of class-group torsion deduced from them, hold under 𝒮 as a hypothesis", that the rest is "planned for its Part II", and that "Layer 1 is used only by that continuation". The continuation is a package on the board's main branch, so naming it is correct; a search of main and the open roadmaps for the short tangent statement, Witt vanishing and log tangent vectors finds no other owner.
- **C02 (Hermite's theorem cited for an arbitrary A): repaired.** Route (ii) of 1.2 now passes through "the relative algebraic closure A₀ of ℚ in A (Mathlib `algebraicClosure`), which is an algebraic closure of ℚ … and so a separable closure, as ℚ is perfect", and the contract quotes the supplier's "subfields L ⊆ K^s". See C01 below for a shorter route.
- **C03 (needs of 5.1 and 5.2 omitted §2.4): repaired.** Both lines list §2.4; 6.2 now lists §§2.7 and 2.9 as well.
- **C04 (conjugation by an arbitrary element of S_n): repaired.** 1.1 now rests on "ind(g) = #support(g) − #cycles(g) (nontrivial cycles) for every g ∈ S_n, a function of the cycle type, which conjugation in S_n preserves (Mathlib `Equiv.Perm.cycleType_conj`)"; the supplier states that formula for g ∈ S_n.
- **N01 (letters in the headings): kept by the author, with reasons.** The Conventions define the letters and the continuation cites by them. No remark.
- **N02 (the letter k in 6.1): repaired.** 6.1 now has "k = σ(s+4) as in 5.2, which compares the k + 1 points" and Q = 49·(κ+1)^(k+1); I recomputed the numerics (table below).

## C01 — The finiteness of U(d, m) is a case of a theorem the pinned Tau Ceti already proves for the intermediate fields of an arbitrary extension

Route (ii) of 1.2 (line 86) reaches the finiteness of U(d, m) by placing every embedded field in the relative algebraic closure A₀ of ℚ in A, showing that A₀ is a separable closure, and applying Hermite's theorem of ArithmeticGaloisDuality §R02.3.1 there. That section names the declaration which realises it, `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le` (TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.lean), and at the pin it is stated for a number field K, any field Ω with an algebra structure over K, a finite set S of finite places and a bound n: the intermediate fields L of Ω/K, finite over K, of degree at most n, with `Algebra.IsUnramifiedIn (𝓞 L) v.asIdeal` for every v ∉ S, are finitely many. With K = ℚ, Ω = A and S the primes dividing m this is the finiteness of U(d, m) for m ≥ 1, with no passage through A₀.

The route as written is correct, so nothing is false. An implementer would save the detour, and the list "From Tau Ceti" would be complete, if the route cited the declaration (keeping the roadmap section as its statement) and the contract named it. The instance m = 0 still fails as the Check says: S is then infinite.

## C02 — The sentence after the statement of 6.3 calls the constant dependent "only on the level s", and the bound also carries the factor e^(Σ_l η_l)

In 6.3 (line 533) the gloss reads "the number of rigid points of height at most H grows at most like e^(ε·H), with a constant that depends only on the level s". The bound is T₄(σ(s+26))·e^(H/σ(s))·e^(Σ_l η_l): the factor in front of e^(H/σ(s)) depends on the scale σ and on η as well as on s. What the sentence means, and what the source's own gloss says, is that it does not depend on H. A reader who takes the sentence literally would expect a count uniform in η, which the Check on η ≥ 0 in the same section rules out (the count of y = 0 does not shrink as η grows negative). Saying "with a factor T₄(σ(s+26))·e^(Σ_l η_l) that does not depend on H" makes the sentence exact.

## N01 — Towers in the statements of 5.2, 6.2 and 6.3 without Tau Ceti's tower on their needs lines

The statements of 5.2, 6.2 and 6.3 use T₂, T₃ and T₄, and the route of 6.3 uses monotonicity of the tower, while their `*Needs:*` lines name no Tau Ceti declaration (5.1 and 6.1 name `Nat.monotone_tower`). Adding `Nat.tower` (and `Nat.monotone_tower` to 6.3) would make the three lines match their neighbours.

## Verified sound

Elaboration: not available (this lane does not elaborate); a design has no Lean file, so the one-tactic probe and the `#check` comparison do not apply. Headline theorems, from the Summary: the statement 𝒮 (3.1), small hypersurfaces cover no large grid (4.1), rigid points are few (6.3). Each stands in its layer with the hypotheses of the Summary (k ≥ 1 and H ≥ 1 for 4.1; #ι ≤ σ(s), g ≤ σ(s), η ≥ 0, H ≥ 0 and 𝒮 for 6.3).

Dependency check: `candidate: EffectiveCountsOfNumberFieldsAndClassGroupTorsion is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)`; `depcheck: 50 roadmaps, 175 edges, 0 problem(s)`. No UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against dc0e3e44195d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. The four suppliers are on main. The statement the design planned for a supplier, the step normalisation of places, is 2.1, a section of this roadmap with the sentence naming the completed roadmap GlobalNumberFields and its layer on places, completions and the product formula (that layer exists, as its Layer 0); the README has no gap token and no "must provide" line.

**Sources: the seeded sample (15 targets), with 1.1 and the repaired 6.1.** Each read in LSABC26 at the cited file and declaration; names, hypotheses and conclusions agree.

- 1.2: `unramifiedOutside d m` is the fields of degree ≤ d with `IsUnramifiedOutside ℚ K (primesDividing ℚ m)` (FieldCounts.lean line 36; the predicate at Bounds.lean line 67); constants in Statements.lean lines 733–795: tower 4 of (n+1)^2^(d+40)^2 and of (n+1)^2^(d·l+41)^2.
- 2.1: `Place.abs` is `adicAbv` with base exp of the step, `valueGroupStep` = log p / e (Place/Basic.lean lines 59–78), `abs_algebraMap` (line 352), `isIntegral_iff_abs_finite_le_one` (line 342), `Place.ord` (TorusLocalHeight.lean line 33).
- 2.2: `PolySizeLE` (total degree ≤ g and the sum of natAbs of the coefficients ≤ 2^g), `smallPolyValues`, `smallPolysOver` (constants of S and the variables), `HasSmallRelation`, `mem_smallPolyValues_range` (Ball.lean lines 45–64 and 132).
- 2.3: `relationTangentSpace_anti` (line 80), `relationTangentSpace_eq_top` (line 94), `apply_eq_zero_of_eq_zero` with 1 ≤ g (line 101), `comp_mem_relationTangentSpace_of_comp_eq_zero` (line 208), `pointsAndDifferences`, `eq_pointsAndDifferences` (lines 275–278; the source at one size of a scale, the README's g ≥ 2 is its own and its route proves it).
- 2.4: `HasBoundedHeightRelation` and `.mono` (Hypersurface.lean lines 32–40).
- 2.5: `logTangentNorm` (forms: coordinates and minors; side: the step where the order has absolute value 1), `logTangentNorm_le_iff`, `logTangentNorm_comp_le` (Defs.lean lines 114–200); `AdelicNorm.lattice` (Duality.lean line 71).
- 2.6: `AdelicNorm.IsShort` (norm ≤ 1 at primes, ≤ exp t at infinite places; Norm.lean line 145), `HasShortFamily` and `.mono` (Defs.lean lines 276–284: independent quotients, members in T, lengths summing to at most L).
- 2.7: `IsSlowLogTangent`, `IsShort.isSlowLogTangent` (0 < g), `IsSlowLogTangent.comp`, `rigidPoints`, `rigidPoints_mono` (RigidPoints.lean lines 70–127). The monotonicity in g that 2.7(i) adds is the README's own and holds (𝒯_(g′) ⊆ 𝒯_g).
- 2.9: `GrowthScale` with the four axioms of 2.9 (Scale.lean lines 46–56), `two_le`, `mul_self_le`, `strictMono`, `two_pow_le_dim`; `slowest` has dim 2^(s+1), `polySameDim` has size (X + dim 0)^(dim s ^ s) = (X+2)^(2^(s(s+1))); `mul_tower_le` and `two_pow_mul_tower_le` (Ackermann.lean lines 870 and 984).
- 3.1: `hasBoundedHeightRelation_or_hasShortFamily` (Main.lean lines 295–300) with hypotheses 1–6 as in the README, the standing line 234–235 (Λ ≥ 0, C inside the integers of log house ≤ Λ, the class `HasSmallInterpolants`, which has an instance for every number field at Range.lean line 79); `degreeDiscrError` = (1 + log d)^κ + log of the root discriminant (Discriminant/Basic.lean line 103).
- 4.1: `cardLE_of_forall_hasBoundedHeightRelation` (k ≠ 0, 1 ≤ H, exp(49(κ+1)^k H); Hypersurface.lean line 80). 4.2: `Real.exists_classes_mul_abs_sub_le` (P, L ≥ 1, values in SignType × ℤ, 18·L·P; CardBound.lean line 162).
- 5.1, 5.2, 6.1, 6.2, 6.3: RigidPoints.lean lines 137, 198, 247, 286, 319: thresholds tower 2 of σ(s+8), tower 2 of σ(s+16) with σ(s+4)+1 points, tower 3 of σ(s+22), and the bound tower 4 of σ(s+26)·exp(H/σ s)·exp(Σ e).
- 1.1: `NumberSubfield.index` (sum over the cycle type of length − 1; Subfield.lean line 32), `sum_cycleType_sub_one_eq_zero` (PermutationIndex.lean line 50).

**Adversarial table** (the sampled targets, the headlines, and every passage a repair changed).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1, repaired passage and route (i) | S₃ on ℚ(∛2); cyclic cubic; n = 1; identity | transposition 2 − 1 = 1, 3-cycle 3 − 1 = 2, both constant on conjugacy classes; n = 1: 0 − 0 = 0; π ≠ 1: support ≤ n, cycles ≥ 1, so 1 ≤ ind ≤ n − 1 | holds | none |
| 1.2(i)–(iii), repaired route (ii) | m = 0, 1, 2; d = 0, 1, 2; A = ℂ | disc −4, 8, −8: only the prime 2, #U(2,2) = 4; U(d,1) = {ℚ}; m = 0: every prime divides 0, U(2,0) infinite; T₄(1) = 2^16 = 65536; (d·l+1)+40 = d·l+41; 40² = 1600, 41² = 1681 | holds | C01 |
| 2.1 | ℚ(i) at (1+i); 12 over ℚ; x = 0 | step (log 2)/2; abs(1+i) = 2^(−1/2); abs(2) = exp(−2·(log 2)/2) = 1/2; N(𝔭)^(−2) = 1/4; step_q = e(w∣q)·step_w from e(w∣p) = e(w∣q)·e(q∣p); (1/4)(1/3)(12) = 1 | holds | none |
| 2.2, new wording and signed sums | 2X²+2X+2; X−12; X²−2; 3a²−b; S = ∅; g = 0 | Σ abs(c) = 6 (≤ 8, > 4); 13 (≤ 16, > 8); 3 ≤ 4; a·a+a·a+a·a−b has N = 4 ≤ 2²; over ∅ the integers of absolute value ≤ 2^g; X_l − c: N = 2 ≤ 2¹; sum rule 2^g + 2^g′ ≤ 2^(max+1) | holds | none |
| 2.3(i)–(v), Checks | 12; (12, 144); g = 1…4 | lowest coefficient of a nonzero integer polynomial with root 12 is −12·q(0), ≥ 12 > 8; relations of size ≤ 3 at (12, 144) lie in (X₂ − X₁²); derivative along u is u₂ − 24u₁; g = 1: no nonzero multiple of degree ≤ 1; g = 4: X₁ − 12 (13 ≤ 16) forces u₁ = 0 | 𝒯₁ = ℚ², 𝒯₂ = 𝒯₃ = line (1, 24), 𝒯₄ = 0 | none |
| 2.4 | empty tuple; 12 with X/4 − 3; H < 0 | a nonzero constant has no zero; 12/4 − 3 = 0, heights log 4, log 3; heights ≥ 0 | holds | none |
| 2.5(i)–(v), Checks | (3, 9) at 3; (2, 4) at 2; 12; 0; ι = ∅ | (1/3, 2/3): coordinates (1/3)·3 = 1, minor 2/3 − 2/3 = 0, norm 1; (1/3, 0): minor 2/3 of absolute value 3; at 2: abs(o₂) = 1/2, so ξ₂ integral, minor 2ξ₁ − ξ₂ then integral; Λ_12 = (1/3)ℤ, Λ_0 = ℤ; empty: norm 0, c = 0 | holds | none |
| 2.6 | x = 12, u = 4; x_l·e_l; τ = ∅ | 1/3: at 3 exp(−log 3)·3 = 1, at 2 abs = 1, at ∞ 1/3 = e^(−log 3); e_l: coordinates ≤ 1, minors abs(o_m) ≤ 1; empty sum 0 ≤ ℓ iff ℓ ≥ 0 | holds | none |
| 2.7(i)–(iii), Checks, Layer 2 example | 12; 0; ι = ∅; (12, 144) | v ∈ 4ℤ, abs(v) ≤ 12e^(−η): rigid iff e^η > 3; v/y = (q/12, q/6): at 2 both integral gives q ∈ 4ℤ₂, at 3 3ξ₁ = q/4 and minor 2q/12 − q/6 = 0; box abs(q) ≤ 12e^(−η₁), 6e^(−η₂) | holds | none |
| 2.8, 2.9 | X = 0, 1, 2; s = 0, 1, 2; σ = 2 | σ₀ = 2, 16, 2^64; (s+1)(s+2) − s(s+1) = 2s+2; s²+s+1 ≤ (s+1)²; 2·T₂(0) = 4 = T₂(1); T_j(y)+t ≤ T_j(y+t) from (2^t − 1)a ≥ t; (8σ)^20(σ+1) ≤ σ^60·σ^20·σ² = σ^82; s ↦ 2^(s+1): 4² = 16 > 8 | holds | none |
| 3.1 and (a)–(d) | ℚ; ℚ(i); τ = ∅; B = 0 | bracket ≥ 0 + 1 + 0, Q^κ ≥ 1, so B·ℓ ≥ 1: B ≥ 1 and ℓ > 0; ℚ: 0 + 1 + 0 = 1; ℚ(i): log 4 / 2 = log 2 | holds; agrees with the source's theorem | none |
| 4.1, statement, route, Checks | κ = 0; k = 0; k = κ = 1 | ≤ (2e^H+1)e^H ≤ 3e^(2H) rationals; #S ≤ (3e^(2H))^T; κ < T ≤ e^(TH); log 3 < 2H; exp(4TH)·e^(TH) = exp(5TH) ≤ exp(49TH); κ = 0: #S·κ = 0; 3e^(4H) ≤ e^(98H) | holds | none |
| 4.2, route, Checks, example | R = Y = 1; R = 4; r = 2, s = −2; r = 0 | integers in [−2RY−1, 2RY]: ≤ 4RY+2; 2(4RY+2)+1 = 8RY+5 ≤ 13RY; e^(1/2) − 1 = 0.649 ≤ 1; 11 values at R = Y = 1; ⌊8 log 1.1⌋ = ⌊0.76⌋ = 0, ⌊8 log 1.2⌋ = ⌊1.46⌋ = 1 | holds | none |
| 5.1, statement and pigeonhole route | α = ∅ (n ≥ 3); x_l = 0; x_(c(a)) = 12 | 𝒮 with B = g = r = σ(s): 4 from (8σ)^20(σ+1) ≤ σ(s+8); #M ≥ e^((n−1)L)(2n)^(−n); values ≤ (q_a·e^L + 1) ≤ 2e^((2b+1)L) each; gap (n−1−#α(2b+1))·L ≥ 2L against n·log(2n) + #α·log 2 ≤ n·log(4n) < 2L; abs(v_l) ≤ Σ (θ_t/2)e^(ℓ_t) = e^L/2; q = 6 ≤ 144 | holds | none |
| 5.2, route, Checks | σ = 2; η = 0, L = log 2; equal points | M₀ ≤ σ(s+4)², M₀ + M₀² ≤ σ(s+4)^5 ≤ σ(s+8); heights ≤ (2σ+1)L; 2σ²+σ+2 = 12 ≤ 2^16 < k+1; abs(v_(j,l)) ≤ e^L·abs(y_j − y_0) ≤ e^(−η_l)·abs(y_j); 2·abs(2−1) ≤ 2, 2·abs(1−2) > 1 | holds | none |
| 6.1, repaired numerics | one point; ι = ∅ | log₂ 49 < 6; 6 + κ² ≤ κ³ for κ ≥ 16; κ⁴ = 2^(4·2^a) = T₂(a+2), a = σ(s+16); a + 2 ≤ σ(s+22); 49(κ+1)^(k+1)·L/Q = L; L/Q ≥ Q^(κ−1) ≥ 1 | holds | none |
| 6.2 | ι = ∅; y_l = 0 | 18σL ≤ L²/2 for L ≥ 36σ; L²/2 ≤ e^L; ∏ e^(η_l+2L)·e^(#ι·L) = e^(3#ι·L + Ση); log 0 = 0 lies in the range | holds | none |
| 6.3, route, Checks, example | y = 0 with η → −∞; ι = ∅; y = 12 | 3σ² ≤ σ⁴ ≤ σ(s+2) ≤ σ(s+3); 3σ·H/(3σ²) = H/σ; e^(3σL₀) ≤ 2^(6σL₀); 6σ ≤ 2^(σ(s+25)); the count of y = 0 stays 1 while the bound falls below 1 | holds; η ≥ 0 needed | C02 |
| Scope: no roadmap plans 𝒮 | search of main and the open roadmaps for "log tangent", "short tangent", "Witt vanishing", "relation of size", "unramified outside m" | no match on main or in any open roadmap pull request | true | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 1.2 | ArithmeticStatisticsPartI §0.7 | yes, on main | yes: the embedded number fields as the finite-dimensional intermediate fields ℚ ⊆ K ⊆ A of a field A of characteristic 0; multiplicity n/#Aut(K) | none |
| Conventions | ArithmeticStatisticsPartIV §3.1 | yes, on main | yes: h_m(K), 1 ≤ h_m(K), invariance under isomorphism | used for the continuation only |
| 1.1 | ArithmeticStatisticsPartV §3.9 | yes, on main | yes: ind as n minus orbits, and "ind(g) = # support(g) − # cycles(g) for g ∈ S_n" | repaired citation |
| 1.2 | ArithmeticGaloisDuality §R02.3.1 | yes, on main | yes: unramified outside S through `Algebra.IsUnramifiedIn` at every finite place outside S; Hermite for subfields L ⊆ K^s with [L:K] ≤ n | C01 |

**Library declarations opened at the pins** (name and file). Mathlib: `AlgHom.card` (FieldTheory/PrimitiveElement), `algebraicClosure`, `algebraicClosure.isAlgClosure` (FieldTheory/AlgebraicClosure), `IsAlgClosure.normal` (FieldTheory/IsAlgClosed/Basic), `IsSepClosure.of_isAlgClosure_of_perfectField` (FieldTheory/IsSepClosed), `AlgHom.liftNormal` (FieldTheory/Normal/Basic), `Equiv.Perm.cycleType`, `Equiv.Perm.cycleType_conj` (GroupTheory/Perm/Cycle/Type), `NumberField.not_dvd_discr_iff_isUnramifiedIn` (for a prime p of ℤ and the ideal it spans; NumberTheory/NumberField/Discriminant/Different), `NumberField.exists_not_isUnramifiedIn` (degree ≠ 1), `NumberField.discr_eq_discr_of_algEquiv`, `Rat.numberField_discr`, `NumberField.house`, `IsDedekindDomain.HeightOneSpectrum.adicAbv` (any base above 1), `NumberField.HeightOneSpectrum.adicAbv`, `IsDedekindDomain.HeightOneSpectrum.mem_integers_of_valuation_le_one`, `Ideal.ramificationIdx_tower`, `padicNorm`, `IsNonarchimedean`, `NumberField.absLogHeight₁` (any field of characteristic 0), `Rat.logHeight₁_eq_log_max`, `Height.logHeight₁_sub_le` (total weight times log 2 plus the two heights), `NumberField.totalWeight_eq_finrank`, `MvPolynomial.pderiv`, `MvPolynomial.totalDegree`, `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` (finitely many variables, a domain), `Real.log_abs`, `Real.add_one_le_exp`. Tau Ceti: `Nat.tower` (tower 0 h = h, tower (c+1) h = 2^tower c h), `Nat.tower_succ`, `Nat.monotone_tower` (Data/Nat/Tower); `TauCeti.GlobalNumberFields.Place` (the sum of the primes and the infinite places) and `normalizedAbsValue` (the adic absolute value of the number field at a prime, w(x)^mult at an infinite place; NumberTheory/NumberField/Global/Places/Basic); `NumberField.zero_le_absLogHeight₁`, `NumberField.absLogHeight₁_ratCast` (NumberTheory/Height/NumberField); `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed` (FieldTheory/IsAlgClosed/Automorphism; the ambient extension may be transcendental); `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le` (C01).

**Duplication audit.** By object, on main and at the open heads: no roadmap states the short tangent statement, log tangent vectors, rigid points in this sense, sizes of integer polynomials, relations of bounded degree and height, the index of an automorphism on embeddings or the sets U(d, m). "Growth scale" occurs in other roadmaps only as an ordinary phrase, not as this structure. Hermite's theorem, the embedded fields, the index of a permutation and the torsion counts are cited and not restated; the one place where Tau Ceti already has more than the route uses is C01. No id this README cites is dropped by an open pull request, and no open pull request changes this roadmap.

Overlap check: read ExplicitConsequencesOfAbcPartII, SubspaceTheorem, ExplicitConsequencesOfAbc, DiophantineApproximationAndTranscendence, GlobalFields, ArithmeticStatistics, EffectiveBoundsPartII; nothing shared.

Downstream use: the count of rigid points (6.3, the Summary's third headline), 8 clauses: 𝒮 → 3.1; growth scale and level → 2.9; #ι ≤ σ(s), g ≤ σ(s) → 2.9; C ⊆ ℚ, η ≥ 0, H ≥ 0 → stated in 6.3; R(g, C, η, H) → 2.7 (through 2.3, 2.5, 2.1); height → Mathlib `NumberField.absLogHeight₁`; "at most" → Conventions; T₄ → Tau Ceti `Nat.tower`.

Downstream use: the statement 𝒮 (3.1), 7 clauses: number field, x, injective j → stated; C of algebraic integers of bounded house → Mathlib `NumberField.house`; hypotheses 1–6 → Mathlib `NumberField.discr`, `NumberField.absLogHeight₁`; relation of degree κ and height ℓ/Q → 2.4; 𝒯_g(x; C) → 2.3; short family → 2.6; its proof → no roadmap, by design, and said in the scope paragraph.

Downstream use: the continuation's application "6.3 with σ = σ_X to count U(d, m)", 4 clauses: σ_X is a growth scale → 2.9(iv); U(d, m) and A(d, n) → 1.2; the count → 6.3; the passage from fields to rigid points → the continuation (a package on the board), outside this roadmap.

Source independence: 25 passages compared with 1 source (the 19 locator blocks and 6 further passages of prose: the Summary, the opening of Layer 3, the definitions of 2.5 and 2.7, the first Check of 2.6, the gloss of 6.3), with a comparison of the whole README against 63 files of the source; none shared (longest common run 11 words, a formula); largest share LSABC26, 19 of 19 locator blocks; contents compared with LSABC26's file tree: independent. Layer 2 gathers definitions from ten files; 5.1–6.3 follow five theorems of one file in an order the needs force (5.2 needs 5.1, 6.1 needs 5.2, 6.2 needs 6.1, 6.3 needs 6.2).

Research link: The README places Layer 1 in Malle's conjecture (the index of ArithmeticStatisticsPartV §3.9) and in counts of number fields and torsion of class groups; LSABC26's README lists these as applications of its short tangent theorem (its step 9). Both rest on the README and on LSABC26, which is unrefereed.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points) are carried only by LSABC26, a GitHub Lean repository whose README says no person has read the proof in full; no refereed source in the README. Maintainers' decision 1 names the Alpöge–Anonymous–Claude repository; its README lists a statement on class groups and fields, but its 808 files held locally mention no tangent vectors, so I could not confirm that it carries these notions.

## Not verifiable

- LSABC26 Lib/Elimination/Polynomial/Combination.lean beyond its definition of signed monomial sums, and Lib/Polynomial/Derivative/Jacobian.lean beyond the definition of `zariskiTangentSpace`: the statements they are cited for were checked by computation and in the other cited files.
- Whether the release that LSABC26 rewrites states the short tangent statement or rigid points: the copy of the release held locally is partial (808 files) and its statement file on class groups and fields is not among them.
- Elaboration: not available in this lane.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: the sole source, LSABC26, is an unrefereed Lean repository (lsernau/abc-lean) that rewrites the release maintainers' decision 1 names; the decision names another repository, whose locally held files show none of this roadmap's notions. Does it cover this roadmap?
- Scope: every theorem of Layers 5 and 6 assumes the proposition 𝒮 of 3.1; the README plans no proof of it and says that no roadmap does (scope paragraph).
- Licence: LSABC26's README states Apache-2.0, copyright Anthropic PBC, with proofs credited to Alpöge et al.; the manifest records it as an author's page.
- Personal mathematics: the source's owner and credited authors match no author named to me for this work.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "380f9028a3a79f70165fcadf9e9779371cc5b5ed", "job": "REV-DESIGN-EffectiveCountsOfNumberFieldsAndClassGroupTorsion~2", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
