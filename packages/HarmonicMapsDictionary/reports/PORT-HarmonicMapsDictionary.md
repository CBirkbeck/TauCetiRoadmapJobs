# PORT-HarmonicMapsDictionary

- Branch: `roadmap/harmonic-maps-dictionary`, from main `d021023`.
- Head commit: `5d34b80` ("HarmonicMapsDictionary: roadmap (README, Suggested.lean, metadata)").
- Files: `TauCetiRoadmap/HarmonicMapsDictionary/README.md`, `TauCetiRoadmap/HarmonicMapsDictionary/Suggested.lean`,
  `TauCetiRoadmap/HarmonicMapsDictionary/metadata.toml`. Nothing outside the folder changes. The package's one
  addition record (`four-point-cat-zero`) names this roadmap as its supplier: it is section 2.4 here, so no
  other roadmap's folder is touched.

## Checks

Build (`lake build TauCetiRoadmap.HarmonicMapsDictionary.Suggested`), final run on the committed file:

    Build completed successfully (11782 jobs).

Warnings: 6, all `declaration uses 'sorry'` (lines 166, 214, 239, 291, 311, 354), one per theorem. No other
warning.

Push gate (`gate … HarmonicMapsDictionary --base origin/main --supplier-gaps add`), on the committed head:

    gate HarmonicMapsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Direction of supply (`gate --depcheck … --movable`):

    depcheck: 50 roadmaps, 174 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Needs of the sections (`gate --sections … --base origin/main`):

    sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the ported README: no cross-roadmap citation and no Lean name found nowhere.

## Draft pull request body

Adds HarmonicMapsDictionary, a dictionary roadmap for harmonic maps: it defines, in the generality that
current research needs, the objects in which results on harmonic maps are stated, and fixes every
normalisation by computed examples. It covers the energy of maps between Riemannian manifolds, the
Korevaar–Schoen energy of maps into metric spaces with its constant `c_n = 1/vol(Bⁿ)`, equivariant maps and
energies on the universal cover, the tension field, harmonic and weakly harmonic maps, harmonic maps into
Hadamard spaces and ℝ-trees (with the statement that a geodesic space with Gromov's four-point condition is
CAT(0)), the Hopf differential, the area of maps from surfaces, the energy on Teichmüller space, minimal maps
and branched conformal immersions (surface targets included), the second variation, energy index, stability
and stationarity, free-boundary harmonic maps and the spectral index, the harmonic map heat flow with
Struwe's solution class, two-valued sections and ℤ/2 harmonic 1-forms, and regular and singular points of
maps into ℝ-trees. Its headline theorems, stated in `Suggested.lean` against the pinned Mathlib and Tau Ceti,
are: a C² map between Riemannian manifolds without boundary is critical for the energy exactly when its
tension field vanishes, with the formula `τ(u) = Δ_g u + |du|² u` for maps into the round sphere; equality of
finite energy and area forces the Hopf differential to vanish; the Korevaar–Schoen density of a C¹ map into
a Riemannian manifold is `|du|²`, and an energy-minimizing continuous map is, near each regular point, an
isometric embedding of an interval composed with a smooth harmonic function; and a nonconstant free-boundary
map into the unit ball meets the sphere exactly on the boundary, with positive normal derivative there. The
roadmap is built on SobolevMapsBetweenManifolds (Sobolev maps), RiemannianGeometry (the nearest-point
retraction, Schrödinger operators, weighted Steklov eigenvalues and branched minimal immersions),
DifferentialGeometry, HopfRinow, TeichmullerGeometry, PseudoholomorphicCurveAnalysis, PDE, CATZeroSpaces and
ContinuumRandomTrees, all on main; it is the vocabulary in which roadmaps on eigenvalue optimisation, minimal
surfaces in symmetric spaces, ray structures on Teichmüller space, the Morgan–Shalen compactification and
heat-flow bubbling state their theorems.

## Roadmaps this one depends on that are still pull requests

None. Every roadmap on a *Needs:* line or in `## Exact supplier contracts` is on main (TauCetiRoadmap or
Completed): SobolevMapsBetweenManifolds, RiemannianGeometry (with its nested MinimalSurfaces and Surfaces),
DifferentialGeometry, HopfRinow (Completed), TeichmullerGeometry, PseudoholomorphicCurveAnalysis,
Poincare3D, PDE, SingularRicciFlows, ContinuumRandomTrees, CATZeroSpaces. Open roadmaps are named only in
`## Downstream consumers` and `## Scope and ownership` (MinimalSurfacesInThreeManifolds,
CATZeroSpacesPartII, HigherTeichmullerTheoryDictionary, DiffeomorphismGroupsOfThreeManifolds), on no
*Needs:* line; depcheck counts no edge to them.

## What moved from the Lean to the README

Nothing in this port. The package's `Suggested.lean` already satisfies the rule: six headline theorems and
the ten definitions they need (`energyDensity`, `energyOn`, `ksConstant`, `ksApproxDensity`, `ksEnergyOn`,
`MemW12Loc`, `tensionField`, `IsEnergyMinimizing`, `hopfDifferential`, `IsRegularPoint`), each used in a
headline statement, all with real bodies; no API lemma, example, `set_option` or sorry'd data. The one
pointwise identity that was padding (`J f = √(e² − 4|φ|²)`) had already been moved to 3.2 as a prose target
in an earlier round. The module docstring names the one headline clause not statable at the pins (the
spectral index counting weighted Steklov eigenvalues below 1: neither pinned library has Steklov
eigenvalues or a Dirichlet-to-Neumann operator). The only Lean edit is the docstring of
`exists_harmonic_factor_of_isRegularPoint` (below).

Imports: unchanged (11 module imports, no bare `import Mathlib`, no other package). `#min_imports` reports
"Imports are minimal, but can be normalized" to a five-module header
(`Mathlib.MeasureTheory.Constructions.HaarToSphere`, `TauCeti.Geometry.Manifold.Riemannian.Geodesic.Exponential`,
`…Riemannian.Laplacian`, `…Riemannian.ParametricArea.Basic`, `…Riemannian.Sphere.Basic`); I kept the
explicit header, every module of which exists at the pins and is needed.

Signatures: I appended `#check @name` for all 16 declarations (and `#min_imports`) to the file, elaborated
it once with the build command above, and restored the file (diffed identical to the pre-check copy). Each
elaborated type matches its README statement; every binder is in the declaration's own signature (the
file has no `variable`): boundarylessness of source and target in the criticality theorem, `[T2Space M]`
in the sphere formula, `IsRiemannianManifold J N` in the normalisation theorem, the C¹ metric and half-space
model in the free-boundary theorem, `[MetricSpace T] [CompleteSpace T]` in the regular-point theorem. No
signature changed in this port.

## Supplier replacements and duplication removals

No replacement and no removal: the sweep found nothing this roadmap states that Mathlib, Tau Ceti or another
roadmap already states. What I checked:

- Library names. All 59 backticked library names of the README resolve at the pins (TauCeti `f98bd9c`,
  Mathlib `9a422c5`), with the library the README attributes them to (for example
  `CovariantDerivative.leviCivitaConnection` is Mathlib's, `Mathlib/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita.lean`;
  `CovariantDerivative.pullback` is Tau Ceti's, `TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/AlongMap/Pullback.lean`;
  `TauCeti.Manifold.laplaceBeltrami` asks only for a C¹ metric, `TauCeti/Geometry/Manifold/Riemannian/Laplacian.lean`,
  which is what the free-boundary theorem uses). Nothing in either pinned library defines a tension field, a
  Hopf differential or a Korevaar–Schoen energy, or proves that a four-point geodesic space is CAT(0)
  (`TauCeti.IsCATZeroSpace` has instances for inner-product spaces, isometric images and the Wasserstein
  line only). The area/energy statements on Euclidean domains are Tau Ceti's and are cited, not restated.
- Supplier sections. None of the cited roadmaps on main changed between the main the accepted review
  resolved (`7bd4391`) and this branch's base (`d021023`) (`git diff --stat` empty for all eleven folders and
  the manifest); I re-opened the headings of SobolevMapsBetweenManifolds §§2.3, 4.1, 4.8, 5.1, 5.4, 9.2, 10.1,
  10.4, RiemannianGeometry R3, R5a, R5c, R5e, R6, DifferentialGeometry Layer 3 and 12.3–12.5, PDE §§3.2 and 5.1,
  CATZeroSpaces §§1.1 and 3.3, ContinuumRandomTrees §§1.3 and 1.4.
- Duplication by object, on main and at the open heads (`roadmaps grep`, which covers all open heads, and a
  direct search of the 52 listed checkouts): tension field (no other roadmap), harmonic maps between
  manifolds (only SingularRicciFlows §5.1, the heat flow between families of metrics, cited as the general
  case of 6.1; ComplexComparisonPartII's "harmonic maps" are Hodge projections; EllipticSystemsAndElasticity
  uses harmonic maps of a Euclidean domain only in a Check), Hopf differential and weakly harmonic maps of
  surfaces (MinimalSurfacesInThreeManifolds §2.3, open, bordered finite-energy form, delimited in the
  Scope; re-read at its head: its Check `(x, 2y)` gives `Φ = −(3/4) dz²`, as 3.1 here), Korevaar–Schoen
  energy (only J. Korevaar's Tauberian theory elsewhere), Struwe (SemilinearWaveEquations, GeometricWaveEquations,
  DGFloer: wave maps and Floer theory, not the heat flow class), ℤ/2 harmonic 1-forms (none), energy and
  spectral index (none), free-boundary and stationary harmonic maps (none).
- Four-point spaces (2.4). ContinuumRandomTrees §1.3 on main proves that a nonempty geodesic space is a
  real tree iff it satisfies the four-point condition, and its scope leaves curvature bounds of real trees
  out; CATZeroSpaces Layer 1 Examples has the argument as a remark, not a target; SpectralPointsOfPlacedTensors
  and ArithmeticTensorPricesPartII (open) use the four-point condition for pseudometrics on four parties
  only. The open CATZeroSpacesPartII §3.4 ("Trees") proves through angles that real trees are CAT(κ) for every
  κ, which by ContinuumRandomTrees §1.3 contains 2.4. The Scope records this. This roadmap stays the owner of
  2.4: CATZeroSpacesPartII is an open pull request outside this roadmap's allowed suppliers (not on main, not
  in the merge-order list of the brief), so citing it would be an upward edge.

## Review remarks applied in the port

The accepted review (REV-PKG-HarmonicMapsDictionary~2) left two small corrections and two format notes. C02
(the projection in the ι ∘ f Check of 2.3) was already applied in a later red-team round. The other three:

- **C01, completeness is not used by the 7.3 route.** README 7.3, old: "f + tψ, clamped to the closure of the
  interval and composed with the extension of ι, which exists because X is complete, is a competitor for u."
  New: the closure of U is a compact subset of V and f is continuous, so f maps it onto a compact interval
  [s₀, s₁] inside the interval of ι; f + tψ clamped to [s₀, s₁] and composed with ι equals u off the support
  of ψ and is a competitor, with no extension of ι. The closing remark now says the route uses neither that X
  is a tree nor that X is complete, "which is the standing hypothesis of 1.2". The Lean docstring of
  `exists_harmonic_factor_of_isRegularPoint` says the same. The statement keeps `[CompleteSpace T]`, so README
  and Lean keep the same generality (1.2 defines the energies for complete targets).
- **N01, "uncertified".** 1.2 "(… KS93 Theorem 1.10, uncertified)" and 2.3 "(KS93 §2.2, uncertified)" now
  read "cited by locator", as the References already say.
- **N02, two locators.** 6.1: "JLS25 (1.1)–(1.2), pp. 1–2" → "p. 1" (both displays on p. 1, JLS25 lines 33–36).
  6.2: "JLS25 §1, pp. 1–2" for the energy class → "JLS25 §1.1, p. 2" (JLS25 line 44). 5.1 (c): "KS24b's
  branched free-boundary minimal immersions, whose surfaces are connected (KS24b §2.4, p. 15)" → "KS24b's free
  boundary branched minimal immersions (KS24b Theorem 2.15, p. 16), whose surfaces are connected (KS24b §2.4,
  p. 15)" (KS24b lines 711–712 and 658).

## Fixes from the upstream read

- **Summary item 1 lacked the boundary hypothesis.** It stated the criticality theorem for "Riemannian
  manifolds"; 2.1 and the Lean statement assume source and target without boundary, and the 2.1 Check (the
  circle in the closed disc: τ = −u ≠ 0 yet critical) shows the target hypothesis is needed. Now "between
  Riemannian manifolds without boundary".
- The 7.3 route change above (C01) also removes an input the proof did not need.
- One paragraph of 2.3 rewrapped to the line width after the N01 edit; no wording change.

No other statement was found wrong, vacuous or unsourced on the full read.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.3 route, clamped competitor (changed) | T = (0, 1) ⊂ ℝ incomplete, u(x) = (1 + x)/4 on (−1, 1), U = (−½, ½), ψ ∈ C_c^∞(U), t large | f = u, range on closure of U is [1/8, 3/8] ⊂ (0, 1); clamp(f + tψ) ∈ [1/8, 3/8], equals f off supp ψ; without the clamp f + tψ leaves (0, 1) and ι ∘ (f + tψ) is undefined | holds without completeness | route and docstring reworded |
| 7.3 tripod Check | z = 1 and 0.342·e^(±7πi/18), disc of centre 1, radius 0.95 | abs(1 − 0.342e^(i·70°))² = 1 + 0.117 − 0.684·0.342 = 0.883 < 0.9025; (2/3)abs(Re z^(3/2)): 2/3 at 1, (2/3)(0.2)abs(cos 105°) = 0.035; sectors (−60°, 60°), (60°, 180°), (180°, 300°) | three prongs met, no geodesic contains the image | none |
| Summary 1 / 2.1 criticality | closed unit disc target, u = unit circle; small circle on S² | τ = −u ≠ 0 but every admissible variation is tangent at t = 0; small circle (r cos t, r sin t, h): u″ + r²u = (−rh² cos t, −rh² sin t, r²h), tangent (dot with u: −r²h² + r²h² = 0), nonzero for h ≠ 0 | boundaryless target needed; sphere formula separates geodesics | Summary 1 gains "without boundary" |
| `mvfderiv_coe_tensionField_sphere` | identity of Sᵏ; unit great circle ℝ → S¹ | Δx_i = −kx_i, abs(du)² = k: −kx + kx = 0 = τ; u″ = −u, abs(u′)² = 1: 0 | holds | none |
| 2.4 four-point ⇒ CN | ℝ: x = 0, y = 2, m = 1, z = 3; tripod: x, y on two prongs at 1, m = vertex, z on third prong at 1; c = 0 | a = 3, b = 1, c = 2: d(z, m) = 2 = max(a, b) − c/2, CN 4 ≤ 5 − 1 = 4; a = b = c = 2: d(z, m) = 1 = 2 − 1, CN 1 ≤ 4 − 1 = 3; c = 0: a = b, CN d(z, m)² ≤ a² | holds; (a − c/2)² ≤ (a² + b²)/2 − c²/4 ⇔ (a − c)² ≤ b² | none |
| 2.4 converse and geodesic clause | unit square in ℝ²; {0, 1} ⊂ ℝ | 2√2 ≈ 2.83 > 2 = max(1 + 1, 1 + 1); no midpoint, `TauCeti.IsCATZeroSpace` extends `IsGeodesicSpace` | both Checks hold | none |
| 1.2 constant c_n | n = 1, 2, 3; n = 0 | c_1 = ½, c_2 = 1/π, c_3 = 3/(4π); c_n·ω_(n−1)/n = 1 for each (ω = 2, 2π, 4π); n = 0: ball is a point, c_0 = 1, sphere empty, e_ε = 0 | density abs(du)² | none |
| 1.2 linear and Lipschitz Checks | u = Ax on ℝⁿ; identity of ℝⁿ | e_ε = c_n(ω_(n−1)/n)tr(AᵀA) = abs(A)²; L = 1, e = n = nL² | bound attained | none |
| 1.2 Heaviside Check | H on ℝ, n = 1 | e_ε = ½(1/ε²) on (−ε, 0) and on [0, ε), 0 elsewhere; ∫φe_ε ≈ φ(0)·2ε/(2ε²) = φ(0)/ε → ∞ | infinite energy | none |
| 1.1 energy | (x, y) ↦ (2x, y); identity of S² | abs(A)² = 5, operator norm² = 4, e = 5/2; abs(du)² = 2, e = 1, E = 4π | holds | none |
| 3.1–3.2 Hopf and area | (2x, y); z + z̄/2 | a = 4, b = 1, c = 0: φ = ¾, e = 5/2, J = √(25/4 − 9/4) = 2; (3x/2, y/2): φ = ¼(9/4 − 1/4) = ½ | holds | none |
| `ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq` | (2x, y) on all of ℂ; Tau Ceti densities at the pin | J = 2, e = 5/2 everywhere, Area = E = ∞, φ = ¾ ≠ 0 (finiteness needed); `mapDirichletEnergyDensity` = Frobenius²/2 = (a + b)/2, `riemannianJacobian` = √det Gram = √(ab − c²) in any orthonormal basis | e − J = 0 a.e. ⇒ a = b, c = 0 ⇒ φ = 0 | none |
| `preimage_sphere_eq_boundary_of_freeBoundary` | M = [0, L], k = 0; constant u ∈ S^k; empty boundary | u(t) = −1 + 2t/L: preimage {0, L} = ∂M, ⟨∂_νu, u⟩ = 2/L at both ends (ν = ±d/dt); constant: preimage M ≠ ∂M, excluded by nonconstancy; closed M: harmonic components constant, hypotheses force u constant | holds | none |
| 5.1 Green Check | identity of the unit disc | E = ½·2·π = π; ½∫_∂ abs(∂_νu) = ½·2π = π | holds | none |
| 5.2 spectral index | identity of Sⁿ; flat disc | spec Δ⁺ = 0, n, 2(n + 1), …; minus n: −n, 0, n + 2 → ind_S = 1; Steklov 0, 1, 1, 2, … → one below 1 | holds | none |
| 4.1 equator | u(θ) = (cos θ, sin θ, 0), v = e₃ | abs(dv)² = 0, abs(du)²abs(v)² = 1: Q = −2π | unstable | none |
| 2.2 x/abs(x) | B³ | ∫ 2/abs(x)² = 2·4π∫₀¹ dr = 8π; Δ(x/r) = −2x/r³, abs(du)²u = 2x/r³ | weakly harmonic, in W^(1,2) | none |
| 6.1 locator (changed) | JLS25 p. 1 | (1.1) line 33, (1.2) lines 35–36, page break line 41 | p. 1 | locator |
| 6.2 locator (changed) | JLS25 p. 2 | energy class display line 44, after "=== page 2 ===" line 41, still §1.1 (§1.2 starts line 74) | §1.1, p. 2 | locator |
| 5.1 (c) locator (changed) | KS24b pp. 15–16 | "connected compact surface with boundary N" line 658 (p. 15, §2.4); "free boundary branched minimal immersion" lines 711–712 (Theorem 2.15, p. 16) | two locators | locator |

## Ownership against open work

Checked: the roadmaps on main in this worktree, the 52 open roadmap checkouts listed in the brief (direct
search), and every open head through `roadmaps grep` / `roadmaps show` (MinimalSurfacesInThreeManifolds,
CATZeroSpacesPartII, HigherTeichmullerTheoryDictionary, DiffeomorphismGroupsOfThreeManifolds read at their
heads). `roadmaps overlaps HarmonicMapsDictionary` has nothing yet (the roadmap is not in an open pull
request); the package's overlap report listed no other open pull request changing this roadmap, no dropped
cited id, and no id that only an open revision defines. No declaration of `Suggested.lean` has the fully
qualified name of a declaration in another roadmap (all are in `TauCetiRoadmap.HarmonicMapsDictionary`).

## Unresolved

- **2.4 and CATZeroSpacesPartII §3.4.** Both are open and both state that real trees (equivalently, by
  ContinuumRandomTrees §1.3, geodesic spaces with the four-point condition) are CAT(0); the second does it for
  every κ through angles. Neither is in the merge order yet. Whichever merges second should cite the other
  for the κ = 0 case; if CATZeroSpacesPartII reaches main first, 2.4 can be replaced by a citation of its §3.4
  (with ContinuumRandomTrees §1.3 for the four-point form). The Scope already records the relation.
- **The opening overview runs to about 566 words** (the guideline is about 500 for a long roadmap). It holds
  the four headline statements with their hypotheses, the neighbours and the layer guide; I did not trim it.
- Nothing suspicious was found in the untrusted text read (package, reports, other roadmaps, sources).


Pull request: #7289 (roadmap/harmonic-maps-dictionary at 5d34b80)
