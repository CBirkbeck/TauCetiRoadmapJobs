Verdict: part-ii
Name: SimultaneousGaussianFramesPartIII
Base: SimultaneousGaussianFrames
Owner: none

# Simultaneous Gaussian frames, Part III: rigidity of forms quadratic in each of two variables, the limit covariance of the optimizers of quadratic tests along an ultrafilter, the choice of frames in prescribed dense sets, and the proof of the frame theorem

Filed as board issue #45869. It is the closing part of a three-part roadmap:
- Part I, SimultaneousGaussianFrames (#45867), is a claimed target with no brief or design on this board yet. It defines
  cones with a pairing, arenas and their 23 laws, plans and their averages, and the traces on the two halves. It also
  states the frame theorem as a proposition (its §1.10) and proves calibration.
- Part II, SimultaneousGaussianFramesPartII (#45868), is a claimed target with no brief or design yet. It has the
  evaluation laws of Gaussian matrix frames and the existence of central sequences of plans (its §7(l)).

The design reads the whole filed text in `packages/SimultaneousGaussianFramesPartIII/filed.md`. This brief records the
verdict. It binds the design to the conventions C1–C9, the general statements G1–G3 and the notes N1–N4 below. The
report (`reports/TARGET-SimultaneousGaussianFramesPartIII.md`) records the searches and the checks.

The most important items:
- **Part III of SimultaneousGaussianFrames.** It starts where Parts I and II stop. Part I states the theorem and proves
  the first estimates. Part II brings the centres of the optimizers close to the comparison points in mean square. This
  part proves the theorem from those two parts:
  - the algebra of rigid functions (§1);
  - the limit covariance in mean (§§2–3);
  - the passage from rational to real parameters (§4);
  - the selection of one frame in prescribed dense sets (§5);
  - the frame theorem for every number ℓ of columns (§6).
- **No duplicate and no merge.** No roadmap on main or in an open pull request, no board package and neither pinned
  library states cones with a pairing, arenas of quadratic tests, rigid functions of two variables for a split form, or
  the frame theorem. The only open targets that name these objects are Parts I and II, which are this part's suppliers.
  The other uses of "frame theorem" in the library and the roadmaps are homonyms: the Breuil–Kisin frame theorem in
  CrystallineRepresentationsAndKisinModules §§5.4, 5.8, and VertexOperatorAlgebrasAndTensorCategories.
- **Two supplier numbers corrected (C4).** The filing's "NonstandardExtensionsAndTransfer §10(c)" is §5.10(c) at the
  head of #8484. Its "MetricUltraproductsOfNormedRings §6(b)" (the diagonal choice) is §5.1 at the head of #7675.
  MetricUltraproductsOfNormedRings §3.1 is the direct owner of "a bounded real family has exactly one limit along an
  ultrafilter".
- **One addition, to QuasirandomGraphs (main).** No roadmap and neither library has the density inequality for complete
  bipartite graphs (Jensen's inequality used twice). Tau Ceti has only the four-cycle case `TauCeti.DenseGraphLimits.sidorenko_cycleGraph_four`.
  The addition written in the filed §5 stands as an addition; §5(a) states its Gaussian case.

## Scope

**What this part owns.**
- *Layer 1, algebra (§1).* The following, on any real vector space:
  - real quadratic forms in the identity form f(x + ty) = f(x) + t²f(y) + t(f(x + y) − f(x) − f(y)), and their
    agreement with Mathlib's `QuadraticMap`;
  - closure under sums, real multiples, pointwise limits along proper filters, linear precomposition, means over a
    parameter, x ↦ λ(Q(x)) and x ↦ ‖φ(x)‖²;
  - translation along a zero of a nonnegative form.

  For the split form J(s, t) = s₁·t₁ − s₂·t₂ on V_ℓ = ℝ^ℓ × ℝ^ℓ: null vectors, half-orthogonality, rigid functions
  (§1(d)) with their values on null vectors (§1(e), (f)), hyperbolic triples, and the two-number formula of §1(g). G1
  adds the same statements on E₁ × E₂ for any two real inner product spaces.
- *Layer 2, the limit covariance (§§2–3).* For a plan of a valid arena (Part I), it owns:
  - the difference form H_ij(z, t) = ⟨g_i(z), g_j(t)⟩ − ⟨c(z), c(t)⟩ and its three pointwise bounds;
  - weights on frames and the weighted Gaussian means N^θ_ij, with their bounds (§2(c));
  - the alternating mean Alt_ij (§2(d)), the extra Gaussian column (§2(e)) and the identity of §2(f).

  For a ready sequence along 𝓤 (Part I §7.13) it owns α = (lim B_n)/4 and α > 0, the rigidity of the limit means, the
  formula Λ^θ = mass(θ)·τ, and the covariance in mean (§3(d)).
- *Layer 3, one frame of columns (§§4–5).* It owns the following.
  - The passage from rational to real parameters for properties closed along rational lines, for quadratic forms
    tending to 0, and for one-sided bounds with a lower bound (§4(a)–(c); G2 along every filter).
  - The bounds of §4(d), the rational tests (§4(e)) and their theorem (§4(f)).
  - The Gaussian case of the complete-bipartite inequality (§5(a)).
  - Tests, losses, weights, product weights and scores (§5(b)–(d)).
  - The transport to the identity plan and to a dense set (§5(e)), the choice of coefficients (§5(f)), passing the
    rational tests (§5(g)), and the selection theorem (§5(h)).
- *Layer 4 (§6).* The frame theorem for every ℓ ∈ ℕ, and with it the proposition of Part I §1.10.

**What it does not own.**
- Part I owns the following, cited and never restated: cones with a pairing and their geometry, arenas, gradings,
  refinements and the 23 laws; plans, their averages and their identities; the error and soundness; balanced, strong,
  central and ready sequences; calibration; the traces T_{i,1}, T_{i,2} and the rescaled plans; and the statement
  (Input, Output, the proposition) of the frame theorem (Part I §§1.8–1.10). The filed list "Taken from Part I" fixes
  what is used.
- Part II owns the following, cited and never restated: the Gaussian evaluation laws and the last column (Part II
  §1(c)–(f)); the choice of weights (§7(g)); the form of the diagonal choice used (§7(e)); and the existence of central
  sequences (§7(l)).
- MetricUltraproductsOfNormedRings owns limits along an ultrafilter (§3.1) and the diagonal choice (§5.1).
  NonstandardExtensionsAndTransfer owns the standard part along an ultrafilter (§5.10(c)), which is cited only for the
  reading of the Lean's germs.
- QuasirandomGraphs owns the four-cycle inequality (Tau Ceti `TauCeti.DenseGraphLimits.sidorenko_cycleGraph_four`, used in its §5.1). It will
  own the general complete-bipartite inequality as the addition below.
- The application to limit laws for degree functions on ranked lattices (the collection's FrameBridge and Law folders)
  is not filed anywhere and is not planned here. The filed §7 describes it as a survey.

## Conventions for the design

- **C1 (ids).** Minor id = filed §, layers as filed: 1.1 (§1); 2.2 (§2), 2.3 (§3); 3.4 (§4), 3.5 (§5); 4.6 (§6).
  Keep the filed letters (a)–(h) and the numbered clauses (1)–(5). Parts I and II already cite this part by filed §
  ("Part III §6 proves it", "Part III §2 uses …", "Part III §5 …"), and this numbering keeps those citations readable.
  The filed §7 states nothing ("a survey"). It becomes an unnumbered closing section with no id.
- **C2 (Parts I and II).** Cite each fact by its own section in the base roadmaps, as the filed lists "Taken from Part
  I" and "Taken from Part II" do. Do not restate them beyond the few words that name them. While both are board-only
  (no design, no open pull request), write the bare form on every Needs line and Dependencies paragraph
  (`SimultaneousGaussianFrames 7.13; SimultaneousGaussianFrames 7.14`, with the full name before each id, and the same
  for Part II with the ids its design assigns) and keep `§` in prose only. If either opens a pull request before the design is submitted, sign that name.
  Part I's ids are L.k (1.1–8.x). Part II's ids will be fixed by its design, since its filing uses §N(letter).
  Re-read both before the package round.
- **C3 (one κ, indices, ℓ = 0).** As filed: i, j ∈ {0, 1}, κ_ij as in Part I §1.3, and ℓ, m, k ∈ ℕ may be 0. Every
  Check of the filing for ℓ = 0 stays.
- **C4 (supplier numbers).** Write NonstandardExtensionsAndTransfer §5.10(c) for the filing's "§10(c)", and
  MetricUltraproductsOfNormedRings §5.1 for its "§6(b)" (the diagonal choice; its hypotheses are a filter, a map to ℕ
  tending to infinity, nonempty sets and decreasing subsets nonempty for most indices, which is the form §5(h) uses).
  Cite MetricUltraproductsOfNormedRings §3.1 for the existence and uniqueness of limits of bounded real sequences along
  𝓤 and for their compatibility with sums, products, order and continuous maps. Cite NEAT §5.10(c) only beside it, for
  the Lean's germ reading. Both are open pull requests earlier in the merge order (MUNR at position 523, NEAT at 529),
  so sign them.
- **C5 (limits, not germs).** Routes are written with limits along 𝓤, "for most n", "bounded" and o(1), as filed. The
  ordered field of germs (Mathlib `Filter.Germ`) is mentioned only in a remark on the collection's Lean.
- **C6 (means).** A mean is the Lebesgue integral of a Borel function of polynomial growth against the standard
  Gaussian law. The integrability of polynomial-growth functions is StandardDistributions §5.3 (mixed moments,
  `TauCeti.Probability.integrable_prod_pow_sub_multivariateGaussian`). The collection's mean, a linear extension to all
  functions, is a remark only.
- **C7 (§1(a) through the library).** The converse of §1(a) has two parts. The additivity of β(x, y) =
  f(x + y) − f(x) − f(y) in each variable is Tau Ceti `TauCeti.QuadraticMap.map_add_add_add_map_of_parallelogram` and
  `TauCeti.QuadraticMap.polar_add_left_of_parallelogram` (`TauCeti/LinearAlgebra/QuadraticForm/OfParallelogram.lean`),
  for the parallelogram law that the identity gives at t = −1. Real homogeneity of β in the second variable comes from
  the identity itself. Mathlib `QuadraticMap.ofPolar` packages f as a `QuadraticMap ℝ E ℝ`. Do not reprove the
  three-variable identity.
- **C8 (the addition).** Write it as filed: the density inequality for complete bipartite graphs on any product of two
  probability spaces, in [0, ∞]. Place it in QuasirandomGraphs Layer 5 as 5.3. At main that is the only id the
  worker's additions check accepts there, and no roadmap cites "QuasirandomGraphs §5.3". The one open pull request
  that changes QuasirandomGraphs (#6810) adds nothing to its Layer 5. §5(a) cites it, and its Gaussian case is the final target here. Keep the filed Checks
  (m = n = 1 equality; two points of weight ½, diagonal indicator, m = n = 2: 1/16 against 1/8).
- **C9 (headlines in Lean).** The following are statable against the pinned Mathlib and Tau Ceti with simple
  definitions:
  - §1 (IsQuad, J, null, half-orthogonal, Rigid, hyperbolic triple), and G1;
  - §4(a)–(c), and G2;
  - §5(a), with Mathlib `ProbabilityTheory.stdGaussian` on Euclidean spaces.

  The statements of §§2, 3, 4(d)–(f), 5(b)–(h) and 6 are about Part I's arenas and plans. Those have no Lean in either
  pinned library and are not simple definitions: a cone with a pairing (R1)–(R9) and the 23 laws. The design states
  them in the README. Suggested.lean carries the statable headlines and says in its module docstring that the
  frame-theorem headline waits for Part I's package. No sorry'd data and no axiomatised arena.

## Final targets

Notation as filed: V_ℓ = ℝ^ℓ × ℝ^ℓ; J(s, t) = s₁·t₁ − s₂·t₂; s is null if J(s, s) = 0; s, t are half-orthogonal if
s₁·t₁ = 0 = s₂·t₂; Col(m, ℓ) = (ℝ^m)^ℓ × (ℝ^m)^ℓ with Ws ∈ V_m; E_W, E_z are means over standard Gaussian frames and
vectors.

1. **Rigidity (1.1 = filed §1(a)–(g); OAI26lib Frames/Rigidity.lean `IsQuad`, `translate`, `Rigid`, `Spare`).**
   - (a) For f : E → ℝ on a real vector space, the identity form and "f is a `QuadraticMap ℝ E ℝ`" agree. They are
     closed under the operations listed in Scope. A quadratic form has f(0) = 0 and satisfies the parallelogram law.
   - (b) If f ≥ 0 is a quadratic form and f(d) = 0, then f(x + d) = f(x) for every x.
   - (c) x ↦ J(x, x), x ↦ J(x, t)² and y ↦ J(s, y)² are quadratic forms. If t is null and J(s, t) = 0, then s − ct and
     t are half-orthogonal for some c ∈ ℝ.
   - (d) H : V_ℓ × V_ℓ → ℝ is rigid if:
     - it is a quadratic form in each variable;
     - H(s, t) ≥ 0 for null t;
     - H(t, t) = 0 for null t;
     - H(s, t) = 0 when t is null and s, t are half-orthogonal.
   - (e) For H rigid and t null, H(s, t) depends only on J(s, t), quadratically: J(s, t) = cJ(p, t) implies
     H(s, t) = c²H(p, t).
   - (f) Let H be rigid and t, r null, with J(p, r) = 2 and J(s, r) = J(t, r) = J(p, t) = 0. Then
     H(s, t) = (H(p, r)/4)·J(s, t)².
   - (g) Let (p, r, e) be a hyperbolic triple (p, r null, J(p, r) = 2, e = (p + r)/2), and let s, t be J-orthogonal to
     p and r.
     - A quadratic form f vanishing on null vectors has f(s) = f(e)·J(s, s).
     - If H is rigid and H(x, y) = cJ(x, y)² whenever x or y is null, then
       H(s, t) = c·J(s, t)² + (H(e, e) − c)·J(s, s)·J(t, t).
2. **Weighted means of the difference form (2.2 = filed §2(a)–(f); Study.lean, Slot.lean `east_gap`).** For a plan p of
   size m of a valid arena (Part I) and weights θ : Col(m, ℓ) → [0, 1] Borel, the following hold, with the abbreviations
   of the filing:
   - the bounds §2(a)(1)–(3) and §2(c)(1)–(4);
   - |Alt_ij − B| ≤ √Cmp_i·√γ_j + √Cmp_j·√S;
   - the one-more-column identities N^(θ⁺)(s°, t°) = N^θ(s, t), N^(θ⁺)(u₊, u₋) = mass(θ)·Alt_ij and
     N^(θ⁺)(u₀, u₀) = mass(θ)·Δ_ij;
   - ρ_ij − κ_ij(Δ_ij − ρ_ij)/2 = Gram_ij + e(T_{i,1}, T_{j,1}).
3. **Covariance in mean (2.3 = filed §3; Covariance.lean `alpha_pos`, `Ready.cov`).** Let (p_n) be a ready sequence of
   plans of valid arenas with one κ (Part I §7.13). Put α = (lim B_n)/4 and τ_ij(s, t) = α(J(s, t)² +
   (κ_ij/2)J(s, s)J(t, t)). Then:
   - α > 0;
   - for every sequence of weights θ the limit Λ^θ_ij exists, is rigid, and equals mass(θ)·τ_ij;
   - for all ℓ, i, j and s, t ∈ V_ℓ, E_W|H_ij(Ws, Wt) − τ_ij(s, t)| → 0 along 𝓤.

   Manuscript comparison: OAI26RHE, proof of Theorem 7.37, "The common covariance and its positivity" (p. 756) and
   "Deterministic frames" (pp. 757–758).
4. **From rational to real parameters (3.4 = filed §4(a)–(f); Mesh.lean `mesh`, `mesh_ale`, Finish.lean `Pass`).** Let E
   be a finite-dimensional real vector space with a basis, and call the ℚ-combinations of the basis rational.
   - (a) A property held by every rational point and closed along rational lines (y has it, and x + ρy has it for all
     ρ ∈ ℚ, so x + ty has it for all t ∈ ℝ) holds everywhere.
   - (b) If quadratic forms f_n → 0 at rational points, then f_n → 0 everywhere. The same holds in each of two
     variables.
   - (c) If quadratic forms f_n are bounded below for most n at every point and satisfy limsup ≤ 0 at rational points,
     then limsup ≤ 0 everywhere.
   - (f) If the arenas are valid and (w_n) passes the rational tests (§4(e)), then for all real s, t:
     - ‖c(w_n s)‖ and ‖g_i(w_n s)‖ are bounded;
     - err_ij(w_n s, w_n t) → 0;
     - H_ij(w_n s, w_n t) → τ_ij(s, t);
     - d(G_i(w_n s), C_i(w_n s)) → 0;
     - d(C_i(w_n s), 𝒫(w_n s)) → 0 when J(s, s) = 0.

   Keep the filed Check that the lower bound in (c) is needed.
5. **Selection (3.5 = filed §5(a)–(h); Gauss/Bipartite.lean `bipartite`, Select.lean, SelectScore.lean).**
   - (a) For finite-dimensional real coordinate spaces E, F, f : E × F → [0, ∞) Borel of polynomial growth, m, n ∈ ℕ,
     and independent standard Gaussian x_1, …, x_m ∈ E and y_1, …, y_n ∈ F:
     (E f(x_1, y_1))^(mn) ≤ E ∏_{i≤m, j≤n} f(x_i, y_j).
   - (d) If Σ_{j<k} a_j(M_j + S) ≤ ½, then E_W WT(W) ≥ 2^(−ℓ²).
   - (h) Let (p_n) be ready, of valid arenas A_n of dimensions r_n with gradings h_n, and let α be as in 3. Then there
     are reals M_0^*, M_1^*, … such that for every ℓ and all dense D_n ⊂ Col(r_n, ℓ) there are W_n ∈ D_n for which the
     output of Part I §1.9 holds with α, (M_j^*), (h_n), (W_n).
6. **The frame theorem (4.6 = filed §6; Theorem.lean `frames`; OAI26RHE Theorem 7.37 with (7.29), p. 747).**
   - (a) Fix 𝓤 and κ, and let (A_n, h_n) be an input along 𝓤 of valid arenas (Part I §1.8). Then there are α > 0 and
     reals M_j^*, chosen before ℓ and the dense sets, such that for every ℓ ∈ ℕ and all dense D_n ⊂ Col(r_n, ℓ) there
     are gradings h_n′ and frames W_n ∈ D_n for which (O1)–(O7) of Part I §1.9 hold along 𝓤. The h_n′ depend on
     neither ℓ nor the D_n.
   - (b) In particular the proposition of Part I §1.10 (its m ≥ 2) holds. Consumers take that form as a hypothesis, so
     state it as its own clause.

**General statements (final targets beside the filed ones, which stay as filed).**
- **G1 (1.1(h)), rigidity for any split form.** Let E₁, E₂ be real inner product spaces of any dimension, possibly
  different, possibly infinite. Put V = E₁ × E₂ and J(s, t) = ⟨s₁, t₁⟩ − ⟨s₂, t₂⟩. Then §1(c)–(g) hold on V verbatim.
  The proof of (c) uses only |t₁| = |t₂| for null t, and (d)–(g) use only J and the quadratic-form identity. V_ℓ is
  the instance E₁ = E₂ = ℝ^ℓ that §§2–3 use.
- **G2 (3.4(g)), rational parameters along every filter.** §4(b) and §4(c) hold for families (f_a) indexed by any type
  along any filter. Write (c) without Mathlib's limsup, as: "for every ε > 0, f_a(x) < ε eventually", with lower bounds
  "f_a(x) ≥ −C_x eventually".
  Route: on a rational line the coefficients f_a(x), f_a(y) and f_a(x + y) − f_a(x) − f_a(y) are eventually bounded, so
  the family t ↦ f_a(x + ty) is eventually equi-Lipschitz on compact t-intervals. Compare with a nearby rational ρ.
  The filed statements along 𝓤 are the instance used in §4(f).
- **G3 (supplier addition, not a target of this roadmap).** The general inequality behind §5(a) is the QuasirandomGraphs
  addition. On any probability spaces (E, μ), (F, ν) and for f : E × F → [0, ∞] measurable,
  (∫f)^(mn) ≤ ∫∏ f(x_i, y_j) for m, n ≥ 1. Equivalently, t(K_{m,n}, W) ≥ t(K₂, W)^(mn) for graphons. §5(a) is
  its Gaussian case, with integrability from C6.

## Suppliers

All are earlier in the merge order, on main, or Parts I and II of this family.
- **SimultaneousGaussianFrames (Part I; target #45867, claimed, board-only).**
  - §§1.1–1.10: cones with a pairing, frames, J, arenas, validity, the error, Input, Output and the proposition.
  - §§2.1–2.6: the pairing bound, dilations, off, continuity.
  - §§5.1–5.6, 5.11, 5.12: plans, averages, B, Cmp, Res, soundness.
  - §§6.1–6.5, 6.7, 6.8, 6.18: balanced, strong and central sequences, the bounds, Cmp_i → 0.
  - §§7.1, 7.3–7.5, 7.9, 7.10, 7.13–7.17: traces, rem_h, core, ready sequences, Gram → 0, Γ^{a,b} bounded,
    Res^{a,b} → 0.
  - (V13), (V14) of §1.6.

  Every id above was checked against the filed Part I text.
- **SimultaneousGaussianFramesPartII (target #45868, claimed, board-only).** §1(c)–(f) (the laws of one and two
  evaluations; the last column); §7(e) (the diagonal choice in the form used); §7(g) (the choice of weights); §7(l)
  (central sequences). Every id was checked against the filed Part II text.
- **MetricUltraproductsOfNormedRings (#7675, ORDER 523).** §3.1 limits along an ultrafilter; §5.1 the diagonal choice
  (filed "§6(b)").
- **NonstandardExtensionsAndTransfer (#8484, ORDER 529).** §5.10(c) the standard part of a bounded family is its limit
  along U (filed "§10(c)"). Remark only (C4).
- **QuasirandomGraphs (main).** §5.1 and Tau Ceti `TauCeti.DenseGraphLimits.sidorenko_cycleGraph_four` (the m = n = 2 case, cited); **addition**:
  a Layer 5 section "Densities of complete bipartite graphs" (G3; text as filed in §5 under Needs; C8).
- **StandardDistributions (main).** §5.3 (Gaussian transport and mixed moments: integrability of polynomial growth, the
  coordinate and affine images used by Part II's laws).
- **QuadraticFormInvariants (main).** Layer 1 (hyperbolic planes). Remark in §1(g) only.
- **Mathlib.**
  - `QuadraticMap`, `QuadraticMap.polar`, `QuadraticMap.ofPolar`;
  - `Module.finBasis`;
  - `ConvexOn.map_integral_le` (Jensen, in the addition);
  - `Dense.exists_mem_open`;
  - `IsCompact.ultrafilter_le_nhds'`;
  - `Filter.Germ` (remark);
  - `ProbabilityTheory.stdGaussian`.

  All were found at the pin.
- **Tau Ceti.** `TauCeti.QuadraticMap.map_add_add_add_map_of_parallelogram` and
  `TauCeti.QuadraticMap.polar_add_left_of_parallelogram` (C7); `TauCeti.DenseGraphLimits.sidorenko_cycleGraph_four`
  (`TauCeti/Combinatorics/DenseGraphLimits/Applications.lean`);
  `TauCeti.Probability.integrable_prod_pow_sub_multivariateGaussian` (through StandardDistributions §5.3).

## Consumers

- No filed target, design or roadmap consumes this part yet. Every open target that names the frame theorem is Part I
  or Part II of this family:
  - Part I §1.10 says "Part III §6 proves it";
  - Part II §8 names Part III §§2, 5, 6 as the users of its §§1, 7.
- The application named in the filing is not filed anywhere: the roadmap on limit laws for degree functions on ranked
  lattices (the collection's FrameBridge and Law folders). That roadmap takes Part I §1.10 as a hypothesis, which
  6(b) discharges. Its end goal, through further named inputs, is RankAndOrderOfVanishing (#7620).
- Of independent use: G1, rigidity for split forms; G2, the passage from rational to real parameters for one-sided
  bounds; and the addition to QuasirandomGraphs.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, December 19,
  2026 edition, in the authors' repository openai/math (Apache-2.0, author-page, certified; the same key and file as in
  the AbelianCategoriesWithLength packages). Printed pages equal page positions. Locators:
  - Section 7.3 "Correlations of Gaussian frames" (p. 745);
  - Definitions 7.35 and 7.36 with (7.28) (p. 746);
  - Theorem 7.37 "Simultaneous Gaussian frames" with (7.29) (p. 747);
  - in its proof, "The common covariance and its positivity" (p. 756), "Arbitrary parameters" (p. 757) and
    "Deterministic frames" (pp. 757–758). The display obtained by Jensen's inequality used twice is on p. 758.

  For comparison only: the roadmap's statements rest on their own routes.
- **OAI26lib.** The formal library in openai/math at commit 25d68c0, folder
  `lean/OAI/NumberTheory/BSD/RADCOM/C05` (Apache-2.0, author-page, certified; keyed by `Frames/Theorem.lean`). The
  following were read as text, with no sorry and no axiom in any:
  - restated: Frames/Rigidity, Study, Slot, Covariance, Mesh, Finish, SelectScore, Select, Theorem.lean and
    Gauss/Bipartite.lean;
  - located only: Frames/Defs, Room, Plan, Stats, Axes, Resize, Calibration, Trace, Evaluation, Score, Gain,
    Diagonal.lean.

  The filed `file.lean:N` locators land on the declarations they name.
- No book or paper beyond these. The design writes the routes, the Checks and the addition in its own words.
  `packages/SimultaneousGaussianFramesPartIII/sources.toml` records both keys (`sources check`: 0 problems). No text is
  missing, so there is no references request.

## Notes for the design

- **N1.** The filing is mathematically checked. The following all verify:
  - the Checks of §1 (the hyperbolic triple ((1, 1), (1, −1), (1, 0)) in V_1; the rigid family
    cJ(s, t)² + c′J(s, s)J(t, t), c ≥ 0);
  - the computation in §1(f) (t ± r null, J(p, t ± r) = ±2);
  - Steps 1–5 of §3(c), which give β_ij = κ_ijα/2;
  - the weight θ_n = 1{f_n ≥ 0} in §3(d);
  - §4's counterexample x² − n(y − √2x)²;
  - §5(d) from §5(a) with f(x, y) = wt(c(L₁x, L₂y)), m = n = ℓ.

  Keep all of them.
- **N2.** The filing states §6 for every ℓ (the Lean's statement asks ℓ ≥ 2 and its proof does not use it). Keep both
  forms (6(a), 6(b)), and keep the remark that α and M_j^* are chosen before ℓ.
- **N3.** In the filing, "frame" means a finite family of column pairs (Part I §1.2), not a frame of a Hilbert space.
  "Compression" (Part II) is precomposition with a frame. Keep these disclaimers where the words first occur.
- **N4.** The filing's §5(h) uses the diagonal choice directly. The Lean's route goes through the filter of diagonal
  sequences of Part II §7(e). Cite MUNR §5.1 for the statement and Part II §7(e) for the form; do not restate either.

## Risks

- **Base parts not yet designed.** Parts I and II are claimed targets with no design. About thirty Part I facts and six
  Part II facts are used as hypotheses (the filed lists). If their designs renumber, split or weaken a fact (for
  example Part I §7.14, ready from central, or Part II §7(l)), the routes of §§3, 5 and 6 must be re-pointed. Until
  then the section check cannot read them (C2: bare form).
- **Acceptance test limited (C9).** The headline §6 and the statements of §§2–3, 4(d)–(f) and 5(b)–(h) involve Part I's
  arenas. These have no Lean in the pinned libraries and are not simple definitions, so Suggested.lean can carry only
  §1, G1, §4(a)–(c), G2 and §5(a) until Part I's package exists. A reviewer may ask for the frame theorem in Lean. The
  answer is that it needs Part I's definitions, which a later port supplies.
- **Supplier numbering.** MUNR (#7675) and NEAT (#8484) are open pull requests whose numbering differs from the filing's
  (C4). Re-check §3.1, §5.1 and §5.10(c) at their heads in each round.
- **The addition.** QuasirandomGraphs is on main, so the addition is delivered as a unit under the package's additions
  (5.3, C8). The design writes its text in the README as an addition to QuasirandomGraphs. On Needs lines the package
  cites it in the layer form ("QuasirandomGraphs Layer 5 (its section on densities of complete bipartite graphs)"),
  because the section check reads main without the package's additions.
- **Measurability and integrability.** Every mean must be of a Borel function of polynomial growth. Product weights,
  scores and θ_n = 1{f_n ≥ 0} are Borel, and polynomial growth follows from Part I §§5.2, 5.4. The design should say
  so once (C6), not in each route.
- **No missing foundations far above the library.** §1 and §4 are elementary. §5(a) is Jensen twice. Everything deep is
  in Parts I and II.
