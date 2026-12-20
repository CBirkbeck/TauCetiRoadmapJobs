Verdict: part-ii
Name: LogVolumesOfLabelledMatricesAndTheirModelsPartII
Base: LogVolumesOfLabelledMatricesAndTheirModels
Owner: none

## Scope

This roadmap is **LogVolumesOfLabelledMatricesAndTheirModels, Part II: the lattice system of a convex log volume and the steps of labels**. It starts where the base stops. The base's last layer (Layer 8) realises a convex log volume f by lattices U(p) in a complete strict calculus, with an action Φ of ℝ × S by exact maps. This roadmap does two things with that realisation:

- it reads it as a lattice system at a place, in the sense of LatticeSystemsAtAPlaceAndIntegralStructures (LP below);
- it takes limits of its lattices, which give subspaces of the module of rays: the *steps* of the labels.

The base design assigns exactly this material to this roadmap. Its "Downstream consumers" section names it, and so does its "Outside this roadmap" section, at packages/LogVolumesOfLabelledMatricesAndTheirModels/design/README.md on the board.

**Ids.** T6 is filed §6 and T7 is filed §7, with the filed letters. G1–G8 below bind the design.
- The design continues the base's numbering: Layers 9 onward, with ids 9.1, ….
- The filing cites Part I, LP, DM and ML by *filed* section numbers. The design must translate them with the tables under Suppliers, and must publish its own filed→design table for T6/T7.

**Owned here.**
- The lattice system at a place of a realisation of a convex log volume:
  - its base lattice o = U(zero, 0) and its powers π^s = Φ(−s, 1);
  - its balls and its symmetries Φ(0, ψ);
  - counts of conditions on o^κ as values of f less the shifts, and the chain-rule form for X ⊓ ∏_i U(p_i) (T6(a), (b)).
- A lemma of lattice theory (T6(c)): in a lattice with a modular strictly increasing real function, convexity of the values of joins (or concavity for meets) forces inclusions along segments.
- The two inclusions for the lattices of one frame along a segment (T6(d)).
- Orders of scalars as inclusions (a)·o ≤ π^e·o, with the family clause (T6(e)).
- The layers (o ⊓ U(p)) ⊔ π^n·o of a label, and their limits as the label is dilated: the step lattices, which form a ray (T7(a), (b)).
- The step of a label in the module of rays (T7(c)–(f)):
  - monotony and right-continuity in the shift;
  - equivariance under S, and the two inclusions in one frame;
  - three bounds for dimensions;
  - counts of conditions on products of step lattices as limits;
  - for homogeneous f, these counts as n times a dimension.

**Not owned here (imported by name and section, never re-planned).**
- From the base: labels, frames, symmetries, convex log volumes, raising, pair values, orders, homogeneity, families, the realisation and its convexity, and the action Φ. The line lemma (a convex function with F(t·w) ≤ t·γ for all real t is additive along w) is base 6.2(b). The filed route of §6(c)(ii) writes it out again, and the design must cite it instead.
  - The first claim of filed §6(d) (convexity of val(v·∏_i U[a_(e(i))] + ∏_j U[a_(e′(j))]) on V⁴) is base 8.2 composed with a linear map: it is cited, not restated.
  - val(U(p) ⊔ B_φ) = pair_f(p, −φ) is base 8.1(b) at r = −φ, and π^s·U(x, β) = U(x, β − s) is base 8.3(a).
- From LP (filed target #39807, not yet designed): lattice systems at a place, balls, layers, cond with its chain rule, symmetries, sequences depth by depth, depth shifts, rays, limits of monotone nets, the module of rays as a dimension module, its growth-rate formula and the action of symmetries.
- From DimensionModulesAndDefinableSubspaces (DM), DimensionModulesAndDefinableSubspacesPartII (DM2) and ContinuousRankLatticesAndFiltrationsPartIII (CRLF3, the filed "ML"): the calculus, subspaces, boxes, lax and exact maps, completion, log-volume functions, metric lattices, the closed order and continuity of ⊔ and ⊓.
- Mathlib: `ConvexOn`, `ConcaveOn`, `segment`, `LinearMap.concaveOn`, `ConvexOn.comp_linearMap`, `ConvexOn.translate_right`, `Filter.atTop` on ℝ≥0, `Antitone.le_of_tendsto`, `tendsto_nhds_unique`, `le_of_tendsto_of_tendsto'`.

**Outside this roadmap.**
- The Gaussian model of a homogeneous convex log volume with tail bounds over a field. The source builds it from the steps in New/Model/Gaussian/Model/OfLogVolume.lean (`definableClosure`, `stepInClosure`, `model`).
- The lattices at a prime of the adelic model: New/Model/Adelic/Lattices/StepLattice.lean (`exists_integralStructure`, `localLattices`), with Lattices/Hadamard.lean and Adelic/Main.lean. They consume T6(e), T7(c) and T7(e). These are later parts of this family and are not filed.
- LP's own later material: reduction modulo π^n, and the local pairing (its Place/Reduction.lean and Place/Pairing.lean).
- The existence of families of log volumes at all primes, and of convex log volumes that depend on paths (base, "Outside this roadmap").
- The steps St(γ, c, b) of rays of a realised tag functional (GaussianModelsFromPlanarPricesPartII §§1.1–1.3), and the steps (F x)_a of filtrations in Gaussian models (EntropyProfilesAndGaussianModelsPartII, Conventions). These are other objects, from the other edition of the release (Risks, words).

**Generality (binding for the design).**
- **G1. Every realisation.**
  - Definition. A *realisation* of f is:
    - a strict calculus C over O, complete in every arity (DM 2.1, 1.2);
    - subspaces U(p) of arity one for p ∈ Lab, increasing in p, with val(v(∏_i U(p_i)) + ∏_j U(q_j)) = f([v | 1], (p, q)) for every matrix v and all labellings;
    - a monoid homomorphism Φ from ℝ × S to the exact maps C → C (DM 7.3), with Φ(c, φ)U(x, β) = U(φ(x), β + c) and val Φ(c, φ)X = val X + #ι·c.
  - Base 8.1 and 8.3 give one realisation, on Ĉ_f.
  - Every claim of T6 and T7 holds for every realisation, and the routes use only these properties. The design states them so.
  - This is also what the Lean file can state. The base package states 8.1 and 8.3 only in existence form (`ConvexLogVolumeFunction.exists_realisation`), and records that the uniqueness of 8.3 cannot be stated in Lean. So Ĉ_f has no canonical Lean carrier to name.
- **G2. Orders as inclusions, both ways.**
  - For every integer e: a ∈ O has order ≥ e for f (base 6.3) **if and only if** (a) ∈ hom(o, π^e·o). The same holds for every real e, with U(zero, −e) in place of π^e·o.
  - Both directions come from the value formula with v = (a), together with strictness and DM 3.3(a). The filing states only "if", and only for e ∈ ℕ.
  - The family clause holds with the base's local coefficients (A_𝔭) (base 7.1): the image in A_𝔭 of every a ∈ 𝔭^e maps o into π^e·o in every realisation of Δ_𝔭. The filed 𝓞_K̄ is the case A_𝔭 = 𝓞_K̄.
  - Optional addition, this roadmap's own if adopted: for e ∈ ℤ the a of order ≥ e form an ideal I_e of O, with I_e·I_(e′) ⊆ I_(e+e′). hom is a submodule (DM 1.1); π^(e′) commutes with relative images (DM 7.3(b)); then compose (P2).
- **G3. Two inclusions on the cone.** In one frame, Σ(frame_g c)_n lies between Σ(frame_g a)_n ⊓ Σ(frame_g b)_n and Σ(frame_g a)_n ⊔ Σ(frame_g b)_n for every c = s·a + s′·b with s, s′ ≥ 0, s + s′ > 0. The same holds for steps.
  - Route: T7(a) for c/(s + s′) on the segment, then Σ(c·p) = Σ(p).
  - The filed a + b is the case s = s′ = 1. At s = s′ = 0 it fails: Σ(0) is the constant ray o.
- **G4. Cite, do not restate**: base 6.2(b), 8.1(b), 8.2 and 8.3(a)–(c), as listed above.
- **G5. T6(c) at its generality.**
  - L is any lattice with a modular, strictly increasing val : L → ℝ (a metric lattice of CRLF3 3.1). No completeness, ⊥ or ⊤ is needed, and val may be negative. E is any real vector space.
  - In (ii) and (iii), "val∘u linear" may be weakened to "affine": subtracting a constant from val keeps modularity and strict increase.
  - (i) holds as an equality, since u(r) lies below both joins.
- **G6. Every prime.** The base's Check of 6.1 has Δ_ℓ for every prime ℓ. The filed count identity for Δ₂ holds for every ℓ, in the ℓ-adic lattice system of rank 1 (LP T5(a)), and it is in fact a theorem:
  - both sides equal the largest Σ_(j∈R′) d_j − ord_ℓ det v_(R′,S) over the square nonsingular submatrices of v, the empty one included;
  - on the right, the index is the gcd of the maximal minors of [v | diag(ℓ^(d_j))].

  The design may state the general identity, with the computation as its Check.
- **G7. Path-free labels.**
  - For every f, β ↦ U(zero, β) is a chain, with U(zero, β) ⊔ U(zero, γ) = U(zero, max(β, γ)) (base 6.3(a), 8.1). So step(zero, β) = ⊤ for β ≥ 0, and step(zero, β) is the ray of balls ⊥ for β < 0.
  - If f ignores paths (as J₀ and Δ_ℓ do), then U(x, β) = U(zero, β), because their distance is 2·pair_f((zero, β), β) − 2β = 0. The same then holds for every label.
  - This generalises the filed J₀ Check of §7.
- **G8. Dimension bounds at every depth and dilation (optional).** For all c > 0 and n ∈ ℕ: n·(dim step(p) − 1) ≤ pair_f(c·p, −n) − pair_f(c·p, 0). The filed second bound of §7(d) follows from the third at n = 1, with pair_f(p, 0) ≥ 0 and raising (base 6.3(a)).

## Final targets

**Notation.**
- O is a commutative ring, and f is a convex log volume over O (base 6.1).
- Lab is the set of labels with their partial order (base 4.1). zero is the zero path, and 0 also denotes the label (zero, 0).
- V = (N →₀ ℝ) × ℝ carries the frames frame_g (base 4.2). U[a] = U(frame_g(a)) for a fixed g.
- S is the monoid of symmetries (base 3.4). pair_f and "order ≥ e" are those of base 6.3, and (H) is that of base 6.4.
- (C, U, Φ) is a realisation of f (G1).
- From LP: lattices, B_φ(ι) and B_φ = B_φ(1), layer(s, n; X), cond(X; u, D) = val(uX + D) − val D, D_q, rays, and the module of rays R(P).
- From DM: tA + B, A ∩ t⁻¹B, boxes ∏_i U_i, ⊕ and the image tA.
- From CRLF3: metric lattices.

Statuses: every target below has a route complete from Mathlib, the base, LP, DM, DM2, CRLF3 and earlier targets. No target takes an input. The routes are the filing's, adjusted as G1–G8 say.

**T6. The lattice system of a convex log volume; counts; convex dimensions; lattices along a segment; orders (filed §6).**
- (a) *The lattice system.* P = (C, o = U(0), π^s = Φ(−s, 1)) is a lattice system at a place over O (LP T1). ψ ↦ Φ(0, ψ) is a monoid homomorphism from S to the symmetries of P (LP T1). For all labels (x, β), s, φ ∈ ℤ, ψ ∈ S and arities ι:
  - π^s·U(x, β) = U(x, β − s);
  - B_φ(ι) = ∏_(i∈ι) U(zero, −φ);
  - Φ(0, ψ)·U(p) = U(ψ·p);
  - val(U(p) ⊔ B_φ) = pair_f(p, −φ).

  Route: (L1) from C; (L3) from Φ restricted to ℤ × {1}; (L4) from monotony of U; (L5) from the box value Σ_j γ_j (the value formula with no columns). Φ(0, ψ) fixes o, as ψ fixes zero (base 3.4(a)), and commutes with Φ(−s, 1) in ℝ × S. The rest is G4.
  LSABC26 Realization.lean: `placeModule`, `twist_lattice`, `ball_eq_lattice`, `action`, `action_lattice`, `val_lattice_sup_ball`.
- (b) *Counts of conditions.* Let v be a ρ × κ matrix over O, with labels q_j = (y_j, γ_j).
  - cond(B_0(κ); v, ∏_j U(q_j)) = f([v | 1], (0, q)) − Σ_j γ_j, where every column of v carries the label 0.
  - For a lattice X of arity κ and labels p_i: cond(X ⊓ ∏_i U(p_i); v, ∏_j U(q_j)) = cond(X; [1; v], ∏_i U(p_i) ⊕ ∏_j U(q_j)) − cond(X; 1, ∏_i U(p_i)). This is the chain rule of LP T1(a) with X ∩ 1⁻¹E = X ⊓ E (DM 3.1(a)).
  - For q_j = (zero, −d_j) with d_j ∈ ℕ, the box is ∏_j B_(d_j). The first formula then counts the conditions that the congruences v_j·x ≡ 0 modulo π^(d_j) impose on o^κ.

  LSABC26 Realization.lean: `conditions_ball`, `conditions_inf_box`.
- (c) *Convex dimensions force inclusions* (G5). Let L, val be a metric lattice, E a real vector space, u : E → L, and r on the segment from p to q.
  - (i) If val∘u is concave and (a, a′) ↦ val(u(a) ⊔ u(a′)) is convex on E × E, then (u(p) ⊔ u(r)) ⊓ (u(r) ⊔ u(q)) = u(r).
  - (ii) If val∘u is affine and (a₀, a₁, a₂, a₃) ↦ val(u(a₀) ⊔ u(a₁) ⊔ u(a₂) ⊔ u(a₃)) is convex on E⁴, then (u(b) ⊔ u(p)) ⊓ (u(b) ⊔ u(q)) ≤ u(b) ⊔ u(r) for every b ∈ E.
  - (iii) If val∘u is affine and the value of the meet of four is concave on E⁴, then u(b) ⊓ u(r) ≤ (u(b) ⊓ u(p)) ⊔ (u(b) ⊓ u(q)) for every b.

  Routes:
  - (i) uses convexity at (p, p), (p, q) and at (p, q), (q, q), concavity, modularity and CRLF3 3.1(a).
  - (ii) applies (i) to w(a) = u(b − r + a) ⊔ u(a). Its value is affine by base 6.2(b), applied to four equal points.
  - (iii) is (ii) in the order dual, with −val (CRLF3 3.1(c)).

  LSABC26 Convexity.lean: `MetricLattice.sup_inf_sup_le_of_concaveOn_of_convexOn` (stated there as ≤), `sup_inf_sup_le_of_convexOn`, `inf_le_inf_sup_inf_of_concaveOn`. Lib/Convex/Bounded.lean: `ConvexOn.apply_add_eq_of_le_on_line`, which is base 6.2(b).
- (d) *Lattices along a segment.* For g ∈ 𝒢, b, p, q ∈ V and r on the segment from p to q:
  - (U[b] ⊔ U[p]) ⊓ (U[b] ⊔ U[q]) ≤ U[b] ⊔ U[r];
  - U[b] ⊓ U[r] ≤ (U[b] ⊓ U[p]) ⊔ (U[b] ⊓ U[q]).

  Route:
  - The arity-one lattices form a metric lattice (DM 4.1), and val U[a] is the shift of a.
  - U[a₀] ⊔ … ⊔ U[a₃] = (1 1 1)·(U[a₁] × U[a₂] × U[a₃]) + U[a₀] (DM 3.2, 3.3(a)). So its value is convex, by base 8.2 composed with a linear map, and (c)(ii) applies.
  - The meet of four is U[a₀] ∩ c⁻¹(U[a₁] × U[a₂] × U[a₃]) for the column c = (1, 1, 1)ᵀ. Its value is linear minus convex by (P6) (DM 1.1), and (c)(iii) applies.

  LSABC26 Realization.lean: `sup_inf_sup_le_of_mem_segment`, `inf_le_inf_sup_inf_of_mem_segment`. Its `convexOn_val_mapSup` is base 8.2.
- (e) *Orders* (G2).
  - For e ∈ ℤ, a ∈ O has order ≥ e for f if and only if (a) ∈ hom(o, π^e·o). For real e the same holds with U(zero, −e).
  - For a family (J, Δ_𝔭) with local coefficients (A_𝔭) (base 7.1), every e ∈ ℕ and every a ∈ 𝔭^e: the image of a in A_𝔭 maps o into π^e·o in every realisation of Δ_𝔭. The route is (O) of base 7.1.
  - LSABC26 Realization.lean: `smul_mem_hom` ("if", e ∈ ℕ). Used at Adelic/Lattices/StepLattice.lean, `localLattices`. The converse, real e, local coefficients and the ideal remark are this roadmap's.
- Checks:
  - *The zero ring.* There is no convex log volume over the zero ring (base 6.1(b)), and no lattice system at a place over it (LP T1, Checks). Cite these; do not redo them.
  - *(c)(ii) in ℝ^m.* Take ℝ^m with the coordinatewise order and val the coordinate sum, and u(a) = (ℓ_k(a))_k for linear forms ℓ_k. Then val of a join of four is Σ_k max_i ℓ_k(a_i), which is convex. The inclusion reads min(max(ℓ_k b, ℓ_k p), max(ℓ_k b, ℓ_k q)) ≤ max(ℓ_k b, ℓ_k r), which holds coordinatewise.
  - *The counts for Δ_ℓ* (G6). Δ_ℓ([v | 1], (0, q)) + Σ_j d_j = log_ℓ #(image of ℤ^κ in ∏_j ℤ/ℓ^(d_j) under x ↦ (v_j·x mod ℓ^(d_j))_j). The filed computation (ℓ = 2) was recomputed with exact arithmetic, and also for ℓ = 3, all with no failure:
    - all integer v with 1–2 rows and 1–2 columns, entries in {−4, …, 8}, all d_j ∈ {0, …, 3} (460,408 cases);
    - all v with 1–2 rows and 3 columns, entries in {−1, …, 4} (747,360 cases).
  - *Orders for Δ_ℓ.* (ℓ^e) maps o into π^e·o in P(Δ_ℓ). Moreover, (a) for a ≠ 0 does so exactly when ord_ℓ(a) ≥ e (base 6.3, Checks).

**T7. Layers, step lattices and steps (filed §7).** Let P be the lattice system of T6(a) for a realisation of f. Put layers(p)_n = layer(0, n; U(p)) = (o ⊓ U(p)) ⊔ B_n for n ∈ ℕ. Sequences of lattices of one arity are ordered and topologised depth by depth (LP T2).
- (a) *Layers.*
  - All layers of 0 are o, and β ↦ layers(x, β) is increasing.
  - In one frame, for c on the segment from a to b, layers(frame_g c)_n lies between layers(frame_g a)_n ⊓ layers(frame_g b)_n and layers(frame_g a)_n ⊔ layers(frame_g b)_n. Route: T6(d) with b = (0, −n) and b = (0, 0).
  - t ↦ layers(t·p) is decreasing on t ≥ 0.

  LSABC26 Model/Steps.lean: `layers`, `layer_mem_uIcc`, `layers_zero`, `monotone_layers`, `antitone_layers`.
- (b) *Step lattices.*
  - For every label p, the net t ↦ layers(t·p) (t ∈ ℝ≥0, t → ∞) converges, by LP T2(c). Its limit Σ(p) is the sequence of step lattices of p.
  - Σ(c·p) = Σ(p) for c > 0, and Σ(p) ≤ layers(t·p) for every t ≥ 0.
  - Right-continuity: if a sequence Y has Y ≤ Σ(x, β) for every β > α, then Y ≤ Σ(x, α).
  - In one frame, Σ(frame_g c)_n lies between the meet and the join of Σ(frame_g a)_n and Σ(frame_g b)_n, for every c in the cone of G3 (filed: c = a + b).
  - Σ(p) is a ray (LP T2). Route: D_q layers(y, γ) = layers(y, γ + s) for q = (s, l), by LP T1(c) and T6(a); then right-continuity.

  LSABC26 Model/Steps.lean: `stepLattice`, `tendsto_layers`, `stepLattice_smul`, `stepLattice_le`, `le_stepLattice`, `stepLattice_add_mem_uIcc`, `isRay_stepLattice`.
- (c) *Steps.* step(p) is Σ(p) as a subspace of arity one of R(P), a dimension module over O (LP T3).
  - β ↦ step(x, β) is increasing and right-continuous (as in (b)).
  - step(ψ·p) = ψ·step(p) for ψ ∈ S, acting through Φ(0, ψ) (LP T3(c)).
  - In one frame, step(frame_g a) ⊓ step(frame_g b) ≤ step(frame_g c) ≤ step(frame_g a) ⊔ step(frame_g b), for c in the cone of G3.
  - step(0) = ⊤.
  - G7: step(zero, β) is ⊤ for β ≥ 0 and ⊥ for β < 0.

  LSABC26 Model/Steps.lean: `step`, `monotone_step`, `le_step`, `step_smul`, `step_add_mem_uIcc`. step(0) = ⊤ appears inside `one_le_dim_step_add_dim_step`.
- (d) *Dimensions.* For a ∈ V, labels (x, β) and p, and n ∈ ℕ:
  - 1 ≤ dim step(frame_g a) + dim step(frame_g(−a));
  - dim step(x, β) ≤ pair_f((x, β + 1), 0);
  - pair_f(p, 0) − pair_f(p, −n) ≤ n·(1 − dim step(p)), with G8 as an option.

  Routes: CRLF3 2.3(b) for the join bound, and LP T3(a) for val A_n = n·(rank A − #ι). LSABC26 Model/Steps.lean: `one_le_dim_step_add_dim_step`, `dim_step_le`, `pairLogVolume_sub_le`.
- (e) *Counts on products of step lattices.* Let v be ρ × κ over O, p_i labels, n ∈ ℕ, and D a lattice with B_n(ρ) ≤ D. Let A = ∏_i step(p_i), with A_n its lattice at depth n. Then cond(B_0(κ) ⊓ ∏_i U(t·p_i); v, D) → cond(A_n; v, D) as t → ∞.
  - Route: lax maps keep boxes (DM 7.1(b)); boxes and cond are continuous (DM 4.4(b), 1.2(c)); and v(Y ⊔ B_n(κ)) + D = vY + D (LP T1(b)).
  - LSABC26 Model/Steps.lean: `tendsto_conditions`.
- (f) *Homogeneous f.* If f satisfies (H) (base 6.4), then:
  - cond(B_0(κ); v, ∏_j U(c·q_j)) = c·cond(B_0(κ); v, ∏_j U(q_j)) for real c > 0;
  - cond(A_n; v, B_n(ρ)) = n·dim(v·A) for every n ∈ ℕ, with v·A the image in R(P) (DM 3.4(b)).

  Route: N(mn) = m·N(n) from the first formula and (e); then the growth rate (LP T3(b)). Only (H) is used. The source assumes a Gaussian log volume, which also has the tail bounds.
  LSABC26 Model/Steps.lean: `GaussianLogVolume.conditions_ball_smul`, `conditions_mul_depth`, `conditions_eq_mul`.
- Checks:
  - *J₀ over a field (filed; general form G7).* U(x, β) = U(zero, β), so layers(t·(x, β))_n is o for β ≥ 0, and B_n once tβ ≤ −n when β < 0. step(x, β) is ⊤ (dimension 1) or ⊥ (dimension 0). With pair_(J₀)((x, β), r) = max(β, r) (base 6.3, Checks), the three bounds of (d) read:
    - 1 ≤ [β ≥ 0] + [β ≤ 0];
    - [β ≥ 0] ≤ max(β + 1, 0);
    - max(β, 0) − max(β, −n) ≤ n·[β < 0], with equality for β ≤ −n.

    All three were checked by hand.
  - *(f) for J₀.* With S the set of columns whose label has shift ≥ 0, both sides equal n·rank(v_S). The left side is J₀([v_S | 1], (0, (zero, −n))) + nρ = n·rank(v_S).

**Acceptance headlines (suggested).** The design picks among:
- T6(a), for every realisation (needs LP's Lean predicate for a lattice system at a place);
- T6(c)(ii) and (iii) (self-contained: CRLF3's `IsPositiveValuation`);
- T6(d) and T6(e);
- T7(b): the ray and the two inclusions;
- T7(c), T7(d) and T7(f).

They are inhabited: J₀ and Δ_ℓ are convex log volumes, J₀ is homogeneous, and T6(c) has the ℝ^m instance. So the test is not vacuous, though the explicit steps are only ⊤ and ⊥ (Risks).

## Suppliers

- **LogVolumesOfLabelledMatricesAndTheirModels** (the base; merge order 511).
  - Its design is accepted (packages/LogVolumesOfLabelledMatricesAndTheirModels/design/README.md on the board). Its package is on the board's PKG branch of the base (079f5828e, unsubmitted; same headings).
  - Translation of the filed "Part I" citations:

  | Filed Part I | Base design |
  |---|---|
  | §1(g) dilations of paths and labels | 3.1(c), 4.1(a) |
  | §1(h) the monoid S; symmetries fix zero and commute with dilations | 3.4(a), 4.1(a) |
  | §1(j) frames; every label is a frame value; frame_g(t·a) = t·frame_g(a); frame_g(0, β) = (zero, β) | 4.2(a) |
  | §3 convex log volumes, (C1)–(C3) | 6.1 |
  | §3, route of (d): bounded convex functions on ℝ; the line lemma | 6.2(a), 6.2(b) |
  | §3(b) pair_f and order ≥ e | 6.3 |
  | §3(c) (H), (U), (N) | 6.4 |
  | §4 families, (O), (B) | 7.1 |
  | §5(a) Ĉ_f, U(p), values, monotony, continuity | 8.1 |
  | §5(b) convexity of realised values | 8.2 |
  | §5(c) the action Φ of ℝ × S | 8.3 |
  | Checks of §§3, 5: J₀, Δ₂ (in the base Δ_ℓ for every ℓ), orders, pair_(J₀) | 6.1, 6.3 and 8.1 Checks |

  - Lean carriers in the base package Suggested.lean, to be restated with identical bodies: `Alphabet.PathLabel` (with its `PartialOrder`), `PathLabel.addShift`, `Alphabet.frameLabel`, `Alphabet.Splitting.symmetries` (a submonoid of `Function.End` of all paths), `ConvexLogVolumeFunction`, and the realisation data of `ConvexLogVolumeFunction.exists_realisation` (`CalculusData`, `IsStrict`, `IsComplete`, `IsBox`, `IsExactMap`).
- **LatticeSystemsAtAPlaceAndIntegralStructures** (LP; filed target #39807, triaged as design, not yet designed and not in the merge order).
  - Its brief (the board's TARGET branch of LP, 81ceedc46) numbers T1–T4 as the filed §§1–4, with the filed letters, and says the P(f) of this target is an instance of its T1.
  - The filed "LP" citations translate to those ids. Once LP's design exists, the design here cites LP's design ids through LP's published table.

  | Filed LP | LP brief |
  |---|---|
  | §1: lattice systems (L1)–(L5), balls, layers, cond, symmetries | T1 |
  | §1(a) the chain rule | T1(a) |
  | §1(b) π^s and values; balls; v(Y ⊔ B_n(κ)) + D = vY + D | T1(b) |
  | §1(c) layers: values, bounds, lax and continuous, layer of a layer | T1(c) |
  | §1(d) symmetries commute with layers | T1(d) |
  | §2: depth by depth, depth shifts, rays | T2 |
  | §2(a) D_q continuous | T2(a) |
  | §2(c) monotone nets between B_n and B_0 converge | T2(c) |
  | §3: the module of rays | T3 |
  | §3(a) order depth by depth, val A_n = n·(rank A − #ι), A ↦ A_n lax | T3(a) |
  | §3(b) the growth rate of counts is the dimension | T3(b) |
  | §3(c) the action of symmetries on rays | T3(c) |

- **DimensionModulesAndDefinableSubspaces** (DM; merge order 11; design accepted; package on board branch wip/PKG-DimensionModulesAndDefinableSubspaces).

  | Filed DM | DM design |
  |---|---|
  | §1, (P6); §1(a) | 1.1 |
  | §1(c) continuity of the operations, hence of cond | 1.2(c) |
  | §2 strictness; "on points" | 2.1; 2.4 |
  | §3(a) X ∩ 1⁻¹E = X ⊓ E | 3.1(a) |
  | §3(b) products and boxes | 3.2 |
  | §3(c) tA + B ≤ B′ iff t ∈ hom(A, B′) and B ≤ B′ | 3.3(a) |
  | §3(d) images | 3.4(b), (c) |
  | §4(a) the metric lattice of one arity | 4.1 |
  | §4(d) boxes depend continuously on their sides | 4.4(b) |
  | §5(a) dimension modules | 6.1(b) |
  | §6(a) lax maps: monotone, keep boxes | 7.1(a), (b) |
  | §6(b), (c) exact maps: isometries, commute with tA + B, ⊔, ⊓; monoid | 7.3(b), (c) |

- **DimensionModulesAndDefinableSubspacesPartII** (DM2; merge order 12). Filed DM §8(b), the completion strict and complete, → DM2 10.2. Filed DM §12, log-volume functions and (V1), → DM2 13.1. Both are used through the base.
- **ContinuousRankLatticesAndFiltrationsPartIII** (CRLF3, the filed "ML"; merge order 7; open roadmap PR #7443).

  | Filed ML | CRLF3 |
  |---|---|
  | §2 (V1), the modular law | Conventions, (V1) |
  | §3 metric lattices; §3(a) examples | 3.1 |
  | §3(b) comparable elements of equal value are equal | 3.1(a) |
  | §3(h) the closed order; continuity of ⊔ and ⊓ | 2.2(e), with 1.1(b), (c) |
  | §3(k) the order dual with −val | 3.1(c), 2.2(i) |
  | §4(f) val(A ⊔ A′) ≤ val A + val A′ | 2.3(b) |
  | §4 complete metric lattices | 4.1, 4.2 |

- **Mathlib**: `ConvexOn`, `ConcaveOn`, `segment`, `midpoint_mem_segment`, `LinearMap.concaveOn`, `ConvexOn.comp_linearMap`, `ConvexOn.translate_right` (Analysis/Convex/Function.lean, Segment.lean); `Filter.atTop` on `NNReal`, `Antitone.le_of_tendsto` (Topology/Order/MonotoneConvergence.lean), `tendsto_nhds_unique`, `le_of_tendsto_of_tendsto'`, `tendsto_pi_nhds`; `Matrix.fromCols`, `Matrix.fromRows`.
- **Tau Ceti**: nothing. The pinned Tau Ceti has no metric lattices, lattice systems or log volumes.
- **Comparison only (no supply)**:
  - ReductiveGroupsPartII RG2.2.4: splittable norms and graded periodic lattice chains of K^n. It has no inclusions along segments and no limits like step lattices, and the U(p) are not lattices in a vector space.
  - GaussianModelsFromPlanarPricesPartII §§1.1–1.3 (open PR #7258): steps of rays of a realised tag functional, as greatest lower bounds in a mass-one system over a field, with tail and two-step laws. They are other objects, built from another edition of the same release, and no comparison is stated.

Merge order: after LogVolumesOfLabelledMatricesAndTheirModels (511) and after LatticeSystemsAtAPlaceAndIntegralStructures. The board must insert LP after DM (11).

## Consumers

- **A later part of this family, not filed: the Gaussian model of a homogeneous convex log volume with tail bounds over a field.** LSABC26 New/Model/Gaussian/Model/OfLogVolume.lean (`definableClosure`, `toRays`, `stepInClosure`, `model`). Its subspaces are the closure of what is definable from the steps of T7(c). It uses T7(c), (d) and (f).
- **A later part, not filed: the lattices at a prime of the adelic model.** LSABC26 New/Model/Adelic/Lattices/StepLattice.lean (`exists_integralStructure`, `localLattices`), with `pow_le_annihilator` from T6(e)'s family clause and the steps of Δ_𝔭. Also Lattices/Hadamard.lean (T7(e)) and Adelic/Main.lean. These also need LP T4 (integral structures).
- No open target or roadmap cites this one yet.

## Sources

- **LSABC26**: GitHub lsernau/abc-lean, single commit 6b1a33c1a32933e35fb9584b09ac00f74f4eea16 (18 December 2026).
  - It is a rewriting in Lean 4 over Mathlib of the Lean proofs of the release of Alpöge et al.: Apache-2.0, NOTICE Anthropic, PBC. It is machine-written and unrefereed.
  - Licence class: author-page. Its README is in this package's `sources.toml`, under the key used by the base and by LP.
  - Restated: src/New/Model/Gaussian/LogVolume/Realization.lean and Convexity.lean (T6); src/New/Model/Gaussian/Model/Steps.lean (T7). Cited for the base's 6.2(b): src/Lib/Convex/Bounded.lean.
  - Located only (consumers): src/New/Model/Adelic/Lattices/StepLattice.lean and src/New/Model/Gaussian/Model/OfLogVolume.lean.
  - All six files were read raw through the sources service, with no refusal. Every filed line locator was checked against them: they are repository lines.
  - These files are in the default build target New. They are not among the statements its Check library tests.
  - The source's names (`placeModule`, `stepLattice`, `step`, `GaussianLogVolume`) are locators, not names for this roadmap. The design cites by file and declaration.
- No other work is needed: the routes use Mathlib and the cited roadmaps only.
- Nothing is requested, and no `needs-references.toml` is written.

## Risks

- **Suppliers not on main.**
  - The base is a board package that failed only its section-needs check: its suppliers EntropyProfilesAndGaussianModels, DM, DM2 and RealisationOfMatrixRankFunctionals are not on main.
  - LP is a target only, not designed and not in the merge order.
  - DM and DM2 are unsubmitted board packages, and CRLF3 is an open PR.
  - So this roadmap's section-needs check will report the base, LP, DM, DM2 and CRLF3 lines as UNRESOLVED until they reach main or an open PR. No README edit clears that.
  - The design should cite the base and DM by their README ids, which are stable between design and package. It should cite LP through LP's published table once LP's design exists. If LP's design renumbers T1–T3 (its brief asks for a split by mathematics), every LP citation here must follow.
- **Lean carriers.**
  - The base states the realisation in existence form only, so the design must state T6/T7 for every realisation (G1).
  - Step lattices are limits; the source uses `limUnder`. The gate refuses `.choose` in definitions. State convergence as an existence claim, and the properties of every limit, or characterise Σ(p) by T7(b).
  - LP's Lean carriers (the lattice-system predicate, rays, the module of rays) are not yet written. Headlines that use them wait for LP's package.
- **Trivial explicit instances.**
  - The only explicit convex log volumes (J₀, Δ_ℓ) ignore paths, and then every step is ⊤ or ⊥ (G7).
  - Steps that are not ⊤ or ⊥ need a convex log volume that depends on paths. The simplest attempt, shifting each label by a functional of paths that is linear in every frame and invariant under S, gives nothing. Such a functional is Σ_n c(s(n))·ξ_n, by renamings, and a rotation multiplies it by c_0 + c_1, which can be √2, so it vanishes. Path dependence must enter non-linearly, as in the source's Gaussian log volumes, which a later part constructs by deep results.
  - The headlines are not vacuous, but the Checks of T7 are degenerate. The design must not claim a path-dependent example it cannot verify.
- **Words that clash.**
  - "step": EntropyProfilesAndGaussianModelsPartII has (F x)_a, GaussianModelsFromPlanarPricesPartII has St(γ, c, b), and the RiemannHypothesisForDirichletLFunctions folder has step lattices M^W_j.
  - "layer": the README's own Layer headings. Follow LP's choice; LP's brief suggests renaming layer(s, n; X).
  - "ray": LP's sequences of lattices, against rays γ in GaussianModelsFromPlanarPricesPartII and geodesic rays.
  - "lattice": these are subspaces of a calculus, not ℤ-lattices or lattice chains (ReductiveGroupsPartII).
  - "count of conditions": RungeKuttaOrderTheoryAndBSeries uses it for order conditions.
  - "frame": Mathlib's `Order.Frame`. "order ≥ e" is not an order relation.
  - The design must say once which sense is meant.
- **Scale** is modest: two filed sections and about 30 claims. A layering derived from the mathematics, worked back from T7(c)–(f), could be:
  - the lattice system of a realisation, counts and orders (T6(a), (b), (e));
  - the lattice lemma (T6(c)), which is independent of everything else;
  - frames along segments (T6(d));
  - layers and step lattices (T7(a), (b));
  - steps, dimensions and counts (T7(c)–(f)).

  Filed section letters must not become layer names.
- **Sources** are readable and certified, with no paywall risk.
