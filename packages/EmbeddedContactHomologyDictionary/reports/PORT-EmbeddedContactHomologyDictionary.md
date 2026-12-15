# PORT-EmbeddedContactHomologyDictionary

- **Branch:** `roadmap/embedded-contact-homology-dictionary`, created from `59f0955` (main with the
  supplier addition SurfacesInFourManifolds §5.4 already applied).
- **Head commit:** `f236594d3697089495fba35e0fcfc551991cd150`, message
  `EmbeddedContactHomologyDictionary: roadmap (README, Suggested.lean, metadata)`. It adds only
  `TauCetiRoadmap/EmbeddedContactHomologyDictionary/{README.md,Suggested.lean,metadata.toml}`.
- **Build:** `lake build TauCetiRoadmap.EmbeddedContactHomologyDictionary.Suggested`:
  `Build completed successfully (10958 jobs).` There is 1 warning,
  `TauCetiRoadmap/EmbeddedContactHomologyDictionary/Suggested.lean:76:8: declaration uses 'sorry'`,
  and no other message.
- **Gate** (after the commit):
  `gate EmbeddedContactHomologyDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- **Dependency check** (`gate --depcheck … --movable`), full output:

      depcheck: 30 roadmaps, 120 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.

## Draft pull request body

Adds the roadmap EmbeddedContactHomologyDictionary. It is a dictionary of embedded contact
homology (ECH) and periodic Floer homology (PFH), the vocabulary in which Colin–Ghiggini–Honda
state the equivalence of Heegaard Floer homology with ECH through open books and in which
Cristofaro-Gardiner–Humilière–Seyfaddini prove the simplicity conjecture with PFH spectral
invariants. It works throughout with stable Hamiltonian structures `(λ, ω)` on closed oriented
three-manifolds, so a contact form `(λ, dλ)` and the mapping torus `(dt, ω_φ)` of an
area-preserving surface map are two instances of one theory. It defines each object once:
- Reeb orbits and their linearized return maps, orbit sets, and relative classes `H₂(Y, α, β)`
  with the integrals of closed 2-forms over them;
- symplectic cobordisms, admissible almost complex structures, and trivializations along orbits
  with Hutchings's convention;
- the ECH-sign Conley–Zehnder index, braids with their writhe and linking numbers, and admissible
  representatives;
- the relative first Chern number, the relative intersection pairing and the ECH index with its
  relative, absolute, parity and twisted gradings;
- holomorphic curves and currents with ends at Reeb orbits;
- the ECH complex, the `U` map, twisted and Novikov-completed PFH, the contact class, and hat ECH
  as a mapping cone;
- Morse–Bott boundary tori of mapping tori with their page-counting complexes and flux, action
  filtrations, the ECH spectrum, and ECH and PFH spectral invariants.

Every sign is pinned by a computed witness. The roadmap proves the topological facts that make the
definitions coherent: independence of trivializations, additivity, the index ambiguity
`⟨c₁(ξ) + 2 PD(Γ), Z − Z′⟩`, the parity `ε(α)ε(β)`, the ellipsoid index formula and its bijection
onto the even numbers, and equal `ω_φ`-area of relative classes of equal index under monotonicity.
Compactness, transversality, `∂² = 0` and invariance are cited from the literature with locators
and enter only as hypotheses. It builds on Tau Ceti's stable Hamiltonian structures, smooth mapping
tori, closed orbits and intrinsic Conley–Zehnder index, which already has the ECH sign.
`Suggested.lean` states the one headline statable at the pins: the time form and fibre form of the
mapping torus of a symplectomorphism, in any dimension, form a stable Hamiltonian structure whose
characteristic flow is the suspension flow. Its docstring says what the ECH index, the ellipsoid
formula and monotonicity lack at the pins. The neat-surface intersection numbers that the relative
intersection pairing needs are SurfacesInFourManifolds §5.4, added to that roadmap by the
supplier-addition commit this branch is based on.

## Roadmaps this one depends on that are still pull requests

None. Every supplier is on main:
- AlgebraicTopology, CharacteristicClasses, ContactGeometry (under `SymplecticGeometry/`),
  DifferentialGeometry and GeometricTopology;
- HeegaardFloer, MorseNovikov, SurfaceBundlesAndMappingClassGroupsOfSpheres and
  SymplecticFieldTheory;
- SurfacesInFourManifolds, whose §5.4 is on this branch's base `59f0955`.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` has one theorem, the headline
`isStableHamiltonian_timeForm_fiberForm` (README 1.1), with no definitions and no padding, and it is
kept unchanged. Its imports are unchanged as well: `#min_imports` (appended temporarily, then
removed) printed `Imports are minimal.` for the three `TauCeti.*` imports.

The module docstring was repaired. See C02 below.
- The old text said "Tau Ceti's Poincaré duality is the bijectivity of capping", which was false at
  the pin.
- A first rewrite would have said the pins lack comparisons between the coefficient presentations.
  That is also false: `TopCat.singularCohomologyValueIso` (in
  `TauCeti/AlgebraicTopology/Cohomology/Basic.lean`), `TauCeti.uliftIntIso` and
  `TopCat.integralCohomologyEquiv` do connect them.
- The docstring now gives the accurate reason. `c₁(V) + 2 PD(Γ)` can only be formed through an
  encoding: the Euler class (chain coefficients and values `ULift ℤ`) has to be carried by those
  three maps into the presentation of `TauCeti.HomologicalOrientation.poincareDualEquiv`
  (`𝟙_ (ModuleCat ℤ)`). In addition, `TauCeti.Manifold.Orientation.toHomologicalOrientation` asks
  for charts on the model vector space, and the pins chart the smooth mapping torus on
  `ModelProd ℝ H`, through the orbit quotient.
- Monotonicity itself needs the ECH index in any case.

**Elaborated signatures.** I put `#check @…` for the headline and for 81 library names of the README
at the end of a temporary copy of `Suggested.lean`, imported their modules and built the module
once. Every line elaborated without error, and the file was then restored.
- The headline keeps `[IsManifold I ∞ M] [T2Space M] [LocallyCompactSpace M]`, `φ`, `hσ` and
  `σ.IsSymplectic`. The model is a general `ModelWithCorners ℝ E H`, so the manifold may have
  boundary and any dimension, and there is no `FiniteDimensional`. This is README 1.1 exactly, and
  nothing changed.
- Eight names have no compiled module at the pin: `TauCeti.chainIntegral`,
  `TauCeti.SmoothSimplex.integral_mextDeriv`, `TauCeti.smoothSingularHomologyIso`,
  `TauCeti.deRhamHom`, `TauCeti.singularKronecker_deRhamHom_mk_apply`,
  `TauCeti.closedFormHomologyPeriod`, `TauCeti.closedFormHomologyPeriod_homologyMap_ι_homologyπ`
  and `TauCeti.closedFormHomologyPeriod_eq_zero_of_mem_exactForms`. I read them in
  `TauCeti/Geometry/Manifold/SmoothSingular/{Chains,Stokes,Smoothing,SingularCohomology,Period}.lean`
  at the pinned commit: all are in `namespace TauCeti` under
  `[FiniteDimensional ℝ E] [T2Space M] [SigmaCompactSpace M] [IsManifold I ∞ M]`, as the contracts
  say.

## Supplier replacements and duplication removals

**Supplier citations added.** These name what a supplier already provides. Nothing is restated, so
nothing was deleted.
- `TauCeti.closedFormHomologyPeriod`, with `…_homologyMap_ι_homologyπ` and
  `…_eq_zero_of_mem_exactForms` (`TauCeti/Geometry/Manifold/SmoothSingular/Period.lean`). It is
  named as the absolute case (`α = β = ∅`) of the integrals of 1.4, in the Conventions
  (monotonicity), 1.4 and 5.3, in their `*Needs:*` lines, in the Tau Ceti contracts and in Scope.
  The relative case stays a target of 1.4.
- `TauCeti.HomologicalOrientation.poincareDualEquiv` and
  `TauCeti.Manifold.Orientation.toHomologicalOrientation`. They are named in the `*Needs:*` of 1.4
  (for `A · Γ = ⟨PD(Γ), A⟩`), in the Tau Ceti contracts and in Scope. The hypotheses are read at
  the pin: a compact Hausdorff `M : Type` charted on a finite-dimensional real normed space, with a
  homological orientation.
- CharacteristicClasses §3.0 (C3.0, `c₁(E) = c₁(det E)`, the Euler class of the determinant line)
  for `c₁(TX)` in 3.4, and AlgebraicTopology §6.4 (Poincaré–Lefschetz duality of a compact manifold
  with boundary) for `C · C`. They are added to the `*Needs:*` of 3.4, to the Layer 3 Dependencies,
  to the contracts and to Scope.

**Duplication sweep.** I swept by object (ECH, PFH, ECH index, orbit sets, stable Hamiltonian
structures, the relative intersection pairing and relative Chern number, Morse–Bott tori,
holomorphic currents, braid writhe in a trivialization, Lefschetz signs of orbits, reference cycles,
spectral invariants, admissible almost complex structures, Novikov completion).
- **Scope.** I ran `roadmaps grep` over main and all 319 open roadmap pull requests at their heads.
  I also grepped directly the checkouts of the topology-adjacent open pull requests among the 32
  listed: KnottedSurfaceMovies, FourDimensionalTorusSurgery, GeometricTopologyPartII,
  DiffeomorphismGroupsOfThreeManifolds, SkeinLasagnaModules and TanglesLongKnotsAndSatellites.
- **What the hits were.**
  - Group-orbit sets (arithmetic roadmaps).
  - "Stable Hamiltonian reduction for GGP pairs" (QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups).
  - The braid-word writhe of GeometricTopology §4.2, which is cited.
  - MorseNovikov's return signs of closed orbits of closed 1-form gradient flows (§§2, 5–6). That is
    a different flow and setting; ECH's `ε(γ)` is the sign for the linearized return map on `ξ`,
    and this roadmap obtains it from Tau Ceti's `TauCeti.GLSymplectic.sign_det_one_sub_eq_negOnePow`.
  - TaubesGromov's count-admissible `J` on closed four-manifolds, which is compared in Scope.
  - DGFloer's symplectic-homology spectral invariants, which are compared in Scope.
- **Pinned Tau Ceti.** No orbit-set, ECH, PFH, braid-around-orbit or Morse–Bott-torus carrier
  exists. Tau Ceti's diffeotopy flux (`TauCeti/Geometry/Symplectic/Flux.lean`) is the path flux
  compared in Scope (HamiltonianReduction §R1a.0), not the single-map flux `F_h` of 7.2.
- **Result.** There are no removals, and "Scope and ownership" needed no new deferral.

**Ownership against open work.** This roadmap owns its objects. None of them is stated in a roadmap
on main, in an open roadmap pull request, or in the board's package index. The index lists no other
package.

## Review remarks applied (REV-PKG~2, accepted, 0 findings)

- **C01 (8.2 action inequality): applied.**
  - 4.1 gains a target, *Area of a curve and of its class*. In a symplectization with admissible
    `J` (on a mapping torus, weakly admissible with `ω_φ`), a curve satisfies
    `∫_Ċ u*ω = ∫_{[u]} ω`, finite. The route truncates at `|s| ≤ R`, joins each slice to its limit
    orbit cover by a thin band whose `ω`-integral tends to `0`, and passes to the limit by
    monotonicity from Positivity.
  - 4.1 `*Needs:*` and Layer 4 Dependencies add 1.4.
  - 8.2 now reads `A(β, Z′) = A(α, Z) − ∫_{[C]} ω` (additivity of 1.4) and
    `∫_{[C]} ω = Σ d_k ∫ u_k*ω ≥ 0` (area identity and Positivity of 4.1).
- **C02 (Lean docstring on Poincaré duality): applied.** See above; it names `poincareDualEquiv`.
  The 1.4 `*Needs:*` names it too.
- **C03 (`closedFormHomologyPeriod`): applied.** See above.
- **N01 (7.1, `CZ(e^k) = ±1` for all `k` is a convention): already applied in the package.** The
  red-team repair did it ("for every `L > 0` … of action less than `L` … (CGH0, Proposition
  4.1.2(3)) … uses these values for every `k`, as a convention (CGH0, Definition 4.3.1)"). No
  change.
- **N02 (3.4 Needs): applied differently.** It cites CharacteristicClasses §3.0, which is where
  `c₁` of a complex bundle is defined as the Euler class of its determinant line, rather than §2.2
  alone. It also cites AlgebraicTopology §6.4.
- **N03 (orbit-set wording): applied.** 1.3 now defines an orbit set as a finitely supported
  function from embedded Reeb orbits to `ℕ`, and `{(αᵢ, mᵢ)}` as notation for its support with
  values.

## Fixes from the upstream read-through

- **Summary.** Two headline hypotheses are brought to the layers' generality:
  - mapping tori: "Hausdorff and locally compact and possibly with boundary", as in 1.1 and the
    Lean;
  - the ECH index: "orbits, with their iterates up to the multiplicities, are nondegenerate", as in
    3.3, where the package said "orbits and their iterates".
  
  The same correction is made in the Lean docstring. The opening was lightly tightened; it now runs
  to about 600 words, which is long but fits a roadmap of this length.
- **Downstream consumers and Not treated.** The text described consumers as "planned separately"
  and as "would cite", and ended "No other roadmap consumes these sections". That is a time-bound
  claim. It is now timeless: "Two research developments outside this roadmap … use its sections as
  follows", "It uses:", and "which belong to the development of Heegaard Floer homology and ECH
  through open books".
- **Lean docstring.** A false statement about the pins was corrected twice over, as described
  above.
- **Contracts.** The CharacteristicClasses contract gains §3.0. The AlgebraicTopology §6.4 contract
  gains the compact-with-boundary duality used in 3.4. The Tau Ceti contracts gain `Period.lean`,
  `CupPairing.lean` and `Orientation/Smooth.lean`.

## Citations resolver

`roadmaps resolve` on the ported README reports one lead:
`691: SurfacesInFourManifolds §5.4: SurfacesInFourManifolds has no 5.4 (checked main)`.

This is a false positive. The resolver checks main at `d1f6954`, which predates the
supplier-addition commit `59f0955`. On this branch's base, `TauCetiRoadmap/SurfacesInFourManifolds/README.md`
line 952 is `### 5.4 Intersection numbers of neat surfaces with disjoint boundaries`. Under "Lean
names found nowhere" it reports none.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | CharacteristicClasses §3.0 | yes (main, "The first Chern class as an Euler class (C3.0)") | yes | defines `c₁(E) = c₁(det E)` as the Euler class of the determinant line with the complex orientation |
| 3.4 | AlgebraicTopology §6.4 | yes (main, "Poincaré–Lefschetz duality") | yes | asks for both Poincaré–Lefschetz isomorphisms of a compact manifold with boundary, which define `C · C` on `H₂(X̄)` |
| 4.1 | this roadmap 1.4 | yes | yes | integrals of closed 2-forms over relative classes, additivity, independence of the chain |
| 1.4, 5.3, Conventions | Tau Ceti `TauCeti.closedFormHomologyPeriod` (+2 lemmas) | yes (pin, `Period.lean` lines 359, 388, 418) | yes | `H_p(M; ℤ) →+ ℝ`, the integral on smooth cycles, zero on exact forms |
| 1.4 | Tau Ceti `TauCeti.HomologicalOrientation.poincareDualEquiv`, `TauCeti.Manifold.Orientation.toHomologicalOrientation` | yes (pin, `CupPairing.lean` line 129, `Orientation/Smooth.lean` line 991) | yes | cap with the integral fundamental class, a linear equivalence; a smooth orientation gives a homological one |
| 3.2 (unchanged) | SurfacesInFourManifolds §5.4 | yes (base `59f0955`, line 952) | yes | symmetry, dependence on the classes in `H₂(W, ∂F)`, `H₂(W, ∂G)`, invariance under boundary-moving isotopy with disjoint boundaries |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, mapping-torus identification | `(t, x) ∼ (t + 1, φ⁻¹x)`; Hut02's `(x, t + 1) ∼ (φx, t)`; the opposite identification | `[t + 1, y] = [t, φy]` in both; time-one map `φ`; opposite: `[t + 1, y] = [t, φ⁻¹y]`, time-one map `φ⁻¹` | as stated | none |
| Conventions, writhe embedding orientation | Jacobian at `(0, 0, 0)` of Hut09's map and of `((1 + x)cos θ, (1 + x)sin θ, y)` | columns `(0,1,0), (½,0,0), (0,0,−½)`: det `¼ > 0`; columns `(0,1,0), (1,0,0), (0,0,1)`: det `−1` | as stated | none |
| Conventions, torsor convention | `τ′ = ρ⁻¹∘τ` | `τ′ − τ = deg(τ∘τ′⁻¹) = deg ρ = 1`; `θ′ = θ − 1`, `CZ = 2⌊k(θ − 1)⌋ + 1 = CZ_τ − 2k`; `w_{τ′} = w_τ − m(m − 1)` | as stated | none |
| Conventions, symplectization form | `d(ds ∧ λ + ω)`; `(ds ∧ λ + dλ)²` | `−ds ∧ dλ` (zero iff `dλ = 0`); `2 ds ∧ λ ∧ dλ` since `dλ ∧ dλ = 0` on `Y³` | as stated | none |
| Conventions, monotonicity sign | `S²`, area `A`, degree `d` | `ν = A/(2 + 2d) > 0`; LT12 `λ = −ν < 0`, "negative monotone" | as stated | none |
| 1.1 `(λ∧ω)(R,u,v) = ω(u,v)` | `u, v ∈ ξ` | `λ(R)ω(u,v) − λ(u)ω(R,v) + λ(v)ω(R,u) = ω(u,v)` | true | none |
| 1.1 same 2-form | `R₀ = ηR₁`; `α_t = (1−t)α₀ + tα₁` | `η = 1/α₀(R₁) > 0` from positivity; `α_t ∧ ω` is a positive combination; `R₁ ∈ Ker dα₀ ∩ Ker dα₁` | true | none |
| 1.1 Check, CGH1 interpolation | `ι_{∂_t} d(f_t dt + β_t)`; `β_t = β − t d_S f` | `−d_S f + ∂_t β`; `dα₁ = d_S f∧dt + dt∧d_S f + d_Sβ = d_Sβ`; `−2 d_S f` | true | none |
| 1.1 Check, `S³` | `λ₀(R)` on `|z| = 1` | `½Σ(x·2x + y·2y) = 1`; flow `e^{2it}z`, period `π` | true | none |
| 1.1 headline (Lean) | `#check @` | binders `IsManifold I ∞ M`, `T2Space`, `LocallyCompactSpace`, `hσ`, `IsSymplectic`; general model with corners | matches README 1.1 | none |
| 1.2 | `diag(2, ½)`, `diag(−2, −½)`, rotation `2π/5`, `P = −1` | `det(1 − P) = −½, 9/2, 1.382, 4`; `P² = 1` degenerate | true | none |
| 1.3 | `∂E(1, √2)`, `L = 3`; rotation of `S²`; `∅` | `0, 1, 1.414, 2, 2.414, 2.828` (and `γ₁³` at `3`, `γ₁²γ₂` at `3.414` excluded); `d + 1` sets; `[∅] = 0`, `A = 0`, `ε = 1` | true | N03 wording |
| 1.4 period sentence (new) | `α = β = ∅`; `ω = dλ` | `H₂(Y, ∅, ∅) = H₂(Y)`, the integral is the period; for exact `ω` the period is `0`, matching `Σ∫λ − Σ∫λ = 0` | consistent | C03 |
| 1.4 Checks | `S¹ × S²`, `σ` of area `A` | `∫_{k[S²]} σ = kA`; `[γ₊]·[S²] = 1` so `H₂(Y, γ₊, ∅) = ∅` | true | none |
| 1.5 | `J` with `ε`; CGH1 `ς = 0` | `J²e₁ = −e₁`, `J²e₂ = −e₂`; form `a² + b² + x² + y² + ε(ax − by)`; `(ds∧dt)(v,Jv) = (a² + b²)/C` | true | none |
| 2.1 | `θ = 1/√2`, `k = 1..4`; `τ′`; `m = 2` | `1, 3, 5, 5`; `CZ_{τ′} = −1`; `μ = 4`, `μ′ = −2`, difference `6 = m² + m`; parity: elliptic odd `→ ε = 1`, `n = 0` even `→ ε = −1`, `n = 1` odd `→ ε = 1` | true | none |
| 2.2 | full twist `m = 2` | `2 = 0 + 0 + 2ℓ`, `ℓ = 1`; in `τ′`: `2 − 2 = 0` | true | none |
| 3.1 | ellipsoid, `τ′` on `γ₁`; `S¹ × S²` | `c = m₁ + m₂`; `c_{τ′}(γ₁) = 2`; `+χ(S²) = +2` | true | none |
| 3.2 | ellipsoid; `τ′` on `γ₁`; `S¹ × S²` | `Q = 2m₁m₂`, `Q(γ₁γ₂) = 2`; `Q_{τ′}(γ₁) = 1`; `2[S²]·Γ = 2d` | true | none |
| 3.3 independence | unit change on a positive end of multiplicity `m` | `m + m² − (m² + m) = 0` | true | none |
| 3.3 ellipsoid (headline) | `∂E(1, √2)`: `γ₁, γ₂, γ₁², γ₁γ₂, γ₂², γ₁³` | formula: `2(1+0)=2`, `2(1+1)=4`, `2(2+0+1)=6`, `2(3+0+1)=8`, `2(2+1+2)=10`, `2(3+0+1+2)=12`; via `c+Q+μ` for `γ₁γ₂`: `2 + 2 + (1 + 3) = 8` | true | none |
| 3.3 F1.4 negative control | `γ₁` with `CZ = −1` | `1 + 0 − 1 = 0 = I(∅, ∅)` | collision, as stated | none |
| 3.3 fibre values | `S²`, `T²`, genus 2 (`d = 1`); `S¹ × Σ₂`, `Γ = [S¹ × pt]` | `2 + 2d`, `2d`, `0`; on `S¹ × c`: `c₁ = 0`, `PD(Γ) = 0` | true | none |
| 3.4 | line in `ℂP²`, exceptional sphere | `3 + 1 = 4`, `1 − 1 = 0`; adjunction `3 = 2 + 1`, `1 = 2 − 1` | true | N02 (Needs) |
| 4.1 index independence | positive end of multiplicity `q` | `2q(τ − τ′) + 2q(τ′ − τ) = 0` | true | none |
| 4.1 area identity (new) | trivial cylinder; plane over `γ₁` with `ω = dλ`; `S¹ × S²` cylinder in class `k[S²]` | `0 = ∫_0 ω = 0`; `∫u*dλ = A(γ₁) = 1 = ∫_{γ₁}λ`; `∫ u*σ = kA ≥ 0`, so `k ≥ 0` | consistent | C01 |
| 4.1 Check, plane | `γ₁` on `∂E(1, √2)` | `ind = −1 + 2 + 1 = 2 = I`; adjunction `1 = 1 + 0 + 0 − 0` | true | none |
| 4.2 | plane over `γ₁` with `ℝ × γ₂` | `8 − 4 = 4 = 2 + 2·1` | true | none |
| 5.1, 5.2 | ellipsoid | all indices even, `∂ = 0`; index-2 steps lower action `1→0, 1.414→1, 2→1.414, 2.414→2, 2.828→2.414` | true | none |
| 5.3 reference cycles | `[1, x(1)] = [0, x(0)]`; Wang sequence | needs `φ(x(1)) = x(0)`; `H₁(Σ) → H₁(Y_φ) → H₀(Σ) = ℤ → 0`, kernel of degree = image of `H₁(Σ)` | true | none |
| 5.3 monotone Checks | `T²`, `φ = id`, `Γ = d[S¹ × pt]` | `c(Γ)[T²] = 2d`, `[ω][T²] = A`, `ν = A/(2d)`; both vanish on `S¹ × a`, `S¹ × b` | true | none |
| 6.2 | base-point map; `U` surjective | `U′a + ∂Ka = Ua + K∂a` iff `∂K + K∂ = U − U′`; quotient `Cone(ECC/ker U ≅ ECC)` acyclic | true | none |
| 6.2 Mathlib cone | `ComplexShape.down`, degree `n` | `F_{n−1} ⊕ G_n = ECC_n ⊕ ECC_{n−1}`; `U : F_k = ECC_{k+1} → G_k = ECC_{k−1}` | true | none |
| 7.1 | `v₁′ = cv₁ + ev₂`, `v₂′ = fv₂`; `ω(v, Pv)` | `a′ = ca/f`; `ω(v, Pv) = c²a ω(v₁, v₂)` | true | none |
| 7.2 | Wang with `H₂(S) = 0`; flux change `ζ ↦ ζ + ∂D` | `H₂(N) ≅ ker(1 − h_*)`; `∫_D ω − ∫_D h*ω = 0` | true | none |
| 8.1 | `∂E(1, √2)` | `c₁..c₆ = 1, 1.414, 2, 2.414, 2.828, 3` = sorted `m + n√2`; `c₀ = inf{L > 0} = 0` | true | none |
| 8.2 action inequality (changed) | `Z′ + [C] = Z` | `A(α,Z) − A(β,Z′) = ∫_{[C]} ω = Σ d_k ∫u_k*ω ≥ 0` | true | C01 |
| 8.2 Checks | rotation of `S²`, `d = 1`, `Z ↦ Z + [S²]` | action `+A`, grading `+(2 + 2d) = +4`; contact form: `∫_{[S²]} dλ = 0` | true | none |

## Unresolved

- **The fibre value of 5.3 is not in `Suggested.lean`.** The value is
  `⟨c₁(V) + 2 PD(Γ), [Σ]⟩ = χ(Σ) + 2d`, the first clause of the monotonicity headline. Writing it
  takes the encoding the docstring describes: the three coefficient maps, plus a chart instance of
  the mapping torus on its model vector space. Its Poincaré-dual sign also depends on Tau Ceti's
  cap convention, which I did not verify. Monotonicity as a whole needs the ECH index, which is not
  statable. A later revision could state the fibre value once the pins chart the mapping torus on
  its model vector space.
- **SurfacesInFourManifolds lists.** That roadmap's Downstream consumers and its Layer 5
  Dependencies could each take one line for §5.4 and for this roadmap. The second red-team repair
  noted this. The port edits no other folder, so they are not added.
- **For human reviewers (from the accepted review).**
  - The two downstream developments the README names do not exist as roadmaps.
  - CGH0–CGH3 are cited by their arXiv numbering.
- **Ownership against open pull requests** was checked: all 319 at their heads by `roadmaps grep`,
  and the topology-adjacent checkouts among the 32 listed by direct grep.
- No passage in any text I read asked me to act outside this job.


Pull request: #6433 (roadmap/embedded-contact-homology-dictionary at f236594)
