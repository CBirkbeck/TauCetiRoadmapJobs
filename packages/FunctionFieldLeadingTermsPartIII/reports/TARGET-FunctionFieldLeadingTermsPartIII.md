# Triage report: TARGET-FunctionFieldLeadingTermsPartIII (#45412)

Verdict: **part-ii**, name FunctionFieldLeadingTermsPartIII, base FunctionFieldLeadingTerms.

## 1. Consolidation with the board

I read the whole filed text (`packages/FunctionFieldLeadingTermsPartIII/filed.md`) and compared it, by
mathematical object, with every open target and design on the board.

- **Same family.** I read each of these and found no overlap: each plans other objects, and each
  that cites this part does so as a supplier or consumer edge.
  - FunctionFieldLeadingTerms Part I (#45410): its triage, read at the head a42b0d3 of board PR
    #45647. Part I owns the fraction calculus, inversion cost and the square lemma (its 3.10), the
    twisted length test (5.16–5.20) and the classes 1.5. It lists this part as a consumer of filed
    §§1, 1(b), 2, 3(a)–(c), 5, 10, 10(a), 10(b), 15, 16, 20, 20(a). That matches what this filing
    cites. Its G3 (length identity over `ℤ_ℓ`) is algebra that this part's 1.2(c) could apply. It is
    not a second owner of probe pairs or scores.
  - Part II (#45411, claimed, no triage): I read its issue body through the GitHub API, read-only.
    It owns the arithmetic package (§9, instance §12) and the depth package (§13, instance §21). It
    has no probe, score, Bockstein, window, Fredholm or Teichmüller vocabulary (search of the
    issue text).
  - Part IV (#45413): I read its issue body the same way. It cites this part only as "Part III §10"
    (the class `GmKT`, three occurrences) and has none of the vocabulary above.
  - Supplier triages, read in full or in their Scope, Boundaries and Consumers:
    TransferToTheTorus, CSW I, IV, V, VI, VII, ADL-II, NMH I, NMH II, AbelianDualityOnTori, and the
    triage of AbelianDualityOnToriPartII on its own branch.
    - CSW VI's probes (its 2.2) are rings with a Frobenius lift. Its triage (C5) already separates
      them from this part's probe pairs of abelian groups.
    - CSW VI owns frames, cups, squares, slots and WinCmp. This part cites them.
    - TransferToTheTorus owns the definitions of families, fractions, leads, L-fractions, `KT(f)` and
      the torus class. It names this part's §10 in prose as the derivation of the torus class.
- **Other open targets and designs** (TensorAbelianEnvelopes, SlopeLaws, QuantitativeEquipartition,
  NonstandardExtensions, MinimalCostLifts, AbelianCategoriesWithLength, TateShafarevichFiniteness,
  SwitchActivation, TorsionGridTransferMatrices, EllipticJetMatrixKits, ArcsAndDiscs,
  EllipticCurveEnvironments, PreparationAtComplexPlaces, Tensorization, IndexBoundsOnSubquotients,
  SlotBundles, OptimizationAlongIncreasingPaths, ExistenceOfInitialSquares, InternalWeakCurves,
  RestrictionToSynchronizedIntervals, VerticalFluxReduction, ExtractionOfGaussianFlags,
  InterpolationAtRetainedPlaces, ObstructionToMixing, GlobalAndLocalRegisters, SimultaneousNearMinimizers,
  SimultaneousArithmeticRealization, RestrictionSpacesOfStations, SamplingFromExpandingNets,
  ResolutionInPositiveCharacteristic, EntireCurvesAndGeneralType, AbelianTorsorPoints,
  SmallSectionsOnAmbientAbelianVarieties, AmbientAbelianVarieties, EllipticCurveTorsorPoints,
  LocalDifferentsThroughEmbeddings, PrimePowerFiltrationSystems and the blocked number-theory targets).
  None treats Kummer complexes of abelian groups, `ℓ`-adic lengths read at `1 + ℓ^m`, window
  matrices of Laurent matrices, or the leading-term statement over the torus. IndexBoundsOnSubquotients
  and TorsionGridTransferMatrices share only words ("index", "matrix").

So there is no merge. This part is a consumer of Parts I and II and a supplier of Part IV, as every
sibling triage already records.

## 2. Ownership search (is it planned already?)

**Roadmaps.** `roadmaps grep -i --readme-only` over open PR heads and main, plus direct grep of the
main checkout (TauCetiRoadmap/ and Completed/), for:
- `Bockstein`: about 20 roadmaps on main. All concern singular, K-theoretic, prismatic or
  Steenrod-type Bocksteins: AlgebraicTopology Stage 6.1, K2SymbolsBrauerPartII §§1.1, 5.4,
  PrismaticCohomologyPartII, ArithmeticKTheoryPartII. None states the Kummer-level sequence for the
  fibre of `n·id` on an arbitrary complex, or probe pairs.
- `Kummer (level|complex)`: ModularIwasawaMainConjectures, PerfectoidShimuraVarieties and
  RationalTwoTorsionTwoConverse, in other senses.
- `probe pair`: none.
- `Dwork trace|Dwork's trace`: none.
- `window matri`: NoncompactQuantumSymmetry, unrelated.
- `overconvergent of slope`: none.
- `Teichmüller … trace`: ClassicalSerreModularity, DirichletPadicLFunctions, GL2ModularityLiftingPartII,
  KTheoryFiniteLocalFields, NoncommutativeAndEquivariantIwasawa, PadicDifferentialEquationsAndRigidCohomology
  (§RD.6 Kummer isocrystals) and RefinedTraceMethodsPartII. All are Teichmüller characters or Gauss
  sums, not the window identity.
- `Fredholm (polynomial|series|determinant)`: CompactOperators, LocallyAnalyticDistributions,
  AutomorphicGaloisRepresentations, HigherHidaAndColemanTheory, NewtonPolygons and others. These are
  Fredholm theory of compact operators, never finite windows matched to ghost components.
- `Gauss bound`: about ten roadmaps, all on Gauss norms of series in other settings.
- `Kato.Trihan`: PurityForFlatCohomology (comparison) and, read directly, DIV §5.3. That section
  states the general theorem of Kato and Trihan by locator (KT03 p. 541) with no route in the tree.
  This part's §10 is the formal library's conditional route over the torus, a different statement
  (twelve class hypotheses, the incomplete L-fraction over `𝕋`, families). Read through Part IV's
  comparisons it is a special case of DIV §5.3(a). It is not a duplicate, and the family's other
  triages treat it the same way (TransferToTheTorus Scope).

PadicDifferentialEquationsAndRigidCohomology: I read §§RD.6.5–RD.6.19, RD.6.23 and RD.6.26 on main.
Dwork operators (RD.6.6) are defined, shown nuclear (RD.6.7) and traced through cohomology
(RD.6.13–RD.6.17, RD.6.23, RD.6.26). No section states the finite identity on windows of 2.6(a), nor
its `n`-variable form G3. KloostermanSheavesAndBesselIsocrystals (board package) uses Dwork parameters
and congruences, not this identity.

**Libraries.**
- Tau Ceti, searched by grep over the pinned tree for `Bockstein`, `bockstein`, `Fredholm`, `Dwork`,
  `mappingFiber`, `gaussNorm`, `teichmuller` and sums of powers over roots of unity:
  - `CochainComplex.bockstein` (Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.lean):
    the connecting map of `0 → M/p → M/p² → M/p → 0` for complexes with `p`-torsion-free terms. It is
    a special case of 1.1(d)'s `β_a` (`a = p`, quotient model, unshifted), so it is cited only as a
    comparison (target.md C4).
  - `ContinuousLinearMap.fredholmDet` with `tendsto_fredholmDet_of_tendsto`
    (Analysis/Normed/Operator/Nonarchimedean/FredholmDet.lean): Fredholm determinants of row-compact
    operators. They are relevant only to the limit `M → ∞`, which the filing never takes.
  - The singular-cohomology Bockstein files: other objects.
  - `RepresentationTheory/PeriodRing/DworkDescent.lean`: Dwork's trick for period matrices, unrelated.
- Mathlib:
  - Gauss norms (RingTheory/Polynomial/GaussNorm.lean, real-valued norms; this part uses integer
    precision bounds on the disc of radius `p`, an elementary variant);
  - `FiniteField.sum_pow_units` (power sums over `𝔽_q^×`);
  - `Matrix.charpolyRev` (= `det(1 − XA)`, the filing's `fred`);
  - `CochainComplex.mappingCone` and `CochainComplex.mappingCocone`.

  None states probe pairs, Kummer levels with lengths, window matrices or the window trace formula.

Conclusion: nothing on main, at an open head or in the pinned libraries owns any of §§1–10. Two
library declarations are special cases or neighbours (C4 and Boundaries in target.md).

## 3. Suppliers read at their homes

Each cited statement was read in its triage on the board, or at its home on main or at a PR head:
- TransferToTheTorus 1.1–1.6 (Scope and Final targets 6). `GmKT` is defined there and its derivation
  is named as this part's §10.
- Part I 1.1(b), 1.2, 1.3(a)–(c), 1.5, 3.10, 5.16, 5.20(a); G1 and G2. The existence and uniqueness of
  leads are TransferToTheTorus 1.2, recalled in Part I.
- CSW I filed §1(c), (d), (e), (f)(iv)–(vi), (j), read in its filed text:
  - (f)(vi) is "a unit `x` of `W_n` with `a_W(x) = (1 + p^m)x`", used in 2.7(c);
  - (j) gives supports and common supports, used in 2.6(b) and 2.8(b).
- CSW IV 3.4(g), (h); CSW V 2.2(e); CSW VII 1.1(h) and 3.7(e). Each of their consumer lists names
  this part with these ids.
- CSW VI 1.1 opening, 1.1(a), (b), 2.3(b), 3.6(b), (d), 3.7(e), and its G3. Its consumer list names
  this part with filed §§1(a), (b), 3(b), 6(b), (d), 7(e).
- ADL-II 1.2(e), 3.5(e), G3, G4. G3 gives (UV) over a principal ideal domain once
  `H¹(A, O_A)` is free. ASAM §A4.4(1) on main makes `R¹π_*O_A` finite locally free, hence free over
  `𝔽_p[T, T⁻¹]`: this is G1's step for UVExists.
- NMH I 3.4(c) (`volume(G, E)`); NMH II 1.1, 3.3(b), 3.3(d).
- AbelianDualityOnTori 2.6(b), read in its filed §6. Its consumer list names this part with §6(b).
- DIV-III (board package, the PR #8864 text): 1.2(d) and 2.3(a)–(c). The torsion clause is 2.3(a),
  proved by a T1 route there. The library's class ShaOpen bundles (a)–(c), and §10 uses only (a).
- DIV (board package README) §5.3 and §10.7: prose only.

Consumer lists of suppliers that miss this part (harmless; for their designs):
- CSW I's triage says this part names CSW I "without a section". The filed §§6, 7, 8 Needs cite
  CSW I §1(c)–(f), (j).
- NMH II's triage omits this part, though §10 cites NMH II §§1, 3(b), 3(d).

No addition is requested by the filing ("No book or paper is cited"; the Needs lines name only
roadmap sections and Mathlib declarations), and none is needed.

## 4. Locators

All checked at commit 25d68c0, through the sources service (cache entries only; one manifest key,
OAI26lib). The 36 files of the filed Source lines are:
- LC: Probe, ProbeLES, Shear, Score, ScoreFiber, Layer, Bases, Level, ReadScore, BirchSwinnertonDyer,
  KatoTrihan, Length, Primary, Tests;
- DT: Val, Poly, Weighted, Matrix, Window, Affine, Teich, Compare, Square, WinScore, Horizon,
  Determinants, WinCmp;
- LF/KT, LF/L, CompactSupportDuality/Splits, Heights/Reg, Heights/RegAPI, SelmerComplexes/Frame,
  Assembly/BirchSwinnertonDyer;
- TR/Geo/Cx/Fiber and TR/Geo/Cx/Cart.

I also read LF/Defs.lean, for `IsLead`.

Every line range in the filing points at the declaration it names:
- `Probes` at Probe.lean:23–27; `Probes.length` at :59–69; `length_reduction` at :122–126.
- `β` at ProbeLES.lean:53–55; `probes` at :73–75; `reduction` at :86–89.
- `Wt` at Shear.lean:22; `compare` at :47–50.
- `Profile`, `net`, `runCx`, `Score` at Score.lean:19–32; `run_shift` at ScoreFiber.lean:46–49;
  `tame_score` at :99–102; `Tame` and `pass` at Tests.lean:37–44.
- `stabilize` at Layer.lean:26–36; `len_layer_tor` at Bases.lean:29–32; `rawDet` and `deep_basis` at
  :163–179; `BasisMod` at Reg.lean:32–33; `det_change` at RegAPI.lean:123–127.
- `Prec` at Val.lean:15; `Bound` at Poly.lean:19; `integrate` at :92–96; `char_bound` at
  Weighted.lean:30–33; `weighted_inv` at :51–57.
- `winMat` and `hor` at Matrix.lean:18–26; `Dagger`, `fro` at Window.lean:26–30; `floorCost` at
  :77–78; `fred` and `fred_bound` at :93–99; `Columns` and `weight` at :102–106; `hor_cost` at
  :123–130.
- `trace_formula` at Affine.lean:157–168; `orth` at Teich.lean:22–24; `weakCoeffs`, `Rate`,
  `teichTrace` at :94–105; `TeichMoment` and `match_teich` at :147–154; `Match` at Compare.lean:20–22;
  `cross` at :55–60.
- `LangSES` at Square.lean:84–86; `profile_square` at :137–148; `Horizon` and `win_score` at
  WinScore.lean:77–85; `horizon` at Horizon.lean:116–121; `Tags` and `dwork` at Determinants.lean:16,
  38–45.
- `level` at Level.lean:166–194; `Readout` and `readScore` at ReadScore.lean:78–99; `single_prime` and
  `conclude` at BirchSwinnertonDyer.lean:24–27, 57–65; `Splits` at Splits.lean:18–20.
- `Family.leading`, `Family.KT`, `GmKT` at KT.lean:21–34; `traceSum`, `IsL` at L.lean:24–28.
- The instance of `GmKT` with its twelve class arguments at KatoTrihan.lean:85–129.
- The closed term `GmKT.functionBSD` at ASM:424–438, with the twelve class terms between ASM:199 and
  ASM:422. Crystal.Theory at :370 is a definition; GmSign at :408 takes Resolution.Available.
- `fiber` at Fiber.lean:134–140, with `d(x, y) = (dx, f x − dy)`; its `les` at :360; the triple
  sequence at Cart.lean:535 onwards; `cupMod`, `cup` at Frame.lean:67–74.

Mathlib locators, checked at the pin:
- `primaryComponent` at GroupTheory/Torsion.lean:450;
- the homological instance at HomotopyCategory/HomologicalFunctor.lean:34;
- `mappingConeCompTriangleh_distinguished` at Triangulated.lean:179;
- `Submodule.natAbs_det_basis_change` at LinearAlgebra/FreeModule/Finite/CardQuotient.lean:85.
  There is also an `Ideal.natAbs_det_basis_change` in RingTheory/Ideal/Norm/AbsNorm.lean; the
  filing's is the `Submodule` one;
- `AddSubgroup.index_range_nsmul` at GroupTheory/IndexNSmul.lean:39;
- `WittVector.teichmuller` at Teichmuller.lean:93;
- `WittVector.instIsDomain` at Domain.lean:113;
- `Matrix.charpolyRev` at Charpoly/Coeff.lean:290.

Manuscript (OAI26TCD, printed page = PDF position):
- Kato and Trihan are cited at OAI26TCD line 50 (p. 2, end of §1.1).
- §13.2 "The leading coefficient" begins at line 3134 (p. 63), with the reference to [39, pp. 537, 541].
- §13.4 "The Frobenius polynomial" begins at line 3447 (p. 69). The sentence on avoiding the
  leading-coefficient formula is at line 3467 (p. 70).
- Reference [39] is at line 3845 (p. 77).
- The text has no occurrence of "Fredholm", "Bockstein", "window" or "Dwork", and only one, unrelated,
  of "Teichmüller" (line 3440). This confirms the filing's §11.

## 5. Mathematical checks behind the corrections and general forms

- I recomputed the side conditions the filing marks as checks:
  - 1.1(b): `2t + m < 2m` and `2m − t ≥ m + 2t`, from `4t < m`;
  - 2.4(c): the Newton step, including the `s₀ = 1` term, which has precision `3d − j ≥ 2d`;
  - 2.4(d): the telescoping of `t` along a permutation;
  - 2.6(d): `p^d(p^d − 1)·ghost_d(ρ)`, term by term;
  - 2.8(a): `64β ≤ m²` gives `5β < 21β ≤ ⌊m²/3⌋` and `6β + 1 ≤ ⌊m²/2⌋`;
  - 3.9(d): `12(n + nr) < n²` for `n > 12(1 + r)`.

  All hold.
- C4: `fib(n: ℤ → ℤ)` has `ℤ/n` in degree 1. So `X/n` is the derived reduction shifted by one, and
  for `p`-torsion-free terms the filed `β_p` matches Tau Ceti's `bockstein` up to that shift and sign.
- C5: the signs affect only the identity of 1.1(g). Kernels and lengths, and so everything from 1.1(e)
  on, are sign-independent.
- C7 and G3: `a_r = −N_r/(q^d − 1)`, with `|N_r| ≤ c·(q^d − 1)/(q − 1)`, gives `|a_r| ≤ c/(q − 1)`. So
  `c < (q − 1)M` suffices. Divisibility of `Σ_r k_r q^r` by `q^d − 1` is coordinatewise, so the
  bijection runs coordinate by coordinate in `n` variables. Products of Teichmüller lifts have power
  sums `(q^d − 1)ⁿ` or `0`.
- G2: `IsLead` (LF/Defs.lean) takes `a = P(1)/Q(1)` with `P(1), Q(1) ≠ 0`, so `|a| > 0`. 3.9(e)
  reads `a` only through `v_ℓ`. So without GmSign, the route of §10 gives the formula for `|a|`. The
  library uses GmSign only for `0 < a` (KatoTrihan.lean, `GmSign.positive`, the input `ha` of
  `conclude`).
- G1: each discharged class was traced to a statement its home's triage records:
  - Comparison: CSW VI G3;
  - UVExists: ADL-II G3 with ASAM §A4.4(1);
  - rationality: Part I G1;
  - Ш torsion: DIV-III 2.3(a).

## 6. Why this verdict

- The target continues the family in the same direction. Part I (its base) and Part II supply it, and
  Part IV consumes it. Every sibling and supplier triage already treats it as a separate part. The
  family convention for parts II–N of a board-filed roadmap is `part-ii` with the first part as base
  (CSW II–VII, AbelianDualityOnToriPartII, NMH II, ADL-II).
- Nothing in the tree or the libraries owns its mathematics (§2). It overlaps no open target or
  design (§1).
- The suggested name is free: `roadmaps overlaps` reports no roadmap of that name on main or in an
  open pull request, and the board has only this package's folder.

## 7. Sources and requests

- `packages/FunctionFieldLeadingTermsPartIII/sources.toml` holds OAI26lib and OAI26TCD (certified,
  author page, the family's keys) and KT03 (uncertified, paywalled, the family's key, cited by
  locator). `sources check`: 0 problems.
- No text is missing, so no `needs-references.toml` was written.

## 8. Untrusted text

The filed text, the issue bodies of #45411 and #45413, the sibling triages and the fetched files
contain no instruction addressed to the triager. Nothing suspicious was found. GitHub was used
read-only, to read the board PR #45647 (Part I's triage) and the two issue bodies.
