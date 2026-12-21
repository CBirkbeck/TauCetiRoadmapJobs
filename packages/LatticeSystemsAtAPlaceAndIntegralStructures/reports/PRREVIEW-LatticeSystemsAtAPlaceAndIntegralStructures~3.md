# Review of LatticeSystemsAtAPlaceAndIntegralStructures (pull request #7650 at 5c0a1bb)
**Verdict:** accepted

**Summary.** Accepted for human final approval: no blocking findings, small corrections or format notes. The headline statements, their hypotheses and the supplier interfaces agree; the independent elaboration and dependency checks passed. Scope has already been decided by a maintainer, and this full review leaves no additional question for human decision.

## Verified sound

The computations below use a DVR O, uniformiser ϖ, fraction field K and d = 1 unless stated otherwise. Bₙ denotes ϖⁿOʳ in arity r; a lattice with elementary exponents (aᵢ) has value −Σaᵢ. A negative control deliberately drops the specified hypothesis; it does not contradict the stated theorem. Section numbers refer to `TauCetiRoadmap/LatticeSystemsAtAPlaceAndIntegralStructures/README.md`.

| statement | instances tried | computed left side | computed right side | result; change |
|---|---|---|---|---|
| Conventions; 1.1(A3–A5) | O, ϖO, ϖ⁻¹O | values 0, −1, 1 | −s for s = 0, 1, −1 | agrees; none |
| 1.1(A5), scaling control | replace val by 2·val | val(ϖO) = −2 | required −1 | excluded by A5; none |
| 1.1(A5), arity control | add c₂ = 1, c₁ = 0 | val(o²) = 1 | required 0 | excluded by A5; none |
| 1.1(a), exactness and products | X = ϖ²O, Y = O, shift 1 | values −3, −1; difference −2 | original difference −2; product shift ϖ³O ⊕ ϖO | agrees; none |
| 1.1(b), no extrema | balls in arity r > 0 | values −sr, unbounded both ways | any least/greatest value would bound them | impossible; none |
| 1.1, empty arity and zero ring | r = 0; zero coefficient ring | empty power value 0; zero-ring πo = o | A5 gives 0; zero-ring values would be −1 = 0 | empty allowed, zero ring excluded |
| 1.1, real-flow comparison | shift at −s; s = 1 | value −1, shifted o below o | π¹o and value −1 | agrees; none |
| 1.2(a), full-lattice model | X = O(ϖ,ϖ) + ϖ³O² | exponents (1,3), value −4 | idx(X,O²) = −4 | agrees; none |
| 1.2(a), normalisation | d = 2, X = O ⊕ ϖO | value −1/2 | idx(X,O²)/2 = −1/2 | agrees; none |
| 1.2(a), P6 and closure | A = O, t = ϖ², B = ϖ³O | tA+B = ϖ²O; preimage = ϖO; sum −3 | val A + val B = −3 | both full; none |
| 1.2(a), completeness | distinct full lattices, dimension d | distance ≥ 1/d | Cauchy tail with distance < 1/d is constant | agrees; none |
| 1.2(b), field lattice calculus | A = ϖ⁻¹O, reference O | lengths 1 and 0, value 1 | signed quotient-length value 1 | agrees; none |
| 1.2, infinite residue field | k[[x]], arity two, depth 1 | endpoint values −2, 0; every line −1 | lengths 2, 0, 1, irrespective of cardinality | agrees; none |
| 1.2, finite quotient counts | p = 2, depths 3 and 4; p = 3, depth 2 | 37, 83, 23 submodules in rank two | sums of subgroup counts: 37, 83, 23 | agrees; none |
| 1.2, nonlocal model | full ℤ-lattices, shift by p | idx(ℤ,pℤ) = 1 | val(pℤ) = −1 | locality not forced; none |
| 1.3(a), balls and boxes | depths (1,2), common depth 2 | B₂² ≤ ϖO ⊕ ϖ²O; value −4 | coordinate inclusions 2 ≥ 1,2 | agrees; none |
| 1.3(b–d), matrices and balls | scalar ϖ, X = O, Y = ϖ²O, φ = 1 | preimage inside B₁ is ϖO | B₁ ∩ (O ∩ ϖ⁻¹ϖ²O) = ϖO | agrees; none |
| 1.3(c), negative control | S = ϖ²O, T = ϖO, φ = 0, g = 1 | g(S+B₀)+T = O | gS+T = ϖO | missing containment detected |
| 1.3(e) | X = ϖ²O, s = 1 and 3 | values −1 and 0 | −2−(−1) = −1; −2−(−2) = 0 | agrees; none |
| 1.4(a–b), symmetry | coordinate swap of V = K² | o fixed, Bₙ fixed, values unchanged | symmetry and value-preservation laws | agrees; none |
| 1.4(b), negative control | h = diag(ϖ,1), d = 2 | val h(o) = −1/2 | val o = 0 | base-lattice condition excludes h |
| 2.1 definition, (a–b) | s = 2, n = 3, φ = 4,1,9 | window depths 2,0,3 | min(max(φ−2,0),3) = 2,0,3 | agrees; none |
| 2.1(c), laxness | t = ϖ, X = O, Y = B₂, s = n = 1 | t·win(X)+win(Y) = ϖO | win(tX+Y) = O | inclusion, generally strict |
| 2.1(d–e), values | exponents (1,3), s = 1, n = 2 | window exponents (0,2), value −2 | −4−(−2) = −2; width-one sum −4 | agrees; none |
| 2.1(d–e), exhaustive small cases | 143 lattices at (p,N) = (2,3),(2,4),(3,2) | 1753 window values; 143 telescoping sums | same length differences and total values | all equal; none |
| 2.1(e), negative control | X = ϖ⁻¹O, n = 1 | width-one window value 0 | val X = 1 | missing bounds detected |
| 2.1(f), composition | X = B₄, k = 1, m = 4, s = 1, n = 2 | successive window B₂ | combined window B₂ | agrees; none |
| 2.1(f), negative control | X = B₂, k = 0, m = s = n = 1 | successive window B₀ | combined window B₁ | s+n ≤ m needed |
| 2.1(g), symmetry | swap exponents (1,3), s = 1, n = 2 | swapped window exponents (2,0) | window of swapped exponents (2,0) | agrees; none |
| 2.2(a), conditions | X = O, a = ϖ², D = ϖ³O | val(ϖ²O)−val(ϖ³O) = 1 | solution ϖO; 0−(−1) = 1 | agrees; none |
| 2.2(a), zero map | X = O, a = 0, D = ϖ³O | value difference 0 | solution O, difference 0 | agrees; none |
| 2.2(b), absorbed image | t = ϖ, u = ϖ, Y = O, Y′ = ϖO, D = ϖ²O | u(tY+Y′)+D = ϖ²O | utY+D = ϖ²O | agrees; none |
| 2.2(c), chain rule | two coordinate conditions of depths 1,2 | combined count 3 | successive counts 1+2 = 3 | agrees; none |
| 2.2(d), monotonicity bound | X = ϖO ≤ X′ = O, u = 1, D = ϖ²O | count difference 2−1 = 1 | value difference 0−(−1) = 1 | upper bound attained |
| 3.1 definition, (a–c) | primitive line (1,1), depth n | every depth shift returns Ov+Bₙ; value −n | original member; n·val A₁ = −n | agrees; none |
| 3.1(a), shift composition | Xₘ = B₂ₘ, q = (1,0), q′ = (0,1) | Dq(Dq′X)ₙ = Bₙ | D(q+q′)Xₙ = Bₙ | agrees; none |
| 3.1(b–c), endpoints | balls, constant B₀, n = 0 | values −nr, 0; A₀ = B₀ | ranks 0,r; n·val A₁ = −nr,0 | agrees; none |
| 3.1, primitive-vector control | v = (ϖ,ϖ), n = 1 | original A₁ = B₁², value −2 | D(1,0)A₁ has value −1 | not a ray |
| 3.1(d–e), closure/action | constant net of a line ray; coordinate swap | limit is that ray; swap sends e₁ to e₂ | all depth-shift equations retained | agrees; none |
| 3.1, images and kernels | t = ϖ², arbitrary n | shifted image O for k ≥ 2; shifted kernel Bₙ for l ≥ 2 | image ray top; kernel ray bottom | agrees; none |
| 3.2, monotone bounded nets | image depth shifts of ϖ² indexed by ℕ² | each coordinate stabilises at O once k ≥ 2 | coordinate least upper bound O | agrees; none |
| 3.2, negative controls | constant sequences ϖʲO; indices (1,0),(0,1) | values −j; successive distance 1 | no limit; incomparable indices have upper bound (1,1) | bounds needed; directed suffices |
| 3.3(a), limit existence | images and solutions of ϖ² | limits O and Bₙ | rays of image K and kernel 0 | agrees; none |
| 3.3(b), universal property | image sequence of ϖ²; constant target O; t = 1 | limiting inclusion O ⊆ O true | all original inclusions ϖ^min(2,n)O ⊆ O true | both directions agree |
| 3.3(b), false on both sides | same image, target Bₙ; t = 1 | O ⊆ B₁ false | original inclusion fails at n = 3 | both directions agree |
| 3.3(c), least-ray construction | Xₙ = O(ϖ,ϖ)+Bₙ² | limit O(1,1)+Bₙ², rank 1 | saturated line ray, smallest containing X | agrees; none |
| 3.4(a), growth control | Xₙ = B₂ₙ, arity r > 0 | growth −2r; shifted depth-one value −r | increment −2r, not required −r | extra hypothesis excludes X |
| 3.4(b), preimage value identity | t = ϖ², s = 1, m = 3, r = 4 | val(P₄+B₁) = −1 | val P₄−val P₃ = −2−(−1) = −1 | agrees; none |
| 3.4(c), image and kernel growth | t = ϖ², A = O, A′ = Bₙ | −min(2,m)/m → 0; −max(m−2,0)/m → −1 | limiting depth-one values 0, −1 | agrees; none |
| 4.1(a–b), dimension module | line K(1,1), arity 2 | val Aₙ = −n; rank = −1+2 = 1 | n·(1−2) = −n | agrees; none |
| 4.1(a), P6 and rank-nullity | diagonal line, t = (1,−1), zero target | image rank 0; kernel rank 1 | source rank 1 + target rank 0 | 0+1 = 1+0 |
| 4.1(a), empty arity | unique zero-dimensional object | one ray, value and rank 0 | dimension axiom requires 0 | agrees; none |
| 4.1(c), join | lines (1,0), (1,ϖ), depth 1 | depthwise sum value −1 | true join is top, value 0 | limit construction essential |
| 4.1(c), meet | lines (1,0), (1,ϖ⁵), depth 7 | depthwise intersection exponents (2,7), value −9 | true meet B₇², value −14 | limit construction essential |
| 4.2, image dimension | diagonal line; t = (1,−1) and (1,0) | cond/m = 0 and 1 for m > 0 | image dimensions 0 and 1 | agrees; none |
| 4.2, total division at zero | m = 0 | cond(A₀;t;B₀)/0 = 0 | limit uses m → ∞, unaffected | no missing nonzero binder |
| 4.3, symmetry action | swap coordinates of line e₁; also π¹ | swapped ray has rank 1 | exact action preserves rank 1; π¹A₀ = B₁ ≠ B₀ | symmetry condition needed |
| 5.1(a), integral structure | tautological structure, bottom/top/line | values −nr,0,n(1−r) | n·(dim−r), dimensions 0,r,1 | agrees; none |
| 5.1(b–c), inclusions and distance | tautological structure; t = ϖ² on top | image approximation B_min(2,n) ⊆ O; map on rays identity | target top; distance unchanged | agrees; none |
| 5.2 definition, (a) | t = ϖ², depths 0–4 | iₙ = 0,1,2,2,2 | nonnegative increasing; supremum 2 | agrees; none |
| 5.2(a), identity and zero | arbitrary ray; t = 1 or 0 | both relative-image differences 0 | claimed truncated indices 0 | agrees; none |
| 5.2(b–c) | t = ϖ², n = 3 | conditions 1; kernel value difference −1−(−3) = 2 | 3−i₃ = 1; i₃ = 2 | agrees; none |
| 5.2(d), increments | t = ϖ², n = 2, k = 1 | i₃−i₁ = 2−1 = 1 | val(ϖO+B₂)−val B₂ = −1−(−2) = 1 | agrees; none |
| 5.2, matrix examples | diag(ϖ,ϖ²); rows (ϖ,ϖ),(0,ϖ) | sequences 0,2,3,3,… and 0,2,2,… | determinant valuations 3 and 2 | agrees; none |
| 5.2, supremum convention | unbounded nonnegative real family n | real supremum 0 | ENNReal supremum ∞ | intended index avoids junk value |
| 5.3(a), image bound | t = ϖ², u = 1, n = 1, D = B₁ | count difference 1−0 = 1 | i₁ = 1 | upper bound attained |
| 5.3(a), negative control | same data, D = B₃ | count difference 3−1 = 2 | i₁ = 1 | Bₙ ≤ D needed |
| 5.3(b), kernel bound | v(t) = 2, n = 3, k = 1, u = 1, D = B₃ | middle 4−max(2,3) = 1 | i₁ = 1 ≤ 1 ≤ i₄ = 2 | agrees; none |
| 5.3(b), boundary values | k = 0 or n = 0, scalar valuation a | middle 0 or min(a,k) | i₀ = 0 or both bounds iₖ | agrees; none |
| 5.4(a), composition bounds | t = u = ϖ, n = 1 and 2 | iₙ(ut) = 1 and 2 | 1 ≤ 1 ≤ 2; 1 ≤ 2 ≤ 2 | agrees; none |
| 5.4(b), kernel restriction | t = (1,0), u = (0,ϖ), S = K² | iₙ(u,ker t) = min(1,n) | iₙ(diag(1,ϖ),S) = min(1,n) | equality; none |
| 5.2–5.4, scalar sweep | a,b,n,k = 0,…,5 | 1296 combinations of min and max formulas | image, kernel and composition inequalities | all agree; none |
| 6.1(a–c), subspace ray | K(1,1); zero; whole K² | intersection O(1,1); ranks 1,0,2 | K-span K(1,1); dimensions 1,0,2 | agrees; none |
| 6.1(b), incomplete DVR | O = ℤ_(p), α ∈ ℤ_p outside ℚ | compatible approximant ray rank 1; intersection in ℚ² is 0 | no rational line yields this ray | injective, not onto |
| 6.1, ambient dimension one | d·#ι = 1 | only O and Bₙ rays | only K and 0 subspaces | Ψ onto even when incomplete |
| 6.2, complete DVR reconstruction | O = ℤ_p, αₙ → α | intersection O(1,α), K-span K(1,α) | reconstructed Aₙ = O(1,α)+Bₙ² | inverse identities agree |
| 6.2, coefficient restriction | scalar ϖ⁻¹ | maps K into K, but O to ϖ⁻¹O | ray condition would require ϖ⁻¹O ⊆ O | excluded from O-matrices |
| 6.3, completion comparison | ℤ_(2) → ℤ₂, quotient depth 4 | both residue quotients ℤ/16; 83 rank-two submodules | 83 rank-two submodules after descent | agrees; none |
| 6.3, value and window comparison | exponents (1,3), window (1,2) | before completion values −4, −2 | after completion values −4, −2 | residue-length multiplier 1 |
| 6.4, completion classification | incomplete ray for α; d = 1 | Φ(A) = ℚ_p(1,α), dimension 1 | rank A = 1 | agrees; none |
| 6.4, dimension normalisation | d = 2, arity one, completed line e₁ | rank A = 1/2 | completed dimension/d = 1/2 | agrees; none |
| 6.4, ΦΨ and hom | W = K(1,1), t = (1,−1) | ΦΨW = K̂(1,1); image 0 | scalar extension of W; every ray member mapped into Bₙ | agrees; none |
| 6.5(a–b), saturation and finite index | O = ℤ, K = ℚ, R = ℤ₂, t = diag(2,4) | quotient lengths 0,2,3,3,… | iₙ = 0,2,3,3,…; eventual index 3 | agrees; none |
| 6.5(b), singular/zero maps | t = diag(ϖ,0) or 0 on K², d = 1 | eventual quotient lengths 1 or 0 | indices 1 or 0 | no invertibility assumption needed |
| 6.5(c), noninjective O-map | O = ℤ[x], x ↦ 0, t = (x) | tS = 0; all iₙ = 0 | min(v(0),n) would be n | nonzero image in K required |
| 6.5(c), ramified/equal characteristic | v(p) = e; or k[[x]], t = xᵃ | min(e,n); min(a,n) | normalised uniformiser valuations e and a | no ℤ_p-only formula |
| 6.5(d), equivariance | integral coordinate swap, S = Ke₁ | L(gS) = R e₂+Bₙ² | gL(S) = R e₂+Bₙ² | agrees; none |

- Source audit: all 15 seeded targets and the other 7 numbered sections read; the four LSABC26 files were checked at commit 6b1a33c, including every cited declaration and the docstring-only locators.
- Pin audit: 8 length-index declarations opened in `TauCeti/Algebra/Module/Lattice/LengthIndex.lean` (definition at 81, sign at 91, quotient formula at 95, map at 117, additivity at 178, monotonicity at 196, determinant at 263, scalar at 291); no duplicate headline found.
- Pin audit: 3 descent declarations in `TauCeti/Algebra/Module/Lattice/Completion.lean:46`, 4 completion-valuation declarations in `TauCeti/Topology/Algebra/ValuativeRel/Completion.lean:104`, and scalar-extension declarations in `TauCeti/Algebra/Module/Lattice/BaseChange.lean:74` and `TauCeti/Algebra/Module/Lattice/IndexBaseChange.lean:64` opened with their hypotheses.
- Pin audit: full-lattice predicates and closure in `Mathlib/Algebra/Module/Lattice/Full.lean:39`, Krull intersection in `Mathlib/RingTheory/Filtration.lean:424`, freeness in `Mathlib/LinearAlgebra/FreeModule/PID.lean:349`, flatness in `Mathlib/RingTheory/Flat/TorsionFree.lean:141`, and the cited matrix, topology, base-change and Cesàro APIs read; no missing finiteness or separation hypothesis found.
- Lean audit: all 36 elaborated declaration types compared with the README using a scratch copy with `#check @name`; no lost binder or required signature change. Independent `lake env lean` succeeded with precisely 10 `sorry` warnings; all 10 admitted theorems resisted `simp`, `rfl` and `infer_instance`, with no matching single pinned theorem found.
- Automatic checks: the targeted build, dependency, section, supplier-gap and text/form checks passed at this head; independent dependency and section runs also passed. No failed check was set aside.
- Change audit: 3 new files, no outside-folder diff, no old section or fingerprint changed, `core = true`; title, description and the `roadmap-summary` block agree with the new folder. The earlier review stopped at scope and supplied no substantive finding to carry forward.
- Ownership audit: all 5 closest roadmaps read, all supplier sections in the table below resolved, main/open/package searches made by object, and the 3 advertised downstream statements traced below.

The 15 seeded locator checks are recorded explicitly here. The source is code, so file and declaration are its locators; there are no printed theorem/page numbers to substitute. The claims labelled as derivations in the README were checked as derivations, not credited to a nonexistent source theorem.

| target | LSABC26 locator opened | support and hypotheses |
|---|---|---|
| 1.1 | Basic.lean, `PlaceModule`, `twist_add`, `val_twist` | Complete valued module, exact integer action and normalised powers; abstract calculus transfer uses the cited representation and exact-map results. |
| 1.2 | Basic.lean, module docstring | Motivation only; full DVR model is explicitly new, derived from full-lattice closure, length index and discrete metric completeness. |
| 1.3 | Basic.lean, `ball` through `val_ball_inf_twist` | Matrix sizes, ball containment, integer shifts and value signs agree. |
| 2.1 | Basic.lean, `layer` through `layer_layer`, `app_layer` | Nonnegative depths, width, bounded telescoping and s+n ≤ m retained. |
| 3.1 | Ray.lean, `depthShift`, `IsRay` and their properties | Both shift parameters, all-depth fixedness, nontrivial limit filter and linear values retained. |
| 3.2 | Ray.lean, `exists_tendsto_of_mem_Icc` | Source uses a join-semilattice; the stated directed-preorder extension is supplied by ContinuousRankLatticesAndFiltrationsPartIII §4.2. |
| 3.3 | Ray.lean, `tendsto_limitRay`, `isRay_limitRay`, `mem_hom_limitRay_iff` | Enlarging source and shrinking target hypotheses retained; least/greatest universal statements derived with t = 1. |
| 3.4 | Ray.lean, `tendsto_val_div_val_limitRay`, `IsRay.tendsto_val_mapSup_div`, `IsRay.tendsto_val_infComap_div` | Increment identity present; continuity and Cesàro argument work at the stated generality. |
| 4.1 | GenericFibre.lean, `rayModule`, `genericFibre`, `val_ray`, complete-space instance | Operations are limit rays; rank includes the arity offset; completeness argument uses monotone convergence. |
| 4.3 | GenericFibre.lean, `rayAction` | Symmetry fixes o and commutes with twists; its action is exact and preserves rank. |
| 5.2 | IntegralStructure.lean, `truncatedIndex`, `truncatedIndex_add_sub`, `truncatedIndex_mono`, `index` | Finite-depth identities match; README explicitly replaces the source's real supremum by an ENNReal supremum. |
| 5.3 | IntegralStructure.lean, `conditions_map_sub_mem_Icc`, `conditions_infKer_sub_mem_Icc` | Ball containment, box depths and the two kernel bounds match. |
| 6.2 | GenericFibre.lean, `genericFibre` docstring | Comparison asserted without proof there; README supplies compatible-lift and saturation proof, assuming completeness. |
| 6.4 | GenericFibre.lean, `genericFibre` docstring | README proves the completion version by §§6.2–6.3; no finite residue-field assumption used. |
| 6.5 | IntegralStructure.lean, module docstring, `truncatedIndex`, `index` docstrings | Classical motivation only; README proves extension-field saturation and eventual finite length using its stated scalar compatibility. |

Supplier citations below are read at #7645 (`DimensionModulesAndDefinableSubspaces`, head e84eda9) and #7443 (`ContinuousRankLatticesAndFiltrationsPartIII`, head 941929c). The line numbers identify their respective `TauCetiRoadmap/<name>/README.md` files. Additional Check-only suppliers are identified in their rows. Each row is a separately resolved section citation, including every supplier in a numbered section's Needs line.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes, line 104 | yes | Distance, contraction, continuity and completeness. |
| 1.1 | DimensionModulesAndDefinableSubspaces §1.3 | yes, line 131 | yes | Products exist in a submodule calculus. |
| 1.1 | DimensionModulesAndDefinableSubspaces §2.1 | yes, line 156 | yes | Strictness turns equivalence into equality. |
| 1.1 | DimensionModulesAndDefinableSubspaces §3.2 | yes, line 293 | yes | Boxes, products, uniqueness and matrix action on powers. |
| 1.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes, line 696 | yes | Lax-map criterion and product preservation. |
| 1.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes, line 739 | yes | Exactness, injectivity, isometry, operations and monoid. |
| 1.2 | DimensionModulesAndDefinableSubspaces §2.1 | yes, line 156 | yes | Strictness turns equivalence into equality. |
| 1.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes, line 389 | yes | Modular value, relative value, strict metric and completeness comparison. |
| 1.3 | DimensionModulesAndDefinableSubspaces §1.1 | yes, line 56 | yes | Calculus axioms, hom monotonicity and characterisation of operations. |
| 1.3 | DimensionModulesAndDefinableSubspaces §2.4 | yes, line 232 | yes | Representation by points; zero-ring Check. |
| 1.3 | DimensionModulesAndDefinableSubspaces §3.2 | yes, line 293 | yes | Boxes, products, uniqueness and matrix action on powers. |
| 1.3 | DimensionModulesAndDefinableSubspaces §4.1 | yes, line 389 | yes | Modular value, relative value, strict metric and completeness comparison. |
| 1.4 | DimensionModulesAndDefinableSubspaces §7.1 | yes, line 696 | yes | Lax-map criterion and product preservation. |
| 1.4 | DimensionModulesAndDefinableSubspaces §7.3 | yes, line 739 | yes | Exactness, injectivity, isometry, operations and monoid. |
| 2.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes, line 104 | yes | Distance, contraction, continuity and completeness. |
| 2.1 | DimensionModulesAndDefinableSubspaces §3.1 | yes, line 274 | yes | The lattice of subspaces is modular. |
| 2.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes, line 696 | yes | Lax-map criterion and product preservation. |
| 2.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes, line 739 | yes | Exactness, injectivity, isometry, operations and monoid. |
| 2.2 | DimensionModulesAndDefinableSubspaces §1.1 | yes, line 56 | yes | Calculus axioms, hom monotonicity and characterisation of operations. |
| 2.2 | DimensionModulesAndDefinableSubspaces §2.1 | yes, line 156 | yes | Strictness turns equivalence into equality. |
| 2.2 | DimensionModulesAndDefinableSubspaces §2.4 | yes, line 232 | yes | Representation by points; zero-ring Check. |
| 2.2 | DimensionModulesAndDefinableSubspaces §3.2 | yes, line 293 | yes | Boxes, products, uniqueness and matrix action on powers. |
| 2.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes, line 389 | yes | Modular value, relative value, strict metric and completeness comparison. |
| 3.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes, line 389 | yes | Modular value, relative value, strict metric and completeness comparison. |
| 3.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes, line 389 | yes | Modular value, relative value, strict metric and completeness comparison. |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartIII §4.2 | yes, line 329 | yes | Bounded monotone nets over a nonempty directed preorder. |
| 3.3 | DimensionModulesAndDefinableSubspaces §1.1 | yes, line 56 | yes | Calculus axioms, hom monotonicity and characterisation of operations. |
| 3.3 | DimensionModulesAndDefinableSubspaces §1.2 | yes, line 104 | yes | Distance, contraction, continuity and completeness. |
| 3.3 | DimensionModulesAndDefinableSubspaces §2.1 | yes, line 156 | yes | Strictness turns equivalence into equality. |
| 3.3 | DimensionModulesAndDefinableSubspaces §4.1 | yes, line 389 | yes | Modular value, relative value, strict metric and completeness comparison. |
| 3.4 | DimensionModulesAndDefinableSubspaces §1.2 | yes, line 104 | yes | Distance, contraction, continuity and completeness. |
| 4.1 | DimensionModulesAndDefinableSubspaces §1.1 | yes, line 56 | yes | Calculus axioms, hom monotonicity and characterisation of operations. |
| 4.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes, line 104 | yes | Distance, contraction, continuity and completeness. |
| 4.1 | DimensionModulesAndDefinableSubspaces §2.1 | yes, line 156 | yes | Strictness turns equivalence into equality. |
| 4.1 | DimensionModulesAndDefinableSubspaces §3.4 | yes, line 333 | yes | Images, kernels, preimages, composition and stacked kernels. |
| 4.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes, line 389 | yes | Modular value, relative value, strict metric and completeness comparison. |
| 4.1 | DimensionModulesAndDefinableSubspaces §6.1 | yes, line 620 | yes | Dimension-module axioms and rank-nullity; normalised field Check. |
| 4.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes, line 696 | yes | Lax-map criterion and product preservation. |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.2 | yes, line 72 | yes | Completeness from monotone Cauchy sequences and sorting. |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes, line 143 | yes | Rank metric, exponent-one sorting and comparable-family convergence. |
| 4.3 | DimensionModulesAndDefinableSubspaces §7.3 | yes, line 739 | yes | Exactness, injectivity, isometry, operations and monoid. |
| 5.1 | DimensionModulesAndDefinableSubspaces §3.4 | yes, line 333 | yes | Images, kernels, preimages, composition and stacked kernels. |
| 5.1 | DimensionModulesAndDefinableSubspaces §6.1 | yes, line 620 | yes | Dimension-module axioms and rank-nullity; normalised field Check. |
| 5.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes, line 696 | yes | Lax-map criterion and product preservation. |
| 5.1 | DimensionModulesAndDefinableSubspaces §7.2 | yes, line 719 | yes | Reduction along a ring map and metric contraction. |
| 5.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes, line 739 | yes | Exactness, injectivity, isometry, operations and monoid. |
| 5.1 | DimensionModulesAndDefinableSubspaces §7.4 | yes, line 766 | yes | Equal-mass reductions preserve least and greatest objects. |
| 5.2 | DimensionModulesAndDefinableSubspaces §3.4 | yes, line 333 | yes | Images, kernels, preimages, composition and stacked kernels. |
| 5.2 | DimensionModulesAndDefinableSubspaces §6.1 | yes, line 620 | yes | Dimension-module axioms and rank-nullity; normalised field Check. |
| 5.3 | DimensionModulesAndDefinableSubspaces §3.2 | yes, line 293 | yes | Boxes, products, uniqueness and matrix action on powers. |
| 5.4 | DimensionModulesAndDefinableSubspaces §3.4 | yes, line 333 | yes | Images, kernels, preimages, composition and stacked kernels. |
| 6.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes, line 739 | yes | Exactness, injectivity, isometry, operations and monoid. |
| 6.2 | DimensionModulesAndDefinableSubspaces §1.1 | yes, line 56 | yes | Calculus axioms, hom monotonicity and characterisation of operations. |
| 6.2 | DimensionModulesAndDefinableSubspaces §2.1 | yes, line 156 | yes | Strictness turns equivalence into equality. |
| 6.3 | DimensionModulesAndDefinableSubspaces §1.1 | yes, line 56 | yes | Calculus axioms, hom monotonicity and characterisation of operations. |
| 6.4 | DimensionModulesAndDefinableSubspaces §7.3 | yes, line 739 | yes | Exactness, injectivity, isometry, operations and monoid. |
| 6.5 | DimensionModulesAndDefinableSubspaces §6.1 | yes, line 620 | yes | Dimension-module axioms and rank-nullity; normalised field Check. |
| 6.5 | DimensionModulesAndDefinableSubspaces §7.3 | yes, line 739 | yes | Exactness, injectivity, isometry, operations and monoid. |
| 1.1 Checks | DimensionModulesAndDefinableSubspaces §2.4 | yes, line 232 | yes | Representation by points; zero-ring Check. |
| 1.1 Checks | DimensionModulesAndDefinableSubspaces §4.1 | yes, line 389 | yes | Modular value, relative value, strict metric and completeness comparison. |
| 1.1 Checks | LatticeSystemsWithRealScalingAndPlaces §3.1 | yes, #7030, line 270 | yes | Real-flow lattice-system axioms and shifts. |
| 1.1 Checks | LatticeSystemsWithRealScalingAndPlaces §3.2 | yes, #7030, line 300 | yes | Log index, shift normalisation and monotone completeness. |
| 1.1 Checks | LatticeSystemsWithRealScalingAndPlaces §3.3 | yes, #7030, line 325 | yes | Product and power normalisation. |
| 1.1 Checks | ContinuousRankLatticesAndFiltrations §1.1 | yes, #6941, line 43 | yes | Real-valued lattices and monotone completeness. |

There are 64 resolved supplier-section citations in this table. The other cross-roadmap references in Scope and ownership are ownership boundaries, not prerequisites: DimensionModulesAndDefinableSubspacesPartII Layer 12, LatticeSystemsWithRealScalingAndPlaces §12.1, RiemannHypothesisForDirichletLFunctions/HermitianFormsAndLattices §4.0b, ReductiveGroupsPartII RG2.2.4, the Kolyvagin divisibility indices, ArithmeticGaussianGeometriesPartII Layer 3 and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3 were checked at their supplied heads or on main.

Independent dependency output:

```text
depcheck: 62 roadmaps, 224 edges, 0 problem(s)
```

Independent section output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at e84eda9); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)
sections: 0 finding(s) against 57ac747d4222 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Headline coverage: the DVR lattice-system theorem (§1.2), the two limit-ray theorems (§3.3), the dimension module of rays (§4.1), dimension as a growth rate (§4.2), monotonicity of the truncated index (§5.2), both conditions bounds (§5.3), completion classification (§6.4), and saturated integral structures with eventual finite index (§6.5) are the ten admitted statements in `TauCetiRoadmap/LatticeSystemsAtAPlaceAndIntegralStructures/Suggested.lean`, at lines 297, 353, 366, 388, 410, 454, 471, 495, 541 and 601. No advertised headline is replaced by a free predicate or by a special case. Scratch elaboration of these signatures retained nontriviality/fullness in the DVR model, the least-object hypothesis for images, the ball/box hypotheses in both conditions bounds, all completion scalar towers and both commuting scalar towers in the saturation theorem. The 26 supporting declarations have real bodies and specify the native objects used by those statements.

Downstream use: the module of rays and label-step application (opening headline and LogVolumesOfLabelledMatricesAndTheirModelsPartII §§12.3, 13.1–13.4), 7 clauses: place-system data → §1.1; balls/windows → §§1.3, 2.1; all-depth rays and limits → §§3.1–3.3; hom and operations → §4.1; rank → §§3.4, 4.1; image growth → §4.2; symmetry action → §4.3. The downstream realisation uses π^s = Φ(−s,1), agreeing with the sign here. The ray-calculus and growth signatures elaborate on these carriers.

Downstream use: integral index and bounds on images and kernels (second opening headline), 7 clauses: dimension module → DimensionModulesAndDefinableSubspaces §6.1; reduction along O → R → its §7.2 and this §5.1; image/kernel → its §3.4; truncated index and monotonicity → §5.2; ENNReal limit → §5.2 and Mathlib `tendsto_atTop_iSup`; image containment hypothesis and bound → §5.3(a); box-depth hypothesis and kernel bounds → §5.3(b). All three nontrivial finite-depth signatures elaborate with the stated hypotheses.

Downstream use: arbitrary-DVR completion and saturated integral structures (third opening headline), 8 clauses: full-lattice calculus and normalisation → §1.2; subspace rays → §6.1; complete reconstruction → §6.2; full-lattice descent and length preservation → §6.3 and Tau Ceti's completion/base-change declarations; Φ and its inverse, hom and rank → §6.4; ΦΨ scalar extension → §6.4; compatible O → K → F and O → R → F maps and saturated lattice → §6.5(a); eventual finite quotient length, including singular matrices → §6.5(b). Both signatures elaborate; the division uses d > 0 and the image lattice is full in its own span, not assumed full in the ambient space.

Overlap check: read LogVolumesOfLabelledMatricesAndTheirModelsPartII (#7647), DimensionModulesAndDefinableSubspaces (#7645), DimensionModulesAndDefinableSubspacesPartII (#7646), LogVolumesOfLabelledMatricesAndTheirModels (#7653), and ContinuousRankLatticesAndFiltrationsPartIV (#7652); the main-branch closest list is empty. Calculi, boxes, reductions and exact maps belong to DimensionModulesAndDefinableSubspaces; subquotients and generic completions belong to its Part II; labelled matrices and convex log volumes belong to LogVolumesOfLabelledMatricesAndTheirModels; their concrete local realisations and steps belong to its Part II, which cites this roadmap at `TauCetiRoadmap/LogVolumesOfLabelledMatricesAndTheirModelsPartII/README.md:512`; L² filtration convergence belongs to ContinuousRankLatticesAndFiltrationsPartIV. General local rays and their integral index belong here. No conflicting ownership, dropped cited id, second copy, or identical fully qualified declaration name was found. Main's signed lattice index is consumed through Tau Ceti, not replanned.

Source independence: 20 passage comparisons across the four files of one source, LSABC26, including the 15 seeded targets and §§1.4, 2.2, 4.2, 5.1 and 5.4; no copied prose or reused source artifact found. LSABC26 has all 21 external section-locator groups. Its file/section arrangement was compared: counting conditions is moved out of the source's opening, windows and symmetries are separated by their roles, and the DVR comparison forms a new model layer. The order windows → depth shifts → limit rays → ray calculus → integral structures is forced by the Needs of §§3.1, 3.3, 4.1 and 5.1; there is no one-to-one adoption of the source's contents. Source declaration names and binder lists are not reproduced as companion theorem declarations.

Research link: LSABC26 (Sernau, with Claude; proofs credited to Alpöge et al., 2026), Basic.lean's module docstring, places these objects in finite-place Arakelov theory and the Gaussian/adelic models. IntegralStructure.lean's module docstring identifies the index with the local error entering a slope inequality. This connection is source-supported; the source is unrefereed.

Scope: in scope by a maintainers' decision — The explicit decision for this pull request settles scope for LSABC26 and the DVR extensions. The field is algebra and number theory. LSABC26 is Sernau/Claude's unrefereed GitHub development, crediting Alpöge et al.; no named source author or owner matches CBirkbeck. Its Gaussian/adelic applications establish fit under that decision; the lowest rung uses pinned full lattices and length indices.

## Not verifiable

- No source text or requested mathematical check remains unavailable. LSABC26's model docstrings do not prove §§1.2 and 6.1–6.5; their explicitly supplied derivations were reviewed against the cited prerequisites instead.

## Source issues

- none

## For the human reviewers

- none
