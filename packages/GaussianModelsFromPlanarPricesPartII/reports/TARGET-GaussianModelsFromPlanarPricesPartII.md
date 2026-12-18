# TARGET-GaussianModelsFromPlanarPricesPartII: triage report

**Verdict:** `part-ii`. Base: GaussianModelsFromPlanarPrices. Name kept: GaussianModelsFromPlanarPricesPartII. Owner: none.

**Deliverables:**
- `packages/GaussianModelsFromPlanarPricesPartII/target.md`;
- `packages/GaussianModelsFromPlanarPricesPartII/sources.toml` (one entry, AAC26);
- this report.

No `needs-references.toml` was written: nothing the roadmap needs is missing.

## What was read

- **The filed text.** The brief truncates the statement, so the full text was read from board issue #37051 in TauCetiProject/TauCetiRoadmapJobs: filed §§13–22, "Not in this roadmap", "Why it matters", "Known sources" and "Licence class".
- **The base.** The base design README, `plan.json` and triage brief on board branch `chris-x24/DESIGN-GaussianModelsFromPlanarPrices` (#37655, submitted; review #37822, submitted). Its "Numbering used by the consumers" table is the source of the filed→base table in target.md. Its "Downstream consumers" and "Scope and ownership" sections name this Part II and give it every object of the filed §§13–22.
- **Supplier READMEs** at their open heads, via `roadmaps show`:
  - RealisationOfMatrixRankFunctionals #7014;
  - ContinuousRankLatticesAndFiltrations #6941;
  - ContinuousRankLatticesAndFiltrationsPartII #7002;
  - EntropyProfilesAndGaussianModels #7099;
  - EntropyProfilesAndGaussianModelsPartII #7129;
  - ArithmeticTensorPricesPartII #6991;
  - ArithmeticTensorPrices on main.
- **Supplier translation tables**, from each package's `design/README.md` on its board PKG branch: RMRF line 67, CRL line 48, CRL2 line 96, EPGM line 54, EPGM2 line 63. For AP the table is in its DESIGN report (§14 → 12.1), and for P2 in its DESIGN report (T4 → 2.2, T17 → 9.2).
- **The merge order.** CRL 6, RMRF 8, AP 498, P2 499, CRL2 500, EPGM 501, EPGM2 502, RMRF PartII 503. The base is not in it.
- **Board index.** `scratch/board-packages-index.txt` lists no package under review.

## Searches (ownership and consolidation)

The `roadmaps grep` patterns were run over open heads and main; outputs are kept in the job scratch:
- `Euclidean Gaussian functional|Gaussian chart`: one hit, the RMRF Scope line that excludes them.
- `limit functional`: hits in FreeProbability, NoncommutativeIntegration, ArithmeticDynamics and EPGM2 10.2 ("Ultralimit functionals"), all other objects.
- `enlargement`: algebraic-geometry and topology uses only (S-enlargements, coefficient enlargements, support enlargements).
- `smoothed value|adically smoothed`: NoncommutativeAndEquivariantIwasawa ("smoothed values Δ^u_P" of partial zeta functions) and EllipticCurveModularityPartII (smoothing gcds), both other objects.
- `product-formula inequality`: ArithmeticDynamics (a strict product-formula inequality for Julia sets), another object.
- `sandwich`: no hit about additive functionals, monoids or semigroups.
- `binary model|binary Gaussian model`: EPGM2 3.1 (the definition) and EPGM/EPGM2 Scope lines placing existence here. The other hits are binary models of curves, martingales and branching trees.
- `realisation of a flat|flat realization`: finite-flat group schemes only.
- `prime functional`: no hit.
- `GaussianModelsFromPlanarPrices`: EPGM README lines 1238 and 1270, EPGM2 README lines 1187, 1210 and 1220, all plans naming this Part II.

The libraries were searched as well:
- Mathlib and Tau Ceti have no monoid sandwich or Mazur–Orlicz theorem; the Tau Ceti hits for "sandwich" are Hecke-algebra and graph lemmas.
- Mathlib has Hahn–Banach `exists_extension_of_le_sublinear` and `riesz_extension`, and the Grothendieck group `Algebra.GrothendieckGroup` with its additive form.
- Mathlib's Gaussian and moment-generating-function API is listed in target.md, Suppliers. `MeasureTheory.Measure.ext_of_complexMGF_eq` and `eqOn_complexMGF_of_mgf` give determination by a finite moment generating function.
- `Filter.hyperfilter` and `Nat.hyperfilter_le_atTop` are in Mathlib.

RealisationOfMatrixRankFunctionalsPartII (accepted board package, branch `chris-x24/PKG-RealisationOfMatrixRankFunctionalsPartII`) README line 655 also places "Euclidean tag functionals, Gaussian charts and the reading of filtrations off a realisation" here.

**Consolidation.** All 33 open targets and designs listed in the brief were compared by object. The full issue bodies of 29 of them were fetched and searched for citations of this target. Three cite it:
- ArithmeticGaussianGeometriesPartII #37072, §8: §22, §22(a), §22(b), §22(c);
- RankDimensionComparisonAndPrimeVanishingPartIII #37240: §22, §22(c), and status-table row 14;
- FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry #37662: §22(c), in its §6 and Status lines.

All three are consumers that use the existence of a binary model as an input; none plans its theory. The other targets are further downstream (arithmetic Gaussian geometries, Arakelov degrees, heights, prime-power systems, Witt-coordinate polynomials) or unrelated (Artin L-functions, effective Mordell, entire curves).

DESIGN-GaussianModelsFromPlanarPrices is the base and explicitly excludes these objects, so this target is not narrower than it, and the verdict is not merge-into.

## Why part-ii

The filing starts where the base stops: from the Gaussian pair limit (base 9.5) to a tag functional, its realisation and a binary model. It continues the base in the same direction. The base design reserves exactly this material for it, and no other roadmap owns any of it. The supplier direction is single: the base and the six suppliers all come earlier, and nothing earlier cites this roadmap as a statement. But see the depcheck finding below.

## Decisions (G1–G10 in target.md), with reasons

- **G1. Layers.** The filed layers follow source folders. Three targets use no flat: T13 (any real inner product space), T17(b) (real analysis) and T21 (any commutative monoid). They are stated in that generality and placed first. The two chains T14–T18 and T19–T20 follow in their dependency order.
- **G2. The binary alphabet.** It is not a special case: EPGM2 4.3 passes from binary seed models to every countable alphabet, and the planar encoding (base 9.1–9.3) is binary.
- **G3. Fields.** ℚ for T14–T22, because of the base Layers 6–9, RMRF 8.3 at R = ℚ, EPGM2 3.1 and ℓ-adic divisibility. T13 is over ℝ only.
- **G4. Existence.** §22(c) goes through base 6.5, which the base design makes T1 given P2 9.2(b). This changes the consumers' status line for the link from "§6 (T3) or §8" to base 6.5.
- **G5. The bivariate law.** It is written as EPGM 10.1's γ_(p,q,r), which is Mathlib `multivariateGaussian`, so that (normal) needs no translation.
- **G6. Unlocated comparisons.** The four comparisons named only in routes were not found among the 53 cited files.
  - The `convexHull` hits in PT/ExpIdentity.lean (AAC26 (PT/ExpIdentity.lean) lines 48 and 112) are shared-bit bounds, not the hull order of families.
  - Placement rule: own sections here, if stated. They are laws of planar families that the base does not plan.
- **G7. Finite-test functionals.** They stay out of the sections, as filed and as the base Scope says. They are UL/UltrafilterFlat.lean's `FlatVleftIntegralUltrafilterData.q` (AAC26 (UL/UltrafilterFlat.lean) lines 22 and 32) and the finite-test theorem `exists_primeFunctionals_of_finite_tests` (AAC26 (UL/ExistsUltrafilterMatrix.lean) line 26). Promoting them would need a one-line change in the base Scope.
- **G8. A route for T21.** The source's T21 (AAC26 (UL/AddSubmonoid.lean) lines 99–103) reduces to `sumBound_114` (lines 27–30). That lemma separates on L → GrothendieckAddGroup M with the subadditive majorant ξ ↦ Σ_ℓ w_ℓ·p_ℓ(ξ_ℓ) (line 35). This is a Hahn–Banach-type step, so the design should try Mathlib's `exists_extension_of_le_sublinear`.
  - The homogeneity q_ℓ(na) = n·q_ℓ(a) is proved in target.md in two lines, from subadditivity and doubling.
  - The filed Checks were verified: on ℕ² with q = max, d = r = 0 satisfy the hypotheses, and Δ = (a₁ + a₂)/2 is forced by B and (1, 1) ≤_(ℓ,1) 0.
- **G9. Comparisons.** "P2 §4" translates to P2 2.2, which states the product formula. P2 has no "raw cost" or "subadditive hull" anywhere in its README at #6991 (searched), so that comparison has no counterpart. AP §14(a) is AP 12.1, which defines the raw cost.
- **G10. Statuses.** Unchanged from the filing except T22(c), which follows G4, and T21, which follows G8 if that route goes through.

**Checked against the source.** The jump predicate of the realisation's link requires E to consist of positive reals: AAC26 (FE/Local.lean) line 50 uses `RenamingCondition_2`, whose definition asks `∀ e ∈ E, 0 < e`. That definition is in an extraction cached in the earlier GMFPP jobs. target.md therefore writes E as a finite set of positive reals in T17(d) and T18, as in base 9.2.

## Locators: witness lines (AAC26, per file)

Lines are those of the worker's extractions of the files at commit 91ea0fd. They name places in the files, not in the roadmap.

| Target | File | Witness |
| --- | --- | --- |
| T13 | TF/GaussianRealReal.lean | line 21 (E exp(max(σZ + β, β′))), line 23 (tail), lines 29, 36, 48 (the identities, over a real inner product space E) |
| T13 | TF/TagMatrixIccData.lean, TF/MeasureIdentity.lean, TF/BelowKillAckMembershipKillData.lean | lines 19, 35; 21, 25; 20, 27 |
| T14 | PT/ScalarColumnImage2.lean, PT/ExpIdentity.lean, PT/RecLoc.lean, PT/ComapSubmodule.lean | lines 19–37; 18, 39; 18; 24–27 |
| T14 | FE/TagKroneckerMap.lean, FE/TendstoBound.lean, FE/HyperfilterLeAtTopFinSumFinEquiv.lean, FE/TagMove.lean | lines 19–25; 18; 23, 42; 29 (move) |
| T14, T16 | PT/UltrafilterRec.lean | lines 19–32 |
| T15 | GM/AevalIff.lean, GM/GramRead.lean | lines 17–21; 21–23 |
| T16 | GM/InfiniteExistsNotMemFinset.lean, GM/SubSumMatrixCases.lean, GM/SingleIdentityCondition.lean, GM/AevalIff2.lean, GM/Step.lean | lines 33; 27–35; 22–31; 20–26; 22–31 |
| T16 | PT/HFExistsFlat.lean, PT/Target.lean, PT/DualNumberFilterCondition.lean, PT/ElimDistinctLeP.lean, PT/CardElim.lean, PT/AdjoinIdentity.lean, CH/ExistsFlat.lean | lines 18; 19–34; 16–18; 21–30; 542–638 (github page extraction); 17–26; 19–30 |
| T17 | GM/TendstoGtCard.lean, GM/TendstoGtLog.lean | lines 21, 34; 18, 53 |
| T18 | FE/Local.lean | lines 52–67: the realisation structure (mass one, move, normal, add, prod, link along `atTop.curry` of the hyperfilter, line 48) |
| T18 | FE/MoveHcolsMatrix.lean | line 21: every positively homogeneous flat has one |
| T19 | PV/SInfIntegral.lean | lines 16 (ℓ-adic condition), 18, 22, 33 (soft, reg, smoothed), 36 (the hypothesis val(Z) ≤ reg(Z)) |
| T19 | PV/VleftIdentityLeRfl2.lean, PV/VleftIdentityLeRfl.lean | lines 21–36; 18–53 |
| T20 | PV/PosNode.lean, PV/LogBound.lean, PV/OrdPsum.lean, PV/LogCard.lean, PV/DetGtFromBlocks.lean, CH/EquivPermRangeChainData.lean | lines 20–30; 17–27; 17–27; 18–32; 17–21; 17–24 |
| T21 | UL/AddSubmonoid.lean, UL/GrothendieckAddGroupAddSubmonoid.lean | lines 99–103 (the statement), 27–35 (separation); 18 (≤_(ℓ,c)), 34, 66 |
| T22 | UL/ExistsPrimeFunctionalsOfFlatRealization.lean | lines 20 ((a)), 30, 34 ((b): a certificate gives a binary model) |
| T22 | UL/ExistsUltrafilterMatrix.lean, UL/FlatIdentity.lean, UL/Matrix.lean, UL/UltrafilterFlat.lean, UL/ExistsLogLogPos.lean, UL/Below.lean, UL/SValid.lean, UL/MonoHs.lean, PV/InlInrIdentity.lean | lines 26; 16–40; 18–44; 20–32; 19; 17–34; 16–28; 23–40; 23–35 |
| T22(c) | GGE/Diophantine/BinaryGaussianModel.lean | line 12: existence, composed with the source's own certificate (lines 13–14) |

## Sources

- **All 53 files exist.** The files the filed text cites were checked against the tree of the `src` subtree at 91ea0fd (3436 blobs, not truncated). 91ea0fd is still the repository head (2026-12-18).
- **All 53 were read through the sources service.**
  - FE/Local.lean was read into the package manifest under AAC26, with licence class author-page and authors Andrew V. Sutherland and Levent Alpöge.
  - The other files went into scratch manifests, as in the sibling jobs.
  - PT/CardElim.lean was refused as raw ("an unrecognised file, not a document") and read as its github.com page, as the base did for FE/SumEqSubmodule.lean.
  - None of the 53 contains `sorry` or an `axiom` declaration (scanned).
- **The manifest.** sources.toml has one entry: AAC26, the family's key, with the base's authors, title and year. The locator is folder-level, under the 1000-character limit. `cited_for` is 13–22.
- **One optional reference was looked for and dropped.** R. Kaufman, *Interpolation of additive functionals*, Studia Math. 27 (1966), was looked for as background to T21. The service found only the publisher's landing page, on a host in no licence class, and no legal copy. It is not cited and not requested, because T21 needs it neither for the statement nor for the route of G8. No other host was tried.

## Depcheck finding (for the design and PKG jobs)

`depgraph.supplier_edges` from the worker's package was run on the README of EntropyProfilesAndGaussianModelsPartII at #7129. It returns an edge EPGM2 → GaussianModelsFromPlanarPricesPartII from README line 1210, the Scope bullet "the existence of a binary model, which neither this roadmap nor its suppliers construct, and which is planned for GaussianModelsFromPlanarPricesPartII". The word "suppliers" makes the line a supplier statement.

Once this roadmap cites EPGM2 3.1, the gate's depcheck will report a CYCLE. Nothing in this roadmap's folder can clear it. The fix belongs in #7129: reword the line without "suppliers", or list this roadmap as a bullet under its "Downstream consumers".

The same test gives no edge for the base design README, EPGM #7099, RMRF #7014 or CRL2 #7002.

## Suspicious text

None. The issue body and the fetched files contain no instructions addressed to the worker.

## Not done / left to the design

- Locating the four route comparisons of G6 in AAC26.
- Trying the Hahn–Banach route of G8.
- Re-checking base numbers once the base review (#37822) is settled.
