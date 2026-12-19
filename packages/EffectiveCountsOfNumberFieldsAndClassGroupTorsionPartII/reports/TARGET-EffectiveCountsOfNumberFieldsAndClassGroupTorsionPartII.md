# TARGET-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII — triage report

**Verdict: `part-ii`.** Name EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII; base EffectiveCountsOfNumberFieldsAndClassGroupTorsion.

The roadmap owns Layer 3 of the family (§§7–13):

- derivative minors and the velocity of a root;
- the rigid point of a relative minimum;
- a relative minimum that generates a field;
- discriminant, Kummer and subfield lemmas;
- the count of fields unramified outside m, with A(d, n) written out;
- the deductions;
- the ten statements, given Part I §3.

The brief applies seven generality decisions (G1–G7) and eight corrections (C1–C8). No reference is requested.

## What was read

- **The filed text.** The brief truncates the issue, so the full text of board issue #39221 was read: all of §§7–13, the routes, the Checks, "Not in this roadmap", Known sources and Licence. Also read: the full Part I issue #39220 (for the source abbreviations of its Notation), the Part III issue #39222 (§14, to fix the boundary), and the Part I design job #39503.
- **Part I's triage.** Read from its job branch (`packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/target.md`, sources.toml, report): verdict `design`; numbering frozen; G1 growth scales; G2 ambient closure; C1–C10. This brief follows it. Part II cites Part I by the filed numbering. The source key LSABC26 is reused.
- **The development.** All 45 files that the filed text names for §§7–13 were read through the sources service, under scratch keys of the one work LSABC26 (lsernau/abc-lean at commit 6b1a33c):
  - 16 of the files were already cached from Part I's triage, and 29 were fetched here, 4 at a time.
  - New/Corollaries/FieldCount/UnramifiedOutside.lean was refused raw as "unrecognised file, not a document". It was fetched from its GitHub blob page (html extraction, so its line numbers differ from the repository's).
  - A search for `sorry` and `axiom` in the 45 extractions finds `sorry` only in the README's description of its build check.

## Statements checked against the development

Witness lines are LSABC26 extraction lines (raw files: extraction line = repository line + 4).

- **§13.** Statements.lean lines 722–795 hold the ten `Statements.*` propositions. This triage compared them term by term with the filed §13: quantifiers, the reading through finite sets, `tower 4 ((n + 1) ^ 2 ^ (d + 40) ^ 2)` and `(d * l + 41)`, the exponents, and the Ind(a) clause `∀ σ, K.index σ ≠ 0 → a ≤ K.index σ`. They agree. The filed "STN:718–791" is the repository range of the same lines.
- **§11 and §8(c).** UnramifiedOutside.lean (blob extraction):
  - `variable {σ : GrowthScale}` at line 810: the development states these for every growth scale (G1).
  - `cardLE_setOf_derivativeMinorPoint_mem_rigidPoints` at 838–844: `velocityLoss d < σ s`, bound `tower 4 (σ (s + 27)) * exp (H / σ s)`.
  - `cardLE_unramifiedOutside_containing` at 924–930: `velocityLoss d ≤ σ s`, `2 ≤ m`, `σ (s + 37)`.
  - `cardLE_unramifiedOutside` at 1038–1040: `velocityLoss (d * 2) ≤ σ s`, `σ (s + 38)`.
  - `cardLE_unramifiedOutside_explicit` at 1104–1108.
  - `pow_mul_tower_le` at 1194–1196.
- **§7.** New/Vojta/RootVelocity/Main.lean:
  - `derivativeMinorBound` = (2d+4)^(4(d+2)) at line 72; `velocityLoss` = 2^(2·g_d) at 226;
  - `genericDerivativeMinors`, defined by `.choose`, at 148–149 (C1);
  - `derivativeMinor` at 253; `absLogHeight₁_derivativeMinor_le` at 264–266, which is (e);
  - `arithmeticDerivation` = (d!)²·rootVelocity at 405–406;
  - `eq_zero_of_arithmeticDerivation_eq_zero` at 418–420, which is (d);
  - `exists_isSlow_arithmeticDerivation` at 456–463, which is (b), with the bound `exp (w.arch * velocityLoss d) * (w.under k).abs c` on c′;
  - `abs_arithmeticDerivation_le` at 515–518, which is (c)(i).

  The definitions agree with the filed text:
  - `IsSlow` (TangentLifting/Defs.lean lines 98–99);
  - `withLogDeriv`, a + ε·c·ord(a)·a (lines 76–77);
  - `HasSlowEvaluation` (TangentLifting/MovingSpaces.lean lines 206–209).

  So the unfolded inequality of the filed (b) is the development's `IsSlow` of {(x − j) + ε·δ}.
- **§8(a), (b).** New/Corollaries/FieldCount/RelativeMinimum.lean: `isIntegral_arithmeticDerivation` at lines 74–78, and `derivativeMinorPoint_mem_rigidPoints` at 115–118 (hypotheses `velocityLoss d < R`, `Real.log m ≤ H`, `velocityLoss d * (2 * d + 1) * (h(α) + 1) ≤ H`). They match.
- **§9.** Lib/NumberField/House/SmallGenerator.lean: `IsRelativeMinimum` at lines 33–37, and `exists_isRelativeMinimum` at 66–67, with i² = −1 and `logDegreeRootDiscr K + 1`, which is log|D|/n + 8 log n + 9. This is the filed bound.
- **§10.**
  - Bounds.lean `IsUnramifiedOutside.log_rootDiscr_le` at lines 81–83 is stated for L/K and a finite set S of primes of K, which is G3.
  - Kummer.lean `IntermediateField.cardLE_Iic` at 50–51 is stated for L/K inside a Galois extension, which is G5.
  - Kummer.lean `IsUnramifiedOutside.adjoin_of_pow_eq` at 130–135 is the filed (b).
- **§12.** FieldCounts.lean:
  - `isUnramifiedOutside_floorRoot` at lines 43–45 is (a);
  - `card_classGroup_torsion_le` at 62–64 is the reduction with an exact count B, which is G6;
  - lines 112–156 hold the three counts of (b).

## The mathematics checked in this triage

- **§9 (G2).** The Minkowski volume condition. The relative-minimum argument. The separation of φ from φ̄ by any subfield k with φ(k) not real. The height bound h(α) ≤ 1 + log|disc K|/(2n), which the filed route itself derives and which is at most the filed bound. Sanity case K = ℚ: α = ±1.
- **§10(a) (G3).** The relative computation through the tower formula:
  - tame part ≤ (n − 1)·Σ_(v∈S) log N(v), divided by [L:ℚ];
  - wild part ≤ [L:ℚ]·ψ(n), through v_P(e_P) = e(P|p)·v_p(e_P) and Σ_(P|p) e·f = [L:ℚ].
  - The development's statement is therefore correct, and the filed form is its case K = ℚ.
- **§10(b) (G4).** The filed route is local at each v. Multiplicativity of e gives the filed global form.
- **§12(a)–(c).** The deductions, including X^(1/a)·C·X^(ε/a) ≤ C·X^(1/a+ε) for (d), and the injectivity of c ↦ (ρ ↦ ρ(θ_c)/θ_c) with at most l^(l) values.
- **§11(c) numerics.** (d+1)(d+79) + 39² = (d+40)²; G_(2d) ≤ X ≤ σ_X(0) = X + 2; σ_X(38) ≤ X^(2^(39²)).
- **Checks of §13.** Recomputed by a local script with exact integers. Every filed number was reproduced:
  - fundamental discriminants with abs(D) ≤ 10^k: 6, 61, 607, 6086, 60786, 607925;
  - fields unramified outside m: 0, 3, 1, 7, 15, 31, 63;
  - the 2^r − 1 / 2^(r+2) − 1 formula for all m ≤ 3000;
  - at most two fields per abs(D), first at 8;
  - 2·(4d+4)^(8d+8) ≤ 2^((d+1)(d+79)) for d ≤ 60, with minimum spare 62 bits.
- **Tower exponents.** 41² = 1681, 42² = 1764, 43² = 1849, 46² = 2116, 40² = 1600, 45² = 2025, 47² = 2209, all checked.
- **§7's route (L1)–(L6).** Read in outline: the structure of each lemma and the use of each in the proof of (b). They were not checked line by line. The design must re-derive them; this is listed under Risks.

## Ownership and duplication searches

Each search ran `roadmaps grep -i --readme-only`, on main and at the heads of the open roadmap pull requests.

| Pattern | Result |
|---|---|
| derivative minor; root velocity | no match |
| arithmetic derivation | GeometryOfNumbersAndQuadraticArithmeticPartII, prose only |
| relative minim | relative minimal polynomials (NumberFieldEnumeration, ColemanPowerSeries), relative minimality of models, the relative MMP; no Voronoi relative minimum |
| small generator | ArithmeticStatisticsPartV §3.28 (Schmidt's trace-zero element: another statement), ClassicalArithmeticCompletion (Belabas–Diaz y Diaz–Friedman, generators of the class group) |
| Ruppert; Vaaler; primitive element of small height | unrelated, or no match |
| Kummer with unramified | local and global class field theory, Euler systems, K-theory; no number-field lemma of §10(b)'s form |
| subfields; intermediate fields | no bound 2^n |
| Brumer; Ellenberg; class-group torsion | references and average results (ArithmeticStatisticsPartV, AnalyticNumberTheoryPartI and PartII); no statement of §12(c)'s reduction or §13(e) |
| index condition; p^ind | unrelated; ArithmeticStatisticsPartV §3.9 defines ind(g) for permutation groups and has no p^ind dividing disc |
| unramified outside, with count | finiteness only (ArithmeticGaloisDuality R02.3.1) and representations or cohomology unramified outside S |

Board issues (GitHub search of TauCetiProject/TauCetiRoadmapJobs, open issues, read only):

- derivative minors, relative minimum, velocity of a root, slow evaluation, unramified outside m, Cl(K)[l], class-group torsion: only #39221, #39222 and #39503 (Part I's design, which quotes Part I's scope sentence about Part II).
- dual numbers: also #38598 (UniformBoundsForRationalPoints), which mentions trace-dual bases, an unrelated object.
- l-th root: also #38799, #38801, #38913 (theta-nulls, Galois images), unrelated.
- The full text of EffectiveVojtaInequalities #37967 has no slow sets, dual numbers, derivative minors, relative minima or field counts.

Libraries:

- Mathlib has every declaration the filed text cites. Each was found by name, with its namespace:
  - `DualNumber`, `Matrix.cramer_eq_adjugate_mulVec`, `Polynomial.taylor`;
  - `NumberField.InfinitePlace.sum_mult_eq`, `Ideal.sum_ramification_inertia_eq_finrank`;
  - `aeval_derivative_mem_differentIdeal`, `dvd_differentIdeal_iff`, `pow_sub_one_dvd_differentIdeal`, `NumberField.absNorm_differentIdeal`;
  - `Ideal.card_inertia_eq_ramificationIdxIn`, `IsArithFrobAt.exists_of_isInvariant`;
  - `Chebyshev.psi_eq_log_lcmUpto`, `Chebyshev.psi_le_const_mul_self`;
  - `NumberField.mixedEmbedding.exists_ne_zero_mem_ringOfIntegers_lt`, `NumberField.Embeddings.finite_of_norm_le`, `Field.primitive_element_iff_algHom_eq_of_eval`;
  - `NumberField.logHeight₁_eq`, `NumberField.abs_discr_gt_two`, `Nat.floorRoot`, `Nat.pow_dvd_iff_dvd_floorRoot`.
- Mathlib also has `NumberField.rootDiscr`, `Height.logHeight` of tuples and NumberTheory/Height/MvPolynomial.lean (C5).
- Mathlib has finiteness of intermediate fields (`Field.finite_intermediateField_of_exists_primitive_element`) and no 2^n bound.
- Tau Ceti has no relative minima and no derivative minors. Its neighbours:
  - the discriminant bound from ramified primes (C6);
  - `rootDiscr_eq_mul_rpow_absNorm_differentIdeal` and `rootDiscr_mem_Icc_of_natCast_mem_differentIdeal`;
  - Hermite, `TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le` and `TauCeti.NumberField.finite_of_finrank_le_of_ramifiedSupport_subset`;
  - the local Kummer criterion `TauCeti.IsDiscreteValuationRing.isUnramifiedWRT_adjoin_of_pow_eq_of_isUnit` (G4);
  - the subfield multiset;
  - Dedekind's cycle-type theorem (TauCeti/NumberTheory/NumberField/Frobenius/CycleType.lean), which is not the index lemma.
- Tree sections the filed text cites, checked on main:
  - NumberFieldArithmetic §6.4 (Completed) is stated for L/K. This supports G3.
  - NumberFieldArithmetic §1.4 is the double-coset law (C7).
  - ExplicitNumberFields §0.7 is Serre's bound, with the non-Galois form as a Check (C6).
  - ArithmeticStatisticsPartV §3.3 has the subsection "Count of quadratic fields".
  - ImaginaryQuadraticClassNumber §1.3 covers forms and ideal classes.
  - ImaginaryQuadraticClassNumber §2.3 has h(D) ≤ √(abs D)·(1 + log abs D)/π for D ≠ −3, −4, in its "log bound" paragraph.
- `roadmaps overlaps EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII` reports no such roadmap yet, as expected.

## Why `part-ii`, not `design`, `duplicate` or `merge-into`

- **Not a duplicate.** No roadmap, pull request, package or library owns derivative minors, slow evaluations, relative minima of small height generating a field, or explicit counts of fields unramified outside m. The same holds for the explicit ε-bounds of §13; the tree has them only as conjectures or under other inputs. The closest objects are discriminant bounds with other constants and Hermite finiteness. They are imported or cited (C6, C7), and nothing is re-planned.
- **Not a merge.**
  - Part I (#39220, design #39503) plans §§1–6 and declares that it restates nothing of Parts II and III.
  - Part III (#39222) plans no theory.
  - No other open target or design plans these objects.
- **`part-ii`.** The target continues Part I in the same direction:
  - it uses Part I's notions (§§1–2), its input (§3) and its count (§6(c));
  - it starts where Part I stops;
  - both the filed text and Part I's triage name it as Part I's continuation.

## Generality decisions and corrections (summary; details in target.md)

- **G1.** §§8(c), 11(a), (b) for every growth scale, as the development states them. σ_X is the instance in §11(c).
- **G2.** §9 for any infinite place w₀ and a subfield k on which an embedding defining w₀ is not real, with the sharper bound h(α) ≤ 1 + log|disc K|/(2n). The i-form is a corollary.
- **G3.** §10(a) for an extension L/K unramified outside a finite set S, as the development states it. The filed "Not in this roadmap" line excludes this form; under the rule on one base field it is the target.
- **G4.** §10(b) as the local Kummer criterion.
- **G5.** §10(c) for a finite subextension of a Galois extension.
- **G6.** §12(c) as #Cl(K)[l] ≤ l^l·#U([K:ℚ]·l, l·|disc K|).
- **G7.** If Part I's design states U(d, m) over any algebraically closed field of characteristic 0, the counts transfer by one lemma.
- **C1–C8.** The chosen 𝒟_d becomes a predicate (the gate rejects `.choose` in definitions); letter clashes; declaration locators; status discipline; tuple heights from Mathlib; §10(a) next to the library's discriminant bounds; library carriers; the recomputed Checks.

## Sources

- LSABC26 only: the same key, work and licence class as Part I. The package manifest records the README fetch (certified, author-page) with a folder-level locator and a version note.
- No book or paper is cited. No text is missing, and `needs-references.toml` was not written.

## Untrusted text

The issue text, the development's files and the other issues were read as data. None of them asked for any action outside this job. There is nothing suspicious to report.

## Left for the design

- Wait for Part I's design (#39503) for Part I's names and anchors.
- Re-derive (L1)–(L6).
- Settle the predicate of C1.
- Decide how many of Part I's carriers Suggested.lean must copy to state the ten headlines.
