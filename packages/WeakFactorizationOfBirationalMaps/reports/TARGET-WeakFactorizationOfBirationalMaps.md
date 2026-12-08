# TARGET-WeakFactorizationOfBirationalMaps: triage report

**Verdict: `design`, name WeakFactorizationOfBirationalMaps, no base.** The brief for the design job
is `packages/WeakFactorizationOfBirationalMaps/target.md`; the sources are recorded in
`packages/WeakFactorizationOfBirationalMaps/sources.toml` (13 entries, `sources check`: 0 problems).
No text is missing, so no `needs-references.toml` was written.

## 1. The filing

The job brief quotes the target only up to the start of Layer 3. The full text was read from board
issue #26543 (filed 2026-12-07; one comment, the claim by the board app). It has a preamble on
carriers and open conventions, Layers 0–6 (vocabulary; locally toric structures; birational
cobordisms; torification; toroidal factorization; the theorems; status), a list of consumed
sections, a "Not in scope" paragraph, a motivation, and twelve sources. Its JSON block repeats the
form. No passage in the issue, its comment, the sibling READMEs or the fetched texts asked for any
action outside this job; nothing suspicious to report.

## 2. Consolidation (step 0)

- The only other open target or design the brief lists is DESIGN-ToroidalSemistableReduction
  (`packages/ToroidalSemistableReduction/target.md`). It plans semistable reduction (KKMS, Saito,
  base change, weak semistable reduction). Shared suppliers only (ToroidalEmbeddings,
  ConeComplexesAndSubdivisions). Its own decision D2 already settles the relation: this filing cites
  its Layer 0 (d) only for reading toroidal morphisms as log smooth, which is ToroidalEmbeddings T9
  (a)–(b), now design §§7.1, 9.3. No merge.
- Searched every board package's `target.md`, `README.md` and `design/README.md` for
  `torific|birational cobordism|Białynicki|variation of GIT|Thaddeus|Dolgachev–Hu|Luna's fundamental|
  Bittner|Grothendieck ring of varieties|weak factorization of birational`. The hits are suppliers
  that defer these objects to this filing (ToricWeakFactorization, ToroidalEmbeddings, WeightedBlowUps,
  WeightedResolutionCharacteristicZero target line 22: "other objects"), the consumer
  TopologicalMirrorSymmetryForHitchinSystems, and unrelated uses (Białynicki-Birula filtrations in
  AdmissiblePairsAndPadicHodgeStructures and ModularityAndLanglandsExtensionsPartII, BB strata in
  CountingBundlesAndHallAlgebrasOfCurves §8.7, MixedHodgeModulesAndIrregularHodgeTheory explicitly
  not using weak factorization). No overlap.

## 3. Duplication (step 1)

`roadmaps grep` over the 404 open pull requests and main:

- `weak(ly)? factori[sz]ation`: model-category weak factorization systems (OrthogonalFactorization
  #341, ModelCategoryTheory #2269, #4658, #4659: unrelated); ToricWeakFactorization #4746 (fans;
  its README "Downstream consumers" names this filing as the owner of the geometric theorem and its
  "Scope and ownership" says geometric statements are not made there); WeightedBlowUps #4787
  ("birational cobordisms and weak factorization" in its "Not in this roadmap"); LogCalabiYauPairs
  #4246 (route "uses no factorisation theorem"); MixedHodgeModulesAndIrregularHodgeTheory (independence
  of compactification without it).
- `Włodarczyk|Abramovich.{0,30}Karu|AKMW|blow-ups and blow-downs|factorization of birational|
  Bittner`: ResolutionOfSingularitiesCharacteristicZero (Włodarczyk's resolution paper, not
  factorization); MotivesAndAlgebraicCycles §4.20 (scissor ring; its text says no characteristic-zero
  blow-up presentation is assumed); TopologicalMirrorSymmetryForHitchinSystems (gap
  `equivariant-grothendieck`, asking MotivesAndAlgebraicCycles for the equivariant Bittner
  presentation "from equivariant SNC compactification and equivariant weak factorization");
  ConeComplexesAndSubdivisions (Abramovich–Karu, combinatorics); EllipticSurfacesAndUniruledness,
  LocalUniformization, EllipticKTheory §6.4 (surfaces, Stacks 0C5S).
- `normali[sz]ed blow-?up`: IntegralClosureOfIdealsAndReductionsPartII #4686 puts normalized blow-ups
  of ideal sheaves outside its scope (its "Outside this roadmap" list); WeightedBlowUps calls them "an
  extension of IntegralClosureOfIdealsAndReductionsPartII"; AdicCoefficientsAndComparisonsPartII §4.2
  has normalized blow-ups of monoidal ideals only. The filing's supplier
  "ReesValuationsAndNormalizedBlowUps Layer 7" is the triage that became
  IntegralClosureOfIdealsAndReductionsPartII (`packages/ReesValuationsAndNormalizedBlowUps/target.md`,
  verdict `part-ii`), whose risk 4 deferred normalized blow-ups to a Part III that has not been
  filed. Hence target.md D7.
- `functorial principali[sz]ation|elimination of indeterminacy|Raynaud–Gruson|Chow's lemma`: only
  SchemeAndStackFoundations §4.12 (`flattening_by_blowup`, `modification_domination`, `chow_lemma`,
  existence only) and its consumers. Hence target.md D8.
- Library (pins of `lake-manifest.json`): Tau Ceti has blow-ups (`TauCeti/AlgebraicGeometry/Blowup/`,
  `IdealSheafData.blowup` in `IdealSheaf.lean`, universal property, base change, strict transform),
  `IsModification` (`Morphisms/Modification/Basic.lean`), `Scheme.IsRegular`
  (`Scheme/Regular/Scheme.lean`), orbits, closed orbits and stabilizers of `ModObj` actions
  (`AlgebraicGeometry/GroupAction/`), `DiagonalizableGroup.groupScheme`, `IsFixedPoint`
  (`CategoryTheory/Monoidal/Cartesian/FixedPoint.lean`), `TauCeti.AffineInvariantQuotient`
  (finite groups, `Quotient/Affine.lean`), `Scheme.IsProjectiveOver` over an affine base only,
  `IsGRing` for rings only; no quasi-excellent schemes, no normal crossings divisors, no toroidal or
  log structures, no factorization statement. Mathlib has `Scheme.PartialIso`, `Scheme.BirationalOver`
  (`AlgebraicGeometry/Birational/Birational.lean`), `ModObj` and the relative normalization
  `Scheme.Hom.normalization` (`AlgebraicGeometry/Normalization.lean`).

Conclusion: nothing owns the target. Not a duplicate.

## 4. Part II or new (step 2)

The nearest roadmap is ToricWeakFactorization, but it is a theory of fans and cone complexes and keeps
geometry out of scope by its own decision; this target's objects are schemes with actions of
diagonalizable groups, their quotients, blow-ups and resolutions, and it consumes five siblings and
ResolutionOfSingularitiesCharacteristicZero on an equal footing. ToricWeakFactorization is also not
yet on main. Verdict `design`.

## 5. Suppliers verified

Headings checked on main (`TauCetiRoadmap/<Name>/README.md`): SchemeAndStackFoundations §0.3 (line
823), §0.21 (2471), Layer 1 (3172), §1.13 (3594), §1.16 (3789), §1.17 (3826: `IsCategoricalQuotient`,
`IsGeometricQuotient`), §§1.21, 1.22, 1.22a, 1.23 (4156–4389), §4.11 (7388), §4.12 (7485:
`flattening_by_blowup`, `modification_domination`, `chow_lemma`, citing Stacks 080K/080L), §4.13
(7515), §4.17 (7975: `SNCData`, `IsStrictNormalCrossings`, `IsNormalCrossings`, `nc_to_snc`, reduced
inverse image). ResolutionOfSingularitiesCharacteristicZero §§1.3, 1.5, 5.1, 5.6, 7.0, 7.1, 7.5,
7.6, 7.7 (lines 67–1103; §5.1 starts from an empty boundary, §5.5 and §5.6 state that compatibility
with arbitrary smooth morphisms is not part of the assertion, §7.7 that its centres are not claimed
regular nor the construction functorial). DynamicalDegreesOfRationalMaps Conventions, §1.2;
EquivariantIntersectionTheory Conventions, §1.2; ReductiveGroups Layer 4; ArithmeticGaloisRepresentations
§1.11 (its paragraph "Reductive quotients over fields and DVRs", line 854); LanglandsParameterStacks
§2.2; ModularCurves §0.3 and §0.7 (projective = closed immersion into the projective bundle of a
finite type quasi-coherent sheaf, Stacks 01W8); CountingBundlesAndHallAlgebrasOfCurves §8.1;
KloostermanSheavesAndBesselIsocrystals §1.2; LefschetzPencilsAndVanishingCycles §0.10 (very tame
actions, lines 552–625); EllipticKTheory §6.4; NeronModelsAndSemistableAbelianVarietiesPartII §4.0;
GroupSchemesOverABase §§1.1, 1.4; AdicCoefficientsAndComparisonsPartII §§4.1, 4.2 and its contract
"From TauCetiRoadmap.LefschetzPencilsAndVanishingCycles". `roadmaps overlaps SchemeAndStackFoundations`:
no open pull request drops an id cited here.

Siblings not on main, read at their heads or on the board:

- ToricWeakFactorization (#4746, merge order 464): README sections 6.1, 6.2, 7.1–7.4 read; its
  board triage (`packages/ToricWeakFactorization/target.md`, Consumers) says this filing's design must
  be told the new numbering. Mapping used in target.md D10: T1 = §6.1, T2 = §6.2, T3 = §3.7,
  T4 = §4.5, T6 = §7.2, T7 = §7.4, T8 = §7.3; filed "Layer 6 (b), (c), (d), (e)" = §§7.2, 7.3, 7.4 (b),
  7.4 (c) (identified from the filing's own descriptions: Lemma 3.4.2, cone complexes with a common
  subdivision, Lemma 3.5.1, AKMW §5.6).
- ToroidalEmbeddings (board design accepted 2026-12-08, REV-DESIGN~2, conditional on four announced
  gaps; merge order 460): its "Downstream consumers" lists for this filing §§2.2, 9.1, 9.2, 3.4,
  4.3–4.5, 5.2–5.4, 6.2, 6.3, 7.1, 9.3, and its Scope sends "toroidal weak factorization, torification
  and toroidal group actions" here. Filed letters mapped through its target's table "Filed layer
  letters and the targets above" and the design's section titles. §6.2 (blow-ups of closures of
  strata as star subdivisions, including disjoint unions) and §6.3 (barycentric modification) were
  read: they supply the dictionary T4 needs.
- ConeComplexesAndSubdivisions (#4702, 459): filed "Layer 0 (d)" = §§6.1–6.3 by its design report's
  table.
- WeightedBlowUps (#4787, 462): §§0.2 (gradings of quasi-coherent algebras ↔ actions of `D_S(M)` on
  relative spectra), 0.3 (affine quotient as good moduli space, universally closed, base change),
  0.4, 4.7 (blow-ups of algebraic stacks), 6.3, 6.4 (coarse spaces, toric model) read. Its "Downstream
  consumers" names this filing for 6.3, 6.4 and Layer 4. This settles the filing's open question on
  the owner of the affine quotient (target.md D6).

## 6. Sources

Fetched through the sources service; witnesses are lines of the worker's extractions.

- **akmw2002**: first tried the DOI (ams.org answered 403 to the service; the service fell back to
  arXiv v4). One web search for the published text found it on the page of the second author, Kalle
  Karu (UBC), in the journal's typesetting (akmw2002 lines 5–12: volume 15, number 3, pages 531–572,
  electronically published April 5, 2002); recorded as `author-page`. Checked: Theorem 0.1.1 (line 30,
  statement on lines 30–74: irreducible centres, projectivity index); Conjecture 0.2.1 (line 78); the
  categories of §0.3 and Theorem 0.3.1 with clauses (1)–(6) (lines 88–141: arbitrary field L of
  characteristic 0, algebraic spaces, absolute isomorphisms, index, normal crossings); Remarks (1)–(4)
  (lines 142–165: no irreducible centres under functoriality, equivariance, the conditional
  positive-characteristic form); Definitions 1.5.1–1.5.5 (lines 531–620); Theorem 2.3.1 (839), Theorem
  2.6.2 (1035), Theorem 2.7.1 (1071); Definition 3.1.1 (1144), Definition 3.1.4 (1188), Proposition
  3.2.5 (1266), Corollary 3.2.7 (1380). The arXiv v4 text (the copy the sibling manifests record as
  akmw2002) has Definition 1.5.4 (1) and 1.5.5 about locally toric maps (its lines 405, 433) and
  Proposition 3.2.3, Corollary 3.2.6 for the published 3.2.5, 3.2.7 (its lines 999, 1068): target.md
  Risk 5.
- **abramovich-temkin2019** (arXiv 1606.08414v1, open repository): §1.2 and the weak factorization
  conditions (1)–(5) (lines 41–77), Theorem 1.2.1 (line 78: every birational blowing up of a
  Noetherian qe regular ℚ-scheme), Definitions 1.3.1, 1.3.2 and Theorem 1.3.3 (lines 98–150), §1.6
  (lines 180–192: the reduction of proper birational maps through a blow-up Chow lemma and a
  resolution of the graph, with no displayed statement), §2.1.8 (line 272: over a regular base a
  proper birational morphism with an ample sheaf is a blow-up), Theorem 2.2.10 (404, citing
  "[Tem09, Theorem 1.1.7]"), Proposition 2.3.9 (534), §3.1 and Proposition 3.1.1 (lines 563–583: no
  characteristic hypothesis in the toroidal statement), proof of Proposition 3.1.1 (784–800), Lemma
  4.1.2 (835), Lemma 4.2.1 (925), Assumption 4.2.3 (954), Proposition 4.4.1 (999). The filing's
  locators, taken from the journal file, agree at every one of these.
- **wlodarczyk2009** (operator-local arXiv v1): Theorem 0.0.1 (lines 21–48: any field of
  characteristic 0, snc boundary, index, automorphisms, field extensions).
- **bonavero2002** (Numdam): Théorème 1.1 and the list of refinements (lines 77–100: U, projectivity,
  proper birational maps of non-complete varieties, the analytic case, non-closed fields, all without
  proof there); the numbered statements cited (Théorème 2.1 line 224 through Théorème 5.5 line 927)
  exist.
- **abramovich-temkin2018** (arXiv 1505.00754, first page dated October 18, 2021): §3.1.3 (452),
  Theorem 5.1.2 (1147), §5.1.17 (1232), §5.3.3 (1369), §5.5.1 (1518), §5.5.3 (1558, and line 63:
  "fiberwise inert"), Theorem 5.6.4 (1634).
- **temkin2018** (arXiv 0912.2570v3, dated 21 February 2017): its numbered theorems are 1.1.3, 1.1.6,
  1.1.9, 1.1.11, 1.1.13, 1.1.15 (lines 93–197); the statement Abramovich–Temkin use as "Theorem 1.1.7"
  is Theorem 1.1.11 here (line 165: `F_princ`, functorial for strict regular morphisms).
- **stacks**: Lemmas 0C5R, 0C5S (Resolution of Surfaces, lines 2335, 2390); Lemmas 080A and 080L
  (Divisors, lines 3819 and 4072: the composite of U-admissible blowups is a U-admissible blowup).
- **wlodarczyk2000, wlodarczyk2003, abramovich-temkin2017, matsuki2000, bittner2004, luna1973**:
  fetched and recorded; their locators were taken from the filing and spot-checked only where
  target.md depends on them (Bittner Theorem 3.1, line 145).

Aside for the humans, outside this job and not used here: ResolutionOfSingularitiesCharacteristicZero
on main (§§5.1–5.6) links Bierstone–Milman 1997 through a URL on a third-party seminar host, which the
board's source rules would not count as a legal place.

## 7. What the triage changed or settled relative to the filing

1. **Generality (D4).** The filing's "to be established before design" item on Abramovich–Temkin 2019
   §1.6 is settled as T1, the existence of a weak factorization with projectivity index for proper
   birational maps of separated regular Noetherian quasi-excellent ℚ-schemes, by a route through
   their Theorem 1.2.1, resolution (ResolutionOfSingularitiesCharacteristicZero §7.5),
   `modification_domination` (SchemeAndStackFoundations §4.12) and Stacks 080L, so that a single
   regular scheme is a U-admissible blow-up of both ends. Separatedness is added because graph
   closures are used. AKMW Theorem 0.1.1 becomes a Check (irreducible centres by splitting a regular
   centre into its connected components). T4 (toroidal factorization) is stated without a
   characteristic hypothesis, as Abramovich–Temkin 2019 §3 is.
2. **One proof (D5).** The filing plans the AKMW route for varieties and the Abramovich–Temkin route
   for qe schemes side by side. The brief asks the design to prove the theorems once, by the general
   route, and to keep AKMW's variety notions as definitions with comparisons.
3. **Quotients (D6).** WeightedBlowUps §§0.2–0.4 now own the affine quotient by diagonalizable groups;
   the filing's "not settled" is superseded.
4. **Normalized blow-ups (D7).** Their filed owner dropped them; the design defines them by Mathlib's
   relative normalization and supplies or requests their base change.
5. **Gaps (D8).** Three resolution statements are named with proposed gap ids; the lifting of group
   actions through resolution, which the filing listed as missing, is derivable from
   ResolutionOfSingularitiesCharacteristicZero §§7.1, 7.6 and is not a gap.
6. **Conventions (D9).** The open conventions of the filing are settled as far as the targets need:
   the toroidal carrier (decided by ToroidalEmbeddings), normal crossings of a centre with a divisor
   on a regular scheme (common regular system of parameters), projectivity over an end stated as a
   blow-up of an ideal (Abramovich–Temkin 2019 §2.1.8), weighted blow-ups through coarse spaces.
7. **Renumbering (D10).** A table maps every filed sibling label to the current section.
8. **Size (D12).** A cut is proposed in case one roadmap is too large: T3, T5 and the other categories
   to a Part II.

## 8. Risks recorded

Resolution inputs (the main one), normalized blow-ups without an owner, missing carriers for
`Suggested.lean` (quasi-excellent schemes, normal crossings divisors, toroidal schemes, blow-ups of
algebraic spaces), suppliers still moving (one accepted design, three open pull requests), versions
(Abramovich–Temkin 2017 and the Włodarczyk papers in arXiv versions only; AKMW arXiv v4 numbering
in the sibling manifests), and size. Details in target.md, Risks.
