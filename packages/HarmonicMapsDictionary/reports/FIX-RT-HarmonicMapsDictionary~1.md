# FIX-RT-HarmonicMapsDictionary~1

This round settles red-team round 1 (passes a and b, head 5d94dd7). There are six findings. Two
pairs overlap, so they come to four questions: three applied, one disputed. The small corrections
and format notes are all applied. Files changed: `packages/HarmonicMapsDictionary/README.md`,
`packages/HarmonicMapsDictionary/Suggested.lean`, and the HWZ26 `locator` of `sources.toml`, which
gains "Theorem 5.8 (p. 18, codimension of the singular set)" for C01. `metadata.toml`,
`additions.json` and `design/plan.json` are unchanged.

## RT-HarmonicMapsDictionary~1a/F01, RT-HarmonicMapsDictionary~1b/F02 (P2) — disputed

TeichmullerGeometry §0.1 on main does identify K_X, its tensor powers and H⁰(X, K_X^⊗2) on a
closed curve. Its opening paragraph ends by consuming ComplexKahlerGeometry K4 to do exactly this,
and its *Needs:* line names ComplexKahlerGeometry K4. The citation stays. I only made the contract
line more explicit, so the next reader finds the place. Evidence below.

## RT-HarmonicMapsDictionary~1a/F02 (P2) — applied

`mvfderiv_coe_tensionField_sphere` gains `[T2Space M]`, as its neighbours have, and its docstring
says "Hausdorff". The README already assumes Hausdorff manifolds, so it is unchanged. The review's
witness (doubled points) does not separate the two sides, but a branching line does. Evidence
below.

## RT-HarmonicMapsDictionary~1b/F01 (P2) — applied

3.4, old: "a smooth f, immersive off a discrete set B, …". New: "a smooth weakly conformal f
(Φ(f) = 0), immersive off a discrete set B, …; off B, f*h = e^(2w)|dz|²". New negative Check:
(2x, y) is an immersion (B = ∅) with Φ = ¾ dz² ≠ 0, hence excluded.

## RT-HarmonicMapsDictionary~1a/F03, RT-HarmonicMapsDictionary~1b/F03 (P2) — applied

New 1.2 item "Real-valued maps": W^(1,2)_loc(Ω, ℝ) is the Sobolev class of
SobolevMapsBetweenManifolds §4.1, with density |∇f|², by a difference-quotient route. 7.3's route,
old: "…harmonic by Weyl's lemma". New: Sobolev factor, minimality gives ∫⟨∇f, ∇ψ⟩ = 0, then
regularity by PDE §5.1 in charts. I also updated the *Needs:* lines, Dependencies and contracts,
and the two 2.3 Checks.

## RT-HarmonicMapsDictionary~1a/C01 (small correction) — applied

7.3, closing paragraph: each cited fact now has its own locator. The bound dim_H S(u) ≤ n − 2 is
"HWZ26 Theorem 5.8, p. 18". GS92 Theorem 6.4 is marked as the case of locally finite
trees (minimizing maps into F-connected complexes). Remark 5.13 and Theorem 5.15 stay with
continuity and with the ℤ/2 form.

## RT-HarmonicMapsDictionary~1a/C02, RT-HarmonicMapsDictionary~1b/C04 (small correction) — applied

`riemannianJacobian_eq_sqrt_hopfDifferential` is deleted from `Suggested.lean` and the module
docstring says why. The README keeps the identity as a prose target in 3.2: "Prove that … J f =
√(e² − 4|φ|²) …". It is the algebra of the first Check on the Gram-determinant form. The unused
`Mathlib.Analysis.SpecialFunctions.Sqrt` import is dropped.

## RT-HarmonicMapsDictionary~1b/C01 (small correction) — applied

2.1 *Needs:* now reads "DifferentialGeometry §§12.3 and 12.5 (divergence and the divergence
theorem, for the first variation)". The Layer 2 Dependencies gain "DifferentialGeometry §12.5: the
divergence theorem, for the first variation formula of 2.1". The DifferentialGeometry contract
already lists 12.5 for 2.1.

## RT-HarmonicMapsDictionary~1b/C02 (small correction) — applied

In the Conventions, "They have no boundary except in Layer 5" becomes "except in 3.4 and Layer 5".

## RT-HarmonicMapsDictionary~1b/C03 (small correction) — applied

2.3, the ι ∘ f Check, old: "nearest-point projection onto the convex set ι(I)". New: extend ι to
the closure of I (X is complete), and project onto the closure of ι(I), a complete convex set
(CATZeroSpaces §3.3). Competitors for f are clamped to the closure of I. For open I the projection
onto ι(I) need not exist.

## RT-HarmonicMapsDictionary~1a/N01, RT-HarmonicMapsDictionary~1b/N01 (format note) — applied

The roadmap's name now stands before each bare sign:
- 3.4: PseudoholomorphicCurveAnalysis §3.2 and §1.2;
- Conventions: SobolevMapsBetweenManifolds §§10.4, 5.4, 10.1 and 4.8;
- Scope: MinimalSurfacesInThreeManifolds §2.4 (v).

The same pattern was also fixed in two other places: "MinimalSurfaces §§6.3c and 6.3d" in 3.4, and
"RiemannianGeometry/MinimalSurfaces §§6.3c and 6.3d" in the Scope.

## RT-HarmonicMapsDictionary~1a/N02, RT-HarmonicMapsDictionary~1b/N02 (format note) — applied

`-inwardUnitNormal q` becomes `outwardUnitNormal q` (pinned `neg_inwardUnitNormal`, so the
statement is the same), and the import is now `TauCeti.Geometry.Manifold.Riemannian.Boundary.OutwardUnitNormal`.
In the README, `TauCeti.inwardUnitNormal` becomes `TauCeti.outwardUnitNormal` in 5.1 (text and
*Needs:*), the Layer 5 Dependencies, the Tau Ceti contract and the Scope.

## RT-HarmonicMapsDictionary~1a/N03 (format note) — applied

4.2 *Needs:*, old: "4.1, 3.2; RiemannianGeometry §R5c". New: "4.1; RiemannianGeometry §R5c".
Nothing in 4.2 or its Checks uses area.

## Evidence: TeichmullerGeometry §0.1 (for a/F01, b/F02)

On main (`TauCetiRoadmap/TeichmullerGeometry/README.md`, heading "### 0.1 The standard model and
its smoothing"), the last sentences of the opening paragraph say that §0.1 consumes
ComplexKahlerGeometry K4's holomorphic tangent and cotangent bundles, with ComplexCurveModuli D0
item 2, in order to identify, on a closed curve X:
- the canonical bundle K_X and its tensor powers;
- smooth sections and Beltrami differentials A^(0,1)(X, T_X);
- the holomorphic quadratic differentials H⁰(X, K_X^⊗2).

The section's *Needs:* line ends "ComplexKahlerGeometry K4". This text has stood since the roadmap
was added (main commit f87fa8c49), and no open pull request changes TeichmullerGeometry (overlap
report: none).

What 3.1 uses (the Check "when X is closed it lies in H⁰(X, K_X^⊗2)") is therefore stated in §0.1,
for closed curves, which is the case the Check needs. The reviewers read only §0.1's API bullets
(standard model, genus, Euler characteristic), which do not repeat the identification.
ComplexKahlerGeometry §4.1 would also be a correct citation, one step further upstream. The
direction of supply is the same either way.

## Evidence: the Hausdorff hypothesis (for a/F02)

`TauCeti.maximalIntegralCurve` (`Geometry/Manifold/IntegralCurve/Maximal.lean`, line 271) takes,
at each time t separately, the value `h.choose t` of some witness curve. `riemannianExp` is built
from it, and the pinned lemmas about it (`riemannianExp_zero`,
`curveVelocity_riemannianExp_smul_zero`, …) all assume `[T2Space M]`.

The review's instance, a line with the points 0 and 1/n doubled, does not make the left side
undetermined. A continuous u into the Hausdorff sphere agrees on two points that cannot be
separated, so t ↦ u(exp_x(te_i)) is the same function whichever witness is chosen.

A branching line does work: two copies of ℝ glued along an open set whose complement contains
intervals accumulating at x. There exp_x(te_i) may lie in either copy for t in those intervals,
and a smooth u may differ between the copies by flat bumps. Then t ↦ u(exp_x(te_i)) need not be
twice differentiable at 0, while the right side is fixed by a chart. So the binder is needed, and
I applied the repair as asked.

## Evidence: the route of 7.3 (for a/F03, b/F03)

The two missing inputs are now each owned.

(1) *Finite Korevaar–Schoen energy implies Sobolev, for real functions.* This is a new item of 1.2.
1.2 owns the Korevaar–Schoen energy, and no roadmap on main or at an open head states it: a search
for "Korevaar" finds only J. Korevaar's Tauberian theory. The route:
- Forward: the directional energy along a field equal to ∂_i on a compact set of a chart is the
  squared straight-line difference quotient. 1.2's directional-energy item (KS93, cited) bounds its
  integral. The pinned criterion `TauCeti.exists_norm_le_hasWeakLineDerivOn_of_frequently_eLpNorm_inv_mul_sub_le`
  (`TauCeti/Analysis/Sobolev/DifferenceQuotient.lean`, line 120: one constant C for all compact
  K ⊆ Ω, frequently as t → 0) then gives the weak partial derivatives.
- Backward: √e_ε is a seminorm, ∫ φ e_ε(h) ≤ C∫_W |∇h|² for C¹ h, then mollification
  (SobolevMapsBetweenManifolds §2.3) and `tendsto_lintegral_ksApproxDensity`.

(2) *Regularity.* PDE §5.1 on main states interior regularity of H¹ weak solutions of
divergence-form equations: "smooth coefficients and data give u ∈ C^∞(Ω)" (Evans, §6.3.1,
Theorem 3). In a chart the weak equation ∫⟨∇f, ∇ψ⟩_g dµ = 0 has a^(ij) = √(det g) g^(ij), and
b = c = 0. These are smooth and uniformly elliptic on relatively compact subdomains. PDE §3.1
(Weyl's lemma, flat Laplacian) is not needed and is not cited.

I also checked a route through a distributional solution and hypoellipticity
(PseudodifferentialOperators §6.2). I did not choose it, because its first variation needs the
symmetry of the Korevaar–Schoen kernel (Liouville measure), which nothing here states.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `mvfderiv_coe_tensionField_sphere` (now Hausdorff) | identity of Sⁿ; unit-speed great circle ℝ → S²; k = 0 | −nx + nx = 0 = τ; −u + u = 0 = τ; S⁰ discrete, du = 0, both sides 0 | holds | `[T2Space M]` added |
| same, non-Hausdorff | line with 0, 1/n doubled; branching line | u equal on non-separated pairs, left side fixed; u may differ on branches, left side not fixed | binder needed | as above |
| 3.4 branched conformal immersion | z^d; (z², z³); (2x, y); fold; two discs; boundary g | Φ = 0, k = d − 1; Φ = 0 since f_y = i f_x for holomorphic f, k = 1; Φ = ¾ ≠ 0, excluded; critical line, excluded; df = 0 on a disc, excluded; critical points 1 − (nπ)⁻⁴ accumulate, excluded | determines the notion | conformality added, (2x, y) Check |
| 1.2 real-valued maps | f = x on ℝ (n = 1); f(x) = Ax on ℝⁿ; constant; Heaviside; dim Ω = 0 | e_ε = (ε² + ε²)/(2ε²) = 1 = f′²; e_ε = abs(A)² = abs(∇f)²; 0 = 0; e_ε = 1/(2ε²) on (−ε, ε), ∫φe_ε ≈ φ(0)/ε → ∞, not Sobolev; empty sphere, both 0 | holds both ways | new item and Heaviside Check |
| 1.2 bound ∫φe_ε(h) ≤ C∫_W abs(∇h)² | identity-type h = x₁ on ℝⁿ; L-Lipschitz h | e_ε = 1 ≤ n·1; e_ε ≤ nL², matching the Lipschitz Check | consistent | none |
| 7.3 route | u(x) = (x, 0) into ℝ²; tripod off 0; constant u; n = 1 | f = x, Δf = 0, density 1; f = Re((2/3)z^(3/2)), Δf = 0, density abs(z); f constant, 0 = 0; f affine, a geodesic | holds | route rewritten |
| 7.3 competitor | f + tψ clamped to Ī | clamping is 1-Lipschitz, e_ε(clamp g) ≤ e_ε(g) pointwise; it agrees with u off supp ψ | holds | none |
| 2.3 Check X = ℝ | u = x on ℝ; u = abs(x) on ℝ | minimizer and harmonic; neither (flattening near 0 lowers energy) | holds | proof pointer added |
| 2.3 ι ∘ f Check | I = (0, 1), ι into ℝ² as a segment; point (2, 0) | no nearest point in the open segment; nearest point (1, 0) in its closure | closure needed | applied |
| 7.3 locators | HWZ26 p. 18 (Theorem 5.8), p. 19 (Remark 5.13), p. 20 (Theorem 5.15); GS92 Theorem 6.4 | running heads read: "18 HE, WENTWORTH, AND ZHANG", pp. 19 and 20; GS92 6.4 is stated for minimizing maps into F-connected complexes | hold | locators split |
| 5.1 outward normal | `outwardUnitNormal q` against `-inwardUnitNormal q` | pinned `neg_inwardUnitNormal : -inwardUnitNormal q = outwardUnitNormal q` | same statement | renamed |
| 4.2 *Needs:* | text and Checks of 4.2 | no area term; the index uses Q_u of 4.1 and R5c | 3.2 unused | removed |

## Suggested.lean: signatures

I appended `#check @name` for all 16 remaining declarations to a scratch copy of the file and
elaborated it once. Each elaborated type matches its README statement. Two signatures changed:
- `mvfderiv_coe_tensionField_sphere` now carries `[T2Space M]`;
- `preimage_sphere_eq_boundary_of_freeBoundary` uses `outwardUnitNormal q` in place of
  `-inwardUnitNormal q`.

`riemannianJacobian_eq_sqrt_hopfDifferential` is gone. No other binder was lost.

## Checks run

Elaboration of `Suggested.lean` (`lake env lean`, from the content checkout): no errors. There is
one `declaration uses 'sorry'` warning for each of the six theorems (lines 166, 214, 239, 290,
310, 352). No `TauCeti.*` module needed building:
`TauCeti.Geometry.Manifold.Riemannian.Boundary.OutwardUnitNormal` already had its object file.

Direction of supply:

    depcheck: 50 roadmaps, 174 edges, 0 problem(s)

Needs of the sections:

    sections: 0 finding(s) against dc0e3e44195d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

There is no UPWARD, CYCLE, UNRESOLVED or HELD line. A scratch run of the package gate (README,
Suggested.lean and metadata in a throwaway repository) printed `OK` with every counter at 0. Its
own section check was skipped, since that checkout has no section script.

## For the maintainer

- New suppliers on *Needs:* lines: PDE §5.1 (7.3; 2.3 for its Checks) and SobolevMapsBetweenManifolds
  §§2.3 and 4.1 (1.2, 7.3). Both roadmaps are on main, and both already supply this roadmap.
- `riemannianJacobian_eq_sqrt_hopfDifferential` is no longer a Lean name of this roadmap.
  `design/plan.json` still lists it among the planned names; only its `gaps` list may change in
  this lane. No other roadmap cites it.
- No supplier addition changed. The planned gap `four-point-cat-zero` is still recorded as this
  roadmap's own 2.4.
- Ownership against open work for the new 1.2 item: checked against main and the open heads, as
  in the evidence for F03.
