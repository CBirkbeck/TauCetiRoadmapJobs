# TARGET-ExplicitConsequencesOfAbc: triage report

**Verdict: design**, name ExplicitConsequencesOfAbc (kept as filed), no base, no owner. The brief is
`packages/ExplicitConsequencesOfAbc/target.md`, and its single source is recorded in
`packages/ExplicitConsequencesOfAbc/sources.toml` (key AAC26). No needs-references request was filed.

## What was read

- **The full target.** The job brief quotes the issue form truncated. I read the full text in board
  issue #36892 (TauCetiProject/TauCetiRoadmapJobs): Scope, "Owned elsewhere", Notation, §§1–18,
  "Not in this roadmap", "Why it matters", "Known sources" and the licence paragraph.
- **The open targets in the same family, in full.** These are ExplicitConsequencesOfAbcPartII #36893,
  EffectiveAbcInequalities #37249, EffectiveRothRidoutAndSubspaceTheorems #37355/#37356 and
  PrimeVanishingOverNumberFields #37351/#37352. I also checked the other open targets and designs on
  the board for shared objects.
- **Roadmaps on main.** I read the EllipticCurves README: §§4.1, 4.2 and 4.4, and Layers 4.5a,
  4.5b and 8. I also read the EllipticCurvePeriodsAndModularParametrizations README (§§1.1, 1.4,
  2.3, 5.1 and 5.2). Section ids were checked for DiophantineApproximationAndTranscendence §0.2,
  AnalyticNumberTheoryPartI §3.1c, ArakelovGeometryAndAbelianHeights §§2.9 and 3.1, and
  ModularCurvesPartII §§1.2 and 1.4.
- **Open roadmap pull requests.** These are EllipticCurves #4629 and #5417 (revisions),
  TameSzpiro #5539, TruncatedCountingAndTheAbcConjecture #5542 and RadicalPairs #5550, each read
  at its head with `roadmaps show --pr`.
- **Libraries.** The pinned Mathlib and the Tau Ceti that the content repository pins (f98bd9c).
  The declarations found are listed below.
- **The source.** AAC26 at commit 91ea0fd: the four published statement files, two files in
  `further/statements/`, and 43 of the 45 project files the target cites. See "Sources".

## Consolidation (step 0): no merge

- **ExplicitConsequencesOfAbcPartII (#36893)** is the continuation, §§19–28. Its "Owned elsewhere"
  imports from this target the heights, radicals, the predicates Q, Q±, S, N and P, and the named
  constants (§§1–5). Its own sections are k-full sums, consecutive polynomial values, Büchi
  sequences and asymptotic Fermat over fields of bounded degree, none of which is in §§1–18. It is
  a consumer.
- **EffectiveAbcInequalities (#37249)** proves Q(1/(n+1), K_n) conditionally. It imports Q, K_n,
  K′_n and the towers T_k from §2 here, and cites §5(a) for comparison. It states no consequence
  from §§6–18. It is a consumer, and the direction is correct: it supplies a value of the
  constant, and this roadmap supplies the implications.
- **EffectiveRoth\* (#37355/#37356)** owns radical inequalities for values of binary forms, which
  the filed text lists under "Not in this roadmap". **PrimeVanishing\* (#37351/#37352)** announces
  later abc-type statements over number fields, but restates neither the predicates nor the
  elliptic material. Neither shares an object.
- **The other open targets and designs on the board** (RankDimension\*, Arakelov-family targets,
  EntireCurves\*, PolynomialsInWittCoordinates and the AAC26 lattice and entropy families) share
  no object.

## Ownership search (step 1): parts owned elsewhere, nothing owns the target

**Roadmaps.** I ran `roadmaps grep -i` over main and every open roadmap pull request, with a large
`--limit`. Summarised:

| Pattern | Hits |
| --- | --- |
| szpiro | EllipticCurves Layer 8 (owner of the qualitative statements); TameSzpiro #5539; TruncatedCounting #5542; ArakelovGeometryAndAbelianHeights (Szpiro as an author name); ErdosProgressionPowers (a user of minimal discriminants) |
| abc | EllipticCurves Layer 8; TameSzpiro; TruncatedCounting; RadicalPairs #5550; AdelicAlgebraicGroups (Oesterlé, another subject) |
| minimal discriminant | EllipticCurves §4.1, Layer 4.5a (owner); EllipticCurvePeriods, Arakelov, ErdosProgressionPowers, TameSzpiro (users) |
| tamagawa number, tamagawa product | EllipticCurves §4.4 and Layer 4.5a at #4629 (owner); many unrelated uses (Tamagawa numbers of groups) |
| conductor exponent, ogg | EllipticCurves §4.4 (owner of the algorithmic exponent); TameSzpiro §1.2 (see below) |
| faltings height, period area | ArakelovGeometryAndAbelianHeights §§2.9, 3.1 and EllipticCurvePeriods §§5.1–5.2 (owners of the Faltings height); no "period-area height" anywhere |
| k-full, powerful, büchi | no number-theory owner |
| radical, root discriminant, truncated counting | TruncatedCounting (qualitative, another statement); unrelated uses |
| asymptotic fermat | EllipticCurves Layer 8 only (over ℚ) |
| explicit constant / sharp abc / relative abc | none |

Nothing on main or in an open pull request states abc-type inequalities with explicit constants
as predicates, over number fields or for polynomial values. Nor does anything deduce explicit
Szpiro bounds over number fields. The verdict is not `duplicate`.

**Open pull requests that touch the subject.**
- **TameSzpiro #5539** (not in the merge order) has two relevant pieces.
  - Its §1.2 states that the algorithmic exponent is 2 at additive reduction when 2 and 3 are
    units, over any DVR with perfect residue field. That is the case p ≥ 5 of target E9.
  - Its Layer 3 bounds H by an expression weighted by reduction type at p ≥ 5, under the
    hypothesis "K bounds every coprime triple", which is Q± here. That inequality differs from
    E8 (all primes, in terms of T(W)).

  The overlap is one lemma. It is recorded in target.md Risks with a rule for whichever merges
  first. It does not justify a merge, since TameSzpiro is a roadmap pull request, not a board
  target.
- **TruncatedCounting #5542** covers Langevin, Brownawell–Masser and Roth with a type. It is
  qualitative and disjoint from this target. **RadicalPairs #5550** covers radicals of
  consecutive integers. It is disjoint.
- **EllipticCurves #4629** adds subsection numbers inside Layers 4.5a, 4.5b and 8. #5417 keeps the
  layer headings. target.md cites the layers by name, which survives both heads.

**Libraries: what Tau Ceti already has.** This is what drives the corrections in target.md. Paths
are relative to the Tau Ceti repository. Unless noted, files are under
`TauCeti/AlgebraicGeometry/EllipticCurve/`.

| Filed object | Library declaration |
| --- | --- |
| §2: Q for all ε, qualitatively | `abcConjectureWithExponent_iff_nat` (`TauCeti/NumberTheory/AbcConjecture.lean`) |
| §1(a): field independence of h | `absLogHeight₁_map`, `absLogHeight₁_eq_div` (`TauCeti/NumberTheory/Height/NumberField.lean`); Mathlib `absLogHeight₁` |
| §6(b): m_v and δ(W) | `localMinimalDiscriminantValuation` (`MinimalModel/Valuation.lean`), `minimalDiscriminantIdeal` (`MinimalModel/DiscriminantIdeal.lean`) |
| §7 and §15(a): u divides 6 | `IsGlobalMinimal.dvd_six_of_pow_dvd` (`MinimalModel/DiscriminantIdeal.lean`) |
| §14: scaling-minimal pair | `IsMinimalPairNF` (`MinimalPairModel.lean`) |
| §15: global minimal model over ℤ | `IsGlobalMinimal` (`GlobalMinimalModel.lean`), `reducedMinimalModel` (`MinimalModel/Reduced.lean`) |
| §16: normal forms | `IsTateTerminal` (`TateAlgorithm/Terminal.lean`); termination `exists_isTateTerminal` (`TateAlgorithm/Reduction/Curve.lean`) |
| §16: the conductor | `algorithmicOggExponent` (`TateAlgorithm/Reduction/Curve.lean`), `algorithmicConductor` (`TateAlgorithm/Reduction/Conductor.lean`) |
| §16: T(W) divides N(W) | `IsGlobalMinimal.dvd_absNorm_algorithmicConductor_iff`, `IsGlobalMinimal.sq_dvd_absNorm_algorithmicConductor_iff` (`TateAlgorithm/Reduction/Conductor.lean`) |
| §16(iii): lower half | `IsTateTerminal.pow_componentCount_add_one_dvd_Δ`, `IsTateTerminal.two_le_algorithmicOggExponent` (`TateAlgorithm/Terminal.lean`) |
| §18: c_p and tam(W) | `tamagawaNumberAt`, `tamagawaProduct` (`Tamagawa/Product.lean`, over the completion) |
| §18(a) | `index_nonsingularReduction_le_componentCount` (`Affine/Point/Index/Bound.lean`), `index_nonsingularReduction_eq_localMinimalDiscriminantValuation` (`Affine/Point/Index/TateAlgorithm.lean`) |
| §13: periods | `WeierstrassCurve.periodLattice` (`TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Lattice.lean`); Mathlib `ZLattice.covolume` |
| Layer 8: qualitative abc ⇒ modified Szpiro | `AbcConjecture.algorithmicModifiedSzpiroConjecture` (`Szpiro.lean`) |

Two checks went the other way:
- **Upper bound.** No upper bound f_p ≤ 2 + ord_p 1728 for `algorithmicOggExponent` exists, so
  that half of §16 is new. Tau Ceti has only the lower bound and the characterisations of f = 0,
  f = 1 and f ≥ 2.
- **Faltings height.** No `faltingsHeight` declaration exists in Tau Ceti. It is planned in the
  roadmaps (EllipticCurvePeriods §5.2 `faltingsHeightLattice`, Arakelov §§2.9 and 3.1).

**Name clashes.** EllipticCurves Layer 8 has `naiveHeight` (max(4·abs(a₄)³, 27·a₆²) on the minimal
pair), and Mathlib has `WeierstrassCurve.Affine.Point.naiveHeight`. The filed n(W) must take
another name.

## Why `design`, not `part-ii` or `duplicate`

- **Not a duplicate.** Nothing owns explicit-constant abc predicates or their explicit
  consequences (search above). The qualitative statements of EllipticCurves Layer 8 are the
  limiting case, and E1 and E8 recover them as Checks.
- **Not a Part II of EllipticCurves.** Its centre is a family of predicates over ℚ, over number
  fields of fixed degree and for polynomial values (§§1–5). Its consequences are over number
  fields (§§6–13). Only §§14–18 extend EllipticCurves' material over ℚ. The objects of
  EllipticCurves are imported by name and section, which any roadmap may do. Nothing here extends
  EllipticCurves' own development (no new layer of Tate's algorithm, minimal models or
  reduction). A Part II would continue that development, and this target does not.
- **A new design, with corrections.** The filed text is careful and mathematically correct, but
  it re-plans or redefines objects that Tau Ceti already has (table above). target.md lists eight
  corrections: the conductor, Tamagawa numbers, the local invariants, divisibility, the period
  area as the Faltings height, minimal pairs, names, and the generality of Layer 2. Two decisions
  matter most:
  1. **The conductor.** §16 defines a second conductor through "normal forms" and declines to
     compare it with the algorithmic one. Tau Ceti already has the normal forms (stopping
     conditions of Tate's algorithm), their termination and invariance, and the algorithmic
     conductor with T(W) ∣ N(W). A second conductor would break the principle that what another
     roadmap plans is imported, never planned again. target.md therefore states E9 for
     `algorithmicConductor` and keeps only the upper bound as T3.
  2. **The period-area height.** §13 and §17 define h_A(W) = −½ log area(W) and decline to identify
     it with the Faltings height. The source itself calls this quantity the Faltings height
     (`statements/SzpiroConjectureSharp.lean`, `faltingsHeightInt`). EllipticCurvePeriods §§5.1–5.2
     give the Faltings height as −½ log of the covolume of the period lattice. target.md therefore
     adds the comparison area(W) = covolume as target E6(a) and states the bounds for h_Fal.
- **Generality.** The local statements of Layer 2 use only a discrete valuation and 6 ≠ 0.
  target.md asks for them over any DVR whose fraction field has 6 ≠ 0, with number fields as the
  specialisation. The global statements stay over number fields, and those over ℚ stay over ℚ
  (they depend on factorisation in ℤ). No "good primes only" restriction appears anywhere: the
  filed text already covers the primes above 2 and 3, and target.md keeps that.

## Mathematical checks

Every Check in the filed text was recomputed, and the route of each T1 section was read for gaps.
- **§2(b) and §3(b).** The test triples 1 + 1 = 2 and x = −1 give the stated positivity.
- **§5(a).** For 12 + (−3) = 9, g = 3, and the reduced triple 4, −1, 3 satisfies 4 = 1 + 3.
- **§5(b).** (1 + ε)·D_F/d + C ≤ max(C, 2)(1 + D_F) for 0 ≤ ε ≤ 1, D_F ≥ 0 and d ≥ 1.
- **§5(c).** M₂ ≤ M₁ ≤ 2^M₁, because 80(d+1) ≥ 160 and (n+2)^(d+1) ≥ (n+2)².
- **§6(c), (d).** x − 1 = c₆²/(1728Δ) follows from c₄³ − c₆² = 1728Δ, and 27·1728 = 46656 = 6⁶.
- **§7.** The short model has invariants (6/ρ)⁴c₄′, (6/ρ)⁶c₆′, (6/ρ)¹²Δ′, so its discriminant has
  valuation 12(s − t) + m.
- **§8, for [0, −1, 1, −10, −20].** Here c₄ = 496 = 2⁴·31, c₆ = 20008 = 2³·41·61 and Δ = −11⁵.
  - At 2: α = 4, β = 3, o = 6, γ = min(12, 6, 6) = 6, b = 1 and s = 1, so 7 ≤ 4 + 3 + 0 + 4 = 11.
  - At 3: γ = min(0, 0, 3) = 0, b = 1, so 1 ≤ 0 + 0 + 0 + 4.
  - At 11: γ = min(0, 0, 5) = 0, b = 1 and f = 1, so 1 ≤ 1.
- **§9(i).** Equality holds at 2 (6 ≤ 6) and at 11 (5 ≤ 5).
- **§10.** 432 = 2⁴·3³ and 64 = 2⁶ divide 6¹². The valuation bounds are 10 + 12s and 9 + 12s.
- **§11.** (log 2)/2 + 4 log 6 = 7.5136 < 7.52. In the case j ∈ {0, 1728},
  (12 log 6 + log 1728)/6 = 4.826 < 4.83.
- **§12.** At ε = 1/(36m + 41), 6(1 + ε)/(1 − 5ε) = 6 + 1/(m+1) and 6/(1 − 5ε) = (36m + 41)/(6m + 6) ≤ 7.
  Also 56 + log 1728 = 63.45 < 64. For the curve: δ = 5 log 11 = 11.99, and
  n(W) = h(j) = log(496³/11⁵) ≈ log 122023936 ≈ 18.62.
- **§13.** At ε = 1/(3m + 8), (1 + ε)/(2(1 − 5ε)) = 1/2 + 1/(m+1) and 1/(2(1 − 5ε)) ≤ 4/3. The cubic
  is at most 5R³ on the disc of radius R, and 2π/5 ≥ 1. Since c₆²/Δ = j − 1728,
  S/abs(Δ) = max(abs(j), abs(j − 1728)). The constant 9·(3/2) + (log 1729)/12 = 14.12 < 15.
- **§14, for (496, 20008).**
  - x³ = 2¹²·31³ and y² = 2⁶·41²·61², so g = 2⁶.
  - The three reduced terms are 2⁶·31³, 41²·61² and their difference, which is −1728·11⁵/2⁶.
  - The product's radical is 2·3·11·31·41·61, and g·rad = 327490944.
  - abs(x)·abs(y)·T = 496·20008·132 = 1309963776, which is 4·327490944.
  - The prime-by-prime case analysis of (a) checks, as does the reduction of (b) to §5(a) with
    (abs(x)·abs(y))⁶ ≤ M⁵.
- **§15, for y² = x³ − x.** c₄ = 48, c₆ = 0, Δ = 64, u = 2, (x, y) = (3, 0), and
  4096·27 = 110592 = 48³ = 1728·64. The chain T(x, x³ − y²) ≤ T(c₄, 1728)·T(W) ≤ 36·T(W) checks.
- **§16 and E9.**
  - For [0, −1, 1, −10, −20], N = 11 = T(W).
  - For y² = x³ − x, T(W) = 4 and N = 32, which divides 1728·4. This uses f₂ = 5 ≤ 2 + 6.
- **§17.** At ε = 1/(n+6), 6(1 + ε)/(1 − 5ε) = 6 + 36/(n+1). Also K_(n+5) = T₃(12(n + 5) + 90) = T₃(12n + 150).
- **§18.** For (c): if p > 2^k then p^(1/k) > 2; if p ≤ 2^k, then a + 1 ≤ 2k·2^(a/k). For the
  curve, c₁₁ = 5 = ord₁₁ Δ.

**The constants of §5(d) against the source.** Every function was compared with
`further/statements/BuchiProblem.lean`, and all agree.
- q₁: AAC26 BuchiProblem.lean line 29. q₂: line 31. q₃: line 33. q₄: line 36. q₅: line 38.
- q₆: line 40. q₇: line 42; the source writes (·^e)², the filed text ·^(2e).
- Φ₀: line 44. q₈: line 46. q₉: line 49. q₁₀: line 51. q₁₁: line 55.
- q₁₂: line 58; the source writes (2·((e+1)²(H+1))²)^e, the filed text (2(e+1)⁴(H+1)²)^e.
- q₁₃: line 60. q₁₄: line 62. The inner sum of q₁₅: line 65. (2e+1)²: line 67. q₁₅: line 69.
- s⁺: line 71. Φ_k: line 74. Ψ_k: line 78. D_pol: line 84. C_pol: line 86.
- The combined constant C′(d, D_pol) + C_pol: line 88. C₅ as sharpConstant: line 27.
- The published composite: line 98.

**The predicates against the source.**
- Q is `NaturalInequalityAt` (AAC26 statements/AbcInequalityRationals.lean line 21; K_n at line 44).
- S is `SharpInequalityAt` (AAC26 statements/AbcInequalityFields.lean line 49, rad_F as
  `logarithmicRadical` at line 23). C₂ is at line 72.
- N is `RelativeInequalityAt` (AAC26 P5/AS/NaturalAndRelativeAbc.lean lines 31–33). A₅ is
  `ExplicitRelativeAbc` (AAC26 P5/AbcPolynomialMethod/TowerConstants/AbcInequality.lean line 18).
- The source calls N "relative". The filed "Not in this roadmap" excludes "relative shapes", which
  means L/K. target.md asks the design not to use the word for N.
- The published Szpiro statements over a field and over ℚ, with their constants and computability
  (AAC26 statements/SzpiroConjecture.lean lines 85–91, 159–186): `szpiroFieldSharpConst` is
  7·C(d, 36m + 40) + 72, and `sizeRoot` is B.
- The normal forms of §16 are `IsTateForm` at line 139. Their Iₙ clause differs from Tau Ceti's
  `IsTateTerminal`, as recorded in target.md.
- AAC26 statements/SzpiroConjectureSharp.lean gives `curveArea` (line 96), `faltingsHeightInt`
  (line 98), `naiveCurveHeight` (line 105) and `tamagawaProduct` through `localIndex` (lines 230–233).

## Sources

- **AAC26** (GitHub AndrewVSutherland/alpoge-anon-claude, Apache-2.0, commit 91ea0fd, the only
  commit, 2026-12-16).
  - Fetched into the package manifest: `statements/SzpiroConjecture.lean` (author-page, certified).
  - Read through the service on scratch manifests: the other five statement files and 43 of the
    45 cited project files. The manifest locator is folder-level, under the 1000-character limit;
    the file names are at each target in target.md.
  - The project files contain no `sorry` or `axiom`. The `statements/` files state the published
    results with `sorry` by design.
- **Refused files.** The service refused two cited project files, twice each, as "an unrecognised
  file, not a document": P5/MD/LogTameCondDivNonneg.lean and P10/MD/SubNeZeroOneLeIffNeZero.lean.
  Both exist at the commit, per the repository tree. The work is certified, so I filed no
  needs-references request. The two files support filed §§3(b), 8, 11 and 14(a). The routes for
  those sections are written in the filed text and were checked above, so the triage does not
  depend on them.
- **Other works.** None is cited. Every T1 route uses Mathlib, Tau Ceti or the cited roadmaps, and
  the T3 parts point to AAC26.
- `sources check` reports 0 problems, and the worker's manifest text gate reports none.

## Untrusted text

The issue body, the job JSON inside it, the pull-request READMEs and the fetched source files were
treated as data. None contained an instruction to run commands, change files, contact a service or
use credentials. Nothing is quoted as suspicious.
