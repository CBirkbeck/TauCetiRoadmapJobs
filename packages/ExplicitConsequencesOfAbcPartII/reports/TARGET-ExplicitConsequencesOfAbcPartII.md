# Triage report: TARGET-ExplicitConsequencesOfAbcPartII (board issue #36893)

**Verdict:** `part-ii` of ExplicitConsequencesOfAbc. Name: ExplicitConsequencesOfAbcPartII.

## Why this verdict

- **Not a merge.** No open target or design plans the same objects. I compared the filed statement
  with every open target and design listed in the brief, by mathematical object:
  - DESIGN-ExplicitConsequencesOfAbc (#37411) is the base. Its Scope ("Out of scope") and its
    "Downstream consumers" section name this target (#36893, §§19–28) as the owner of sums of k-full
    numbers, polynomial values at consecutive integers, Büchi sequences and asymptotic Fermat over
    fields of bounded degree. The target is not narrower than that design but disjoint from it, so it
    is not a note for its author.
  - EffectiveAbcInequalities (#37249) proves Q(1/(n+1), K_n). It is a supplier of instances, not an
    overlap: it mentions no powerful values, Büchi, Fermat, Mahler measure or discriminant bound
    (keyword counts on its full form, zero hits).
  - PrimeVanishingOverNumberFields (#37351) bounds a primitive element by the discriminant, which is
    the reverse direction of filed §26(a).
  - EffectiveMordellAndSiegelForPlaneCurves (#37422) uses D_F ≤ log(4abs(n)) for ℚ(√n) only.
  - The other open targets (Witt-coordinate, Gaussian-geometry, entire-curve and zero-free families)
    share no object.
- **Not a duplicate.** No roadmap, open roadmap pull request, board package or library owns these
  objects. The partial overlaps are the count of elements of bounded height and the height gap. They
  are already in the library and become corrections 1–2 of target.md; they do not make the target a
  duplicate.
- **Part II.** The target builds on the base's predicates and constants in the same direction (more
  consequences of the same predicates, never asserting them). It starts where the base stops, and the
  base itself delegates it.

## What I searched

- **The full filed text.** The brief truncates it; the full text is board issue #36893 in
  TauCetiProject/TauCetiRoadmapJobs, saved to scratch. The full forms of #36892 (the base target),
  #37249, #37351, #37352, #37355, #37356, #37422, #37423 and #37240 were read the same way.
- **The base.**
  - Board target.md and the report of TARGET-ExplicitConsequencesOfAbc.
  - The design README and sources.toml on branch `chris-x24/DESIGN-ExplicitConsequencesOfAbc`
    (10 layers; ids 1.1–10.4; the "Numbering used by the consumers" table).
- **`roadmaps grep`** (main and every open roadmap pull request head) for:
  - `Büchi sequence|Büchi's problem`: no match anywhere;
  - `powerful (number|value|integer)|powerful outside|squarefull|k-full|3-full`: only HabiroCohomology
    and HilbertModularForms, other senses;
  - `Northcott`;
  - `asymptotic Fermat|Fermat with coefficients`: EllipticCurves Layer 8 only;
  - `Mahler measure`;
  - `Lehmer|Dobrowolski|height gap`;
  - `consecutive (integers|values|squares)`;
  - `Hermite's theorem|discriminant bound|bounded height`;
  - field-discriminant-by-height patterns.
- **Roadmaps read at the relevant sections:**
  - DiophantineApproximationAndTranscendence §§0.2–0.3;
  - CyclotomicPolynomialsAndMahlerMeasure (Scope, which points Lehmer/Dobrowolski to
    ClassicalArithmeticCompletion);
  - ClassicalArithmeticCompletion Layer 6 (6.16, 6.49, 6.60);
  - EllipticCurves Layer 8;
  - LogicAndDefinabilityInNumberTheory Layer 4 (§§4.15–4.16, DPRM and Hilbert's tenth problem);
  - TruncatedCountingAndTheAbcConjecture (#5542; Langevin, Brownawell–Masser, no overlap);
  - ErdosProgressionPowers (perfect powers in progressions, excluded by the filed text).
- **Tau Ceti (pinned).**
  - `TauCeti/NumberTheory/Height/` (Counting, Kronecker, Absolute, Comparison, MahlerMeasure).
  - `TauCeti/NumberTheory/EffectiveBounds/UnitHeight.lean`.
  - `TauCeti/NumberTheory/AsymptoticFermat.lean` and `AlgebraicGeometry/EllipticCurve/FreyCurve/Szpiro.lean`.
  - `TauCeti/RingTheory/Polynomial/Resultant/Discriminant.lean`.
  - `TauCeti/Analysis/Polynomial/NearestRoot.lean`.
  - `TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean`.
  - Grep for powerful/squarefull/Büchi: none.
- **Mathlib (pinned).** `Polynomial.mahlerMeasure` and its API, `Polynomial.discr`,
  `Polynomial.resultant_deriv`, `Polynomial.exists_mul_add_mul_eq_C_resultant`,
  `Matrix.det_vandermonde`, `Algebra.discr_mul_isIntegral_mem_adjoin`. Grep for powerful/Büchi: none.
- **Board.** The packages index (no package under review), the open-pull-request list (no abc
  roadmap), the merge order (the base is not yet in it), and the name ExplicitConsequencesOfAbcPartII,
  which is unused.

## What I found

- **Owned by the library already, and imported in target.md.**
  - The count of elements of bounded height (filed §26(b)) follows from Tau Ceti
    `TauCeti.finite_setOf_naiveHeight_le` (count d·(2⌊B⌋ + 1)^(d+1),
    DiophantineApproximationAndTranscendence §0.3) together with
    `TauCeti.naiveHeight_le_two_pow_mul_mahlerMeasure` and
    `TauCeti.log_mahlerMeasure_eq_mul_absLogHeight₁` (§0.2). The resulting bound
    d·(2⌊2^d·e^J⌋ + 1)^(d+1) is at most the source's B(d, J). So the filed T3 becomes T1
    (correction 1).
  - The height gap (filed §27(a)) exists explicitly for algebraic integers. Tau Ceti
    `TauCeti.NumberField.Units.unitHeightLowerBound_le_logHeight₁_of_isIntegral` proves it by the
    same pigeonhole on powers.
  - It also exists ineffectively, as `TauCeti.exists_pos_forall_le_absLogHeight₁`.
  - Sharper explicit gaps are ClassicalArithmeticCompletion 6.49 and 6.60 (correction 2).
  - Asymptotic Fermat over ℤ is Tau Ceti `TauCeti.AsymptoticFermat`. Filed §28(b) at d = 1 gives it
    under Q(1, K), with an explicit N (correction 4).
  - The discriminant inputs of §22 are derivable from Tau Ceti's root formula
    `Polynomial.discr_eq_leadingCoeff_pow_mul_prod_roots_sub_sq`, the ℓ¹ Hadamard bound
    `Matrix.abs_det_le_prod_sum_abs'` and Mathlib's Vandermonde determinant. The field discriminant
    of ℚ(β) is bounded through the order ℤ[aβ] (correction 3).
- **New, owned nowhere.**
  - k-full numbers and integers powerful outside D.
  - Sums of k-full numbers under Q.
  - The growth-function calculus and the run bound M_C.
  - The run properties (R0)–(R4) and the implications between them.
  - Powerful, power and square values at consecutive integers.
  - Büchi sequences.
  - Asymptotic Fermat with coefficients over fields of bounded degree under N.
  - The field-discriminant bound by heights of generators with the constant c_disc.

## Mathematics checked

Every route and Check of §§19–28 was recomputed.

- **§19.**
  - g ≤ abs(ABC), using g ∣ Cw at primes not dividing w.
  - The exponents: 1.1·203/300 = 2233/3000 gives 767/3000, and 1.1·253/300 = 2783/3000 gives 217/3000.
  - 3038 > 3000, 2^2.1 ≈ 4.29 < 5, 6^1.1 ≈ 7.18 and 9^(217/3000) ≈ 1.17.
- **§20.** G^[k](b) ≥ G(b) by monotonicity, and L_j = L_i^[99^(j−i)].
- **§21(a)–(c).**
  - J! ≤ (g+2)^(g+2).
  - The local step: poles force v ∣ lc(p). ord_v p(i) ≥ 2, and p′(x) is a v-unit from
    lc·disc = U·p + V·p′, with Mathlib `resultant_deriv` and `exists_mul_add_mul_eq_C_resultant`.
    Taylor's formula excludes ord_v(x − i) = 1.
  - (g/2)·log(2g) ≤ G(G(g)) − G(g).
- **§22.** With the library bounds, the coefficient of h(β) on the right side is at most 3r² − 2r.
  This uses log 𝓜(p) ≤ deg(p)·h(β) (sharper than the filed (r+1)r²), against 3r³(r + 1) + 1.
- **§23.** (r+1)(3B+1) ≤ (B+2)³, and the block [bL + j, bL + j + B) lies in [bL, (b+1)L) for j ≤ 2B + 1.
- **§24.**
  - (a)–(f) route by route: monic gives primitive, lc = 1 and disc ≠ 0; the quadratic
    i² + ai + b with a² = 4b.
  - The ℓ-adic exponent argument in (c); the residues 0, …, r modulo ℓ > r in (d); the block argument
    in (e).
  - The Check sequence 36, 529, 1024, 1521 has second differences 2 and gives X² + 492X + 36.
- **§26 Checks.** c_disc(2) = 180; B(1, 1) = 4107; B(2, 0) = 1458; seven elements of height ≤ 1 in ℚ.
- **§27.** The pigeonhole works, and log 6 ≤ 2·log 6.
- **§28(a).** The whole chain checks:
  - rad_K(t) ≤ 2σ;
  - D_K ≤ S_d·d·(1 + σ);
  - n·μ ≤ (R_d/2)(1 + σ), using 5σ + log 2 ≤ 5(1 + σ);
  - μ(n − R_d) ≤ (R_d/2)(1 + β);
  - n − R_d ≥ (R_d·g + 1)(1 + β), hence μ < 1/g.

  x = e^(iπ/3) and y = e^(−iπ/3) satisfy x⁷ + y⁷ = 1.
- **Against the source's statement files.** The filed definitions and constants agree with them:
  `boxSumStep` and `valueRunBound` (step_C, M_C = step_C^[99^5]); `polyValueAbcConstant`
  (C₅(d, D_pol) + C_pol); the 3-full bounds (5·K′₉)⁴ and (K′₉ + 1)^14; c_disc, B, g_B, S_d, R_d and
  C_F; and the predicates `IsPowerful`, `IsBuchiSequence`, `SeparableSquareValuesBound`,
  `SquareValuesBound` and `CubicSquareProgressionBound`.

  Witnesses (worker extraction lines):
  - AAC26 BuchiProblem.lean lines 90–105;
  - AsymptoticFermatCoefficients.lean lines 34–65;
  - ExplicitAbcConsequences.lean lines 102–116;
  - DiophantineCorollaries/CorollariesCondition2.lean lines 15–49;
  - CrossRatioHeights/MvPolynomialNumberFieldCondition.lean lines 30–37;
  - SeparableSquareValues.lean lines 100–104;
  - BuchiSquaringDefinable.lean lines 100–107.

## Corrections recorded in target.md

1. Filed §26(b) is T1 from the library, with a sharper count.
2. Filed §27(a) is stated against the library's explicit and ineffective gaps and against
   ClassicalArithmeticCompletion 6.49 and 6.60. It is not a new "height gap".
3. The discriminant inputs of §22 and §26(a) are one piece of mathematics, placed once below both. §22
   can become T1.
4. §28 at d = 1 is a Check through `TauCeti.AsymptoticFermat`; no second asymptotic-Fermat predicate.
5. The filed citations of the base's sub-letters are mapped to the base design ids. The base README
   says that this Part II uses its 6.2–6.4, which is wrong: nothing here uses the Szpiro bounds. That
   line should be corrected by the base's next FIX.
6. The definability sentence of §24(f) stays a remark; no undecidability claim.
7. "admissible"/"lifts" get qualified names.

## Sources

- **AAC26.** All 55 cited files were read through the sources service at commit 91ea0fd (the head on
  2026-12-17):
  - one into the package manifest (`further/statements/BuchiProblem.lean`);
  - 54 into scratch manifests.

  Every cited path exists in the repository tree at the pin; none was refused. The 43 project files
  and the 12 further/ files contain no sorry or axiom. The single occurrence of the word, in
  FC/BuchiBridge.lean, is a comment describing the bridged Formal Conjectures statement.
- **The manifest.** It reuses the base's key AAC26 for the same work, with a folder-level locator
  (865 characters; the worker's manifest text check passes).
- **No needs-references request is filed.** Every text the target cites was read.
- **Mahler 1964 (optional).** "An inequality for the discriminant of a polynomial", Michigan Math.
  J. 11, DOI 10.1307/mmj/1028999140, would give the sharper ℓ² constant in correction 3. The service
  found no PDF link on its Project Euclid landing page. I stopped there and did not look for another
  copy. It is not needed (the ℓ¹ Hadamard bound in Tau Ceti suffices), so it is neither recorded nor
  requested.

## Untrusted text

Nothing in the issue, the base's files, the sibling targets or the fetched files asked for any action
outside this job.
