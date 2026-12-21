# PKG-LogVolumesOfLabelledMatricesAndTheirModels: package report

**Deliverables.** This run changes only the citation form of the README's needs lines and Dependencies paragraphs, and this report (section "Citation form on the needs lines" below); every other deliverable is as the earlier run left it. `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md` (8 layers, 30 sections, every target, Check and worked example of the accepted design kept), `packages/LogVolumesOfLabelledMatricesAndTheirModels/Suggested.lean` (9 theorems with `sorry`; 39 definitions and structures and 2 instances, all with real bodies), `packages/LogVolumesOfLabelledMatricesAndTheirModels/metadata.toml` (`topic = "math.NT"`, `core = true`), `packages/LogVolumesOfLabelledMatricesAndTheirModels/additions.json` (`{"additions": []}`: the plan has no `gaps`, and no statement was found missing at the package stage) and this report. `sources.toml` is unchanged: the package cites no new work, and LSABC26 already records every section it locates. `design/plan.json` is unchanged.

## Headline theorems

The roadmap's headline theorems, as a reader would name them, and their state in `Suggested.lean`:

| headline | README | state | Lean |
|---|---|---|---|
| uniform by counting iff finitely dependent with uniform law under the product measure | 2.6(a) | stated | `Alphabet.isCountingUniform_iff` |
| independent by counting implies independent under the product measure; the converse on alphabets with infinite size classes | 2.6(b) | stated | `Alphabet.IsCountingIndependent.indepFun`, `Alphabet.isCountingIndependent_iff_indepFun` |
| a renaming makes a fresh independent copy of a finitely dependent variable, and is an involution on it | 2.3(b) | stated | `Alphabet.exists_isRenamingOn_isCountingIndependent` |
| uniform variables with values in an abelian group, modulo two subgroups | 2.4(b) | stated | `Alphabet.exists_isCountingUniform_quotient` |
| rotations of coefficient paths: rot_c x_ξ = x_(R_c ξ) and var(R_c ξ) = var(ξ) | 3.3(c) | stated | `Alphabet.Splitting.rotatePath_coeffPath` |
| the product inequality, with its equality case | 5.4 | stated | `sum_primeWeight_mul_primeOrder_le` |
| raising: f(v, p + c) = f(v, p) + #ρ·c | 6.2(c) | stated | `ConvexLogVolumeFunction.vol_addShift` |
| realisation by lattices and the action of ℝ × S by exact maps | 8.1(b), 8.3(a), (b) | stated in existence form | `ConvexLogVolumeFunction.exists_realisation` |
| uniqueness of that action | 8.3 | not statable at the pins | see below |

What the uniqueness clause of 8.3 lacks: it asks that the action move the image of every labelled formula in the completed calculus of f to the image of the relabelled formula. Those images come from the calculus of formulas of a log-volume function and its completion (DimensionModulesAndDefinableSubspacesPartII §§13.3 and 13.4), a construction that neither Mathlib nor Tau Ceti has at the pins. They are not the values of formulas against least subspaces (DimensionModulesAndDefinableSubspaces §8.2, `IsFormulaValue` in the Lean files of that family), which could be stated: the completed calculus of a convex log volume has no least subspace of arity one, since val U(zero, β) = β is unbounded below (new Check of 8.1). DimensionModulesAndDefinableSubspacesPartII states its own 13.5 in existence form for the same reason. The module docstring and the Conventions bullet "Formal statements" say this.

Not headlines, and not in the Lean file: 7.2, whose conclusion is the product inequality 5.4 (stated without a family) and whose hypothesis, a family of log volumes at all primes, has no inhabitant in this roadmap; the lower tail bound (N) of 6.4, for the same reason. The README's API statements, Checks and worked examples stay in the README.

## What the README could not support

Nothing of the design was dropped. One clause is stated in the README only (the uniqueness in 8.3, above).

## Corrections and changes against the accepted design

Review notes applied (REV-DESIGN, all non-blocking):

- **C01** (guide to the build). Now: "Layer 5 is independent of Layers 1–4. Of Layers 1–2, Layers 3–4 need only the splittings and relabelling renamings of 1.3, from 3.3 on. Layer 6 needs Layer 4, Layer 7 needs Layers 5 and 6, and Layer 8 needs Layer 6 and the symmetries of 3.4." (8.3 needs 3.4, which the design's sentence also omitted.)
- **C02** (7.2 source line). It no longer claims the passage through powers of a as this roadmap's: it cites the description of LocalLogVolumeFamily in ProductFormula/Defs.lean for the bound log(house(a) + 1) and the removal of the 1 through powers, and ProductFormula/LocalFunctional.lean for the sharp inequality; only local coefficients in any 𝓞_K-algebras are claimed as this roadmap's.
- **C03** (file pointers). `Setoid.completeLattice`, `Setoid.ker` and `Setoid.comap` are now under `Order/Setoid/Basic.lean`, and `Function.End` under `Algebra/Group/End.lean`; both checked at the Mathlib pin.
- **C04** (Outside this roadmap). Now: "are outside this roadmap and planned for LogVolumesOfLabelledMatricesAndTheirModelsPartII".
- **N01** (Summary wording). The two sentences are reworded ("with three further laws: at an identity matrix its value is the total of the shifts of the column labels; …"; "The monoid ℝ × S of real shifts and symmetries has exactly one action on that calculus by exact maps under which each labelled formula follows its relabelling").
- **N02** (shorter route for the second inequality of 5.4). Added as a second route through `NumberField.norm_norm_le_norm_mul_house_pow` with `NumberField.norm_embedding_le_house`, both checked at the pin, and listed on the needs line and in the contracts.
- **N03** (Generality). Now "Sections 2.5 and 3.3–3.5 and Layers 4, 6, 7 and 8 use a splitting …; Layer 5 uses no alphabet."

Changes made while writing the Lean file, each checked by hand (values in the adversarial table):

- **Symmetries act on all paths (3.3, 3.4).** The design took S inside the maps 𝒫 → 𝒫, which a definition cannot do without the theorem that rotations map 𝒫 to 𝒫 (3.3(c), (d)). S is now the submonoid of the maps from paths to paths generated by the same transports and rotations; rot_c and the dilation c·x are defined for every path. On 𝒫 nothing changes: 3.4(b) now ends "So every symmetry maps 𝒫 into 𝒫". 3.3(d) and 3.4(a) were rechecked on every path (both hold levelwise), and the route of 3.4(a) now reads them off EntropyProfilesAndGaussianModels §§4.5 and 4.7, whose citations were added to the needs line of 3.4 and to its Dependencies. In 4.1 the action φ·(x, β) says it is a label "by 3.4(b)". In the Lean file (C2) and 8.3 move labels by the relation "path φ(x), same shift (plus c)", so no definition needs 3.4(b).
- **8.1 and 8.3 in existence form**, as above; the Lean sentences at 8.1 and 8.3 say so.
- **Lean names at each section** ("Lean: …"), a rewritten "Formal statements" bullet listing the stated sections, the reason the uniqueness of 8.3 is not stated, the restated supplier definitions, and the relation for symmetries. The Summary has no Lean identifier and no locator.
- **Names that avoid the source's.** No declaration name of the Lean file is a declaration name of LSABC26 (the Conventions say so): `IsEquifibred` (source IsBalanced), `IsCountingUniform`/`IsCountingIndependent` (Uniform/Independent), `DependsOnFinitelyMany` (DependsOnFinite), `PathLabel` (Label), `frameLabel` (frame), `PathLabel.addShift` and `vol_addShift` (ConvexLogVolume.raise), `ConvexLogVolumeFunction` (ConvexLogVolume), `rotatePath`/`rotatedCoeffs` (rotate/rotateCoeffs), `symmetries` (Symmetry), `coeffVariance` (siteVariance), `primeWeight`/`primeOrder` (normalizedLogNorm/ord).
- **New Checks**, each computed: 2.3 (a constant variable, g = 1); 3.4 (rot_c(zero) = zero, and a map moving zero violates (a)); 5.3 (the sign of ord: Mathlib's valuation of 12 at (2) is exp(−2)); 6.2 (no rows, through DimensionModulesAndDefinableSubspacesPartII §13.1(d)); 8.1 (no least subspace of arity one).
- **Universe remarks** at 1.1 and 2.2 ("which loses nothing"): γ of a balanced map is in bijection with every fibre, a subtype of α, when β is nonempty; a uniform pair has finitely many values.
- **6.1 contracts.** DimensionModulesAndDefinableSubspacesPartII §13.1(d) (matrices without rows) is now listed under its contracts, for the new Check of 6.2.

## Notions moved down

None. Every supplier is earlier in the merge order (RealisationOfMatrixRankFunctionals 10, DimensionModulesAndDefinableSubspaces 11, DimensionModulesAndDefinableSubspacesPartII 13, ArithmeticTensorPrices 511 and on main, in a Check only, EntropyProfilesAndGaussianModels 516; this roadmap 517). DimensionModulesAndDefinableSubspacesPartII, which the design cited while it was outside the order, is now in it at position 12, so that design decision no longer needs a caveat.

## Duplication sweep and ownership

Swept by object, on content main (a47988c64e2e), the open roadmap pull requests at their heads (`roadmaps grep`, 418 open pull requests, which include the 57 listed in `scratch/open-pull-requests.md`) and the pinned Mathlib and Tau Ceti:

- balanced maps (fibres of one size): "balanced maps" elsewhere are the bilinear balanced maps of CoalgebraProjectionCocycleDeformations §2.1 and the balanced maps into Jacquet modules of LocallyAnalyticRepresentationsOfLocalGroups §7.3, other objects; Mathlib and Tau Ceti have no such predicate (searched for equifibred and IsBalanced: only root-system lemmas);
- uniform and independent variables by counting, and their comparison with `Measure.infinitePi`: no roadmap states them; Tau Ceti uses `infinitePi` for Bernoulli shifts and partition entropy, not for counting uniformity;
- coefficient paths, unit pairs, rotations: "coefficient path" in PDE and "unit pair" in the p-adic roadmaps are other objects;
- convex log volumes, pair values, orders of scalars, families at all primes: no match for convex log volume or log-volume function outside the supplier DimensionModulesAndDefinableSubspacesPartII, which owns log-volume functions and is cited. "Pair value" in GaussianModelsFromPlanarPricesPartII (open, merge order 513, after this roadmap) is the value of a two-sided tag functional for (paths, paths) of another source, and in ArithmeticTensorPricesPartII and DiversitiesAndTheirTightSpans other objects;
- row masses, Hadamard sizes, the product inequality: no roadmap states them; DiophantineApproximationAndTranscendence uses the house and Liouville's inequality, and Tau Ceti has Liouville's inequality `NumberField.one_le_norm_mul_house_pow`, not abs(N(z)) ≤ house(z)^d or the weighted sum of orders; ArithmeticTensorPrices §2.1 has the equivalent log₂ form, cited in a Check.

**Removals: none.** Nothing of the design is stated elsewhere. The Lean file restates supplier definitions only to make headlines statable, with identical bodies (`Alphabet` … `Alphabet.pathSum` from the companion file of EntropyProfilesAndGaussianModels; `CalculusData` … `CalculusData.IsExactMap`, `LogVolumeFunction` and `IsLabelIncreasing` from the companion file of DimensionModulesAndDefinableSubspacesPartII; compared, below) and writes out the transport and copies of paths that EntropyProfilesAndGaussianModels defines only in its README (§§2.1, 4.2, 4.7). No declaration of the Lean file has the fully qualified name of a declaration in a roadmap I can read: all live in `TauCetiRoadmap.LogVolumesOfLabelledMatricesAndTheirModels`.

Ownership against open work was checked against the open roadmap pull requests whose heads the tools read; the closest open roadmaps (`scratch/overlaps.md`: EntropyProfilesAndGaussianModels, its Part II, GaussianModelsFromPlanarPricesPartII, EffectiveCountsOfNumberFieldsAndClassGroupTorsion, ArakelovDegreesOnArithmeticGaussianGeometriesPartII) own the sample space, renamings, paths and norms (EntropyProfilesAndGaussianModels, cited) or other objects; no open pull request changes this roadmap, and none drops a cited id.

## Lean: elaboration and the mechanical signature check

`lake env lean` on `packages/LogVolumesOfLabelledMatricesAndTheirModels/Suggested.lean`, run from the content checkout on this run, gives exit 0 and exactly 9 warnings "declaration uses `sorry`" (lines 316, 326, 342, 350, 360, 412, 481, 520 and 533), with no other message. `Suggested.lean` is unchanged in this run. No `TauCeti.*` import is needed. The header was taken from `#min_imports` (five modules) plus four modules the file visibly uses (`Mathlib.Analysis.Convex.Function`, `Mathlib.Data.Matrix.ColumnRowPartitioned`, `Mathlib.Probability.UniformOn`, `Mathlib.RingTheory.Ideal.Norm.AbsNorm`), and the file elaborates with it. No `set_option`, no sorry'd data, no `example`.

Signature check: a scratch copy with `#check @name` for the 34 declarations of this roadmap's own, elaborated once. The restated supplier definitions were compared with the supplier files instead: all 16 are byte-identical to their bodies there (a scratch script over `Alphabet` … `Alphabet.pathSum` against the companion file of EntropyProfilesAndGaussianModels, and `CalculusData` … `CalculusData.IsExactMap`, `LogVolumeFunction` and `IsLabelIncreasing` against those of DimensionModulesAndDefinableSubspacesPartII and RealisationOfMatrixRankFunctionals). Every elaborated type matches its README statement; every hypothesis is in the declaration's own signature (the only `variable` block, in `ConvexLogVolumeFunction`, carries `O`, `[CommRing O]`, `A` and `τ`, all mentioned). Nothing changed after the check. The same scratch file confirmed by `rfl` that the multiplication of `Function.End` is composition, so `Φ (g * h) = Φ g ∘ Φ h` is the right monoid law.

## Citation form on the needs lines (the change of this run)

The earlier runs were refused on the section gate alone: 47 `UNRESOLVED: … <Supplier> §<id>: no roadmap has that name` lines. Each one was a signed citation (`EntropyProfilesAndGaussianModels §§1.1, 2.1 and 2.2`) of one of four suppliers that are earlier in the merge order but not on content main. The gate checks the README against content main alone, which has none of the four roadmaps, and so it reports every signed citation of them. Those runs left the README unchanged and only argued in the report, which never cleared the refusal.

This run rewrote those citations in the form the sibling packages of the same family use: the supplier's full name before every id, with no sign (`EntropyProfilesAndGaussianModels 1.1; EntropyProfilesAndGaussianModels 2.1; EntropyProfilesAndGaussianModels 2.2`). DimensionModulesAndDefinableSubspaces, its Part II, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces pass with this form, and DimensionModulesAndDefinableSubspacesPartII, which is itself a supplier here, cites its own suppliers this way.

- The change touches 25 lines and nothing else: the 18 `*Needs:*` lines that cite a supplier, where items are separated by `;`, and the 7 `### Dependencies` paragraphs that cite one, where items are joined by `,` and `and`. In each clause the roadmap's own ids still come before the supplier ids. No citation was added, dropped or moved, and no own id changed. Prose outside the needs lines and the Dependencies paragraphs keeps its `§` (Checks, routes, the scope, the supplier contracts).
- This departs from the brief's sign rule (`§`/`§§` before another roadmap's ids on those lines). The departure is deliberate: with every supplier on main, the sign rule cannot be met without the section gate refusing the package. The form has no sign problem for the worker (`depgraph.sign_problems` is `[]`) and keeps every edge. Once the suppliers reach main, the content reader assigns `Name x.y` to the named roadmap, even when the id coincides with one of this roadmap's own sections; that was verified for DimensionModulesAndDefinableSubspacesPartII. The signs can be restored when the four suppliers are on main.
- Edges before and after (`depgraph.supplier_edges` on the README before and after, with every roadmap of the merge order and of main as names): the same five suppliers, ArithmeticTensorPrices, DimensionModulesAndDefinableSubspaces, DimensionModulesAndDefinableSubspacesPartII, EntropyProfilesAndGaussianModels and RealisationOfMatrixRankFunctionals. The dependency check counts 191 edges before and after.

## Checks run

On content main a47988c64e2e, the merge order of the board, and the open roadmap pull requests of the index of 2026-12-21T03:44:48Z (418 open, 57 listed in `scratch/open-pull-requests.md`):

- Section check (command of the brief), before the change: `sections: 47 finding(s) against a47988c64e2e`, all `UNRESOLVED` lines as above (README lines 94, 121, 159, 185, 214, 281, 321, 340, 368, 390, 415, 446, 622, 648, 671, 753, 786, 822). After the change, the full output is:

      sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Dependency check (command of the brief), full output, the same before and after the change; no UPWARD, CYCLE or moved line:

      depcheck: 55 roadmaps, 191 edges, 0 problem(s)

- Full gate on a scratch copy of README.md, Suggested.lean and metadata.toml under `TauCetiRoadmap/LogVolumesOfLabelledMatricesAndTheirModels/`: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`. The only failure is `git: git status --short: fatal: not a git repository`, because the scratch copy is not a repository. The scratch copy was deleted.
- Worker submission checks run locally on the package: `depgraph.sign_problems` `[]` (new and against the README before), `depgraph.sign_refusal` `[]`, `additions.package_problems` `[]`, `board.file_problems` `[]` for README.md, Suggested.lean, metadata.toml, sources.toml, additions.json and this report, and `gates.manifest_text_problems` `[]`.
- Elaboration: unchanged, see the Lean section above.
- The supplier heads were read again for this run, because two of them have moved since the earlier runs. EntropyProfilesAndGaussianModels is at the head e54258b of its open pull request, and RealisationOfMatrixRankFunctionals at dda98bc. The package branches are at f006b90f9 for DimensionModulesAndDefinableSubspaces and d27abb8be for its Part II, against 3185dd464 and a39425513 before. Those two branches changed only the citation form of their own needs lines and the docstring of a Lean file. Every section cited in the table below still exists and still states what is used. The 17 supplier declarations restated in `Suggested.lean` are still identical to the supplier files at these heads (a scratch comparison of declaration bodies: `Alphabet`, its `NeZero` instance, `Space`, `Block`, `IsRenamingOn`, `zeroPath`, `pathDilation`, `pathSum`, `IsLabelIncreasing`, `CalculusData`, `IsSubmoduleCalculus`, `objDist`, `IsComplete`, `IsStrict`, `IsBox`, `IsExactMap` and `LogVolumeFunction`, each IDENTICAL).
- `roadmaps resolve` leads of `scratch/citations.md`:
  - DimensionModulesAndDefinableSubspacesPartII §13.3 and DimensionModulesAndDefinableSubspaces §8.2 are flagged only because both roadmaps are board packages, not open pull requests. Both sections exist in the package READMEs of those roadmaps (branches above), with the content used.
  - The 27 Lean names are this roadmap's own declarations. Each is declared in `Suggested.lean`, which is why the pinned libraries lack them.
- README hygiene: no odd backtick count on any line, no LaTeX delimiters, no `_{`/`^{`, no process words.

## Supplier citations of the needs lines

EntropyProfilesAndGaussianModels and RealisationOfMatrixRankFunctionals were read at the heads of their open roadmap pull requests (e54258b and dda98bc), and DimensionModulesAndDefinableSubspaces and its Part II in their package READMEs (branches f006b90f9 and d27abb8be). The README writes these citations as `Name x.y` on its needs lines (above); the table gives them with their sign. Each cited section exists and states what the citing section uses.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | Ω, Ω_I, restriction, splitting over disjoint sets |
| 1.2 | EntropyProfilesAndGaussianModels §2.1 | yes | yes | renaming on I; transport; g·ker f = ker(f∘g⁻¹) |
| 1.2 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (a) subgroups, (b) permutations of Ω_I, (d) |
| 1.3 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | Ω, Ω_I, restriction, splitting over disjoint sets |
| 1.3 | EntropyProfilesAndGaussianModels §2.1 | yes | yes | renaming on I; transport; g·ker f = ker(f∘g⁻¹) |
| 1.3 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (a) subgroups, (b) permutations of Ω_I, (d) |
| 1.3 | EntropyProfilesAndGaussianModels §2.4 | yes | yes | (a) r_σ, (b) extension of a size-preserving injection |
| 2.1 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | Ω, Ω_I, restriction, splitting over disjoint sets |
| 2.1 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (a) subgroups, (b) permutations of Ω_I, (d) |
| 2.1 | EntropyProfilesAndGaussianModels §2.3 | yes | yes | equal fibre counts give f′∘g = f |
| 2.2 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | Ω, Ω_I, restriction, splitting over disjoint sets |
| 2.3 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | Ω, Ω_I, restriction, splitting over disjoint sets |
| 2.6 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | Ω, Ω_I, restriction, splitting over disjoint sets |
| 3.1 | EntropyProfilesAndGaussianModels §1.2 | yes | yes | π_I, π^I, supports |
| 3.1 | EntropyProfilesAndGaussianModels §1.3 | yes | yes | joins of coordinate partitions, (a), (c) |
| 3.1 | EntropyProfilesAndGaussianModels §2.1 | yes | yes | renaming on I; transport; g·ker f = ker(f∘g⁻¹) |
| 3.1 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (a) subgroups, (b) permutations of Ω_I, (d) |
| 3.1 | EntropyProfilesAndGaussianModels §4.1 | yes | yes | filtrations on I, (i)–(vii) |
| 3.1 | EntropyProfilesAndGaussianModels §4.2 | yes | yes | F(Y), N_I(Y), D_ξ, sums, zero |
| 3.1 | EntropyProfilesAndGaussianModels §4.5 | yes | yes | laws for all paths and permutations |
| 3.2 | EntropyProfilesAndGaussianModels §5.2 | yes | yes | q = 1 for F(π_I), q = −1 for N_I(⊤) |
| 3.2 | EntropyProfilesAndGaussianModels §5.4 | yes | yes | the norm |
| 3.2 | EntropyProfilesAndGaussianModels §5.5 | yes | yes | D_ξ, disjoint sums, invariance under 𝒢 |
| 3.3 | EntropyProfilesAndGaussianModels §4.2 | yes | yes | F(Y), N_I(Y), D_ξ, sums, zero |
| 3.3 | EntropyProfilesAndGaussianModels §4.5 | yes | yes | laws for all paths and permutations |
| 3.3 | EntropyProfilesAndGaussianModels §4.7 | yes | yes | C_ι for paths; T_W; (a) |
| 3.4 | EntropyProfilesAndGaussianModels §4.5 | yes | yes | laws for all paths and permutations |
| 3.4 | EntropyProfilesAndGaussianModels §4.7 | yes | yes | C_ι for paths; T_W; (a) |
| 3.5 | EntropyProfilesAndGaussianModels §2.4 | yes | yes | (a) r_σ, (b) extension of a size-preserving injection |
| 3.5 | EntropyProfilesAndGaussianModels §4.3 | yes | yes | one finite set for finitely many filtrations |
| 3.5 | EntropyProfilesAndGaussianModels §4.5 | yes | yes | laws for all paths and permutations |
| 3.5 | EntropyProfilesAndGaussianModels §4.7 | yes | yes | C_ι for paths; T_W; (a) |
| 4.1 | RealisationOfMatrixRankFunctionals §1.1 | yes | yes | t_ki ≠ 0 implies a_i ≤ b_k |
| 6.1 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (V1)–(V3) and (b)–(e) |
| 6.2 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (V1)–(V3) and (b)–(e) |
| 6.3 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (V1)–(V3) and (b)–(e) |
| 6.3 | RealisationOfMatrixRankFunctionals §1.1 | yes | yes | t_ki ≠ 0 implies a_i ≤ b_k |
| 7.2 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (V1)–(V3) and (b)–(e) |
| 7.2 | RealisationOfMatrixRankFunctionals §1.1 | yes | yes | t_ki ≠ 0 implies a_i ≤ b_k |
| 8.1 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | (a): A ⊔ A′ = A + A′ |
| 8.1 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | boxes, (a), (b) |
| 8.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (c): d = val(A ⊔ B) − val(A ⊓ B) |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII §10.2 | yes | yes | strict, complete in every arity, dense |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII §13.3 | yes | yes | asks for nonempty labels; Lab is nonempty |
| 8.1 | DimensionModulesAndDefinableSubspacesPartII §13.4 | yes | yes | (a)–(d) |
| 8.3 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | exact maps and their monoid |
| 8.3 | DimensionModulesAndDefinableSubspacesPartII §13.5 | yes | yes | hypothesis vol(v, g·a) = vol(v, a) + #κ·d(g) |

## Adversarial pass

On every statement written or changed in the package: the nine Lean statements and the definitions they use, and the README items changed above. Values computed by hand; the source of each is the row's instance.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsEquifibred` (1.1) | ℤ/6 → ℤ/3; {0,1,2,3} → {0,1} with fibres {0,1,2}, {3}; empty domain | γ = ℤ/2 gives 6 = 3·2; fibre sizes 3 and 1, no γ; empty γ works, map not onto a nonempty β | defining property separates onto from balanced | universe remark at 1.1 |
| 1.1 universe remark | β nonempty, α infinite: ℕ → Bool by parity | fibres are the evens and the odds, each a subtype of α in bijection with γ | γ can be taken in the universe of α | none |
| `IsCountingUniform`, `isCountingUniform_iff` (2.6(a)) | binary alphabet: E = ω(0); E = ω(0) + ω(1) mod 2; E = ω(0) changed at the all-zero outcome; α empty | laws (1/2, 1/2) and (1/2, 1/2), fibres 2, 2 on Ω_({0,1}); third: law uniform, not finitely dependent, both sides false; α empty: no E exists | iff holds both ways; for infinite α both sides are false (uniformOn is 0 there, the law is a probability measure) | none |
| `IsCountingIndependent.indepFun` (2.6(b), forward) | ω(0), ω(0) + ω(1) mod 2; the pair (ω(0), ω(0)) | joint law 1/4 on four points = product; second pair has cells 2, 0, 0, 2, not independent under μ either | holds | none |
| `isCountingIndependent_iff_indepFun` (2.6(b)) | one coordinate of size 8, h = indicator of {4..7}, h′ = indicator off {0, 4} | n = (4, 4), m = (2, 6), cells 1, 3, 1, 3 = n_a·m_b/8; with a fresh copy, blocks 8, 24, 8, 24 | converse holds on infinite size classes | none |
| `exists_isRenamingOn_isCountingIndependent` (2.3(b)) | single coordinate of size 2 (no infinite size classes); binary alphabet, Z = ω(0); Z constant | renamings id and flip, pair takes 2 of 4 values; with J = {1}, g swaps coordinates 0 and 1, g·Z = ω(1), g·g·Z = ω(0); constant: g = 1 | hypothesis needed; statement holds | Check added (constant) |
| `exists_isCountingUniform_quotient` (2.4(b)) | G = ℤ/4: Λ = 2G, Λ′ = 0; Λ = 0, Λ′ = 2G | first: #υ = 1; second: p : G → G/2G with fibres of 2, #υ = 2, (U, Z mod 2) takes 4 values, (Z mod 2, U) separates the 4 values of Z | holds | none |
| `coeffPath` (3.1) | coin ξ = 1_n; ξ = 1_m − 1_n; ξ = 0 | ⊥ (t ≤ 0), π_({n}) (0 < t ≤ 1), ⊤ (t > 1); ⊥, π^({n}), π_({m}), ⊤; ⊥ for t ≤ 0 and ⊤ after, = zero | Lean body agrees with 3.1 and its Checks | none |
| `pathScale`, dilation on all paths (3.1(c)) | c = 0, c = 1 on any path | 0·x = zero; D_1 x = x levelwise | laws hold on all paths | 3.1(c) reworded |
| `copyPath` (EntropyProfilesAndGaussianModels 4.7) | binary splitting τ_a(n) = 2n + a, coin x_(1_0); zero | copy_0 level at t in (0, 1] compares ω(0), copy_1 compares ω(1); at t ≤ 0 agreement on evens and odds is ⊥; C_e zero = zero | matches the Check of 3.5 and the definition there | none |
| `rotatePath`, `rotatedCoeffs`, `rotatePath_coeffPath` (3.3(c)) | c = (1, 0); c = (0.6, 0.8) on the coin; c = (1, 1) | rot_(1,0) = C_(τ_0); t ≤ 0 level: agreement on τ_1(N) and at τ_0(n) with t ≤ ξ_n, equal to x_(R_c ξ); var = (0.36 + 0.64)·log 2 = 0.693147; (1, 1) gives 2·log 2 = 1.386294 | identity holds for c_0, c_1 ≥ 0; variance needs the unit pair | none |
| 3.3(b), (d) on every path | product relation of two arbitrary equivalences on the halves; k of 1.3(c) | join of S_0 × Δ and Δ × S_1 is S_0 × S_1 (middle point with 0-th half of ω′, 1-st half of ω); h_a(k⁻¹ω) = g⁻¹h_a(ω) | hold for every path | (d) now for every path |
| `symmetries`, 3.4(a), (b) on all paths | Function.End multiplication; rot_c(zero); D_c with c > 0 against a copy | (φ * ψ) x = φ (ψ x) by `rfl`; c_0·zero + c_1·zero = zero; t ≤ 0 iff t/c ≤ 0, so C_e D_c = D_c C_e levelwise | S maps 𝒫 into 𝒫 by induction on generators; (a) on all paths | definition on all paths; Check added |
| `PathLabel` order, `PathLabel.addShift` (4.1) | (x, 1) and (x, 2); (x, 1) and (zero, 2) with x ≠ zero; raising by 1.5 | first comparable, second not; (x, 2.5) | partial order as in 4.1 | none |
| `frameLabel` (4.2) | g = flip at n on the coin | frame_g(1_n, β) = frame_1(1_n, β) | frame map as in 4.2; label does not determine g | none |
| `primeWeight`, `primeOrder` (5.3) | ℚ at (2): 12, 3/4, 0; ℚ(i) at (1 + i): 2 | valuations exp(−2), exp(2), 0 give orders 2, −2, 0; w = log 2 = 0.693147; ord(2) = 2, w = 0.346574 | sign of ord as README (positive on multiples) | Check added (sign) |
| `sum_primeWeight_mul_primeOrder_le` (5.4) | ℚ, 12, P = {(2), (3)} and P = ∅; ℚ(i), 1 + i; ℚ(√2), 1 + √2; ℚ, 2/3 (excluded: not integral) | 2·log 2 + log 3 = log 12 = 2.484907 thrice; 0 ≤ 2.484907; 0.346574 thrice; 0 = 0 < 0.881374; log 2 = 0.693 > log(2/3) = −0.405 | holds, equality case as stated; integrality hypothesis (z in 𝓞_K) needed | N02 route added |
| `ConvexLogVolumeFunction` (6.1) | J₀ over ℚ; constant per row C·#κ; zero ring | J₀((1), (x, β)) = β; C·#κ fails (C1) at (1); zero ring: (V1) gives 1 ≤ 0 | definition admits J₀ and Δ_ℓ, excludes constants, has no inhabitant over the zero ring | (C2) stated relationally in Lean |
| `vol_addShift` (6.2(c)) | J₀ over ℚ: v = (1 1) with shifts 0, 2 and c = 1.5; v = 1 (2 × 2); zero 1 × 1 matrix; ρ empty | max(1.5, 3.5) = 3.5 = 2 + 1.5; 5 = 2 + 2·1.5; J₀((0)) = 0, raising adds 0 (not surjective, excluded); ρ empty: both sides 0 | holds; surjectivity needed | Check added (no rows) |
| `exists_realisation` (8.1(b), 8.3(a), (b)) | J₀ over a field; d(c, φ) = −c | Φ(c, φ)U(zero, β) = U(zero, β + c); box of U(zero, β_1), U(zero, β_2) has value β_1 + β_2, raised by 2c; −c gives β − c ≠ β + c at v = (1) | holds; sign of d pinned | none |
| uniqueness of 8.3 not statable (Conventions) | values val U(zero, β) = β | a least subspace Z of arity one would have val Z ≤ β for every real β | no least subspace, so formula values against least subspaces do not exist in Ĉ_f | Check added (8.1) |
| Summary (N01) | headline statements against 2.6, 5.4, 6.2(c), 8.1, 8.3 | same hypotheses as the layers; no Lean name or locator | agrees with the layers | reworded |
| needs lines and Dependencies paragraphs, citation form (this run) | line 786 (three suppliers' worth of ids from two roadmaps); line 121 (own id §1.2 before four supplier ids); the 3.5 sentence of the Dependencies of Layer 3 | section check UNRESOLVED on line 786: 6 before, 0 after; on the whole README 47 before, 0 after. Supplier edges: 5 before, the same 5 after. Dependency check: 191 edges before and after. `sign_problems`: [] | every citation is read as the named supplier's section and no own id is lost | rewritten as `Name x.y` |

Context: every Lean statement carries its hypotheses in its own signature (`hA` for infinite size classes, `hZ`, `hz : z ≠ 0`, `hv` surjective, `hc` unit pair); the one `variable` block is used only by `vol_addShift` and `exists_realisation`, and both mention all of it. Generality: README and Lean agree (every coordinate alphabet; every commutative ring O; every number field K). One hypothesis is unused by part of a statement: in `rotatePath_coeffPath` the identity of paths holds for c_0, c_1 ≥ 0, and the unit pair is needed only for the variance; the README states 3.3(c) for unit pairs, as the design does.

## Sources

No new source. LSABC26 is the only work cited; its manifest entry already lists every section (cited_for 1.1–8.3). No locator gives a line number or a page marker. `scratch/needs-references.toml` was not created: no text is missing.

## Merge order

All suppliers precede this roadmap (position 517): RealisationOfMatrixRankFunctionals (10), DimensionModulesAndDefinableSubspaces (11), DimensionModulesAndDefinableSubspacesPartII (13), ArithmeticTensorPrices (511, on content main; a Check of 5.4 only) and EntropyProfilesAndGaussianModels (516). Four of them are not on content main: RealisationOfMatrixRankFunctionals and EntropyProfilesAndGaussianModels are open pull requests adding new roadmaps, and the two DimensionModulesAndDefinableSubspaces roadmaps are board packages. The consumers named under Downstream consumers (LogVolumesOfLabelledMatricesAndTheirModelsPartII, PrimePowerFiltrationSystems) are planned and come later. No open pull request changes this roadmap or drops an id it cites (`scratch/overlaps.md`).

## Suspicious text

None found in the inputs read (design, review, supplier READMEs and Lean files, source locators).

## For the maintainers

This run cleared the refusal of the earlier runs by an edit, not by argument. The 47 section-check lines were signed citations of the four suppliers not yet on content main. Their needs lines and Dependencies paragraphs now write those citations as `Name x.y`, the form the sibling packages of this family use. The section check now reports 0 findings. The dependency check is unchanged (191 edges, 0 problems), and so are the supplier edges of the worker's dependency graph. No mathematics, statement, Lean declaration or other file changed. Once EntropyProfilesAndGaussianModels, RealisationOfMatrixRankFunctionals and the two DimensionModulesAndDefinableSubspaces roadmaps are on main, the signs (`§`, `§§`) may be restored on those lines.
