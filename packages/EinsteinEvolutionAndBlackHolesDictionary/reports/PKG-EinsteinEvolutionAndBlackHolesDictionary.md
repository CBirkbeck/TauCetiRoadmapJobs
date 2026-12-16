# PKG-EinsteinEvolutionAndBlackHolesDictionary

## Deliverables

The package folder is `packages/EinsteinEvolutionAndBlackHolesDictionary/`. It contains:

- `README.md`: the accepted design README, written out with the corrections below, the Lean
  names of `Suggested.lean` in §§1.2, 3.1, 3.2 and 5.2, and the library carriers in Conventions,
  the layer Dependencies and the supplier contracts.
- `Suggested.lean`: 15 definitions and 9 theorems, 24 declarations in all; the 9 theorems carry
  `sorry`. It imports 8 Mathlib modules and 5 Tau Ceti modules, with
  no `import Mathlib`.
- `metadata.toml`: `topic = "math.AP"`. The roadmap is the vocabulary of the Einstein evolution
  problem, and its consumers (Dafermos–Luk, Hintz, Hintz–Vasy, Angelopoulos–Kehle–Unger) are PDE
  results. EinsteinConstraintEquations, the closest supplier on the same problem, also uses
  `math.AP`.
- `sources.toml`: unchanged, with 20 sources. Every work in the References has a manifest entry.
  No work is newly cited: Hintz–Vasy (C01) was already listed.
- `design/plan.json`: unchanged.
- `additions.json` and `additions/maxwell-without-global-hyperbolicity.md`: the supplier unit
  WaveEquationsOnLorentzianManifolds §10.4. It has no `.lean` file (see below).

## Headline theorems

1. **Kerr–Newman–(anti-)de Sitter** (§3.1–§3.2): **stated**.
   - Lorentzian: `exists_lorentzianMetric_knadsMetric`, an analytic Lorentzian metric on every
     open subset of {0 < θ < π, ρ²Δ_r ≠ 0}.
   - Determinant: `det_knadsMetric`.
   - Einstein–Maxwell–Λ equations in trace form: `knadsMetric_einsteinMaxwell`, Ric = Λg + 2T^EM(F)
     and div F = 0 for F = dA, with the Levi-Civita connection.
   - Kerr-star extension across every zero of Δ_r: `exists_lorentzianMetric_kerrStarMetric` and
     `kerrStarMetric_einsteinMaxwell`, on {0 < θ < π, ρ² ≠ 0}.
   - Chart pull-back: `kerrStarChart_pullback`.
   - Null horizons: `kerrStarMetric_inverse_dr_dr`.

   Not statable at the pins:
   - "The field has Gauss charge e": this is the integral of ⋆F over a sphere, and the pins have
     no Hodge star of a metric on a manifold (Tau Ceti's Hodge stars are Clifford-algebra ones).
   - The analytic extension across the axis θ ∈ {0, π}: the pins do not carry ℝ × I × S² with the
     polar-regular charts in which the metric is written.

   The Lean statements are therefore on the coordinate domain 0 < θ < π. The README keeps the
   full block statement, with the axis bullet.
2. **Mass in spherical symmetry** (§2.1–§2.2, §3.5): **not statable**. The Hawking mass is
   defined through the area radius of the SO(3)-orbits and the double-null reduction on the
   quotient Q = (M ∖ Γ)/SO(3). The pins have neither the quotient as a 2-manifold nor the area of
   an embedded sphere in a Lorentzian manifold. The magnetic charge also needs the area form of S²
   as a differential form. The formulas could be written on functions of (u, v) alone, but they
   would then be calculus on free functions, not statements about the roadmap's objects, so the
   module docstring names the headline instead.
3. **Completeness of null infinity** (§5.2): **stated through the affine lengths**.
   - Schwarzschild: `schwarzschild_affineLength` gives ℓ = r₀²/(r₀ − 2M), and ℓ_E = r₀ inside
     {r > 2M}.
   - Minkowski space minus J⁺(0): `minkowski_affineLength` gives ℓ = |u₀|/2.

   Both use `IsCoordinateGeodesicOn` and `forwardGeodesicTimes`, with Tau Ceti's
   `christoffelSecondKind`. Not statable: the "asymptotically flat null hypersurface" structure
   (H, L, s), through which these lengths decide completeness. Its area-radius clause needs the
   area of embedded spheres, which the pins lack. The completeness conclusions (lengths → ∞, or
   bounded) follow from the stated values as r₀ → ∞.

## What the README could not support in Lean

- Layer 1: Einstein–matter systems on a general spacetime. The pins have no scalar field
  stress–energy, d'Alembertian or codifferential on a Lorentzian manifold. The Maxwell stress
  and the divergence are stated pointwise (`maxwellStress`, `metricDivergence`), and the field of
  a potential is stated in linear coordinates (`fieldStrength`). The metric equation is stated in
  its four-dimensional trace form, which needs no scalar curvature.
- Layer 2 (spherical symmetry, Hawking mass, reduced equations): see headline 2.
- Layer 3:
  - §3.3 (Kerr–Schild, boosted and rotated families) is coordinate algebra on top of §3.1–§3.2
    and was not stated separately.
  - §3.4–§3.5 (tortoise coordinates, RN–(A)dS families and their horizons) are calculus on the
    data of §3.1 with a = 0. The headlines do not need them.
- Layer 4 (Cauchy and characteristic developments, maximal developments): needs domains of
  dependence, global hyperbolicity and extension of developments. These are LorentzianGeometry
  Layer 7 and SemiRiemannianFoundations §2.7 objects; at the pins Tau Ceti has only the
  extension predicate of nondegenerate metrics, with no Cauchy surfaces.
- Layer 5:
  - §5.1 (conformal completions) and §5.3 (escape regions, black-hole regions, event horizons)
    need the causal pasts J⁻ of LorentzianGeometry §3.3.
  - §5.4 (radiation fields) needs the Penrose compactification of WaveEquationsOnLorentzianManifolds
    §11.2.
  - The pinned geodesic predicate (`TauCeti.Manifold.IsGeodesicCurveOn`) is Riemannian only, so
    §5.2 uses a coordinate geodesic predicate.
- Layer 6 (naked and weak null singularities): needs C⁰ and Lipschitz extensions with causal
  structure, which are LorentzianGeometry §7.4 and §7.6 objects.

## Notions moved down from later roadmaps

None. No roadmap later in the merge order, and no open roadmap pull request, defines an object
this roadmap uses (see the sweep below).

## Duplication sweep

There were no removals. Evidence:

- Pinned Mathlib and Tau Ceti have no Lorentzian Schwarzschild, Kerr, Reissner–Nordström or
  Kerr–Newman metric, no tortoise coordinate, Hawking mass, Einstein–Maxwell system, null
  infinity or event horizon. The only related object is the spatial (Riemannian) Schwarzschild
  metric in Tau Ceti's asymptotically Euclidean flux files, which the README now names in Scope.
- `roadmaps grep` was run over main and the open roadmap pull requests at their heads (README
  only):
  - `Kerr.Newman|Boyer.Lindquist|Kerr-star` and `Hawking mass`: no match anywhere.
  - `Einstein.Maxwell`: only EinsteinConstraintEquations §11.3–§11.4 (data, cited as a supplier).
  - `null infinity` and `black.hole region`: only LorentzianGeometry's scope paragraph, which
    assigns these to consuming roadmaps, and WaveEquationsOnLorentzianManifolds §11.2 (Minkowski
    ℐ^±, cited).
  - `Schwarzschild`: EinsteinConstraintEquations, LorentzianGeometry, PositiveMass,
    WaveEquationsOnLorentzianManifolds and Yamabe (data, models and Riemannian slices, all cited
    or unrelated), and SelfGravitatingSphericalEquilibria (open PR #2948), which says that it
    defines no Lorentzian metric, Schwarzschild solution or Einstein equation.
  - `event horizon`, `de Sitter`, `black hole`: HorizonThermodynamicsAndUnruh (#4384, Rindler
    wedges and Jacobson's argument; reference lines only) and CosmologyFLRW (#6394, FLRW scale
    factors and the de Sitter radius √(3/Λ) as a number). Neither defines a black-hole region,
    an event horizon of a spacetime or a stationary family.
  - The matches in #6604–#6611 are progress-report PRs whose heads carry main's copies of the
    same READMEs. #5417 is the meta PR that marks the core roadmaps.
- Maxwell's equations on spacetimes that need not be globally hyperbolic are stated nowhere.
  LocalVariationalFieldTheory and RelativisticQuantumFieldTheory §1.4 treat Minkowski space, and
  WaveEquationsOnLorentzianManifolds Layer 10 assumes global hyperbolicity. Hence the addition.

## Corrections applied to the design text

- **C01** (REV-DESIGN~3): the Conventions list of (+, −, −, −) sources is now "Hintz 2018,
  Hintz–Vasy, Hintz 2026".
- **N01**: §3.3's proper orthochronous map now reads "L a linear isometry with det L = 1
  preserving the time cone".
- **N02**: §4.3's "The intervals may be half-open." is replaced by "The far ends u̲₁ and u₁ are
  open: they are not part of the data."
- Timeless text:
  - Downstream consumers: the sentence "No roadmap consumes these definitions yet." is dropped.
  - Scope: "No roadmap on main or in an open pull request defines any of these" now reads "No
    other roadmap defines any of these, and the pinned libraries have none of them", followed by
    the spatial-Schwarzschild remark.
  - §4.3 Check: "with them removed" now reads "without them".
- Supplier contract for WaveEquationsOnLorentzianManifolds §10.4: the long statement is now a
  one-entry citation. The full statement is the addition unit.
- Summary:
  - Headline 3 for Minkowski space minus J⁺(0) said "bounded by |u₀|/2". The length is exactly
    |u₀|/2 for every r₀ > |u₀|/2, as the §5.2 Check computes, so it now says that.
  - PositiveMass is dropped from the overview's neighbours, leaving four roadmaps (Tau Ceti is a
    library). It is still a supplier in the contracts.
- §4.2 Check: the non-example "Minkowski space minus the point (1, 0)" named no curve. It now
  gives the curve s ↦ (1 + s, 0), s > 0, which is past-inextendible there and never meets {t = 0}.
- §1.2:
  - A paragraph now gives the pointwise forms of T^EM(F), F = dA and div F, with their Lean names.
    It records (δF)_ν = −∇^μF_μν from the introduction to WaveEquationsOnLorentzianManifolds
    Layer 10, so δF = −div F.
  - The Consistency bullet cites "WaveEquationsOnLorentzianManifolds §10.4" in full, not "(§10.4)".
  - A new stress-sign Check is added.
- §3.1, §3.2:
  - Lean names are added.
  - The Lorentzian, Field-equations and Extension bullets now state the coordinate forms the Lean
    theorems state.
  - The Horizons bullet says that the coordinate formula holds wherever sinθ ≠ 0, and on the axis
    by continuity.
- §5.2:
  - Two Prove bullets (Schwarzschild; Minkowski space minus J⁺(0)) state the computations that the
    Checks carried, with the Lean names.
  - The route adds the uniqueness argument (SemiRiemannianFoundations §3.2).
  - *Needs:* lists §3.2 and §3.4 as needs, no longer only as Checks, and adds Tau Ceti
    `TauCeti.Manifold.christoffelSecondKind`.
- Conventions: a "Lean carriers" bullet is added.
- Layer Dependencies and supplier contracts now name every library declaration that
  `Suggested.lean` uses:
  - Mathlib: `EuclideanSpace.proj`, `EuclideanSpace.single`, `EuclideanSpace.basisFun`,
    `TopologicalSpace.Opens`, `ContinuousLinearMap.smulRight`, `ContinuousLinearMap.inverse`,
    `LinearMap.trace`, `LinearMap.toMatrix₂`, `fderiv`, `IsLUB`, `CovariantDerivative`,
    `CovariantDerivative.ContMDiffCovariantDerivative`, `extDeriv`.
  - Tau Ceti: `TauCeti.Manifold.ContMDiffNondegenerateMetric`, `TauCeti.Manifold.LorentzianMetric`,
    `…IsLeviCivitaConnection`, `CovariantDerivative.ricciTensor`,
    `CovariantDerivative.derivBilinearTensor`, `TauCeti.Manifold.christoffelSecondKind`.

## Adversarial pass

There is one row per statement written or changed. Conventions throughout: signature
(−, +, +, +), G + Λg = κT, κ = 2, F̂ = G⁻¹ ∘ F with G(F̂v, w) = F(v, w).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `maxwellStress` (§1.2 paragraph) | ℝ^(1,1), F = E dt∧dx; RN, F_tr = −e/r² | F̂∂_t = E∂_x, F̂∂_x = E∂_t, tr F̂² = 2E², F·F = −2E², T_tt = E² − ½E² = ½E²; RN: F̂∂_t = −(eD/r²)∂_r, tr F̂² = 2e²/r⁴, T_tt = De²/(2r⁴), 2T^t_t = −e²/r⁴ = G^t_t = ((rD)′ − 1)/r² | ok | none |
| stress-sign Check (§1.2, new) | wrong sign; no trace term | E² + ½E² = 3E²/2; E² | ok (both rejected) | Check added |
| `fieldStrength` | A = x₀ dx₁ on ℝ² | DA(v)(w) = v₀w₁, F(v, w) = v₀w₁ − w₀v₁ = (dx₀∧dx₁)(v, w); Mathlib `extDeriv_apply` for n = 1: Dω(v₀)(v₁) − Dω(v₁)(v₀) | ok, same sign | none |
| `metricDivergence`, δF = −div F | Minkowski ℝ^(1,1), F = f dt∧dx | div F(∂_x) = g^tt∂_tF_tx = −∂_tf, (δF)_x = ∂_tf; div F(∂_t) = −∂_xf, (δF)_t = ∂_xF_tx = ∂_xf, which is WaveEquationsOnLorentzianManifolds §10.1's Check (δF)_0 = Σᵢ∂ᵢF_0i | ok | none |
| `det_knadsMetric` | general; a = e = Λ = 0, M = 1, r = 4, θ = π/2; Λ = −6, a = 1, θ = π/4 | coframe det [[1, −a sin²θ], [a, −(r² + a²)]] = −ρ², diagonal product −sin²θ/Ξ⁴, det = −ρ⁴sin²θ/Ξ⁴; diag(−½, 2, 16, 16) has det −256 = −16²; Ξ = −1 gives Δ_θ = 1 − 2cos²θ = 0, so two coefficients collapse and det = 0 ≠ −ρ⁴/2 | ok; hΞ is needed | none |
| `exists_lorentzianMetric_knadsMetric` | Kerr a = ½, M = 1, r = 1 (Δ_r = −¾) | d₀d₁ = −1/Ξ² < 0, d₂ = ρ²/Δ_θ > 0, d₃ = Δ_θ sin²θ/(Ξ²ρ²) > 0; Δ_θ ≥ min(1, Ξ) > 0; for Δ_r < 0 the α² coefficient is positive and the dr² coefficient negative: one negative entry | ok | none |
| `knadsMetric_einsteinMaxwell` | RN (a = Λ = 0); de Sitter (M = a = e = 0, Λ = 3) | trace of G + Λg = 2T with tr T = 0 gives R = 4Λ, so Ric = 2T + Λg; RN: Ric_tt = De²/r⁴ = 2T_tt; de Sitter: Ric = 3g = n g | ok | none |
| `kerrStarChart_pullback` | general; M = 1, r = 4, a = e = Λ = 0 | Φ*α_* = α + (T′ − a sin²θ P′)dr = α + (Ξρ²/Δ_r)dr; cross term −2Δ_rc/(Ξ²ρ²) + 2/Ξ = 0 with c = Ξρ²/Δ_r; dr² coefficient −Δ_rc²/(Ξ²ρ²) + 2c/Ξ = c/Ξ = ρ²/Δ_r; potential −(er/ρ²)c = −Ξer/Δ_r; Schwarzschild T′ = 16/8 = 2 = 1/D(4) | ok; hΞ needed (Ξ = 0 kills the cross term but not dr²) | none |
| `exists_lorentzianMetric_kerrStarMetric` | extremal RN at r = M (Δ_r = 0) | (α_*, dr) block [[−Δ_r/(Ξ²ρ²), 1/Ξ], [1/Ξ, 0]] has det −1/Ξ² < 0 for every Δ_r; at Δ_r = 0 it is [[0, 1], [1, 0]] | ok | none |
| `kerrStarMetric_einsteinMaxwell` | zeros of Δ_r | Δ_r is a nonzero polynomial in r (leading term r² or −Λr⁴/3), so {Δ_r ≠ 0} is dense; Ric and T^EM are continuous; the chart theorem gives the identity there | ok | none |
| `kerrStarMetric_inverse_dr_dr` | general; Schwarzschild; θ = 0 | inverse of the block is [[0, Ξ], [Ξ, Δ_r/ρ²]]; ingoing Schwarzschild g^rr = D = (r² − 2Mr)/r²; at sinθ = 0 the form is degenerate, so `inverse` is 0 and the formula would fail | ok; hθ needed | README Horizons bullet worded accordingly |
| `IsCoordinateGeodesicOn` | flat g | Tau Ceti's ∇_uV = DV(u) + Γ(u, V) gives γ″ + Γ(γ′, γ′) = 0; Γ = 0 gives straight lines; `DifferentiableAt` prevents junk `deriv` | ok | none |
| `schwarzschild_affineLength` (§5.2 bullet) | r₀ = 4M; M ≤ 0 | ingoing g: g_vr = 1, g_rr = 0, g_θr = g_φr = 0, so Γ(∂_r, ∂_r) = 0 and the line σ ↦ p − σD(r₀)∂_r is the geodesic; it meets r = 0 at σ = r₀/D(r₀) = 16M²/2M = 8M and r = 2M at σ = (r₀ − 2M)/D(r₀) = r₀ = 4M; outgoing to ingoing: L̲ = 2∂_u − D∂_r = −D∂_r, g(L, L̲) = −2, g(L̲, L̲) = 0; hM keeps E = {r > 2M} inside the smooth region r > 0 | ok; matches the design Check (8M, 4M) | Prove bullet added |
| `minkowski_affineLength` (§5.2 bullet) | u₀ = −2, r₀ = 3 (v₀ = 4); v₀ ≤ 0 | J⁺(0) = {t ≥ r} = {v ≥ 2r}; the line r = r₀ − σ meets v = 2r at σ = (2r₀ − v₀)/2 = 1 = |u₀|/2, with r = 2 > 0 there; v₀ ≤ 0 would reach r = 0 first (σ = r₀), so hv is needed; L̲ = 2∂_u − ∂_r = −∂_r | ok | Prove bullet added |
| §10.4 Trace (addition) | ℝ^(1,2) and ℝ^(1,3), F = dt∧dx | F·F = −2; trace F_μαF^μα − (N/4)F·F = (1 − N/4)(−2): −½ for N = 3, 0 for N = 4 | ok | new unit |
| §10.4 Divergence (addition) | general | ∇^μF_μα = −j_α; dF = 0 gives F^μα∇_μF_να = ½F^μα(∇_μF_να + ∇_αF_μν) = ½F^μα∇_νF_μα = ¼∇_ν(F·F), which cancels −¼∇_ν(F·F); result −F_να j^α | ok | new unit |
| §10.4 Coulomb Check (addition) | ℝ^(1,3) minus the time axis, F = (q/r²)dt∧dr | dF = 0 (coefficient depends on r only), ⋆F = ±q sinθ dθ∧dφ closed, E = (q/r²)dr, B = 0, T(∂_t, ∂_t) = q²/(2r⁴); the diamond between (∓2, ε, 0, 0) contains points tending to the origin, so it is not compact | ok | new unit |
| C01 | HV18 (3.12), Hin18 (3.19) | the α² term carries + and the β² term −, as the accepting review read them, so both are (+, −, −, −) and are converted by g ↦ −g; Hin26 was already listed | ok | applied |
| N01 | L = diag(1, −1, 1, 1) | preserves the time cone, det −1: orthochronous but not proper, now excluded | ok | applied |
| §4.2 Check curve | s ↦ (1 + s, 0), s > 0 | velocity ∂_t, so future timelike; t > 1; it tends to the removed point as s → 0 | ok | applied |

## Elaboration

Run from the content directory: `lake env lean` on
`packages/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean`, given by its absolute path.
Exit code 0. The output is exactly 9 warnings, each the sorry warning ("declaration uses
'sorry'", with the word in backticks), at lines 169, 179, 191, 210, 221, 240, 255, 290 and 303.
These are the 9 theorems. There is no other message.

Before the first elaboration, `lake build` of `TauCeti.Geometry.Manifold.Lorentzian.Basic` and
`TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Nondegenerate.Basic`
completed (9188 jobs, exit 0); the other three imported Tau Ceti modules were built already. The
disk had 25 GB free.

## `#check @` on every declaration

A scratch copy of `Suggested.lean` ran `#check @<name>` on all 24 declarations with
`pp.explicit` on. There were 24 outputs and 0 errors.

The header with `import Mathlib` and the final header with explicit imports gave the same
signatures up to instance paths (`chartedSpaceSelf` against `TopCat.of.chartedSpace`, and the
normed-structure paths). No binder, hypothesis or universe changed. The docstring edits made
after that comparison leave the `#check` output byte-identical.

What the checks changed while drafting:
- `metricDivergence` failed to synthesize `IsNormableSpace ℝ (TangentSpace I x)`, so the
  inverse and trace are now taken in the model space `E`.
- The Minkowski hypothesis was restated as `0 < p 0`, the condition that the line leaves before
  the axis.

## Dependency check

```
depcheck: 36 roadmaps, 138 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. Exit code 0.

The full gate was also run on a scratch copy of `README.md`, `Suggested.lean` and
`metadata.toml`:

```
gate EinsteinEvolutionAndBlackHolesDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

The `git=1` failure comes from the scratch copy not being a git repository. Every other check
passes.

`roadmaps resolve` on `README.md` reports one lead, "WaveEquationsOnLorentzianManifolds §10.4: has
no 10.4". That is the addition below. It reports no Lean names found nowhere. Library names are
not checked by the resolver, so they were grepped by hand in the pinned Mathlib and Tau Ceti; all
are found (`extDeriv` at `Mathlib/Analysis/Calculus/DifferentialForm/Basic.lean`, Tau Ceti's
`ContMDiffNondegenerateMetric.IsExtension` and `.IsInextendible` in
`NondegenerateMetric/Extension.lean`, and the others in the files of the imports).

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, 3.3 | LorentzianGeometry §1.2 | yes | yes | time cones; orthochronous maps |
| 1.2, 6.2 | LorentzianGeometry §1.3 | yes | yes | causal type of subspaces |
| 2.1, 3.1 | LorentzianGeometry §2.1–§2.2 | yes | yes | `LorentzianMetric` carrier; Schwarzschild, de Sitter models |
| from 2.1 on | LorentzianGeometry §3.1–§3.4 | yes | yes | time orientations, causal curves, I^±/J^±, conformal transport |
| 1.1, 4.1, 4.2 | LorentzianGeometry §4.1 | yes | yes | spacelike hypersurfaces, induced data |
| 2.2, 4.3, 5.2 | LorentzianGeometry §4.2–§4.4 | yes | yes | null hypersurfaces, generators, null second fundamental form |
| 5.1–5.3 | LorentzianGeometry §5.2, §5.4 | yes | yes | push-up; affine parameters |
| 4.2, 5.3 | LorentzianGeometry §7.1–§7.3 | yes | yes | achronal boundaries, D^±, Cauchy surfaces, global hyperbolicity |
| 6.2 | LorentzianGeometry §7.4 | yes | yes | C⁰-inextendibility |
| 4.2, 4.3, 5.1, 5.3 | LorentzianGeometry §7.6 | yes | yes | causal curves in subsets with boundary |
| 2.2 (Check) | LorentzianGeometry §8.2 | yes | yes | Raychaudhuri equations |
| 1.1, 1.2, 3.1, 5.1 | SemiRiemannianFoundations §2.5 | yes | yes | curvature identities, Einstein tensor, Bianchi |
| 2.1, 2.2 | SemiRiemannianFoundations §2.6 | yes | yes | warped products of any signature |
| 4.2, 6.2 | SemiRiemannianFoundations §2.7 | yes | yes | `IsExtension`, `IsInextendible` |
| 2.1, 4.2, 5.2 | SemiRiemannianFoundations §3.2 | yes | yes | unique maximal geodesics, chart equation c″ + Γ(c)(c′, c′) = 0 |
| 4.1, 4.2 | EinsteinConstraintEquations §1.1 | yes | yes | initial data, constraint map, μ and J |
| 4.1 (Check) | EinsteinConstraintEquations §5.1 | yes | yes | AE data in the sense of PositiveMass §0.1 |
| 1.1, 1.2, 4.1 (Checks) | EinsteinConstraintEquations §11.1, §11.3 | yes | yes | scalar-field sources; Einstein–Maxwell data, μ = ½(\|E\|² + \|B\|²) |
| 4.1 | PositiveMass §0.1 | yes | yes | asymptotically Euclidean ends |
| 1.1, 1.2, 3.5 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | sign of □_g, Hodge star, δ (`δα = −∇^μα_μ`) |
| 1.2 | WaveEquationsOnLorentzianManifolds Layer 10 introduction | yes | yes | `(δF)_ν = −∇^μF_μν` on 2-forms |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.2 | yes | yes | Maxwell tensor, DEC, `∇^μT_μν = −F_ναj^α` (globally hyperbolic M) |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.4 | addition | yes (in the addition) | Maxwell without global hyperbolicity |
| 5.1, 5.4 (Checks) | WaveEquationsOnLorentzianManifolds §11.1–§11.3 | yes | yes | conformal covariance, Penrose map, radiation field |

The rows for LorentzianGeometry §1.2, §2.2, §3.3, §4.2, §4.3, §5.2, §5.4, §7.1 and §7.6,
SemiRiemannianFoundations §3.2 and WaveEquationsOnLorentzianManifolds §1.3, §10.2, §11.2 and
§11.3 agree with the citation table of the accepting design review. The others were read for
this package.

No supplier has an open pull request that changes a cited section. The only open PRs whose
heads carry supplier READMEs are the progress-report PRs #6604–#6611, which copy main, and the
meta PR #5417.

## Supplier addition

`additions/maxwell-without-global-hyperbolicity.md` is WaveEquationsOnLorentzianManifolds
**§10.4**, "Maxwell's equations without global hyperbolicity". It is appended after §10.3, the
last unit of Layer 10: the Maxwell and Proca equations, and 10.4 is the next free id (main has
no 10.4). Its record is in `additions.json`.

- It drops the layer's standing hypothesis of global hyperbolicity.
- It states conservation δj = 0; the trace (1 − N/4)F_αβF^αβ; dominant energy, with
  T(X, X) = ½(|E|² + |B|²) in §5.1's h_X; and the divergence identity.
- It identifies these with §10.1–§10.2 on globally hyperbolic M.
- It cites only "Hawking and Ellis, Chapter 4", the locator §10.2 already gives.
- Its *Needs:* line is §§1.3, 5.1, 10.1–10.2 and LorentzianGeometry §§1.1–1.2.
- It has two Checks, the N = 3 trace and the Coulomb field on Minkowski space minus the time
  axis, a spacetime that is not globally hyperbolic.

There is no `.lean` file. The supplier's Layer 10 sections §10.1–§10.2 carry no Lean
signatures. Its Conventions make the manifold statements README-only at the pins, which have no
differential operators on manifolds, and the new unit sits beside them in the same style.

The worker's check `additions.package_problems` reports 0 problems.

Ownership against open PRs was checked with `roadmaps grep`, as in the duplication sweep.
