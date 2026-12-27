# Report: TARGET-SimultaneousGaussianFramesPartII (board issue #45868)

**Verdict.** `part-ii`, name SimultaneousGaussianFramesPartII, base SimultaneousGaussianFrames.
The brief is `packages/SimultaneousGaussianFramesPartII/target.md`. The sources it records are in
`packages/SimultaneousGaussianFramesPartII/sources.toml` (two keys, `sources check`: 0 problems).
No text is missing, so no `needs-references.toml` was written.

## What I read

- **The whole filed text** (`packages/SimultaneousGaussianFramesPartII/filed.md`): §§1–8, the
  Notation, (P1)–(P8), Why and Known sources.
- **Part I's filed text** (board issue #45867, claimed). I read it read-only from the board copy of
  the worker that is triaging it, which has no brief yet.
  - Its section list is §§1.1–1.10, 2.1–2.11, 3.1–3.14, 4.1–4.11, 5.1–5.16, 6.1–6.16, 7.1–7.17 and
    §8. Every Part I section that Part II's (P1)–(P8) names exists there with the content claimed:
    - §1.1 has the laws (R1)–(R9) and §1.6 the 23 validity laws;
    - §2.5 defines off, §§2.8, 2.10, 2.11 are as named, and §§4.2–4.6 give Y(a) and the drop;
    - §4.11 is simultaneous refinement, §5.12 defines sound arenas and §5.14 the mean pairing;
    - §§6.1–6.3 define balanced, strong and central sequences, §6.5 gives the bounds, and §§6.7–6.10
      and §6.13 give the limits.
  - Part I defines central sequences (§6.3) but does not prove that they exist. Its §6.15 makes
    plans central only under refinements with ‖G(K)‖ → 0, which is a different statement.
- **Part III's issue text** (#45869, saved by the same worker): it cites Part II §1(c)–(f), §7(e),
  §7(g) and §7(l), and nothing else of Part II. Its proof of the frame theorem (its §6) rests on
  §7(l).

## Consolidation (step 0)

**Compared by object** against every open target and design listed.

- No other open item treats Gaussian matrix frames and their designs on Mat_m, noise laws (clipped
  Gaussian matrices almost invariant under small symmetric translations), or the sign coupling and
  gain of plans. Nor does any treat compression of plans, the perturbation theorem, scoring rules
  or central sequences.
- Closest by vocabulary, all different objects:
  - GaussianFamiliesOfFlags I/III (#46258/#46259): a calculus of flags on rank lattices. Its
    "Gaussian case" is the clip of a flag.
  - AnalyticRankFromPrimeSums (design, blocked): its "clipped covariance" is ∫ clip_a(z₁)clip_b(z₂)
    dG_θ for scalar clips.
  - HeightBoundedTensorPrices: Gaussian width of convex sets.
  - QuadraticDistanceLattices and SlopeLawsAndMaximisers III. QuadraticDistanceLattices' brief
    already says SimultaneousGaussianFrames has no lattice order.
  - RandomMatrices (main): GOE and Wishart spectra, with no translation-invariant laws.
- **Parts I and III** (#45867, #45869) were filed with Part II as three parts with explicit,
  disjoint contents:
  - Part I: structures, plans and the definition of central sequences.
  - Part II: the existence of central sequences.
  - Part III: the frame theorem.

  They share notation and a direction of supply, Part I → II → III, but no statement. So there is
  no merge.

## Ownership search (step 1)

- **Main.** I grepped `content/TauCetiRoadmap/*/README.md` for: noise law, clipped Gaussian,
  truncated Gaussian matrix, central sequence, translation-invariant, almost invariant, Gaussian
  matrix frame, diagonal sign, sign vectors, total variation distance between, Gaussian shift,
  shifted Gaussian. None of the hits is these objects:
  - "noise law" is the Markov-chain noise of CouplingFromThePast and Glauber dynamics;
  - "central sequence" is the von Neumann algebra notion;
  - "clipped Gaussian" is a scalar clip (MalliavinSteinAndFourthMoment, StandardDistributions
    §10.9);
  - "Gaussian shift" is LAN experiments in MathematicalStatisticsAsymptotic.
- **Open PR heads plus main.** I used `roadmaps grep --fixed -i --readme-only` with one phrase per
  call: SimultaneousGaussianFrames, noise law, Gaussian frame, matrix frame, central sequence,
  clipped, Gaussian-Gram, diagonal choice, flat frame, sign point, frame theorem, quadratic test.
  - SimultaneousGaussianFrames and Gaussian frame: no match anywhere.
  - matrix frame: "trace-zero matrix frame" in ReductiveGroups.
  - central sequence: operator algebras.
  - Gaussian-Gram: StandardDistributions §6.4 at PRs #7877 and #9330.
  - diagonal choice: ContinuousRankLatticesAndFiltrations 11.5(a), RealisationOfMatrixRankFunctionals
    and MUNR, none of them a duplicate.
- **Board packages.** `SimultaneousGaussianFrames` appears only in homonym notes (the PACP III and
  SAD IV briefs on "charge", and the QuadraticDistanceLattices brief).
- **Libraries.** Tau Ceti and Mathlib at the pins have no noise-law, frame or plan objects. The
  Tau Ceti Gaussian folder has no total-variation statement for shifted Gaussians. Its
  ShiftInequality.lean gives the Φ(t ± ‖δ‖) form, from which the sharp translation bound follows.

So the target is not a duplicate.

## Part II and name (steps 2, 4)

**Part II.** The target goes on from SimultaneousGaussianFrames in the same direction. It proves the
existence of the sequences that Part I §6.3 defines, it uses only Part I's objects, and the filer
named it Part II. The family precedent is a part-ii verdict on a base that is still a board target
(CoherentArithmeticCategories Parts II/V, TensorAbelianEnvelopes Parts II/III/VI).

**Name.** SimultaneousGaussianFramesPartII is used by no roadmap on main (checked under
`TauCetiRoadmap/` and `Completed/`), by no open PR (`roadmaps list`: 563 lines, no match), and by
no other board package. Part I has no package on the board's main or in this checkout. It exists
only as the other worker's triage folder.

## Generality (step 3)

The filed statements are already about arbitrary valid arenas. The one route-specific tuning is the
noise law, with dimension n^16, radius n^(−14) and scale n^(−13).

**G1, the general form.** I added the clipped-Gaussian theorem for every (m, σ, s) as a final
target beside the filed §6(d):

- support: A − 1 is positive semidefinite and ‖A‖ ≤ 3√m;
- translation error: √(2/π)·s/σ + 4σ⁴(2m³ + m²), for bounded measurable f.

I checked it:

- **Support.** By the filed §6(b) route: ‖YᵀY‖ ≤ 1 gives |Yx| ≤ |x|, so ‖Y‖² ≤ m.
- **Translation.** A(Y) + H = A(Y + H) for symmetric H. The sharp shift bound on ℝ^(m²) then gives
  (2/√(2π))·M·‖H‖/σ.
- **Clipping.** It costs 2M·P(cost > 1) ≤ 2Mσ⁴E‖GᵀG‖², twice.
- **Mean cost.** E‖GᵀG‖² = Σ_ij (m(1 + δ_ij) + m²δ_ij) = 2m³ + m², by the mean νS and covariance
  ν(S_ik S_jl + S_il S_jk) of StandardDistributions §6.4.
- **The instance.** m = n^16, σ = n^(−13), s = n^(−14) gives √(2/π)/n + 8/n⁴ + 4/n^20, which is at
  most the filed 4/n + 24/n⁴.
- **The optimized corollary.** σ = (s/m³)^(1/5) gives error < 13·s^(4/5)m^(3/5), since
  √(2/π) + 12 < 13.

The brief also recommends stating §5 for a noise law of any dimension and radius, with the multiple
λ = √(ms).

## Mathematics spot-checked

| Filed item | Check |
|---|---|
| §3(a) | E_z Q(Z(ε, z)) = c₀Q(ε, ε) + (1 − c₀)(tr A + tr C) − c₀ tr B for Q = A(x) + B(x, y) + C(y); this equals the filed right side. The m = 2 Check agrees. |
| §3(e) | Steps (e1)–(e3) chain to the stated inequality. |
| §3(h), (i) | Π over all sign vectors is 1; λ(m, R) = 2^(N+1)N²m·flat(m, R + m). |
| §4(b), (c) | ρ_2 = 1, ρ_4 = (1 + 2/m)², E‖Ĉ(p_w)‖² = S/m. |
| §5 Step 4 | (a + b)(c + a) ≤ τ(a² + b²) + τ⁻¹(c² + a²) matches bud. |
| §6(b)–(d) | The constants agree (tail 2κ₄/n⁴, translation 4/n). |
| §7(d) | Each term of E_w tl tends to 0: τL̄/N² = N^13·L̄ and τ⁻¹J̄/N² ≤ 16S/N. |
| §7(h) | 2γS − S²/2 ≤ 2γ². |
| §7(j) | E_w asc = tsc − (ρ_4 − 1)Q₄ − Σ a_j(ρ_(2j+2) − 1)M_j − 2c₀²S/m. |

No error was found.

## Suppliers (step 5)

Every cited section was read where it stands.

- **StandardDistributions** (main): §5.3 (affine maps, independence, orthogonal projections), §6.4
  (Gaussian-Gram mean and covariance), §10.4 (chi moments, Gaussian radii) and §12.1 (direction ⟂
  radius). The headings are at the same ids at the heads of PR #7877 and PR #9330.
- **RandomSums §1.1** (`polar_law`): independent symmetric scalars are moduli times independent Haar
  units, which over ℝ are uniform signs.
- **RandomizedSmoothing §1.3** (`lipschitzWith_smooth`): constant (σ√(2π))⁻¹ for [0, 1]-valued
  measurable f, as §1.1 defines.
- **GaussianLinearModels §2.2** (`integral_inner_apply_add`).
- **BooleanFunctionAnalysis §1.1** (Walsh means).
- **MetricUltraproductsOfNormedRings**, read with `roadmaps show` at #7675 (head bab5dad): **there
  is no §6(b)**.
  - Its Layer 6 is §§6.1–6.5 on normed fields.
  - The diagonal choice along a filter (l, n → ∞, decreasing P_m(i) nonempty for l-most i) is
    **§5.1**. It matches the filed (e1) exactly through the sets P_m(n) of the route. The
    NonstandardExtensionsAndTransfer brief cites the same §5.1.
  - The brief records the correction. Part III's filing repeats "§6(b)", which is a note for its
    triage.
- **Declarations, grepped at the pins**, all present:
  - Mathlib `Matrix.frobeniusNormedAddCommGroup` (scope `Matrix.Norms.Frobenius`),
    `Matrix.IsHermitian.eigenvectorBasis`, `mulVec_eigenvectorBasis`, `eigenvectorUnitary` and
    `Matrix.PosSemidef.eigenvalues_nonneg`.
  - Tau Ceti `TauCeti.Probability.map_affine_multivariateGaussian`,
    `Submodule.map_orthogonalProjectionOnto_prod_stdGaussian`, `Submodule.map_add_prod_stdGaussian`,
    `ProbabilityTheory.iIndepFun.hasLaw_pi_mul_gaussianReal_of_abs_eq_one`,
    `TauCeti.Probability.integral_eq_integral_expect_sign`, `expect_units_apply_mul_apply` and
    `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm`.
  - Also `integral_id_wishartGramMeasure`, `covariance_coe_apply_wishartGramMeasure`,
    `integral_pow_chiMeasure`, `stdGaussian_map_norm`, the ShiftInequality theorems, and
    `TauCeti.integral_inner_toEuclideanLin_sub_integral_eq_trace_mul_covMatrix`.
- **Not at the Tau Ceti pin** (grep: no declaration): `lipschitzWith_smooth`, `polar_law`, the GLM
  §2.2 name and the BFA §1.1 classification. These suppliers are roadmap text. The brief names
  library fallbacks for each.
- **Additions.** The filing asks no supplier for one, and none is recorded.

## Sources (step 6)

**Keys.** I reused the collection's keys OAI26lib and OAI26RHE at commit 25d68c0, the same as in
the SlopeLawsAndMaximisers, AbelianCategoriesWithLength and other packages.

**OAI26lib.** Twenty-two library files were read through the sources service at that commit:
Frames/{Mat, Defs, Evaluation, MatrixFrame, Flat, SignFrame, Hat, Compass, Compress, Perturb,
NoiseSupport, Noise, Money, Score, Gain, Diagonal, Line} and Gauss/{Radial, Translate, Projection,
Signs, Defs}. Locators checked, with file line = extraction line − 4:

- OAI26lib Mat.lean: extraction lines 29–41 give §1(a) at file lines 25–37. Lines 54–69 give
  `Noise`/`HasNoise` at 50–65.
- OAI26lib Noise.lean, line 143: `hasNoise`.
- OAI26lib Gain.lean: line 29 for `Line.select_avg` (file line 25), 114 for `gain` (file line
  110), 133 for `Strong.central` (file line 129).
- OAI26lib Score.lean: line 220 for `Gain.full` (file line 216), 250 for `Gain.central` (file line
  246), 208 for `def Gain` (file line 204).
- Gauss/Defs.lean: `Pleasant` (strong measurability on separable subsets plus polynomial growth) and
  `Nice` (finite, Borel, second countable, all moments). These confirm the filing's "tame" and "all
  moments finite".

**OAI26RHE.** I read the manuscript PDF for the comparison. Printed page = page position: the
running head "746 The Riemann hypothesis…" sits under the page marker 746, at OAI26RHE line 37966.
Locations:

| Item | OAI26RHE line | Printed page |
|---|---|---|
| Definition 7.35 | 37970 | 746 |
| Definition 7.36 | 37990 | 746 |
| Theorem 7.37 | 38022 | 747 |
| (7.31) | 38147 | 749 |
| (7.32) | 38168 | 750 |
| (7.33) | 38229 | 751 |
| (7.34) | 38315 | 752 |
| (7.35) | 38359 | 753 |
| (7.36) | 38451 | 755 |

The filed nine-point comparison agrees with the manuscript's proof, which minimises S − D, couples
correlated samples, and perturbs 2·1 by a Gaussian matrix of deviation 1/(100√m) with errors
m^(−200).

**Manifest.** The service did not write authors, title, year, venue or version_note into the
manifest, so I added them by hand. `sources check` then reported 0 problems.

## Notes for the design

- **Part I is undesigned.** Part I's ids are not fixed. Cite in the bare form until Part I has a
  design, take the ids from that design, and schedule Part I → Part II → Part III in the merge order.
- **Ids.** Use the family convention of minor id = filed § number (1.1–1.4, 2.5–2.7). Part III's
  citations then land on 1.1(c)–(f), 2.7(e), 2.7(g) and 2.7(l).
- **Homonyms to resolve:** Γ (three uses), τ (Part I's shift τ_w, τ_n and n^15), π, D/Δ, "frame"
  and "compression".
- **Suggested.lean.** The headline needs Part I's valid arenas, which are declared in no library.
  Statable now against Mathlib: G1 and target 3, 1.1(c)/(d), 1.2(b), 1.3(a) and 2.6(a).

## Suspicious text

None. The filed text and the issue copies contain no instruction aimed at the worker.
