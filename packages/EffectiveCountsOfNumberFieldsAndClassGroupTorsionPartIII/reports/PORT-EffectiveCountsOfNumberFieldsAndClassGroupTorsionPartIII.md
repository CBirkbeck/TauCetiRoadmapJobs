# PORT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII

- **Branch:** `roadmap/effective-counts-of-number-fields-and-class-group-torsion-part-iii`, from `a47988c`.
- **Head commit:** `7024a110`, "EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII: roadmap (README, Suggested.lean, metadata)".
- **Folder:** `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/` (`README.md`, `Suggested.lean`, `metadata.toml`). Nothing outside the folder changed.

## Build

`lake build TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII.Suggested`:

    Build completed successfully (7444 jobs).

There are 7 warnings, all ``declaration uses `sorry` ``, one for each headline theorem: lines 240, 257, 275, 309, 345, 357 and 371. There are no other warnings and no errors.

## Gate

    gate EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (#7644 at eff3f27)

Dependency check (`gate --depcheck … --movable`):

    depcheck: 59 roadmaps, 212 edges, 0 problem(s)

It printed no UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (#7644 at eff3f27)
    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the ported README lists nothing under "Cross-roadmap citations found nowhere" and nothing under "Lean names found nowhere".

## Draft pull request body

This adds **EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII**, the third part of the effective-counts family. The second part states ten counting and class-group torsion statements that rest on the short-tangent proposition 𝒮, together with a root-discriminant bound. This roadmap measures those statements against what Tau Ceti and the other roadmaps already prove, and proves each comparison. It contains four main results:

- **A sharp root-discriminant bound under restricted ramification.** The tame term is (n − 1)/(n·[K:ℚ]) and the wild term is floored to Σ ⌊log_p n⌋·log p. The bound is exact on Serre's examples ℚ(√2), ℚ(2^(1/4)) and ℚ(3^(1/3)), and on ℚ(ζ₇). It implies both the second part's bound and Serre's bound for an arbitrary extension.
- **The size of Tau Ceti's explicit Hermite count:** 0.32·L³ ≤ log₂ H(N) ≤ 2·(L + 3)³ with L = log₂ N. From it comes an explicit count, without 𝒮, of the fields of bounded degree unramified outside m.
- **The Galois group of an embedded field, acting on its embeddings, over any algebraically closed field of characteristic 0.** Malle's index condition is read on this group. Given 𝒮, that turns the second part's count into Malle's upper bound with a written constant for every transitive group. Unconditionally, it shows that the second part's index-condition statement is equivalent to the upper half of the weak Malle conjecture.
- **The low-degree cases that follow from existing counts without 𝒮.** Among them is the exact count 3·(h₃ − 1)/2 of embedded cubic fields with a given fundamental discriminant.

The roadmap lets later work cite the sharper discriminant bound and the unconditional count directly. It also records exactly how far the 𝒮-conditional counts improve on what the library already gives.

## Dependencies that are still pull requests

- **EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII.** The README cites its §§8.3, 9.1, 10.1, 12.2, 12.3 and 13.1–13.6. Each was checked at the head of that pull request (eff3f27) and exists there with the content cited:
  - §§10.1, 12.2, 12.3 and 13.1–13.6 were read in full;
  - §§8.3 and 9.1 were confirmed by heading.

  The only *Needs:* edge to it is from 17.2, on §13.4. The other citations are in Checks, worked examples and the scope list. It is earlier in the merge order (it is in this roadmap's list of permitted suppliers).

No other cited roadmap is a pull request. The roadmaps on main that this one consumes are:
- EffectiveCountsOfNumberFieldsAndClassGroupTorsion, §§1.1, 1.2 and 3.1;
- ArithmeticStatisticsPartI §0.7;
- ArithmeticStatisticsPartIV §3.1;
- ArithmeticStatisticsPartV §§3.3, 3.9, 3.28, 3.29 and 3.35;
- AnalyticNumberTheoryPartII §5.7;
- ExplicitNumberFields §5.3;
- ImaginaryQuadraticClassNumber §2.3.

Further roadmaps on main appear only in Checks: ExplicitNumberFields §0.7, EffectiveBoundsPartII §§0.3 and 5.6, NumberFieldEnumeration §1.3, ArithmeticGaloisDuality §R02.3.1 and FaltingsFinitenessAndIsogenyTheorems §R28.1.4.

I confirmed that each section heading exists at `a47988c`.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` already has the required form:
- seven headline theorems, all statable at the pins and all stated;
- 25 definitions with real bodies, each needed to state a headline;
- no sorry'd data, no `example`, no `set_option` and no padding.

The 25 definitions are:
- the eleven definitions of the base's 𝒮 vocabulary, needed for the hypothesis of 17.2. A roadmap's file cannot import another roadmap's, so they are repeated with the base's bodies.
- the base's counted objects: `embeddedFields`, `fieldsUnramifiedOutside`, `embeddedDiscr`, `embeddingIndex`, `SatisfiesIndexCondition` and `fieldCountConstant`. Their bodies are identical, character for character, to the copies in the second part's file at its head, and so is `ShortTangentStatement`.
- `permIndex` and `malleIndex` from ArithmeticStatisticsPartV §3.9.
- this roadmap's own `discrBoundUnramifiedOutside`, `galoisGroupOnEmbeddings`, `HasGaloisGroup`, `malleCount`, `MalleWeakUpper` and `MalleCountBound`.

The file was kept as it was, with no change to its imports or suppliers. `#min_imports` reported "Imports are minimal."

**Binder check.** I appended `#check @name` for all 32 declarations, elaborated the file once, and restored it. I compared each elaborated type with its README statement, and nothing changed. Every declaration carries its binders in its own signature, because the file has no `variable` block. In particular:
- 14.1 keeps both `NumberField` instances and `Algebra K L`;
- 15.2 keeps `Field A` and `CharZero A` and has no `IsAlgClosed`, matching "every field A of characteristic 0" in the README;
- 16.2, 17.2, 17.3 and 18.3 keep `IsAlgClosed A`;
- 17.2 keeps the transitivity of G and the hypotheses `G ≠ ⊥`, `1 ≤ n′` and `1 ≤ x`;
- 18.3 keeps `finrank ℚ F = 2`;
- the exponent `(1 / 2 : ℝ)` in 18.3 elaborates as a real power, not natural division.

## Supplier replacements and duplication removals

There are none: no target of the package is stated by Mathlib, by Tau Ceti at the pins, or by another roadmap. The sweep was done by object:
- **The size of H(N).** Tau Ceti has only the cardinality bound and monotonicity, in `TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Basic.lean`, lines 172, 200, 216 and 226. The roadmaps on main and at the open heads mention `hermiteCountBound` only as a supplier (EffectiveBoundsPartII and NumberFieldEnumeration).
- **The floored wild-term root-discriminant bound.** The only other bound for an extension unramified outside S is EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1, the coarser log lcm(1, …, n) form that 14.2(a) compares with. Serre's Galois bound, ExplicitNumberFields §0.7, is cited in Checks only.
- **The weak Malle conjecture.** It occurs only in ArithmeticStatisticsPartV §3.9, as a hypothesis.
- **The Galois group on the embeddings.**
  - ArithmeticStatisticsPartIV §3.1 and ArithmeticStatisticsPartV's predicate `TauCetiRoadmap.ArithmeticStatisticsPartV.FieldStatistics.HasGaloisType` (its file, line 394) fix it at A = ℚ̄. The README credits them, and 16.1 carries the group to an arbitrary algebraically closed A.
  - `HasGaloisGroup` agrees with `HasGaloisType` at A = ℚ̄, because `Equiv.permCongrHom` e acts as π ↦ e∘π∘e⁻¹.
  - Among the open pull requests, PolynomialGaloisGroupsPartIII (#5447) owns degree 6–11 classification and radical theory, not this group.
- **The square discriminant of an odd-degree Galois field.** Tau Ceti's `IsSquare` results (for example `TauCeti/FieldTheory/GaloisGroups/Label.lean` line 333) concern polynomial discriminants over a field, not the integer discriminant of a number field. Nothing in Mathlib states it.

Ownership against open pull requests was checked through `roadmaps grep` over all open heads, which include the 61 checked-out ones, and through the overlap report. The overlap report lists no other pull request that changes this roadmap, no dropped id, and no colliding addition. Its closest open roadmaps are EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (a supplier) and PolynomialGaloisGroupsPartIII (above).

**Supplier gaps.** The three planned gaps are recorded as sections of this roadmap, so no supplier folder is touched and the README states no gap:

| gap | section of this roadmap | where it would belong |
|---|---|---|
| `sharp-root-discriminant-bound` | 14.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII, Layer 10 (still a pull request) |
| `hermite-count-size` | 15.1 | the completed roadmap EffectiveBounds, Layer 2 |
| `galois-group-on-embeddings` | 16.1 | the base's Layer 1 (with ArithmeticStatisticsPartIV §3.1 at ℚ̄) |

`additions.json` records exactly these three.

## Fixes made in the port (upstream reading)

1. 14.1 said the bound "belongs with" PartII §10.1 without naming the layer. It now says "in that roadmap's Layer 10", as the rule for a section of a supplier that is still a pull request requires. The Scope and ownership paragraph was changed to match.
2. 15.1 said it "belongs with the explicit Hermite count of the completed roadmap EffectiveBounds". It now names the layer: "in its Layer 2 (effective Hermite–Minkowski)". The scope paragraph was changed to match.
3. Downstream consumers opened with "No roadmap of the tree cites this one." I deleted that sentence. It is not timeless, and it is already false: the second part's own Downstream consumers names this roadmap as its continuation.
4. No statement was found false, vacuous or unsourced; the table below gives the values computed. The review's remarks and both red-team passes had already been applied in the package, and I verified each repaired passage:
   - the ambient-field hypotheses of the counts in 15.2 and 18.1;
   - the `HasGaloisType` credit;
   - the Stirling margin 0.125;
   - `Nat.lcmUpto_dvd_factorial` and `Nat.dvd_lcmUpto_iff`;
   - the sentences in Checks that cite later sections.

The README was otherwise ported unchanged. It was already in the required order:
1. Summary;
2. `## How to read the build`;
3. Conventions;
4. Layers 14–18;
5. Worked examples;
6. Downstream consumers;
7. Scope and ownership;
8. Exact supplier contracts;
9. References.

`metadata.toml` is `topic = "math.NT"` and `core = true`. This is number theory, and the format matches the base's metadata on main.

## Adversarial pass (computed)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 14.1 over ℚ, exactness | ℚ(√2), ℚ(2^(1/4)), ℚ(3^(1/3)), ℚ(ζ₇), ℚ(√5), ℚ(√6) | bound 2·2² = 8, 2³·2⁸ = 2048, 3²·3³ = 243, 7⁵·7⁰ = 16807, 5·5⁰ = 5, 6·2²·3⁰ = 24; abs(disc) 8, 2048, 243, 16807, 5, 24 | equal in all six | none |
| 14.1, n = 1 and S = ∅ | L = K; Hilbert class field ℚ(√−5, i)/ℚ(√−5) | (n−1)/… = 0 and ⌊log_p 1⌋ = 0, so log rd K ≤ log rd K; 400^(1/4) = 20^(1/2) = 4.472 | holds with equality | none |
| 14.1 relative | ℚ(ζ₈)/ℚ(i), S = {(1+i)} | log₂ rd(L) = 2 ≤ 1 + 1/4 + 1 = 2.25 (PartII: 2.5) | holds | none |
| 14.1 floor needed | ℚ(ζ₇) with log_7 6 unfloored | extra 6·(log 6/log 7)·log 7 = 6·log 6, factor 6⁶ = 46656 | Check correct | none |
| 14.2(c) threshold | f(n) = log n! − 6n at n = 1, 403, 1092, 1093 | f(1) = −6; argmin at 403; f(1092) = −0.2065; f(1093) = +0.7902; Stirling margins 0.1255 and 0.7901 | f < 0 exactly for 1 ≤ n ≤ 1092 (scanned to 3000) | none |
| 14.2 Galois comparison | ℚ(ζ₇); splitting field of x³ − 2 (abs(disc) = 2⁴·3⁷ = 34992) | 14.1: 9.730 vs Serre's Galois bound 20.480; 14.1: 5·log 6 + 6·(2·log 2 + log 3) = 23.868 vs 11·log 6 = 19.709 | neither implies the other | none |
| 14.2(c)/(d) | n = 3, 4; (n, m) = (2, 6) | lcm(1..3) = 6 = 3!; lcm(1..4) = 12 < 24; 2·log 2 = 1.386 ≤ 12 + log 6/2 = 12.896 | holds | none |
| 15.1(i)–(iii) | every N ≤ 20000 and N = ⌊2^(k/10)⌋ for 140 ≤ k ≤ 4000, using the actual definitions of `rankOfDiscrBdd`, `boundOfDiscBdd`, `coeffBoundOfDiscrBdd` and `hermiteCountBound` | N = 1: D = 1, C = 4, H = 81, log₂ H = 6.340 ∈ [0, 54]; N = 2: 6.340 ∈ [0.32, 128]; 10⁶: D = 17, 8535.9 ∈ [2533.8, 24117.4]; 2¹⁰⁰: D = 81, 876544.6 ∈ [320000, 2185454]; 2⁴⁰⁰: 55281371.9 ∈ [20480000, 130901654]; least margins 6.02 bits (N = 2) above, 47.66 bits (N = 1) below; 0.8L − 1 < D ≤ L + 1 at every N tried | holds | none |
| 15.1 growth constant | log 2/log(3π/4), log(9/4)/log(3π/4) | 0.808761, 0.946190; log₂ H/L³ = 0.8765 (2¹⁰⁰), 0.8638 (2⁴⁰⁰) | Check correct | none |
| 15.2, d = 0 | U(0, m) = ∅ | N₀(m) = 1, H(1) = 81, Lean exponent 2·3³ = 54: 0 ≤ 81 ≤ 2⁵⁴ | holds | none |
| 15.2 bound attained | (d, m) = (2, 6), A algebraically closed / ℝ / ℚ | N₂(6) = 6·2² = 24; discriminants 1, −3, −4, −8, −24, 8, 12, 24 (8 fields) / 1, 8, 12, 24 / 1; log₂ H(24) = 146.14 | bound attained at 24; counts depend on A, the bound does not | none |
| 15.3(c), n′ = 0 control | N = 10 | log₂ A(d, 0) = 16 < log₂ H(10) = 68.54 | n′ ≥ 1 needed | none |
| 16.1 group vs Aut(K) | ℚ, ℚ(∛2), ℚ(ζ₇ + ζ₇⁻¹), ℚ(√2, √3) | (#Hom, #G_K) = (1,1), (3,6), (3,3), (4,4); #Aut(ℚ(∛2)/ℚ) = 1 ≠ 6 | G_K is the normal-closure group; (v) holds | none |
| 16.2 index of transitive groups | C₄, V₄, D₄, A₄, S₄; C₅, D₅, F₂₀, A₅, S₅ | ind = 2, 2, 1, 2, 1; 4, 2, 2, 2, 1 | (i), (iv) and (v) agree | none |
| 16.2(ii) regular actions | C₆, S₃ (n = 6); Q₈, D₄, C₂³ (n = 8); C₉, C₃² (n = 9) | n − n/p = 3; 4; 6, matching the cycle counts (3 transpositions; 4 transpositions; three 3-cycles) | holds on non-abelian groups too | none |
| 16.2 Lean form | K = ℚ (degree 1) | excluded by `2 ≤ finrank`; for ℚ the README's first form holds for every a, and the empty `sInf` = 0 would wrongly reject a ≥ 1 | hypothesis needed and present | none |
| 17.1 degrees 0 and 1 | d = 1, ε < 0 | Ram: 1 ≤ C·m^ε for all m forces ε ≥ 0; Bdd: 1 ≤ C·X^(1+ε) forces ε ≥ −1; Malle: 1 ≤ C·X^(1/a+ε) for all a forces ε ≥ 0 | API bullets correct | none |
| 17.2 exponent | G = C₃ (n′ = 2), S₃ (n′ = 1), regular S₃ (n′ = 24) | 1/2 + 1/2 = 1; 1 + 1 = 2; 1/3 + 1/24 = 3/8 | consistent with PartII §13.4 at a = ind(G) | none |
| 17.2 Checks thresholds | A₄; C₉; groups of order 8 | a₀ = 1/(6·(1 − 0.27824/log 2)) = 0.27843, so n′ ≥ 4; 3/8 − 1/6 = 5/24, so n′ ≥ 5; 3/8 − 1/4 = 1/8, so n′ ≥ 8 | correct | none |
| 17.3 | d = 1, d = 3 | d = 1: count 1 ≤ X^(1/a+ε), group side empty; d = 3: ind(S₂, C₃, S₃) = 1, 2, 1, so exponents 1, 1/2, 1 | both directions consistent; constant 1 + Σ max(c_G, 0) is independent of a | none |
| 18.1(i) | m = 1, 2, 3, 6, 30, 210, 2310 | 2^r (odd m), 2^(r+2) (even m) = 1, 4, 2, 8, 16, 32, 64 | matches the enumeration | none |
| 18.1(iii) | X = 10 | discriminants −3, −4, −7, −8, 5, 8: 6 + 1 = 7 ≤ 20 | holds | none |
| 18.3 count | D′ = −23, −3, −4, −3299 | h₃ = 3, 1, 1, 9; count 3, 0, 0, 12; bounds 3·√23·log 23 = 45.11 and (3/(2π))·√23·(1 + log 23) = 9.47; at −3299: 1395.95 and 249.60 | strict bound holds (RHS ≥ 3·√3·log 3 = 5.71 > 0 for every quadratic field) | none |
| 18.3 square discriminant | cyclic cubics of conductor 7, 9, 13; ℚ(ζ₁₁ + ζ₁₁⁻¹); ℚ(√2), ℚ(ζ₅), ℚ(√2, √3) | 49, 81, 169, 11⁴ = 121² are squares; 8, 125 are not; 2304 = 48² | odd degree is needed, and the even-degree rule (non-trivial cyclic Sylow 2-subgroup ⇔ odd translation) is correct | none |
| 18.4 exponents | n = 6, 7, 8 against 1 + 1/n′ = 2 | Schmidt (n+2)/4 = 2, 2.25, 2.5; (log₂ n)²/4 = 1.67, 1.97, 2.25; 1.564·(log 6)² = 5.02; 3·(log 4)³ = 7.99 | Check values correct | none |
| 18.6(i) | ℚ(√−5), l = 2 | h = 2 ≤ 4²·20 = 320; Bordellès 2·√20·log 20 = 26.79 | holds | none |
| 18.6 genus data | disc −15, −84, −420, −5460 | t = 2, 3, 4, 5, so #Cl[2] = 2, 4, 8, 16 | correct | none |
| Conventions witnesses | lcm(1..6); A(d, 0); D₁, C₁, H(1) | 60 = 2²·3·5; T₄(1) = 2¹⁶ = 65536; D₁ = 1, M₁ = 3, C₁ = ⌈√10⌉ = 4, H(1) = 9²·1 = 81 | correct | none |

Library claims checked at the pins: Mathlib `9a422c5b`, Tau Ceti `f98bd9c3`.
- All 111 backticked names of the README resolve. Every library name was found as a declaration at the pins; the remaining names are this roadmap's own, declared in `Suggested.lean`, or ArithmeticStatisticsPartV's `HasGaloisType`.
- I opened these declarations and compared their statements with the README's use:
  - `Ideal.sum_ramification_inertia_eq_finrank` (`Mathlib/RingTheory/RamificationInertia/Basic.lean` line 76: domain, finite and flat);
  - `Nat.factorization_lcmUpto` and `Nat.lcmUpto_dvd_factorial` (`Mathlib/NumberTheory/Chebyshev.lean` lines 219 and 232);
  - `Real.pi_lt_d2` (π < 3.15);
  - `Stirling.le_factorial_stirling`;
  - `TauCeti.NumberField.rootDiscr_le_of_extension`;
  - `Nat.dvd_lcmUpto_iff` (prime-power divisors at most n);
  - `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`;
  - `NumberField.classNumber_le_bound` (h ≤ abs(disc)·4^n);
  - `AlgEquiv.mulActionAlgHom` (σ • φ = σ ∘ φ, so the action is postcomposition, as the README says);
  - `TauCeti.NumberField.natAbs_discr_dvd_absNorm_factorial_mul_prod_ramifiedSupport_mul_natAbs_discr_pow`: abs(disc L) divides (N(n!·∏ v)·abs(disc K))^n, as 14.2(c) states.

## Unresolved

- **Scope question from the accepted review, for a maintainer.** It was not a finding. The numerical refinement 0.32·L³ ≤ log₂ H(N) ≤ 2·(L + 3)³ of 15.1 is this roadmap's own derivation and has no refereed source. The derivation was re-verified numerically here.
- **Licence question from the accepted review.** The eleven 𝒮 definitions repeated in `Suggested.lean` follow LSABC26, which declares Apache 2.0 except where noted. The attribution duties were not audited here.
- The opening overview runs to about 509 words, at the upper end of the guide for a long roadmap. I left it as accepted, since every sentence carries a headline hypothesis or a neighbour.
- Nothing suspicious was found in any text read, and no instruction was found in data.


Pull request: #7648 (roadmap/effective-counts-of-number-fields-and-class-group-torsion-part-iii at 7024a11)
