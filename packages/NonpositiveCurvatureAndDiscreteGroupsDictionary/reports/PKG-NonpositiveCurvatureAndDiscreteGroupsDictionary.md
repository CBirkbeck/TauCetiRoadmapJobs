# PKG-NonpositiveCurvatureAndDiscreteGroupsDictionary

The accepted design (review REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary~3, accepted,
0 findings, one small correction C01) is written out as a package:

- `packages/NonpositiveCurvatureAndDiscreteGroupsDictionary/README.md` (1795 lines): the design's
  README with every layer, section, Check and worked example kept, the review's C01 applied, the
  planned supplier sections cited by their ids, the Lean names of `Suggested.lean` placed in the
  sections they state, two Checks and two Scope entries added (below);
- `Suggested.lean` (122 lines): two headline theorems of the Summary, stated in three theorems, with
  the three definitions they need;
- `metadata.toml`: `topic = "math.GR"`, `core = true` (geometric group theory, buildings, discrete
  groups: a core area; the sibling CoarseGeometryOfGroupsDictionary on main has the same);
- `additions.json` and `additions/jordan-projection.md`, `additions/jordan-projection-limit.md`: the
  two planned sections of RealSemisimpleLieGroups, as §2.6 (end of Layer 2) and §5.8 (end of Layer 5);
- `sources.toml`: `cited_for` of KL97 and Qui02 updated, "census paper" reworded; no source added.

`design/plan.json` is unchanged: both `gaps` entries are realised as additions, none was found stated
elsewhere, so no entry left the plan.

## Headline theorems

The Summary names four headlines. Listed against the pins:

| Headline (README) | Status | Lean |
|---|---|---|
| Busemann cocycles (1.1): in a CAT(0) space two asymptotic rays have Busemann functions differing by a constant, so `β_ξ` does not depend on the ray | stated | `exists_forall_busemann_eq_add` |
| Busemann cocycles (1.1), second half: in the max-norm plane two asymptotic rays give different cocycles | not stated in Lean: it is a negative control and stays the last Check of 1.1 (the brief excludes controls and declarations mirroring Checks); named in the docstring of `exists_forall_busemann_eq_add` | — |
| Conformal measures (2.6): the geodesic flow multiplies `m_{μ,ν}` by `e^((s′ − s)t)`; flow invariance of the Bowen–Margulis–Sullivan measure | not statable at the pins: no visual boundary of a CAT(0) space with its cone topology (CATZeroSpacesPartII §12.2), hence no finite Borel measures on it, and no Hopf parametrization of the space of geodesic lines | — |
| Confinement (4.5), compact-set form | stated | `isConfined_iff_exists_isCompact` (with `chabauty`, `conjugateLimits`, `IsConfined`) |
| Confinement (4.5), Fraczyk–Gelander's form in groups without small subgroups | stated | `isConfined_iff_exists_isCompact_of_noSmallSubgroups` |
| Buildings (6.1, 6.4): a Coxeter complex with itself as only apartment is a non-thick building of its type; apartments of the Davis realization are Davis complexes | not statable at the pins: no carrier for buildings (a simplicial complex with an apartment system and a type), which the brief names as a heavy definition that stays a README target, and with it no simplicial Coxeter complex, residues or Davis realization | — |

The module docstring of `Suggested.lean` names the two headlines that are not statable and what each
lacks.

The filed text's rule "Suggested.lean declares the definitions that the pinned libraries can already
express, and the checks as statements where they are short" is carried in the form the brief's
acceptance-test rule allows: the file declares the definitions the stated headlines need
(`chabauty`, `conjugateLimits`, `IsConfined`); the other definitions and all Checks stay README
targets (row in `## Filed text`).

## Elaboration

`lake env lean` on the absolute path of `Suggested.lean`, run from the content checkout: exit 0,
**3** warnings `declaration uses 'sorry'` (lines 61, 101, 114), no other message. A first run gave a
reducibility advisory on `chabauty` ("Definition … of class type is semireducible …"); the definition
is now `@[reducible]`, as LatticesInLieGroups writes its own, and the advisory is gone.

Imports: `#min_imports` on a scratch copy reported `Mathlib.Topology.Compactness.Compact` as
redundant; it was removed and the file re-elaborated (result above). The header imports
`Mathlib.Topology.Algebra.Group.ClosedSubgroup`, `TauCeti.Topology.MetricSpace.Busemann` and
`TauCeti.Topology.MetricSpace.CATZero`, all built at the pins; the worker's import scan with the
pinned source roots gives no hit.

Signature check: one scratch file with `#check @name` for all six declarations, elaborated once.
Elaborated types, compared with the README:

- `exists_forall_busemann_eq_add : ∀ {X} [PseudoMetricSpace X] [TauCeti.IsCATZeroSpace X] {c c' : ↑(Set.Ici 0) → X}, Isometry c → Isometry c' → (∃ D, ∀ t, dist (c t) (c' t) ≤ D) → ∃ a, ∀ x, TauCeti.busemann c' x = TauCeti.busemann c x + a`: README 1.1 (CAT(0), pseudometric per Conventions, asymptotic = bounded distance by CoarseGeometryOfGroupsDictionary §3.2). Same.
- `chabauty : (G) → [Group G] → [TopologicalSpace G] → TopologicalSpace (ClosedSubgroup G)`; `conjugateLimits`, `IsConfined` with the same binders. These are more general than the README's standing "locally compact Hausdorff"; the README Conventions now say the three are defined in the same words for every topological group and that the statements assume local compactness and the Hausdorff property.
- `isConfined_iff_exists_isCompact` and `isConfined_iff_exists_isCompact_of_noSmallSubgroups` carry `[IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]` in their own signatures (no section variable is silently dropped); the second has the no-small-subgroups hypothesis `∃ U ∈ 𝓝 1, ∀ K : Subgroup G, ↑K ⊆ U → K = ⊥`. Same as README 4.5.

Nothing changed after the comparison except the README sentence on generality above.

## What the README could not support

Nothing in the design was dropped. The two statements of the Summary that are not statable in Lean
(above) stay README targets with their full statements in 2.6, 6.1 and 6.4.

## Notions moved down from later roadmaps

None. Every supplier is on main, earlier in the merge order (HigherTeichmullerTheoryDictionary), or an
open pull request by another author that adds a new roadmap folder (CATZeroSpacesPartII #7160,
GromovHyperbolicGroups #7168, LatticesInLieGroups #7217); the depcheck reports no UPWARD line.

## Supplier additions

| slug | supplier | layer | id | title |
|---|---|---|---|---|
| `jordan-projection` | RealSemisimpleLieGroups | Layer 2: real rank, restricted Weyl group, hyperbolic elements and real forms | 2.6 | The Jordan decomposition and the Jordan projection |
| `jordan-projection-limit` | RealSemisimpleLieGroups | Layer 5: Riemannian symmetric spaces | 5.8 | The Jordan projection as asymptotic displacement |

- Placement: Layer 2 of the supplier on main ends with `### 2.5` and Layer 5 with `### 5.7`; the
  supplier's README mentions neither `2.6` nor `5.8` anywhere (grep), so the next free ids are taken.
  The units follow the form of the last units there: a `###` heading, prose "Prove …", `**Checks.**`,
  then `*Needs:*` written as that roadmap writes it (`§2.2, §2.3, §2.4; LieGroups Layer 9; …`).
- Generality: §2.6 is stated for every connected Lie group with semisimple Lie algebra, a Cartan
  involution, a maximal abelian `𝔞 ⊆ 𝔭` and a positive system, the hypotheses of the supplier's own
  `existsUnique_ad_mem_closedChamber` (§2.4), so it covers nonlinear groups and infinite centre;
  ellipticity is read through `Ad` (Quint's "semisimple and in a compact subgroup" fails for central
  elements of the universal cover of `SL₂(ℝ)`, a Check of the unit). §5.8 is stated for the groups of
  the supplier's Layer 5 (a `CartanInvolution` datum), and reduced to `Int(𝔤₀)` through the supplier's
  §§5.2–5.3 before applying Quint, §II.2.5. The design's contract said "an Iwasawa datum"; the unit
  asks only what §2.4 asks, which is weaker.
- Sources: each unit cites Qui02 (§II.2.4, §II.2.5) inline, in the supplier's way of citing (author,
  title, journal), with the locators this README gives; the derivations from the supplier's §§2.2–2.4,
  5.2, 5.3, 5.5 and Mathlib's `Module.End.exists_isNilpotent_isSemisimple` and
  `LieDerivation.IsKilling.exists_eq_ad` are written in the units' routes.
- No `.lean`: the supplier's `Suggested.lean` states headline theorems only (sections 2.2, 2.3 and
  others are unsigned), so the units add no declaration.
- Citations here: on the *Needs:* lines of 3.1 and 3.2 the layer form
  `RealSemisimpleLieGroups Layer 2 (the section on the Jordan decomposition and the Jordan projection)`
  and `RealSemisimpleLieGroups Layer 5 (the section on the Jordan projection as asymptotic
  displacement)`, because the section overlay applies no addition and an exact `§2.6` there is
  UNRESOLVED at the package stage; everywhere else (Conventions, 3.1 and 3.2 prose, Layer 3
  Dependencies, Scope, contracts) the exact `RealSemisimpleLieGroups §2.6` and `§5.8`. This is a
  departure from the brief's "cite as `<Supplier> §<id>`" on those two lines only, forced by the
  checker; the port can sign them once the units are on main.
- Worker checks (`additions.package_problems`, `apply_package`, `supplier_addition`,
  `readme_gaps`), run with the worker's Python: all `[]`; `supplier_addition` sees 2 units. The full
  gate on a scratch clone with both units applied gives `outside-folder=0`.

## Duplication sweep

By object, over main and the open heads (`roadmaps grep -i --readme-only`), and the pins:

- invariant and stationary random subgroups, conjugate limits, confinement, growth indicator,
  Bowen–Margulis–Sullivan measure, Weyl sectors, strongly transitive actions, asymptotic boundary of a
  subset, Busemann cocycle, rank of a parabolic point, Jordan projection: no match outside this
  roadmap.
- Jordan decomposition: ReductiveGroups, NilpotentOrbits, ShimuraData, DeligneLusztigTheory have the
  algebraic `g = g_s g_u` of linear algebraic groups; none has the real elliptic–hyperbolic–unipotent
  decomposition of a Lie group or the Jordan projection (no hit for "Jordan projection", "hyperbolic
  part", or elliptic/hyperbolic/unipotent together). The additions stay.
- Davis complex: CATZeroCubeComplexes §10.5 (#7208) and RightAngledArtinGroupsAndSpecialCubeComplexes
  §0.8 (#7239) define the cubical Davis complex of a right-angled Coxeter group. Different carrier
  (cube complex) and narrower class; its face poset is this roadmap's poset of spherical cosets, so 6.4
  is its barycentric subdivision in the right-angled case. Named in Scope and ownership; nothing
  removed.
- Convex core: ScalarCurvatureAndHyperbolicVolume §0.5 (#7237) states the case of hyperbolic
  three-manifolds, as GeometricallyFiniteKleinianGroups does; named in Scope (the design already named
  the second). HigherTeichmullerTheoryDictionary's convex core is that of a properly convex domain
  (DGK24), another object. TamenessAndTheCoveringTheorem, HyperbolizationOfHakenManifolds,
  SurfaceSubgroupsOfHyperbolicThreeManifolds and RelativelyHyperbolicGroupsAndDehnFilling use the
  `ℍ³` notion or the cube-complex "convex core property".
- Conformal density, Patterson–Sullivan: GeometricallyFiniteKleinianGroups (`ℍ³`, in Scope);
  BlochLandauAndSchottky's "conformal density" is a conformal metric `σ(z)|dz|`, another object.
- Chamber complex, Coxeter complex: TensorProductCombinatorics uses "chamber complex" for a fan of
  vector partition functions (another object); FiniteReductiveGroups and
  SmoothRepresentationsOfLocalGroupsPartII mention the Coxeter complex of a finite Weyl group in an
  alternating-sum identity without defining it.
- Euclidean buildings: LengthSpacesAndPointedLimitsDictionary and ContinuousRankLatticesAndFiltrationsPartII
  cite KL97 in their references only.
- The Chabauty topology: owned by LatticesInLieGroups §2.2; `chabauty` in `Suggested.lean` restates it
  for the Lean statements, with the same generating sets, because a roadmap's module is not imported
  (LatticesInLieGroups does the same for RandomClosedSetsAndBooleanModels §1.1). Its fully qualified
  name differs from LatticesInLieGroups' `chabauty`. Said in Conventions, in the docstring and under
  the LatticesInLieGroups contract.
- Pins: Mathlib and Tau Ceti have no Chabauty topology, visual boundary, buildings or Coxeter complex
  as a simplicial complex (grep at the pins); `TauCeti.busemann` and `TauCeti.IsCATZeroSpace` are
  cited, not restated.

**Removals:** none. No definition or theorem of the design is stated elsewhere.

Ownership against open pull requests: checked through `roadmaps grep` and `roadmaps show` over all
481 open heads, as above.

## Adversarial pass

On every statement written or changed in this package.

| Statement | Instances | Values on each side | Result | Change |
|---|---|---|---|---|
| `exists_forall_busemann_eq_add` (1.1) | `ℝ`, `c(t) = t`, `c′(t) = t + 1` | `busemann c x = lim(t − abs(t − x)) = x`, `busemann c′ x = x − 1`; `a = −1` | holds | none |
| same, bounded-distance hypothesis | `ℝ²`, `c = te₁`, `c′ = te₂` | distance `t√2` unbounded; `busemann c x = x₁`, `busemann c′ x = x₂`, difference not constant | hypothesis needed | none |
| same, CAT(0) hypothesis | max-norm plane, `c = (t, t)`, `c′ = (t, t + 1)` | `busemann c y = min(y₁, y₂)`, `busemann c′ y = min(y₁, y₂ − 1)`; difference `1` at `(0, 0)`, `0` at `(0, 10)` | hypothesis needed (README Check) | none |
| same, `ℍ²` | `c = ie^t`, `c′ = 1 + ie^t` | `cosh d = 1 + e^{−2t}/2 → 1`; both Busemann functions `log Im z`; `a = 0` | holds | none |
| `chabauty` | `ℝ`: `aℤ`, `a → 0` and `a → ∞` | `aℤ` meets every nonempty open set for small `a` → `ℝ`; misses a compact `K ∌ 0` for large `a` → `{0}` | as LatticesInLieGroups §2.2 | `@[reducible]` |
| `chabauty`, wrong model | only the "meets an open set" generators | `{0}` and `ℝ` both lie in every such set containing `{0}`: not Hausdorff | the "misses a compact set" generators are needed | none |
| `conjugateLimits` | `x ↦ ax + b`, `H = ℤ` | conjugates `tℤ`; closure adds `ℝ` (`t → 0`) and `{0}` (`t → ∞`) | matches 4.4 Check | none |
| `IsConfined` | `H = {1}`; `H = N` normal nontrivial | `{1}` is its own conjugate limit, `⊥` → not confined; closure `{N}`, `N ≠ ⊥` → confined | matches 4.5 Checks | none |
| `isConfined_iff_exists_isCompact` | trivial group `G` | only closed subgroup is `⊥`: not confined; right side needs compact `C ∌ 1`, so `C = ∅`, meets nothing: false | both false | none |
| same | `G = H = ℝ` | confined; `C = {1}` (the real number `1 ≠ 0`) meets `H` | both true | none |
| same, route | basic neighbourhood of `{1}` | finite intersection of "misses `Kᵢ`" (`1 ∉ Kᵢ`) and "meets `Uⱼ`" (`1 ∈ Uⱼ`, which every subgroup meets): equals "misses `⋃Kᵢ`", compact, `1 ∉` | holds for every topological group; README hypotheses kept | none |
| FG form | `SL₂(ℝ)`, `H = ⟨diag(2, 1/2)⟩`, conjugation by `[[1, t], [0, 1]]` | off-diagonal entry of the conjugated `gⁿ` is `t(2⁻ⁿ − 2ⁿ)`, unbounded for `n ≠ 0` as `t → ∞`: conjugates → `{1}`, and no compact `C` meets all conjugates outside `1` | both sides false | none |
| FG form, no-small-subgroups hypothesis | `x ↦ ax + b` over `ℚ_p`, `H` = translations by `ℤ_p`, `C` = same set | conjugates `p^kℤ_p`, `k ∈ ℤ`, → `{0}` as `k → ∞`: not confined; `(p^kℤ_p ∩ ℤ_p) ∖ {0} ⊇ p^{max(k,0)}ℤ_p ∖ {0} ≠ ∅` | FG right side true, left false: hypothesis needed | Check added to 4.5 |
| 4.5 route (nets, rewritten) | `U₀` open symmetric, compact closure, no nontrivial subgroup | `h ∈ U₀`, `h ≠ 1`: `⟨h⟩ ⊄ U₀` and `U₀ = U₀⁻¹`, so a first positive power `hᵏ ∉ U₀`, `k ≥ 2`, `hᵏ = hᵏ⁻¹h ∈ U₀U₀ ∖ U₀`; `Ū₀Ū₀ ∖ U₀` compact, `1 ∉` | route closes | wording |
| Conventions: `λ ≠ μ` witness | `g = [[2, 1], [0, 1/2]]` | `σ² + σ⁻² = 4 + 1 + 1/4 = 21/4`, `σ² = (21/4 + √(441/16 − 4))/2 = 5.0521`, `σ = 2.2477`; `λ = diag(0.693, −0.693)`, `μ = diag(0.810, −0.810)` | differ | added |
| 5.5 "discrete" (C01) | `T = ℤ`, `T = ℝ` on `ℝ`; `T = 0` on `ℝ²` with `S₃` | discrete; not discrete; discrete and not affine (6.1 Check) | as the review asked | added |
| 5.5 new Check | `W = {±1}²` on `ℝ²`, `T = ℤ × {0}` | `x ↦ (−x₁ + n, x₂)` fixes `x₁ = n/2`; `x ↦ (x₁ + n, −x₂)` has a fixed point only for `n = 0`; `−1` part: point reflection. Walls `x₁ ∈ (1/2)ℤ` and `x₂ = 0`; `T` spans a line | discrete, `T` not a lattice of `V` | added |
| 5.5 trichotomy for irreducible `W` | closure `T̄`, its identity component `W`-invariant | `0` or `V`; if `0`, `T` discrete and its span `0` or `V` | zero, lattice, or dense (KL97 p. 150) | added |
| §2.6 decomposition | `diag(2, 1, 1/2)`; rotation `r_φ`; `[[1, 1], [0, 1]]` | `Ad` eigenvalues `2, 2, 4, 1/2, 1/2, 1/4, 1, 1`; `e^{±2iφ}, 1`; all `1` | hyperbolic, `λ = (log 2, 0, −log 2)`; elliptic, `0`; unipotent, `0` | unit |
| §2.6 universal cover of `SL₂(ℝ)` | central `z ≠ 1` | `Ad(z) = 1`, elliptic, `λ = 0`; no nontrivial compact subgroup (contractible group) | Quint's definition would fail; ours holds | Check in unit |
| §2.6 uniqueness | two decompositions | `exp(ad X) = exp(ad X′)` with both diagonalizable over `ℝ` ⇒ `ad X = ad X′` ⇒ `X = X′` (`ad` injective) | unique | unit route |
| §2.6 `λ(g⁻¹) = ι(λ(g))` | `diag(e², e⁻¹, e⁻¹)`; `diag(e², 1, e⁻²)` | `(2, −1, −1)` ↦ `(1, 1, −2) = ι(2, −1, −1)`, differs from `λ(g)`; `(2, 0, −2)` fixed by `ι` | holds; the first separates `ι` from the identity | design's Check kept, sharper one added |
| §2.6 `λ(gⁿ) = nλ(g)` | `n = 0` | `λ(1) = 0` | holds for every natural `n` | widened from `n ≥ 1` |
| §2.6 `SL_d` formula vs `μ` | `[[2, 1], [0, 1/2]]` | eigenvalues `2, 1/2`; `KAK` factor `σ ≈ 2.248` | `λ ≠ μ` | Check in unit |
| §5.8 spectral radius | `diag(2, 1, 1/2)`; `u = [[1, 1], [0, 1]]`; `[[2, 1], [0, 1/2]]` | `n(log 2, 0, −log 2)`; `σ₁ − σ₁⁻¹ = n`, `σ₁ = (n + √(n² + 4))/2`, `2 log σ₁/n → 0`; `gⁿ = [[2ⁿ, (2/3)(2ⁿ − 2⁻ⁿ)], [0, 2⁻ⁿ]]`, Frobenius² `= 4ⁿ·13/9 + O(1)`, `σ₁ ~ 2ⁿ√13/3`, limit `log 2` | limits equal `λ` | unit |
| §5.8 route | `G` with infinite centre | `d_𝔞` and `λ` factor through `Ad` (§§5.2–5.3, §2.6); `Int(𝔤₀)` open in the real points of the adjoint group | Quint's §II.2.5 applies | unit route |
| Scope: Davis complex of a right-angled Coxeter system | `W = D_∞` (graph: two non-adjacent vertices) | spherical cosets `{w}`, `{w, ws}`; cube complex = line with vertices `W`; order complex = its subdivision | barycentric subdivision | added |
| Summary: "their form is weaker" | `ℚ_p` example above | FG condition holds while confinement fails | true | added |

Context check: the three theorems carry every instance binder in their own signatures; `chabauty`
uses the section variable `G` with `[Group G] [TopologicalSpace G]`, both in its type. Statements
that need local compactness or the Hausdorff property have them in scope (elaborated types above).

## Dependency check

```text
depcheck: 110 roadmaps, 508 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. NonpositiveCurvatureAndDiscreteGroupsDictionary is at line 521 of
`merge-order/ORDER.txt`, after HigherTeichmullerTheoryDictionary (520).

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HigherTeichmullerTheoryDictionary (#6376 at 46f2fb3); GromovHyperbolicGroups (#7168 at b78d487); LatticesInLieGroups (#7217 at 6d68aca)
sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Full gate (scratch clone of content main with the package and both additions applied)

```text
gate NonpositiveCurvatureAndDiscreteGroupsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

## Supplier citations re-read this round

Section headings were read at main (14af52f) or at the open head named; "subject" is what this
roadmap uses there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CoarseGeometryOfGroupsDictionary §3.2 | yes, main | yes | rays asymptotic iff `d(ρ₁ t, ρ₂ t)` bounded, read; the Lean theorem uses that form |
| 1.1 | CATZeroSpaces §§1.3, 2.1, 3.1 | yes, main | yes | quadruple inequality, Busemann convexity, convex sets |
| 1.1 | CATZeroSpacesPartII §§12.1, 12.2 | yes, #7160 | yes | rays from a base point; cone topology |
| 1.2 | CATZeroSpacesPartII §12.2; CoarseGeometryOfGroupsDictionary §3.2; GeometricTopology §7.1 | yes | yes | headings read |
| 1.3 | HigherTeichmullerTheoryDictionary §5.2 | yes, #6376 | yes | `Hull(A)` the smallest geodesically convex set, read |
| 1.3 | GromovHyperbolicGroups §4.1 | yes, #7168 | yes | lines joining distinct boundary points, read |
| 1.3 | CATZeroSpacesPartII §§3.3, 3.5, 6.5, 12.2, 12.3; CATZeroSpaces §§2.1, 3.1, 3.3, 5.2; CoarseGeometryOfGroupsDictionary §3.3; FuchsianOrbifoldsPartII §0.2 | yes | yes | headings read |
| 2.1, 2.6 | CoarseGeometryOfGroupsDictionary §2.2 | yes, main | yes | metrically proper actions |
| 2.2 | HigherTeichmullerTheoryDictionary §5.1; CATZeroSpacesPartII §12.3; FuchsianOrbifoldsPartII §§0.1, 0.2 | yes | yes | headings read |
| 2.3 | CoarseGeometryOfGroupsDictionary §§5.3, 5.4; RealSemisimpleLieGroups §§5.3, 5.5–5.7; BallQuotientsAndComplexHyperbolicLattices §1.5; CATZeroSpacesPartII §§6.5, 12.2 | yes | yes | headings read |
| 2.4 | GromovHyperbolicGroups §4.2 | yes, #7168 | yes | visual metrics |
| 2.5 | HyperbolicDynamicsAndThermodynamicFormalism §9.3 | yes, main | yes | geodesic flows in negative curvature |
| 3.1 | RealSemisimpleLieGroups Layer 2 (§2.6) | added by this package | yes | the unit states the Jordan projection and the `SL_d(ℝ)` formula |
| 3.1 | HigherTeichmullerTheoryDictionary §§3.1, 4.2; RealSemisimpleLieGroups §4.4 | yes | yes | §4.2's attracting fixed point by the derivative, read |
| 3.2 | RealSemisimpleLieGroups Layer 5 (§5.8) | added by this package | yes | `λ(g) = lim d_𝔞(o, gⁿ·o)/n` |
| 3.2, 3.3 | HigherTeichmullerTheoryDictionary §3.2; RealSemisimpleLieGroups §§5.5, 5.6 | yes | yes | §5.5's `d_𝔞`, read |
| 4.1–4.5 | LatticesInLieGroups §§1.1, 2.1, 2.2 | yes, #7217 | yes | §2.2's `chabauty` read in its `Suggested.lean`; restated with the same generators |
| 4.2 | ProbabilisticAndMetricNumberTheory §4.9a | yes, main | yes | lattice quotients |
| 5.2, 6.1 | DistanceRegularGraphsCodesAndPolygons Layer 8 | yes, main | yes | generalized polygons |
| 5.3, 5.5 | ReductiveGroupsPartII §§RG2.2.4, RG2.1.4 | yes, main | yes | the tree; the apartment |
| 5.5, 7.2 | ReflectionInvariantTheory §3.1 | yes, main | yes | chambers |
| 6.1 | ArithmeticKTheory §3.2 | yes, main | yes | `titsBuilding`, the flag complex, read |
| 7.1 | CATZeroSpacesPartII §§1.1, 2.1 | yes, #7160 | yes | law of cosines; Alexandrov angle |

## End goal

The filed "Why it matters" names no end goal (it counts research papers that need the definitions),
and no consumer roadmap names one. The Summary names none, as in the design.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Critical exponent of a discrete group | §2.1 | reworded (as in the design): every isometric action; Check 3 plain slip corrected (design report) |
| Proximal element | §3.1 | corrected: REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary/F04 (`K` is `ℝ`, `ℂ` or complete nonarchimedean, containing every local field of the filed text; filed "K a local field"); Θ-proximality uses the Jordan projection of RealSemisimpleLieGroups §2.6, the filed "Jordan projection planned after §2.4" |
| Limit cone | §3.2 | same; the ray item cites RealSemisimpleLieGroups §5.8 |
| Growth indicator function | §3.3 | same |
| Invariant random subgroup | §4.1 | same |
| Lattice invariant random subgroup | §4.2 | reworded (as in the design) |
| Discrete stationary random subgroup | §4.3 | reworded (as in the design) |
| Conjugate limit of a subgroup | §4.4 | same; Lean `conjugateLimits` |
| Confined subgroup | §4.5 | same; both filed forms stated in Lean (`isConfined_iff_exists_isCompact`), the Fraczyk–Gelander form under no small subgroups (`isConfined_iff_exists_isCompact_of_noSmallSubgroups`) |
| Rank of a parabolic fixed point | §2.3 | corrected: REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary/F01 (filed "when Γ is geometrically finite" read on `Λ_Γ`, as Kha26 §2.1) |
| Conformal density | §2.4 | reworded (as in the design) |
| Bowen–Margulis–Sullivan measure | §2.6 (with §2.5) | corrected: REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary/F02 (filed "when finite (as for geometrically finite Γ)" for non-elementary geometrically finite groups); filed flow invariance of `m_{μ,μ}` stated |
| Asymptotic geodesic rays | cited: CoarseGeometryOfGroupsDictionary §3.2 and CATZeroSpacesPartII §12.1 | as in the design; the bounded-distance form is the hypothesis of `exists_forall_busemann_eq_add` |
| Asymptotic boundary | §1.2 | reworded (as in the design) |
| CAT(κ) space | cited: CATZeroSpacesPartII §3.1 | as in the design |
| Hyperbolic convex hull | §1.3 | same |
| Convex core | §2.2 | same |
| Busemann function | §1.1 | same; independence of the ray stated in Lean (`exists_forall_busemann_eq_add`) |
| Chamber complex | §5.1 | reworded (empty panel for `d = 0`, as in the design) |
| Thickness of a chamber complex | §5.2 | same |
| Euclidean Coxeter complex | §5.5 | reworded: the filed "a lattice in the discrete case, possibly all of E" now reads "a lattice of the subspace it spans in the discrete case, possibly all of `V`", with *discrete* defined (`T` a discrete subgroup), applying REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary~3/C01; the filed Checks unchanged |
| Building | §6.1 | corrected: REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary/F05 (filed "affine if (W, S) is the Coxeter system of a discrete Euclidean Coxeter complex" asks `T` a lattice spanning `V`) and /F08 (`S` finite and nonempty) |
| Type function of a chamber complex | §5.3 | same |
| Residue of a building | §6.2 | reworded (as in the design) |
| Strongly transitive action on a building | §6.3 | same |
| Apartment of a Euclidean building | §7.1 | reworded (as in the design) |
| Weyl sector | §7.2 | same |
| Davis realization of a building | §6.4 | corrected: REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary/F08 (`S` finite and nonempty) |
| Builds on: RealSemisimpleLieGroups "Jordan projection planned after §2.4" | RealSemisimpleLieGroups §2.6 (addition), with §5.8 (addition) for the limit formula | carried as filed: the section is written as the supplier addition at the end of Layer 2 |
| Builds on: the other citations | Conventions, Needs lines, Scope, contracts | as in the design (its report lists each); "AdelicAlgebraicGroups §3.4" carried in Scope as filed |
| Rules for this roadmap: one place per notion; no gaps; one numbered section per definition | the whole README | same: the two missing statements are written as supplier additions, nothing is declared missing |
| Rules for this roadmap: "Suggested.lean declares the definitions that the pinned libraries can already express, and the checks as statements where they are short" | `Suggested.lean` | reworded: carried in the form the brief's acceptance-test rule allows (headline theorems and the definitions they need; Checks stay in the README, "declarations that mirror README Checks" being excluded) |

## Beyond the filed text

Added in this package:

- the two RealSemisimpleLieGroups sections §2.6 and §5.8 (planned in the design), with their Checks:
  the sharper `ι` witness `diag(e², e⁻¹, e⁻¹)`, the universal cover of `SL₂(ℝ)`, and
  `[[2, 1], [0, 1/2]]` separating the Jordan from the Cartan projection;
- the Conventions witness `λ ≠ μ` and the sentence that the Chabauty topology, conjugate limits and
  confinement are defined for every topological group, with their Lean forms;
- the definition of a discrete Euclidean Coxeter complex, the trichotomy for irreducible `W`
  (KL97, §4.1.1, p. 150, a source the manifest records and that I read at that page), and the Check
  `T = ℤ × {0}` (5.5);
- the negative Check over `ℚ_p` for Fraczyk–Gelander's form, and the route of that form with nets and
  a relatively compact symmetric neighbourhood (4.5);
- Scope entries for ScalarCurvatureAndHyperbolicVolume §0.5 and for the cubical Davis complex of
  CATZeroCubeComplexes §10.5 and RightAngledArtinGroupsAndSpecialCubeComplexes §0.8;
- the Lean definitions `chabauty`, `conjugateLimits`, `IsConfined` and the three theorems.

## Doubts about the filed text

None new. The doubts of the design report stand (the filed `T ⋊ W` admits groups not generated by
reflections; the filed building is thick while the filed Davis realization is applied to a thin
Coxeter complex; "any two points lie in one chart" is a consequence of KL97's axioms, not one of
them; the filed "Weyl sector" at an arbitrary tip differs from KL97's). The filed text gives no
statuses.

## Notes

- The review's questions for the author (an end goal; properness in 2.4) are not findings and were
  not acted on.
- No `needs-references.toml` was written: every cited source is in the manifest (21 entries, the 21
  references), and no new source was needed.
- Suspicious text: none. The review files carry an HTML comment line naming their origin, which is
  data.
