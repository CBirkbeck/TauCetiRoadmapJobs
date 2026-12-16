# PORT-EinsteinEvolutionAndBlackHolesDictionary

- **Branch:** `roadmap/einstein-evolution-and-black-holes-dictionary`
- **Head commit:** `7c2638033490f638fef7e64e6e0f8c9db957be97`, "EinsteinEvolutionAndBlackHolesDictionary: roadmap
  (README, Suggested.lean, metadata)". It sits on `236e20a`, the commit that applies the package's one supplier
  addition (WaveEquationsOnLorentzianManifolds §10.4, "Maxwell's equations without global hyperbolicity", at the
  end of its Layer 10).
- **Folder:** `TauCetiRoadmap/EinsteinEvolutionAndBlackHolesDictionary/` (`README.md`, `Suggested.lean`,
  `metadata.toml`). The port changes nothing outside this folder.

## Build

`lake build TauCetiRoadmap.EinsteinEvolutionAndBlackHolesDictionary.Suggested` (run on the head commit):

    warning: TauCetiRoadmap/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean:153:8: declaration uses `sorry`
    warning: TauCetiRoadmap/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean:241:8: declaration uses `sorry`
    warning: TauCetiRoadmap/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean:251:8: declaration uses `sorry`
    warning: TauCetiRoadmap/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean:263:8: declaration uses `sorry`
    warning: TauCetiRoadmap/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean:282:8: declaration uses `sorry`
    warning: TauCetiRoadmap/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean:293:8: declaration uses `sorry`
    warning: TauCetiRoadmap/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean:312:8: declaration uses `sorry`
    warning: TauCetiRoadmap/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean:327:8: declaration uses `sorry`
    warning: TauCetiRoadmap/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean:362:8: declaration uses `sorry`
    warning: TauCetiRoadmap/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean:375:8: declaration uses `sorry`
    Build completed successfully (9304 jobs).

Warning count: 10, all "declaration uses `sorry`": one for each of the ten theorems. There are no other warnings
and no errors.

## Gate

    gate EinsteinEvolutionAndBlackHolesDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

(Before the commit, the gate failed only on `dirty=3`, the three uncommitted files.)

## Dependency check

    depcheck: 37 roadmaps, 143 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. In the merge order the roadmap follows PositiveMass, the last of its
suppliers.

## Draft pull request body

This roadmap is a dictionary of the objects that current research on the Einstein evolution problem and on
black holes uses to state its theorems. Each object is defined at the generality those theorems need, and
computed Checks fix every sign and normalisation. The objects are:

- the Einstein–scalar field system with a potential, and the Einstein–Maxwell–scalar system with a cosmological
  constant;
- spherically symmetric spacetimes, with the area radius, the Hawking mass and its renormalisations, and the
  reduced equations in double-null gauge;
- the Kerr–Newman–(anti-)de Sitter family in Boyer–Lindquist and Kerr-star form, the Kerr–Schild, boosted and
  rotated Kerr families, the Reissner–Nordström–(anti-)de Sitter family and tortoise coordinates;
- Einstein–matter initial data, and globally hyperbolic, future and maximal developments, with their
  characteristic analogues and the reduced domain of a spherically symmetric characteristic problem;
- conformal completions and null infinity, the affine criterion for completeness of null infinity, escape
  regions, black-hole regions, event horizons and radiation fields;
- naked and weak null singularities.

Three statements show what the definitions say:

1. For Ξ = 1 + Λa²/3 > 0 the Kerr–Newman–(A)dS metric is Lorentzian with determinant −ρ⁴sin²θ/Ξ⁴ and solves
   the Einstein–Maxwell equations with cosmological constant Λ. Its field has Gauss charge e, and its Kerr-star
   form extends analytically across every zero of Δ_r, with each such level set of r null.
2. For a spherically symmetric Einstein–Maxwell–Λ solution with charges (e, p), the renormalised mass
   m + κ(e² + p²)/(4r) − Λr³/6 is locally constant.
3. Along the outgoing cones of Schwarzschild the ingoing null geodesics have affine length r₀²/(r₀ − 2M), so
   null infinity is complete. In Minkowski space minus J⁺(0) the length is |u₀|/2, so null infinity is
   incomplete there.

Papers in this area state their results through these notions, but in conventions that differ from paper to
paper. Tau Ceti has none of the notions beyond the Lorentzian carrier and the Schwarzschild model. The roadmap
proves no existence, stability or censorship theorem; it supplies the vocabulary in which such theorems are
stated. It builds on:

- Tau Ceti's Lorentzian metrics, Levi-Civita connections and Ricci tensor;
- LorentzianGeometry: causal theory, null hypersurfaces and domains of dependence, including domains of
  dependence in subsets;
- SemiRiemannianFoundations: curvature identities, warped products, geodesics and extensions;
- EinsteinConstraintEquations: initial data sets and the constraint map;
- PositiveMass: asymptotically Euclidean ends;
- WaveEquationsOnLorentzianManifolds: the Klein–Gordon operator, the Hodge star and the Minkowski
  compactification, and, through its new §10.4, Maxwell's equations and stress tensor on spacetimes that need
  not be globally hyperbolic.

## Roadmaps this one depends on that are still pull requests

None. Every supplier is on main: LorentzianGeometry, SemiRiemannianFoundations, EinsteinConstraintEquations,
PositiveMass and WaveEquationsOnLorentzianManifolds. WaveEquationsOnLorentzianManifolds §10.4, which the roadmap
cites, is this branch's own supplier addition (commit `236e20a`).

The citation tool flags this one lead, "WaveEquationsOnLorentzianManifolds §10.4", because it checks the ids
against main. The section exists in this branch at `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/README.md`,
"### 10.4 Maxwell's equations without global hyperbolicity". The overlaps check found no open pull request that
changes this roadmap or drops an id it cites.

## What moved from the Lean to the README

Nothing moved out, and one headline was added.

The package's `Suggested.lean` already had the required form:

- 15 definitions with real bodies, each one a coordinate expression or carrier needed by a headline;
- 9 headline theorems;
- no sorry'd data, no `set_option`, no `example` and no padding (the review's one-tactic probe had already
  failed on all nine theorems).

All of it is kept as it was, apart from the docstring corrections listed below.

**Added: a headline the package judged not statable.** The renormalised mass of spherically symmetric
Einstein–Maxwell–Λ solutions is locally constant (README §2.2, summary statement 2). The package's docstring
said that spherical symmetry needs an SO(3) orbit space and stopped there. In spherical double-null coordinates,
however, the statement uses only carriers at the pins. Four definitions make it statable, each with a real body:

- `hawkingMass`: m = (r/2)(1 − g⁻¹(dr, dr)), through `ContinuousLinearMap.inverse` and `fderiv`;
- `renormalisedMass`: ϖ_Λ = m + κ(e² + p²)/(4r) − Λr³/6;
- `sphericalDoubleNullMetric`: −Ω² du dv + r²(dθ² + sin²θ dφ²) on `EuclideanSpace ℝ (Fin 4)`;
- `sphericalMaxwellField`: the dyonic field −(Ω²e/(2r²)) du ∧ dv + p sinθ dθ ∧ dφ.

The theorem is `hasFDerivAt_renormalisedMass`. Its setting is:

- an open `U ⊆ ℝ⁴` on which 0 < θ < π, Ω² > 0 and r > 0;
- a Tau Ceti `ContMDiffNondegenerateMetric` on `U` that equals `sphericalDoubleNullMetric Ω2 r` there;
- a Levi-Civita connection of it;
- the Einstein–Maxwell equations in the trace form of README §1.2,
  `cov.ricciTensor = Λ g + κ maxwellStress g (sphericalMaxwellField …)`.

Its conclusion is that ϖ_Λ has derivative 0 at every point of `U`, so ϖ_Λ is locally constant. Smoothness of Ω²
and r is not assumed separately, because it follows from the smoothness of the metric. The README §2.2 now states
this corollary of the mass equations with the same hypotheses, for every real κ, and names the four definitions
and the theorem. The file now has 20 definitions and 10 theorems.

**Docstring corrections.**

- The package's docstring said that the pins have no Hodge star of a metric on a manifold, so the Gauss charge
  is not statable. That is wrong as stated: Mathlib has `exteriorPower.hodgeStar` (one module) and Tau Ceti has
  `TauCeti.formHodgeStarCLE` (Riemannian). The docstring now says that the missing carrier is a Hodge star of a
  *Lorentzian* metric on a manifold.
- The reason that the asymptotically flat null hypersurface predicate is not statable is narrowed. Tau Ceti has
  `inducedRiemannianMetric`, but only for immersions into inner product spaces, so the precise gap is that the
  pins induce no metric on a spacelike submanifold of a Lorentzian manifold.
- Headline 2 now names the new statement, and says that only the SO(3)-action definition of spherical symmetry
  is not statable, since the pins give no orbit space of such an action a manifold structure.

**Imports.** These are specific modules: eight from Mathlib and five from `TauCeti.*` (Lorentzian basics,
nondegenerate Levi-Civita, Ricci, bilinear tensors, Christoffel symbols). There is no bare `import Mathlib`, and
every module exists at the pins, as the build confirms.

**Binders.** I appended `#check @…` for all 29 declarations of the file plus the pinned carriers they use, built
the module, read the elaborated types, and restored the file. No section `variable` was lost from any `def` or
`theorem`. Every hypothesis of `hasFDerivAt_renormalisedMass` is in its own signature:

- `U`;
- the open-set conditions `hU`;
- `g` with `hg`;
- `cov` with its `ContMDiffCovariantDerivative cov ∞` instance;
- `hcov : g.IsLeviCivitaConnection cov`;
- `hEM`.

The `#check @` output, with the namespace prefix `TauCetiRoadmap.EinsteinEvolutionAndBlackHolesDictionary.`
removed from the roadmap's own names:

    @hasFDerivAt_renormalisedMass : ∀ {κ Λ e p : ℝ}
      {Ω2 r : ℝ → ℝ → ℝ} (U : TopologicalSpace.Opens (EuclideanSpace ℝ (Fin 4))),
      (∀ x ∈ U, 0 < x.ofLp 2 ∧ x.ofLp 2 < π ∧ 0 < Ω2 (x.ofLp 0) (x.ofLp 1) ∧ 0 < r (x.ofLp 0) (x.ofLp 1)) →
        ∀ (g : TauCeti.Manifold.ContMDiffNondegenerateMetric),
          (∀ (x : ↥U),
              (g.toContMDiffSection ∞) x =
                sphericalDoubleNullMetric Ω2 r ↑x) →
            ∀ (cov : CovariantDerivative (𝓡 4) (EuclideanSpace ℝ (Fin 4)) (TangentSpace (𝓡 4)))
              [inst : cov.ContMDiffCovariantDerivative ∞],
              g.IsLeviCivitaConnection cov →
                (∀ (y : ↥U) (v w : TangentSpace (𝓡 4) y),
                    ((cov.ricciTensor y) v) w =
                      Λ * (((g.toContMDiffSection ∞) y) v) w +
                        κ *
                          maxwellStress ((g.toContMDiffSection ∞) y)
                            (sphericalMaxwellField Ω2 r e p ↑y) v
                            w) →
                  ∀ (x : ↥U),
                    HasFDerivAt
                      (renormalisedMass κ Λ e p
                        (sphericalDoubleNullMetric Ω2 r) fun y =>
                        r (y.ofLp 0) (y.ofLp 1))
                      0 ↑x

The nine package theorems elaborate with their `0 < knadsXi a Λ` and chart hypotheses, exactly as the README
states them.

## Supplier replacements and duplication removals

None removed. I swept by mathematical object, against every roadmap on main and the open roadmap pull requests
(`roadmaps grep`, `roadmaps overlaps`) and against the pinned Mathlib and Tau Ceti. The search terms were:
Reissner–Nordström, Kerr, Kerr–Schild, Hawking mass, renormalised mass, tortoise, null infinity, conformal
completion, event horizon, black hole, maximal development, naked singularity, weak null singularity,
Einstein–scalar, Einstein–Maxwell, double null, spherically symmetric, radiation field, characteristic data and
Schwarzschild. No other roadmap defines any of these objects:

- LorentzianGeometry defers matter models, maximal developments, null infinity, black-hole regions and families
  beyond Schwarzschild to its consumers.
- EinsteinConstraintEquations treats data only.
- The open pull requests that are closest in vocabulary define other objects: HorizonThermodynamicsAndUnruh
  (horizon thermodynamics), SelfGravitatingSphericalEquilibria (static fluid balls), CosmologyFLRW (FLRW models)
  and DifferentialGeometry.

At the pins, Tau Ceti has the Schwarzschild metric only as a Riemannian spatial metric, in its asymptotically
Euclidean flux. It has no Kerr, Reissner–Nordström, Hawking mass, null infinity or Einstein tensor carriers.

Two carriers are kept beside Riemannian notions of the pinned Tau Ceti. Each now has a one-clause note under
"Scope and ownership":

- `metricDivergence` contracts through the inverse of a nondegenerate metric, while Tau Ceti's
  `CovariantDerivative.divergenceBilinearTensor` contracts through a Riemannian bundle metric.
- `IsCoordinateGeodesicOn` is the geodesic equation in linear coordinates, while
  `TauCeti.Manifold.IsGeodesicCurveOn` is the predicate for a Riemannian metric. The note cites
  SemiRiemannianFoundations §3.2 for semi-Riemannian geodesics on manifolds.

Neither Tau Ceti notion applies to a Lorentzian metric.

## Review remarks applied, and fixes on the upstream reading

Review corrections and notes:

- **C01 (§5.1).** The two locators did not state the definition of a conformal completion. The definition is
  now "Penrose's notion". Dafermos–Rodnianski §2.5 and Hintz 2026 (the paragraph after Theorem 3.4) are cited
  where they belong: as the sources that describe the black-hole region through the causal past of the future
  conformal boundary (form (a) of §5.3).
- **C02 (§4.3).** "Compare Angelopoulos–Kehle–Unger Remark 3.1" is replaced by the actual reason, "since every
  reduced development lies in R", plus the correct pointer: AKU §2.2 write the exterior in this double-null form.
- **C03 (§2.2).** Dafermos 2005 §1.2 (1)–(2) are now cited for (R1)–(R2) only. Its (3)–(4) are cited as
  "compare", at the mass equations.
- **N01.** Already resolved in the package: Chruściel–Delay is cited in §3.3 and Chruściel–Lopes Costa–Heusler in
  §5.3.
- **N02.** "Choquet-Bruhat–Geroch" in §4.2 now reads "in the form of Sbierski 2016 Theorem 2.8". The Christodoulou
  attributions already pointed to Dafermos 2005 §5.4 and Kommemi 2013.

My own fixes on the upstream reading:

- **Summary statement 2** said "the renormalised mass … is constant" for the Einstein–Maxwell system with Λ. This
  omitted the hypotheses: no scalar field (with φ ≠ 0 the mass equations have the source terms of §2.2), a
  spherically symmetric solution with charges (e, p), and *local* constancy. The statement now carries them, and
  §2.2 makes the same statement with the same hypotheses.
- **§5.4 Minkowski Check.** "The two radiation fields differ by (1 + q₀²)^(−(n−1)/4)" did not say in which
  direction. It now reads "the radiation field for 1/r is (1 + q₀²)^(−(n−1)/4) times the one for Ω_P". I
  recomputed this against WaveEquationsOnLorentzianManifolds §11.3; the computation is in the table below.
- **Conventions and §1.2.** The (u, v, θ, φ) coordinates are added to the Lean-carrier bullet, and §1.2 names
  `sphericalMaxwellField` with the orientation vol_(S²) = sinθ dθ ∧ dφ.
- **Supplier contracts.** `HasFDerivAt` (Mathlib) is added, and 2.1/2.2 are added to the lines for `inverse`,
  `fderiv`, `CovariantDerivative`, `ContMDiffNondegenerateMetric` and `ricciTensor`.

## Adversarial pass (computed)

The numerical rows use second-order jets in double precision, computing the metric, its inverse, the
Christoffel symbols and the Ricci tensor at a point. The residual is max |Ric − Λg − 2T^EM| (κ = 2 in Layer 3) against the scale
max |Ric|.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `knadsMetric_einsteinMaxwell` (§3.1) | (M, a, e, Λ) = (1,0,0,0), (1,0.6,0,0), (1,0.5,0.7,0), (1,0.5,0.7,0.3), (1,0.5,0.7,−3), (0.7,0.4,0.3,−1.2), (1,1,0,0); each at r = 3.7 and at r = 1.2 (Δ_r < 0 for most) | residuals 1.1e-16 to 2.75e-14 (the largest at scale 102, Λ = −3); worst relative 2.7e-15 (a = 1, r = 1.2: 1.35e-13 at scale 50.6); max \|δF\| ≤ 1.7e-16 | holds, including Λ < 0 and inside Δ_r < 0 | — |
| `kerrStarMetric_einsteinMaxwell` (§3.2) | the same 14, plus extremal RN M = e = 1 at r = 1, plus KNdS (1, 0.5, 0.4, 0.2) at r = 2.5 | residuals ≤ 2.75e-14; extremal: 1.1e-15 with g^rr = 0 and F_αβF^αβ = −2; KNdS: 6.3e-16 | holds across a double root of Δ_r | — |
| `det_knadsMetric` | Schwarzschild r = 3.7, θ = 1.1; Λ = −3; Δ_r < 0 at r = 1.2 | det g = −148.855 vs −ρ⁴sin²θ/Ξ⁴ = −148.855; −473.998 vs −473.998; −1.04425 vs −1.04425 | holds | — |
| `kerrStarMetric_inverse_dr_dr` | as above | g^rr vs Δ_r/ρ²: 0.459459 / 0.459459; −0.138692 / −0.138692; 14.3838 / 14.3838; 0 / 0 at the extremal horizon | holds | — |
| Summary 1, §3.1: Gauss charge e | (a, Λ, r) = (0, 0, 3), (0.5, 0, 3), (0.5, 0, 1.2) with Δ_r = −0.22, (0.5, −3, 2) with Ξ = ¾, (0.5, 0.3, 1) with Δ_r = −0.36, (0.5, 0.3, −0.8) | flux (1/4π)∫⋆F = 0.70000000 five times and 1.00000000 for e = 1 | holds, also for r < 0 and Δ_r < 0 | — |
| §3.1 Check, charge normalisation (negative control) | Λ = −3, a = ½, e = 1, M = 1, r = 2 | Ξ = ¾, Ξ²e² = 9/16. With e² = 1 in Δ_r and potential coefficient e = 1: residual 0.212 (scale 32.1), g^rr = 4.48075 vs Δ_r/ρ² = 4.37333. With e = 4/3 (Ξ²e² = 1): residual 5.9e-15, Gauss charge 4/3 = Q/Ξ | the Check separates the two normalisations | — |
| §3.1, Ξ > 0 hypothesis | Λ = −3, a = 1 | Ξ = 1 − 1 = 0; 1/Ξ² undefined; excluded by `hΞ` | hypothesis needed | — |
| §3.3 Kerr–Schild pull-back | a = 1, M ∈ {1, 0} at (v, r, θ, φ_*) = (0.3, 1, π/2, 0); a = 0.6 at r = 2.3 and r = 0.4 | \|Ψ*g_KS − g_*\| ≤ 1.8e-15; Ψ*ℓ = (1, 0, 0, −1) = α_*; η(ℓ, ℓ) ≈ 1e-16 | holds | — |
| §3.3 Check, Visser's sign (negative control) | (r − ia) kept with +a(y dx − x dy), a = M = 1, same point | Ψ*ℓ = (1, −1, 0, −1) = dv − dr − dφ ≠ α_*; \|Ψ*g_KS − g_*\| = 4.0 | the Check is right | — |
| §3.3 Check, subextremal | M = 1, a = 0.6 | r_± = 1 ± √(1 − 0.36) = 1 ± 0.8 | holds | — |
| `hasFDerivAt_renormalisedMass`, §2.2 corollary, summary 2 | dyonic RNdS in double-null gauge, (M, e, p, Λ, κ, r₀) = (1, 0.6, 0, 0, 2, 3), (1, 0.6, 0.3, 0, 2, 3), (1, 0.3, 0.4, 0.05, 2, 2.5), (1, 0.3, 0.4, −0.3, 1.3, 2.5), (0.5, 0, 0, −1, 1, 0.9) | Einstein residual ≤ 6.6e-16; m = 0.94, 0.925, 1.0802083333, 0.18625, 0.3785, each equal to the prediction; ϖ_Λ = 1.0000000000 in the first four rows and 0.5000000000 in the last | holds for κ ≠ 2 and Λ < 0 | the statement is made for every real κ |
| §2.2, wrong normalisation (negative control) | κ(e² + p²)/(2r) in place of /(4r); RN with M = 1, e = 0.6, κ = 2 | the wrong quantity is M + e²/(2r) = 1.18 at r = 1 and 1.09 at r = 2 | not constant, so /(4r) is forced | — |
| §2.1–§2.2 Hawking mass in double null | g_uv = −Ω²/2; Minkowski; Schwarzschild | g^uv = −2/Ω², so g⁻¹(dr, dr) = −4Ω⁻²∂_u r ∂_v r. Minkowski: m = (r/2)(1 + 4(−½)(½)) = 0. Schwarzschild, Ω² = D, ∂_v r = −∂_u r = D/2: m = (r/2)(1 − D) = M | holds; matches `hawkingMass` on `sphericalDoubleNullMetric` | — |
| §2.1 Checks | RN, de Sitter static patch (Λ = 3), ℝP² orbits, global de Sitter | RN: m = M − e²/(2r), ϖ = m + 2e²/(4r) = M. De Sitter: m = r³/2, ϖ_Λ = r³/2 − 3r³/6 = 0. ℝP²: area 2π\|x\|², r = \|x\|/√2, g⁻¹(dr, dr) = ½, m = r/4 ≠ 0. Global dS: −sinh²t sin²χ + cos²χ = 1 − cosh²t sin²χ = 1 − r² | holds | — |
| §2.2 Check, RNdS | D = 1 − 2M/r + e²/r² − Λr²/3, κ = 2 | m = (r/2)(1 − D) = M − e²/(2r) + Λr³/6, so ϖ_Λ = M | holds | — |
| §1.2 Check, stress sign | F = E dt ∧ dx on ℝ^(1,1) | F_αβF^αβ = −2E²; T_tt = E² − ¼(−1)(−2E²) = ½E²; the opposite sign gives 3E²/2; no trace term gives E² | the Check separates the three | — |
| §1.2 Check, dimension | F = dt ∧ dx on ℝ^(1,2) | F² = −2; tr T = (1 − 3/4)(−2) = −½ ≠ 0, the trace of WaveEquationsOnLorentzianManifolds §10.4 with N = 3 | holds | — |
| §1.2 Check, spherical field | dyonic field, e = 0.6, p = 0 at r = 3; e = 0.3, p = 0.4 at r = 2.5 | F² = −0.008889 vs 2(p² − e²)/r⁴ = −0.008889; 0.003584 vs 0.003584. T_uv = Ω²(e² + p²)/(4r⁴), T_AB = ((e² + p²)/(2r²))γ_AB, trace −(e² + p²)/r⁴ + (e² + p²)/r⁴ = 0 | holds | — |
| §1.1 Checks | scaling c; constant field with V(s) = s² | T_{V_c}(cφ) = c²T_V(φ) and V_c′(cφ) = cV′(φ) for V_c(s) = c²V(s/c); V′(1) = 2 ≠ 0, so φ₀ = 1 is not a solution | holds | — |
| §3.4 tortoise primitives | Schwarzschild; extremal; negative mass | d/dr[r + 2M log(r − 2M)] = r/(r − 2M) = 1/D; d/dr[r + 2M log(r − M) − M²/(r − M)] = r²/(r − M)² = 1/D; r_*(0) = −2\|M\| log(2\|M\|), finite | holds | — |
| §3.5 Check, non-degeneracy | M = 1, e = 0, Λ = 1/10 and 1/9 | r³ − 30r + 60 is −0.02 at 2.56 and −0.005 at 3.73 (simple zeros nearby); (r − 3)²(r + 6) = r³ − 27r + 54; 9ΛM² = 0.9 and 1 | holds, double zero at Λ = 1/9 | — |
| §3.5 Check, (R3) on RN | κ = 2, Λ = 0, ∂_v r = −∂_u r = D/2 | ∂_u∂_v r = −DD′/4 = (D/(4r))(2e²/r² − 2M/r) = (Ω²/(4r))(e²/r² − 2m/r) with m = M − e²/(2r) | holds | — |
| `schwarzschild_affineLength` (§5.2) | r₀ = 4M; r₀ → ∞ | r₀²/(r₀ − 2M) = 16M²/2M = 8M; the part in r > 2M is (r₀ − 2M)/D(r₀) = r₀ = 4M; both → ∞ | holds | — |
| `minkowski_affineLength` (§5.2) | u₀ < 0, r₀ ≥ r₁ > \|u₀\|/2 | u = u₀ + 2σ reaches u = 0 at σ = \|u₀\|/2, where r = r₀ − \|u₀\|/2 > 0: length \|u₀\|/2 whatever r₀ | holds; the hypothesis keeps the ray off the axis | — |
| §5.1, conformal transformation law | Minkowski exterior, ρ = 1/r; de Sitter in N = 4, Ω = cos T; de Sitter plane, N = 2 | 0 + 6ρ·2ρ − 12ρ² = 0 = R_g; 6cos²T + 6cos²T + 12sin²T = 12 = R_g, with g̃⁻¹(dΩ, dΩ) = −1 = −R_g/12 at T = π/2; 0 + 2cos²T + 2sin²T = 2 | holds | — |
| §5.1 Check, Penrose boundary | T = π − R | g̃⁻¹(dΩ, dΩ) = −sin²T + sin²R = 0 since sin T = sin R | holds | — |
| §5.4 Check, factor direction | Ω_P = 2cos p cos q along t − r = q₀ | cos q = (1 + q₀²)^(−1/2), cos p ∼ 1/(2r), so Ω_P ∼ r⁻¹(1 + q₀²)^(−1/2). With ũ = Ω_P^(−(n−1)/2)u, r^((n−1)/2)u → (1 + q₀²)^(−(n−1)/4)ũ, as in WaveEquationsOnLorentzianManifolds §11.3 | holds | direction stated |
| §6.2 Checks | r = 1 + u(v₀ − v)^(1/2); −2du dv + (1 + \|u\|^α)(dx² + dy²) | ∂_v r = −u/(2(v₀ − v)^(1/2)), so ∫(∂_v r)² diverges logarithmically; Γ^u_AB = 2r∂_v r γ_AB from g^uv = −2. Γ^v_xx = ½∂_u g_xx, with \|u\|^(2α−2) integrable iff α > ½; L¹ iff α > 0; bounded iff α ≥ 1 | holds | — |
| §5.3 Checks, forms (c) and (d) | slit square; Q = (0, 1)² with r = 1 + v/(1 − u) | sup_v r = 1 + 1/(1 − u) < ∞, so U = ∅ and form (d) gives ∅, while form (c) gives M; the point (¼, ¼) ≤ (¾, ½) is cut off by the slit | strict inclusion; (i) and (ii) both needed | — |
| Context (Lean) | `#check @` of all 29 declarations | every hypothesis is in its own signature; no `variable` dropped; `hU` keeps sin θ ≠ 0, Ω² > 0 and r > 0, so `ContinuousLinearMap.inverse` is the true inverse everywhere it is used | holds | — |

## Supplier citations

The table has one row for each cross-roadmap citation in a `*Needs:*` clause. Every cited section was opened on
main; §10.4 of WaveEquationsOnLorentzianManifolds was opened in this branch.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SemiRiemannianFoundations §2.5 | yes | yes | Einstein tensor, vacuum with Λ, contracted Bianchi identity |
| 1.1 | LorentzianGeometry §2.1, §3.1, §4.1 | yes | yes | metric carrier, time orientation, spacelike hypersurfaces and constraints |
| 1.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | □_g + V and the Klein–Gordon operator, sign of □_g |
| 1.1 | EinsteinConstraintEquations §1.1, §11.1 | yes | yes | constraint map; scalar sources μ, J (Checks) |
| 1.2 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Hodge star with α ∧ ⋆β = g⁻¹(α, β)vol_g; δ |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.2, §10.4 | yes (§10.4 in this branch) | yes | Maxwell tensor, trace (1 − N/4)F², dominant energy, divergence −F_ναj^α, without global hyperbolicity |
| 1.2 | SemiRiemannianFoundations §2.5, §2.6 | yes | yes | curvature contractions; warped products |
| 1.2 | EinsteinConstraintEquations §11.3 | yes | yes | Einstein–Maxwell sources μ = ½(\|E\|² + \|B_m\|²), J = (E × B_m)^♭ (Check) |
| 2.1 | LorentzianGeometry §1.2, §2.1–§2.2, §3.1 | yes | yes | positive definiteness on v^⊥ and orthochronous maps; Schwarzschild and de Sitter models |
| 2.1 | SemiRiemannianFoundations §2.4, §2.6, §3.2–§3.4 | yes | yes | Levi-Civita naturality, warped products, geodesics, naturality of exp, normal neighbourhoods |
| 2.2 | LorentzianGeometry §4.2, §8.2 | yes | yes | double null foliations; Raychaudhuri equation (Check) |
| 2.2 | SemiRiemannianFoundations §2.6 | yes | yes | warped products |
| 3.1 | LorentzianGeometry §2.1–§2.2, §3.1 | yes | yes | Schwarzschild exterior and de Sitter static patch (Checks) |
| 3.1 | SemiRiemannianFoundations §2.5 | yes | yes | Ricci contraction |
| 3.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Hodge star for the Gauss charge |
| 3.2 | LorentzianGeometry §3.1, §4.2 | yes | yes | time orientation; null hypersurfaces as level sets with g⁻¹(du, du) = 0 |
| 3.3 | LorentzianGeometry §1.2, §2.2 | yes | yes | orthochronous Lorentz maps; Schwarzschild |
| 3.4 | LorentzianGeometry §2.2 | yes | yes | Schwarzschild and de Sitter (Checks) |
| 3.5 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Klein–Gordon operator |
| 4.1 | EinsteinConstraintEquations §1.1, §5.1, §11.1, §11.3 | yes | yes | initial data sets with Λ; weighted AE spaces (Check); scalar and Maxwell sources |
| 4.1 | LorentzianGeometry §4.1 | yes | yes | induced data on spacelike hypersurfaces |
| 4.1 | PositiveMass §0.1 | yes | yes | asymptotically Euclidean ends |
| 4.2 | LorentzianGeometry §3.1, §4.1, §7.1–§7.3, §7.6 | yes | yes | achronal sets, Cauchy surfaces, global hyperbolicity, domains of dependence in subsets with boundary |
| 4.2 | SemiRiemannianFoundations §2.4, §2.7, §3.2–§3.3 | yes | yes | Levi-Civita under isometries, extensions, geodesic flow and its naturality |
| 4.2 | EinsteinConstraintEquations §1.1 | yes | yes | constraint map |
| 4.3 | LorentzianGeometry §4.2, §4.4, §7.6 | yes | yes | null hypersurfaces with corners, null expansion, domains of dependence in subsets |
| 4.3 | SemiRiemannianFoundations §2.4, §3.2–§3.3 | yes | yes | as in 4.2 |
| 5.1 | LorentzianGeometry §3.3–§3.4, §5.4, §7.6 | yes | yes | causal relations, conformal transport, conformal null geodesics, subsets with boundary |
| 5.1 | SemiRiemannianFoundations §2.5 | yes | yes | scalar curvature |
| 5.1 | WaveEquationsOnLorentzianManifolds §11.2 | yes | yes | Penrose compactification, Ω = cos T + cos R (Checks) |
| 5.2 | LorentzianGeometry §4.2–§4.3, §5.4 | yes | yes | null generators; affine parameter change dŝ/ds = Ω² |
| 5.2 | SemiRiemannianFoundations §3.2 | yes | yes | geodesics, maximal flow, uniqueness |
| 5.3 | LorentzianGeometry §3.3, §5.2, §7.1, §7.6 | yes | yes | J^±, push-up, achronal boundaries, subsets |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.1–§11.3 | yes | yes | conformal covariance; the radiation field with factor (1 + q₀²)^(−(n−1)/4) |
| 6.1 | LorentzianGeometry §3.2–§3.3, §7.6 | yes | yes | inextendible causal curves, causal relations, subsets |
| 6.2 | LorentzianGeometry §4.2, §7.4 | yes | yes | null hypersurfaces of continuous metrics; continuous inextendibility |
| 6.2 | SemiRiemannianFoundations §2.3, §2.7, §3.2 | yes | yes | C^{k,α}_loc with 0 < α ≤ 1 (so C^(0,1), C^(1,1)); extensions; geodesics |

The comparison-only citations (LocalVariationalFieldTheory §6.1, CompressibleEulerEquations §8.1–§8.2,
CompressibleEulerEquationsPartII §3.3) exist and state the Hilbert stress and the developments of Euler data
that the comparison describes.

## Unresolved

- Not statable at the pins, and recorded in the module docstring with the missing carrier for each:
  - the Gauss charge of the Kerr–Newman–(A)dS field: no Hodge star of a Lorentzian metric on a manifold;
  - the extension of the Kerr–Newman–(A)dS metric across the axis: no metric on ℝ × I × S² in polar-regular
    charts;
  - spherical symmetry defined by an SO(3) action: no manifold structure on the orbit space;
  - the asymptotically flat null hypersurface predicate of §5.2: no induced metric on a spacelike submanifold of
    a Lorentzian manifold.
- The citation tool will flag WaveEquationsOnLorentzianManifolds §10.4 until `236e20a` reaches main. Nothing
  needs fixing.
- I found no suspicious instructions in any text I read.


Pull request: #6692 (roadmap/einstein-evolution-and-black-holes-dictionary at 7c26380)
