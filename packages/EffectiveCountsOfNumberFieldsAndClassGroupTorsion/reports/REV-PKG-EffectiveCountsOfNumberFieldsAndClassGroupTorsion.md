<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39679#issuecomment-7869600129 -->
Review (claude) of 859c24b

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points) are carried only by LSABC26, a GitHub Lean repository whose README says no person has read the proof in full; no refereed source in the README. Maintainers' decision 1 names the Alpöge–Anonymous–Claude repository; LSABC26 is a rewriting of it in another repository, and the release's files held locally show none of these notions.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 24 passages compared with 1 source (the 15 sampled locator blocks and 3.1; the Summary, the definitions of 2.5 and 2.7, the gloss of 6.3 and five docstrings of `Suggested.lean`), none shared beyond formulas and the titles of 5.2, 6.1 and 6.3, which are the source's names of its theorems (at most seven words); largest share LSABC26, 19 of 19 locator blocks; contents compared with LSABC26's file tree: independent.

**Research link:** The README places Layer 1 in Malle's conjecture (the index of ArithmeticStatisticsPartV §3.9) and in counts of number fields and torsion of class groups; LSABC26's README lists these as applications of its short tangent theorem (its step 9). Both rest on the README and on LSABC26, which is unrefereed.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Section 2.1 plans the absolute value of a prime normalised on ℚ as new work of this roadmap, and the pinned Tau Ceti already has it with its restriction and comparison laws

   An implementer who follows 2.1 builds a second copy of an object the library has, and a reader of the scope section is told that nobody has it. In 2.1 (line 117) the README says of the normalisation "it is planned here"; the scope section (line 586) lists "the step normalisation of places (2.1) … planned here" among what the roadmap owns; "From Tau Ceti" (line 615) names only `TauCeti.GlobalNumberFields.Place` and `TauCeti.GlobalNumberFields.normalizedAbsValue`; and `Suggested.lean` defines `placeAbs` at a prime from scratch.

   At the pin, Tau Ceti has, in TauCeti/NumberTheory/NumberField/PlacesOver/Relative.lean, `NumberField.FinitePlace.relativeAbsValue`: the absolute value of a finite place of a number field F raised to the reciprocal of its local degree over a subfield K, where `NumberField.FinitePlace.localDegree` (PlacesOver/Ramification.lean) is the ramification index times the residue degree. Over K = ℚ this is N(𝔭)^(−ord_𝔭(x)/(e·f)) = p^(−ord_𝔭(x)/e(𝔭 | p)), the README's |x|_𝔭. With it come `NumberField.FinitePlace.relativeAbsValue_pow_localDegree` (its (e·f)-th power is Mathlib's finite place: the comparison bullet of 2.1), `NumberField.FinitePlace.relativeAbsValue_algebraMap` (it restricts to the place below without a power: the first half of the restriction bullet), `NumberField.FinitePlace.isStandard_under_relativeAbsValue` and `NumberField.FinitePlace.toPlace` (PlacesOver/Place.lean: on ℚ it is the p-adic absolute value, the last bullet), and the type `AbsoluteValue.Place` of ℚ-normalised absolute values with `AbsoluteValue.Place.under` (TauCeti/Analysis/AbsoluteValue/Place.lean), whose docstring gives the same witness as the README's Check: at the prime above 5 of ℚ(√5) the value of √5 is 5^(−1/2), not 1/5. On the README's own witness, ℚ(i) and 𝔭 = (1 + i): the local degree is 2·1, Mathlib's finite place gives 2 the value 1/4, and the root gives 1/2 and gives 1 + i the value 2^(−1/2), the two values of the Check of 2.1. ArithmeticGaloisRepresentations §2.1 on main already cites the declaration in this role.

   The smallest change: in 2.1 say that |·|_𝔭 is Tau Ceti's `NumberField.FinitePlace.relativeAbsValue` over ℚ of the finite place of 𝔭; cite the four declarations above in the comparison, restriction and ℚ bullets instead of planning them; keep as this roadmap's own what the library lacks (ord_w, step_w, the formula |x|_𝔭 = exp(−ord_𝔭(x)·step_𝔭), the value group, the scaling of ord and step under restriction, integrality); replace "it is planned here" and the ownership bullet accordingly; add the declarations to the `*Needs:*` line of 2.1 and to "From Tau Ceti". In `Suggested.lean`, define `placeAbs` at a prime through the declaration. I tested this at the pin; with the imports `TauCeti.NumberTheory.NumberField.PlacesOver.Place` and `TauCeti.NumberTheory.NumberField.Global.Places.Basic` the following elaborates:

   ```lean
   noncomputable def placeAbs' {F : Type*} [Field F] [NumberField F] :
       TauCeti.GlobalNumberFields.Place F → F → ℝ
     | Sum.inl v, x => (NumberField.FinitePlace.mk v).relativeAbsValue ℚ x
     | Sum.inr w, x => w x
   ```

   The record of the planned supplier statement (the step normalisation, realised as section 2.1) stays as it is: 2.1 remains a section of this roadmap, for the order and the step.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean repository that rewrites the release a maintainers' decision names, and I could not confirm that the release carries these notions. The package needs changes for one finding: section 2.1 plans as new, and claims ownership of, the absolute value of a prime normalised on ℚ, which the pinned Tau Ceti already defines together with its restriction and comparison laws. Everything else I recomputed holds: all fifteen sampled targets agree with the source, the routes of Layers 4 to 6 are sound, `Suggested.lean` elaborates with `sorry` as its only warning and has no padding. There are three small corrections and one format note, none blocking.

## C01 — The Summary and the module docstring list 𝒮 among the headline theorems "each with `sorry`", and 𝒮 is a definition that no target proves

The Summary (line 9) opens the list "The headline theorems" with the short-tangent statement, and the docstring of `Suggested.lean` says the file states the headline theorems "each with `sorry`" and lists 𝒮 first. In the file 𝒮 is `ShortTangentStatement`, a definition with a full body and no `sorry`, and the README says twice that the roadmap plans no proof of it. A reader of the list expects three theorems the finished roadmap proves and finds two, with a hypothesis. Would the list say "the hypothesis 𝒮 and two headline theorems" (in the Summary and the docstring), so that the status of 𝒮 is the same wherever it is named?

## C02 — The locator of 1.2 speaks of "the ten final statements" of Statements.lean, and five statements there carry the constants

The citation after 1.2 (line 82) reads "Statements.lean, the constants of the ten final statements". In that file the block taken from the source's file on number fields has five statements with a tower of height 4: one with (n+1)^2^(d·l+41)^2 and four with (n+1)^2^(d+40)^2 (LSABC26 Statements.lean, lines 733, 746, 766, 779 and 795 of the worker's text). The constants A(d, n) and B(d, l, n) are as the README states them; only the count misleads a reader who looks for ten. "The five statements on number fields" would be exact; if ten refers to the fuller file of theorems, cite that file.

## C03 — The hypothesis k ≥ 1 of 4.1 is not needed, by the section's own third Check

The third Check of 4.1 (line 442) observes that for k = 0 the hypothesis never holds, since the empty tuple has no relation; so the statement is true for k = 0 as well, vacuously, and the hypothesis k ≥ 1 (kept from the source, which has k ≠ 0) asks nothing. It does no harm. A clause in the statement saying that k ≥ 1 is kept for agreement with the source, or dropping it in the README and in `finite_and_ncard_le_of_small_hypersurfaces`, would remove the question.

## N01 — The `version_note` of the manifest entry narrates how the files were read

In `sources.toml` the `version_note` of LSABC26 ends with a sentence on how the cited files were fetched (which keys, which page refused). A reader needs the commit and the convention "cited by path and declaration name"; the rest is process.

## Verified sound

**Elaboration.** `lake env lean` on `Suggested.lean` from the content repository: two warnings, both `declaration uses sorry` (lines 190 and 202), no error. No `set_option`, no sorry'd data, `theorem` only. Imports are five Mathlib modules and two Tau Ceti modules, all present at the pins.

**One-tactic probe, both sorried theorems.** On a copy, each of `simp`, `rfl`, `infer_instance`, `exact?` and `simp_all` with the definitions unfolded fails on `finite_and_ncard_le_of_small_hypersurfaces` and on `finite_and_ncard_rigidPoints_le`. No padding: the file has 13 definitions (one a structure), the proposition 𝒮 and two theorems, and each definition occurs in the statement of 𝒮 or of a theorem.

**Signatures.** The elaborated types of the 16 declarations compared with the README: every declaration carries its binders itself; `[NumberField F]` on each number-field definition, `HasSizeOver` over any commutative ring as 2.2 says, `GrowthScale` with the four inequalities of 2.9, 𝒮 quantifying over `Type` as the Conventions say, 6.3 with ι in any universe (sound: every definition is invariant under reindexing, so 𝒮 at a `Fin n` copy serves). Nothing changed.

**Names.** Every backticked name the README gives as this roadmap's own (`placeOrd`, `placeStep`, `placeAbs`, `HasSizeOver`, `IsRelationOfSize`, `tangentSpaceOfRelations`, `HasRelationOfDegreeHeight`, `logTangentNorm`, `IsShortAt`, `HasShortFamily`, `IsSlowVector`, `rigidPoints`, `GrowthScale` and its six fields, `ShortTangentStatement`, the two theorems) is declared in `Suggested.lean`, and every declaration of the file is named in the README.

**Library declarations opened at the pins** (all 51 names of the README checked with `#check`, none missing). Read in full: Mathlib `Ideal.ramificationIdx` (RingTheory/RamificationInertia/Ramification.lean: the index of a prime q of S over a ring R, junk 0 for a non-prime), `IsDedekindDomain.HeightOneSpectrum.adicAbv` (RingTheory/DedekindDomain/AdicValuation/Valuation.lean, any base above 1), `NumberField.HeightOneSpectrum.adicAbv` (NumberTheory/NumberField/Completion/FinitePlace.lean), `WithZero.log` (0 at 0), `NumberField.absLogHeight₁` (NumberTheory/Height/NumberField.lean, any field of characteristic 0), `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `NumberField.exists_not_isUnramifiedIn`, `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` (Combinatorics/Nullstellensatz.lean); Tau Ceti `Nat.tower` (TauCeti/Data/Nat/Tower.lean: `tower 0 h = h`, `tower (c+1) h = 2 ^ tower c h`, so `Nat.tower 4 x` is the README's T₄(x); `Nat.tower 4 1 = 65536` by `decide`), `TauCeti.GlobalNumberFields.Place` (the sum of the primes and the infinite places) and `normalizedAbsValue` (w x ^ mult w at an infinite place), `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le` (intermediate fields of any Ω over a number field, finite S), `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`, `NumberField.absLogHeight₁_ratCast`, `NumberField.zero_le_absLogHeight₁`.

**Sources: the seeded sample, read in LSABC26 at the cited file and declaration.**

- 1.1: `NumberSubfield.index` (Definitions/NumberField/Subfield.lean: the sum over the cycle type of length − 1, for the algebraic closure of ℚ, as the README says); `Equiv.Perm.sum_cycleType_sub_one_eq_zero` (Lib/Group/PermutationIndex.lean).
- 1.2: `NumberField.unramifiedOutside d m` (Discriminant/FieldCounts.lean), `IsUnramifiedOutside` (Discriminant/Bounds.lean: ramification index 1 off S); constants in Statements.lean (see C02).
- 2.1: `Place.valueGroupStep` = log p / e, `Place.abs` = `adicAbv` with base exp of the step, `abs_algebraMap`, `isIntegral_iff_abs_finite_le_one` (Lib/NumberField/Place/Basic.lean); `Place.ord`, 0 at 0 and at infinite places (TorusLocalHeight.lean).
- 2.2: `Size.PolySizeLE` (Definitions/Size/Polynomial.lean: total degree ≤ g and the sum of the absolute values of the coefficients ≤ 2^g).
- 2.4: `NumberField.HasBoundedHeightRelation` and `.mono` (Lib/Height/Hypersurface.lean).
- 2.5: `LogTangent.logTangentNorm` (forms: the coordinates and the minors ord(x_m)·ξ_l − ord(x_l)·ξ_m; side: the step where the order has absolute value 1), `logTangentNorm_le_iff`, `logTangentNorm_comp_le` (New/Vojta/TangentVectors/Defs.lean); `AdelicNorm.localNorm` (Adelic/Norm.lean), `AdelicNorm.lattice` (Adelic/Duality.lean).
- 2.6: `AdelicNorm.IsShort` (≤ 1 at primes, ≤ exp t at infinite places), `LogTangent.IsShort`, `HasShortFamily`, `HasShortFamily.mono`.
- 2.8: `GrowthScale.slowest` (dim 2^(s+1)) and `polySameDim` (size (X + dim 0)^(dim s ^ s), which is (X+2)^(2^(s(s+1)))) in Lib/Growth/Scale.lean; `Growth.two_pow_mul_tower_le` (Lib/Growth/Ackermann.lean).
- 4.1: `NumberField.cardLE_of_forall_hasBoundedHeightRelation` (k ≠ 0, 1 ≤ H, exp(49·(κ+1)^k·H)). 4.2: `Real.exists_classes_mul_abs_sub_le` (P, L ≥ 1, values in a sign and an integer, 18·L·P).
- 5.1, 5.2, 6.1, 6.2, 6.3: the five theorems of New/Corollaries/FieldCount/RigidPoints.lean, with the thresholds tower 2 of σ(s+8), tower 2 of σ(s+16) with σ(s+4)+1 points, tower 3 of σ(s+22), and the bound tower 4 of σ(s+26)·exp(H/σ s)·exp(Σ e). Hypotheses and conclusions agree with the README one by one.
- Beyond the sample, 3.1: `LogTangent.hasBoundedHeightRelation_or_hasShortFamily` (TangentVectors/Main.lean) has the README's hypotheses 1–6, with Λ ≥ 0, C inside the integers of house at most exp Λ, and the class `HasSmallInterpolants`, for which New/WittVanishing/Range.lean has an instance for every number field; `degreeDiscrError` is (1 + log d)^κ plus the log root discriminant. The README's 𝒮 is that statement, no stronger.

**Adversarial table.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (i)–(iii), Checks | ℚ(∛2); cyclic cubic; ℚ(√2); ℚ | transposition 2 − 1 = 1, 3-cycle 3 − 1 = 2; cubic cyclic: only 3-cycles, so Ind(2) and not Ind(3); n = 1: one embedding, index 0; π ≠ 1 has 1 ≤ ind ≤ n − 1 | holds | none |
| 1.2 (i)–(iii), Checks | m = 0, 1, 2; d = 0, 1, 2 | disc 1, −4, 8, −8 have only the prime 2: #U(2,2) = 4; m = 0: no prime fails to divide 0, U(2,0) infinite; T₄(1) = 2^16; (d·l+1)+40 = d·l+41; 40² = 1600, 41² = 1681 | holds | C02 |
| 2.1 definition, API, Checks; Lean `placeOrd`, `placeStep`, `placeAbs` | ℚ(i) at (1+i); 12 on ℚ; x = 0; infinite place | step (log 2)/2; abs(1+i) = 2^(−1/2); abs(2) = exp(−2·(log 2)/2) = 1/2 against N(𝔭)^(−2) = 1/4; (1/4)(1/3)(12) = 1; Lean: valuation exp(−n) gives log −n, order n; order of 0 is −log 0 = 0; step_q = e(w∣q)·step_w | holds; the object is Tau Ceti's | R01 |
| 2.2 | 2X²+2X+2; X − 12; X² − 2; 3a² − b; S = ∅ | sums 6 (≤ 8, > 4), 13 (≤ 16, > 8), 3 ≤ 4, 4 ≤ 4; over ∅ the integers of absolute value ≤ 2^g; sum rule 2^g + 2^g′ ≤ 2^(max+1); product rule 2^g·2^g′ | holds | none |
| 2.3 Checks (used by 2.6, 2.7) | 12; (12, 144); g = 1…4 | lowest coefficient of a nonzero integer polynomial with root 12 is −12·q(0), at least 12 > 8; relations of size ≤ 3 at (12, 144) lie in (X₂ − X₁²), derivative u₂ − 24u₁; g = 1: none of degree ≤ 1; g = 4: X₁ − 12 and X₂ − 12X₁, sums 13 ≤ 16 | 𝒯₁ = ℚ², 𝒯₂ = 𝒯₃ = line (1, 24), 𝒯₄ = 0 | none |
| 2.4 | empty tuple; 12 with X/4 − 3; H < 0; (t, t²) | nonzero constant has no zero; 12/4 − 3 = 0, heights log 4 and log 3; a nonzero polynomial has a coefficient of height ≥ 0 | holds | none |
| 2.5 (i)–(v), Checks; Lean `logTangentNorm` | (3, 9) at 3; (2, 4) at 2; 12; 0; ι = ∅; infinite place | (1/3, 2/3): coordinates (1/3)·3 = 1, minor 2/3 − 2/3 = 0, norm 1; (1/3, 0): minor 2/3 of absolute value 3; at 2: abs(o₂) = 1/2, so ξ₂ integral; p ∣ o_l gives abs(o_l) ≤ 1/p ≤ exp(−step); Λ_12 = (1/3)ℤ, Λ_0 = ℤ; empty supremum in ℝ is 0; at infinity the order 0 has absolute value 0 ≠ 1 | holds | none |
| 2.6 | x = 12, u = 4; x_l·e_l; τ = ∅ | 1/3: at 3 (1/3)·3 = 1, at ∞ 1/3 = e^(−log 3); e_l: coordinate ≤ 1, minors abs(o_m) ≤ 1; empty sum 0 ≤ ℓ iff ℓ ≥ 0; independence of u_t/x gives that of u_t (image under a diagonal map) | holds | none |
| 2.7 Checks, Layer 2 example | 12; 0; ι = ∅; (12, 144) | v ∈ 4ℤ and abs(v) ≤ 12e^(−η): rigid iff e^η > 3; v/y = (q/12, q/6): at 2 q ∈ 4ℤ₂, at 3 3ξ₁ = q/4 and minor 0; rigid iff min(12e^(−η₁), 6e^(−η₂)) < 4 | holds | none |
| 2.8 (i)–(v), Checks | X = 0, 1, 2; s = 0, 1, 2 | σ₀ = 2, 16, 2^64; (s+1)(s+2) − s(s+1) = 2s+2; s²+s+1 ≤ (s+1)²; σ₁(0) = 3 > 1; 2·T₂(0) = 4 = T₂(1); (2^t − 1)·a ≥ t for a ≥ 1 | holds | none |
| 2.9 (i)–(iv), Checks | σ = 2; s ↦ 2^(s+1) | 8 ≤ σ³, so (8σ)^20(σ+1) ≤ σ^80·σ² = σ^82 ≤ σ^256 ≤ σ(s+8); 3σ² ≤ σ⁴; s²+2s+1 ≤ s²+3s+2; 4² = 16 > 8 | holds | none |
| 3.1 𝒮 and (a)–(d); Lean `ShortTangentStatement` | ℚ; ℚ(i); τ = ∅; B = 0 | bracket ≥ 0 + 1 + 0 and Q^κ ≥ 1, so B·ℓ ≥ 1: B ≥ 1, ℓ > 0; ℚ: 0 + 1 + 0 = 1; ℚ(i): log 4 / 2 = log 2; Lean precedence (8·B)^20·(r+1) and 2^2^r as in the README | agrees with the source's theorem | C01 |
| 4.1 statement, route, Checks; Lean | κ = 0; k = 0; k = κ = 1; H = 0 | (2e^H+1)e^H ≤ 3e^(2H); #S ≤ (3e^(2H))^T; κ < T ≤ e^(TH); log 3 < 2H; exp(4TH)·e^(TH) = exp(5TH); k = κ = 1: 3e^(4H) ≤ e^(98H); H = 0, k = κ = 1: U = {0, 1, −1} has 3 > 1 elements, so H ≥ 1 is not idle | holds | C03 |
| 4.2 route, Checks, example | R = Y = 1; R = 4; r = 2, s = −2; r = 0 | 2(4RY+2)+1 = 8RY+5 ≤ 13RY; e^(1/2) − 1 = 0.649 ≤ 1; 11 values; ⌊8 log 1.1⌋ = ⌊0.76⌋ = 0, ⌊8 log 1.2⌋ = ⌊1.46⌋ = 1; R·4 > 2 | holds | none |
| 5.1 statement and pigeonhole route | α = ∅; x_l = 0; x_(c(a)) = 12 | 𝒮 at B = g = r = σ(s): hypothesis 4 from (8σ)^20(σ+1) ≤ σ(s+8); #M ≥ e^((n−1)L)(2n)^(−n); values per a at most q_a·e^L + 1 ≤ 2e^((2b+1)L); gap ≥ 2L against n·log(2n) + #α·log 2 ≤ n·log(4n); abs(v_l) ≤ Σ(θ_t/2)e^(ℓ_t) = e^L/2; q = 6 ≤ 144 | holds | none |
| 5.2 route, Checks, example | σ = 2; η = 0, L = log 2; equal points | (a+1)b ≤ a² for a ≥ b^16; M₀ + M₀² ≤ σ(s+8); heights ≤ (2σ+1)L; 2σ²+σ+2 ≤ σ(s+4); abs(v_(j,l)) ≤ e^L·abs(y_j − y_0) ≤ e^(−η_l)·abs(y_j); 2·1 ≤ 2 and 2·1 > 1 | holds | none |
| 6.1 route | one point; ι = ∅ | log₂ 49 < 6; 6 + κ² ≤ κ³ for κ ≥ 16; κ⁴ = T₂(a+2) with a = σ(s+16); a + 2 ≤ σ(s+22); 49(κ+1)^(k+1)·L/Q = L; Q ≤ Q^κ ≤ L | holds | none |
| 6.2 route, Checks | ι = ∅; y_l = 0 | 18σL ≤ L²/2 for L ≥ 36σ; L²/2 ≤ e^L; e^(Σ(η_l+2L))·e^(#ι·L) = e^(3#ι·L + Ση) | holds | none |
| 6.3 statement, route, Checks; Lean | y = 0 with η → −∞; ι = ∅; y = 12 | 3σ² ≤ σ⁴ ≤ σ(s+2) ≤ σ(s+3); 3σ·H/(3σ²) = H/σ; e ≤ 4 gives e^(3σL₀) ≤ 2^(6σL₀); 6σ ≤ 2^(σ(s+25)); `Nat.tower 4` is T₄; the count of y = 0 stays 1 while the bound falls below 1 | holds; η ≥ 0 needed | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 1.2 | ArithmeticStatisticsPartI §0.7 | yes, on main | yes: the embedded number fields as the finite-dimensional intermediate fields ℚ ⊆ K ⊆ A of a field A of characteristic 0 | none |
| Conventions | ArithmeticStatisticsPartIV §3.1 | yes, on main | yes: h_m(K) = #{c ∈ Cl(K) : c^m = 1}, a positive integer | used for the continuation only |
| 1.1 | ArithmeticStatisticsPartV §3.9 | yes, on main | yes: ind(g) as n minus orbits, and ind(g) = #support(g) − #cycles(g) for g ∈ S_n | none |
| 1.2 | ArithmeticGaloisDuality §R02.3.1 | yes, on main | yes: unramified outside S through `Algebra.IsUnramifiedIn`, and Hermite's theorem, naming the Tau Ceti declaration the route uses | none |

**Supplier order.** Dependency check: `depcheck: 50 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. The four suppliers are on main and earlier in the merge order. Every `*Needs:*` line read: each lists the sections its statement and route use; no forward pointer, no shorthand for another roadmap. No gap and no "must provide" line. The one statement the design planned for a supplier is realised as section 2.1 with the sentence naming the completed roadmap GlobalNumberFields (it is under `Completed/` on main, so the statement is rightly placed here); R01 says how much of it the library already has.

**Duplication audit.** By object, at the pins, on main and at the open heads: no roadmap and no library file states the short-tangent statement, log tangent vectors, rigid points in this sense, sizes of integer polynomials, relations of bounded degree and height, the index of an automorphism on embeddings, the sets U(d, m) or this structure of growth scales (Tau Ceti's module of that name is about logarithmic growth of functions and declares no such structure). Hermite's theorem, embedded fields, the index of a permutation and the torsion counts are cited, not restated. The one duplicate is R01. No open pull request changes this roadmap or drops an id it cites. The continuation named in the downstream section exists as a package on the board (its Part II, and a Part III), so naming it is correct.

Overlap check: read ExplicitConsequencesOfAbc, ExplicitConsequencesOfAbcPartII, SubspaceTheorem, DiophantineApproximationAndTranscendence, GlobalFields, EffectiveBoundsPartII, ArithmeticStatistics, NumberFieldArithmetic; nothing shared (the third list is empty).

**Headline theorems.** From the Summary: the statement 𝒮 (3.1), small hypersurfaces cover no large grid (4.1), rigid points are few (6.3). All three are in `Suggested.lean` with the hypotheses of the README; the docstring says every headline is statable, which is so.

Downstream use: the count of rigid points (6.3), 8 clauses: 𝒮 → 3.1 `ShortTangentStatement`; growth scale and level → 2.9 `GrowthScale`; #ι ≤ σ(s), g ≤ σ(s) → 2.9; C ⊆ ℚ, η ≥ 0, H ≥ 0 → stated in 6.3; R(g, C, η, H) → 2.7 `rigidPoints` (through 2.3, 2.5, 2.1); height → Mathlib `NumberField.absLogHeight₁`; "at most" → Conventions, `Set.Finite` and `Set.ncard` in Lean; T₄ → Tau Ceti `Nat.tower`.

Downstream use: the statement 𝒮 (3.1), 7 clauses: number field, x, injective j → stated; C of algebraic integers of bounded house → Mathlib `NumberField.house`; hypotheses 1–6 → Mathlib `NumberField.discr`, `NumberField.absLogHeight₁`; relation of degree κ and height ℓ/Q → 2.4; 𝒯_g(x; C) → 2.3; short family → 2.6; its proof → no roadmap, as the scope section says.

Downstream use: the continuation's application of 6.3 with σ = σ_X to U(d, m), 4 clauses: σ_X is a growth scale → 2.9(iv); U(d, m), A(d, n) → 1.2; the count → 6.3; the passage from fields to rigid points → the continuation, outside this roadmap. The statement I wrote to test this is the definition in R01, the one place where a supplier's carrier changes what is written.

**Completeness and house style.** Every theorem has its hypotheses and a locator; every layer its Examples and Dependencies; every Check recomputed is true and tests something (each names the wrong variant it excludes). The organisation is the roadmap's own: Layer 2 gathers definitions from ten files of the source, and the order of 5.1–6.3 is forced (5.2 needs 5.1, 6.1 needs 5.2, 6.2 needs 6.1, 6.3 needs 6.2). No LaTeX delimiters, no pull-request numbers, no machine paths. `metadata.toml` has `core = true` for a number-theory roadmap.

Source independence: 24 passages compared with 1 source (the 15 sampled locator blocks and 3.1; the Summary, the definitions of 2.5 and 2.7, the gloss of 6.3 and five docstrings of `Suggested.lean`), none shared beyond formulas and the titles of 5.2, 6.1 and 6.3, which are the source's names of its theorems (at most seven words); largest share LSABC26, 19 of 19 locator blocks; contents compared with LSABC26's file tree: independent.

Research link: The README places Layer 1 in Malle's conjecture (the index of ArithmeticStatisticsPartV §3.9) and in counts of number fields and torsion of class groups; LSABC26's README lists these as applications of its short tangent theorem (its step 9). Both rest on the README and on LSABC26, which is unrefereed.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. The headline targets (𝒮, the count of rigid points) and the central notions (log tangent norm, rigid points) are carried only by LSABC26, a GitHub Lean repository whose README says no person has read the proof in full; no refereed source in the README. Maintainers' decision 1 names the Alpöge–Anonymous–Claude repository; LSABC26 is a rewriting of it in another repository, and the release's files held locally show none of these notions.

## Not verifiable

- That the source's Lean proofs compile: the source was read, not built. "The source development proves 𝒮" rests on the proof terms in its files and on its README.
- LSABC26 Definitions/NumberField/Place.lean, Lib/Elimination/Polynomial/Combination.lean and Lib/Polynomial/Derivative/Jacobian.lean were not opened in this round; the statements they are cited for (2.1, 2.2, 2.3) were checked by computation and in the other files cited beside them.
- Whether the release that LSABC26 rewrites states the short-tangent statement or rigid points: the copy of the release held locally is partial, and none of its files mentions them.

Automatic checks set aside as false positives: the four field names of `GrowthScale` reported as found in no library are fields of the structure that `Suggested.lean` declares.

## Source issues

- none

## For the human reviewers

- Scope: the sole source, LSABC26, is an unrefereed Lean repository (lsernau/abc-lean) rewriting the release that maintainers' decision 1 names; the decision names another repository. Does it cover this roadmap?
- Scope: every theorem of Layers 5 and 6, and `finite_and_ncard_rigidPoints_le`, assumes the proposition 𝒮 of 3.1; the README plans no proof of it and says that no roadmap does (scope section).
- Licence: LSABC26's README states Apache-2.0, copyright Anthropic PBC, proofs credited to Alpöge et al.; the manifest records it as an author's page.
- Licence: `GrowthScale` in `Suggested.lean` has the structure and field statements of `GrowthScale` in LSABC26 Lib/Growth/Scale.lean (field names changed); the titles of 5.2, 6.1 and 6.3 and the example y = 12 are the source's.
- Personal mathematics: the source's owner and credited authors match no author named to me for this work.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "859c24bf12d833f70f746cf01a979d3b5e63257b", "job": "REV-PKG-EffectiveCountsOfNumberFieldsAndClassGroupTorsion", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
