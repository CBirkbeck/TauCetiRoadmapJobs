# TARGET-GrowthBoundsAndRankEstimatesForDepthMatricesPartII: triage report

**Verdict: `part-ii` on GrowthBoundsAndRankEstimatesForDepthMatrices.** The name is kept as filed.

## Why this verdict

- **The base.** The filing is Part II of a four-part family. Its base, Part I, is the board design
  DESIGN-GrowthBoundsAndRankEstimatesForDepthMatrices (job #50401). That design was submitted as
  board pull request #50421 (head d9bbf43). I read its README, plan.json and sources.toml there.
  - The base owns the growth classes (1.1), finite fibres and covers (1.3) and gradings (3.13).
    The filing's inputs (P1)–(P5) cite exactly these.
  - The base's Summary and Downstream consumers name this part as the one that uses them for
    weight systems, delay intervals and path counts.
  - The filing restates none of the base.
  - So this target continues the base in the same direction, and the new roadmap starts where the
    base stops. This matches the verdicts already given to the other Part IIs whose base is a board
    design (PositiveHermiteInterpolationPartII, ContinuousRankLatticesAndFiltrationsPartV,
    MinimalCostLiftsPartII).
- **Not a merge.** I compared the target with every open target and design by object. I read the
  full issue texts of #50380, #50376, #50381 and #50382, and the board files of the designs named
  below.
  - No other entry plans summable matrices of arrows, weight systems, labels, depth weights or
    path sums.
  - RelayPathsAndTimeProjections (#50380) §§9–10 has finite matrices of signed path multisets over a
    category enriched in commutative monoids, with delays of relay paths. It has no summability, no
    weight system and no depth shapes. It is a neighbour, not an overlap.
  - ControlledMatricesAndLicensedPresentations I and II (#50376, #50381) treat idempotent matrices
    over rings modulo ideals. They cite the base (§§1–3) and not this part.
  - OperatorCostsGaugesAndLogVolume (design #50409) §§5–8 defines the concrete weight of S2
    Definition 55.2 for metric modulars. Its target excludes "the rest of S2 Lemma 55.3 (sums along
    paths, matrices, series)", and Part II states only the abstract laws. So they are neighbours.
  - BandsAndRealizationOfWideSystems (#50404) and PairedComplexesAndTheCapacityDeterminant (#50412)
    share only the setting of a preadditive category.
- **Not a duplicate.** Nothing on main, in the 162 open roadmap pull requests, on the board or in the
  pinned libraries owns these objects (searches below).

## What I searched

**Roadmaps** (`roadmaps grep`, main plus every open head, case-insensitive):
- `weight system`: only unrelated uses (modular weights, GRH window bounds).
- `propagator`: quantum field theory, the fractional Fourier transform and hidden-state elimination.
  Narrowed to propagators with delay, depth or label: only relativistic quantum field theory.
- `depth matri`: LocallyAnalyticDistributions ("identity depth matrix", a different object).
- `depth shape`, `summable matri`, `matrices of arrows`, `semidirect product of semigroups`,
  semidirect products of monoids, `delay interval`, `support function of an interval`: no match.
- `chain bound`: ArakelovDegreesOnArithmeticGaussianGeometries §3.4 and
  ArithmeticTensorProductFormulaPartV §7.2, both on elimination chains or frames. Unrelated.
- `path expansion`: QuantumCircuitsAndFaultTolerance (fault paths). Unrelated.
- `infinite matri`: HausdorffSummability (scalar summability matrices) and CategoricalOperatorAlgebras
  (amplified operator matrices, explicitly not infinite sums). Unrelated.
- `ComposableArrows`: AlgebraicModuliForArithmeticGeometry Needs lines only.
- "continuous in each variable": no topologized preadditive category anywhere.
- `summable families of morphisms` and `matrices of morphisms`: DGAInfinity and
  MonoidalSupercategories, both finite.
- The EnrichedCategories README (main) has no matrix category over topologized Homs.

**Board.** `board-packages-index.txt` lists no package under review. The merge order has no family
member. I searched `open-pull-requests.md` for the consumers named in the filing
(RankTestsAndFrameConditions, MomentBoundsTimeOperatorsAndPrecision,
GluingCellsAndDecayOfTheTruncatedCharacteristic, CostsOfOperatorsAndHalfSpaceProjectors,
WeightedTowersAndComparisonOfGrowthLevels, ClocksAndRealizationsOfPropagators,
LeadingTermsOfLFunctionsOfAbelianVarieties, GrowthBoundsAndRankEstimatesForDepthMatricesPartIII).
I also searched the merge order, the board packages, main and the board issues. None exists anywhere.

**Libraries.** I checked every declaration named in the filing against the pinned builds: the
`.ilean` declaration tables of Mathlib and Tau Ceti, then the sources for names the tables omit.
- All exist. The `to_additive`-generated names (`HasSum.sigma`, `HasSum.prod_fiberwise`,
  `Pi.hasSum`, `Pi.tsum_apply`, `Summable.map_tsum`, `tsum_eq_single`, `tsum_fintype`,
  `Summable.tendsto_atTop_zero`, the additive `IsTopologicalGroup.regularSpace`, and the rest) come
  from their multiplicative originals in Mathlib/Topology/Algebra/InfiniteSum/ and
  Mathlib/Topology/Algebra/Group/Pointwise.lean.
- `CategoryTheory.Linear.smul_comp`, `comp_smul` and `CategoryTheory.Functor.map_id` are fields.
- `CategoryTheory.Limits.zero_comp` is a field of `HasZeroMorphisms` with its simp lemma.

Searched by object:
- **Infinite matrices of morphisms, topological preadditive categories.** No `HasSum`, `Summable`
  or `tsum` in Mathlib's or Tau Ceti's CategoryTheory folders beyond one groupoid-mass file. No class
  of preadditive categories with topological Hom groups. Mathlib's `Matrix` products need finite
  index types. So §2 has no owner beyond its finite case `CategoryTheory.Mat_`.
- **Conjugation by isomorphisms (§4).** Mathlib `CategoryTheory.Iso.homCongr` with
  `homCongr_comp`, `homCongr_refl`, `homCongr_trans` and `homCongr_symm`, and the linear
  `CategoryTheory.Linear.homCongr` and `CategoryTheory.Linear.units_smul_comp`. These are the
  entrywise owners the filing misses. I recorded them under Suppliers.
- **Support function (§8(a)).** Tau Ceti `Set.realSupportFunction_segment` and
  `Set.realSupportFunction_pair` give s_l directly, as the real support function of the segment
  [e^(−b), e^(−a)] on ℝ. The filing cites only the EReal-valued `TauCeti.supportFunction_convexHull`.
  Recorded under Suppliers.
- **Semidirect products (§8(c)).** Mathlib's `SemidirectProduct` needs groups (`[Group N] [Group G]`,
  `φ : G →* MulAut N`). Tau Ceti's CategoryTheory/Monoidal/SemidirectProduct is about monoidal
  categories. Neither library has the monoid or semigroup case, so the filed general statement stays
  in place.
- **Labels, propagators, weight systems, depth shapes.** No Tau Ceti declaration has such a name, or
  the objects themselves.

## The base's ids, checked

The base design numbers its sections k.n with n the filed §n. I matched each filed input to its
clause in the base README at d9bbf43:
- (P1) is the Notation plus the last bullet of 1.1(a). That bullet lists the ℓ inequalities the
  filing calls "Part I §1, Route".
- (P2) is 1.1(a).
- (P3) is 1.1(b)(i)–(vi), 1.3(a) and 1.3(d). The base adds 1.1(b)(vii), unused here.
- (P4) is 3.13(a) and 3.13(c)(i)–(v); G1 also uses 3.13(b).
- (P5) is 1.3(c).

The base's Conventions state the growth classes and gradings for index types in every universe.
Tame systems (base 1.6) are a different object from the weight systems of §6, and the filing does
not use them. The base's 1.6 route uses the chain composite through Mathlib's
`ComposableArrows.mkOfObjOfMapSucc` and the collection's map_chain. It owns no section on
composites, so §1 here plans nothing the base plans.

## Sources and locators

All three keys were fetched through the sources service into `sources.toml`: `author-page`,
certified. `sources check` reports 0 problems, and nothing is missing.

**OAI26lib**, at commit 0364b3e, the base's commit. I compared the blob hashes of seven of this
part's files with the December 31 head a2bbc6f; all were identical. The key file is
BSD/Depth/Chain.lean. I fetched 16 more files through the service into scratch manifests, so the
package manifest keeps one key. None of the 17 contains sorry or axiom.

An extraction line N is file line N − 4. The filed Source lines are file lines. Checked:
- TopCat.lean:21 is `IsTopCat` (extraction line 25);
- System.lean:17 is `WSys`, :30 is `Law` and :76 is `LawLinear`;
- Label.lean:87 is `ChainBound` (extraction line 91), with `chain` and `chainBound_chain` after
  it;
- Regular.lean:148 is `Label.ChainBound.phi` and Regular.lean:263 is `Label.excursion` (extraction
  lines 152 and 267);
- Chain.lean:110 is `MPath.slackGrading`; :337 is `vertices`, :346 is `DWt.subpath_series`, :372 is
  `DWt.subpaths_bound`, :394 is `DWt.subpaths` and :464 is `DWt.chain_bound` (extraction line 468);
- Mat.lean:35 is `Mat`; MatChain.lean:296 is `PathsOK.cons`;
- MPathCount.lean:25 is `radius` and :65 is `grading`;
- Shape.lean: `Shape` has `ι : Type`, the lowest universe, and the moderate ball count.

The laws of `WSys.Law` are the twelve filed laws, with `J : I → Type` in the series law. DepthCat.lean
holds the category of propagators (`DWt.comp`, `DBound.pair`, `DBound.triple`, the delayed-morphism
API). The filing does not list that file.

**OAI26SAC2.** Page markers equal printed pages: the running head "Synthetic arithmetic cohomology
II 391" follows the page-391 marker.
- Definition 55.2 and Lemma 55.3 are on p. 389 (OAI26SAC2 lines 19085, 19099).
- The §55.2 entry convention and Definition 55.5 are on p. 390 (lines 19150, 19160).
- Theorem 55.6 with its proof is on p. 391 (lines 19172–19208).
- Corollary 55.13 is on p. 394 (line 19323).

Theorem 55.6 states three things: the additive category of propagators, the graph form with
composed labels joined by hull and largest budget, and limits. Lemma 55.3(1) states the directed
acyclic graph form. These are the basis of the boundary note and of G2.

**OAI26SAC3.** Definition 39.1 is on p. 273 (OAI26SAC3 line 13346); Lemma 39.2 and Theorem 39.3 are
on p. 274 (lines 13358, 13389).

The filed "l." numbers (e.g. l.18305 for Definition 55.2) are not lines of the service's extraction.
The design cites by number and printed page.

## Generality

- **G1, universes.** The Lean fixes three things in `Type`: tags, the series sets J_i and shape
  index types. I proposed the transfer of law (12) and §§7(d), 12(f) to sets in the universe of the
  index sets. The route goes through the base's codes (3.13(b)), law (1) and `Equiv.tsum_eq`. This
  mirrors the base's G1.
- **G2, directed acyclic graphs.** This is S2 Lemma 55.3(1) and the second sentence of
  Theorem 55.6. I checked that it follows from the chain estimate over the pairs (i, γ), the rules
  §12(a) and §10(a), and the finite-sum rule §12(f). The canonical join label is regular because the
  chain labels are bounded by one polynomial in |u(i)|, uniformly in γ. With no path, the sum is 0
  and the label β.
- **Not proposed: the category of propagators.** Its Lean is in a file the filing does not list,
  and the filing says "no category". So the family part that files DepthCat.lean owns it. I
  recorded this as a boundary and a risk, not as a final target, to avoid two owners.
- **Already at full generality.** §§2–4 are stated for arbitrary families, beyond the Lean's depth
  sequences, and §4(c) for any commutative semiring. The path-sum estimate §16(c) needs only (T); the
  identification with the iterated product (§17) is what needs (TP).

## Suspicious text

None. The filing and the fetched files contain no instructions aimed at the worker.

## Files written

- `packages/GrowthBoundsAndRankEstimatesForDepthMatricesPartII/target.md`;
- `packages/GrowthBoundsAndRankEstimatesForDepthMatricesPartII/sources.toml`;
- this report.

No `needs-references.toml` was needed.
