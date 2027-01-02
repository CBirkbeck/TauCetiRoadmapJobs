# Triage report: TARGET-PlacedFormatsAndFrequencyMeasuresPartII (board issue #50379)

**Verdict:** `part-ii`, name PlacedFormatsAndFrequencyMeasuresPartII, base PlacedFormatsAndFrequencyMeasures.
The brief is `packages/PlacedFormatsAndFrequencyMeasuresPartII/target.md`; the manifest is `sources.toml` in
the same folder.

## What I read

- The whole filed text (`packages/PlacedFormatsAndFrequencyMeasuresPartII/filed.md`).
- Part I's triage (`packages/PlacedFormatsAndFrequencyMeasures/target.md`).
- Part I's submitted design, at board PR #50443 (head efffc2f, read with `gh api` as data):
  - ids k.n = filed §n;
  - Layer 0 with 0.1–0.2;
  - 2.6(a), which defines t-intermediate points for every real t;
  - 4.12(b), the temperature ultrafilter.
- The filings of the two consumers, as data: Part III (#50383) and SpectralGatesAndWittVectorTests
  (#50385).
- Roadmaps, at the open heads by `roadmaps show`:
  - ArithmeticTensorProductFormula (#7719), PartII (#7877) and PartX (#8408);
  - CATZeroSpaces at #8408, and StandardDistributions at #7877;
  - PressureLawsAndTaggedPackets (#7656) and its Parts III (#8415), IV (#8422), V (#8425), VI (#8419)
    and XII (#8367);
  - MetricUltraproductsOfNormedRings (#7675);
  - on main: ContinuumRandomTrees, LowRankRandomizedAndTensorApproximation, FubiniStudyMeasure,
    RepresentationTheory/CompactGroups and PadicFunctionalAnalysis.
- Board briefs:
  - HeightBoundedTensorPrices (and Parts II–IV);
  - ProjectionValuedMeasuresOnRankedRings, target and filing;
  - SimultaneousArithmeticRealization;
  - SpectralPointsOfPlacedTensors.

## Searches (roadmaps grep over main and every open head, READMEs; board briefs by grep)

| Query (regex, case-insensitive) | Result |
|---|---|
| `tripod` | ArithmeticTensorProductFormulaPartX §§3.1–3.2, 4.1–4.3 (tripod, lines, groves, charts, tripods data); CATZeroSpaces §6.4 at #8408 (wedge of rays); otherwise examples only |
| `wedge of (pointed\|metric)\|metric wedge\|wedge sum` | only topological wedge sums (GeneralizedCohomology, `TauCeti.WedgeSum`); no metric wedge of arbitrary pointed metric spaces |
| `multivariate Laplace\|Laplace law on\|symmetric Laplace\|Rayleigh` | nothing on the multivariate Laplace law (Rayleigh quotients only) |
| `ν_t\|frequency measure` | ArithmeticTensorProductFormula's Scope, which plans ν_t for PartII; ArithmeticTensorProductFormulaPartII Layer 1 owns them (found by reading) |
| `idempotent-valued\|finitely additive (spectral\|idempotent)\|…` | no match |
| `exp\(−b\)\|logarithmic norm filtration\|level b of` | no match |
| `shuttle\|transport relation` | AbelianDualityOnToriPartII "shuttles" (another object); unrelated "transport relations" |
| `Galois-closed\|extentClosure\|upperPolar` | no match |
| `t-intermediate\|intermediate point` | unrelated; ArithmeticTensorProductFormulaPartII says "at fraction t" (found by reading) |
| `\breels?\b` | PressureLawsAndTaggedPacketsPartIV §2.2 (reels of shots), used by HeightBoundedTensorPrices and the SAR family |
| `unique invariant probability…\|homogeneous space…` | FubiniStudyMeasure §1.2 applies Tau Ceti `MeasureTheory.eq_measure_univ_smul_map_smul_const`; Markov-chain uniqueness elsewhere |
| `hyperplane arrangement\|sign regions?\|chambers…\|sign vectors?` | nothing on chamber decompositions (only topological combinatorics and knot sign vectors) |
| `countably incomplete` | MetricUltraproductsOfNormedRings Conventions and Layer 5; ContinuousRankLatticesAndFiltrationsPartII |
| `least nonnegative residue\|integral box\|Box_n\|box of side` | PressureLawsAndTaggedPackets (Hartley cubes "in place of a basis box"), PLTP IV §4.8(c), PLTP XII §0.4(b); no basis box in a ring of integers |
| `Minkowski … equality\|strictly convex … ℓp` | no match |
| `contractive (algebra )?homomorphism\|power-multiplicative norm` | unrelated power-multiplicative facts (PadicFunctionalAnalysis, PerfectoidSpaces, MUNR) |
| `cells? of a scene\|projections onto cells\|prism…\|cell projection` | PressureLawsAndTaggedPackets §1.1 (cells), PLTP VI (stages); prisms of PLTP III §3.7 (Witt prisms) and prismatic cohomology |

Pinned libraries:
- Every Mathlib and Tau Ceti name the filing cites is in a declaration index of the pins (about 1.5
  million declarations, built earlier on this worker after the current manifest), or is generated:
  - `Finset.inf_induction` by `@[to_dual]` from `sup_induction`;
  - `IsUltrametricDist.norm_add_le_max` and the additive `closedBall_openSubgroup` by
    `@[to_additive]`;
  - `Isometry.dist_eq` as an alias of `isometry_iff_dist_eq`.
- Extra finds:
  - Mathlib `Isometry.withLpProdMap` (Analysis/Normed/Lp/ProdLp), the two-factor ℓᵖ product of
    isometries. There is no `PiLp` version.
  - Tau Ceti `MeasureTheory.eq_measure_univ_smul_map_smul_const` and
    `map_smul_const_eq_of_isPretransitive` (MeasureTheory/Group/Action), which are filed §3(f).
  - Tau Ceti `TauCeti.haarProb` (RepresentationTheory/Compact/Haar).
  - Tau Ceti `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm` and
    `ProbabilityTheory.HasLaw.indepFun_sphereDirection_norm_stdGaussian`, which are the polar step of
    filed §3(c).
  - Mathlib's `BooleanAlgebra {a : R // IsIdempotentElem a}` in Algebra/Order/Ring/Idempotent.
- Tau Ceti has no multivariate Laplace law (Probability/Distributions lists MultivariateT,
  MultivariateLogNormal and others) and nothing on tripods or metric wedges. Its "tripod" hits are in
  graphs and topology.

## Findings, section by section

- **§1(a)–(b)** = ArithmeticTensorProductFormulaPartX §3.1.
  - The star on {0, 1, 2} with rays, lines, scaling and reversal.
  - The scaling is the origin when tr ≤ 0, which is exactly the filed δ_t for every real t.
  - Lines are isometric, and any two points lie on one line.
  - CATZeroSpaces §6.4 (at #8408) is the wedge of rays. The filed general wedge of pointed metric
    spaces is stated nowhere. It becomes addition A2 and is not needed by any route.
- **§1(c)–(e)** are new in this generality (any base, any index type, pages of all of d). For B = ℝ^m
  and finite d they specialise ArithmeticTensorProductFormulaPartX §3.2 (groves, charts, the
  two-groves clause) and CATZeroSpaces §6.5.
- **§3**:
  - ν_t and Λ are ArithmeticTensorProductFormulaPartII §1.1. I checked equality of the definitions:
    - √(2V) with V exponential is Rayleigh, so (2/t)·Σ_(n≥1) law of (t/n)·R·G is the filed series.
    - The image of Lebesgue measure under r ↦ √(2π)/r is √(2π) times its image under r ↦ 1/r.
  - Λ is also PressureLawsAndTaggedPackets §1.2.
  - w is ArithmeticTensorProductFormula §1.1, which is √(2π) times LowRankRandomizedAndTensorApproximation
    §3.1.
  - SL(m, S) is not stated. StandardDistributions §3.11(b) has the projection case m = 0, S = b²·I,
    and §11.6 the mixture laws. So it is addition A1.
- **§4** = the bands of PressureLawsAndTaggedPackets' Conventions and §1.2. The library file is
  HBand.lean with structure `Band`. Only the non-strict sub-interval and the growth I[x] are new.
- **§5**: no owner. PLTP IV §4.8(c) and PLTP XII §0.4(b) use Hartley cubes and say so.
- **§6**: the cells here are a strict subfamily of PressureLawsAndTaggedPackets §1.1's cells.
  - The Check: {⟨e, ·⟩ > 1, ⟨f, ·⟩ < 0} is a cut of a set avoiding 0 by (f, 0), which is allowed
    there. A facet of its closure spans a hyperplane through 0, so it is no finite intersection of
    open half-spaces with nonzero intercepts.
  - OAI26RHE Definition 3.63 (p. 186; OAI26RHE line 9548) has this roadmap's family.
- **§§7–14** have no owner, with these Comparisons:
  - §8 against ProjectionValuedMeasuresOnRankedRings §4(a)–(b) (board design; set algebras, with a
    rank);
  - §§9, 11, 13, 14(a) against PressureLawsAndTaggedPackets §1.3 (signal models, symbols, words) and
    against PLTP V/VI (stages);
  - §10 against Deep_k of PressureLawsAndTaggedPackets §1.4.
- **§15**: no owner.
  - D_t ≥ 0 with equality exactly at intermediate points is the reverse of the CN inequality
    (CATZeroSpaces §1.1; ArithmeticTensorProductFormulaPartII §§4.5–4.6).
  - "At fraction t" in ArithmeticTensorProductFormulaPartII Layer 4 is Part I's notion for
    t ∈ [0, 1].
- **§16(a)** = MetricUltraproductsOfNormedRings Conventions ("Countably incomplete filters": a witness
  n with n → ∞ along the filter) and LengthSpacesAndPointedLimitsDictionary §1.7.
- **§§16(b)–17**: reels of label factors are new. PressureLawsAndTaggedPacketsPartIV §2.2 reels are
  families of shots indexed by clocks, another object with the same name.

## Why part-ii, and not duplicate, merge or design

- **Not a duplicate.** The owned pieces (§1(a)–(b), the definitions of §3, §4's bands, §16(a)) are
  recalls that keep the consumers' ids. Most of the target is owned nowhere, as listed above: §5, §§7–15
  and §§16(b)–17, and §§1(c)–(e), 2 and 6 in this generality.
- **Not a merge.** I went through the board's open targets and designs (the list in the brief), by
  object:
  - Part III and SpectralGatesAndWittVectorTests are consumers: their filings cite Part II by filed §n.
  - HeightBoundedTensorPrices (board design) uses ArithmeticTensorProductFormulaPartX's tripods and
    PressureLawsAndTaggedPacketsPartIV's reels. Its "pages" Pg(S) are placed-tensor classes.
  - SimultaneousArithmeticRealization's cells are rectangles with cores.
  - ProjectionValuedMeasuresOnRankedRings shares only §8's set-algebra case, inside another theory
    (ranked rings, σ-additivity), so it gets a coordination note.
  - The rest (PositiveHermiteInterpolation, IndAndProObjects, PairedComplexes, the flag and ramp
    families and others) have no common object.
  - The PressureLaws and ATPF parts are content PRs, not board targets. Their overlap is handled by
    citation.
- **Part II rather than a new design.** The filing is Part II of a three-part family whose Part I
  (triaged `design`, design submitted) supplies the label factors, Freiman homomorphisms, scored
  layouts, t-intermediate points and temperature ultrafilter of §§15–17, all cited by filed §n.

## Decisions recorded in the brief

- Ids k.n with n = filed §n: 1.1–1.2, 2.3–2.5, 3.6–3.7, 4.8–4.9, 5.10–5.14, 6.15–6.17, then a closing
  comparison. Part III cites §§2(b), 2(c), 3(a)–(c), 18; SpectralGatesAndWittVectorTests cites §§1, 2,
  4.
- Generality G1–G3: cells and partitions in every finite-dimensional real inner product space;
  projection systems and band algebras for X(B, d) with B finite-dimensional Euclidean and d finite;
  boxes for a free ℤ-module with a basis. The filed forms stay as their instances.
- Additions: A1, SL(m, S), to StandardDistributions Layer 11; A2, the metric wedge, to
  ContinuumRandomTrees Layer 1.
- The filed in-place general facts stay in place: 1.1(d)(2), 3.7(d), 4.8 and 5.13(b).
- §3(f) and the polar step of §3(c) are cited from Tau Ceti and StandardDistributions §12.1.
- Merge order: after Part I, and after the latest roadmap compared, PressureLawsAndTaggedPacketsPartVI
  (621). Otherwise after ArithmeticTensorProductFormulaPartX (614).

## Sources

All sources were fetched through the sources service, licence class author-page (openai/math,
Apache-2.0), all certified:
- OAI26lib, keyed by BSD/H/Placement.lean at 0364b3e. The other nine H files were fetched into a
  scratch manifest, so the package keeps one key.
- OAI26AHP at 0364b3e: the same sha256 as Part I's entry.
- OAI26RHE at 25d68c0: the same sha256 as the 65 other packages' entries.

Checks:
- **Filed Source ranges.** I checked the start and end of every filed Source range against the
  library files with a scratch script (file line = extraction line − 4). Each range begins and ends on
  the declarations it names. Examples:
  - Pr:20 is `structure Prism` (OAI26lib Prism.lean, extraction line 24);
  - Ce:25 is `inductive IsCell` (Cell.lean line 29);
  - BA:82 is `structure Shuttle` (BandAlg.lean line 86);
  - Re:325 is `def defect` (Reel.lean line 329).
- **Printed pages** equal page positions in both manuscripts:
  - OAI26RHE Definition 3.1 is p. 113 (line 5703);
  - Definition 3.4 is p. 114 (line 5730);
  - Definition 3.57 is p. 178 (line 9169);
  - §3.4.9.1 and Definition 3.63 are p. 186 (lines 9542, 9547);
  - OAI26AHP: the paragraph before Definition 3.6 is p. 10 (line 494), Definitions 3.10–3.11 are
    pp. 11–12 (lines 576, 583), and reference [26] is p. 34 (line 1820).
  - The filed PDF line numbers (for example 5475–5485 for Definition 3.1) do not match the text of
    the PDF, so the brief says to cite printed numbers.
- The filed "build/main.tex" locator (TeX source) was not fetched; Definition 3.57 suffices.

Two failed attempts without `--licence-class author-page` wrote `[[missing]]` entries for OAI26AHP and
OAI26RHE. The retries with the flag succeeded, so I removed that scratch file. No text is missing and
there is no needs-references request.

## Suspicious text

None. The filing and the fetched files gave no instructions.
