# PORT-LogVolumesOfLabelledMatricesAndTheirModelsPartII: port report

**Branch:** `roadmap/log-volumes-of-labelled-matrices-and-their-models-part-ii`, from main `a47988c`.
**Head commit:** `b59f7bc5` ("LogVolumesOfLabelledMatricesAndTheirModelsPartII: roadmap (README, Suggested.lean, metadata)").
**Files:** `TauCetiRoadmap/LogVolumesOfLabelledMatricesAndTheirModelsPartII/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed, and the top-level README list was not touched.

## Build

`lake build TauCetiRoadmap.LogVolumesOfLabelledMatricesAndTheirModelsPartII.Suggested`, run on the committed file:

    Build completed successfully (3428 jobs).

There are **13 warnings**, all `declaration uses 'sorry'`, at lines 414, 425, 497, 549, 559, 575, 595, 611, 622, 634, 644, 660 and 684 (the 13 theorems). There is no other warning and no error.

## Gate

    gate LogVolumesOfLabelledMatricesAndTheirModelsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); DimensionModulesAndDefinableSubspaces (#7645 at e84eda9); DimensionModulesAndDefinableSubspacesPartII (#7646 at 754ae5c)

**Dependency check** (`gate --depcheck … --movable`), full output:

    depcheck: 58 roadmaps, 205 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

**Section check** (`gate --sections … --base origin/main`), full output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); DimensionModulesAndDefinableSubspaces (#7645 at e84eda9); DimensionModulesAndDefinableSubspacesPartII (#7646 at 754ae5c)
    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

This roadmap is the second part of LogVolumesOfLabelledMatricesAndTheirModels. It starts where the base stops, at the realisation of a convex log volume f over a commutative ring O by lattices U(p) of labels, in a strict, complete calculus with an action of shifts and symmetries by exact maps. It proves what every such realisation satisfies:
- In a lattice with a positive valuation, convexity of the values of joins and meets of four forces inclusions along segments. Applied in one frame, this gives inclusions between the lattices of labels.
- Every realisation is a lattice system at a place, with o = U(zero, 0) and π^s = Φ(−s, 1).
- Numbers of conditions on products of lattices of labels are differences of values of f.
- Orders of scalars are inclusions o → π^e·o, and the elements of order at least e form ideals I_e with I_e·I_(e′) ⊆ I_(e+e′).
- The windows of the dilated labels t·p converge to step lattices. These lie between meet and join on cones in one frame and form a ray, the step of p. The dimension of a step is 1 + lim (pair_f(t·p, −1) − pair_f(t·p, 0)).
- Counts of congruence conditions on products of steps are limits of values of f. For a homogeneous f they equal exactly n·dim(v·A).

These are the step and congruence-count interfaces on which the Gaussian and adelic models of LSABC26 are built. Here they are stated for an arbitrary commutative ring, every realisation, every arity and real thresholds.

## Roadmaps this one depends on that are not on main

- **Open pull requests:**
  - ContinuousRankLatticesAndFiltrationsPartIII: Layer 9, closed order, subadditivity.
  - DimensionModulesAndDefinableSubspaces: the calculus of subspaces and exact maps.
  - DimensionModulesAndDefinableSubspacesPartII: log-volume functions and (V1).
- **Named only as the origin of restated Lean definitions**, through the base, in the Conventions and contracts (no needs-line citation):
  - EntropyProfilesAndGaussianModels;
  - RealisationOfMatrixRankFunctionals.
- **Board packages, neither on main nor in an open pull request:**
  - LogVolumesOfLabelledMatricesAndTheirModels, the base, line 517 of `ORDER.txt`;
  - LatticeSystemsAtAPlaceAndIntegralStructures, line 12.

  Both are earlier in the merge order than this roadmap (line 518) and must reach main first. `roadmaps resolve` lists exactly these two as "found nowhere": `LogVolumesOfLabelledMatricesAndTheirModels §6.1` and `LatticeSystemsAtAPlaceAndIntegralStructures §2.2`. It lists no unresolved Lean name.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already meets the acceptance-test form:
- 13 headline theorems: 9.2(a), 9.2(b), 10.2, 10.4(a), 10.4(b), 11.1, 12.1(a), 12.2, 12.3, 13.2(a), 13.2(b), 13.3(c) and 13.4(b);
- the supplier definitions restated with identical bodies, plus the eleven simple definitions with real bodies that the headlines need: `zeroLabel`, `pairVol`, `HasOrderAtLeast`, `IsHomogeneous`, `Realisation`, `depthBall`, `windowOf`, `IsRayOf`, `IsLimitRayOf`, `labelWindow` and `IsWindowLimit`;
- no sorry'd data, no `set_option`, no `example`, no padding;
- seven Mathlib imports and no `TauCeti.*` import.

It is ported byte for byte. Every headline of the Summary that is statable at the pins is stated. The one item not formalised, 13.1(d) with the meet and join of the module of rays, is named in the module docstring. That module has no carrier at the pins, and 13.1(d) follows from 12.2, which is stated.

**`#check @` pass.** I appended `#check @name` for all 53 declarations to the file and built it once with the brief's build command, then restored the file. The build exited 0 with 53 infos and no error. After whitespace normalisation, each elaborated type is identical to the job's `signatures.md`, with 0 mismatches. I compared each headline's elaborated binders with its README statement:
- `join_inclusion_of_convexOn`: positive valuation, `∃ h : E →ᵃ[ℝ] ℝ`, convexity on `Fin 4 → E`, `segment`;
- `cone_inclusions`: `0 ≤ s`, `0 ≤ s'`, `0 < s + s'`;
- `cond_eq_mul_dim_of_isHomogeneous`: `f.IsHomogeneous`, the boxes `X n`, `B n` and the limit ray `Y`;
- `hasOrderAtLeast_iff_mem_homSet`, `exists_ideal_hasOrderAtLeast` and `isLatticeSystemAtPlace`: likewise.

No section binder is lost and nothing changed.

## Supplier replacements and duplication removals

None.
- **Duplication sweep, by object.** `roadmaps grep` over main and the 421 open heads found no match outside this family for: "convex log volume", "lattice system at a place", "step lattices of", "module of rays", "join/meet of four", "windows of labels", "order at least e", "realisation of a convex". "Positive valuation" occurs on main only for valuations on fields. The pinned Tau Ceti `f98bd9c` has no lattice valuation, calculus, lattice system or log volume; its `IntegralLattice` files are quadratic lattices. Pinned Mathlib `9a422c5` has no join-of-four convexity lemma. The library-matches leads are all generic (`Set.univ`), apart from the same-name hit `IsComplete`, which is Mathlib's uniform-space predicate, not completeness of a calculus.
- **Restated definitions.** These are the restatements a Lean file needs, because it cannot import another roadmap. This is the practice on main (for example ArithmeticTensorPrices). They are not owned targets. I compared them mechanically, block by block with docstrings removed, against the suppliers' `Suggested.lean` at the open heads: all 16 that are readable there are identical.
  - EntropyProfilesAndGaussianModels: `Alphabet`, `Space`, `IsRenamingOn`, `zeroPath`, `pathDilation`, `pathSum`.
  - DimensionModulesAndDefinableSubspaces: `CalculusData`, `IsSubmoduleCalculus`, `objDist`, `IsComplete`, `IsStrict`, `IsBox`.
  - DimensionModulesAndDefinableSubspacesPartII: `LogVolumeFunction`, `IsExactMap`, `IsLabelIncreasing` (also identical to RealisationOfMatrixRankFunctionals').
  - ContinuousRankLatticesAndFiltrationsPartIII: `IsPositiveValuation`.

  The base's and LatticeSystemsAtAPlaceAndIntegralStructures' companion files are on board branches not readable from this checkout. The red-team rounds compared those blocks with them and found them identical (RT~2a, "Restated definitions").
- **Ownership against open work.** I checked through `roadmaps grep` (main and all open heads) and the 60 listed checkouts. This roadmap owns:
  - Layer 9 (inclusions from convex values in a lattice with a positive valuation): no roadmap states it;
  - realisations and their consequences;
  - windows of labels, step lattices and steps.

  The neighbours named in the Words and Scope own other objects, each checked at its source: GaussianModelsFromPlanarPricesPartII §§1.1–1.3, EntropyProfilesAndGaussianModelsPartII (Conventions), ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.19 on main, and ReductiveGroupsPartII on main. `overlaps.md`: no other pull request changes this roadmap, no cited id is dropped, there is no second copy, and no roadmap on main is close.

## Review remarks and port edits

The review was accepted with no blocking finding. Every red-team item had already been settled in the package (FIX-RT~1, FIX-RT~2). This port made the following changes:

1. **REV-PKG N01 (section signs on needs lines): applied where the checks allow.**
   - On the 15 needs lines and in the 5 Dependencies paragraphs, the 78 citations of the three suppliers that are open pull requests now carry `§`: DimensionModulesAndDefinableSubspaces, DimensionModulesAndDefinableSubspacesPartII and ContinuousRankLatticesAndFiltrationsPartIII. The section check now reads them against those heads and resolves all of them, with 0 findings.
   - The 101 citations of LogVolumesOfLabelledMatricesAndTheirModels and LatticeSystemsAtAPlaceAndIntegralStructures stay in the bare form `Name 4.2`. With the sign, the section check gives 48 `UNRESOLVED … no roadmap has that name` lines, because neither roadmap is on main or in an open pull request. Measured on a scratch copy: 48 findings with signs on all five suppliers, 0 with the mixed form.
   - None of those bare ids coincides with an own section id (own ids are 9.1–13.4). The one that did, `DimensionModulesAndDefinableSubspacesPartII 13.1`, is now signed. So no supplier edge can be read as an own edge.
   - **To do when those two suppliers are opened as pull requests:** add `§` before the remaining bare ids.
2. **REV-PKG C01 ("identical bodies" claims): kept, with the evidence above.** The reviewer could not see the supplier companion files. The red team then compared every block with the files at their board heads, and I compared the 16 readable here: all identical. The existence claim already cites base §§8.1 and 8.3.
3. **Opening overview, rewritten from what the package states, adding no theorem.**
   - It says where the base stops ("ends by realising …; this part starts there").
   - It defines pair_f, which the Steps headline used undefined.
   - It says that dimensions are taken in the module of rays.
   - It tightens the neighbours sentence.
   - The Gaussian heuristic is kept, worded as what the step stands for in the Gaussian models built from steps.
   - Length is about 430 prose words.
   - The order of the README (overview, How to read the build, Conventions, Layers 9–13, Downstream consumers, Scope and ownership, Exact supplier contracts, References) was already the house order.
4. **Downstream consumers and Scope.** "is outside this roadmap and planned" / "would use" became "lies outside this roadmap" / "its construction uses", three places. "Planned" is future-tense scope.
5. **13.2, Checks (J₀).** "with equality for β ≤ −n" became "with equality for β ≥ 0 and for β ≤ −n". At β ≥ 0 both sides are 0, so the old sentence was true but incomplete.

`metadata.toml` is unchanged: `topic = "math.NT"`, `core = true`. The roadmap builds algebra and lattice theory over commutative rings for arithmetic models, so it is core, as for the base and as the review confirmed.

## Adversarial pass (on the ported text; recomputed here)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.1 | L = ℝ², val = sum, u(a) = (a, −a), p = −1, q = 1, r = 0; L = ℝ, u = abs | (0, 1) ⊓ (1, 0) = (0, 0) = u(0); abs: 1 ⊓ 1 = 1 ≠ u(0) = 0 | true; concavity needed | none |
| 9.2(a), (b) | same model with b = 2; u = abs with b = 0 | (2, 1) ⊓ (2, −1) = (2, −1) < (2, 0); dual (0, −2) < (1, −2); abs: left 1, right 0 | true, strict; affinity needed | none |
| 9.2(a) route | §6.2(b) of the base at (b − r, 0, b − r, 0) along (a, a, a, a) | F(t·(a, a, a, a)) = t·h(a) for all real t, so val w(a) = val w(0) + h(a) | hypothesis of base §6.2(b) holds with equality | none |
| 10.1(b) | (x, β), (x, γ) | 2·max(β, γ) − β − γ = abs(β − γ) | true | none |
| 10.1, clause on Φ | Φ(1, 1)o; sign variant | val U(zero, 1) = 1 = 0 + 1; variant −1 | sign pinned | none |
| 10.3(b) | module model: (x + e, vx + d) projected to the first coordinate | val = val(X + E) + val(v(X ∩ E) + D) | chain rule true | none |
| 10.3, J₀ | rank of v | −n·(#ρ − rank v) + n·#ρ = n·rank v | true | none |
| 10.4(a), (b) | Δ_2: a = 12, e = 2, 3, 3/2, 1/2; unit a = 1, e ≤ 0; a = 0 | max(−2, −2) = −2 so 12 ∈ I_2; max(−2, −3) = −2 ≠ −3 so 12 ∉ I_3; I_(3/2) = 4ℤ = I_2; I_(1/2)² = 4ℤ ⊊ 2ℤ = I_1; unit: max(0, −e) = −e for e ≤ 0 | true both ways; inclusion can be strict | none |
| 10.4(b), e < 0 | I_e = O | I_e·I_(e′) = I_(e′) ⊆ I_(e+e′) as e + e′ < e′ | true for all real e | none |
| 11.2(a) | J₀, β ≥ 0, −n ≤ β < 0, β < −n | max(min(β, 0), −n) against max(β, −n) − max(β, 0): 0 = 0, β = β, −n = −n; general: (β − pair(p, 0)) + (−n) − (β − n − pair(p, −n)) = pair(p, −n) − pair(p, 0) | true | none |
| 12.1(d), J₀ | β = −1/4, n = 1, t = 2, 4, 8 | max(−t/4, −1) − 0 = −1/2, −1, −1 | limit −1 = val B_1 | none |
| 12.2 | a = (0, 1), b = (0, −1), J₀; s = s′ = 0 | s ≥ s′: o; s < s′: balls; c = 0 gives o, not below B_1 | true; s + s′ > 0 needed | none |
| 12.3 | win(zero, −1/2) | value −1/2 at depths 1 and 2; a ray needs −1/2, −1 | windows are not rays | none |
| 13.1 Check (DVR) | lines F(1, 0), F(1, ϖ) in F², depth 1 | both members 𝒪(1, 0) + ϖ𝒪², value −1; ray join F², member 𝒪², value 0 | (d) strictly weaker than 12.2 | none |
| 13.2(b) | J₀, β = 0, 1, −1 | [β ≥ 0] + [−β ≥ 0] = 2, 1, 1 ≥ 1 | true | none |
| 13.2(c) | J₀, c = 1, β ≥ 0, −n ≤ β < 0, β ≤ −n | 0 ≤ 0; −β ≤ n; n ≤ n | true; equality at β ≥ 0 too | Check completed |
| 13.2(d) | J₀, β = 0; β = −1/2 | 1 ≤ max(1, 0) = 1; 0 ≤ 1/2 | true; shift needed (pair((x, 0), 0) = 0 < 1) | none |
| 13.3(b) | J₀, v = (1), p = (zero, −1), n = 1, D = B_2; t = 0, 1, 2, 3 | counts 2, 1, 0, 0; cond(B_1; (1), B_2) = 1 | B_n(ρ) ≤ D needed | none |
| 13.4(a), (b) | Δ_ℓ, v = (ℓ), p = (zero, 0), n = 0, 1, 2, 5; c = 2, q = (zero, −1) | N(n) = max(−1, −n) + n = 0, 0, 1, 4 (n − 1 for n ≥ 1, not n); v·A = ⊤ as (o ⊓ π^(−k)B_1) ⊔ B_n = o for k ≥ 1; (a): 1 against 2·0 | (H) needed; N(n)/n → 1 | none |
| 13.4(b) | J₀, v = (1 1), both shifts ≥ 0 | N(n) = val o − val B_n = n; Y constant o, val Y_1 + 1 = 1 | true, 1 not 2 | none |
| zeroLabel | coeffPath 0 at t ≤ 0 and t > 0 | ker of all coordinates = ⊥, ker of none = ⊤; comap by the identity keeps both | the path zero, so frame_1(0, β) = (zero, β) | none |

Context: every headline carries its hypotheses in its own signature (the `#check @` pass above). There is no `variable` block with hypotheses: the `variable` lines bind only `O`, `[CommRing O]`, `A`, `τ` and `f`, which every type mentions.

## Supplier citations

The section check resolved every signed citation of the three open-pull-request suppliers against their heads. I read the cited ContinuousRankLatticesAndFiltrationsPartIII items at 941929c, and they state what is used:
- §1.1(b), (c): continuity of ⊔ and ⊓, and the closed order for a metric;
- §2.2(e): the sorting inequality of exponent 1 for the rank distance;
- §2.3(b): subadditivity for an isotone valuation vanishing at ⊥;
- §3.1(a): comparable elements of equal value are equal;
- §3.1(c): k − val on the order dual, used at k = 0 in 9.2(b).

DimensionModulesAndDefinableSubspaces at e84eda9 has every cited heading: §§1.1, 1.2, 2.1, 2.4, 3.1–3.4, 4.1, 4.4, 7.1 and 7.3. DimensionModulesAndDefinableSubspacesPartII at 754ae5c has §13.1.

The base's cited sections exist in its design README with the same numbers and the statements used:
- §6.2(b): additivity of a convex F along w when F(t·w) ≤ t·γ for all real t;
- §6.3(a), (b): pair values and orders;
- Layer 8 is its last layer, "Realisation by lattices".

The citation table of the red-team rounds (RT~2a; FIX-RT~2 for the changed sections) covers the rest. No citation changed in this port except for the added signs.

## Unresolved

- The bare form of the 101 citations of LogVolumesOfLabelledMatricesAndTheirModels and LatticeSystemsAtAPlaceAndIntegralStructures on needs lines and in Dependencies paragraphs, explained above. Once both are open pull requests, `§` should be added before those ids. The section check will then read them against those heads.
- The base's and LatticeSystemsAtAPlaceAndIntegralStructures' companion Lean files could not be read from this checkout. The identity of the restated blocks taken from them rests on the red-team comparison at their board heads.
- No suspicious text was found in the inputs.


Pull request: #7647 (roadmap/log-volumes-of-labelled-matrices-and-their-models-part-ii at b59f7bc)
