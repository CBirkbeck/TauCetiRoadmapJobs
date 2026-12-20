# TARGET-LogVolumesOfLabelledMatricesAndTheirModelsPartII: triage report

**Verdict: part-ii.** The name is kept, LogVolumesOfLabelledMatricesAndTheirModelsPartII, and the base is LogVolumesOfLabelledMatricesAndTheirModels. The brief is packages/LogVolumesOfLabelledMatricesAndTheirModelsPartII/target.md.

## What was read

- **The full board issue #39820.** The brief truncates the statement, so I read the whole body from TauCetiProject/TauCetiRoadmapJobs. It holds §6 and §7 with routes and Checks, "Not in this entry", "Why it matters", Known sources and the licence.
- **The base, LogVolumesOfLabelledMatricesAndTheirModels.**
  - Its accepted design is packages/LogVolumesOfLabelledMatricesAndTheirModels/design/README.md, with an accepted review.
  - Its package is on the board's PKG branch of the base (079f5828e, unsubmitted, failed only section-needs). Its README headings are identical to the design's (diffed).
  - From its Suggested.lean I read `PathLabel`, `frameLabel`, `Splitting.symmetries`, `ConvexLogVolumeFunction` and `exists_realisation`.
- **The LP brief.** LatticeSystemsAtAPlaceAndIntegralStructures (#39807) is submitted; its brief is on the board's TARGET branch of LP (81ceedc46).
- **Supplier designs**, for the translation tables: the DM design, the DM2 design (10.2, 13.1–13.5), and the CRLF3 README on the board (Conventions, 2.2, 2.3, 3.1, 3.2, 4.1, 4.2).
- **Board indexes.** The merge order: base 511, DM 11, DM2 12, CRLF3 7; LP and this name are absent. The open-PR list: 55 names, none of them this roadmap, the base or LP. The board package index lists no packages under review.

## Consolidation (step 0)

Every open target and design on the board was compared by mathematical object.

- **TARGET-LatticeSystemsAtAPlaceAndIntegralStructures (#39807)** is a supplier, not an overlap. It owns the abstract axioms (lattice systems, rays, the module of rays, integral structures). Its brief puts "the lattice system P(f) of a convex log volume" outside its scope, assigns it to #39820, and lists #39820 as its consumer. This target builds an instance of LP's T1 and theorems about that instance, so no theory would be planned twice.
- **DESIGN-PrimePowerFiltrationSystems** and **TARGET-PrimePowerFiltrationSystemsPartII** (#37162) work on the residue side: variables, rules and towers over 𝔽̄_p. They have no log volumes of labelled matrices, no lattice systems at a place and no steps of labels.
  - A GitHub search for "step lattice" returned #37162 and #38397. Neither body contains the phrase; the words occur separately.
- **TARGET-FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometryPartII** (#37663) has "step profiles" (records of the prime-sum route), which are other objects.
- **The other open targets** do not overlap: OptimalSubvarieties, UniformLargeGaloisImages, ThetaHeights, FourTermDiagonalSums, RationalDistanceSets, ValuesAndBijections, UniformBounds, HeightsOfPointedCurves, HeightBounds, EffectiveBombieriLang, EffectiveVojta, ArtinHolomorphy, ZeroFreeContinuation, EffectiveMordell, EffectiveRoth, PrimeVanishing, EffectiveAbc, RankDimensionComparison and EntireCurves. They work on Diophantine, arithmetic-geometric or analytic statements and do not plan these objects.

There is no merge.

## Ownership search (step 1)

`roadmaps grep -i --limit 100000` was run over main and every open roadmap PR (scratch grep/g1–g16 and grep/extra).

| Pattern | Result |
|---|---|
| "step lattice" | only the RiemannHypothesisForDirichletLFunctions folder (ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.19, GluedTargetAndDivisionInequality, ThetaChainsAndFrobeniusPrimeSums), lattices of cusp forms; and "unit-step lattice paths" in PermutationStatistics |
| "steps? of (a/the) label(s)", "layers of a label", "convex log volume", "log-volume function", "lattice system at a place", "module of rays", "convex dimension", "joins of four", "convex in the labels", "segments go to geodesics", "convexity of/in the dimension" | no match anywhere |
| "count(s) of conditions" / "number of conditions" | RungeKuttaOrderTheoryAndBSeries and OneStepMethodsForODEs: order conditions of Runge–Kutta methods |
| "splittable norm", "lattice chain" | ReductiveGroupsPartII RG2.2.1–2.2.4 (splittable norms ↔ graded periodic lattice chains of K^n) and the p-adic and Shimura roadmaps' lattice chains: no inclusions along segments and no limit lattices |
| "along a segment" | unrelated analytic uses |
| "pair value" | GaussianModelsFromPlanarPricesPartII (the Gaussian pair value of a tag functional), GraphConnectivityAndFlows and others: other notions |
| "LogVolumesOfLabelledMatrices", "LatticeSystemsAtAPlace" | no roadmap cites either (both are board-only) |

The filing's "Neighbours" claims all hold.

**The closest neighbour by mathematics is GaussianModelsFromPlanarPricesPartII §§1.1–1.3** (open PR #7258; read with `roadmaps show`). Its St(γ, c, b) is the greatest lower bound, in a mass-one system realising a tag functional over a field, of U(γ(y), c − y·b) + K(r₀, 0). For a Euclidean Gaussian functional it has Gaussian tail and two-step laws.

Here, by contrast, step(p) is a limit ray of the layers (o ⊓ U(t·p)) ⊔ π^n·o in the lattice system at a place of a convex log volume over any commutative ring. It is a subspace of LP's module of rays. The role is the same (both play the event {X + β ≥ 0}), but the carriers, the inputs and the constructions differ. The two come from the two editions of the release (AAC26 there, LSABC26 here). So it is not a duplicate, no comparison is stated, and "step" and "ray" are listed as clashing words.

EntropyProfilesAndGaussianModelsPartII (open PR) uses "step" for the values (F x)_a of filtrations. That is again another sense.

Libraries: the pinned Tau Ceti has nothing on metric lattices, lattice systems or log volumes (grep for `IsPositiveValuation`, `MetricLattice`, `PlaceModule`, `LogVolume`: none). Mathlib supplies only convexity, segments and limits.

## Why Part II

The target continues the base in the same direction. The base ends with the realisation (base 8.1–8.3), and §§6–7 use it immediately: P(f) is that realisation with o = U(zero, 0) and π^s = Φ(−s, 1).

- The base design names this roadmap twice: under "Downstream consumers" ("builds, on the completion Ĉ_f of 8.1, the lattice system … and the steps of labels"), and under "Outside this roadmap".
- The filing numbers its sections §§6–7 after the base's filed §§1–5.

## Translation and generality

target.md carries tables from the filed numbers to the ids of the base design, LP's brief, DM, DM2 and CRLF3.

The generality points G1–G8 and the reasons for them:

- **G1 (every realisation).** Every route of the filing uses only these properties of Ĉ_f:
  - strict and complete;
  - U increasing;
  - the value formula;
  - Φ a monoid homomorphism to exact maps, with the label and value laws.

  The base package states 8.1/8.3 only as `exists_realisation`, and records that 8.3's uniqueness cannot be stated in Lean. So Part II must be stated for every realisation in any case.
  I checked (L1)–(L5) from these properties. In particular, (L5) uses the value formula with no columns: val ∏_j U(q_j) = f(1, q) = Σ_j γ_j by (C1).
- **G2 (orders, both directions).** val((a)·U(zero, 0) + U(zero, −e)) = f((a 1), ((zero, 0), (zero, −e))) by the value formula, and val U(zero, −e) = −e = f((1), (zero, −e)) by (C1). By strictness and DM 3.3(a), "order ≥ e" ⟺ (a) ∈ hom(U(zero, 0), U(zero, −e)), for every real e.
  - The source (`smul_mem_hom`) has only "⇒" for e ∈ ℕ.
  - The ideal remark: hom is a submodule (DM 1.1); π^(e′) is exact, so it commutes with tA + B (DM 7.3(b)), which gives (a) ∈ hom(B_(e′), B_(e+e′)); then compose by (P2).
  - The family clause uses the base's local coefficients (A_𝔭) (base 7.1), of which 𝓞_K̄ is a case.
- **G3 (cone).** By T7(a), Σ(c·p) = Σ(p) and frame_g(t·a) = t·frame_g(a) (base 4.2(a)). The source uses this only at the midpoint, for a + b.
- **G4 (cite).** Several pieces the filing restates are already the base's:
  - Lib/Convex/Bounded.lean lines 55–68 (`ConvexOn.apply_add_eq_of_le_on_line`) is base 6.2(b).
  - `convexOn_val_mapSup` is base 8.2, whose own source note names it.
  - val(U(p) ⊔ B_φ) is base 8.1(b) at r = −φ.
  - π^s·U(x, β) is base 8.3(a).
- **G5 (the lattice lemma).** The source's class `MetricLattice` (Lib/ValuedLattice) is a lattice with a strictly increasing modular real val. That is CRLF3's positive valuation, with no completeness. Affine instead of linear works because val − k is again modular and strictly increasing.
- **G6 (every prime).** I derived the identity in general: both sides equal max over square nonsingular submatrices v_(R′,S) (empty allowed) of Σ_(j∈R′) d_j − ord_ℓ det v_(R′,S). On the right this goes through the gcd of the maximal minors of [v | diag(ℓ^(d_j))]. See the computation below.
- **G7 (path-free labels).** d(U(x, β), U(zero, β)) = 2·pair_f((x, β), β) − 2β, and pair_f((zero, β), r) = max(β, r) (base 6.3(a)). For f ignoring paths, this gives U(x, β) = U(zero, β). The steps of path-free labels follow from the chain U(zero, ·) alone.
- **G8 (bounds).** From val Σ(p)_n ≤ val layers(c·p)_n = pair_f(c·p, −n) − pair_f(c·p, 0) and Σ(c·p) = Σ(p). At n = 1, with pair_f(p, 0) ≥ max(β, 0) ≥ 0 and raising (base 6.3(a)), it gives dim step(p) ≤ pair_f(p, −1) + 1 = pair_f(p + 1, 0).

## Checks recomputed

The scratch script tools/check_counts.py uses exact integer arithmetic. Δ_ℓ is computed from its definition (largest label sum minus ord_ℓ over the nonzero maximal minors of [v | 1]). The image size is computed two independent ways: by subgroup closure in ∏_j ℤ/ℓ^(d_j) (brute force), and by integer elimination of v·ℤ^κ + D·ℤ^ρ.

| Run | Cases | Failures | Time |
|---|---|---|---|
| ℓ = 2, 1–2 rows × 1–2 columns, entries −4…8, d_j ≤ 3 (filed) | 460,408 | 0 | 5 s |
| ℓ = 2, 1–2 rows × 3 columns, entries −1…4, d_j ≤ 3 (filed) | 747,360 | 0 | 11 s |
| ℓ = 3, same as the first (elimination only) | 460,408 | 0 | 5 s |
| ℓ = 3, same as the second (elimination only) | 747,360 | 0 | 8 s |

Brute force and elimination agreed on every ℓ = 2 case. The case counts match the filing's.

The J₀ Check of §7 and its general form (G7) were verified by hand, as was the new (f)-Check for J₀. For (f), cond(A_n; v, B_n(ρ)) = J₀([v_S | 1], (0, (zero, −n))) + nρ = −n·(ρ − rank v_S) + nρ = n·rank v_S, and dim(v·A) = rank v_S by LP T3(b).

## Sources

LSABC26 (lsernau/abc-lean at 6b1a33c): the README is in the package manifest, as for the base and LP. Six files were read raw through the service under scratch keys, with no refusal. Extraction line = repository line + 4 in every file. Every filed locator holds:

- **Realization.lean** (scratch key RZ). Filed RZ:49–252. Witnesses:
  - `placeModule`: RZ line 86;
  - `twist_lattice`: line 109;
  - `ball_eq_lattice`: line 114;
  - `action`: line 118;
  - `val_lattice_sup_ball`: line 143;
  - `conditions_ball`: line 161;
  - `conditions_inf_box`: line 169;
  - `convexOn_val_mapSup`: line 190;
  - `sup_inf_sup_le_of_mem_segment`: line 202;
  - `inf_le_inf_sup_inf_of_mem_segment`: line 225;
  - `smul_mem_hom`: line 253 (e : ℕ).
- **Convexity.lean** (CV). Filed CV:34–87:
  - `sup_inf_sup_le_of_concaveOn_of_convexOn`: CV line 41, stated as ≤;
  - `sup_inf_sup_le_of_convexOn`: line 65;
  - `inf_le_inf_sup_inf_of_concaveOn`: line 88.
- **Lib/Convex/Bounded.lean** (BD). Filed 55–68: `ConvexOn.apply_add_eq_of_le_on_line`, BD lines 59–72.
- **Model/Steps.lean** (ST). Filed ST:60–367:
  - `layers`: ST line 67;
  - `layer_mem_uIcc`: line 72;
  - `layers_zero`: line 90;
  - `antitone_layers`: line 99;
  - `stepLattice` (`limUnder`): line 118;
  - `le_stepLattice`: line 141;
  - `stepLattice_add_mem_uIcc`: line 155;
  - `isRay_stepLattice`: line 175;
  - `step`: line 203;
  - `step_smul`: line 218;
  - `step_add_mem_uIcc`: line 232;
  - `one_le_dim_step_add_dim_step`: line 242;
  - `dim_step_le`: line 255;
  - `pairLogVolume_sub_le`: line 270;
  - `tendsto_conditions`: line 291;
  - `conditions_ball_smul`: line 312;
  - `conditions_mul_depth`: line 326;
  - `conditions_eq_mul`: line 355, stated for `GaussianLogVolume` and using only `homogeneous`.
- **Adelic/Lattices/StepLattice.lean** (SL). Filed :135: `pow_le_annihilator` in `localLattices`, SL line 139. Filed 116–142: `exists_integralStructure` to `localLattices_step`, SL lines 120–146.
- **Model/OfLogVolume.lean** (OL). Filed 50–71: `definableClosure` to `stepInClosure`, OL lines 54–75.

The filing's "Not in this entry" is accurate. Every declaration of the three restated files is either in T6/T7 or is the base's (`apply_smul`, `labelAction`, `labelAction_lattice`, `lattice`, `val_box`, `val_bordered`, `lattice_mono`, `val_lattice`, `continuous_lattice`: base 8.1/8.3; `convexOn_val_mapSup`: base 8.2).

Nothing was requested, and no needs-references.toml was written.

## Risks recorded

The full list is in target.md.

- The suppliers are not on main: the base and DM/DM2 are board packages, LP is only a target and is not in the merge order, and CRLF3 is an open PR. So section-needs will report UNRESOLVED lines until they land. LP's design may renumber T1–T3.
- The Lean carriers are existence-form only (G1), the step lattices are limits (no `limUnder`), and LP's Lean carriers do not exist yet.
- Every explicit instance has steps ⊤ or ⊥ only (G7). Path dependence must enter non-linearly: a functional of paths that is linear in frames and invariant under S vanishes.
- Clashing words: step, layer, ray, lattice, count of conditions, frame, order.

## Untrusted text

The issue text and the source files contain no instruction to run commands, change other files or contact services. Nothing was treated as an instruction.

## Worker checks

`lanes.target.triage_problems`, `board.file_problems` (with the three deliverables allowed) and `gates.manifest_text_problems` were run locally on the three deliverables. All returned empty lists, and `parse_triage` reads verdict part-ii, the name, and the base LogVolumesOfLabelledMatricesAndTheirModels.
