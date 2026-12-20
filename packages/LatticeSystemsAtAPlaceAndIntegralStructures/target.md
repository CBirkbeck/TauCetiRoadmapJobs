Verdict: design
Name: LatticeSystemsAtAPlaceAndIntegralStructures
Base: none
Owner: none

## Scope

This roadmap is the first part (filed §§1–4) of the source development's local theory at one place, stated by axioms. In this theory lattices come first, and subspaces are recovered from them.

- A *lattice system at a place* over a commutative ring R is a complete strict calculus of DimensionModulesAndDefinableSubspaces (DM below), with:
  - a base lattice o of arity one;
  - exact maps π^s (s ∈ ℤ), which play the powers of a uniformiser;
  - val((π^s·o)^ι) = −s·#ι.
- A *ray* is a sequence of lattices fixed by every depth shift.
- The rays form a dimension module, the *module of rays*.
- An *integral structure* is a reduction, along O → R, of a dimension module over K to the module of rays.
- The *truncated index* i_n(t, S) measures how far t·lat(S, n) falls short of lat(tS, n) modulo π^n.

**Ids.** T1–T4 are the filed §§1–4, with the filed letters (a), (b), …. T5 is new (G1–G2 below): instances. The open target #39820 (LogVolumesOfLabelledMatricesAndTheirModelsPartII) cites this roadmap as "LP" by filed section number (LP §§1–3). So the design must publish a table from the filed numbers to its own.

**Owned here.**
- Lattice systems at a place. Their balls B_φ(ι), layers layer(s, n; X), the number of conditions cond(X; u, D) with its chain rule, and symmetries (T1).
- Sequences of lattices ordered and topologised depth by depth. Depth shifts, rays, limit rays with their universal property, and growth rates of log volumes (T2).
- The module of rays as a dimension module. Dimension as a growth rate of counts of conditions, and the action of symmetries by exact maps (T3).
- Integral structures, their equivariance, the truncated index and the index. The counts of conditions on images and on kernels that the index bounds (T4).
- The lattice system of a discrete valuation ring and its module of rays, which is the field calculus of the completion. Integral structures from saturated lattices (T5).

**Not owned here (imported by name and section).**
- Submodule calculi, strict calculi, points, subspaces, products and boxes: DM Layers 1–3.
- The metric lattice of the subspaces of one arity: DM 4.1.
- Dimension modules: DM 6.1.
- Lax maps, reductions along a ring map, exact maps and equivariance: DM 7.1–7.4.
- The lattice theory of positive valuations, completeness criteria and monotone nets: ContinuousRankLatticesAndFiltrationsPartIII (CRLF3).
- Lattice systems with a real flow (shift_s, s ∈ ℝ) and their places: LatticeSystemsWithRealScalingAndPlaces (LSRSP), Layers 3 and 12. These are different objects (see "Why not a duplicate" in the report). Here they only enter the bridge Check of T5(e).
- The index idx(A, B) of two lattices over a DVR: RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices §4.0b, carried by Tau Ceti `Submodule.lengthIndex`. It is used in T5 and is not re-planned.

**Outside this roadmap (later parts or other roadmaps).**
- The source's New/Foundations/Place/Reduction.lean: lattices between B_n and B_0 as a dimension module "o/π^n o", and reduction modulo π^n commuting with images up to i_n/n.
- Its Place/Pairing.lean: the local height pairing b(y, x) through Rees lattices, and the local term of the slope inequality.
- These two files are the natural Part II, which is not yet filed.
- The lattice system P(f) of a convex log volume belongs to #39820. The adelic model, with one lattice system at each prime over the algebraic integers and an equivariant integral structure over 𝓞_K, belongs to a later part of that family.

**Generality (binding for the design).**
- **G1. Instances at the right generality.** The filing tests only the 2-adic systems of rank d. The same construction works for every discrete valuation ring O, with any residue field, complete or not:
  - the full O-lattices of (K^d)^ι (Mathlib `Submodule.IsFullLattice`);
  - val X = idx(X, (O^d)^ι)/d, measured by length (Tau Ceti `Submodule.lengthIndex`), so infinite residue fields are allowed;
  - o = O^d and π^s = multiplication by ϖ^s.

  This is T5(a). The 2-adic computations become its Checks. For d = 1 it is DM's lattice calculus (DM Conventions) with its extra structure.

  Check (the axioms do not force locality): the full ℤ-lattices of ℚ^ι, with val = `lengthIndex` over ℤ and π = p, also satisfy (L1)–(L5) over ℤ. Their rays are those of the system of ℤ_(p), because B_n ≤ A_n ≤ B_0 sees only p-power indices. So "at a place" names the intended reading, not an axiom.
- **G2. The module of rays of a DVR system is the field calculus of the completion.** The source's GenericFibre.lean says in its module docstring that, for a discrete valuation, rays are the subspaces over the completion. It proves nothing about this. The design states it (T5(b)) with a route:
  - A ray A gives the inverse limit Ã of the A_n/B_n inside Ô^(dι). By the ray identities of T2(b), Ã is closed, saturated, hence a direct summand.
  - A ↦ K̂·Ã is a bijection onto the K̂-subspaces of (K̂^d)^ι. Its inverse is V ↦ ((V ∩ Ô^(dι)) + ϖ^n·Ô^(dι)) ∩ (K^d)^ι.
  - It preserves hom (matrices over O), both operations, and the value, with rank = dim_K̂/d.

  If Mathlib's or Tau Ceti's completion API is too thin, the design may state T5(b) for complete O (K̂ = K) and keep the general case as an outlined route. It must say so.
- **G3. The index as an element of [0, ∞].** The i_n(t, S) increase in n (T4(b)). So define i(t, S) = sup_n i_n(t, S) = lim_n i_n(t, S) in [0, ∞], and say t has finite index on S when i(t, S) < ∞.
  - The source takes a real ⨆ with Mathlib's junk value 0 for unbounded families (`Real.iSup_of_not_bddAbove`). Its module docstring of IntegralStructure.lean says the axioms give no bound once dimensions are real.
  - The design must not use the junk value. The corollaries of T4(c)–(e) for i then hold in [0, ∞] with no finiteness hypothesis.
  - In the DVR instance every matrix has finite index on every subspace (T5(c)). No example of infinite index is claimed. If the design gives one (for instance a limit of systems of growing rank d), it must be checked.
- **G4. General calculus facts at their generality.**
  - The first formula of T1(a) needs only (P6), so it holds in every submodule calculus.
  - cond(X; u, D) = rel(X, X ∩ u⁻¹D), with DM's relative value (DM 4.1). The design cites DM 4.1–4.2(a) for the rules of rel and does not re-prove them.
  - The chain rule and the identity u(tY + Y′) + D = (ut)Y + D hold in every strict calculus.
  - The first claim of T2(c) holds for nets indexed by any nonempty directed preorder (the source uses binary joins).
  - That lim X is the least ray above X, and lim X′ the greatest ray below X′, is proved here; the source states it in a comment only.
- **G5. Words that clash.**
  - "Lattice system": LSRSP §3.1 uses it for systems with a real flow. Always write "lattice system at a place" in full.
  - "Place": LSRSP 12.2 uses it for a place of a continuous rank lattice. Here it occurs only in the phrase "lattice system at a place".
  - "Reduction": DM 7.2 says "reduction along σ", and LSRSP Layer 9 has "the reduction". An integral structure is a reduction along O → R in DM 7.2's sense.
  - "Ray": LSRSP 12.1 and CATZeroSpaces use constant-speed or geodesic rays. Here a ray is a sequence of lattices.
  - "Rate": LSRSP 4.2 defines rate(S) = rel(S, scale_1 S). Here "growth rate" always means a limit of val(X_m)/m.
  - "Layer": the README's own layer headings use the same word as the lattice operation layer(s, n; X). Give the operation a distinct name (for example "digit window", written win(s, n; X)) and record the filed name in the table. Otherwise say once that the two are unrelated.

## Final targets

Notation. R, O and K are commutative rings. Arities ι, κ, μ, ρ and τ are finite types, and #ι is the number of elements. The following are DM's: subspaces, hom(A, B), tA + B, A ∩ t⁻¹B, val, ≤, ⊔, ⊓, the distance d, products, A ⊕ B, boxes ∏_i U_i, powers U^ι, and [k; p] for stacking (DM 1.1–1.2, 3.1–3.4, 4.1). Where ⊥ and ⊤ exist, tA, A ∩ ker t and t⁻¹B are as in DM 3.4.

**T1. Lattice systems at a place (filed §1; status T1).**
- Definition. A lattice system at a place over R is a strict calculus P over R (DM 2.1), whose subspaces are called lattices and whose value is called the log volume, with:
  - (L1) P is complete in every arity (DM 1.2);
  - (L2) a lattice o of arity one;
  - (L3) exact maps π^s : P → P for s ∈ ℤ (DM 7.3), with π^0 = id and π^(s+s′) = π^s∘π^(s′);
  - (L4) π^1·o ≤ o;
  - (L5) val((π^s·o)^ι) = −s·#ι.

  The other notions are these:
  - balls: B_φ(ι) = (π^φ·o)^ι;
  - layers: layer(s, n; X) = (B_0 ⊓ π^(−s)·X) ⊔ B_n, for s, n ∈ ℕ;
  - the number of conditions: cond(X; u, D) = val(uX + D) − val D;
  - symmetries: the exact maps g with g·o = o and g∘π^s = π^s∘g for every s. They form a submonoid of DM 7.3(c)'s monoid.
- (a) cond(X; u, D) = val X − val(X ∩ u⁻¹D).
  - The chain rule holds: X ∩ [p; u]⁻¹(E ⊕ D) = (X ∩ p⁻¹E) ∩ u⁻¹D, and so cond(X; [p; u], E ⊕ D) = cond(X; p, E) + cond(X ∩ p⁻¹E; u, D).
  - If u ∈ hom(Y′, D), then u(tY + Y′) + D = (ut)Y + D.
  - If X ≤ X′, then 0 ≤ cond(X′; u, D) − cond(X; u, D) ≤ val X′ − val X.
  - All of (a) holds in every strict calculus (G4).
- (b) Balls.
  - val(π^s·X) = val X − s·#ι, so val B_φ = −φ·#ι.
  - π^s·B_φ = B_(s+φ), and φ ↦ B_φ is antitone.
  - B_φ(ι) is the box of copies of B_φ(1), and B_n(ι) ≤ ∏_i B_(d_i)(1) when d_i ≤ n.
  - Every matrix over R maps each X ≤ B_φ(ι) into each Y ≥ B_φ(κ).
  - If B_φ(κ) ≤ T, then g(S ⊔ B_φ) + T = gS + T.
  - (B_φ ⊓ X) ∩ g⁻¹(B_φ ⊓ Y) = B_φ ⊓ (X ∩ g⁻¹Y).
  - If B_φ ≤ X and B_φ ≤ Y, then B_φ ≤ X ∩ g⁻¹Y.
  - val(B_0 ⊓ π^(−s)·X) = val X − val(X ⊔ B_s).
- (c) Layers.
  - layer(s, n; X) = B_0 ⊓ π^(−s)·(X ⊔ B_(s+n)).
  - layer(s, n; B_φ) = B_(min(max(0, φ − s), n)).
  - B_n ≤ layer(s, n; X) ≤ B_0.
  - X ↦ layer(s, n; X) is lax along id_R (DM 7.1) and continuous.
  - val layer(s, n; X) = val(X ⊔ B_(s+n)) − val(X ⊔ B_s).
  - If B_n ≤ X ≤ B_0, then Σ_(j<n) val layer(j, 1; X) = val X.
  - layer(s, n; layer(k, m; X)) = layer(k + s, n; X) when s + n ≤ m.
- (d) Symmetries fix balls, commute with layers and keep val.
- Checks:
  - there is no lattice system at a place over the zero ring (DM 2.4, Checks: one object per arity);
  - the filed 2-adic computations, as Checks of T5(a).
- Source: LSABC26, src/New/Foundations/Place/Basic.lean. The structure is `PlaceModule` (ball, layer, `Sub.conditions`, symmetries), and the theorems run from `conditions_eq` to `val_app`.

**T2. Depth shifts, rays and limit rays (filed §2; status T1).**
- Definitions. Sequences X = (X_n)_(n∈ℕ) of lattices of one arity are ordered and topologised depth by depth (the product topology, Mathlib `tendsto_pi_nhds`).
  - The depth shift by q = (k, l) ∈ ℕ² is (D_q X)_n = layer(k, n; X_(k+n+l)).
  - A ray is a sequence fixed by every D_q.
  - If every depth shift enlarges X, or every one shrinks it, lim X is the limit of the net q ↦ D_q X, with ℕ² ordered componentwise.
- (a) D_q∘D_q′ = D_(q+q′), and each D_q is monotone and continuous. (B_n)_n and (B_0)_n are rays.
- (b) For a ray A:
  - layer(s, n; A_m) = A_n when s + n ≤ m;
  - B_n ≤ A_n ≤ B_0;
  - A_m ⊔ B_n = A_n when n ≤ m;
  - B_0 ⊓ π^(−s)·A_(s+n) = A_n;
  - val A_n = n·val A_1.
- (c) Limit rays.
  - A monotone net of sequences, indexed by any nonempty directed preorder, with B_n ≤ X_n ≤ B_0 at every n, converges (G4).
  - If every depth shift enlarges X, or every one shrinks X, then lim X exists and is a ray.
  - Universal property: suppose every shift enlarges X and every shift shrinks X′. A matrix t maps (lim X)_n into (lim X′)_n for every n if and only if it maps X_n into X′_n for every n. So lim X is the least ray above X, and lim X′ the greatest ray below X′.
  - Growth rate: if val (D_(k,k)X)_1 = val X_(k+1) − val X_k for every k, then val X_m/m → val (lim X)_1. The route uses Mathlib `Filter.Tendsto.cesaro` and `Filter.tendsto_atTop_diagonal`.
- (d) For rays A, A′ and a matrix t:
  - every depth shift enlarges n ↦ tA_n + A′_n and shrinks n ↦ A_n ∩ t⁻¹A′_n;
  - (tA_m + A′_m) ⊔ B_n = tA_n + A′_n for n ≤ m;
  - val((A_r ∩ t⁻¹A′_r) ⊔ B_s) = val(A_r ∩ t⁻¹A′_r) − val(A_m ∩ t⁻¹A′_m) when s + m = r;
  - both sequences have growth rates equal to the log volumes at depth 1 of their limit rays.
- Source: LSABC26, Place/Ray.lean, from `depthShift` to `IsRay.tendsto_val_infComap_div`. Its universal property is `mem_hom_limitRay_iff`.

**T3. The module of rays (filed §3; status T1).**
- Definition. The module of rays of P:
  - its objects of arity ι are the rays of arity ι;
  - hom(A, A′) = ⋂_n hom(A_n, A′_n);
  - tA + A′ = lim(n ↦ tA_n + A′_n), and A ∩ t⁻¹A′ = lim(n ↦ A_n ∩ t⁻¹A′_n);
  - its value is the rank, rank A = val A_1 + #ι.
- (a) It is a dimension module over R (DM 6.1), with ⊥ = (B_n)_n and ⊤ = (B_0)_n.
  - A ≤ A′ if and only if A_n ≤ A′_n for every n.
  - val A_n = n·(rank A − #ι).
  - A ↦ A_n is lax along id_R.
- (b) Dimension as a growth rate: cond(A_m; t, B_m(κ))/m → dim tA.
- (c) Symmetries act. g ↦ (A ↦ (g·A_n)_n) is a monoid homomorphism from the symmetries of P to the exact maps of the module of rays (DM 7.3(c)).
- Source: LSABC26, Place/GenericFibre.lean. The objects are `rayModule` and `genericFibre`. The results are `tendsto_conditions_div` and `rayAction`.

**T4. Integral structures and the index (filed §4; status T1).**
- Setting. O is a commutative ring, K and R are commutative O-algebras, M is a dimension module over K, and P is a lattice system at a place over R.
- An integral structure of M in P over O is a reduction of M to the module of rays of P along O → R (DM 7.2). It is S ↦ L(S) = (lat(S, n))_n, with:
  - (I1) laxness along O → R;
  - (I2) rank L(S) − rank L(S′) = dim S − dim S′.
- L is equivariant for an exact map φ of M and a symmetry g of P if lat(φS, n) = g·lat(S, n) (DM 7.3).
- The truncated index is i_n(t, S) = val lat(tS, n) − val(t·lat(S, n) + B_n), for t a κ × ι matrix over O.
- The index is i(t, S) ∈ [0, ∞] of G3.
- (a) The lattices of an integral structure:
  - val lat(S, n) = n·(dim S − #ι);
  - lat(⊥, n) = B_n (DM 7.4(a), equal masses);
  - S ↦ lat(S, n) is lax along O → R;
  - t·lat(S, n) + B_n ≤ lat(tS, n);
  - lat(S ∩ ker t, n) ≤ lat(S, n) ∩ t⁻¹B_n.
- (b) The truncated index:
  - i_n ≥ 0;
  - cond(lat(S, n); t, B_n) = n·dim tS − i_n(t, S);
  - kernel form: i_n(t, S) = val(lat(S, n) ∩ t⁻¹B_n) − val lat(S ∩ ker t, n);
  - i_(n+k) − i_k = val((lat(S, n+k) ∩ t⁻¹B_(n+k)) ⊔ B_n) − val lat(S ∩ ker t, n) ≥ 0, so n ↦ i_n is increasing;
  - i_0 = 0 and i_n(1, S) = 0 (not stated in the source).
- (c) Conditions on an image. For B_n(ρ) ≤ D and u over O: 0 ≤ cond(lat(tS, n); u, D) − cond(lat(S, n); ut, D) ≤ i_n(t, S).
- (d) Conditions on a kernel. For d_j ≤ n and D = ∏_j B_(d_j)(1): i_k(t, S) ≤ (n + k)·dim tS + cond(lat(S ∩ ker t, n); u, D) − cond(lat(S, n + k); [t; u], B_(n+k)(κ) ⊕ D) ≤ i_(n+k)(t, S).
- (e) i_n(u, tS) ≤ i_n(ut, S), and i_n(u, S ∩ ker t) ≤ i_n([t; u], S). By G3 the same holds for i in [0, ∞], and (c) holds with i in place of i_n.
- Source: LSABC26, Place/IntegralStructure.lean, from `IntegralStructure` to `truncatedIndex_infKer_le`.

**T5. Instances (new; G1–G2; status: this roadmap's own; routes from Mathlib, Tau Ceti and T1–T4).**
- (a) For a DVR O with fraction field K, uniformiser ϖ and d ≥ 1, the system of G1 is a lattice system at a place over O.
  - (P6) follows from A/(A ∩ t⁻¹B) ≅ (tA + B)/B and the additivity of `lengthIndex` (`Submodule.lengthIndex_add_lengthIndex`).
  - Strictness holds because a lattice contained in another of the same log volume has a quotient of length 0. (L1) holds because values lie in (1/d)ℤ, so Cauchy sequences are eventually constant.
  - (L5) is `Submodule.lengthIndex_smul_right_self`.
  - The Checks are the filed 2-adic computations (O = ℤ₂; boxes B_4 ≤ X ≤ B_0 and B_3 ≤ X ≤ B_0) and the ℤ-lattice Check of G1.
- (b) The module of rays of (a) is isomorphic, by an exact bijection that keeps the value, to DM's normalised field calculus of K̂^d read over O (G2).
- (c) Integral structures from saturated lattices. Let O be a principal ideal domain with fraction field K and ϖ a prime element. Let R be the localisation O_(ϖ) or its completion, with the system of (a) over R. Then S ↦ lat(S, n) = (S ∩ (O^d)^ι)·R + ϖ^n·(R^d)^ι is an integral structure over O of the normalised field calculus of K^d.
  - Every t has finite index on every S, and i(t, S) = idx(tS ∩ (O^d)^κ, t·(S ∩ (O^d)^ι))/d, computed with `lengthIndex` after localising.
  - For d = 1 and t = (a), i_n((a), K) = min(ord_ϖ a, n), so the index is ord_ϖ a.
  - The filed Check (ℤ → ℤ₂) is a case.
- (d) Check (from the filing): for d = 1, (a) with the 2-adic data gives the filed counts. They were recomputed by the triage (report).
- (e) Bridge Check (comparison only). Take a lattice system of LSRSP §3.1, with val = ind (LSRSP §3.2), its lattices as a strict calculus (DM 2.1, Checks), o its unit lattice, and π^s = shift_(−s) for s ∈ ℤ. This is a lattice system at a place over R:
  - (L1) comes from LSRSP §3.2(b) (bounded monotone sequences converge, so the lattices of each arity form a real-valued lattice) and DM 4.1(e);
  - (L3) comes from LSRSP (L5) and (L7): each shift keeps rel, hence differences of ind (LSRSP §3.2(a)), and commutes with relative preimages;
  - (L4) comes from LSRSP (L6);
  - (L5) comes from LSRSP §§3.2(b) and 3.3(c).

  The converse fails. In a system obtained in this way, the lattices shift_r(o), r ∈ ℝ, of arity one have every real number as log volume (LSRSP §3.2, Checks). The 2-adic system of rank d has its values in the discrete set (1/d)ℤ (cf. LSRSP §3.1, Checks: ℓ-adic lattices carry no real flow).

**Acceptance headlines (suggested).** The design picks among the following:
- T3(a), as a predicate-form or existence-form statement that the module of rays is a dimension module, with T3(b);
- the universal property of T2(c);
- T4(b) (the count formula and the monotonicity of i_n);
- T4(d);
- T5(a) and T5(b).

These are inhabited (T5), so the acceptance test is not vacuous.

## Suppliers

- **DimensionModulesAndDefinableSubspaces** (DM; merge order 11). Its design is accepted, at packages/DimensionModulesAndDefinableSubspaces/design/README.md on the board. Its package README sits at board branch wip/PKG-DimensionModulesAndDefinableSubspaces, 3185dd464, with the same numbering. The filed DM citations translate as follows:
  - DM §1, (P0)–(P6) → 1.1; DM §1(a) (monotony) → 1.1(a)–(c); DM §1(b), (c) (continuity of val and of the operations) → 1.2(c);
  - DM §2 (strict calculi) → 2.1; DM §2, representation theorem (d) → 2.4(b), (d), (e);
  - DM §3(b) (products, boxes, powers; every matrix in hom(U^ι, U^κ)) → 3.2; DM §3(c) → 1.1(c) and 3.3(a); DM §3(d) (images, kernels, A ∩ ker[k; p]) → 3.4(b), (c);
  - DM §4(a) (metric lattice of one arity) → 4.1(a)–(c); rel and its rules → 4.1–4.2(a);
  - DM §5 (dimension modules) → 6.1; DM §5(c) (rank–nullity) → 6.1(b), from 4.6(b);
  - DM §6(a) (lax maps, criterion, products) → 7.1(a)–(c); DM §6, reductions → 7.2; DM §6(b) (exact maps are 1-Lipschitz and continuous) → 7.2(a), 7.3(b); DM §6(c) (exact maps commute with ⊔, ⊓, tA + B; monoid; equivariance) → 7.3; DM §6(d) (r⊥ = ⊥ and dim kept between dimension modules) → 7.4(a);
  - "DM Part II, Notation" (completeness in every arity) → 1.2. "Complete" there means complete in every arity, which is DM's (R2) in 6.1. DimensionModulesAndDefinableSubspacesPartII is not needed.
  - Lean carriers for the package: DM's `CalculusData`, `IsSubmoduleCalculus`, `IsStrict`, `objDist`, `IsComplete`, `IsLeastObject`, `IsGreatestObject` and `IsDimensionModule` (DM package Suggested.lean). Also `CalculusData.IsReduction` and `IsExactMap`, on families `(ι : Type) → [Fintype ι] → M.Object ι → N.Object ι` (DimensionModulesAndDefinableSubspacesPartII package Suggested.lean, board branch wip/PKG-…PartII, a39425513). All are to be restated with identical bodies.
- **ContinuousRankLatticesAndFiltrationsPartIII** (CRLF3; merge order 7; open roadmap PR #7443). The filed "ML" is this roadmap; its filed numbering translates as follows:
  - ML §1, §1(d) (completeness from monotone Cauchy sequences) → 1.2;
  - ML §3 (metric lattices) → 3.1; §3(c) (modularity) → 3.2; §3(d) (comparable families converge with val) → 2.2(g); §3(h) (continuity of ⊔, ⊓ and the closed order) → 2.2(e) with 1.1(b), (c);
  - ML §4, §4(a) (monotone nets converge to their least upper bound) → 4.1, 4.2(a).
- **LatticeSystemsWithRealScalingAndPlaces** (merge order 8; open roadmap PR), §§3.1–3.3: for the bridge Check T5(e) only. No route depends on it.
- **Mathlib**:
  - `Matrix`, `Matrix.fromRows`, `Matrix.map`;
  - `Filter.atTop` on ℕ and ℕ × ℕ, `Filter.tendsto_atTop_diagonal`, `tendsto_pi_nhds`;
  - `Filter.Tendsto.cesaro` (Mathlib/Analysis/Asymptotics/SpecificAsymptotics.lean);
  - `Submodule.IsFullLattice` (Mathlib/Algebra/Module/Lattice/Full.lean);
  - `IsDiscreteValuationRing`, `IsLocalization`, completions;
  - `ENNReal` or `EReal` for G3;
  - `Real.iSup_of_not_bddAbove`, as the junk value to avoid only.
- **Tau Ceti**:
  - `Submodule.lengthIndex` with `lengthIndex_add_lengthIndex`, `lengthIndex_map_right_self_eq_log_ordFrac_det` and `lengthIndex_smul_right_self` (TauCeti/Algebra/Module/Lattice/LengthIndex.lean);
  - full-lattice descent across the DVR completion, `Submodule.IsFullLattice.comap_span_image_completion`, `span_image_comap_completion` and `isFullLattice_comap_completion` (TauCeti/Algebra/Module/Lattice/Completion.lean), for T5(b);
  - optionally `Submodule.latticeElementaryDivisors` (ElementaryDivisors.lean), for the index in T5(c).
- **Comparison only (no supply)**:
  - RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices §4.0b: the index of two lattices, whose Tau Ceti carrier is used in T5;
  - ReductiveGroupsPartII RG2.2.4: periodic lattice chains of K^n;
  - RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §1.8: degrees of Euclidean lattices.

  None has a calculus in all arities or axioms like (L1)–(L5).

Merge order: after DimensionModulesAndDefinableSubspaces (11), and before LogVolumesOfLabelledMatricesAndTheirModelsPartII.

## Consumers

- **LogVolumesOfLabelledMatricesAndTheirModelsPartII** (#39820, open target). It cites LP §1 (lattice systems, balls, layers, cond with the chain rule, symmetries), LP §2 (sequences depth by depth, depth shifts, rays) and LP §3 (the module of rays as a dimension module and the action of symmetries). Its §6 builds the lattice system P(f) of a convex log volume on the completion Ĉ_f, with o = U(0, 0) and π^s = Φ(−s, 1). That system is an instance of T1, and #39820 must cite this roadmap's design numbers through the published table.
- **A later part of this roadmap** (not filed), for the source's Place/Reduction.lean (reduction modulo π^n; images up to i_n/n) and Place/Pairing.lean (the local height pairing and the local term of the slope inequality).
- **The adelic model** of the source family (not filed): `LocalLattices` in New/Model/Adelic/Lattices/Defs.lean, a lattice system at each prime over 𝓞 of an algebraic closure, with an equivariant integral structure over 𝓞_K. It also needs the index summed over the primes in New/Model/Adelic/Degree/SlopeInequality.lean (`index`, `deg`, `slope_inequality`).

## Sources

- **LSABC26**: GitHub lsernau/abc-lean, the single commit 6b1a33c1a32933e35fb9584b09ac00f74f4eea16 (18 December 2026).
  - It is a rewriting, in Lean 4 over Mathlib, of the Lean proofs of the release of Alpöge et al. Apache-2.0; NOTICE: Anthropic, PBC.
  - Licence class: author-page. Its README is in this package's `sources.toml`.
  - Restated: src/New/Foundations/Place/Basic.lean (T1), Ray.lean (T2), GenericFibre.lean (T3), IntegralStructure.lean (T4).
  - Located (scope and consumers): Place/Reduction.lean, Place/Pairing.lean, New/Model/Gaussian/LogVolume/Realization.lean, New/Model/Gaussian/Model/OfLogVolume.lean, New/Model/Adelic/Defs.lean, New/Model/Adelic/Lattices/Defs.lean, New/Model/Adelic/Degree/SlopeInequality.lean and lakefile.toml.
  - All were read raw through the sources service, with no refusal. All filed line locators hold; extraction line = repository line + 4.
  - It is machine-written and unrefereed. The Place files are in the default build target "New"; they are not among the statements its Check library tests.
  - It is cited by file and declaration. The source's names (`PlaceModule`, `genericFibre`, `IntegralStructure`, `truncatedIndex`) are locators, not names for this roadmap.
- **No other work is needed.** T5's routes use Mathlib and Tau Ceti facts on full lattices, lengths and completions. A design that wants a classical reference for T5(b) must fetch it legally; it must not guess.
- The readable edition AAC26 of the same release is cited by LSRSP. It is not needed here; a comparison citing it must reuse the key AAC26.
- Nothing is requested; no `needs-references.toml` is written.

## Risks

- **DM is not on main and not an open roadmap PR.**
  - Its package is unsubmitted work in progress (board branch wip/PKG-DimensionModulesAndDefinableSubspaces, 3185dd464). It failed the section-needs check, because its suppliers ContinuousRankLatticesAndFiltrations and CRLF3 are not on main, and it waits for a human.
  - This roadmap rests on DM 1.1–7.4 throughout. Its own section-needs check will report the DM lines as UNRESOLVED until DM reaches main or an open PR, and no README edit can clear that.
  - The design should cite DM by its README ids, which are stable between the accepted design and the package. It should record the dependency in its report.
- **CRLF3 is an open PR** (#7443) carrying a "possibly out of scope" label from its last review. If it were dropped, the ML items fall back to ContinuousRankLatticesAndFiltrations §§1.1–1.3 and to DM 4.1. ContinuousRankLatticesAndFiltrations §1.3(b) gives least upper bounds of directed sets; CRLF3 4.2(a) adds the convergence of the net to them. So that fallback would need a short own lemma.
- **Limit rays in Lean.** Relative images and preimages of the module of rays are limits. The gate refuses `.choose` in definitions, and the source uses `limUnder`. The package should state T3(a) in predicate or existence form (a dimension-module structure on rays whose operations are the limit rays), or define the limits through T2(c)'s characterisation. It must not use junk-valued `limUnder`.
- **The index.** No bound is automatic once dimensions are real (the source says so). G3's [0, ∞] definition removes the junk value. Any statement of a finite index needs a hypothesis or the DVR instance.
- **The completion in T5(b).** Mathlib's and Tau Ceti's APIs for completions of discretely valued fields may be thin for the identification. The fallback is stated in G2: complete O, with the general case outlined.
- **Clashing words** (G5). LSRSP is a close neighbour with "lattice system", "place", "reduction", "ray" and "rate" in other senses. A design that drops "at a place" or reuses LSRSP's terms would create apparent second owners.
- **Scale.** T1 and T2 together have about 35 claims, mostly calculus identities. The design should split them by mathematics, worked back from T3 and T4: balls and conditions; layers; depth shifts and limits; growth rates. Filed letters must not become layer names.
- **Sources** are readable and certified. There is no paywall risk.
