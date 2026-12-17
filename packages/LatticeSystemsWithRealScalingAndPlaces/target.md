Verdict: design
Name: LatticeSystemsWithRealScalingAndPlaces
Base: none
Owner: none

# Lattice systems with a real scaling, and places: shift lattices and their L² points, lattice and closed systems, the lattice of a filtration, places, the pairing b and local heights

This target was filed as board issue #36869. Its two roadmap suppliers are open designs on the board:

- ContinuousRankLatticesAndFiltrations (DESIGN #36817, at its FIX~2 head 6dbf842);
- ContinuousRankLatticesAndFiltrationsPartII (DESIGN #36842, head ab2f966).

It also uses CATZeroSpaces, on main.

The verdict is `design`, not `part-ii`. The roadmap is a new theory built on two roadmaps, not a continuation of either in its own direction:

- ContinuousRankLatticesAndFiltrations owns continuous rank lattices, measured submodule systems and L² filtrations.
- Its Part II owns the CAT(0) geometry of the filtrations.
- This roadmap adds new objects on top of both: a real flow on a real-valued lattice (shift lattices); a unit lattice with commensurable lattices in a measured system (lattice systems); a scaling flow on closed subspaces over the integers or any commutative ring (closed systems); and the maps from filtrations into the resulting Hadamard space (places, the pairing b, local heights).

The two neighbouring briefs already assign these objects here (ContinuousRankLatticesAndFiltrations brief, "Not in this roadmap"; ContinuousRankLatticesAndFiltrationsPartII brief, "Later roadmaps of the same family"). So does the RealisationOfMatrixRankFunctionals brief (Scope).

Nothing on main, in the open roadmap pull requests, on the board or in the pinned libraries owns these objects; the report gives the searches. No open target or design plans the same theory, so there is no merge:

- RealisationOfMatrixRankFunctionalsPartII (#36931) and EntropyProfilesAndGaussianModelsPartII (#36876) are consumers: they import lattice systems, closed systems, actions, the reduction and §11 by name.
- RealisationOfMatrixRankFunctionals (#36844) and EntropyProfilesAndGaussianModels (#36875) share no object with this target.

## Numbering used in this brief

- **Targets.** T1–T12 are the filed §§1–12, with the filed parts (a), (b), …. The filed status words are written "status T1/T2/T3", so that they are not read as target numbers.
- **Suppliers are cited by their design numbers.** The filed text cites the suppliers by their filed numbers. The two designs publish tables from filed to design numbers: ContinuousRankLatticesAndFiltrations in its Conventions, and its Part II under "Numbering of the filed statement". The filed citations translate as follows.
  - "CRL k.n" is section k.n of the ContinuousRankLatticesAndFiltrations design. "CRL2 k.n" is section k.n of the ContinuousRankLatticesAndFiltrationsPartII design. "CZ k.n" is section k.n of CATZeroSpaces.

| Filed citation | Design section | Content used here |
| --- | --- | --- |
| CRL §1 (definition) | CRL 1.1, 1.2 | real-valued lattices, rel, rd |
| CRL §1(b) | CRL 1.2, 1.3 | triangle inequality for rel; rd is a complete metric |
| CRL §1(c) | CRL 1.3 | least upper bounds of directed sets with bounded val |
| CRL §3 | CRL 9.1, 9.2 | submodule systems, A ⊕ B, products, powers U^ι |
| CRL §4, §4(a) | CRL 10.1 | measured, complete, strict systems; laws of rel |
| CRL §4(b) | CRL 10.2 | rank of a finite-mass system, rank–nullity |
| CRL §4 Checks | CRL 10.1 Checks, 10.3 | field and finite-length systems |
| CRL §5(b) | CRL 11.6 | completion |
| CRL §6(c) | CRL 12.3 | sub-quotients |
| CRL §6(g) | CRL 12.1 | rank-preserving morphisms and actions |
| CRL §9 | CRL 3.1–3.3 | L² filtrations, const_c, shift_c, dilation, finite-step filtrations |
| CRL §10 | CRL 4.2, 4.3 | joint rank measure, first moment m |
| CRL §11 | CRL 5.1 | I(x, y, r) and the distance d |
| CRL §11(b) | CRL 5.2 | levelwise L¹ bound, so abs(m(x) − m(y)) ≤ d(x, y) at total rank 1 |
| CRL §12(a) | CRL 5.3 | d is a metric |
| CRL §12(b) | CRL 6.2 | completeness |
| CRL §12(c) | CRL 6.4 | density of finite-step filtrations |
| CRL §13(b) | CRL 7.2(d) | centring; y° at total rank 1 |
| CRL2 §15(b) | CRL2 1.1 | geodesic points p_t |
| CRL2 §15(d) | CRL2 3.1 | squared Busemann limits b_γ |
| CRL2 §16(a) | CRL2 4.1 | cone structures, ‖·‖, ⟨·,·⟩ (the source's "radial action") |
| CRL2 §17 | CRL2 7.1, 7.2 | convolution midpoints; the cone theorem, ‖y‖ = d(y, 0), ⟨y, z⟩ = M(y, z) |
| CATZeroSpaces §§1.1, 1.3, 3.1 | CZ 1.1, 1.3, 3.1 | midpoint characterisation, Reshetnyak, geodesically convex sets |

- **Consumers cite the filed numbers.** The design must publish a table from the filed §§1–12 to its own sections, as ContinuousRankLatticesAndFiltrations did. The table must cover at least:
  - for RealisationOfMatrixRankFunctionalsPartII (#36931): §3, §3(a), §3(b), §3(d), §4, §4(a), §4(b), §5, §5(b), §11, §12, the conditions chain and tails, the scalar condition at a prime ℓ and the trivial scalar condition;
  - for EntropyProfilesAndGaussianModelsPartII (#36876): §§3, 4, 10, 11, and §10(a) for the trivial scalar condition.

## Scope

**What the roadmap owns.** The layers are the design's own, derived from what the final targets need. The filed order is forced by the dependencies and is a fair first cut:

- **Shift lattices (T1–T2).** A real-valued lattice with a linear real flow and a base element. Its L² points carry a distance d. They form a Hadamard space, whose geodesic points are least upper bounds of shifted meets.
- **Lattice and closed systems (T3–T5).**
  - Lattice systems: a complete strict measured submodule system with a unit lattice o, the lattices commensurable with its powers, and a real shift. They come with the log index ind and the space X of L² points of the one-coordinate lattices.
  - Closed systems: closed subspaces with a scaling flow, truncation, purity, local rank, rate and saturation, and the scalar conditions.
  - Group actions on closed systems.
- **Filtrations into X (T6–T8).**
  - The lattice n(s) of a decreasing family s of elements of a continuous rank lattice of total rank 1.
  - Places: realisations with the map Λ, the point ev(y) and the Busemann-type pairing b.
  - Local heights h(S, n) of pure subspaces at one-coordinate lattices.
- **Arithmetic of closed systems (T9–T12).**
  - Determinants under a scalar condition.
  - Reduction to a finite-mass system of mass 1.
  - The closed system around a lattice system with chain and tails.
  - The example of the real filtrations of a module of finite length.

**Imported, not restated.** The design cites these by name and section and does not state them again:

- *CRL:*
  - real-valued and continuous rank lattices, rel, rd and directed least upper bounds (1.1–1.3);
  - submodule systems, ⊕, products and powers (9.1, 9.2);
  - measured, complete, strict and finite-mass systems and the laws of rel (10.1–10.3);
  - completion (11.6), sub-quotients (12.3), rank-preserving morphisms (12.1);
  - L² filtrations with const_c, shift_c and dilation (3.1–3.3);
  - the joint rank measure and the moments m, M (4.2–4.3);
  - I(x, y, r) and d (5.1–5.3), completeness (6.2), density (6.4), centring y° (7.2(d)).
- *CRL2:*
  - geodesic points p_t (1.1);
  - squared Busemann limits b_γ (3.1): the pairing b_y of T7 is b_γ for the ray ξ ↦ ev(ξ·y), and the design defines no second Busemann limit;
  - cone structures with ‖·‖ and ⟨·,·⟩ (4.1);
  - the cone theorem for L² filtrations (7.2).
- *CZ (main):* the midpoint characterisation (1.1), Reshetnyak's inequality (1.3), geodesically convex sets (3.1).
- *Tau Ceti:* `TauCeti.IsCATZeroSpace` (TauCeti/Topology/MetricSpace/CATZero.lean), which includes being geodesic, and `TauCeti.busemann` (TauCeti/Topology/MetricSpace/Busemann.lean), through CRL2 3.1.
- *Mathlib:*
  - the Lebesgue and Bochner integrals, monotone and dominated convergence, Fatou's lemma (`MeasureTheory.lintegral_liminf_le`);
  - Stieltjes measures (`StieltjesFunction`, MeasureTheory/Measure/Stieltjes.lean);
  - the mean value theorem (`exists_hasDerivAt_eq_slope`);
  - `padicValInt`;
  - Smith normal form of a full-rank submodule of a free module of finite rank over a principal ideal domain (`Submodule.smithNormalFormOfRankEq`, LinearAlgebra/FreeModule/PID.lean);
  - `Matrix.det`.

**Not in this roadmap.**

- *RealisationOfMatrixRankFunctionals* (#36844): the realisation theorems for matrix rank functionals, among them the realisation of a shift-preorder functional at all levels in a complete strict measured system. That roadmap does not use this one, and its brief agrees.
- *RealisationOfMatrixRankFunctionalsPartII* (#36931): the realisation of a shift-preorder functional by a closed system. It consumes T3, T4, T5, T11 and the T12 Checks.
- *Later, unfiled roadmaps of the family*, as the filed text lists them: saturated realisations of a finite-mass system (r(S ∩ S′) = r(S) ∩ r(S′), r(S + S′) = sat(r(S) + r(S′)), r(tS) = sat(t·r(S))); local systems at primes; arithmetic Gaussian geometries with a place at every prime; the asymptotic place built from a degree; Arakelov degrees on them. Exactness r(S + S′) = r(S) + r(S′) is a hypothesis here (T6(e)), never a theorem.
- No statement concerns tensors, Gaussian laws or published arithmetic results. The source development uses this material for such results, and this roadmap neither states nor depends on them.

**Boundaries with neighbours.** None of these is a second owner.

- *CRL2 7.2 (the cone theorem).* It owns "the L² filtrations of a continuous rank lattice form a Hadamard space with a cone structure". T2 is the general theorem for L² points of a shift lattice. The filtrations are an instance (G5, a Check), and T2 does not re-plan CRL2 7.2.
- *ReductiveGroupsPartII RG2.2 (Bruhat–Tits building), on main.* The filed motivating picture is ℤ_ℓ-lattices in a ℚ_ℓ-vector space, with the shift by s acting as multiplication by ℓ^(−s). It has integer shifts only, so it is not a shift lattice. No edge, and no Check is claimed from it.
- *Local heights elsewhere.* ArithmeticDynamics, AnabelianGeometryAndNonabelianChabauty and TropicalAndBerkovichArithmetic (main) own Weil and canonical local heights of points. SlopesOfHermitianVectorBundles (a sub-roadmap of RiemannHypothesisForDirichletLFunctions) owns Arakelov slopes. T8's h(S, n) is an index of a pure subspace of an abstract closed system against a one-coordinate lattice, a different object.
- *ClassicalArithmeticCompletion 3.3 and 3.40 (main)*, the Smith decomposition p = uDw of an integer matrix. It is a comparison for T9(b) only; the supplier is Mathlib's full-rank Smith normal form.

**Generality decisions (binding on the design).**

- **G1 (closed systems over any commutative ring).**
  - *Decision.* Closed systems (T4), their actions (T5), the lattice of a filtration (T6), places (T7), local heights (T8) and the closed system around a lattice system (T11) are stated over any commutative ring R. R-matrices replace integer matrices in (C1), T4(a), (d)–(f), T5, T8(e)–(f) and T11. ℤ is the instance the consumers use.
  - *Why it is supported.*
    - The source states its lattice systems over any commutative ring (AAC26 LSD/LatticeSystem.lean), but its closed systems only over ℤ (LSD/ClosedSubmoduleSystem.lean, where the structure extends the lattice systems over ℤ).
    - No route of T4–T8 uses a property of ℤ. The only matrix facts used are that a matrix maps o^ι into o^κ, which holds over R because o is an R-submodule, and (L7). The source file named after ZMod (SRI/MatrixZMod.lean) concerns the rate, not ZMod.
    - The tower lemmas behind T11 are over any commutative ring in the source (LSD/ComapSubmodule.lean, TFR/ComapSubmodule2.lean, AntitoneLim.lean, Shift2.lean).
    - If the design finds a step of T11's outlined route that needs ℤ, it keeps ℤ for T11 and says why.
  - *Restriction of scalars.* The design adds a status T1 statement: along any ring map R′ → R, a closed system over R is one over R′, with the same C(ι), scale and rel. RealisationOfMatrixRankFunctionalsPartII uses T12 as a closed system over ℤ, and this statement supplies that.
  - *What stays at ℤ.*
    - The scalar conditions and T9 concern integers q and integer matrices acting through ℤ → R.
    - T10 keeps R = ℤ as filed. Its two changes of coefficient ring (to F_P and to ℚ) are the source's and are not outlined (FMS/Lift.lean, SRI/DepSubalgebraEndDegreeDepData.lean).
- **G2 (one scalar condition with a valuation parameter).**
  - *Decision.* Let v be a function from the nonzero integers to ℝ with v(qq′) = v(q) + v(q′). A closed system satisfies the v-scalar condition if q·S = scale_(v(q)) S for every closed S and every integer q ≠ 0.
    - The scalar condition at a prime ℓ is the case v = v_ℓ.
    - The trivial scalar condition is the case v = 0.
    - Both names stay, because the consumers cite them.
  - *Forced consequences.* v(±1) = 0. Also v ≥ 0, because q·o ⊆ o and scale_t o ⊆ o forces t ≥ 0 by (L6).
  - *T9 holds for every such v,* with v_ℓ(det p) replaced by v(det p). Route:
    - (a) For closed S, K = S ∩ ker(q·1) is closed and scale_(v(q)) K = q·K = 0, so K = 0.
    - (b) Smith normal form gives p = uDw with u, w invertible over ℤ and abs(det p) = abs(∏ d_i). Then rel(o^ι, D·o^ι) = Σ v(d_i) = v(det p), using v(−1) = 0.
  - *T10 keeps the two named conditions,* because it uses P·o = scale_1 o.
- **G3 (T6(e) and T6(f) for every L² filtration).** The filed T6(f) says that Λ(y) = n(y) for an L² filtration y not taking the values ⊤ and ⊥ "is not shown in the development and is not asserted". It holds, with a status T1 route from the filed statements.
  - Every L² filtration y of total rank 1 has integrable β ↦ val y_β − 1_(β<0), since its rank measure has a finite second moment (CRL 3.1, 4.3). So n(y) exists and is a lattice by T6(b). The filed T6(b) already goes beyond the source, which takes s with the values ⊤ and ⊥ (AAC26 ArakelovDegreeBounds/BoundedStepFiltrations/OfApply.lean, read in triage). Its route (the limits M_a as a → −∞) is sound; the report checks it.
  - The filed route of T6(e) uses only T6(b), the monotonicity in T6(d) and T3(a), and nowhere the values ⊤ and ⊥:
    - n(β ↦ y_β ⊓ y′_(β−u)) ⊆ n(y) ∩ shift_u n(y′);
    - ind n(s) is the integral of T6(b).
    So rel(n(y), shift_u n(y′)) ≤ I(y, y′, u) for all L² filtrations y, y′.
  - The equality case needs no T6(c) either. A closed upper bound of the join family contains n(y) and shift_u n(y′). Conversely n(y) + shift_u n(y′), a lattice, is an upper bound of that family.
  - Take y′ = const_0, with n(const_0) = o, which T7(a) also uses. Every lattice satisfies A ⊆ shift_s A for s ≥ 0 (T4(a)), and the inequality gives the two integrability conditions of T1. So n(y) ∈ X, and n is 1-Lipschitz on all L² filtrations. It agrees with Λ on the dense finite-step filtrations (CRL 6.4(a); they take the values ⊤ and ⊥), so Λ = n.
  - The design therefore drops "taking the values ⊤ and ⊥" from T6(e), states Λ(y) = n(y) for every L² filtration in T6(f), and withdraws the filed sentence.
- **G4 (T12 for modules of finite length).**
  - *Decision.* T12 is stated for a module E of finite positive length over a commutative ring R:
    - val on the submodule lattice 𝔏_E is length/length(E), a continuous rank lattice of total rank 1 (CRL 1.4(a));
    - W is the R-module of all functions ℝ → E;
    - the closed system is over R.
  - *Why the route is unchanged.* Every step of the filed verification uses only dimension counts that hold for length:
    - decreasing chains stabilise;
    - length((tV + D)/D) = length(V/(V ∩ t⁻¹D));
    - images and preimages are bounded by length and colength;
    - pointwise choice of lifts.
  - *Scalar conditions.* The trivial scalar condition holds exactly when every nonzero integer acts bijectively on E, which for a field means characteristic 0.
  - *Checks.* The filed field case (R = K, E a K-vector space of dimension N) becomes a Check. So does the consumers' case K = E = ℚ, read over ℤ by G1.
  - *Optional extension.* The same construction from an arbitrary complete strict finite-mass system of mass 1 would need left-continuity of images of decreasing families. The design may add it only with a complete route; it is not required.
- **G5 (filtrations as a shift lattice: a Check linking T2 to CRL2 7.2).**
  - *The Check.* Let 𝔏 be a continuous rank lattice of total rank c. Take the decreasing left-continuous maps y : ℝ → 𝔏 with ∫ abs(val y_a − c·1_(a<0)) da < ∞, with:
    - the pointwise order;
    - val(y) = ∫ (val y_a − c·1_(a<0)) da;
    - rank c, shift_s y = y(· − s), and base const_0.
    These form a shift lattice. Its L² points are the L² filtrations of CRL 3.1, ρ_xy(r) = I(x, y, r), and d is the distance of CRL 5.1.
  - *Route.*
    - Pointwise meets are left-continuous. Pointwise joins are too: ⨅_(b<a) (x_b ⊔ y_b) ≥ x_a ⊔ y_a, and both have the same val by modularity and the continuity of val along monotone sequences.
    - For monotone limits, take pointwise meets, and pointwise joins regularised on the left. These differ from the pointwise join at countably many a, and monotone convergence gives the val limit.
    - Every decreasing y satisfies y ≤ shift_s y for s ≥ 0. Also rel(y, const_r) = ∫_(a>r) val y_a da, and rel(const_0, shift_r y) = ∫_(b≤−r) (c − val y_b) db. Their integrability on (0, ∞) is the second-moment condition.
  - *Consequences.* T2(a) then recovers CRL2 7.2(a), and T2(b) describes p_τ(x, y) as a least upper bound. T12(b) is the case 𝔏 = 𝔏_E. The design must match this against the exact wording of CRL 3.1 (limits at ±∞, left-continuity) before stating it.
- **G6 (small corrections).**
  - *Uniqueness in T1(b).* The measure μ is unique: μ((u, ∞)) is minus the right derivative of ρ_FG at u. T1(b) should say "exactly one", so that Suggested.lean needs no sorry'd data.
  - *Chain and tails.* These are hypotheses of T11, and the consumers cite them as conditions on lattice systems. The design defines them as named conditions in the lattice-system layer:
    - chain: A ⊆ shift_s A for every lattice A and s ≥ 0;
    - tails: rel(A, shift_φ(o^ι)) + rel(shift_(−φ)(o^ι), A) → 0 as φ → +∞.
    It also states there that the lattice system of every closed system has both (T4(a), (C7)).
  - *Notation in T9(a).* The filed T9(a) names closed subspaces X and Y, while X is also the space of L² points. Rename them, for example to S and S′.
  - *n(s) as a partial object.* n(s) is defined only under T6(b)'s hypotheses, as the least closed upper bound. Suggested.lean states it with ∃!.

**Naming.**
- The source's identifiers are machine-made and are not used.
- "Place" is the source's word. The design should qualify it ("place for 𝔏", or a name such as "filtration place"), because a place of a number field (Mathlib `NumberField.InfinitePlace`) is another object.
- "Local height" should likewise be qualified ("local height of a pure subspace"), against the Weil local heights of ArithmeticDynamics.
- "Lattice system" and "closed system" also occur, in other senses, in GibbsMeasuresAndTheIsingModel (lattice systems of statistical mechanics) and MetzlerMatricesAndPositiveSystems. In docstrings the qualified forms ("lattice system of a measured submodule system") avoid confusion.

**Dependency order.**
- T1 → T2 → T3 → T4 → T5.
- T6 needs T1–T4 and CRL 1.3, 3.1–3.3, 4.3, 5.1, 6.4; it needs CRL2 7.2 only for ‖y‖ = d(y, 0).
- T7 needs T2–T4, T6, CRL 7.2(d) and CRL2 1.1, 3.1, 4.1, 7.2, and CZ 1.3.
- T8 needs T1, T3, T4, T6 and T7.
- T9 needs T3 and T4. T10 needs T4, T5 and CRL 10.1, 12.1, 12.3. T11 needs T3, T4 and CRL 11.6.
- T12 needs T1, T3, T4, T6, T7 and CRL 1.4, 3.1, 5.1, 10.1.
- No cycle: every supplier edge points to CRL, CRL2 or CZ, which do not use this roadmap.

## Final targets

Throughout, R is a commutative ring (G1). ι, κ, μ are finite types, and 1 is a one-element type ("one coordinate"). Matrices act on W^ι as in CRL (Conventions), tA is an image, t⁻¹B a preimage, and ker t = t⁻¹(0). On a real-valued lattice rel(a, b) = val a − val(a ⊓ b). Relative sizes lie in [0, ∞]; ind, lr, rate and h are real.

Locators are files of AAC26 under projects/11-abc-roth-subspace-class-groups/src/, abbreviated as follows. They locate material; the statements are self-contained.

| Abbreviation | Folder |
| --- | --- |
| SS | P/Framework/SubmoduleSystems |
| CG | SS/CAT0Geometry |
| LSD | SS/LatticeSystemsAndDegrees |
| FMS | SS/FiniteMassSystems |
| SRI | P/Framework/GaussianModels/StepRankIntegrals |
| FH | P/Framework/ArakelovDegreeBounds/FiltrationHeights |
| TFR | P/Framework/GaussianModelRealization/TaggedFunctionalRealization |
| GBE | P/GaloisGaussianGeometry/BaseGeometryExistence |

### Shift lattices and their L² points

**T1. Shift lattices, L² points and their distance** (filed §1; status T1).

- *Definitions.*
  - A shift lattice is a real-valued lattice L (CRL 1.1; no ⊥, ⊤ or completeness assumed) together with:
    - a real number rank;
    - order automorphisms shift_s of L for s ∈ ℝ, with shift_(s+t) = shift_s ∘ shift_t and val(shift_s a) = val a + s·rank;
    - an element base with val(base) = 0 and base ≤ shift_s(base) for s ≥ 0.
  - Then shift_0 = id and rank ≥ 0.
  - An L² point is an F ∈ L with F ≤ shift_s F for all s ≥ 0, such that r ↦ rel(F, shift_r base) and r ↦ rel(base, shift_r F) are integrable on (0, ∞).
  - For L² points F and G, put ρ_FG(r) = rel(F, shift_r G) and d(F, G)² = 2∫_(r>0) (ρ_FG(r) + ρ_GF(r)) dr.
  - base is an L² point, written o, and shifts preserve L² points.
- *Statements.* Let F, G, H be L² points.
  - (a) The function ρ_FG:
    - is nonnegative, decreasing, convex and continuous on ℝ;
    - is integrable on (0, ∞) and tends to 0 at +∞;
    - ρ_FG(r) + r·rank tends to val F − val G as r → −∞;
    - satisfies the reflection ρ_FG(−r) = ρ_GF(r) + val F − val G + r·rank;
    - satisfies the subadditivity ρ_FH(r + r′) ≤ ρ_FG(r) + ρ_GH(r′).
  - (b) There is exactly one finite measure μ on ℝ (G6), of mass rank, with:
    - ρ_FG(r) = ∫ max(a − r, 0) dμ(a) and ρ_GF(r) = ∫ max(−a − r, 0) dμ(a) for every real r;
    - ∫ a dμ = val F − val G and d(F, G)² = ∫ a² dμ.
  - (c) Distances:
    - d is a metric on the L² points, and d(shift_s F, shift_s G) = d(F, G);
    - d(shift_s F, G)² = d(F, G)² + 2s(val F − val G) + s²·rank;
    - rd(F, G) ≤ rank^(1/2)·d(F, G), so val is continuous;
    - if δ ≥ 0, F ≤ shift_δ G and G ≤ shift_δ F, then d(F, G) ≤ δ·rank^(1/2).
  - (d) F ⊓ G and F ⊔ G are L² points, and d(H, F ⊔ G)² + d(H, F ⊓ G)² ≤ d(H, F)² + d(H, G)².
  - (e) A map between shift lattices that preserves ⊓, val, the shifts and the base maps L² points to L² points and preserves d.
- *Route.* As filed:
  - modularity of val on the 2 × 2 grid of shifted meets gives midpoint convexity of ρ;
  - the right derivative of ρ is the Stieltjes function of μ;
  - Cauchy–Schwarz gives the rd bound;
  - (d) integrates the modular inequality val(u ⊓ a) + val(u ⊓ b) ≤ val(u ⊓ (a ⊔ b)) + val(u ⊓ a ⊓ b).
- *Checks.*
  - ℝ^n with the coordinatewise order, val the coordinate sum, rank n, shifts adding s to every coordinate and base 0. Every point is an L² point, μ is the sum of the point masses at the coordinates of F − G, and d is Euclidean.
  - If rank = 0, the only L² point is the base.
  - G5.
- *Locators.* SS/MeasuredSystems/RealValuedLattice.lean; CG/L2Point.lean, Isometry.lean, AddBound.lean, MeasureMassUnivIntegrableData.lean, SubmoduleEqTop.lean.

**T2. The L² points form a Hadamard space** (filed §2; status T1). Let L be a shift lattice and F, G L² points.

- (a) The L² points with d form a Hadamard space: complete and `TauCeti.IsCATZeroSpace`.
- (b) Let τ ∈ [0, 1]. The set {shift_(τs) F ⊓ shift_(−(1−τ)s) G : s ∈ ℝ} has a least upper bound M_τ in L. Moreover:
  - M_τ is an L² point;
  - M_τ = p_τ(F, G) (CRL2 1.1);
  - for every L² point H, d(H, M_τ)² ≤ (1 − τ)·d(H, F)² + τ·d(H, G)² − τ(1 − τ)·d(F, G)².
- (c) val p_τ(F, G) = (1 − τ)·val F + τ·val G.
- (d) Every nonempty level set {F : val F = c} is closed and geodesically convex (CZ 3.1).
- *Route.* As filed, in ten steps:
  - directed joins of the terms give M_τ (CRL 1.3);
  - grid joins J_k are estimated through T1(d) and the shift formula of T1(c);
  - a telescoping mean-value lemma passes to the limit;
  - Fatou gives lower semicontinuity of d(H, ·)² under rd-convergence;
  - completeness comes from the rd-completeness of L (CRL 1.2–1.3);
  - CZ 1.1 at τ = 1/2 gives CAT(0);
  - CRL2 1.1(c) identifies M_τ with p_τ;
  - (c) is (b) at H = shift_s F.

  The design keeps the filed difficulty notes: the grid lemma (step 4) and the limit c → ∞ (step 5).
- *Checks.*
  - In ℝ^n, M_τ = (1 − τ)F + τG.
  - G5: for the filtrations of a continuous rank lattice, (a) is CRL2 7.2(a).
- *Locators.* CG/IntegralIdentityIdentity.lean, IsLUBLeDist.lean, OfApply.lean, AddBound2.lean, InstCompleteSpaceSub.lean, SubmoduleEqTop.lean.

### Lattice systems, closed systems and actions

**T3. Lattice systems and the log index** (filed §3; status T1).

- *Definition.* A lattice system over R is a complete strict measured submodule system over R (CRL 10.1; the mass may be infinite) with the following data and axioms, for all finite ι, κ:
  - (L1) a one-coordinate distinguished subspace o, the unit lattice;
  - (L2) a sublattice L(ι) of Sub(ι), the lattices. It contains o^ι, and rel(A, o^ι) and rel(o^ι, A) are finite for every A ∈ L(ι);
  - (L3) closure: for A ∈ L(ι), B ∈ L(κ) and every κ × ι matrix t, the subspaces A ∩ t⁻¹B, tA + B and A ⊕ B are lattices. If moreover ts = 1 for an ι × κ matrix s, then tA and s⁻¹A are lattices;
  - (L4) closedness: a B ∈ Sub(ι) with rel(A_n, B) + rel(B, A_n) → 0 for lattices A_n is a lattice;
  - (L5) for real s, order automorphisms shift_s of L(ι), with shift_(s+t) = shift_s ∘ shift_t, that preserve rel;
  - (L6) for s ≥ 0, o^ι ⊆ shift_s(o^ι) and rel(shift_s(o^ι), o^ι) = s·card ι;
  - (L7) every shift_u commutes with (A, B) ↦ tA + B, with (A, B) ↦ A ∩ t⁻¹B, with A ↦ tA and A ↦ s⁻¹A when ts = 1, and with ⊕.
- *Further definitions.*
  - A ⊆ shift_s A is not an axiom.
  - The named conditions chain and tails are defined here (G6).
  - The log index is ind(A) = rel(A, o^ι) − rel(o^ι, A).
- *Statements.* Let A, B ∈ L(ι).
  - (a) rel(A, B) < ∞, ind A − ind B = rel(A, B) − rel(B, A), and rel(A, B) = ind A − ind(A ∩ B).
  - (b) Properties of ind:
    - ind is modular and strictly increasing on L(ι);
    - ind(o^ι) = 0 and ind(shift_s A) = ind A + s·card ι;
    - every increasing sequence in L(ι) with ind bounded above has an upper bound in L(ι) at which ind is the limit, and dually for decreasing sequences.
    
    Hence L(ι), with val = ind, rank = card ι, the shifts and base o^ι, is a shift lattice whose rel is the relative size of the system.
  - (c) Split exact sequences. Let j (ι × μ), p (κ × ι), r (μ × ι) and s (ι × κ) be matrices with rj = 1, ps = 1, jr + sp = 1 and pj = 0. Then ind A = ind(j⁻¹A) + ind(pA).
  - (d) Products and powers:
    - if A_j ∈ L(ι) for all j ∈ J, then ∏_j A_j ∈ L(ι × J);
    - if A ∈ L(1), then A^ι ∈ L(ι) and shift_s(A^ι) = (shift_s A)^ι.
  - (e) X is the space of L² points of the shift lattice L(1). It is a Hadamard space by T2. Its points are the one-coordinate lattices F with F ⊆ shift_s F for s ≥ 0 and the two integrability conditions of T1.
- *Route.* As filed, from (L2)–(L7), the measured-system axioms (CRL 10.1) and completeness. The rank–nullity identity rel(Y, D) = rel(pY, pD) + rel(Y ∩ ker p, D ∩ ker p) for lattices D ⊆ Y gives (c).
- *Locators.* LSD/LatticeSystem.lean.

**T4. Closed systems** (filed §4; status T1; over R by G1, with the scalar conditions by G2).

- *Axioms.* A closed system over R is a lattice system over R with the following, for all finite ι, κ:
  - (C1) a sublattice C(ι) of Sub(ι), the closed subspaces. It contains L(ι) and 0, and is closed under S ↦ tS, under (S, B) ↦ S ∩ t⁻¹B (t an R-matrix, B ∈ C(κ)), and under ⊕;
  - (C2) for real t, a map scale_t of Sub(ι), with:
    - scale_t(C(ι)) ⊆ C(ι);
    - scale_t A = shift_(−t) A on lattices;
    - scale_t S ⊆ S for t ≥ 0 and S closed;
  - (C3) scale_t S + scale_φ(o^ι) = scale_t(S + scale_(φ−t)(o^ι)) for closed S and real t, φ;
  - (C4) trunc_φ S = S + scale_φ(o^ι) is a lattice for closed S;
  - (C5) rel(S, S′) = sup over φ ∈ ℕ of rel(S + S′ + scale_φ(o^ι), S′ + scale_φ(o^ι)), for closed S, S′;
  - (C6) for lattices S_n with S_n = S_(n+1) + scale_n(o^ι) for all n ∈ ℕ, there is a closed T with trunc_n T = S_n for all n;
  - (C7) for lattices A, rel(A, scale_(−φ)(o^ι)) + rel(scale_φ(o^ι), A) → 0 as φ → +∞.
- *Definitions.*
  - A closed S is pure if S ⊆ o^ι and S ∩ scale_t(o^ι) = scale_t S for all t ≥ 0. Its local rank is lr(S) = rel(S, scale_1(o^ι)).
  - For closed S ⊆ o^ι:
    - N_S(φ) = rel(S, scale_φ(o^ι)) for φ ≥ 0;
    - rate(S) = rel(S, scale_1 S);
    - sat(S) is the least closed upper bound of {o^ι ∩ scale_(−t) S : t ≥ 0}.
  - Scalar conditions as in G2. Only the values of scale on closed subspaces matter.
- *Statements.* Let S, S′ be closed, B ∈ C(κ), g a κ × ι matrix over R, and s, t real.
  - (a) Flow:
    - scale_(s+t) = scale_s ∘ scale_t and scale_0 = id on C(ι). So scale_t is a bijection of C(ι) with inverse scale_(−t), and an order automorphism;
    - scale_t S ⊆ scale_s S for s ≤ t;
    - scale_t fixes 0 and commutes with +, ∩, S ↦ gS, (S, B) ↦ S ∩ g⁻¹B and ⊕;
    - n^ι is closed for closed n ∈ C(1), and scale_t(n^ι) = (scale_t n)^ι;
    - scale_t preserves rel on closed subspaces, and ind(scale_t A) = ind A − t·card ι;
    - every lattice satisfies A ⊆ shift_s A for s ≥ 0, which is the condition chain.
  - (b) Truncation:
    - φ ↦ rel(trunc_φ S, trunc_φ S′) increases to rel(S, S′);
    - S ⊆ S′ exactly when S ⊆ trunc_n S′ for every n ∈ ℕ, and closed subspaces with equal truncations are equal;
    - rel(S, o^ι) < ∞, and S is a lattice exactly when rel(o^ι, S) < ∞;
    - ind(trunc_φ A) → ind A for lattices A.
  - (c) Monotone families:
    - a decreasing family (A_t)_(t∈ℝ) of closed subspaces has a greatest closed lower bound S, with rel(A_t, trunc_φ S) → 0 as t → ∞ for every φ;
    - an increasing family (A_t)_(t≥0) below a closed U has a least closed upper bound S, with rel(S, trunc_φ A_t) → 0.
  - (d) Rate, for closed S, S′ ⊆ o^ι:
    - N_S is finite, continuous and convex on [0, ∞), with N_S(φ) ≤ φ·card ι;
    - rel(S, scale_t S) = t·rate(S) for t ≥ 0, and N_S(φ)/φ → rate(S);
    - rate is monotone;
    - rate(S + S′) + rate(S ∩ S′) = rate(S) + rate(S′);
    - rate(S) = rate(gS) + rate(S ∩ ker g).
  - (e) Purity:
    - a closed S ⊆ o^ι is pure exactly when N_S(φ) = φ·lr(S) for all φ ≥ 0;
    - for pure S, lr(S) = rate(S) and rel(S, scale_t(o^ι)) = rel(S, scale_t S) = t·lr(S) for t ≥ 0;
    - o^ι is pure with lr = card ι, and 0 is pure with lr = 0;
    - for S, S′ pure in ι coordinates and B pure in κ coordinates, S ∩ S′, S ∩ g⁻¹B and S ⊕ B are pure, with lr(S ⊕ B) = lr S + lr B;
    - for pure S ⊆ S′, lr S′ ≤ lr S forces S = S′.
  - (f) Saturation, for closed S, S′ ⊆ o^ι:
    - sat(S) exists, is pure, contains S, lies in every pure subspace containing S, and has lr(sat S) = rate(S);
    - sat(S ∩ S′) = sat S ∩ sat S′ and sat(g·sat S) = sat(gS);
    - lr ∘ sat is modular, and lr(sat S) = lr(sat gS) + lr(sat(S ∩ ker g)).
  - Restriction of scalars along R′ → R (G1).
- *Route.* As filed: (C5) and strictness give the truncation criterion; (C3) transports truncations; (c) is built from limits of truncations and (C6); (d) from additivity of t ↦ rel(S, scale_t S); (e)–(f) from (c)–(d).
- *Locators.* LSD/ClosedSubmoduleSystem.lean, SIdentity2.lean, SMembership.lean; SRI/RangeGtRel.lean, MatrixZMod.lean, DirectSumSubmodules.lean.

**T5. Actions on closed systems** (filed §5; status T1).

- *Definition.* An action of a group Γ on a closed system is a family of maps a_g of Sub(ι) such that, on closed subspaces:
  - a_g maps C(ι) to C(ι);
  - a_1 = id and a_(gh) = a_g ∘ a_h;
  - a_g preserves rel and fixes o^ι;
  - a_g commutes with +, S ↦ tS, (S, B) ↦ S ∩ t⁻¹B (R-matrices), ⊕ and every scale_t.
- (a) On C(ι), each a_g is an order automorphism with inverse a_(g⁻¹). It commutes with ∩ and fixes 0 and every scale_t(o^ι). It preserves rel(o^ι, ·), rel(·, o^ι), L(ι), ind, purity, local rank, sat and greatest closed lower bounds.
- (b) On L(1) it preserves ∩, ind, the shifts and o. So it induces an action of Γ on X by isometries fixing o (T1(e)).
- *Locators.* SRI/ClosedSubmoduleSystemAction.lean.

### Filtrations into X: the lattice of a filtration, places, local heights

**T6. The lattice of a filtration** (filed §6; status T1; with G3).

- *Definitions.* Let T be a closed system and 𝔏 a continuous rank lattice of total rank 1.
  - A realisation of 𝔏 in T is a monotone map r : 𝔏 → Sub(1) such that every r(S) is pure with lr(r(S)) = val S.
  - For s : ℝ → 𝔏 put F_s = {scale_(−β) r(s(β)) : β ∈ ℝ}.
- *Statements.*
  - (a) r(⊤) = o and r(⊥) = 0.
  - (b) Let s be decreasing with β ↦ val s(β) − 1_(β<0) integrable. Then F_s has exactly one least closed upper bound n(s). It is a lattice, with ind n(s) = ∫ (val s(β) − 1_(β<0)) dβ. For an L² filtration y this integral is m(y).
  - (c) If moreover s takes the value ⊤, n(s) is the least upper bound of F_s among all one-coordinate distinguished subspaces.
  - (d) Let s, s′ be as in (b).
    - s ≤ s′ pointwise implies n(s) ⊆ n(s′);
    - n(s(· − c)) = scale_(−c) n(s);
    - if both take the value ⊤ and s(β), s′(β) are comparable for every β, then n(s ⊔ s′) = n(s) + n(s′);
    - if s takes the values ⊤ and ⊥, then n(s) ∈ X (G3 extends this below).
  - (e) Let y, y′ be any L² filtrations (G3), with F = n(y) and G = n(y′). Then F, G ∈ X and rel(F, shift_u G) ≤ I(y, y′, u) for every real u. Hence d(F, G) ≤ d(y, y′) and d(F, o) = ‖y‖. If r(y_a ⊔ y′_b) = r(y_a) + r(y′_b) for all a, b (for instance when all values are comparable), both inequalities are equalities and n(y ⊔ y′) = F + G.
  - (f) There is exactly one continuous Λ from the L² filtrations of 𝔏 to X with Λ(y) = n(y) for finite-step y, and Λ = n on all L² filtrations (G3). Moreover:
    - Λ is 1-Lipschitz;
    - Λ(const_0) = o and Λ(shift_c y) = shift_c Λ(y);
    - ind Λ(y) = m(y) and d(Λ(y), o) = ‖y‖.
- *Route.* As filed for (a)–(d):
  - least upper bounds of sets of closed subspaces between two lattices;
  - a Riemann-sum computation of ind N(c) through purity;
  - two monotone limits.

  For (e)–(f), use G3.
- *Note.* A realisation is only monotone. Exactness of r on sums is a hypothesis (e), never a theorem here.
- *Locators.* FH/CmpPure.lean; SRI/DirectSumSubmodules.lean, AlgebraMapIff.lean, ExistsIsLUB.lean, InfMemTerm.lean, ClosedSubPurePureData.lean, SubmoduleSystemIdentity.lean. The exact-join case is in projects/14-l-function-zeros/src/P/RationalPointApproximation/StepIntegrals/DistIdentity.lean.

**T7. Places, the point ev(y) and the pairing b** (filed §7; status T1).

- *Definitions.* Let 𝔏 be a continuous rank lattice of total rank 1.
  - A place for 𝔏 consists of:
    - a closed system T;
    - a realisation r of 𝔏 in T;
    - a closed, geodesically convex, nonempty B ⊆ X;
    - a continuous Λ from the L² filtrations into B such that, for every finite-step y, Λ(y) is the least upper bound of {scale_(−β) r(y_β)} among all one-coordinate distinguished subspaces.
  - By T6(c), (f), Λ is the map of T6(f), and every closed system with a realisation is a place with B = X.
  - Put ev(y) = Λ(y°), with y° the centred filtration (CRL 7.2(d)).
  - Put b_y = b_γ for the ray γ(ξ) = ev(ξ·y) of speed ‖y°‖ (CRL2 3.1).
- (a) Properties of Λ and ev:
  - Λ is 1-Lipschitz, ind Λ(y) = m(y), and Λ(shift_c y) = shift_c Λ(y);
  - ev(y) = scale_(m(y)) Λ(y), and Λ(const_0) = ev(const_0) = o;
  - ev(y) ∈ B and ind ev(y) = 0;
  - d(Λ(y), o) = ‖y‖ and d(ev(y), o) = ‖y°‖;
  - {n ∈ B : ind n = 0} is closed, convex and nonempty.
- (b) d(ev(ξ·y), ev(ξ′·y)) = abs(ξ − ξ′)·‖y°‖ for ξ, ξ′ ≥ 0, and d(ev y, ev y′) ≤ d(y°, y′°).
- (c) Properties of b:
  - b_y(n) exists for all y and n, b_y(o) = 0, and b_(shift_c(ξ·y)) = ξ·b_y for ξ ≥ 0;
  - b_y is geodesically concave and ‖y°‖-Lipschitz;
  - abs((b_y(n) − b_y′(n)) − (b_y(n′) − b_y′(n′))) ≤ d(y°, y′°)·d(n, n′);
  - ⟨y°, z°⟩ ≤ b_y(ev z) (CRL2 4.1, 7.2);
  - d(n, ev y)² ≤ d(n, o)² + ‖y°‖² − 2·b_y(n).

  The filed text states the difference bound (third clause) and the last inequality for all points; the source has them only for points of log index 0.
- (d) Let g be an isometry of X, and γ a continuous self-map of the L² filtrations with:
  - γ(ξ·y) = ξ·γ(y) for ξ ≥ 0 and γ(y°) = γ(y)°;
  - Λ(γ(y)) = g(Λ(y)) for finite-step y.

  Then ev(γ(y)) = g(ev y) and b_(γ(y))(g(n)) = b_y(n).
- *Route.* As filed:
  - CRL2 3.1 for existence, concavity, the Lipschitz bound and the last inequality;
  - CZ 1.3 for the difference bound;
  - CRL2 7.2 for the pairing.
- *Locators.* SRI/GeometryPlace.lean; CG/IsClosedConvexNonempty.lean.

**T8. Local heights** (filed §8; status T2 for (a)–(f) and (h), status T1 for (g)).

- *Definition.* Let T be a closed system. For S pure in ι coordinates and n ∈ L(1), h(S, n) is the limit as φ → +∞ of rel(n^ι ∩ scale_(−φ) S, S) − rel(S, n^ι ∩ scale_(−φ) S).
- (a) The bracket and the limit:
  - the bracket equals ind(n^ι) − ind(n^ι + scale_(−φ) S) + φ·lr(S); it increases in φ and is bounded, so h exists;
  - h(S, n) = lim (φ·lr(S) − rel(scale_(−φ) S, n^ι));
  - if n ⊆ scale_(−φ) o, the bracket at φ already equals h(S, n);
  - every X′ ⊆ n^ι ∩ scale_(−φ) S with rel(S, X′) < ∞ has rel(X′, S) − rel(S, X′) ≤ h(S, n).
- (b) Normalisations:
  - h(S, o) = 0, h(0, n) = 0 and h(o^ι, n) = card ι·ind n;
  - h(S, scale_(−ϑ) n) = h(S, n) + ϑ·lr S;
  - h(S ⊕ S′, n) = h(S, n) + h(S′, n) for S′ pure in κ coordinates;
  - h(S, n) − h(S, n′) ≤ card ι·rel(n, n′).
- (c) If S ⊆ S′ are pure and scale_φ o ⊆ n ⊆ scale_(−φ) o, then abs(h(S′, n) − h(S, n)) ≤ φ·(lr S′ − lr S).
- (d) Let S, S′, S″ be pure in ι coordinates, with S + S′ ⊆ S″ and rel(S″, S + S′) < ∞. Then h(S, n) + h(S′, n) − rel(S″, S + S′) ≤ h(S″, n) + h(S ∩ S′, n).
- (e) Let t be a κ × ι matrix, S and S ∩ ker t pure, S′ pure in κ coordinates, tS ⊆ S′ and rel(S′, tS) < ∞. Then h(S, n) ≤ h(S ∩ ker t, n) + h(S′, n) + rel(S′, tS).
- (f) If st = 1, then h(tS, n) = h(S, n).
- (g) Squeezed lattices and approximation:
  - a lattice n with scale_φ o ⊆ n ⊆ scale_(−φ) o is a point of X;
  - for x ∈ X, the points (x ∩ scale_(−k) o) + scale_k o converge to x in X and in relative size;
  - rel(x, x′) ≤ d(x, x′);
  - for squeezed x, x′, d(x, x′)² ≤ 4φ·(rel(x, x′) + rel(x′, x)).
- (h) For a place, a finite-step y and a point n with ind n = 0, b_y(n) = ∫ h(r(y_β), n) dβ. The integrand vanishes outside a bounded interval.
- *Status and route.*
  - (a)–(f) are limit comparisons through the bracket formula. The lemmas under the source's proofs are not outlined; the design names where the difficulty lies.
  - (h) is outlined in five steps. The difficulty is the local identity ind(n ∩ G) − ind(o ∩ G) = h(S, n) for G = n(s) and squeezed n (step 2).
  - (g) has a complete route.
- *Locators.* FH/BoundedDegree.lean; SRI/GeometryPlace.lean, GrpOverStep.lean.

### Arithmetic of closed systems

**T9. Scalars and determinants** (filed §9; status T1; with G2). Let T satisfy the v-scalar condition.

- (a) Let t be an integer κ × ι matrix that is injective on ℤ^ι. Then S ∩ ker t = 0 and rel(tS, tS′) = rel(S, S′) for closed S, S′ ∈ C(ι).
- (b) Let p be an integer ι × ι matrix with det p ≠ 0. Then rel(o^ι, p·o^ι) = v(det p), and rel(o^ι, pY) = rel(o^ι, p·o^ι) + rel(o^ι, Y) for closed Y ⊆ o^ι.
- The filed statement is the case v = v_ℓ, and v = 0 gives rel(o^ι, p·o^ι) = 0.
- *Route.*
  - (a) A rational left inverse with cleared denominators gives an integer s and an integer q ≠ 0 with st = q·1.
  - (b) Smith normal form (Mathlib `Submodule.smithNormalFormOfRankEq`), with no divisibility between the d_i used.

  The source argues by induction instead, for the place at ℓ of an arithmetic Gaussian geometry, a later roadmap.
- *Check.* For p = ℓ·1 in one coordinate under the condition at ℓ, rel(o, ℓ·o) = 1.
- *Locators.* GBE/RelEqPadicValInt.lean, HdiagDiagonal.lean.

**T10. Reduction of a closed system** (filed §10; status T2 for (a), status T1 for (b) and (c) given (a); R = ℤ).

- (a) There are a finite-mass system M over ℤ of mass 1 and order embeddings e : Sub_M(ι) → Sub_T(ι) with the following properties:
  - the image of e is the set of closed S with scale_1(o^ι) ⊆ S ⊆ o^ι;
  - rank X′ = lr(e X′);
  - e(tX′) = t·e(X′) + scale_1(o^κ) and e(t⁻¹Y) = t⁻¹e(Y) ∩ o^ι;
  - e preserves ∩, + and ⊕, e(⊤) = o^ι and e(0) = scale_1(o^ι).

  Under the scalar condition at a prime P there is such an M over F_P. Under the trivial scalar condition there is one over ℚ, with integer matrices acting through ℤ → F_P, resp. ℤ → ℚ.
- (b) Let K = F_P or ℚ with M, e as in (a). For closed S ⊆ o^ι let ρ(S) be the X′ with e(X′) = trunc_1 S. Then:
  - ρ is monotone and onto Sub_M(ι);
  - rank ρ(S) = lr S and ρ(trunc_1 S) = ρ(S);
  - ρ commutes with +, images, the preimage form ρ(trunc_1 S ∩ t⁻¹ trunc_1 B) = ρ(S) ∩ t̄⁻¹ρ(B), and ⊕;
  - ρ(o^ι) = ⊤ and rel_M(ρ S, ρ S′) = rel(S, S′ + scale_1(o^ι)).
- (c) If K = F_P, an action of Γ on T (T5) induces an action on M by rank-preserving morphisms (CRL 12.1), with b_g(ρ S) = ρ(a_g S).
- *Route.* M is the sub-quotient o/scale_1(o) (CRL 12.3), restricted to the subspaces that come from closed ones. The restriction lemma and the two changes of coefficient ring are the source's and are not outlined.
- *Locators.* FMS/Lift.lean; SRI/DepSubalgebraEndDegreeDepData.lean.

**T11. A closed system around a lattice system** (filed §11; status T2; over R by G1, with the fallback stated there).

- *Statement.* Let N be a lattice system with chain and tails (G6). Then there are a closed system T and, for every finite ι, an order isomorphism e_ι from L_N(ι) onto L_T(ι) with these properties:
  - it preserves relative sizes and maps o^ι to o^ι;
  - it commutes with the shifts, with A ↦ tA for right-invertible t, with (A, B) ↦ A ∩ t⁻¹B and with ⊕.

  Both hypotheses hold in the lattice system of every closed system (T4(a), (C7)), so they are necessary.
- *Route.* Outlined, as filed:
  - towers in ∏_q W/P_q with P_q = shift_(−q)(o);
  - the measured system given by len;
  - completion (CRL 11.6);
  - the embedding A ↦ lim(A, A, …);
  - closed subspaces as limits of decreasing towers of lattices.

  The closedness of the image under limits and the lemma on limits of decreasing towers are the source's.
- *Locators.* TFR/SubEqApp.lean, ShiftPreorder.lean, ComapSubmodule2.lean, AntitoneLim.lean, AntitoneConstImC.lean, Shift2.lean; LSD/ComapSubmodule.lean.

**T12. Example: real filtrations of a module of finite length** (filed §12; status T1; with G4). Let E be an R-module of finite positive length.

- *The data.*
  - W is the R-module of functions ℝ → E.
  - V = (V_ω)_(ω∈ℝ) ranges over the families of submodules of E^ι that are decreasing and left-continuous, with V_ω = ⋂_(ω′<ω) V_ω′, and [V] = {f : f(ω) ∈ V_ω for all ω}.
  - Sub(ι) = {[V]}, and rel([V], [V′]) = (1/length(E))·∫ length(V_ω/(V_ω ∩ V′_ω)) dω.
  - o = [V^o], with V^o = E on (−∞, 0] and 0 after.
  - L(ι) consists of the [V] that are E^ι for small ω and 0 for large ω, and C(ι) of the [V] that are 0 for large ω.
  - shift_s[V] = [V_(·−s)] and scale_t[V] = [V_(·+t)].
  - 𝔏_E is the submodule lattice of E with val = length/length(E), and r(S) = [ω ↦ S for ω ≤ 0, 0 after].
- (a) This is a closed system over R. It satisfies the trivial scalar condition exactly when nonzero integers act bijectively on E. Its pure subspaces are the closed [V] constant on (−∞, 0] and 0 on (0, ∞), with lr = length(V_0)/length(E).
- (b) X = L(1). Its points are exactly the L² filtrations of 𝔏_E, via y ↦ [y]. Its distance is the d of CRL 5.1, and ind = m.
- (c) r is a realisation of 𝔏_E. The place (T, r, X, Λ) has Λ(y) = [y], a bijective isometry onto X.
- *Route.* The filed verification, with length for dimension (G4).
- *Checks.*
  - R = K a field: the filed case.
  - K = E = ℚ, read over ℤ by restriction of scalars (G1): the case RealisationOfMatrixRankFunctionalsPartII uses.
  - The scalar condition at a prime fails in characteristic 0, since ℓ·o = o ≠ scale_1 o.
- *Source.* None: the source has no explicit closed system. The verification is the route.

## Suppliers

- **ContinuousRankLatticesAndFiltrations** (board design #36817, FIX~2 head 6dbf842; not yet in the merge order). Sections used, by design number:
  - 1.1–1.4;
  - 3.1–3.3;
  - 4.2–4.3;
  - 5.1–5.3;
  - 6.2, 6.4;
  - 7.2(d);
  - 9.1, 9.2;
  - 10.1–10.3;
  - 11.6;
  - 12.1, 12.3.
- **ContinuousRankLatticesAndFiltrationsPartII** (board design #36842, head ab2f966; not yet in the merge order). Sections 1.1, 3.1, 4.1, 7.2.
- **CATZeroSpaces** (main). Sections 1.1, 1.3, 3.1.
- **Tau Ceti.** `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment`, `TauCeti.busemann` (through CRL2 3.1).
- **Mathlib.** As listed under Scope.
- This roadmap goes after the two designs in the merge order. Nothing on main or in an open pull request is a further supplier.

## Consumers

- **RealisationOfMatrixRankFunctionalsPartII** (board target #36931). It cites the filed §3, (a), (b), (d); §4, (a), (b); §5, (b); §11; §12 for Checks; chain, tails and the two scalar conditions. Under G1 it instantiates R = ℤ, and its Checks use T12 over ℤ through restriction of scalars.
- **EntropyProfilesAndGaussianModelsPartII** (board target #36876). It cites the filed §§3, 4, 10, 11, with T10(a) under the trivial scalar condition for its representation theorem.
- **Later, unfiled roadmaps of the family:**
  - arithmetic Gaussian geometries (T6, T7, T9, T10);
  - Arakelov degrees on them (T7, T8);
  - saturated realisations and local systems at primes (T4, T6).
- **Not consumers.**
  - RealisationOfMatrixRankFunctionals (#36844) and EntropyProfilesAndGaussianModels (#36875) do not cite this target.
  - CATZeroSpaces is a supplier. The filed suggestion that it "could cite" T2 and T7(c) cannot become an edge without a cycle. T2 records the link instead, through its Checks.

## Sources

- **AAC26.** The readable edition of the Alpöge–Anonymous–Claude Lean proofs: GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd (2026-12-16), licensed Apache-2.0.
  - Its NOTICE credits the original release to Levent Alpöge and the edition to Andrew V. Sutherland.
  - It is the same work, under the same key, as in ContinuousRankLatticesAndFiltrations and its Part II.
  - It is a machine-written Lean 4 development over Mathlib, unrefereed. It is cited for definitions and for the routes of the parts of status T2. Its identifiers are not used.
  - All 41 files the filed target names exist at that commit: 40 in project 11 and DistIdentity.lean in project 14. All were read through the sources service, and none contains `sorry` or an axiom.
  - One more file was read for G3 (ArakelovDegreeBounds/BoundedStepFiltrations/OfApply.lean).
  - The per-target files are listed with each target above. The manifest locator is folder-level.
  - Licence class: author-page, since the URL names Sutherland.
- **Libraries.** Mathlib and Tau Ceti at the pins of the roadmap repository. They are not manifest entries.
- **Comparison only.** ClassicalArithmeticCompletion 3.3 and 3.40 (a roadmap, not a source).
- No book or paper is needed: the filed text cites none, and every status T1 route is complete from the suppliers. Nothing was requested.

## Risks

- **Supplier numbering in flux.** Both roadmap suppliers are designs under review. Their numbers can change in later FIX rounds; ContinuousRankLatticesAndFiltrations has already had one. The design must recheck the table above against their heads when it starts, and cite only the design numbers.
- **Status T2 parts rest on an unrefereed machine development.** T8(a)–(f) and (h), T10(a) and T11 point to AAC26 for the lemmas they do not outline. The files are legal and complete, with no `sorry`, but long. The design must name the hard step in each case:
  - the local identity of T8(h), step 2;
  - the restriction lemma and the coefficient changes of T10(a);
  - the closedness of the image and the decreasing-tower lemma of T11.
- **G1 fallback.** If a step of T11's tower lemmas needs ℤ, T11 stays over ℤ. T4–T8 do not depend on that.
- **G5 must match CRL 3.1 exactly.** The identification of L² points with L² filtrations depends on the precise definition there: limits at ±∞ and left-continuity. If they differ, the Check is adjusted. No target depends on it.
- **Suggested.lean.** The acceptance test needs carriers that neither Mathlib nor Tau Ceti has: real-valued lattices, measured submodule systems, lattice and closed systems, L² filtrations.
  - CRL's package will define some of them. This roadmap's Suggested.lean must reuse those definitions once they exist, or keep its own minimal ones aligned with them.
  - The statable core is T1–T2: a shift-lattice class and "the L² points form a complete `TauCeti.IsCATZeroSpace`". T3–T4 can follow as structures on a submodule system.
  - n(s), Λ, sat and greatest closed lower bounds are partial objects, stated with ∃!, with no sorry'd data.
- **Naming clashes.** These are covered under Naming: place, local height, lattice and closed system, and X in T9(a).
