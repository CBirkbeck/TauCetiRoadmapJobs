# TARGET-OperatorCostsGaugesAndLogVolume: triage report

Verdict: **design**, name OperatorCostsGaugesAndLogVolume (Part I of a new five-part roadmap), base none.

## What was read

- `packages/OperatorCostsGaugesAndLogVolume/filed.md`: the whole text of board issue #50367. The
  brief's copy was cut at 20,000 characters; the file is complete.
- The full bodies of the 24 other open targets filed alongside it (#50361–#50385), read with
  read-only `gh issue view` on the board repository, and the truncated statements of every open
  design listed in the brief.
- The Lean files and the manuscript the filing cites, fetched through the sources service (see
  Sources below).

## Consolidation (step 0)

The check compared mathematical objects, not names.
- None of the 24 sibling issues cites OperatorCostsGaugesAndLogVolume, and none mentions a metric
  modular (grep for `metric modular|metric-modular` and for the roadmap name: no hit).
- EntropyTopologiesAndProbes (#50364, claimed) treats probes, their Grothendieck topology, reduced
  abelian sheaves and Hausdorff excess. It supplies the family's later parts (gauges on reduced
  abelian sheaves, saturated probes), not this Part I, which works in an arbitrary preadditive
  category. Not an overlap.
- GrowthBoundsAndRankEstimatesForDepthMatrices (#50365, claimed) is a **supplier**. Its §1(a),(b)
  (allowances, polynomial bounds, moderate size) and §2 (sc(T) = max(1, T), moderate size at a
  scale) are exactly what the filing cites. Its "tame systems" (§§5–6 there) are abstract markings
  of good families, not the tame morphisms of §8 here.
- GrowthBoundsAndRankEstimatesForDepthMatricesPartII (#50377) defines abstract weight systems
  (§6 there: predicates on families with size, tag and weight, with twelve laws). It compares them
  with S2 Definition 55.2 but does not define the modular weight. The scaled weight of §5 here is
  one concrete notion, theirs an interface, so this is not an overlap.
- SurfaceEnergyAndPathLifts (#50373) has "costs", but they pair a function of two points with a
  measure (measure theory), which is unrelated.
- BandsAndRealizationOfWideSystems, RelayPathsAndTimeProjections, PairedComplexesAndTheCapacityDeterminant:
  they also work in preadditive categories but share no object with this one.
- None of the open designs on the board plans metric modulars, weights of families of morphisms
  or a modular rank.

No merge.

## Ownership (step 1)

`roadmaps grep -i` over main and every open roadmap pull request:
- `\bmetric modulars?\b`, `metric-modular`, `Chistyakov`, `large-scale Lipschitz constant`,
  `tame morphism`, `Haar log volume`, `HasCoveringExponent`, `ofLeftInvariantMetric`,
  `OperatorCostsGaugesAndLogVolume`, `convex modular|pseudomodular`, `entropy of (an|the)
  operator|ε-entropy`: **no match**.
- `modular rank`: only other meanings (modular lattices in ContinuousRankLatticesAndFiltrationsPartII,
  Tau Ceti `RankDegree`; "modular rank-one" newforms in EffectiveDiophantineMethods).
- `modular space`: only spaces of modular forms. `semimodular`: only semimodular lattices.
  `Orlicz|Luxemburg|Musielak`: Orlicz–Pettis (BochnerSpaces) and Orlicz regularisation
  (RegularizedOptimalTransport) only.
- `scaled weight`: unrelated uses (ColemanIntegrationPartII, HabiroNahmSeries,
  CompositeThetaLiftsAndShortForms, EntireCurvesAndGeneralTypePartIII).
- `log volume`: LogVolumesOfLabelledMatricesAndTheirModels(PartII) and
  DimensionModulesAndDefinableSubspacesPartII. These are log volumes of labelled matrices, a
  different object.
- `externalCoveringNumber`, `entropyNumber`: users of Mathlib covering numbers and of SNumbers'
  entropy numbers. None abstracts them to a structure on a category.

Pinned libraries (grep over Mathlib and Tau Ceti):
- There is no metric modular, modular space, Luxemburg or Musielak–Orlicz structure. Orlicz
  appears only in a comment of Probability/Moments/SubGaussian.
- There is no cost structure on a category (`CostCat`, `ocost`, `MetricModular`, `modularRank`:
  none).
- There is no bundled category of Banach spaces over 𝕜; Mathlib has only `SemiNormedGrp`.

The merge order (`merge-order/ORDER.txt`), the board package index (empty of packages under review),
`board/packages` and the open pull request list contain no roadmap of this name or subject. Not a
duplicate.

## Part II? (step 2)

No existing roadmap is continued. The filing opens its own family (Parts I–V), so this is a new
design, and Part I carries the base name.

## Generality (step 3)

The filed statements are general. The category is any preadditive category, the metric facts are
stated for an arbitrary metric modular (§2(a),(b), §3(a),(c)), and the rank for any morphism.
The mathematics was checked route by route. This covered:
- crossing value, metrization, the two-radius inequalities;
- completeness via (O9) and `EMetric.complete_of_convergent_controlled_sequences`;
- joint continuity from (O4) and §3(d);
- the test and sequential-detection arguments of §6;
- the factor 2 ≤ e^σ in §7(e),(f), and the allowance P + 1 in §7(i);
- the rank arguments of §§9–11, including the tail bound by lower semicontinuity.

All are sound as written. In the classical check, the facts (O1)–(O9) and (L) for log external
covering numbers also hold. It is recommended beside the filed targets as an instance theorem,
with the caveat in target.md (no Banach category in the libraries).

## Suppliers (step 5)

Each declaration the filing names was looked up at the pin:
- Mathlib: `externalCoveringNumber`, `externalCoveringNumber_le_coveringNumber`, `HasCoveringExponent`,
  `EMetric.complete_of_convergent_controlled_sequences` (and the uniform-space case),
  `Preadditive.leftComp` and `rightComp`, `Linear.leftComp` and `rightComp`,
  `Linear.ofRingMorphism`, `JointlyMono₂`, `isBigOWith_top`, `GroupNorm.toNormedCommGroup` (with
  its additive form `AddGroupNorm.toNormedAddCommGroup`), `summable_nat_add_iff`,
  `tendsto_sum_nat_add`, `IsUpperSet.Ici_subset` (an alias in Order/UpperLower/Basic.lean),
  `moduleEndRight`, `Iso.conj`, `Functor.mapAddHom`, `isUnit_iff_isIso`. All present.
- Tau Ceti: `GroupNorm.ofLeftInvariantMetric` is present but **multiplicative only**. It has no
  `to_additive` and needs a `MetricSpace`. The filing uses it "in additive notation". The additive
  forms of the two pieces it packages are in Mathlib: `NormedAddGroup.ofAddDist'`
  (to_additive of `NormedGroup.ofMulDist'`) and `normAddGroupNorm` (to_additive of
  `normGroupNorm`). This is recorded in target.md as a citation correction, not an addition.
- Tau Ceti entropy and covering numbers: `entropyNumber` (and `_eq_iInf_externalCoveringNumber`,
  `_add_index_le`, `_comp_add_le_mul`, `_zero`), `coveringNumber_le_of_subset_closedBall`,
  `div_pow_finrank_le_externalCoveringNumber_closedBall`. All present, with the statements the
  check uses.
- SNumbers (main) SN-D01, SN-D03 and SN-D04 were read. `entropyNumber_zero` (e₀ = ‖T‖ over
  RCLike) belongs to SN-D02, which the filing leaves unnamed; target.md adds it.
- CoarseGeometryOfGroupsDictionary §1.2 (main) was read: (L, C)-coarse Lipschitz maps with L ≥ 1,
  C ≥ 0, as the filing's comparison in §9 says.
- GrowthBoundsAndRankEstimatesForDepthMatrices: a claimed board target only, not on main, in an
  open pull request or in ORDER.txt. This is a sequencing risk for Layer 2.

The filing asks no supplier for an addition.

## Sources (step 6)

All were fetched through the sources service, at openai/math commit a2bbc6fd79ca (2026-12-31), as
author-page texts (authors OpenAI, Apache 2.0). The BirchSwinnertonDyer/BSD folder is not at the
December 19 commit. The GitHub contents API confirmed that the folder and the preprint exist at
a2bbc6f, 0364b3e and main.
- OAI26lib: the package manifest records Cost.lean. Topology, WeightDefs, WeightBasic, Tame,
  CostRank, Scalars, Ban/VolCost, Bound/Defs and TopCat went into scratch manifests, one each.
  The extraction offset is file line + 4. Every filed file:line position was checked. Witnesses:
  - OAI26lib line 25 is the class `CostCat`, with fields at 26–39 in the order (O1)–(O9); `CostLinear`
    is at 47–51.
  - In CostRank: `CostGrowth`/`CostShrink` at lines 34–40, `IsCostRank` at 42–43, `initial` at
    48–52, `bound` at 116–130, `growth_of_limit` at 132–141, `le_of_limit` at 180–185, `tail` at
    187–202.
  - In Topology: `gauge` at 30, `tendsto_iff_ocost` at 84, `CompleteSpace` at 99,
    `ocost_le_of_tendsto` at 131, `tendsto_cost_comp` at 143.
  - In WeightBasic: `of_test` at 61–75, `limit` at 247–259, `of_seq` at 262–273.
  - In WeightDefs: `ScaledWeight` at 27–30. In Tame: `Tame` at 28–29. In VolCost:
    `exists_cost_structure` at 42–50. In TopCat: `IsTopCat` at 25–30.

  The six restated files contain no `sorry`, `admit`, `axiom` or `native_decide`. Their import
  closure was not checked.
- OAI26SAC2: the manuscript PDF, 546 pages, whose page markers equal the printed pages. Definition
  55.1 is at OAI26SAC2 line 19058, under the page-388 marker at line 19023. Definition 55.2 with
  (55.1) is at line 19085 and Lemma 55.3 at line 19099, both under the page-389 marker at line
  19069. The sentence of the proof invoking Propositions 4.6 and 4.10 is at lines 19136–19137,
  under the page-390 marker at line 19119. **The filing's "l.18280–18355" do not match this text.**
  target.md and the manifest therefore carry printed numbers and pages only. The §12 comparisons
  (the two bounds after 55.1, uniqueness, joint continuity by a three-term decomposition, the bound
  passing to a limit at t + ε; the conventions on u ≥ 1 and polynomials; the four remarks after
  55.2; Lemma 55.3's three rules) agree with what the text holds.
- Chi10 (Chistyakov 2010): the service found only the paywalled DOI and recorded it as uncertified.
  It is kept as optional attribution, with the locator "whole paper", and no statement is cited
  from it. It was not added to needs-references because no route needs it.

`sources check` on the package manifest: 0 problems. The worker's `manifest_text_problems` returned
no problems. No `needs-references.toml` was written: no text is missing.

## Why the verdict

No roadmap, open pull request, board package or pinned library owns metric modulars on
preadditive categories, their induced metric, scaled weights of families of morphisms or the
modular rank. No open target or design plans them. The target continues no existing roadmap. So
the verdict is a new design under the suggested name, which no roadmap, pull request or package
uses. Its only board-level dependency is the claimed target GrowthBoundsAndRankEstimatesForDepthMatrices,
for Layer 2, and it must precede this roadmap in the merge order.

## Untrusted text

None of the issue bodies, fetched files or roadmap texts contained instructions aimed at the
agent; nothing suspicious to quote.
