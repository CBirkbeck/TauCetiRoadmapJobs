# TARGET-AlgebraicFoliations: triage report

**Verdict: design**, name **AlgebraicFoliations** (the suggested name; unused on main, in the 373 open
roadmap pull requests and on the board). No owner exists; no open target or design overlaps it.
The brief is `packages/AlgebraicFoliations/target.md`.

## What was read

- The brief quotes the filed statement truncated after Layer 3.1. The full statement is board issue
  #26492 (TauCetiProject/TauCetiRoadmapJobs), read in full: Layers 0–5, "Consumed from existing
  roadmaps", "Not in scope", "Why it matters" and the 17 known sources. Every layer was taken into
  account; the triage is of the full text, not the quoted part.
- The full issues of the ten open sibling targets (#26491, #26493–#26497, #26506, #26516, #26535,
  #26543) and the board files of the two open designs (DefectOfValuedFields, and
  ReesValuationsAndNormalizedBlowUps, whose target file is the IntegralClosureOfIdealsAndReductionsPartII
  triage).

## Consolidation (step 0)

Compared by object (derivations, stable ideals, vector fields, foliations, logarithmic forms,
discrepancies of foliations, reduction of foliation singularities) with each open target and design:

- WeightedResolutionCharacteristicZero (#26506): states "Foliations: AlgebraicFoliations" in its
  exclusions and cites McQuillan–Panazzolo only by locator; no overlap.
- WeightedBlowUps (#26496): leaves "the lifting of derivations and vector fields to weighted
  blow-ups" to a future roadmap on the reduction theory of foliations; no overlap (this target also
  excludes it).
- IntegralClosureOfIdealsAndReductionsPartII (design, file `packages/ReesValuationsAndNormalizedBlowUps/target.md`):
  its "Not here" list leaves "derivations and integral closure (target AlgebraicFoliations (0.5))" to
  this roadmap; consistent, no overlap.
- LocalUniformization, NormalizedLinksAndModelFunctions, ToroidalEmbeddings, ToroidalSemistableReduction,
  ToricWeakFactorization, WeakFactorizationOfBirationalMaps, ConeComplexesAndSubdivisions,
  AdditivePolynomialsAndWoundUnipotentGroups, DefectOfValuedFields: no foliation, stable-ideal or
  vector-field content (grep of the full issue texts for foliat, vector field, Seidenberg, derivation).

No board issue other than these mentions foliations (`gh issue list --search foliation`: only this
target, the two weighted targets and a gate of GeometricTopologyPartII, which is about manifolds).
Verdict of step 0: no merge.

## Ownership search (step 1)

Main (`TauCetiRoadmap/`, `Completed/`, README and Suggested.lean), the open pull requests (`roadmaps
grep`, README and Lean), the board packages, and the pinned libraries, by object:

- *Foliation*: 22 roadmaps on main mention it. All are differential-geometric (DifferentialGeometry,
  GeometricTopology, LieGroupoidsPoisson, FoliationCStarAlgebras, CharacteristicClasses' Euler class of
  `TauCeti.Foliation`, …) or cite Bost's algebraic-leaves paper for slopes (PCurvature research
  context; SlopesOfHermitianVectorBundles; ArakelovGeometryAndAbelianHeights). EnriquesSurfaces
  mentions the conductrix foliation of a source in passing. No algebraic foliation is defined or
  planned anywhere. Open PRs: LongitudinalIndexTheory (#3409), GeometricTopology(PartII), ConformalMapping
  aggregate (#1791): all manifold foliations.
- *Seidenberg*: only Tarski–Seidenberg (RealAlgebraicGeometry, RealAnalyticGeometry, ShimuraVarieties)
  and Seidenberg 1950 on hyperplane sections (ArakelovGeometryAndAbelianHeightsPartII). The 1966–1968
  derivation papers are cited nowhere.
- *Stable ideals*: `TauCeti.stableDerivations` is used only by RepresentationTheory/AdoIwasawa (Lie
  ideals). NashBlowups §4.3 owns radical and minimal primes over a derivation-stable ideal; nothing
  owns associated primes, primary decompositions, Seidenberg's integral-closure theorem or Zariski's
  lemma. Tau Ceti has `Derivation.isNilpotent_apply_of_isNilpotent` (nilradical differential in a
  ℚ-algebra) and locally nilpotent derivations, not these theorems.
- *Logarithmic vector fields, Saito, free divisors*: no match ("free divisor" hits are squarefree
  divisors in number theory). TuttePolynomialAndArrangements has no Saito/Terao freeness.
  PainleveEquations uses `Ω¹(log D)` for connections, not vector fields. AlgebraicModuliForArithmeticGeometry
  §9.10 owns `logDeRhamComplex`, not `T_X(−log D)`.
- *Formal normal forms*: no Poincaré–Dulac, resonant monomial fields or formal Jordan decomposition of
  vector fields anywhere (searched `Poincar.{1,3}Dulac`, `resonant monomial`, `formal Jordan`,
  `normal form of vector field`, `Brjuno`); IrregularSingularitiesOfLinearSystems (#3491) is about
  linear systems.
- *Discrepancies and singularity classes of foliations; McQuillan, Cascini–Spicer, Druel,
  Mattei–Moussu*: no match (the only Cascini hits are Cascini–Tanaka in AlgebraicModuliForArithmeticGeometryPartII §5.7).
- *Saturation of subsheaves*: only VectorBundlesAndIsocrystals (on the Fargues–Fontaine curve);
  SchemeAndStackFoundations §0.6 has hulls, not saturation; the open copies of SchemeAndStackFoundations
  add none (grep at their heads).
- *Libraries*: Tau Ceti `Foliation` is the manifold notion (`Geometry/Manifold/Foliation`); no algebraic
  foliation, involutive subsheaf or logarithmic tangent sheaf in Mathlib or Tau Ceti.

Verdict of step 1: not planned; not a Part II of any roadmap (no roadmap develops foliations on schemes
in this direction). Verdict: **design**.

## Suppliers checked

Each cited section was opened on main: NashBlowups §4.2 (Lie derivative, stable annihilators) and
§4.3 (minimal primes); DiophantineApproximationAndTranscendence §5.4 (the transcendence-basis statement
is the first paragraph of the section) and §5.6 (`lieDerivativeOneForm`, Cartan adapter);
K3Surfaces §0.2 (the bracket is defined there only for characteristic `p > 0`); SchemeAndStackFoundations
§0.6, §0.30, §3.4, §4.17 (headings present; §0.6 has no saturation); AlgebraicModuliForArithmeticGeometry
§9.10 (`logDeRhamComplex`, SNC relative to `k`); AlgebraicModuliForArithmeticGeometryPartII §0.7
(ℚ-Cartier divisors, set up for a proper `X → S`); MultiplierIdealsOfPairsAndPointSeparation §9.10a
(nested under RiemannHypothesisForDirichletLFunctions); DerivedDeRhamCohomology §2.7, §2.10, §2.12;
CrystallineCohomology §CR.5.1, §CR.5:log-algebra.4; DynamicalDegreesOfRationalMaps §1.1;
FormalLaurentPuiseux §1.4, §1.6. JetSchemesAndArcSpaces is open PR #3792; its §0.2 defines
finite- and infinite-order Hasse–Schmidt derivations with the divided powers of a derivation as a
Check; it is not in `merge-order/ORDER.txt`.

Lean names: every Mathlib and Tau Ceti carrier named in the filed text exists at the pins
(`TauCeti.stableDerivations`/`mem_stableDerivations` in `TauCeti/Algebra/Lie/Derivation/Basic.lean`,
`TauCeti.Algebra.conductor`, `Derivation.extendOfIsLocalization`, `Derivation.continuous_adic`,
`Derivation.apply_eq_zero_of_isAlgebraic`, `PowerSeries.mkDerivationEquiv` (Tau Ceti),
`MvPowerSeries.pderiv_subst`, `Scheme.Modules.Derivation`, `Scheme.relativeDifferentialsHomEquiv`,
`TauCeti.AlgebraicGeometry.relativeDifferentialsGenericStalkEquiv`, `IsNormalScheme`,
`IdealSheafData.blowup`; Mathlib `LieRinehartSubalgebra`, `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`,
`MvPowerSeries.pderiv`, `Module.End.exists_isNilpotent_isSemisimple`,
`Module.End.isNilpotent_isSemisimple_unique`, `Scheme.RationalMap`). `TauCeti.stableDerivations` is a Lie
subalgebra over the base ring of `TauCeti.derivationLieAlgebra R A` (derivations of a possibly
non-associative algebra), so the stabiliser as an `A`-submodule of `Derivation k A A` needs a bridge
(recorded as a risk).

## Changes to the filed wording, and why

1. **Definitions over an arbitrary field.** Druel 2021, Definition 3.1 (druel2021 line 340) and
   McQuillan 2008, §I.1 (mcquillan2008 line 480–482) define foliations over an arbitrary field `k`;
   McQuillan's Counterexamples I.2.10–I.2.11 (mcquillan2008 lines 927, 941) are in characteristic 5 and 2.
   The filed text restricted Layers 2–5 to characteristic zero; the definitions and the
   characteristic-free facts are now stated over any field, with the positive-characteristic theory
   still out of scope. This also affects the bracket: K3Surfaces §0.2 has it only in characteristic
   `p`, so its amendment to every characteristic (already requested by the filer for characteristic
   zero) is a prerequisite.
2. **Zariski's lemma is proved in an opened source.** Brown–Kuan 1972, §II: Theorem 6
   (brownKuan1972 line 501; complete local ring, any characteristic, higher derivation) and
   Corollary 1 "Zariski's original lemma" (line 535), with Example 2 (line 477) the characteristic-`q`
   counterexample. The filed text treated the lemma as "recalled, to be checked against Zariski";
   it is now a target (T3) in the general form of Theorem 6. Property (a) (`δ(O₁) = 0`) is only in the
   recalled statement of the Introduction, so the design proves it from the construction.
3. **Formal Jordan decomposition over a perfect field** (to establish). McQuillan's Reminder I.2.3
   (mcquillan2008 line 784) assumes only an algebraically closed coefficient field; Mathlib's
   Jordan–Chevalley theorem needs only perfectness. The general statement is put first; the sources'
   case stays if it is not established.
4. **Status of the foliation-by-curves criteria.** McQuillan 2008's facts are proved by reference
   ("Proof. op. cit. I.6.9", mcquillan2008 line 625; similarly lines 633, 655, 671); Cascini–Spicer
   2025's Proposition 2.16 is "[MP13, Fact I.ii.4]" (cascSpicer2025 line 607), and its Lemma 2.6
   (canonical rank-one foliations are non-dicritical) is "[MP13, Corollary III.i.4]" (line 316), which the
   filed text did not list; Lemma 2.9's proof (lines 398–412) refers to Bogomolov–McQuillan 2016 for the
   analytic equivalence. These are marked "by reference" in T11; Bogomolov–McQuillan 2016 is recorded
   uncertified.

Other filed items were kept and spot-checked: Seidenberg 1966 §3 Theorem (seidenberg1966 line 74),
conductor corollary (line 111), §4 rank-two valuation ring example (line 222), §5 (characteristic `p`);
Brown–Kuan Theorem 1 (brownKuan1972 line 120) and the higher-derivation definition with `δ₀ = id`
(line 59), Theorem 5 (line 457); Martinet §1.1 (martinet1981 line 36), Remarque 2 (line 59),
Proposition 1 (line 63), §2.1 (line 117); McQuillan Definitions I.1.1 and I.1.4 (lines 488, 557),
Fact I.2.9 (line 920); Cascini–Spicer 2025 Lemma 2.9 (cascSpicer2025 line 385) and §2.7 (line 562),
with the published Forum Math. Pi numbering of Lemmas 2.1, 2.8, 2.9, Propositions 2.2, 2.16 and §2.7–2.8
checked against the operator's copy of the published version; Cano 2004 normal form b-2) with the
misprint (cano2004 line 201) and the recall of Seidenberg's theorem (line 211); Mattei–Moussu Appendice I
(matteiMoussu1980 line 1502), Théorèmes 2 and 3 (lines 1557, 1632); Saito (1.4) and (1.8) (saito1980
lines 109, 184; OCR text). The Check in 0.4 (`(x², xy)` and `x∂_x + (x + y)∂_y`) was recomputed and is
correct.

## Sources

`packages/AlgebraicFoliations/sources.toml`: 19 entries (13 certified, 5 uncertified, 1 waived);
`sources check` result of this run in the last section.

- 13 open texts fetched through the sources service by bare file name from the operator's local
  folder (licence class `operator-local`, status certified): seidenberg1966, brownKuan1972, martinet1981,
  mcquillan2008, araujoDruel2013, druel2021, cascSpicer2021, cascSpicer2025, saito1980 (image-only scan,
  OCR by the service), cano2004, canoRocheSpivakovsky2014, rebeloReis, matteiMoussu1980. The service
  left authors, title and year out of these entries; they were filled by hand with venue, DOI or arXiv
  id and version notes.
- 5 paywalled works recorded `uncertified` (cited by locator only): seidenberg1967, seidenberg1968,
  zariski1965, matsumura1986, bogomolovMcQuillan2016. Each is an attribution with an opened alternative
  or a route to establish (named in its `version_note`), so no text is requested for them. The
  service's automatic `[[missing]]` entries for four of them were removed for that reason. Note: the
  DOI first tried for Seidenberg 1967 (10.2307/2373094) resolves to an unrelated paper (Spiegel); the
  correct DOI 10.2307/2373093 was obtained from the service with an author–title–year citation on a
  scratch manifest.
- **McQuillan–Panazzolo 2013** (J. Differential Geom. 95, DOI 10.4310/jdg/1376053448), Facts I.ii.4,
  III.i.3 and Corollary III.i.4: requested in the first run (Project Euclid shows no open PDF; the
  operator folder does not hold it; no opened alternative for the proofs T11 needs). A human answered
  the request with a waiver (issue #26492, comment 7476853028: cited by its locator alone, T11 stays
  "by reference" unless a proof is read at design from another source). It is now in `sources.toml`
  under the worker's key `mcquillanPanazzolo2013` with `status = "waived"` and the resolution link, with
  venue, `version_note` and `cited_for = ["T11"]` added; it is not requested again. Nothing in the
  triage depended on it.

## Untrusted text

Nothing in the issue, the sibling issues, the roadmaps or the fetched texts asked for any action
beyond their mathematical content; no suspicious passage was found.

## Third run (after the waiver)

The package was reset when the job was re-dispatched; the first run's `target.md`, `sources.toml`
and this report were restored from the job's unsubmitted output and updated. What changed and what
was re-checked:

- **Issue unchanged.** The body of #26492 is byte-identical to the copy read in the first run; the
  only new comments are the waiver and the intake bot's acknowledgement.
- **Waiver applied.** `target.md` T11, the Sources paragraph and table, and the "Proofs by reference"
  risk now record McQuillan–Panazzolo 2013 as waived and cited by locator alone. The locators were
  re-read: Cascini–Spicer 2025, Lemma 2.6 is "[MP13, Corollary III.i.4]" (cascSpicer2025 line 316),
  Proposition 2.16 is "[MP13, Fact I.ii.4]" (line 607), Proposition 2.17 follows from "[MP13,
  Fact III.i.3]" (line 613). T11's status is unchanged: by reference, not a target until the design
  reads a proof in another opened source or establishes one (from T3–T5 and T10). The source count
  in the Size risk is corrected to nineteen.
- **Ownership re-checked.** `roadmaps grep -i foliation` (full, 2161 lines) again finds only
  manifold, symplectic and C*-algebra foliations and the Bost citations. The increase since the first
  run comes from two tree-wide maintenance pull requests (#4628 "cite sections by the ids their
  headings carry", #4629 "divide the remaining large layers into sections"), which carry
  GeometricTopology, FoliationCStarAlgebras, DifferentialGeometry and LieGroupoidsPoisson. No algebraic
  foliation is owned anywhere. The board's package index lists no package under review; the only
  board file naming this target is still the IntegralClosureOfIdealsAndReductionsPartII triage (filed
  under `packages/ReesValuationsAndNormalizedBlowUps/target.md`), which leaves 0.5 to this roadmap.
- **Supplier ids survive the open maintenance pull requests.** #4628 and #4629 change the READMEs of
  AlgebraicModuliForArithmeticGeometry, CrystallineCohomology, DerivedDeRhamCohomology,
  DiophantineApproximationAndTranscendence, K3Surfaces and SchemeAndStackFoundations. At both heads
  the headings only gain sections (DiophantineApproximationAndTranscendence §2.9, §5.8, §5.9;
  SchemeAndStackFoundations §5.13); every section `target.md` cites (§9.10; §CR.5.1,
  §CR.5:log-algebra.4; §2.7, §2.10, §2.12; §5.4, §5.6; §0.2; §0.6, §0.30, §3.4, §4.17) keeps its
  id and content (DiophantineApproximationAndTranscendence §5.4 still opens with the
  transcendence-basis statement, §5.6 still has `lieDerivativeOneForm`, K3Surfaces §0.2 still
  defines the bracket only in characteristic `p`).
- **Open supplier.** JetSchemesAndArcSpaces #3792 is still open and still absent from
  `merge-order/ORDER.txt`.
- **Sources.** `sources check` reports 0 problems on the 19 entries. No text is requested in this
  run: there is no `needs-references.toml`.
