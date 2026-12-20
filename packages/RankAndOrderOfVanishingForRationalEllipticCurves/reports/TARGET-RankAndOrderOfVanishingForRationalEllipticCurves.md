# Triage report: TARGET-RankAndOrderOfVanishingForRationalEllipticCurves

Verdict: **design**, name kept (`RankAndOrderOfVanishingForRationalEllipticCurves`), no base, no
owner. No text needs to be requested; `needs-references.toml` was not written.

## Inputs read

- The full filing: board issue #40270 in TauCetiProject/TauCetiRoadmapJobs (94 KB). The brief
  truncates it in §5. The truncated part holds §5 (the prime count and the record of the
  collection's own terms), the joints §§6–7, the deduction §§8–10, the record §11, "Not in this
  roadmap", the known sources and the licence paragraph.
- The sibling filing #40269 (TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions), and its
  submitted triage on board branch `chris-x24/TARGET-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions`
  (commit d088fa5d1): `packages/TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions/target.md`,
  its `sources.toml` and its report.
- The submitted design of `TorsorPointsAndPairingIncrementsForTateShafarevichClasses`, for its
  target file and manifest.

## Consolidation (step 0)

The target was compared with every open target and design in the brief, by mathematical object.

- **TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions (#40269).** It shares the source
  collection and the formal notions (L-function, completion, Z(E)). It is the supplier, not an
  overlap. Its triage assigns the rank side explicitly to this target:
  - filed §3(d) (Mod) and §7 (library route, prime count, cells) are "rank side, consumer #40270";
  - its Not-in-scope list names our §4(b), §5 and §6.

  This target cites its filed §§1–3 and plans nothing it owns. That triage maps the filed ids we
  cite to its T-ids: §1(a)–(c) → T1 (the ℚ_p reading is T1(d)), §2(a)–(c) → T2(a)–(c),
  §2(i) → T2(i), §3(a)–(b) → T3(a)–(b). It commits to keeping its Layer 1 numbered §§1–3. The two
  subjects differ: the location of zeros there, the rank identity here. So this is no merge.
- **TorsorPointsAndPairingIncrementsForTateShafarevichClasses (#40266).** It treats finiteness of
  Ш for abelian varieties and elliptic curves. This target excludes Ш altogether: M1 says neither
  of its proofs uses Ш finiteness (OAI26BSD line 534). No shared object, so no merge.
- **The other open targets and designs** are unrelated families: OptimalSubvarieties, Uniform Galois
  images, Theta heights, FourTermDiagonalSums, RationalDistanceSets, BinaryPolynomials,
  UniformBounds, HeightsOfPointedCurves, HeightBounds, EffectiveBombieriLang, EffectiveVojta,
  ArtinHolomorphy, FrobeniusPrimeSum, ZeroFreeContinuation, EffectiveMordell, EffectiveRoth,
  PrimeVanishing, EffectiveAbc, RankDimensionComparison, PrimePowerFiltrationSystems,
  EntireCurves. None states an L-series of an elliptic curve, its order at 1 or the
  Mordell–Weil rank. The board-packages index lists no package under review.

## Duplicate search (step 1)

Searches used `roadmaps grep` (main plus 411 open PR heads), plain grep on main, and grep on the
pinned libraries.

| Pattern or object | Result |
| --- | --- |
| `WeakBirchSwinnertonDyer` in roadmaps | no roadmap cites the Tau Ceti predicate |
| `HasMeromorphicContinuation` | only LFunctions Layer 0 records (Dirichlet and Hecke data), not elliptic |
| `WeakBSD` | EllipticCurvePeriodsAndModularParametrizations §3.7, via BianchiModularForms |
| `pointRank`, `RankCircuits` | nothing relevant |
| order of vanishing vs rank | EllipticCurves §7.3; EllipticCurvePeriodsAndModularParametrizations §§3.4, 3.7; RankZeroOneBSDPartII; GrossZagierAndArithmeticHeightsPartII; RankOneConverse; Iwasawa roadmaps |
| analytic rank at most one | ArithmeticStatisticsPartVI §4.22, "Heegner logarithm and low rank" (the GZK theorem) |
| `toCuspFormGamma0`, `frickeSign` | RankOneConverse (PR #3403), MaassForms; no statement of Mod |
| Tunnell's criterion | no congruent-number owner |
| the name | `roadmaps show` and `grep`: no roadmap, PR or package |

What each hit owns, and why none is this target:

- **EllipticCurves §7.3** (README "7.3 The statement of BSD over ℚ"). It is the statement-only
  milestone. Tau Ceti realises it as `WeierstrassCurve.WeakBirchSwinnertonDyer`:
  - `TauCeti/AlgebraicGeometry/EllipticCurve/BirchSwinnertonDyer/Statement.lean`, structure with
    fields `exists_isContinuationOn` and `analyticOrderAt_eq_finrank`, over ℚ only;
  - built on `LSeries.IsContinuationOn` (`TauCeti/NumberTheory/LSeries/Continuation.lean`), which
    is defined for every a : ℕ → ℂ, with `HasEntireExtension`.

  §7.3 says that proving anything about BSD stays out of its scope. It does not relate its
  predicate to a meromorphic formulation or to the collection's statements.
- **EllipticCurvePeriodsAndModularParametrizations Layer 3** (README "Layer 3: the analytic side of
  Birch–Swinnerton-Dyer, as definitions"), over every number field:
  - §3.2: the Euler product and `LSeries_ne_zero` on Re s > 3/2;
  - §3.3: the continuation `IsContinuation`, on convex domains;
  - §3.4: analytic rank and `analyticRank_congr`;
  - §3.7: the weak and strong BSD statements as statements, with no existence clause.

  §3.7 says rank-0 and rank-1 theorems are not there. It is a second, distinct continuation
  formalism. T3 must relate it too (G2). Its §3.2 owns on main what the filing took from
  TentSums for its §2(a) (G4).
- **EllipticCurveModularity R29.3–R29.6.** These hold the newforms, the coefficient identity,
  summability over every number field ("Elliptic coefficient summability") and the entire
  completed function ("Continuation and the functional equation"). Mod, the collection's weaker
  form with a Mathlib cusp form on Γ₀(N), its prime-power recurrence and a Fricke sign, is stated
  nowhere. T4(b) owns its derivation.
- **RiemannHypothesisStatementsAndConsequences §9.9** (nested under
  RiemannHypothesisForDirichletLFunctions). At K = ℚ it gives θ(x) − x = O(x^σ log² x) under a
  zero-free half-plane, and O(√x log² x) under `RiemannHypothesis`. The uniform constant on
  [1, ∞) is not stated, so T5 is a short corollary that this roadmap may own.
- **GeneralizedRiemannHypothesisFromWindowBounds §5.2.** `riemannHypothesis : RiemannHypothesis`
  is a target of the tree. So P becomes a tree target through T5(b).
- **ArithmeticStatisticsPartVI §4.22** ("Rank-one converse and local five-Selmer labels",
  subsection "Heegner logarithm and low rank"). It owns the forward GZK theorem. RankOneConverse
  ("its low-analytic-rank implication over ℚ … analytic rank 0 or 1 gives the same algebraic
  rank") and RankZeroOneBSDPartII (Summary) both cite it there. It covers analytic rank ≤ 1 only.
  So it is a Check of T6 and T7, not an owner of the general statements.
- **Not found anywhere** in the tree, the open PRs or the board:
  - the meromorphic formulation HM;
  - the internal form RI;
  - the bridge between the formulations;
  - Mod;
  - the uniform P;
  - the two joints;
  - the conditional assembly.

  So the verdict is neither duplicate nor part-ii. EllipticCurves and
  EllipticCurvePeriodsAndModularParametrizations are general foundations that this roadmap does
  not continue in their direction. TentSums is unmerged and has a different subject.

## Library checks (pins: Mathlib 9a422c5b, Tau Ceti f98bd9c3)

Every declaration that the filing or target.md names was found at the pin.

- **Tau Ceti:**
  - `WeierstrassCurve.hasse_bound` (`EllipticCurve/HasseBound.lean`);
  - `cuspFormCharSpaceOneEquiv` (`ModularForms/TrivialNebentypus.lean`);
  - `HeckeRing.GL2.Newform.toCuspFormGamma0` (`ModularForms/AtkinLehner/Sign.lean`);
  - `coe_normalizedFrickeOperatorCusp` (`ModularForms/Fricke/Normalized.lean`);
  - `atkinLehnerNormalizer_weight_two` (`ModularForms/AtkinLehner/Normalizer.lean`);
  - `Newform.normalizedFrickeOperatorCusp_eq_frickeSign_smul` and
    `Newform.frickeSign_eq_one_or_neg_one` (`ModularForms/Newforms/Fricke.lean`);
  - `WeierstrassCurve.Affine.fg_point_of_numberField` (`EllipticCurve/MordellWeil/FinitelyGenerated.lean`);
  - `WeierstrassCurve.Affine.Point.addEquivVariableChange` (`EllipticCurve/Affine/Point/VariableChange.lean`).
- **Mathlib:**
  - `Meromorphic` (`Analysis/Meromorphic/Basic.lean`);
  - `isClopen_setOfPred_meromorphicOrderAt_eq_top` and `AnalyticAt.meromorphicOrderAt_eq`
    (`Analysis/Meromorphic/Order.lean`);
  - `toMeromorphicNFOn` (`Analysis/Meromorphic/NormalForm.lean`);
  - `Set.Countable.isPathConnected_compl_of_one_lt_rank`;
  - `LSeries_analyticOnNhd` (`NumberTheory/LSeries/Deriv.lean`);
  - `LSeries.abscissaOfAbsConv`;
  - `Chebyshev.theta`;
  - `RiemannHypothesis`;
  - `exists_variableChange_isShortNF` (`AlgebraicGeometry/EllipticCurve/NormalForms.lean`).
- `roadmaps resolve` on target.md finds no unresolved roadmap citation and no unresolved Lean
  name. The resolver does not check library names, so those were checked by hand as above.

## Sources and witnesses (worker extraction lines)

All sources were fetched through the sources service from the authors' repository openai/math at
commit 25d68c0, which is the repository head on 2026-12-20, under licence class author-page.

**OAI26BSD (paper.pdf, 896 pages).** Page markers equal the printed pages; verified at pp. 13, 21,
417, 506, 793, 828, 873, 889 and 896. Witnesses:

- Theorem 1.1, line 48.
- Theorems 1.2 and 1.3, lines 55 and 57.
- Use of [36, Corollary 1.4], line 178.
- "Organization of the proof", lines 530–534 (p. 11).
- Theorem 2.8, line 769. Proposition 2.16, line 918. Proposition 3.1, line 1007.
- Elkies citation, line 683 (p. 15). Theorem 6.2 (Sato–Tate), line 17589 (p. 354).
- Theorems 12.1, 13.6, 14.3 and 15.1, lines 38010, 39999, 41653 and 43931.
- Corollaries 16.1, 16.3, 16.5, 16.7 and 16.9, lines 44711, 44734, 44787, 44807 and 44857.
- References [34]–[36], lines 45023–45030.

The filing cited M1 by chapter title only, and the paper.pdf "was not consulted". The PDF numbers
above are added in target.md. The LaTeX source was not used.

**OAI26RHE.** Already cached for TentSums; recorded here for Corollary 1.4 (p. 3).

**OAI26CC.** `BSD.lean`:

- `HasMeromorphicContinuation`, lines 35–36;
- `NumberField.WeakBSD` over every number field K, lines 50–51 (the basis of G1);
- `Rat.weakBSD` with `sorry`, lines 60–61;
- `BSD.json` line 7: the solution module is `OAI.NumberTheory.BSD.WeakBSD`.

**OAI26lib.** 23 library files were read through scratch manifests (one key in the package manifest). The
filing's account was checked against:

- `EllipticRank/Statement.lean` (`pointRank` 24, `localFactor` 33–36, `IsLFunction` 40–42,
  `Upper` 45–50);
- `BSD/Statement.lean` (`MainStatement` 21–26, `Lower` 29–33);
- `BSD/Assembly.lean` 12–18;
- `BSD/WeakBSD.lean`: private `lSeries_eq` 54–62, which takes `RankCircuits.LT.modularity` at
  line 57, confirming the filing's §2 remark; `Rat.weakBSD` 100–108;
- `BSD/RADCOM.lean` 15–30;
- `BSD/RADCOM/HasOrder.lean` 22–29;
- `BSD/RADCOM/ShortBridge.lean` 15–66;
- `BSD/RADCOM/Join/Part24.lean`: `Join.LowerShort` from 26 named terms, 151–179;
  `Join.Lower` 181–185; `Join.MainStatement` 187–191;
- `RankCircuits/XL/Modularity.lean` 20–28;
- `RankCircuits/LT/Coda.lean` 14–15;
- `BSD/RADCOM/Hub/Heavy.lean` 15–16;
- `EllipticRank/Main.lean` 19–22;
- `EllipticRank.lean` 14–15;
- `RankCircuits/Analytic/PNT.lean` (`W` 23, `Effective` 29–30);
- `RankCircuits/Analytic/HW.lean` (`Tests` 22–25, `arithmetic_of_window` 37–53);
- `RankCircuits/Arithmetic.lean` (`RankBound`, `EllipticRH`, `Radial`, `Arithmetic`,
  `CompletionExistence`, 54–80);
- `RankCircuits/Analytic/HW/Radial.lean` (`IsLFunction.unique` 56, `radial_iff_separate` 103,
  `Radial.rankBound` 123, `IsCompletion.zero_iff` 137, `Radial.ellipticRH` 147).

The guide `lean/docs/386.md` says that Lean proves the elliptic Riemann hypothesis "as part of the
rank argument" (line 20). The preprint folder's README (line 9) says the paper uses results of the
symmetric-power and Ш papers.

Not read here: the files the filing cites only as locators for the provenance of the collection's
closed terms:

- `RankCircuits/Analytic/DES/*`, `RankCircuits/Analytic/Zeta/*` and `RankCircuits/Sharp/*`;
- `EllipticRank/Production.lean`, `EllipticRank/Ambient/Fees.lean`, `EllipticRank/Down/*`;
- `BSD/RADCOM/Join/Part01`–`Part06`, `Part15` and `Part23`;
- `BSD/RADCOM/ST/*` and `BSD/RADCOM/C09/*`.

target.md keeps that provenance as a record (T5, T6) attributed to the filing and does not rely on
it. The design should read those files before writing the record sentences in the README.

## Why the verdict, and what changed from the filing

- **design.** The target is a new body of statements with no owner (see the duplicate search). It
  is not a Part II: it continues no existing roadmap in its direction, and its nearest relative,
  TentSums, is an unmerged sibling with a different subject that supplies it.
- **G1.** HM is defined over every number field, because the statement file defines it so.
- **G2: the bridge in general.** This corrects the filing in two ways.
  - The filing's "§3(a) T1 given the summability of R29.6" needs no input. If σ_a(E) = ∞,
    Mathlib's `LSeries` is identically 0 (the series is nowhere absolutely summable), so HM(E)
    fails. Otherwise the identity theorem works on H₀ = {Re s > σ_a} directly.
  - The tree has a third continuation formalism, EllipticCurvePeriodsAndModularParametrizations
    §3.3. The filing did not mention it. T3 relates all three.
- **G3.** P(σ) is stated for every σ ∈ [1/2, 1), matching the hypothesis of RHSC §9.9.
- **G4.** EllipticCurvePeriodsAndModularParametrizations §3.2 is on main and owns the Euler
  product and the nonvanishing. The filing took both from the unmerged TentSums, so they are
  cited from main first.

  An observation for TentSums' design, outside this job: its T1(b) (`HasProd` and nonvanishing
  over every number field) overlaps EllipticCurvePeriodsAndModularParametrizations §3.2. That
  triage does not name §3.2.
- **G5.** The lower bound needs only its joint T7, plus the finiteness of ord from T2(b). The
  nonvanishing clause of the upper bound T8 needs no joint.
- **Checks added.**
  - GZK (ArithmeticStatisticsPartVI §4.22) makes T6(a)(i) and T7 theorems at analytic rank ≤ 1.
  - T6(a)(ii) is Z(E), the conclusion of TentSums T6. TentSums T7(d) shows it equivalent, given
    modularity, to that roadmap's joint. So the arithmetic conjunction contains the Riemann
    hypothesis for L(E, s). The README must say this next to T6.

## Untrusted text

Nothing in the issue, the sibling files, the fetched manuscript, the statement file, the library
files, the guide or the preprint README asked for any action. No suspicious passage was found.

## Deliverables

- `packages/RankAndOrderOfVanishingForRationalEllipticCurves/target.md`
- `packages/RankAndOrderOfVanishingForRationalEllipticCurves/sources.toml` (four keys: OAI26BSD,
  OAI26RHE, OAI26lib, OAI26CC; `sources check`: 0 problems)
- this report

The worker's checks `lanes.target.triage_problems`, `board.file_problems` and
`gates.manifest_text_problems` all return no problems.
