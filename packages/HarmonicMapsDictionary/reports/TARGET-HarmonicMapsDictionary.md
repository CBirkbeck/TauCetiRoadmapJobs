# TARGET-HarmonicMapsDictionary: triage report

**Verdict: design**, under the name HarmonicMapsDictionary, with no base and no owner. No roadmap, open pull request, board package or library owns harmonic maps or any of the 15 filed definitions. No open target or design overlaps them. The subject is not an extension of one base roadmap: SobolevMapsBetweenManifolds supplies Sobolev classes and says that harmonic maps are outside its scope. So this is neither a Part II nor a duplicate nor a merge.

## What I searched

- **The filed text.** The brief truncates the issue, so I read the full text of board issue #34609 with `gh issue view`. It has 8 layers, 15 definitions, 6 known sources and the dictionary rules.
- **Open targets and designs.**
  - I read the sibling target issues of this round, #34608 (DonaldsonThomasTheoryDictionary), #34610, #34611 and #35519. None touches harmonic maps, energies of maps, metric trees or Teichmüller harmonic maps.
  - A search of open job issues for "harmonic map", "Hopf differential", "Korevaar", "tension field", "minimal surface", "Steklov", "R-tree", "Teichmuller", "heat flow" and "Higgs" finds only #34609 itself and #35705 (Design: DonaldsonThomasTheoryDictionary).
- **Roadmaps.** I ran `roadmaps grep` over main and all open roadmap pull requests for these patterns:
  - "Hopf differential", "Korevaar", "[Hh]armonic map", "[Tt]ension field";
  - "[Ff]ree.boundary harmonic", "[Ss]pectral index", "harmonic 1-form", "[Tt]wo-valued";
  - "[Ss]tationary harmonic", "[Aa]rea-minimi[sz]ing map", "Steklov";
  - "Levi-Civita connection", "pull-?back connection".
- **Supplier sections.** I read the following on main (content checkout at 99f280d):
  - SobolevMapsBetweenManifolds §§5.1, 5.4, 9.2, 10.1, 10.4 and its Downstream list;
  - RiemannianGeometry R3, R5a, R5c, R5e;
  - RiemannianGeometry/MinimalSurfaces §§6.3b–6.3d and RiemannianGeometry/Surfaces Layer 5;
  - Poincare3D §§9.2–9.5;
  - Completed/HopfRinow (owned interfaces);
  - DifferentialGeometry Layers 3 and 12;
  - TeichmullerGeometry §§0.1, 0.4, 1.2, 4.5, 7.5;
  - ComplexKahlerGeometry 5.7, 5.10, 7.7 and Layer 4;
  - PseudoholomorphicCurveAnalysis §2.4;
  - CATZeroSpaces §1.1;
  - ContinuumRandomTrees §§1.1, 1.4;
  - FreeGroupsAndLimitGroups §9.2;
  - SmoothBundlesConnections B1–B3 headings and B2.1;
  - PDE §§1.6, 6.1, 6.4;
  - SingularRicciFlows §5.1;
  - GeometricWaveEquations §3.1.
- **Open pull requests.** I read HigherTeichmullerTheoryDictionary (#6376) and DiffeomorphismGroupsOfThreeManifolds (#4019) for overlap.
- **Libraries.** I grepped the pinned Tau Ceti and Mathlib for harmonic-map, tension, Hopf, real-tree, CAT(0), Dirichlet-energy, parametric-area, pull-back-connection, Laplacian, universal-cover and Klein-bottle names. I checked every Lean name cited in target.md by hand, since the resolver does not check library names.
- **Merge order.** `merge-order/ORDER.txt`. Every supplier is on main.
- **Resolver.** `roadmaps resolve` on target.md: no cross-roadmap citation and no Lean name found nowhere.

## What I found

### Ownership of the filed definitions

| Filed definition | Owner found | Decision |
|---|---|---|
| Korevaar–Schoen energy | none ("Korevaar" occurs only as the Tauberian author) | 1.2 |
| Harmonic map | none; SobolevMapsBetweenManifolds excludes harmonic maps (its README, Downstream and Out of scope); EllipticSystemsAndElasticity and ComplexComparisonPartII use "harmonic map" in other senses | 2.2 (Riemannian) and 2.3 (metric) |
| Tension field | none; the grep hits are "extension field"; SingularRicciFlows §5.1 has only the spacetime flow between metric families | 2.1, with a comparison Check |
| Harmonic map heat flow | SingularRicciFlows §5.1 (between families of metrics, Bamler–Kleiner) | 6.1 at fixed metrics, with a comparison Check |
| Hopf differential | none (no match anywhere) | 3.1 |
| Free boundary harmonic map | none (no match) | 5.1 |
| Area of a map | narrower forms: Tau Ceti `TauCeti.parametricAreaOn` (Euclidean domains), Poincare3D §9.2 (Lipschitz disks) | 3.2 general form; narrower forms as Checks |
| Area-minimizing map | none (no match); Poincare3D §9.2 and #4019 §5.2 are instances | 3.3 |
| Branched immersion | MinimalSurfaces §6.3b (branched minimal immersions, m ≥ 3); Poincare3D §9.5 (spheres into surfaces) | 3.4 widens to m = 2 and cites §6.3b |
| Second variation, stable, stationary | none for the energy (no "stationary harmonic" match); MinimalSurfaces §§6.3c–6.3d own the area versions | 4.1–4.3 |
| Spectral index | none ("spectral index" occurs in MaassForms and EllAdicHomotopyTypesAndWeights in other senses); R5c and R5e supply the eigenvalue theory | 5.2 |
| ℤ/2 harmonic 1-form | none ("harmonic 1-form" only single-valued; "two-valued" only in other senses) | 7.2, with supporting 7.1 |
| Regular point of a map to an ℝ-tree | none | 7.3 |

### Libraries

- Tau Ceti has energies only for real functions (`TauCeti.Manifold.dirichletEnergy`, no ½) and for maps from a Euclidean domain. Those are `TauCeti.mapDirichletEnergyDensity` (with ½), `TauCeti.mapDirichletEnergyOn`, `TauCeti.parametricAreaOn` and `TauCeti.riemannianJacobian_le_mapDirichletEnergyDensity`.
- It has the pull-back connection along a map (`CovariantDerivative.pullback`) and the Laplace–Beltrami operator as the trace of the Hessian (`TauCeti.Manifold.laplaceBeltrami`).
- It has `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSpace`, `TauCeti.FlatKleinBottle` and `TauCeti.UniversalCover.deckFundamentalGroupEquiv`.
- It has no harmonic maps, no tension field and no `IsRealTree`. The grep hits for "tensionField" are all `extensionField`.
- Mathlib has `InnerProductSpace.HarmonicOnNhd` (functions) and a pointwise `Bundle.RiemannianMetric`.

### Owners named in the filed text that do not exist

- "MultipleValuedFunctions, unit 'Two-valued section of a vector bundle'" is not a roadmap, pull request or package.
- "GeometricWaveEquations, unit 'k-equivariant map'" does not exist. GeometricWaveEquations §3.1 states wave maps only and leaves equivariant maps out.
- "Variational eigenvalue of a measure (RiemannianGeometry, this plan)" does not exist. It is also not needed (catch 4 below).
- "TeichmullerGeometry §7.5 (holomorphic quadratic differentials)": §7.5 is Teichmüller's theorem. The identification of H⁰(X, K_X^⊗2) is in §0.1.
- "SmoothBundlesConnections B2.1 (associated flat bundles)": B2.1 has vector fibres only. The flat N-bundle of SS26 §2.2.1 has fibre N.

## Why the verdict

- **Not a duplicate, not a merge.** No section anywhere owns the subject, and no open target or design overlaps it.
- **Not a Part II.** A Part II extends one base roadmap's subject. SobolevMapsBetweenManifolds supplies the Sobolev classes but declares harmonic maps and the calculus of variations for maps outside its scope. Most of the dictionary — metric targets, trees, surfaces, Teichmüller, ℤ/2 forms, the heat flow, free boundary — lies outside every candidate base.
- **A new design.** The definitions draw on more than a dozen suppliers, all of them on main, so a new dictionary roadmap is the right shape.

## Catches and corrections (all corrected in target.md)

1. **Layer order.** The filed "Harmonic map" (Layer 2) is defined through tr_g ∇du, the tension field, which the filed text defines only in Layer 5. The tension field moves to 2.1. Stationarity's Check 3 uses the Hopf differential, so maps from surfaces become Layer 3, before Layer 4.
2. **Korevaar–Schoen normalisation.**
   - HWZ26 (16) divides by ω_(n−1) ε^(n−1), with ω_(n−1) the area of S^(n−1) (HWZ26 line 726). For a C¹ map this gives e = |du|²/n.
   - HWZ26 then sets |∇u| = e^(1/2) (HWZ26 lines 744–745) and identifies ∇u with the two-valued form ±df on R(u) (HWZ26 lines 965–973). That is off by √n under (16).
   - The filed text copies this ("|∇u| is |df| on R(u)").
   - target.md makes the normalising constant c_n explicit, recommends c_n = n/ω_(n−1), and keeps the factor in 7.3.
3. **Struwe's class.** JLS25's restatement of Struwe's space includes ∫‖∇²u‖²_(L²) dt < ∞ (JLS25 lines 626–634), and Theorem 2.7 gives existence and uniqueness there (JLS25 lines 635–637). The filed class omits ∇²u ∈ L²(L²). target.md states Struwe's class as JLS25 does and keeps the filed weaker class (b′) apart from it.
4. **Spectral index weight.**
   - The filed text routes the free-boundary spectral index through a measure-valued Steklov theory "in this plan".
   - R5e requires a smooth weight ρ > 0.
   - For a nonconstant smooth free-boundary harmonic u : M → B^(k+1) on connected M, |u|² is subharmonic and equals 1 on ∂M. So |u| < 1 inside, and the Hopf boundary lemma gives ⟨∂_ν u, u⟩ > 0 on ∂M.
   - Hence |∂_ν u| = ⟨∂_ν u, u⟩ is smooth and positive, and R5e applies unchanged. This is 5.1 Check 4.
   - KS24 §4.2's admissible measures are used only for the optimisation theorems.
5. **Free-boundary conventions.** KS24 Definition 4.17 demands u⁻¹(S^k) = ∂M (KS24 p. 48). KS24b §2.4 does not, and writes only ∂_ν u ∥ u (KS24b lines 687–691). By the maximum principle the two agree exactly on nonconstant maps (5.1 Check 4).
6. **Stationary Check 2.** A weakly harmonic curve is a smooth geodesic, hence of constant speed, hence stationary. So "a weakly harmonic curve is stationary exactly when it has constant speed" is vacuous. The corrected Check applies to arbitrary W^(1,2) curves.
7. **Sign and normalisation traps**, recorded in the sections:
   - KS24 and KS24b use the positive Laplacian d*d (KS24 line 487).
   - Wen16 (3.6) defines τ = d*∇du, the negative of tr_g ∇du, and its energy (3.5) has no ½ (Wen16 lines 1130–1183).
   - Tau Ceti's function Dirichlet energy has no ½, while its map energy density has ½.
   - SobolevMapsBetweenManifolds §5.1's ‖Df‖ is the operator norm.
   - Tau Ceti's deck group is identified with the opposite group of π₁. Wen16 Definition 3.9 uses a right action.
8. **Klein bottle Check.** The filed glide (x + ½, −y) is replaced by Tau Ceti `TauCeti.FlatKleinBottle`'s normalisation (glide z ↦ conj z + 1, translation z ↦ z + i).
9. **Branched immersions in surface targets.** KS24b's λ₁-maximal maps into Sⁿ include n = 2 (KS24b lines 645–654). MinimalSurfaces §6.3b is m ≥ 3 only, so 3.4 widens it and keeps the filed general branched immersion.
10. **Hopf(X, Y).** It needs existence and uniqueness of the harmonic diffeomorphism (PW26 §3.1). The section states the predicate and cites the theorems. PW26 §3.2's definition — the (2,0)-part of f*ρ, i.e. ρ(z) f_z conj(f_z̄) dz² — was read from the rendered page 18, because the OCR text garbles the formula (PW26 lines 799–806).
11. **Small slips in the sources**, reported and not propagated:
    - HWZ26 §5.1 writes W^(1,2)_loc(Ω, ℝ) and C_0^∞(M) where X and Ω are meant (HWZ26 lines 734 and 751).
    - KS24 prints ind_E(u; Ω) without "max" (KS24 line 528).

All filed Checks were recomputed:

- the Hopf differential of (ax, by);
- area 2 and energy 5/2 for (2x, y);
- the branch orders of z^m and (z², z³);
- Q_u(e₃) = −2π for the equator;
- the identity of S² (τ = 0, ind_S = 1, ind_E = 0);
- the Steklov spectrum of the disc;
- the corotational reduction;
- the ℤ/2 model ±d Re z^(3/2), with ∫ over B_r of |v|² = O(r⁴) and |∇v|² locally integrable;
- the tripod map.

The added Checks were also verified:

- J = √(e² − 4|φ|²), which gives 2 for (2x, y);
- Q = 2 arctan(r^k) with Q_r = k sin Q / r and energy 4πk;
- the torus equivariant energy 1.

## Sources

All 13 keys are in `packages/HarmonicMapsDictionary/sources.toml`, and `sources check` reports 0 problems. Each key except KS93 was fetched into its own scratch manifest and merged by hand, with locators and `cited_for` set.

**Certified (11).**

- From arXiv: KS24 (2207.13635v1), SS26 (2208.04885v2), HWZ26 (2409.04956v2), PW26 (2206.01371v3; 183 of 310 pages OCRed), KS24b (2109.11029v1), JLS25 (2304.05927v1), JL22 (2210.14963v1), Wen16 (1402.4203v3), TW20 (2001.00227v2), DDW98 (math/9810033v1).
- From Numdam: GS92 (published; printed page = PDF page + 163, checked at PDF pages 31 → 194 and 62 → 225).

**Uncertified (2).**

- **KS93.** Fetching the DOI gave HTTP 403 from the publisher (link.intlpress.com), and the service found no legal source. Its definitions are restated in HWZ26 §5.1, and target.md cites it only by the locators HWZ26 and PW26 give (Theorem 1.10, §2.2, pp. 643 and 656).
- **Str85.** The EuDML record (eudml.org/doc/140031) holds only the landing page, with no full-text link in its HTML.
  - E-periodica (an open repository on the board's list) first served a bot-verification page.
  - That page links a URL marked for crawlers. Fetching it returned a two-page PDF: a terms-of-use cover and one page of a different article (Knop–Lange, p. 504). So it is not a copy of Struwe's paper and is not used.
  - I stopped looking there.
  - Struwe's class and Theorem 4.1 are stated from JLS25 §2.2.1, which restates them.

**No reference request is filed.** Both uncertified works are cited only by locator through open texts that restate them. If the design wants KS93's own normalisation or its pull-back tensor, it can request KS93.

## Witnesses (extraction lines, for the reviewer)

- HWZ26: Definition 3.1, lines 278–295; (16), lines 725–731; |∇u| := e^(1/2), lines 744–745; directional energies, lines 746–750; harmonic maps to trees, lines 751–754; Definition 5.3, lines 772–779; Remark 5.13, lines 864–867; ∇u two-valued and Theorem 5.15, lines 965–975.
- KS24: (2.1)–(2.3), weakly harmonic and stationary maps, V(u), lines 476–519; ind_E and stability, lines 522–533; Definition 4.8, line 1978; Definition 4.17, p. 48.
- KS24b: weakly conformal ⇔ branched minimal immersion, lines 645–648; free boundary harmonic, lines 687–698.
- SS26: E_ρ, lines 84–100; Definitions 2.3–2.4, area density, Remark 2.5, lines 487–513; flat bundles, lines 514–524.
- PW26: §3.2, lines 799–806 (and the rendered page 18); §3.3 harmonic projection to (T_h, 2d), lines 835–836; equivariant energy (3.4), lines 861–867.
- JLS25: Struwe's space and Theorem 2.7, lines 626–651.
- JL22: ansatz and (1.2), lines 49–55; Q(r) = 2 arctan(r^k) and E = 4πk, lines 99–104.
- GS92: order function, lines 1082–1102; Definition of regular point, lines 2148–2153.
- Wen16: §3.3, lines 1130–1183.
- TW20: the triple (Z, I, v), lines 18–35.
- DDW98: Theorem 3.1, lines 182–188.

## Other notes

- No untrusted text (issue, pull request, fetched page or file) contained instructions to run commands or change the process.
- Nothing was built. No Lean file was written, since this is a TARGET job.
- Files written: `packages/HarmonicMapsDictionary/target.md`, `packages/HarmonicMapsDictionary/sources.toml` and this report.
