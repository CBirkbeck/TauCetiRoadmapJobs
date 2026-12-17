# PKG-LatticeSystemsWithRealScalingAndPlaces

The accepted design (13 layers, 47 targets, no gaps) is expanded into the package. The package consists of:

- `README.md`, generated from the design README;
- `Suggested.lean`, which states every headline with `sorry`: 15 theorems and 39 definitions;
- `metadata.toml` (`topic = "math.RA"`);
- `additions.json` (`{"additions": []}`);
- `sources.toml`, with two clauses of the AAC26 version note reworded.

`design/plan.json` is unchanged, and its `gaps` list is empty.

Results:

- Elaboration gives exactly 15 `sorry` warnings and no other message.
- The dependency check reports 0 problems.
- The full gate passes every check except `git`. It was run on a scratch copy of the three files, and `git` fails only because that copy is not a git repository.

## Headline theorems

Every headline of the Summary is statable at the pins and is stated.

| headline (Summary) | README | status | Lean name |
|---|---|---|---|
| the distance d is a metric on the L² points of a shift lattice | 1.4(b) | stated | `IsShiftLattice.exists_metricSpace` |
| the L² points form a complete CAT(0) space | 2.2(a) | stated | `IsShiftLattice.completeSpace_and_isCATZeroSpace` |
| the point at time τ of the geodesic from F to G is the least upper bound of the shifted meets | 2.1(a), 2.2(b) | stated | `IsShiftLattice.isLUB_range_inf_shift_of_isGeodesicSegment` |
| in a lattice system, L(ι) with ind is a shift lattice of rank card ι | 3.2(c) | stated | `IsLatticeSystem.isShiftLattice` |
| the rate of a closed S is finite and at most card ι | 5.2(b) | stated | `IsClosedSystem.rel_scale_eq_mul_scalingRate` |
| the rate is modular | 5.2(c) | stated | `IsClosedSystem.scalingRate_sup_add_scalingRate_inf` |
| rank–nullity for the rate | 5.2(c) | stated | `IsClosedSystem.scalingRate_eq_add_scalingRate_inf_ker` |
| for S ⊆ o^ι, the rate is the local rank of the saturation | 5.4(a) | stated | `IsClosedSystem.exists_saturation` |
| v-scalar condition: rel(o^ι, p·o^ι) = v(det p) | 7.2 | stated | `IsClosedSystem.rel_coordPower_map_eq` |
| n(y) exists, is a lattice, and ind n(y) = m(y) | 11.2(b) | stated | `IsClosedSystem.exists_isFiltrationLattice` |
| y ↦ n(y) is 1-Lipschitz into X, with d(n(y), o) = d(y, const_0) | 11.4(a) | stated | `IsClosedSystem.latticeDist_le_filtrationDist` |
| squared Busemann limits of constant-speed rays in a CAT(0) space | 12.1(a)–(c) | stated | `exists_tendsto_sqBusemann` |
| b_y along ξ ↦ n(ξ·y°) is concave along geodesics, ‖y°‖-Lipschitz, and at least M(y°, z°) at n(z°) | 12.2(d), 12.3(a), (b), (d) | stated | `IsClosedSystem.integral_centred_mul_le_sqBusemann` |
| the real filtrations of a module of finite length form a closed system | 6.1(a) | stated | `isClosedSystem_finiteLength` |
| its X is the space of L² filtrations, with n(y) = [y] | 6.2(b), 12.5 | stated | `isRealisation_unitStep_and_unitBracket` |

The module docstring lists these headlines and says that the README is the roadmap.

The file adds these definitions:

- Nine definitions restated from the companion file of ContinuousRankLatticesAndFiltrations: `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `matrixAct`, `IsSubmoduleSystem` and `IsMeasuredSystem`.
  - A script compared the declaration bodies, with docstrings stripped, against that file at the head read for this job. All nine are identical.
- `IsStrictCompleteSystem`, which is the supplier's `IsFiniteMassSystem` without `mass_lt_top`. The main example, the finite-length system, has infinite mass.
  - Its body is identical to the same-named definition in the RealisationOfMatrixRankFunctionals package.
- `constFiltration`: const_c of ContinuousRankLatticesAndFiltrations 3.2. The supplier's companion file has no declaration for it.
- The objects of this roadmap:
  - Layers 1–3: `IsShiftLattice`, `IsSquareIntegrablePoint`, `shiftDist`, `coordPower`, `coordSum`, `IsLatticeSystem`, `latticeLogIndex` and `latticesSublattice`.
  - Layer 4: `IsClosedSystem`, `IsPureSubspace`, `closedLocalRank`, `scalingRate` and `IsScalarCondition`.
  - Layer 6: `levelEval`, `levelBracket` and the six `finiteLength*` data.
  - Layer 11: `IsRealisation`, `IsFiltrationLattice`, `IsSquareIntegrableLattice` and `latticeDist`.
  - Layer 12: `lengthRatio`, `unitStep` and `unitBracket`.

## What the README could not support

Nothing in the design proved unsupportable. Every target, Check and example of the design is kept. The design text was changed in these places to match what is stated or to apply the review:

- **5.2 now holds for every closed S, not only for S ⊆ o^ι.**
  - Statements (b)–(d) are stated for every closed subspace. Statement (a) and the N_S part of (b) keep S ⊆ o^ι, because N_S is defined only there.
  - A new first route step, "Truncations of the rate", proves the bound and monotonicity. By (C3), trunc_φ(scale_t S) = shift_(−t)(trunc_(φ−t) S). Then 3.2(a), (b) and ContinuousRankLatticesAndFiltrations 10.1 give rel(trunc_φ S, trunc_φ scale_t S) = t·card ι − rel(scale_(φ−t)(o^ι), trunc_φ S). This value increases with S, and by 4.3(a) it increases to rel(S, scale_t S). The step answers review note N02.
  - Modularity and rank–nullity need only 4.4(b), which holds for all closed subspaces, and the finiteness from (b).
  - The design's second sentence of (d), which carried the bound and (c) over to S ⊆ scale_(−t)(o^ι), is dropped. It is now a special case.
  - The Needs line and Layer 5 Dependencies gain 3.2.
  - A new Check, "Outside o^ι", computes the rate of shift_1(o) in one coordinate: 1 = card ι.
  - The Summary headline says "a closed S".
- **6.2.** The Lean statement covers the bijection and the distance of (b), together with 12.5. Part (a), the formulas for rel and ind in (b), and part (c) stay prose; none of them is a headline.
- **12.3.** The Lean statement takes the place with B = X. This loses nothing: Λ is the map n for every place (12.2(a)), so ev and b_y do not depend on B. The README says so at 12.3. The scaling identity in (a), and parts (c) and (e), are not in the Lean file; none of them is a headline.

## Notes of the accepting review applied

- **C01.** The 1.5 locator reads "CG/L2Point.lean and CG/Isometry.lean for (b), CG/SubmoduleEqTop.lean for (a)". `plan.json` keeps its accepted locator, as the brief requires.
- **C02.** The 4.1 source note now says "nothing in Layers 4–8 and 11–13 uses a property of ℤ". The 13.3 locator adds that the source states (b) and (c) for integer matrices, and that the routes use matrices over R and no property of ℤ.
- **N01.** The 11.2 route "Finite steps" is reindexed: s = S_i on (β_(i−1), β_i] for i = 1, …, p, with β₀ = −∞ and S₁ = ⊤. The first term of G is shift_(β₁)(o), of log index β₁, and the sum is β₁ + Σ_(i≥2) (β_i − β_(i−1))·val(S_i). The purity identity is stated for i ≥ 2, where it holds (checked: G_(i−1) ⊆ scale_(−β_(i−1))(o), then purity with t = β_i − β_(i−1)).
- **N02.** Done as part of the 5.2 generalisation above. The bound rate ≤ card ι holds for every closed S.
- **Question (no prime-scalar instance).**
  - The Layer 7 preamble now says that its statements are conditional. The finite-length system satisfies no scalar condition at a prime (6.1(b)), no closed system in this roadmap does, and the local systems at primes belong to later roadmaps of the family.
  - Scope already lists local systems at primes under "Not here".
  - The Lean statement for 7.2 is not vacuous: its hypothesis holds with v = 0 for E = ℚ over R = ℚ (6.1(b)). See the adversarial table.
- **For the human reviewers (overlap with ContinuousRankLatticesAndFiltrationsPartII).**
  - This roadmap is at line 7 of the merge order and ContinuousRankLatticesAndFiltrationsPartII at line 498, so the owner is this roadmap. The README's Scope already says so.
  - The accepted PartII package also states the Hadamard property of L² filtrations (its 7.2(a)) and squared Busemann limits (its 3.1).
  - Removing that second copy is PartII's to do: it is later in the order and may cite 2.2 and 12.1 here. Nothing in this package depends on PartII.

## Notions moved down from later roadmaps

None.

- The roadmap suppliers are ContinuousRankLatticesAndFiltrations (merge-order line 6) and CATZeroSpaces (on main). Both are allowed by the brief.
- No *Needs:* line, supplier contract or citation names a later roadmap.
- ContinuousRankLatticesAndFiltrationsPartII, RealisationOfMatrixRankFunctionalsPartII and EntropyProfilesAndGaussianModelsPartII appear only under Scope and Downstream consumers.

## Duplication removals

None was needed. The sweep went by mathematical object.

- **Roadmaps.** `roadmaps grep -i` was run over main and the open roadmap pull requests for these phrases: "shift lattice", "L² point", "squared Busemann", "sqBusemann|tendsto_busemann", "lattice system", "closed system", "log index", "scalar condition", "local height", "pure subspace", "submodule system", "Hadamard space", "Busemann" and "real flow".
  - "shift lattice", "L² point", "squared Busemann", "log index" and "pure subspace" have no hit, or only the Scope line of ContinuousRankLatticesAndFiltrations that assigns these objects here.
  - "lattice system" hits statistical mechanics (GibbsMeasuresAndTheIsingModel, ConstructiveFieldTheoryPhi4, CurieWeissModel, Markov random fields), "O-lattice systems" in HilbertModularVarietiesAndShimuraCurves, and ScatteringDiagrams. "closed system" hits MetzlerMatricesAndPositiveSystems. The README's Names convention already separates these.
  - "local height" has 279 hits. All are Weil, Néron or canonical local heights of points (AnabelianGeometryAndNonabelianChabauty, ArithmeticDynamics, TropicalAndBerkovichArithmetic, GrossZagierAndArithmeticHeights and others). The Scope already separates them, and no hit mentions pure subspaces, submodule systems or filtrations.
  - "scalar condition" hits are about other objects: Galois deformation, Schatten classes, stochastic calculus and others.
  - "submodule system" hits are ContinuousRankLatticesAndFiltrations (the supplier) and PadicFamilies' "open-submodule system", a different object.
  - "Hadamard space" hits are CATZeroSpaces (its definition, used here) and ContinuousRankLatticesAndFiltrations' Scope line.
  - "Busemann" hits are CATZeroSpaces 2.1 (Busemann convexity, a different statement), Busemann–Petty in IsotropicConvexBodies, and Busemann functions in percolation and KPZ. None is a squared Busemann limit.
  - "real flow" hits are dynamics roadmaps.
  - `roadmaps overlaps` (triage) listed no pull request that changes this roadmap.
- **Pinned libraries.**
  - Mathlib has no Busemann function, no CAT(0) class and no shift lattice.
  - Tau Ceti has `TauCeti.busemann` with its approximants, `TauCeti.lipschitzWith_busemann` and `TauCeti.tendsto_busemannApprox` (Topology/MetricSpace/Busemann.lean). It has `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le` and `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Topology/MetricSpace/CATZero.lean), and Busemann gradients on Riemannian manifolds.
  - All of these are cited as suppliers. None has a squared Busemann limit, any speed c ≥ 0, or concavity of a Busemann function, so 12.1 stays owned here, as in the design.
- **Board neighbours.** ContinuousRankLatticesAndFiltrationsPartII: see the review notes above. RealisationOfMatrixRankFunctionals shares only the restated `IsStrictCompleteSystem`, identical in body. No object is shared.

## Other edits to the design text

- **Summary.** Updated for the 5.2 generalisation and for "every closed S" in the scalar condition. The supplier sentence is shortened. It has 491 words, no locators and no Lean names.
- **Conventions.**
  - A *Formal statements* bullet describes the companion file. It covers the restated definitions, the shift lattice as a predicate with a metric binder, submodule systems indexed by all types of the lowest universe, o as a submodule with o^ι as `coordPower`, X as a predicate, partial objects as predicates, and the written-out finite-length system.
  - *Sources* adds that no declaration name of the companion file is one of AAC26's.
- **Numbering table.** The table of the planned consumers' numbering moves from the Conventions to the end of Downstream consumers, which now says "translated by the table below". The table is unchanged.
- **Lean sentences** name the declarations at 1.1, 1.2, 1.4, 2.2, 3.1, 3.2, 3.4, 4.1, 4.2, 5.2, 5.4, 6.1, 6.2, 7.2, 11.1, 11.2, 11.4, 12.1, 12.3 and 12.5.
- **Mathlib supplier contract.**
  - Algebra gains `IsFiniteLength`.
  - A new bullet lists the names used by the formal statements: `Submodule.pi`, `Submodule.map`, `Submodule.comap`, `LinearMap.pi`, `LinearMap.proj`, `LinearMap.funLeft`, `LinearMap.ker`, `Int.castRingHom`, `IsLUB`, `IsLeast`, `LipschitzWith`, `ConcaveOn`, `Filter.Tendsto` and `MeasureTheory.IsFiniteMeasure`.
- **`sources.toml`.** The version note says "README locators" instead of "design locators", and "sections 2.1(b), …" instead of "design sections". No source was added, `cited_for` is unchanged, and no string is longer than 1000 characters (the longest has 920).

## Lean design choices

- **Carriers.**
  - A shift lattice is a `Prop`-valued predicate on `val`, `rank`, a plain map `shift : ℝ → L → L` and a base point. The order automorphisms are `shift_zero`, `shift_add_apply` and `shift_le_shift_iff`.
  - The L² points are the subtype `{F // IsSquareIntegrablePoint val shift base F}`.
  - Following the supplier's convention, metric statements take `[MetricSpace …]` and a hypothesis `hd` tying `dist` to `shiftDist` or `latticeDist`. The existence of such a metric is `IsShiftLattice.exists_metricSpace`.
- **Systems.**
  - Families are indexed by `ι : Type`, with axioms for `[Finite ι]` (`[Fintype ι]` where a matrix acts).
  - o is a `Submodule R W`, o^ι is `coordPower o ι` (`Submodule.pi`), and the direct sum is `coordSum` (preimages under `LinearMap.funLeft` along `Sum.inl`, `Sum.inr`).
  - Lattices, closed subspaces, `shift` and `scale` are families of sets and of total maps on all submodules, with their axioms required on lattices and closed subspaces.
  - (L3) with ts = 1 is stated with `t * s = 1`. (C5) takes the supremum over n : ℕ, and (C6) uses natural-number truncations, as in the README.
- **The finite-length system** is written out. `levelEval` evaluates at level ω, [V] is `levelBracket V`, rel is a lower Lebesgue integral of `Module.length` differences in `ℕ∞` divided by len E, and `scale` is `finiteLengthShift (−t)`. `[Nontrivial E]` is needed, since for E = 0 axiom (L6) would read 0 = 1.
- **Scalar condition.** `IsScalarCondition C scale v` takes a total `v : ℤ → ℝ`. Its first clause is additivity on nonzero integers; its second is q·S = scale_(v(q)) S for closed S and q ≠ 0, with q acting as `(q : R) • LinearMap.id`. 7.2 maps the integer matrix to R by `Int.castRingHom`.
- **Filtration side.**
  - 𝔏 carries `[CompleteLattice 𝔏]` with `IsContinuousRankLattice val` and `val ⊤ = 1`.
  - m(y) is `∫ p, p.1 ∂ν` for a joint rank measure ν, and M(y°, z°) is `∫ (p.1 − m(y))(p.2 − m(z)) ∂ν`.
  - y° is `fun a => y (a + m(y))` (shift by −m(y)), and the dilation t·y° is `fun a => y (a / t + m(y))`.
- **Identifiers avoid AAC26's.**
  - None of the 54 declaration names, and no last component of one, is among the 2441 AAC26 declaration names.
  - Of the 76 field names, only three are among AAC26's names or 263 field names, and all three are forced: `carrier` (Mathlib's `Sublattice` structure), and `strict` and `val_bot` (fields of the supplier definitions, restated with the same bodies).
  - The first draft had 13 more coincidences among the field names chosen here, for example `shift_add`, `val_shift`, `scale_le` and `inf_mem`. They were renamed: `shift_add_apply`, `val_shift_apply`, `val_base_eq_zero`, `base_le_shift_base`, `inf_mem_lattices`, `sup_mem_lattices`, `inf_comap_mem_lattices`, `map_sup_mem_lattices`, `shift_inf_comap_eq`, `shift_map_sup_eq`, `scale_le_self`, `scale_sup_scale_coordPower` and `mem_lattices`. A re-run of the script checked the new names against both lists.

## The `#check @name` comparison

A scratch copy of `Suggested.lean` was elaborated with `#check @` on all 54 declarations, and finally also on four renamed fields. This was done three times: on the first draft, after the 12.3 restatement, and on the final file. Every run gave 0 errors.

The elaborated types are the intended statements:

- every theorem carries its hypotheses as explicit binders, and no section variable or auto-bound implicit was introduced;
- `IsShiftLattice.isLUB_range_inf_shift_of_isGeodesicSegment` quantifies over every geodesic segment `γ : ℝ → {F // …}` from F to G;
- `IsLatticeSystem.isShiftLattice` takes `val` on the subtype `latticesSublattice h ι` and the rank `Nat.card ι`;
- `IsClosedSystem.rel_coordPower_map_eq` applies `matrixAct` to `p.map (Int.castRingHom R)`;
- `exists_tendsto_sqBusemann` compares with `busemann (fun t : Ici 0 => γ (t / c))`;
- `IsClosedSystem.integral_centred_mul_le_sqBusemann` has `ray 0 = o`, `ray t = n(t·y°)` for t > 0, and `nz = n(z°)`, all as points of X.

What changed:

- The `#check` comparison itself found no mismatch between a type and the README.
- The review of headline coverage that went with it changed two statements:
  - the 12.3 theorem was restated on X with a metric binder, so that it states the concavity and the ‖y°‖-Lipschitz bound of the Summary, not only the value at n(z°);
  - `IsClosedSystem.rel_scale_eq_mul_scalingRate` was added for "at most card ι".
- The later runs show the intended types under the renamed fields.

## Elaboration outcome

Command: `lake env lean` on the package's `Suggested.lean`, run from the content checkout. The imports are those suggested by `#min_imports`:

- `Mathlib.MeasureTheory.Integral.Bochner.Basic`
- `Mathlib.MeasureTheory.Integral.IntegrableOn`
- `Mathlib.MeasureTheory.Measure.Haar.OfBasis`
- `Mathlib.Order.CompletePartialOrder`
- `Mathlib.RingTheory.Length`
- `TauCeti.Topology.MetricSpace.Busemann`
- `TauCeti.Topology.MetricSpace.CATZero`

The olean of `TauCeti.Topology.MetricSpace.Busemann` was built with `lake build` beforehand. So were those of `TauCeti.Topology.MetricSpace.CATZero.Geodesic` and `TauCeti.Analysis.GradientFlow.GeodesicConvex`, which only the library-name check needed.

There are exactly 15 warnings, all `declaration uses 'sorry'`, and no other message:

```
Suggested.lean:207:8: warning: declaration uses `sorry`
Suggested.lean:215:8: warning: declaration uses `sorry`
Suggested.lean:228:8: warning: declaration uses `sorry`
Suggested.lean:335:8: warning: declaration uses `sorry`
Suggested.lean:419:8: warning: declaration uses `sorry`
Suggested.lean:434:8: warning: declaration uses `sorry`
Suggested.lean:449:8: warning: declaration uses `sorry`
Suggested.lean:465:8: warning: declaration uses `sorry`
Suggested.lean:528:8: warning: declaration uses `sorry`
Suggested.lean:549:8: warning: declaration uses `sorry`
Suggested.lean:619:8: warning: declaration uses `sorry`
Suggested.lean:637:8: warning: declaration uses `sorry`
Suggested.lean:662:8: warning: declaration uses `sorry`
Suggested.lean:680:8: warning: declaration uses `sorry`
Suggested.lean:736:8: warning: declaration uses `sorry`
```

No line exceeds 100 characters. Each of the 55 library names backticked in the README was checked with `#check @`, against `Mathlib` and the four Tau Ceti modules above, at the pins: 0 errors.

## Dependency check and gate

The dependency check, with the command of the brief:

```
depcheck: 39 roadmaps, 144 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

The full gate, on a scratch tree holding the three package files:

```
gate LatticeSystemsWithRealScalingAndPlaces: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

The `git` failure is an artefact of the scratch tree, which is not a repository. `roadmaps resolve` on the README reports no cross-roadmap citation and no Lean name that is found nowhere.

## Supplier citations of changed sections

ContinuousRankLatticesAndFiltrations was read at the head of its draft pull request #6941 (326b1b4). CATZeroSpaces was read on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 (new step) | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes: axiom (iv), rel(tA + E, E) = rel(A, t⁻¹E), with t the identity, and (ii) | gives rel(A + E, E) = rel(A, E) |
| 5.2 (new step) | this roadmap 3.2(a), (b), 4.3(a), (C3) | yes | yes: rel = ind − ind(∩), ind(shift_s A) = ind A + s·card ι, the truncation supremum, the truncation identity | internal |
| 11.2 (N01) | this roadmap 11.1, 3.2(b), 5.3(b) | yes | yes: r(⊤) = o, ind(shift_s o) = s, rel(scale_(−β_i) S, scale_(−β_(i−1)) S) = (β_i − β_(i−1))·lr(S) for pure S | internal |
| 12.3 (Lean sentence) | this roadmap 12.2(a) | yes | yes: Λ is the map of 11.4(c) for every place | internal |
| Layer 7 preamble | this roadmap 6.1(b) | yes | yes: no v ≠ 0 scalar condition in the finite-length system | internal |
| Conventions (Formal statements) | ContinuousRankLatticesAndFiltrations 1.1, 3.1, 4.2, 5.1, 9.1, 10.1, Conventions | yes | yes: the nine restated definitions and the fields of `IsFiniteMassSystem` | bodies identical, checked by a script |
| 2.2, 12.2 | CATZeroSpaces 1.1, 3.1 | yes | yes: `isCATZeroSpace_tfae` (ii) ⇒ (i) on a complete space; geodesically convex sets | unchanged from the design |

## `additions.json`

`{"additions": []}`. The plan has no gaps. 12.1 is owned here in the special form that 12.3 needs, as the design and its review decided, so no supplier addition is proposed. No unit is written under `additions/`.

## Adversarial pass

K is a field, ℓ, ℓ′, ℓ₁, ℓ₂ are distinct lines in K², and "6.1" is the finite-length system, with len E = dim E for E = K or K². The values were computed by hand from the definitions in `Suggested.lean`.

### Theorems

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsShiftLattice.exists_metricSpace` | ℝ² with the coordinatewise order, val = sum, rank 2, shift_s F = F + s(1, 1), base 0; F = (1, 0), G = (0, 2) | ρ_FG(r) = max(1 − r, 0) + max(−2 − r, 0), ρ_GF(r) = max(−1 − r, 0) + max(2 − r, 0); 2∫_0^∞ (ρ_FG + ρ_GF) = 1 + 4 = 5; `shiftDist` = √5 = Euclidean | holds | none |
| `IsShiftLattice.completeSpace_and_isCATZeroSpace` | the same ℝ²; L² filtrations of K² (2.4) with F, G, H the one-step filtrations at three lines | ℝ²: Euclidean, complete and CAT(0) (Tau Ceti `IsCATZeroSpace.of_normedAddTorsor`); K²: d(H, M_(1/2))² = 1/4 < 3/4 = right side of 2.1(b), a strict CN inequality, so not flat but CAT(0) | holds | none |
| `IsShiftLattice.isLUB_range_inf_shift_of_isGeodesicSegment` | ℝ², F = (1, 0), G = (0, 2), τ = 1/2 and τ = 0 | τ = 1/2: coordinate 1, min(1 + s/2, −s/2), is largest at s = −1, value 1/2; coordinate 2, min(s/2, 2 − s/2), is largest at s = 2, value 1; least upper bound (1/2, 1) = midpoint; τ = 0: the supremum over s of min(F, G − s) is F = γ(0) | holds | none |
| `IsLatticeSystem.isShiftLattice` | 6.1 with E = K and ι = 1, A_a = K on (−∞, a]; ι = 2 with A, B = K² on (−∞, 0], then ℓ, resp. ℓ′, on (0, 1] | ind A_a = a; ind(shift_s A_a) = a + s = ind A_a + s·card ι; rel(A_a, A_b) = max(a − b, 0) = ind A_a − ind(A_a ∩ A_b); ι = 2: ind A = ind B = 1, ind(A ∩ B) = 0, ind(A + B) = 2, rel(A, B) = 1 | holds | none |
| `IsClosedSystem.rel_scale_eq_mul_scalingRate` | 6.1, E = K, ι = 2, S = K² on (−∞, −1], ℓ on (−1, 0]; S = shift_1(o) with ι = 1; S = 0 | first S: rate 2 = card ι (bound attained), rel(S, scale_(1/2) S) = 1/2 + 1/2 = 1 = (1/2)·2; shift_1(o): rate 1 ≤ 1; 0: rate 0 | holds | added in this job (5.2(b)) |
| `IsClosedSystem.scalingRate_sup_add_scalingRate_inf` | lines ℓ, ℓ′ on (−∞, −1]; S = K² on (−∞, 1] (not ⊆ o²), S′ = ℓ on (−∞, 3] | lines: 2 + 0 = 1 + 1; second pair: S + S′ is K² on (−∞, 1] and ℓ on (1, 3], rate 1 + 1 = 2; S ∩ S′ = ℓ on (−∞, 1], rate 1; 2 + 1 = 2 + 1 | holds, also outside o^ι | statement generalised in the README to every closed S |
| `IsClosedSystem.scalingRate_eq_add_scalingRate_inf_ker` | S = K² on (−∞, −1], ℓ on (−1, 0]; g : K² → K with kernel ℓ; g = 0 | gS = scale_1(o), rate 1; S ∩ ker g = ℓ on (−∞, 0], rate 1; 2 = 1 + 1; g = 0: 2 = 0 + 2 | holds | as above |
| `IsClosedSystem.exists_saturation` | S = ℓ on (−∞, −1]; S = K² on (−∞, −1], ℓ on (−1, 0] | first: P = ℓ on (−∞, 0], pure, lr(P) = rel(P, scale_1 o²) = 1 = rate(S); second: P = o², lr 2 = rate 2 | holds | none |
| `isClosedSystem_finiteLength` | E = ℤ/4 over ℤ (length 2); E = 0; E = K², ι = 2 | ℤ/4: rel(shift_1 o, o) = (1/2)·∫ over (0, 1] of len(ℤ/4) = 1 = 1·card 1, so (L6) holds; E = 0: rel(shift_1 o, o) = 0 ≠ 1, so `[Nontrivial E]` is needed; K²: the 3.2 Check values above | holds | none |
| `IsClosedSystem.rel_coordPower_map_eq` | E = ℚ over R = ℚ with v = 0 (6.1(b): integers act bijectively); a closed system with the condition at 2 or 3, if given; p = diag(2, 3), [[1, 1], [1, −1]]; Y = o^ι | v = 0: rel(o², p·o²) = 0 = v(det p), since p is invertible over ℚ; v₂: 1 = v₂(6) and 1 = v₂(−2); v₃: 1 = v₃(6) and 0 = v₃(−2); Y = o^ι: the second clause is the first, as rel(o^ι, o^ι) = 0; E = ℤ/4 over ℤ satisfies no condition (6.1(b)), so the theorem is vacuous there | holds; the hypothesis is satisfiable (v = 0) | none |
| `IsClosedSystem.exists_isFiltrationLattice` | 6.1, E = K², y = 1_ℓ; y = const_c | 1_ℓ: μ_y = ½δ_0 + ½δ_1, ν = image of μ_y on the diagonal, ∫ p.1 dν = 1/2; n(y) = K² on (−∞, 0], ℓ on (0, 1], ind = ∫ over (0, 1] of 1/2 = 1/2; const_c: n = shift_c(o), ind c = ∫ p.1 dν | holds | none |
| `IsClosedSystem.latticeDist_le_filtrationDist` | 6.1, E = K², y = 1_ℓ₁, y′ = 1_ℓ₂; the non-exact realisation through a fixed line ℓ₀ (11.1, Checks) | ν_(y,y′) has masses ½ at (1, 0) and (0, 1), so d(y, y′)² = 1; ρ_(n,n′)(r) = (1 − r)/2 on (0, 1), so d(n, n′)² = 2∫_0^1 (1 − r) dr = 1; d(n, o)² = 2∫_0^1 (1 − r)/2 dr = 1/2 = M(y, y) = ‖y‖²; non-exact: n = n′, so 0 < 1 | holds (inequality strict in the second case) | none |
| `exists_tendsto_sqBusemann` | X = ℝ, γ(t) = 2t; γ constant (c = 0); the tripod with the unit ray along the first leg | f_t(n) = (4t² − (2t − n)²)/(2t) = 2n − n²/(2t) → 2n; busemann of t ↦ t at n is n, so b = 2·n; LipschitzWith 2; (c): (n − 2)² ≤ n² + 4 − 4n, with equality; c = 0: f_t(n) = −d(n, γ0)²/(2t) → 0; tripod: b = ± distance to the centre, concave along the geodesic between the other two legs; with /t instead of /(2t) the limit would be 4n | holds | none |
| `IsClosedSystem.integral_centred_mul_le_sqBusemann` | 6.1, E = K², y = 1_ℓ with z = 1_ℓ′, z = y, and y = const_c | m(y) = 1/2, ‖y°‖² = ½·¼ + ½·¼ = ¼, so speed 1/2; ray 2 = n(y(a/2 + 1/2)) is the step ⊤ up to −1 and ℓ on (−1, 1], at distance 1 = 2·½ from o; z = 1_ℓ′: M(y°, z°) = ½(½)(−½) + ½(−½)(½) = −¼ = b_y(ev z), equality because Λ is an isometry; z = y: M = ¼ = b_y(ev y); const_c: ‖y°‖ = 0, ray constant at o, b = 0 and M = 0 | holds | restated in this job on X with a metric binder, adding concavity and the Lipschitz bound |
| `isRealisation_unitStep_and_unitBracket` | E = K²; E = K | lr(unitStep ℓ) = rel(unitStep ℓ, scale_1 o) = (1/2)·∫ over (−1, 0] of dim ℓ = 1/2 = `lengthRatio` ℓ; [1_ℓ₁], [1_ℓ₂] at distance 1 = d(1_ℓ₁, 1_ℓ₂); E = K: X is a line, d([const_c], [const_e]) = abs(c − e) | holds | none |

### Definitions

| definition | instance | values computed | result |
|---|---|---|---|
| nine restated definitions | comparison with the supplier's companion file | 0 differing bodies | identical |
| `IsStrictCompleteSystem` | comparison with the supplier's `IsFiniteMassSystem` and the RealisationOfMatrixRankFunctionals package; 6.1 | identical fields except `mass_lt_top`; in 6.1, rel of the whole space over 0 is ∞, so finite mass would exclude the main example | correct choice |
| `IsShiftLattice` | ℤ with val the identity and integer translations | no order automorphism raises val by 1/2, so there is no `shift (1/2)`: not an instance | rejects integral flows, as 1.1 says |
| `IsSquareIntegrablePoint` | flow in one direction on ℝ², F = (a, b) | relRank(F, shift_r 0) = max(a − r, 0) + max(b, 0), integrable on (0, ∞) iff b ≤ 0; relRank(0, shift_r F) = max(−a − r, 0) + max(−b, 0), integrable iff b ≥ 0; so the L² points are the line b = 0, and (1, 1) fails | as in 1.2 |
| `coordPower`, `coordSum` | o = K on (−∞, 0] | `coordPower o 2` = o², the pairs of functions vanishing on (0, ∞); `coordSum A B` = {f : f ∘ inl ∈ A, f ∘ inr ∈ B} = A × B | as in 9.2 there |
| `latticeLogIndex` | shift_s(o) in 6.1, E = K | rel(shift_s o, o) − rel(o, shift_s o) = max(s, 0) − max(−s, 0) = s | as in 3.2 |
| `IsPureSubspace`, `closedLocalRank`, `scalingRate` | S = ℓ on (−∞, −1], t = 1/2 | S ∩ scale_(1/2)(o²) = ℓ on (−∞, −1] ≠ scale_(1/2) S = ℓ on (−∞, −3/2], so not pure; ℓ on (−∞, 0] is pure with lr 1 | as in 4.2 and 5.3 |
| `IsScalarCondition` | the source's "condition at 4" (q ↦ multiplicity of 4) | v(4) = 1 but v(2) + v(2) = 0, so the additivity clause fails | rejects it, as the 4.2 Check says |
| `levelEval`, `levelBracket`, `finiteLengthShift`, `finiteLengthUnit` | [V] for V = K on (−∞, a] | the image of [V] under evaluation at ω is V_ω (use the function equal to v at ω and 0 elsewhere); `finiteLengthShift s` [V] = [V_(· − s)], i.e. K on (−∞, a + s]; `finiteLengthUnit` = o | as in 6.1 |
| `IsFiltrationLattice`, `IsSquareIntegrableLattice`, `latticeDist` | s ≡ ⊤ (11.2, Checks) | F_s contains every shift_β(o), so there is no closed upper bound and no n with `IsFiltrationLattice`; the integrability fields of X hold for shift_c(o) and fail for nothing in 6.1 (6.2(a)) | as in 11.2 and 3.4 |
| `constFiltration` | c = 0 | ⊤ for a ≤ 0, ⊥ after; matches const_c of the supplier's 3.2 | as there |
| `lengthRatio`, `unitStep`, `unitBracket` | E = ℤ/4 | `lengthRatio` on 0 ⊂ 2ℤ/4 ⊂ ℤ/4 is 0, 1/2, 1, as in the 6.1 Check | as in 6.1 |
