Verdict: part-ii
Name: PositiveHermiteInterpolationPartII
Base: PositiveHermiteInterpolation
Owner: none

# Positive Hermite interpolation, Part II: the Blaschke product of the nodes, contour isolation of clusters, strip inversion, a positive majorant from random signs, translated packets, and the iteration that proves the theorem

## Scope

This is Part II of PositiveHermiteInterpolation (PH). The base's triage merged as `design` on the
board (`packages/PositiveHermiteInterpolation/target.md`). It owns the weighted smooth spaces 𝓔_a,
logarithmic sparsity, the interior corkscrew condition and the matching of transform derivatives.
Its Boundaries give the positive Hermite interpolation theorem (A0 Theorem 6.4), and everything the
theorem needs beyond those four sections, to this part. This part starts where the base stops: it
states the theorem in the base's vocabulary and proves it. The filed text
(`packages/PositiveHermiteInterpolationPartII/filed.md`) is the specification. The report
(`reports/TARGET-PositiveHermiteInterpolationPartII.md`) records the searches and checks.

**Why `part-ii` and not a merge.** The base is the only open board entry with the same objects. It
is narrower and comes first, and it cites none of this part's objects, so this part continues it.
Nothing on main, in an open roadmap pull request, in a board package or at the pins states any of
the following (report, "Searches"):
- the theorem;
- the Blaschke product of logarithmically sparse imaginary nodes on a strip, with a lower bound on
  rectangle boundaries;
- Gaussian contour isolation of clusters;
- a positive majorant with prescribed transform zeros built from a Rademacher series;
- the packet, step and iteration scheme.

**What this part owns.** Two layers, as filed, each named by its mathematics. The minor id is the
filed § number (C1).

- **Layer 1: the Blaschke product of the nodes, contours, cluster transforms, strip inversion.**
  - 1.1: the half-plane Blaschke factors β_y with zero iy (Re z > −R/2, R = 4(b + 1)), and the
    product B_m. Factor bounds; convergence, zeros of exact order m(y), and |ΔB| ≤ 1 on
    |Re z| < b + 1.
  - 1.2: the choice of contours. Heights h_n ∈ [n, n + 1/2] avoid the nodes, and
    |B_m| ≥ W(n)^{−M} on each ∂Q_n, with M depending only on (a, b, D). Systems of boxes and
    clusters.
  - 1.3: the Gaussian cluster transform C_nF, its bound, and its holomorphy and jet identities. The
    Hermite contour formula is stated here in general (C4).
  - 1.4: functions with a Gaussian bound on a strip, and their inverse transforms bounded in 𝓔_b.
    This is an instance of the inversion addition of C3.
- **Layer 2: the positive majorant, packets, one step, the theorem.**
  - 2.5: the Rademacher series theorem (general, C4), the weighted Young inequality and the
    convolution theorem for the bilateral transform (general statements), and the φ_b average.
    Positive majorants for (b, m), their existence with ‖q‖_{b,k} ≤ C_k·e^{H/δ}, and adding the
    majorant.
  - 2.6: lifts and peaks on boxes, the packet conditions, and the existence of packets.
  - 2.7: steps kept in E, one step, and the contracting step.
  - 2.8: the iteration, the working form with label equality, and the theorem.
- The filed §9 (comparison with A0) is prose, not an item.

**Boundaries.**
- **Cited from the base, never restated.** PH §§1–4 (base ids 1.1–1.4): the spaces 𝓔_a, their
  seminorms and p_{w,k}, translates, transforms and their bounds, inversion on Re z = 0, cutoffs,
  normal summability, logarithmic sparsity and the kernel bound, the corkscrew condition and its
  translation, matching with its rules, offsets and sums over clusters. This part uses nothing of
  base 2.5 or 3.6.
- **A0 Corollary 6.5** (Artin zeros) belongs to neither part. It is named in §9 only.
- **Half-plane Blaschke products with infinitely many zeros** are Tau Ceti's
  (`TauCeti.upperHalfPlaneBlaschkeProduct` and its lemmas), with the theory of meromorphic inner
  functions in DiracScatteringAndNonlinearFourierTransform §7.1. 1.1 uses them through the
  substitution ζ = i(z + R/2). Finite disc products (ConformalMappingPartII §§3.1–3.2) are
  comparison only.
- **Almost sure convergence of Σ a_i ε_i** is SeriesOfIndependentRandomVariables §3.4. Tau Ceti now
  proves it as `TauCeti.Probability.ae_exists_tendsto_sum_mul_rademacher_iff`.
- **The inverse transform on a strip with weighted derivative bounds** is a supplier addition (C3),
  not this part's.

**Constraints for the design.**

- **C1, ids.** The minor id is the filed § number: 1.1–1.4 (§§1–4) and 2.5–2.8 (§§5–8). Lettered
  clauses keep their filed letters, so filed §7(c) is 2.7(c). The README publishes this map.
- **C2, the base's ids.** The filing cites the base as "PH §k(x)". The base's C1 makes that
  PositiveHermiteInterpolation 1.k(x) for k = 1–4 (filed §4(d) = base 1.4(d)).
  - The base has an accepted triage only. It must precede this part in the merge order.
  - Re-read the base's design README, where one exists, before writing a Needs line.
  - The base's G1 (offsets with no decay hypothesis) may replace the decay bookkeeping in 2.8(c).
    Its G3 (𝓔_a is Fréchet) is not needed here.
  - The base states no clause of Theorem 6.4, so no citation runs back.
- **C3, the inversion addition: cycle in the filed placement.** The filing asks for an addition to
  ProbabilisticAndMetricNumberTheoryPartII §2.5 (weighted derivative bounds for the inverse
  bilateral transform on |Re z| < b), and its route calls the transform identity "an instance of
  MellinTransformOnWeightedSpaces §3.2". But MellinTransformOnWeightedSpaces §1.2 has
  ProbabilisticAndMetricNumberTheoryPartII §2.5 on its Needs line. An addition to §2.5 that cites
  MellinTransformOnWeightedSpaces would therefore point upward and close a cycle. Split by clause
  (Suppliers, A1):
  - line independence and the transform identity are MellinTransformOnWeightedSpaces §3.2, read
    through the Mellin adapter of §2.5: cited;
  - the order-0 bound is `TauCeti.norm_mellinInv_le`: cited;
  - C^k regularity, the derivative formula and sup_{x, l≤k} e^{b|x|}|g^{(l)}(x)| ≤ A_k/(2π) are new:
    the addition.

  Recommended home: a new section of MellinTransformOnWeightedSpaces Layer 3, after 3.2 (3.3, the
  next free id). It cites §3.2 and ProbabilisticAndMetricNumberTheoryPartII §2.5, both earlier.
  Fallback: keep it in §2.5 with a route through Tau Ceti and Mathlib alone, naming
  MellinTransformOnWeightedSpaces nowhere in the unit. 1.4 then cites the addition where it lands.
- **C4, general results stated in this part.**
  - **Hermite contour formula (1.3).** State it over Tau Ceti's cycles, `TauCeti.Contour.Cycle`:
    formal sums of absolutely continuous closed curves, with `windingNumber`,
    `IsNullHomologous` and `trace`. This replaces the filed "piecewise C¹ cycle". Piecewise C¹
    curves enter through `TauCeti.IsPiecewiseC1On.absolutelyContinuousOnInterval`. The route is
    `TauCeti.Contour.Cycle.cauchyIntegralFormula_nullHomologous`,
    `TauCeti.Contour.Cycle.homologyCauchyTheorem` and
    `TauCeti.Contour.Cycle.differentiableOn_integral_div_sub`, the last for the holomorphy of r
    off Γ. ∂Q_n is one closed curve, so the instance is the special case of a single curve.
    Comparisons, with no edge needed: RungePhenomenonAndLebesgueConstants §3.1, ArithmeticInterpolationDeterminants §1.1
    and `AnalyticOnNhd.exists_polynomial_sub_eq_prod_pow_mul_and_iteratedDeriv_eq`.
  - **Rademacher series theorem (2.5(a)).** State it for a countable index set, as filed.
  - **Weighted Young inequality and convolution theorem (2.5(b)).** State them as filed (a
    submultiplicative continuous weight w > 0 on ℝ, ν a positive measure).
  - The short general facts of §5 stay in place.
- **C5, cite what the pins already have.** The filed routes sometimes re-derive library facts:
  - holomorphy of the library product off the closure of its poles:
    `TauCeti.differentiableOn_upperHalfPlaneBlaschkeProduct`, not
    `TendstoLocallyUniformlyOn.differentiableOn` by hand;
  - pointwise convergence: `TauCeti.hasProd_upperHalfPlaneBlaschkeProduct`;
  - the Rademacher law's moment generating function cosh t: `TauCeti.Probability.mgf_rademacherMeasure`;
  - a.s. convergence in a fixed enumeration: `TauCeti.Probability.ae_exists_tendsto_sum_mul_rademacher_iff`.
- **C6, conventions made explicit.** The base's C5 applies here too: state each rule with its
  hypotheses, and say where a conclusion holds only under the total conventions (peaks and lifts in
  2.6(a), the value ΔB(z, z) = B′(z), the sides of ∂Q_n integrated separately). Norms ‖·‖_{b,k}
  are stated only for families bounded in 𝓔_b.
- **C7, acceptance test.** Suggested.lean states, with `sorry`:
  - the theorem 2.8(c) and its general forms G1, G2;
  - the working form 2.8(b) and the contracting step 2.7(c);
  - the Rademacher series theorem 2.5(a) and the majorant existence 2.5(d);
  - the Hermite contour formula 1.3, the contours 1.2 and the product facts 1.1(c).

  The base has no Suggested.lean on main, so the file restates the base's simple definitions
  locally, with the base's meaning. These are: bounded in 𝓔_a (a Prop), ‖·‖_{a,k}, the transform as
  an integral, logarithmic sparsity, the gap, the corkscrew condition and matching. It defines B_m
  as a `tprod` of the factors. There is no sorry'd data and no `set_option`. Imports are the Mathlib
  and Tau Ceti modules used: Blaschke products, contour cycles, Rademacher law, complex MGF.
- **C8, locators.** Source lines become file and declaration names, never line ranges. For example:
  - P1/Padding.lean (positive_hermite_interpolation, padding);
  - P1/Interpolation/Step.lean (one_step, contracting);
  - P1/Interpolation/Contours.lean (choose_boxes).

## Final targets

Notation is the base's. W(t) = 2 + |t|. m : ℝ → ℕ is a multiplicity function. A family is a map on
a set J of labels, possibly empty or infinite. 𝓔_a, ‖·‖_{a,k}, τ_t, f̂, "bounded in", "matches
along m" and the corkscrew condition are base 1.1–1.4. Locators point to OAI26AHPI (manuscript A0,
by printed number) and to OAI26AHPIlib (files under lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD).

1. **Positive Hermite interpolation** (2.8(c); A0 Theorem 6.4 with (6.3), (6.4), p. 23;
   P1/Padding.lean positive_hermite_interpolation).
   - Hypotheses: 0 < a < B, C ≥ 1, D > 0.
   - Conclusion: there are k ∈ ℕ, H > 0 and M_j > 0, depending only on (a, B, C, D), with the
     following property.
   - For every even m that is logarithmically sparse with constant D and has gap δ from zero, every
     E ⊆ ℝ and T ∈ ℝ with E satisfying the corkscrew condition at T with constant C, every J, and
     every real family f on J bounded in 𝓔_a, there are a real family P on J and reals c_0, c_1, …
     with:
     - P bounded in 𝓔_B, P ≥ 0, and P_h(x) = 0 for x ∉ E;
     - for all real γ, l < m(γ) and h ∈ J, the l-th derivative of P̂_h − f̂_h at iγ is c_l if γ = 0
       and 0 otherwise;
     - ‖(x ↦ P_h(T + x))_h‖_{B,j} ≤ M_j·e^{H/δ}·e^{a|T|}·‖f‖_{a,j+k} for all j.

   Headline. T1.
2. **Working form and iteration** (2.8(a)–(b); A0 proof of Theorem 6.4, pp. 27–28; P1/Padding.lean
   padding and the iteration lemmas).
   - Hypotheses: 0 < a ≤ B, C > 0, D > 0.
   - The conclusions of 1 hold with "matches f along m" in place of the offset clause, and with
     P_i = P_j whenever f_i = f_j.
   - (a) Iteration: a step map with S_0 ≤ 1/2 gives P = Σ_i P(F_i), with F_{i+1} = g(F_i), and
     ‖P‖_{B,j} ≤ R_j·e_{j+k}·‖f‖_{a,j+k}, where e_0 = 2 and e_{j+1} = 1 + S_{j+1}e_j.

   Headlines. T1.
3. **One step and the contracting step** (2.7(b)–(c); A0 Lemma 6.11, p. 26, and Remark 6.12, p. 28;
   P1/Interpolation/Step.lean one_step, contracting).
   - Hypotheses: 0 < a ≤ B, C > 0, D > 0. There are k, H > 0 and R_j, S_j > 0, depending only on
     (a, B, C, D).
   - (b): for all m, δ as in 1, all A ≥ 1, all E with the corkscrew condition at 0 with constant C,
     and all J, there are maps f ↦ (P(f), g(f)), fixed before f. Each (f, P(f), g(f)) is a step
     with data (a, B, E, m, k, (R_j e^{H/δ + (a+B)CA})_j, (S_j e^{H/δ − A})_j), as defined in
     2.7(a).
   - (c): the same with R_j e^{H′/δ}, H′ = (1 + (a + B)C)H, and S_0 ≤ 1/2.

   Headlines. T1.
4. **Packets** (2.6(c); A0 Lemma 6.10 with (6.7), p. 25; P1/Interpolation/Packets.lean).
   - Hypotheses: 0 < a ≤ b, D > 0. There are M ∈ ℕ, K_{k,l} > 0 and H > 0, depending only on
     (a, b, D).
   - For every even m that is logarithmically sparse with constant D and has gap δ, every J and
     every (u_n)_{n∈ℤ}, there are maps f ↦ (v_n(f), p_n(f))_n giving packets for
     (a, b, H/δ, M, K, m, f, u) (2.6(b)(1)–(5)) whenever f is bounded in 𝓔_a.
   - The peak bounds of 2.6(a) (A0 (6.6)) are clauses.

   Headline. T1.
5. **Positive majorant** (2.5(d); A0 Lemma 6.7, p. 24; P1/Interpolation/Majorant.lean).
   - Hypotheses: b > 0, D > 0. There are H > 0 and C_k > 0, depending only on (b, D).
   - Every even m that is logarithmically sparse with constant D and has gap δ has a q bounded in
     𝓔_b with the following properties:
     - q ≥ e^{−b|x|};
     - q̂^{(k)}(iy) = 0 for all y ≠ 0 and k < m(y);
     - ‖q‖_{b,k} ≤ C_k e^{H/δ}.
   - The explicit H and C_k of the filing are clauses.

   Headline. T1.
6. **Rademacher series theorem** (2.5(a); general statement; P1/Interpolation/Rademacher.lean has
   the instance used).
   - Setting: I countable, d : I → ℝ with Σ d_i² < ∞, and (ε_i) independent Rademacher.
   - X = Σ_i ε_i d_i converges unconditionally in L², and almost surely in each fixed enumeration.
   - E X² = Σ d_i² and E|X| ≤ ‖d‖₂.
   - E e^{zX} = Π_i cosh(z d_i) is entire, and factors over every partition of I into two sets.
   - For real t, E e^{tX} = sup over finite s of Π_{i∈s} cosh(t d_i), and this is at most
     exp(t²‖d‖₂²/2).

   Headline (general statement).
7. **Hermite contour formula** (1.3; general statement, stated as in C4).
   - Setting: open sets V ⊆ U ⊆ ℂ; a cycle Γ with trace in V, null-homologous in V, with winding
     number 0 or 1 about every point off its trace; B holomorphic on U and nonzero on the trace; F
     holomorphic on V.
   - H(z) = (2πi)⁻¹∮_Γ ΔB(z, w)F(w)/B(w) dw is holomorphic on U.
   - r (ΔB replaced by 1/(w − z)) is holomorphic off the trace.
   - Off the trace: F − H = B·r where the winding number is 1, and H = −B·r where it is 0.
   - Hence H agrees with F to each zero order of B inside, and vanishes to that order outside.

   Instance: 1.3(c) on ∂Q_n, with w ↦ e^{(w−z)²}F(w) in place of F. Headline (general statement);
   T1 for the instance.
8. **Contours** (1.2; A0 Lemma 6.8 and Definition 6.9, p. 25; P1/Interpolation/Contours.lean
   choose_boxes).
   - Hypotheses: 0 < a ≤ b and D > 0. There is M ∈ ℕ, depending only on (a, b, D), with the
     following property.
   - For every m that is logarithmically sparse with constant D there are heights (h_n)_{n∈ℤ}
     with:
     - n ≤ h_n ≤ n + 1/2;
     - m(h_n) = 0, and each node lies in exactly one (h_n, h_{n+1});
     - |B_m(z)| ≥ W(n)^{−M} on ∂Q_n, where Q_n = [−a/2, a/2] × [h_n, h_{n+1}].

   Headline. T1.
9. **The Blaschke product of the nodes** (1.1(c); A0 (6.5), p. 24; P1/Interpolation/Blaschke.lean,
   P1/Interpolation/Cluster.lean).
   - Hypotheses: b ≥ 0, R = 4(b + 1), m logarithmically sparse with constant D.
   - On |Re z| ≤ b + 2 the product B_m converges and |B_m| ≤ 1.
   - B_m is holomorphic on |Re z| < b + 2 and vanishes at iy to order exactly m(y).
   - For b > 0 and |Re z|, |Re w| < b + 1, |ΔB_m(z, w)| ≤ 1.

   Definition and T1.
10. **Strip inversion** (1.4(b); A0 Lemma 6.10, p. 25; P1/Interpolation/Inversion.lean).
    - Hypothesis: every G_j (j ∈ J) has Gaussian bound N at height t on |Re z| ≤ b.
    - Then (G_j^∨)_j is bounded in 𝓔_b, with ‖G^∨‖_{b,k} ≤ e^{kb+(k+1)²/2}W(t)^k N.
    - The transform of G_j^∨ equals G_j on |Re z| < b.

    Definitions and T1, as the instance of the addition A1 (C3).

**General forms.** These are final targets beside the filed ones (brief rule 3). Each filed form is
an instance.

- **G1, no evenness.** Theorem 1 holds for every logarithmically sparse m, even or not, with
  constants (k, H, M_j) obtained from (a, B, C, 3D).
  - Route. Apply 1 to m*(y) = max(m(y), m(−y)). For finite s ⊆ [u, u + 1],
    Σ_{y∈s} m*(y) ≤ D log W(u) + D log W(−u − 1), and W(−u − 1) ≤ (3/2)W(u) with log W ≥ log 2.
    So m* is even, logarithmically sparse with constant 3D, and has the same gap δ.
  - Matching along m* implies matching along m ≤ m*.
  - The evenness of A0 (symmetric Γ) is a convenience of the proof, not of the statement.
- **G2, a ≤ B and C > 0.** Theorem 1, with its offsets and the label clause P_i = P_j when
  f_i = f_j, holds for 0 < a ≤ B and C > 0.
  - Route. 2 gives P matching f along m, bounded in 𝓔_B ⊆ 𝓔_a. Base 1.4(c) at a > 0 (or the base's
    G1, with no decay hypothesis) gives the offsets.
  - The filed restriction a < B, C ≥ 1 is A0's (Definition 6.3 takes C ≥ 1), and §9 of the filing
    itself notes that §§7–8(b) allow a = B and C > 0.

## Suppliers

**Base.** PositiveHermiteInterpolation (accepted board triage; design to come), 1.1–1.4 (C2). It must
precede this part in the merge order.

**Roadmaps on main.** Each section below was read on main (report, "Suppliers").
- **MellinTransformOnWeightedSpaces §3.2** (transform-side inversion). For F holomorphic on a strip
  with uniform decay and integrable lines, mellinInv c F does not depend on c, and its Mellin
  transform converges absolutely to F. Through the Mellin adapter below, this is the transform
  identity of 1.4 and clause (i) of A1.
- **ProbabilisticAndMetricNumberTheoryPartII §2.5** (two-sided Laplace and Mellin adapters). It
  gives the two-sided transform as `TauCeti.HasLaplace f s z volume` at s = −z, the Mellin adapter
  u = e^t, translation, and holomorphy on strips.
- **DiracScatteringAndNonlinearFourierTransform §7.1** (meromorphic inner functions). It gives the
  half-plane factor b_λ(z) = (z − λ)/(z − conj λ), and the normalised product with its Blaschke
  condition. 1.1's factors are these after ζ = i(z + R/2).
- **SeriesOfIndependentRandomVariables §3.4** (series with random signs). Σ a_i ε_i converges a.s.
  iff Σ a_i² < ∞. Tau Ceti proves it as `TauCeti.Probability.ae_exists_tendsto_sum_mul_rademacher_iff`;
  cite the declaration.
- **Comparison only:**
  - ConformalMappingPartII §§3.1–3.2 (finite disc products);
  - RungePhenomenonAndLebesgueConstants §3.1 (the Cauchy-kernel case of Hermite's formula, simple
    nodes);
  - ArithmeticInterpolationDeterminants §1.1 (polynomial Hermite jets);
  - TemperedDistributionsHomogeneousAndPrincipalValue §4.3 (the L² Paley–Wiener theorem for a
    strip, a different statement from A1).

**Addition requested by the filing, searched clause by clause (C3).**
- **A1. The inverse bilateral transform on a strip with weighted derivative bounds.**
  - Hypotheses: b > 0, k ≥ 0, F holomorphic on |Re z| < b, F(σ + iy) → 0 uniformly on closed
    substrips, y ↦ max(1, |σ + iy|)^k F(σ + iy) integrable for |σ| < b, and
    A_k = sup_σ ∫ max(1, |σ + iy|)^k |F(σ + iy)| dy finite.
  - Then g(x) = (2π)⁻¹∫ e^{−iyx}F(iy) dy satisfies the clauses below.
  - Cited: (i) g is the inverse along every line |σ| < b, and ∫ e^{zx}g(x) dx = F(z) on the strip.
    This is MellinTransformOnWeightedSpaces §3.2 with ProbabilisticAndMetricNumberTheoryPartII §2.5;
    at the pins, `TauCeti.mellinInv_eq_mellinInv_add_sum_residue_of_norm_le` and
    `TauCeti.mellin_mellinInv_eq`.
  - Cited: (ii) e^{σx}|g(x)| ≤ (2π)⁻¹∫ |F(σ + iy)| dy, which is `TauCeti.norm_mellinInv_le`.
  - The addition: (iii) g is C^k, with g^{(l)}(x) = (2π)⁻¹∫ (−σ − iy)^l e^{−(σ+iy)x} F(σ + iy) dy,
    and sup_{x, l≤k} e^{b|x|}|g^{(l)}(x)| ≤ A_k/(2π).
  - Searched: Mathlib (Fourier, Mellin), Tau Ceti `Analysis/MellinInversion`,
    `Analysis/LaplaceTransform/*` (Bromwich, Fourier, Uniqueness) and `Analysis/MellinTransform/*`;
    MellinTransformOnWeightedSpaces Layers 2–3; ProbabilisticAndMetricNumberTheoryPartII §2.5;
    TemperedDistributionsHomogeneousAndPrincipalValue §4.3; and `roadmaps grep` on main and at the
    open heads.
  - Home: MellinTransformOnWeightedSpaces Layer 3, a new 3.3 (recommended). Fallback: the filed
    ProbabilisticAndMetricNumberTheoryPartII §2.5, without MellinTransformOnWeightedSpaces.

**General results stated here (C4), with no owner found.**
- The Hermite contour formula.
- The Rademacher series theorem. It extends Mathlib
  `ProbabilityTheory.HasSubgaussianMGF.sum_of_iIndepFun` from finite sums; Tau Ceti has only the
  single law's moment generating function and finite sums.
- The weighted Young inequality and the convolution theorem for φ ∗ ν. Tau Ceti has
  `TauCeti.hasMellin_mellinConv` for two functions and measure convolutions on [0, ∞) only.

**Pinned libraries, by declaration.** Every name below was found at the pin (report, "Library
check").
- **Filed list, all present.**
  - Tau Ceti, Blaschke products: `TauCeti.upperHalfPlaneBlaschkeFactor`,
    `TauCeti.upperHalfPlaneBlaschkeProduct`,
    `TauCeti.hasProdLocallyUniformlyOn_upperHalfPlaneBlaschkeProduct`,
    `TauCeti.analyticOrderAt_upperHalfPlaneBlaschkeProduct`.
  - Tau Ceti, contours and Hermite interpolation: `TauCeti.Contour.rectangle_boundary_integral_eq_residues`,
    `TauCeti.analyticOnNhd_integral_of_dominated`, `Polynomial.ordinaryHermiteJet_bijective`.
  - Tau Ceti, Mellin inversion: `TauCeti.mellinInv_eq_mellinInv_add_sum_residue_of_norm_le`,
    `TauCeti.norm_mellinInv_le`, `TauCeti.mellin_mellinInv_eq`.
  - Tau Ceti, probability: `TauCeti.Probability.ae_exists_tendsto_partialSum_of_summable_variance`,
    `TauCeti.Probability.rademacherMeasure`, `TauCeti.Probability.integral_rademacherMeasure`,
    `TauCeti.Probability.integral_norm_sum_smul_sq_eq_sum_norm_sq`.
  - Tau Ceti, comparison: `TauCeti.blaschkeFactor`, `TauCeti.blaschkeProduct`,
    `AnalyticOnNhd.exists_polynomial_sub_eq_prod_pow_mul_and_iteratedDeriv_eq`,
    `Lagrange.X_sub_C_mul_interpolate_inv_sub`.
  - Mathlib, calculus and complex analysis: `iteratedDeriv`, `analyticOrderAt_mul`,
    `natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero`,
    `hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
    `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`, `Real.contDiff_fourier`,
    `Real.iteratedDeriv_fourier`, `Complex.differentiableOn_dslope`,
    `Complex.integral_boundary_rect_eq_zero_of_differentiableOn`,
    `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`,
    `Convex.norm_image_sub_le_of_norm_deriv_le`, `TendstoLocallyUniformlyOn.differentiableOn`.
  - Mathlib, products, measure and probability: `multipliable_one_add_of_summable`,
    `tprod_one_add_ne_zero_of_summable`, `Summable.hasProdLocallyUniformlyOn_one_add`,
    `MeasureTheory.exists_le_setAverage`, `MeasureTheory.lintegral_liminf_le`,
    `MeasureTheory.integral_integral_swap`, `ConvexOn.map_integral_le`,
    `Real.cosh_le_exp_half_sq`, `ProbabilityTheory.exists_iid`,
    `ProbabilityTheory.analyticOnNhd_complexMGF`, `ProbabilityTheory.iteratedDeriv_complexMGF`,
    `ProbabilityTheory.HasSubgaussianMGF.sum_of_iIndepFun`.
- **Found by this triage (C4, C5).**
  - Contour cycles: `TauCeti.Contour.Cycle`, `TauCeti.Contour.Cycle.cauchyIntegralFormula_nullHomologous`,
    `TauCeti.Contour.Cycle.homologyCauchyTheorem`,
    `TauCeti.Contour.Cycle.differentiableOn_integral_div_sub`,
    `TauCeti.IsPiecewiseC1On.absolutelyContinuousOnInterval`.
  - Blaschke products: `TauCeti.differentiableOn_upperHalfPlaneBlaschkeProduct`,
    `TauCeti.hasProd_upperHalfPlaneBlaschkeProduct`.
  - Probability: `TauCeti.Probability.mgf_rademacherMeasure`,
    `TauCeti.Probability.ae_exists_tendsto_sum_mul_rademacher_iff`.

## Consumers

- **No board target, package, open pull request or roadmap cites this part yet** (all 268 open
  board targets and designs were read; report, "Board").
- **The family's end goal**, LeadingTermsOfLFunctionsOfAbelianVarieties, exists nowhere yet and is
  named only.
- **A0 Corollary 6.5** (interpolation at the zeros of Artin L-functions) is the manuscript's
  application of Theorem 6.4. It belongs to neither part, and a later family roadmap that states it
  would consume 2.8(c).
- The ArtinHolomorphyAndDedekindConjecture targets (#37798–#37800) come from another development
  and cite neither part.

## Sources

Both are recorded in `packages/PositiveHermiteInterpolationPartII/sources.toml` (licence class
author-page, certified, Apache-2.0). They use the same keys as the base.

- **OAI26AHPI.** OpenAI, *Artin holomorphy and positive interpolation*, OpenAI Math Release
  preprint (December 25, 2026 edition; the filing's A0), commit 0364b3e, the same blob as at
  a2bbc6f. Printed pages equal page positions. Section 6 (pp. 22–28):
  - Theorem 6.4 with (6.3), (6.4), and Corollary 6.5 (p. 23);
  - Lemma 6.7 and the product (6.5) (p. 24);
  - Lemma 6.8, Definition 6.9 with (6.6), and Lemma 6.10 with (6.7) (p. 25);
  - Lemma 6.11 (p. 26);
  - the proof of Theorem 6.4 and Remark 6.12 (pp. 27–28).

  A0 is narrower than the filing, which is safe (report, "Manuscript"). A0 has finite nonempty J,
  closed E, C ≥ 1, discrete symmetric Γ with positive multiplicities, and constants C_j depending on
  δ without the form e^{H/δ}.
- **OAI26AHPIlib.** The collection's formal library at commit a2bbc6f (the P1/Interpolation files
  are the same blobs at 0364b3e), keyed by P1/Interpolation/Blaschke.lean. Files read:
  - P1/Interpolation/{Cluster, Contours, Inversion, Rademacher, CoinLaw/Average, Majorant, Packets,
    Step}.lean;
  - P1/Vertical.lean and P1/Padding.lean.

  They are read as text, not built. None of the eleven files contains `sorry`, `axiom` or `admit`.
  The filed line ranges match the declarations (report, "Locator check").
- Mathlib and Tau Ceti are cited by declaration. No text is missing, and no needs-references
  request was written.

## Risks

- **The base is not yet designed.** Its ids come from its triage's C1 (1.1–1.4). If its design
  renumbers, every Needs line here moves with it. This part's design must wait for, or re-read, the
  base's design README.
- **The filed addition placement is a cycle** (C3). Left as filed, the supplier graph would run both
  ways between ProbabilisticAndMetricNumberTheoryPartII and MellinTransformOnWeightedSpaces.
- **Size.** Eight sections of hard analysis, among them parameter-dependent contour integrals, an
  infinite product of normalised factors whose constants κ_y^{m(y)} must be shown to converge (1.1,
  the filed route does it at the non-node z = 1), and explicit constants in 1.2 and 2.5(d). The
  pins carry the heavy tools (homology Cauchy on cycles, rectangle residues, half-plane Blaschke
  products, Mellin inversion, the two-series theorem). No foundation far above the library is
  missing.
- **Total conventions.** Peaks, lifts and ΔB are defined with total conventions (C6). Careless
  statements would hold for junk reasons.
- **Machine-written, unrefereed sources.** The library proves every filed form without `sorry`, and
  I rechecked by hand (report, "Mathematics"):
  - the factor identity and the bound |β_y^n − 1| ≤ n(8 + 4NR(N + R))/W(y)²;
  - the peak bound of 2.6(a);
  - the Gaussian moment bound of 1.4(b);
  - the cosine zeros of the majorant;
  - the constants of the contracting step;
  - the induction Σ_{i<n}‖F_i‖_{a,j} ≤ e_j‖f‖_{a,j} of 2.8(a).
- **Homonyms.** A0 and the library write "room at T" for the corkscrew condition and "decay a" for
  "bounded in 𝓔_a". The library's structures Kept, Step, CoinLaw and Interpolant are this part's
  "kept in E", "step", the Rademacher law and "interpolant". The Tau Ceti `TauCeti.blaschkeProduct`
  is the disc product, not this one.
