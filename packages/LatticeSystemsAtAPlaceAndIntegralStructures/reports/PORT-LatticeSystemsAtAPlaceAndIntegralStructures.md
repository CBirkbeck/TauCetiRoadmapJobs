# PORT-LatticeSystemsAtAPlaceAndIntegralStructures

- Branch: `roadmap/lattice-systems-at-a-place-and-integral-structures`
- Head commit: `5c0a1bb8e37efd586db8527198fa6db9e5a80f75`, "LatticeSystemsAtAPlaceAndIntegralStructures: roadmap (README, Suggested.lean, metadata)", on base `57ac747`
- Folder: `TauCetiRoadmap/LatticeSystemsAtAPlaceAndIntegralStructures/{README.md,Suggested.lean,metadata.toml}`; nothing outside it changed.

## Build

`lake build TauCetiRoadmap.LatticeSystemsAtAPlaceAndIntegralStructures.Suggested`:

    Build completed successfully (6418 jobs).

10 warnings, all `declaration uses 'sorry'` (one for each of the 10 headline theorems). No other warning.

## Gate

    gate LatticeSystemsAtAPlaceAndIntegralStructures: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at e84eda9); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)

The first gate run, before the commit, failed only on `dirty=1` (the folder was untracked).

Dependency check (`gate --depcheck … --movable`):

    depcheck: 60 roadmaps, 216 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at e84eda9); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)
    sections: 0 finding(s) against 57ac747d4222 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the ported README: no cross-roadmap citation and no Lean name found nowhere.

## Draft pull request body

This roadmap builds the local theory at one place of a dimension module, with lattices as the primitive objects and subspaces recovered from them. A lattice system at a place over a commutative ring R is a complete strict calculus whose subspaces are lattices with a log volume, together with a base lattice o and a ℤ-action π^s by exact maps, normalised so that π¹o ≤ o and val((π^s o)^ι) = −s·#ι. The model is the system of full O-lattices of the V^ι for any discrete valuation ring O, complete or not, and any nonzero finite-dimensional K-vector space V. Rays are sequences of lattices that are fixed by every depth shift (divide by a power of π, then reduce modulo a deeper ball). The roadmap proves three things. The rays of each arity form a dimension module, whose dimension is a growth rate of numbers of conditions. For an integral structure (a reduction of a dimension module over K to the module of rays along O → R), the truncated index is nonnegative and increasing, and it bounds how numbers of conditions change under images and kernels. Over a discrete valuation ring, the rays are exactly the subspaces over the completion, and the saturated lattices of K-subspaces form an integral structure in which every matrix has finite index, given by a length index. These are the local objects that the arithmetic Gaussian and adelic models need at each prime: LogVolumesOfLabelledMatricesAndTheirModelsPartII builds its lattice systems at a place on Layers 1–4 here. The roadmap rests on DimensionModulesAndDefinableSubspaces for calculi, dimension modules, reductions and exact maps, on ContinuousRankLatticesAndFiltrationsPartIII for monotone nets in metric lattices, and on Tau Ceti's length index of full lattices and their descent across the completion.

## Dependencies that are still pull requests

- DimensionModulesAndDefinableSubspaces (Layers 1–4, 6, 7; every layer of this roadmap needs it)
- ContinuousRankLatticesAndFiltrationsPartIII (§§1.2, 2.2 and 4.2; used in 3.2 and 4.1)
- LatticeSystemsWithRealScalingAndPlaces (§§3.1–3.3; only in the last Check of 1.1)
- ContinuousRankLatticesAndFiltrations (§1.1; only in the last Check of 1.1)

All four are earlier than this roadmap in the merge order. Citations of the first two were read at the heads the section check names. LatticeSystemsWithRealScalingAndPlaces and ContinuousRankLatticesAndFiltrations were read at their checked-out heads. No id cited here is dropped by an open pull request, and no id cited here is defined only by an open revision. The overlap report lists none, and I confirmed this against the heads.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the form: 10 headline theorems, the DimensionModulesAndDefinableSubspaces definitions they need, and the definitions of this roadmap that make them statable, all with real bodies. It has no padding, no sorry'd data and no `set_option`. Changes to the file:

- Layer order. The block for 1.2 (`fullLatticeCalculus`, `fullLatticeShift`, `fullLatticeBall`, `isLatticeSystemAtPlace_fullLatticeCalculus`) stood after Layer 5 under a second "Layer 1" heading. It now sits inside Layer 1, after `CalculusData.IsBallFamily`: `end CalculusData`, the block, then `namespace CalculusData` reopened for Layers 2–5. The section comments now follow README order. No fully qualified name changed. The bodies of `CalculusData.IsLatticeSystemAtPlace`, `IsBallFamily`, `window`, `shiftDepth`, `IsDepthRay` and `IsLimitRayOf` are untouched: LogVolumesOfLabelledMatricesAndTheirModelsPartII restates them with identical bodies.
- Docstrings. "(README 7.3 there)" became "(DimensionModulesAndDefinableSubspaces §7.3)", and "1.3 and 3.2(a)" became "§§1.3 and 3.2(a)". The docstring of `normalisedFieldCalculus` now says that the object is the normalised field calculus of the Conventions of DimensionModulesAndDefinableSubspaces, used in 6.5.
- Imports. `#min_imports` reported "Imports are minimal" for the six `public import` lines (four Mathlib modules and two Tau Ceti modules), so they are unchanged. All six exist at the pins: Mathlib `9a422c5`, Tau Ceti `f98bd9c`.
- Binder check. Once, I appended a `#check @name` line for all 36 declarations and elaborated it through the allowed build. For each theorem I compared the elaborated binders with its README statement. All were present:
  - every abstract theorem has its `IsLatticeSystemAtPlace`/`IsBallFamily` hypotheses, and those of Layer 5 also have `IsDimensionModule`, `IsIntegralStructure` and `IsLeastObject Z`;
  - 1.2 has `IsDiscreteValuationRing O`, `Nontrivial V`, the full lattice `o` and the uniformiser;
  - 6.4 has `IsDiscreteValuationRing 𝒪[K]`, `Nontrivial V`, `IsBaseChange` and the uniformiser;
  - 6.5 has the DVR `R` with fraction field `F`, both scalar towers, `NeZero d` and `o = R^d`.

  Nothing changed. The temporary lines were removed before the final build.
- The ten restated definitions (`matrixAct`, `CalculusData`, `IsSubmoduleCalculus`, `objDist`, `IsComplete`, `IsStrict`, `IsLeastObject`, `IsGreatestObject`, `IsDimensionModule`, `IsBox`) are token-identical, after stripping comments, to the Lean file of DimensionModulesAndDefinableSubspaces at its head. No declaration takes the fully qualified name of a declaration in another roadmap.

## Supplier replacements and duplication removals

- No restatement of a supplier result was found in the README, so nothing was deleted. The DimensionModulesAndDefinableSubspaces definitions in the Lean file are restatements that the form requires, since another roadmap's module cannot be imported. Every theorem of that roadmap is cited by section, not restated.
- Duplication sweep by object, across main and the open roadmap pull requests:
  - Terms searched: lattice system at a place, depth shift, limit ray, module of rays, truncated index, number of conditions, saturated lattice.
  - The only roadmap that shares these objects is LogVolumesOfLabelledMatricesAndTheirModelsPartII, a consumer that cites them here.
  - The "truncated index" of EulerSystemsAndKolyvaginSystems and HeegnerPointEulerSystems is a divisibility index of classes, another object.
  - The "saturated lattices" elsewhere are unrelated, including the adelic saturated lattice of ShortGRH/RemainingAndMainTermsOfSecondMoments.
  - In Tau Ceti: `Submodule.saturation` is a general closure operator, not the saturated integral structure of 6.5. Nothing proves the ray–subspace correspondence or any statement of Layers 1–6.
  - The scope section already records the nearby owners: LatticeSystemsWithRealScalingAndPlaces, HermitianFormsAndLattices §4.0b, ReductiveGroupsPartII RG2.2.4, ArithmeticGaussianGeometriesPartII Layer 3 and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3. I checked each of them at main or at its head.
  - No duplication found, so no removal.
- Ownership against open work: checked against the 60 open roadmap pull requests listed in the brief. This roadmap owns lattice systems at a place, rays and integral structures because no other roadmap defines them. No construction here belongs to a later roadmap, so nothing moved down.

## Fixes made in the upstream reading

1. **Section signs (review note N01).** Every *Needs:* line and Dependencies paragraph now cites other roadmaps with signs, grouped per roadmap: `DimensionModulesAndDefinableSubspaces §§1.2, 1.3, 2.1, 3.2, 7.1 and 7.3` in place of six bare `DimensionModulesAndDefinableSubspaces 1.2; …` items. The same holds for ContinuousRankLatticesAndFiltrationsPartIII, LatticeSystemsWithRealScalingAndPlaces and ContinuousRankLatticesAndFiltrations. The Dependencies sentences were smoothed so that each reads as one list.
2. **6.3, an unsourced step.** The route said "Ô is flat … over O" and cited only the class `Module.Flat`. It now derives flatness from Mathlib `IsDedekindDomain.flat_iff_torsion_eq_bot`: Ô is a domain into which O injects, so it is torsion-free over the Dedekind domain O. It also says why the residue length is 1 (𝔪_O·Ô = 𝔪_Ô) and names the identifications Ô ⊗_O V^ι = V̂^ι and Ô ⊗_O X = Ô·X. The *Needs:* line and the Mathlib contracts list the new declaration, at `Mathlib/RingTheory/Flat/TorsionFree.lean:141`.
3. **6.1, a Check that was false as stated.** The Check "Rays from no subspace" ended "So Ψ is not onto when O is not complete". This fails for d = 1 in arity one: the only rays there are the ray of balls and the constant ray, which are Ψ(0) and Ψ(K). The Check now says that Ψ is not onto in arity two in that example. In general, by 6.4, Ψ is onto in arity ι exactly when every K̂-subspace of V̂^ι is defined over K, which fails for O not complete once d·#ι ≥ 2.
4. **Summary, missing hypotheses.** The third headline spoke of "every matrix t" with no ring of coefficients. It now states the hypotheses of 6.5: R a DVR with fraction field F, K → F a field map, O a ring with maps to K and R that agree in F, and matrices over O. The first two headlines were already stated with their hypotheses.
5. **Timeless scope.** "A second part of this roadmap is planned for them" became "They are the subject of a Part II of this roadmap". The adelic-model clause "a later roadmap is planned for it" was deleted. Nothing else carried process wording.

The README was already in the target shape: Summary, How to read the build, Conventions, Layers 1–6 each ending with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No reordering was needed. `metadata.toml` is `topic = "math.NT"` and `core = true`, which is right for a number-theory and algebra roadmap.

## Supplier citations checked

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DimensionModulesAndDefinableSubspaces §§1.2, 1.3, 2.1, 3.2, 7.1, 7.3 | yes (#7645 head) | yes | completeness §1.2; products §1.3; strictness §2.1; boxes and powers, monotone, every matrix in hom(U^ι, U^κ) §3.2(d); lax maps commute with products §7.1(b); exact maps injective isometries, lax §7.3(a),(b) |
| 1.1 Checks | DimensionModulesAndDefinableSubspaces §§2.4, 4.1; LatticeSystemsWithRealScalingAndPlaces §§3.1–3.3; ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | zero-ring Check of §2.4; §4.1(e) real-valued lattice ⇔ complete; (L5)–(L7), §3.2(a),(b), §3.3(c); §1.1 (i)–(iv) |
| 1.2 | DimensionModulesAndDefinableSubspaces §§2.1, 4.1 | yes | yes | lattice calculus of its Conventions = P(K, O); §4.1(c) d a metric |
| 1.3 | DimensionModulesAndDefinableSubspaces §§1.1, 2.4, 3.2, 4.1 | yes | yes | §1.1(c), points, §3.2(d), §4.1(a) modular |
| 1.4 | DimensionModulesAndDefinableSubspaces §§7.1, 7.3 | yes | yes | §7.3(c) monoid of exact maps |
| 2.1 | DimensionModulesAndDefinableSubspaces §§1.2, 3.1, 7.1, 7.3 | yes | yes | §7.1(c) criterion for laxness, §3.1(a) modular |
| 2.2 | DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 2.4, 3.2, 4.1 | yes | yes | §1.1(b),(d), §4.1(b) rel |
| 3.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | d a metric |
| 3.2 | DimensionModulesAndDefinableSubspaces §4.1; ContinuousRankLatticesAndFiltrationsPartIII §4.2 | yes (#7443 head) | yes | §4.2(a): increasing nets with val bounded above converge to the least upper bound, and dually |
| 3.3 | DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1, 4.1 | yes | yes | §1.1(c), §1.2(c) continuity |
| 3.4 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | val continuous |
| 4.1 | DimensionModulesAndDefinableSubspaces §§1.1, 1.2, 2.1, 3.4, 4.1, 6.1, 7.1; ContinuousRankLatticesAndFiltrationsPartIII §§1.2, 2.2 | yes | yes | (R1)–(R4) in §6.1; §1.2 completeness from monotone Cauchy sequences; §2.2(a),(e),(g) |
| 4.3 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | |
| 5.1 | DimensionModulesAndDefinableSubspaces §§3.4, 6.1, 7.1, 7.2, 7.3, 7.4 | yes | yes | §7.2 reduction along σ, §7.2(a) 1-Lipschitz, §7.4(a) equal masses give r⊥ = ⊥ and r⊤ = ⊤ |
| 5.2 | DimensionModulesAndDefinableSubspaces §§3.4, 6.1 | yes | yes | §3.4(c) 1A = A, 0A = ⊥; §6.1(b) rank–nullity |
| 5.3 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | box over κ ⊔ ρ is a direct sum |
| 5.4 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | s(tA) = (st)A; A ∩ ker [k; p] = (A ∩ ker k) ∩ ker p |
| 6.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | |
| 6.2 | DimensionModulesAndDefinableSubspaces §§1.1, 2.1 | yes | yes | §1.1(d) with strictness |
| 6.3 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | |
| 6.4 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | |
| 6.5 | DimensionModulesAndDefinableSubspaces §§6.1, 7.3 | yes | yes | §6.1 Checks: normalised field calculi are dimension modules |

All Tau Ceti names in the README are at Tau Ceti `f98bd9c`. I grepped each one with its namespace. Files: `TauCeti/Algebra/Module/Lattice/LengthIndex.lean`, `Lattice.lean`, `Lattice/Completion.lean`, `Lattice/BaseChange.lean`, `Lattice/IndexBaseChange.lean` and `TauCeti/Topology/Algebra/ValuativeRel/Completion.lean`. The hypotheses: `lengthIndex_*` assume a Noetherian ring of Krull dimension at most 1, and the completion lemmas assume a valuative field whose valuation ring is a DVR. Both match the Conventions. All Mathlib names in the README are at Mathlib `9a422c5`, including `Submodule.IsFullLattice.of_le_of_fg` (Full.lean:133), `IsBaseChange.finitePow` (IsBaseChangePi.lean:61), `Ring.ordFrac_irreducible` (OrderOfVanishing/Noetherian.lean:189) and `Real.iSup_of_not_bddAbove` (Archimedean/Real/Basic.lean:183).

## Adversarial pass (computed)

B_a = ϖ^a·O in arity one, val B_a = −a; P(K, O) is the system of 1.2 with d = 1.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (A4), direction of π | π^s = ϖ^s versus ϖ^(−s) | ϖO ⊆ O, val −1; ϖ⁻¹O ⊄ O | the inverse convention breaks (A4) | none |
| 1.1 (A5), unit and arity | val ↦ 2·val; val + c_ι with c = 1 for #ι ≥ 2; empty arity | val(ϖO) = −2 ≠ −1; val(o²) = 1 ≠ 0 at s = 0; −s·0 = 0 | (A5) pins the unit and is needed in every arity | none |
| 1.1 zero ring | strict calculus over 0 | one object per arity, so π¹o = o, but −1 ≠ 0 | no lattice system at a place exists | none |
| 1.2 values | X = O(ϖ,ϖ) + ϖ³O²; O ⊕ ϖO with d = 2 | basis (1,1), (0,1): ϖO ⊕ ϖ³O, index 4, val −4; idx 1 divided by 2 gives −1/2 | agree | none |
| 1.2 counts | ℤ₂, lattices between B_4 (resp. B_3) and B_0 | Σ_(i=0..n) (2n−2i+1)2^i: n = 4 gives 9+14+20+24+16 = 83; n = 3 gives 7+10+12+8 = 37; arity one: 5 | agree | none |
| 1.2 infinite residue field | k[[x]], between B_1 and B_0 in arity two | B_1, one lattice per line of k², B_0; vals −2, −1, 0 | length works where cardinality fails | none |
| 1.2 V = 0 | d = 0 | val = idx/0 = 0 (junk), so (A5) fails at s = 1 | `Nontrivial V` is needed and present | none |
| 1.3(e) | X = B_2, s = 1, 3 | O ∩ ϖO = ϖO, val −1 = −2 − (−1); O, val 0 = −2 − (−2) | agree | none |
| 1.3(c) hypothesis | S = B_2, φ = 0, T = B_1, g = 1 | O against ϖO | needed | none |
| 1.4 g(o) = o | h = diag(ϖ, 1) on K² | h(O²) = ϖO ⊕ O, val −1/2 ≠ 0 | needed | none |
| 2.1(b) | s = 2, n = 3, φ = 4, 1, 9 | B_min(max(0,φ−2),3) = B_2, B_0, B_3 | agree | none |
| 2.1(f) | balls in general; k = 0, m = 1, s = n = 1, X = B_2 | cases φ−k ≥ m, 0 ≤ φ−k < m and φ < k all agree when s+n ≤ m; counterexample gives B_0 against B_1 | hypothesis needed | none |
| 2.1 saturation | X = O(ϖ,ϖ) + ϖ³O², win_(1,2) | O(1,1) + ϖ²O², val −2 = −4 − (−2) | agree with (d) | none |
| 2.1(e) bounds | X = ϖ⁻¹O, n = 1 | win = O, val 0 against val X = 1 | bounds needed | none |
| 2.2 congruence | cond(O; (a), B_e) | e − min(v(a), e); a = 0 gives 0; solutions B_max(e−v(a),0) | both forms agree | none |
| 2.2(c) chain rule | X = O², p = (1 0), E = B_1, u = (0 1), D = B_2 | 3 = 1 + 2 | agree | none |
| 3.1 rays of lines | v = (1,1) versus (ϖ,ϖ) | the first is a ray of val −n; D_(1,0) of the second gives O(1,1) + ϖO² ≠ ϖO² at depth 1 | primitive v needed | none |
| 3.1 images and solutions of ϖ^a | D_(k,l) of B_min(a,n) and of B_max(n−a,0) | B_0 for k ≥ a; B_n for l ≥ a | constant ray and ray of balls | none |
| 3.2 lower bound | (B_j)_n constant, j → ∞ | val −j unbounded, no limit | needed | none |
| 3.4(a) hypothesis | X_n = B_2n | lim X = balls: rate −#ι against −2#ι; increments −#ι ≠ −2#ι | needed | none |
| 3.4(c) for P | r = 2k+1 | val(P_r ⊔ B_(k+1)) − val(P_r ⊔ B_k) = val P_(k+1) − val P_k | agree | none |
| 4.1 joins, meets | K(1,0) with K(1,ϖ); K(1,0) with K(1,ϖ⁵) | A_1 + A′_1 has val −1, the join's depth-1 member is O²; meet at depth 7 is ϖ²O ⊕ ϖ⁷O, val −9, the meet ray has val −14 there | not depth by depth | none |
| 4.1 (P6) | divide (P6) at depth m by m | rank(tA + A′) + rank(A ∩ t⁻¹A′) = rank A + rank A′ after adding #ι + #κ | agree | none |
| 4.2 | A of K(1,1), t = (1 −1), (1 0) | cond = 0 and m; dim tA = 0 and 1 | agree | none |
| 4.3 | π¹ on a ray of a nonempty arity | (π¹A)_0 = B_1 ≠ B_0 | π¹ does not act | none |
| 5.1 tautological | O = K = R, t = (ϖ^a) on ⊤ | t⊤ = ⊤; t·B_0 + B_n = B_min(a,n); i_n = min(a, n) | agree | none |
| 5.2(a) | t = 1, t = 0 | i_n = 0 − 0; val B_n − val B_n = 0 | agree | none |
| 5.2(b),(c) | rank–nullity | cond = n·dim tS − i_n; i_n = val(lat ∩ t⁻¹B_n) − n(dim(S ∩ ker t) − #ι) | agree | none |
| 5.2 diagonal, triangular | diag(ϖ, ϖ²); rows (ϖ,ϖ), (0,ϖ) | 0, 2, 3, 3 with index 3; 2·min(1, n) with index 2 = v(det) | agree | none |
| 5.2 junk value | unbounded family | the real iSup is 0 and the [0, ∞] sup is ∞ | the index lives in [0, ∞] | none |
| 5.3(a) bound | t = (ϖ²), u = 1, n = 1, D = B_3 | 3 − 1 = 2 > i_1 = 1 | B_n ≤ D needed | none |
| 5.3(b) | t = (c), v(c) = m, u = 1, D = B_n | (n+k) + 0 − max(n+k−m, n) = min(m, k) = i_k ≤ min(m, n+k) | lower bound attained | none |
| 5.4(a) | t = (ϖ^a), u = (ϖ^b) | a = b = n = 1: 1 ≤ 1 ≤ 2; n ≥ a+b: b ≤ a+b = a+b | agree | none |
| 6.1(a) rank | W of dim w in V^ι | o^ι/Ψ(W)_1 ≅ C/ϖC with C free of rank d#ι − w; rank = w/d | agree | none |
| 6.1 surjectivity | d = 1, arity one; ℤ_(p) in arity two | only Ψ(0) and Ψ(K); the ray of ℚ_p(1, α) is not Ψ of a rational line | the Check was false in arity one | Check restricted (fix 3) |
| 6.2 | (ϖ⁻¹) on Ψ(K) | O ↦ ϖ⁻¹O ⊄ O | only matrices over O act | none |
| 6.3 | 83 lattices for ℤ_(2) and ℤ₂ | X/B_4 is a module over O/ϖ⁴ = Ô/ϖ⁴ | agree | none |
| 6.3 flatness | Ô over O | torsion-free over a Dedekind domain gives flat; the residue length of Ô/𝔪_O Ô is 1 | the route was missing a citation | citation added (fix 2) |
| 6.4 ranks | d = 2, K̂(1,0) in arity one | rank 1/2; ranks in arity ι are the multiples of 1/2 in [0, #ι] | agree | none |
| 6.5(b) | modular law and saturation | Λ(tS) ∩ (tΛ(S) + ϖ^n R) = tΛ(S) + ϖ^n Λ(tS); for n large, length(Λ(tS)/tΛ(S))/d | agree | none |
| 6.5(c) | square t, S = ⊤ | t acts on F^(dι) with determinant (det t)^d; d·v(det t)/d = v(det t) | agree | none |
| 6.5 hypothesis in K | O = ℤ[x], x ↦ 0 | tS = 0 and i_n = 0, not min(v(0), n) = n | read in K | none |
| 6.5 ℚ → ℤ₂ | diag(2, 4); rows (2,2), (0,2) | min(1,n) + min(2,n) with index 3; 2·min(1,n) with index 2 | agree | none |

## Unresolved

Nothing. Points the worker or reviewers should know:

- Main moved to `ef656da` while I worked (the `roadmaps resolve` index reads it). The gate ran against `origin/main` at `57ac747`, and the branch touches only the new folder.
- The four supplier roadmaps are open pull requests. The two whose sections are read at named heads (#7645 at `e84eda9`, #7443 at `941929c`) match what is cited.
- No passage in the package, the reports or the sibling roadmaps asked for anything outside this job.


Pull request: #7650 (roadmap/lattice-systems-at-a-place-and-integral-structures at 5c0a1bb)
