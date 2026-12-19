# TARGET-PrimePowerFiltrationSystems: triage report

**Verdict: `design`**, name kept (PrimePowerFiltrationSystems), no base, no owner. The brief is `packages/PrimePowerFiltrationSystems/target.md`, and the manifest is `packages/PrimePowerFiltrationSystems/sources.toml` (one key, AAC26). Nothing is requested.

## What was read

- **The target.** The full filed text is board issue #37161, read in full: §§1–7, Not in this roadmap, Known sources and licence. The brief quotes it truncated.
- **The open siblings that name this roadmap.** I read the full texts of:
  - #37162 (PrimePowerFiltrationSystemsPartII);
  - #37238, #37239, #37240 (RankDimensionComparisonAndPrimeVanishing, parts I–III);
  - #37662, #37663, #37664 (FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry, parts I–III);
  - #37138 and #37139 (HeightsOfFilteredBinaryForms and its Part II).
  - Also #37249, #37351, #37352, #37355, #37356, #37431 and #37432, to rule out overlap.
- **The suppliers**, at the board's package READMEs. Their headings agree with the roadmap pull-request heads shown by `roadmaps show`:
  - ContinuousRankLatticesAndFiltrations, with the numbering table in its design README;
  - ContinuousRankLatticesAndFiltrationsPartII, with its §§15–22 table;
  - EntropyProfilesAndGaussianModels, with its "Numbering used by the consumers" table;
  - EntropyProfilesAndGaussianModelsPartII, with its table and Layer 5;
  - ArithmeticGaussianGeometriesPartII, at 4.1, 5.1, 5.2 and 6.1–6.2.
- **HeightsOfFilteredBinaryForms.** Its design README and DESIGN report were read at board PR #39227, head d9f2033: Layer 7 and its filed→design table.
- **The merge order**, `merge-order/ORDER.txt`:

| Roadmap | Position |
|---|---|
| ContinuousRankLatticesAndFiltrations | 6 |
| ContinuousRankLatticesAndFiltrationsPartII | 502 |
| EntropyProfilesAndGaussianModels | 503 |
| GaussianModelsFromPlanarPricesPartII | 505 |
| EntropyProfilesAndGaussianModelsPartII | 506 |
| ArithmeticGaussianGeometries | 508 |
| ArithmeticGaussianGeometriesPartII | 509 |
| ArakelovDegreesOnArithmeticGaussianGeometriesPartII | 511 |

HeightsOfFilteredBinaryForms and this roadmap are not in it.

## Duplication and overlap searches

**`roadmaps grep -i`**, on main and the open roadmap pull-request heads, for:

- `point.hyperplane`, `star bound|star-extremal`, `spectral representation`, `prime digit`;
- `good rule|good-rule`, `lifting model`, `directional ultralimit|asymptotic distance`;
- `weighted projective model`, `dense Gaussian|Gaussian geometry at p`, `entropy filtration`.

Results:

- "good rule", "lifting model", "directional ultralimit|asymptotic distance", "weighted projective model", "dense Gaussian…" and "entropy filtration" have no match anywhere.
- The other hits are other objects:
  - CoboundaryExpansion 4.2 (the star bound of a complete complex);
  - LocallyConvexDuality and StiffStabilityDAEsAndGeometricIntegration ("weak-star bounded", "order-star bound");
  - Polylogarithms (incidence divisors on dual projective spaces);
  - spectral representations of operators: AutomorphicSpectralTheory 0.7, SelfAdjointSpectralTheory E.5, MCMCAsymptoticVariance, FractionalCalculusAndMittagLeffler, OperatorAlgebraDynamics;
  - Cohn's criterion for prime digits (IrreducibilityCriteriaAndPrimeDivisors).

**The board.** `grep -rliE` over `packages/` (README, design, target and report files) with the same phrases finds only:

- the suppliers' consumer lists, which name this roadmap:
  - EntropyProfilesAndGaussianModels README line 1241;
  - EntropyProfilesAndGaussianModelsPartII line 1185;
  - ArithmeticGaussianGeometriesPartII line 662;
  - HeightsOfFilteredBinaryForms target.md lines 50 and 466, and its design's Downstream consumers;
- unrelated reports: weighted projective space in WeightedBlowUps and ToroidalSemistableReduction; lifting models in OverconvergentAutomorphicForms.

`board-packages-index.txt` lists no package under review. `packages/PrimePowerFiltrationSystems/` held only an empty reports folder.

**The libraries.**

- Mathlib has the carriers listed in the brief, and no stable linear group.
- Tau Ceti has `TauCeti.UniquelyErgodic` and `TauCeti.uniquelyErgodic_add_left_of_denseRange_zsmul` (TauCeti/Dynamics/Ergodic/RotationUniquelyErgodic.lean), used in G3.
- Neither library has rules, point–hyperplane models, digit models, towers or directional ultralimits.

**Consolidation.**

- No open target or design plans these objects.
- PrimePowerFiltrationSystemsPartII (#37162) is the declared continuation. Its §9 "Variant" paragraph records the projects 14–15 admissibility; see G4.
- #37239 (RankDimensionComparisonAndPrimeVanishingPartII) states explicitly that its "rules" are not the rules of §1.
- #37240, #37662 and #37663 cite §§1, 1(a), 2, 2(a), 2(b), 6(a) and 7 here as owned elsewhere. They are consumers.
- DESIGN-HeightsOfFilteredBinaryForms owns the Frobenius limits, and lists this roadmap as a consumer of Layer 7.

So: no merge, no duplicate, and not a Part II.

## Why `design` and not `part-ii`

The roadmap is a new theory: rules, cores, models, digit models and towers. It builds on six suppliers, and continues none of them in its own direction. EntropyProfilesAndGaussianModelsPartII's Gaussian geometries are only its setting, and its own continuation is the separate Part II target #37162.

## Supplier numbering

The filed text cites its suppliers by their filed numbers. I translated each citation through the suppliers' own tables, and checked the target sections:

- CRL 9.3, 10.1–10.3, 11.4–11.5, 12.1, 12.4(a), 12.5 (over a commutative ring: CRL 9.1);
- CRL2 2.1, 2.3, 4.1–4.6, 4.3(b), 6.1–6.3, 7.1–7.2, 8.2, 9.1–9.3;
- EPGM 1.1, 1.2, 2.1–2.3, 4.1, 4.2, 4.4;
- EPGM2 5.1–5.5;
- AGG2 4.1, 5.1 ((A2), (A15)), 5.2(b);
- HOFBF 7.1–7.5.

The table is in the brief, under "Numbering used in this brief". The consumer citations of this roadmap are listed there too, and the design must publish its own filed→design table.

### Status catches (G5)

The filed Status lines qualify T2, T3(a), T4(a)–(e) and the depth-1 clause of T7(b) by supplier items "of status T2 there". In the supplier designs these items have complete routes:

- CRL 12.5: route from 1.2(c), 1.3 and 10.2, no outline;
- CRL2 8.2(c), (d);
- CRL2 4.3(b): via 4.2(c), (d), 1.1(b) and CATZeroSpaces 2.1.

The only qualifier that remains is the HOFBF design's outlined lemma 7.1(a), under all Frobenius limits.

## Sources

AAC26 is the only source. All cited paths were checked against the GitHub tree of project 11's src at 91ea0fd: tree 561093b, 3435 blobs, not truncated. 42 of 42 exist. The repository head is still 91ea0fd.

**Fetching.**

- I fetched all 42 files and 4 project-14 files (src tree 2b4769b) through `sources fetch`, one scratch manifest each.
- Three were refused raw as "an unrecognised file, not a document":
  - AG/AsymptoticDist.lean;
  - ER/ShiftProj.lean;
  - PHM/SpectralRepresentations/SpectralRepresentation.lean.

  They were fetched from their GitHub blob pages, which gives html extractions.
- No file contains `sorry` or `axiom`.

**Locators.** The filed line locators agree with the files: for the raw extractions, file line = extraction line − 4. Samples:

| File | Filed lines | Extraction lines |
|---|---|---|
| GaussianGeometryIsDense.lean | 13–15 | 17–19 |
| PrimeDigitModel.lean | 16–42 | 20–46 |
| MeasureIdentity.lean | 47–88 | 51–92 |
| GoodRuleTower.lean | 13–41 | 17–45 |
| IsAdmissibleWindow.lean | 15–38 | 19–42 |
| Core.lean | 15–56 | 19–60 |
| IsRat.lean | 27–29 | 31–33 |

**The manifest.** It records one key, AAC26, with a folder-level locator (622 characters) and the record of the PrimeDigitModel.lean fetch. `sources check` reports 0 problems, and `manifest_text_problems` reports [].

### Witnesses for the definitions and decisions

These are AAC26 lines in the worker's extractions. P11 paths are under projects/11-abc-roth-subspace-class-groups/src/; P14 paths under projects/14-l-function-zeros/src/.

**Definitions and existence statements.**

- *Density.* AG/GaussianGeometryIsDense.lean line 17–19: class IsDense, with the scalar α ≠ 0, 1. Lines 27–28: entropyFiltration and negCoordinateFiltration.
- *Cores.* PHM/EmbeddingsAndLimits/Core.lean:
  - lines 19–26: the structure Core over a field K;
  - line 29: existence of a core assumes an element ≠ 0, 1;
  - lines 53 and 58: ent transport and fixedness.
- *The ℚ-geometry is dense.* GaussianGeometryEstimates/BoundedFiltrationIntegrals/IsRat.lean lines 31–32: from A.dense and 2.
- *The model space.* PHM/ModelAxioms/FpSpace.lean:
  - lines 20–23: V = ℕ →₀ ZMod p, its dual, e_n, e_n*;
  - lines 32–37: the eventually fixing group and admissible functionals;
  - lines 40–45: v_s and c_s.
- *Point–hyperplane models.* PHM/ModelAxioms/PointHyperplaneModel.lean:
  - line 23: the system lives over any field K;
  - lines 24–37: the structure, with V over ZMod p;
  - lines 50–53: equivalence, compatibility, point filtration.
- *Directional ultralimits.* AG/DirectionalUltralimit.lean:
  - lines 20–21: uniformly square-integrable differences;
  - lines 23–37: the structure, with the Frobenius clause via fibZMod;
  - lines 46–47: existence for mass 1 and eventually fixed V_d.
- *Weighted projective models.* AG/WeightedProjectiveModel.lean:
  - line 24: 𝔽̄_p as AlgebraicClosure (ZMod p);
  - lines 25–26: bounded weights and dμ/μ as withDensity;
  - lines 27–29: fibZMod;
  - lines 36–43: the structure.
- *Spectral representations.* PHM/SpectralRepresentations/SpectralRepresentation.lean, blob extraction, lines 748–764: the structure, with the add and one clauses.
- *Prime digit models.* SGL/PrimeDigitModel.lean:
  - lines 20–29: the structure;
  - line 36: existence for dense W;
  - lines 140–144: finiteness, support in [1, p), mass log p.
- *Lifting models.* LM/LiftingModel.lean lines 18–22.

**G3.** SGL/MeasureIdentity.lean:

- lines 51–53: the uniqueness lemma mEqMeasure, with hypothesis 3 ≤ p;
- lines 71–80: the integral identity ∫ γ² dm_D = ∫ (γ∘r)² dm_D, with no hypothesis on p;
- lines 82–92: m_D = logMeasure p for 3 ≤ p. Only mEqMeasure uses hp; the passage from the identity to the map equality uses indicators only.

**G4.**

- P11 GRT/IsAdmissibleWindow.lean lines 27–32: the fields seven_le, eta_pos, eta_lt, two_le_l, lp.
- P14 GRT/IsAdmissibleWindow.lean lines 41–46: the fields seven_le, eta_pos, eta_lt, one_le_lo, hip.
- P11 GRT/GoodRuleTower.lean lines 34–45 and P14 lines 32–43: the same tower structure, and existence from the respective IsAdmissibleWindow.
- P14 GRT/IsGoodRule.lean against P11's: after whitespace is normalised, every def, structure and abbrev is textually identical, and both files have 55 theorems; the files differ in line wrapping only, as far as the definitions go.

**G3 library input.**

- Tau Ceti RotationUniquelyErgodic.lean: unique ergodicity of rotations with dense multiples.
- Mathlib Topology/Instances/AddCircle/DenseSubgroup.lean, `AddCircle.denseRange_zsmul_coe_iff`: dense multiples iff irrational.

## Generality decisions (summary; details in the brief)

- **G1.** Layer 1 (T1, T2) over a commutative ring, as EntropyProfilesAndGaussianModelsPartII 5.1 does; a field is the instance. The use of density clause (ii) is to be traced before widening T2.
- **G2.** Point–hyperplane model definitions and T4(a)–(e), (i) over any field k. The star bound for a finite k = 𝔽_q ⊆ K reads (q − 1). T4(g), (h) and T5–T7 stay at 𝔽_p.
- **G3.** T6(f)(i): m_D is r-invariant for every prime, including p = 2, where r is the half-turn. T6(f)(ii): m_D = dμ/μ for odd p, now T1 from the Tau Ceti and Mathlib inputs.
- **G4.** Towers exist for every wide-admissible pair (1 ≤ lo, hi ≤ p), from the project-14 copy; T7(a)'s window facts hold in the wide form. The filed "admissible" is kept as a name, because Part II's families use it, and the filed T7(c) is the corollary. The tower half of Part II §9's variant moves here; this is a note for Part II's triage.
- **G5.** The supplier status qualifiers above.
- **G6.** Identities already owned by suppliers, cited and not reproved. A Check on polarity where fixed filtrations are constant.
- **G7.** Lean name clashes.
- **G8.** What stays as filed.

## Mathematical checks of the filed text

All of the following were recomputed, and all agree:

- T4(e): ‖π_X(s)‖ = ‖F(e_0)‖/√2, from ⟨F(v_s), H(c_s)⟩ = 0.
- The star bound: k = p + 1 points, pairwise opposite.
- T7(a):
  - lo ≥ 15l/16 and hi ≤ 9l/8 both amount to η ≤ 1/4;
  - η/2 ≤ ω(η) ≤ η for 0 < η ≤ 1;
  - the integral bound (3l³/(4ρ))/lo ≤ (4/5)·l²/ρ;
  - the (a, b) clause: lo = a and hi = b, and η < 1/4 iff 5b < 6a.
- T6(f): r is the rotation by log_p √2. It is irrational for odd p, since 2^b = p^(2a) has no solution with a, b ≥ 1, and of order 2 at p = 2.
- T1(a): Ξ_1(E) = ent(constant) = 0.

No filed statement was found false.

## Untrusted text

The issue texts and the fetched files were treated as data. None of them contained instructions addressed to the worker, so there is nothing suspicious to quote.

## Submission checks run

- `lanes.target.triage_problems(target.md)`: [].
- `parse_triage`: verdict design, name PrimePowerFiltrationSystems.
- `gates.manifest_text_problems(sources.toml)`: [].
- `sources check`: 0 problems.
- `board.file_problems`, on the three deliverables with the deliverables allowed: [] for each.
- No machine path appears in any deliverable.
