Verdict: design
Name: DimensionModulesAndDefinableSubspaces
Base: none
Owner: none

# Dimension modules and definable subspaces: submodule calculi without elements, their module of points, codimension counts, maps along ring maps, and labelled formulas

This target was filed as board issue #39767. It is the first entry (filed §§1–7) of a two-entry roadmap. The second entry, DimensionModulesAndDefinableSubspacesPartII (filed §§8–12), is board issue #39768 and is triaged separately.

## Verdict and name

**A new roadmap that builds on three existing ones.** The filer searched main only. Three open roadmap pull requests from the same family of sources already plan much of the filed material for submodules of the powers of a given module:

- ContinuousRankLatticesAndFiltrations (#6941, merge order 6), cited below as CRLF. Its Layers 9–12 cover submodule systems, measured and finite-mass systems, rank–nullity and products, and generated families with their normal form p(∏ U_j ∩ ker k). They also cover morphisms, rank-preserving morphisms and lax morphisms.
- ContinuousRankLatticesAndFiltrationsPartIII (board design #39815, submitted), cited as CRLF3. It is the filed MetricLatticesAndFiltrationsWithFiniteSecondMoment, which the target cites as "ML". It covers isotone and positive valuations, rel and its rules, metric lattices and complete metric lattices.
- RealisationOfMatrixRankFunctionals (#7014, merge order 8), cited as RMRF. Its Layers 1–2 cover right-invertible matrices, column spans, and words with their normal forms (g; k; p), where [k; p] is right-invertible. These normal forms are the filed labelled formulas.

The core of the target is planned nowhere:

- the **element-free** submodule calculus: objects, hom(A, B) as a submodule of matrices, the relative image tA + B, the relative preimage A ∩ t⁻¹B, and a real value with (P6);
- the **module of points**, which represents every strict calculus by submodules of the powers of one module built from the calculus;
- the calculus rules for strict calculi **without least or greatest subspaces**, such as calculi of lattices, where the value can be negative;
- the codimension count for triangular systems of conditions;
- lax maps, reductions and exact maps **along a ring map**;
- naming of definable subspaces by labelled formulas over a smaller ring, by **clearing denominators**.

This material does not continue CRLF in CRLF's direction. It lies underneath CRLF's submodule systems (it removes the ambient module and the zero subspace) and beside RMRF's words. RMRF and LatticeSystemsWithRealScalingAndPlaces were opened as separate designs on CRLF's submodule systems in the same way. So the verdict is design, not part-ii.

**Name.** DimensionModulesAndDefinableSubspaces is unused on main, in the open roadmap pull requests and on the board. It fits the roadmap: the roadmap defines dimension modules element-free and identifies them with CRLF's finite-mass systems of mass 1, and its last theorem concerns definable subspaces. Four filed targets cite the roadmap by this name and by filed section numbers: #39768, #39802, #39807 and #39820.

**No merge.** No open target or design on the board plans submodule calculi:

- #39768, #39802, #39807 and #39820 consume them;
- #39815 (CRLF3) supplies the lattice theory;
- the other listed jobs treat unrelated subjects.

**Not a duplicate.** T1, T2, T4(b)–(c), the bridge statements of T3(d) and T5, the ring-map generality of T6 and T7, and T7(d) have no owner. The report lists the searches.

## Numbering used in this brief

- F1–F7 are the filed §§1–7, with their parts (a), (b), …. T1–T7 are the final targets below; Tk corresponds to Fk.
- "CRLF k.n" is section k.n of ContinuousRankLatticesAndFiltrations at the head of #6941 (same in its board package). "CRLF3 k.n" is section k.n of the ContinuousRankLatticesAndFiltrationsPartIII design (#39815). "RMRF k.n" is section k.n of RealisationOfMatrixRankFunctionals at the head of #7014.
- Consumers cite F1–F7 by filed number. The design must publish a table from F1–F7, part by part, to its own sections. The table must also mark the filed items that are imported (Scope, second list).

## Scope

**Owned here.**

- Submodule calculi over a commutative ring R with the axioms (P0)–(P6). This covers the preorder, the sum A + A′ = 1A + A′, the pseudometric d, the contraction inequality and products (T1).
- Strict calculi, covers, chains, the filter of almost all chains, compatible and null families, the module of points W, point sets, and the representation theorem (T2).
- Subspaces of a strict calculus:
  - the lattice of each arity, products, and the rules of calculation;
  - the bridge: when least and greatest subspaces exist, the point sets form a CRLF submodule system on W (T3).
- Positivity of val on the subspaces of each arity; the relative codimension bound; the codimension count for triangular systems; subadditivity on products (T4).
- Dimension modules, defined element-free. Their identification with CRLF finite-mass systems of mass 1. Formulas (d)–(g) of F5 (T5).
- Lax maps, reductions and exact maps along a ring map σ : O → S, and their comparison with CRLF 12.1 and 12.4 (T6).
- Labelled formulas and their operations; values along σ; definable subspaces; transport by exact maps; clearing denominators over a localisation (T7).

**Imported, not restated** (the design cites them through T2–T3 and the bridge statements of T3(d) and T5):

| Filed item | Owner |
| --- | --- |
| "ML §2": rel and its rules | CRLF3 2.1 |
| "ML §3": metric lattice, d = rel + rel, monotone maps with equal value differences are 1-Lipschitz | CRLF3 2.2(a), 2.2(h), 3.1, 3.2 |
| "ML §4": complete metric lattices, joins and meets of all subsets, ⊥ and ⊤ as the only elements of extreme value | CRLF3 4.1 (= CRLF continuous rank lattices), CRLF 1.3(d), CRLF3 2.3(a) and 3.1(a) |
| F3(d) for subspaces: images, kernels, preimages, the Galois connection, finite joins and meets | CRLF 9.1–9.2 through T3(d); Mathlib `Submodule.map`, `Submodule.comap`, `Submodule.gc_map_comap` |
| F3(b) with ⊥, ⊤: direct sums, boxes, powers as subspaces | CRLF 9.2 through T3(d) |
| F5(a): complete metric lattice, 0 ≤ dim ≤ #ι, extremes | CRLF 10.3, CRLF 1.3(d), CRLF3 2.3(a) through T5 |
| F5(b): dim of products, boxes, powers | CRLF 10.2 through T5 |
| F5(c): rank–nullity, d(tA, tB) ≤ d(A, B) | CRLF 10.2 (rank–nullity, rank distance) through T5 |
| F6 between dimension modules over R with σ = id | CRLF 12.4(a) (reductions = lax morphisms) and CRLF 12.1 (exact maps = rank-preserving morphisms), through T6(e) |
| F7(a) with σ = id; first sentence of F7(c) | RMRF 2.3 (normal forms of words) and RMRF 2.2(a), CRLF 9.4 (generated families), through T3(d) |
| Surjectivity of [k; p] | RMRF 1.2; Mathlib `Matrix.mulVec_surjective_iff_exists_right_inverse` |
| Modules, submodules, quotients, matrices (`Matrix.map`, `Matrix.fromRows`, `Matrix.fromBlocks`), `Matrix.Module.matrixModule`, filters, pseudometric spaces, `LipschitzWith.uncurry`, `IsLocalization.exist_integer_multiples_of_finite`, `IsLocalization.map_units` | Mathlib |

**Not here.**

- The completion of a calculus, extension from formula values, reductions from generators, subquotients and log-volume functions belong to Part II (#39768). The report notes for that triage that CRLF 11.6 (completion of measured systems) and CRLF 12.3 (sub-quotients) already own the cases with an ambient module and ⊥.
- Lattice systems at a place are #39807. CRLF's lattice systems are LatticeSystemsWithRealScalingAndPlaces §3.1: calculi of lattices inside an ambient measured system. This roadmap supplies their element-free form and does not plan places.
- First-order definability, which is Mathlib `FirstOrder.Language`, `Set.Definable` and LogicAndDefinabilityInNumberTheory. The labelled formulas of T7 are positive primitive formulas written as data. No model theory is used.

## Generality decisions

- **G1 (bridge).** Let M be a strict calculus with a least and a greatest subspace in every arity.
  - Through T2, the point sets are a CRLF 9.1 submodule system on W. With rel(A, B) = val A − val(A ⊓ B), it is a strict measured system (CRLF 10.1) of finite mass: (i)–(iii) are rules of rel, and (iv) is (P6) for A, t, D.
  - It is a finite-mass system exactly when every arity is complete for d: use CRLF 10.1 in one direction and CRLF3 4.1 in the other.
  - Conversely, let a strict measured system of finite mass be given. Take Obj(ι) = Sub(ι), hom(A, B) = {t : tA ⊆ B}, the relative operations, and val = rank. This is a strict calculus with ⊥ and ⊤ whose subspace lattices are those of the system.
  - Dimension modules are the finite-mass systems of mass 1 with val = rank. Every finite-mass system of positive mass m is a dimension module with dim = rank/m.
  - In a strict calculus val is determined only up to adding a constant for each arity, which (P6) cannot see. (R3) fixes these constants.

  This bridge is what lets F3(d), F5(a)–(c), F6 for dimension modules and F7(a), (c) be imported rather than restated.
- **G2.** In F4(c), the map g into a linear order can be replaced by any well-founded relation ≺ on the finite set s. Condition (i) then quantifies over the k with k ≺ j. The route is unchanged: remove a ≺-minimal j and induct. The filed form is the case k ≺ j :⇔ g(k) < g(j). The source states the linear-order form (LSABC26, Continuity.lean, relVal_le_sum).
- **G3.** F7(d) holds when R is a localisation of O at any submonoid (Mathlib `IsLocalization`). O need not be a domain, and R need not be a field. N can be any strict calculus over R with a least and a greatest subspace in every arity; completeness and (R3)–(R4) are not used. The route uses only a common denominator c whose image in R is a unit (`IsLocalization.exist_integer_multiples_of_finite`, `IsLocalization.map_units`) and T3(c) for unit multiples. The source states it over a field of fractions (LSABC26, Definable.lean, PPFormula.exists_eval_eq).
- **G4.** F7(b) holds for every exact map φ between strict calculi with least and greatest subspaces, with no condition on φ⊥.
  - Route: φ commutes with relative images and preimages (T6(c)) and with products (T6(a)). Then φ(w(U)) = p(φX ∩ k⁻¹Z) + Z for Z = φ(⊥), and Z lies in every φU_a. A right inverse s of [k; p] moves any (−kx, z) with entries in Z into φX, so this equals p(φX ∩ ker k) = w(φU).
  - The transport clause of F7(c) needs φ⊥ = ⊥ and φ⊤ = ⊤. Between dimension modules these hold by T6(d).
  - Example: A ↦ A × F₂^ι, from the subspaces of F₂^ι with dim to the subspaces of (F₂²)^ι with dim (not halved). It is exact and sends ⊥ to 0 × F₂^ι. That subspace is not definable from ∅, since only the A × A are (filed F7 Check).
  - The design must confirm both routes.
- **G5.** The filed (R1) can be weakened: least and greatest subspaces in arity one already give them in every arity, namely ∏ ⊥ and ∏ ⊤. A point of W that lies in every subspace of arity one is the class of a null family, hence 0. The route of F3(d) for ⊤ needs only ⊤ in arity one. (R3) and (R4) must still be asked in every arity, by G1's last point.
- **Kept as filed.**
  - R is commutative. The matrix action is linear only for central entries (CRLF 9.1, Checks).
  - Arities are the finite types of the lowest universe, as in CRLF.
  - Strictness stays a hypothesis of T2. A calculus with val = 0 and more than one object per arity is not strict, and the route of (L2) uses strictness.

## Final targets

Locators are files of LSABC26, under src/, with declaration names. "RM/" is New/Foundations/RankModule/.

**T1 (F1). Submodule calculi.** A submodule calculus over a commutative ring R consists of the following data, for all finite arities ι, κ:

- a type Obj(ι) of objects;
- an R-submodule hom(A, B) of the κ × ι matrices, for A of arity ι and B of arity κ;
- objects tA + B of arity κ and A ∩ t⁻¹B of arity ι, for every κ × ι matrix t;
- a real number val A for every object.

They satisfy (P0)–(P6) as filed. Write A ≤ A′ when 1 ∈ hom(A, A′), A + A′ = 1A + A′, and d(A, A′) = 2 val(A + A′) − val A − val A′. Then:

- (a) ≤ is a preorder. t ∈ hom(A, tA + B), B ≤ tA + B, A ∩ t⁻¹B ≤ A and t ∈ hom(A ∩ t⁻¹B, B). Both operations are monotone in A and B. val(A + A′) ≤ val D when A, A′ ≤ D.
- (b) d is a pseudometric on each Obj(ι), and abs(val A − val A′) ≤ d(A, A′).
- (c) d(tA + B, tA′ + B′) + d(A ∩ t⁻¹B, A′ ∩ t⁻¹B′) ≤ d(A, A′) + d(B, B′). So both operations are uniformly continuous and val is 1-Lipschitz.
- (d) For every splitting e of ι into blocks μ_j and objects A_j of arity μ_j, there is an object S with i_j ∈ hom(A_j, S) and p_j ∈ hom(S, A_j) for all j.

Locator: RM/Premodule.lean, the structure Premodule and the lemmas mem_mapSup_self, mem_infComap_self, mapSup_mono, infComap_mono, val_mapSup_le, dist_def, dist_mapSup_add_dist_infComap_le, uniformContinuous_mapSup, uniformContinuous_infComap, uniformContinuous_val and exists_pi; Lib/ValuedLattice/Basic.lean, uniformContinuous_uncurry_of_dist_le.

**T2 (F2). The module of points and the representation theorem.** A strict calculus is a submodule calculus in which 1 ∈ hom(A, A′) and val A′ ≤ val A imply A = A′. Define as filed:

- covers;
- chains, and the filter of almost all chains, which is proper by (P0);
- compatible families, which form an R-module F;
- lying in an object, null families, W = F/(null families), and points(A) ⊆ W^ι.

Theorem: for objects A of arity ι, B of arity κ and every κ × ι matrix t over R:

- (a) a tuple lies in A exactly when its class lies in points(A);
- (b) t ∈ hom(A, B) exactly when t·points(A) ⊆ points(B);
- (c) points is injective on each Obj(ι);
- (d) points(A ∩ t⁻¹B) = points(A) ∩ t⁻¹points(B);
- (e) points(tA + B) = t·points(A) + points(B).

Headline form, with no data: there are an R-module W and, for every arity, an injective map from Obj(ι) to the submodules of W^ι with (b), (d) and (e). The construction is the route. Locator: RM/Premodule.lean, ValuedModule; RM/Points.lean, Cover, exists_cover_directSum, exists_cover_sub_mem, Chain, eventually_of_extend, CompatibleRows, exists_eventually_eval, tuplesInto, mem_hom_iff_mapsTo, Carrier, comap_points, points_injective, mem_hom and mem_mapSup.

**T3 (F3). Subspaces and the rules of calculation.** Let M be strict.

- (a) The subspaces of arity ι, read through points, are a sublattice of the submodules of W^ι, with ⊔ = 1A + A′ and ⊓ = A ∩ 1⁻¹A′. A ≤ A′ exactly when 1 ∈ hom(A, A′). Arity ∅ has exactly one subspace.
- (b) Products as filed:
  - they are unique, with their points;
  - the hom criterion by blocks, and the characterisation by inclusions and projections;
  - direct sums, boxes and powers, monotonicity, and meets of products;
  - a box over ι ⊔ κ is a direct sum, and every matrix lies in hom(U^ι, U^κ).
- (c) The rules as filed, including invariance of both operations under t ↦ t′ with t − t′ ∈ hom(A, B), and under unit multiples ct.
- (d) Suppose arity one has a least and a greatest subspace (G5). Then every arity does, with points 0 and W^ι, and the point sets form a submodule system on W (CRLF 9.1).
  - Write tA = tA + ⊥, A ∩ ker t = A ∩ t⁻¹⊥ and t⁻¹B = ⊤ ∩ t⁻¹B.
  - Then tA + B = tA ⊔ B, and tA ≤ B ⇔ t ∈ hom(A, B) ⇔ A ≤ t⁻¹B.
  - The remaining identities of F3(d) follow, through CRLF 9.1–9.2 and Mathlib.
- (e) The three identities of F3(e): (tp | q)(X ⊕ Y) = t(pX) + qY; (p | 0)((X ⊕ Y) ∩ ker (tp | q)) = pX ∩ t⁻¹(qY); and (X ⊕ Y) ∩ ker diag(p, q) = (X ∩ ker p) ⊕ (Y ∩ ker q).

Locator: RM/Defs.lean, the lattice instance, pi, directSum, box, pow and toSubmodule; RM/Operations.lean, from le_def to comap_inf; RM/Products.lean.

**T4 (F4). The metric lattice of subspaces and codimension counts.** Let M be strict, with rel(A, B) = val A − val(A ⊓ B).

- (a) val is a positive valuation on the subspaces of each arity. So they form a metric lattice (CRLF3 3.1) with metric d = rd.
- (b) If t ∈ hom(X, C), then rel(X, X ∩ t⁻¹B) ≤ rel(C, B).
- (c) Codimension count. Let s be a finite set with a well-founded relation ≺ (G2). For j ∈ s, let t_j be matrices and B_j, C_j subspaces of matching arity, and let X, Y be subspaces of arity ι. Assume:
  - (i) for x ∈ X and j ∈ s, if t_k x ∈ B_k for all k ≺ j, then t_j x ∈ C_j;
  - (ii) every x ∈ X with t_j x ∈ B_j for all j lies in Y.

  Then rel(X, Y) ≤ Σ_j rel(C_j, B_j).
- (d) rel(∏ A_j, ∏ B_j) ≤ Σ_j rel(A_j, B_j) and d(∏ A_j, ∏ B_j) ≤ Σ_j d(A_j, B_j). So products are #J-Lipschitz and boxes are continuous.
- (e) With ⊥ and ⊤, and t_j A ≤ C_j: rel(A, ⨅_j t_j⁻¹B_j) ≤ Σ_j rel(C_j, B_j).

Locator: RM/Defs.lean, the MetricLattice instance and val_mapSup_add_val_infComap; RM/Continuity.lean, relVal_infComap_le, relVal_le_sum, relVal_pi_le and continuous_mapSup, continuous_infComap, continuous_pi, continuous_box; RM/Dimension.lean, relVal_iInf_comap_le.

**T5 (F5). Dimension modules.** A dimension module over R is a strict calculus with:

- (R1) least and greatest subspaces (in arity one suffices, G5);
- (R2) completeness of d in every arity;
- (R3) val ⊥ = 0;
- (R4) val ⊤ = #ι, in every arity.

Bridge (G1): a dimension module is a finite-mass system of mass 1 (CRLF 10.1) on its module of points, with rank = dim. Conversely, every finite-mass system of positive mass m, with dim = rank/m, is a dimension module with the same subspace lattices. Through the bridge, F5(a)–(c) are CRLF 10.2–10.3, CRLF 1.3(d) and CRLF3 2.3(a). Owned:

- (d) dim p(A ∩ ker k) = dim [k; p]A − dim kA;
- (e) if ts = 1, then dim t⁻¹B = #ι − #κ + dim B;
- (f) if t ∈ hom(S ⊓ U, V), then dim(S ⊓ U) + dim(T ⊓ V) ≤ dim((S ∩ t⁻¹T) ⊓ U) + dim((tS + T) ⊓ V);
- (g) there is no dimension module over the zero ring.

Locator: RM/Defs.lean, RankModule, the CompleteMetricLattice instance, map, infKer and comap; RM/Dimension.lean, from dim_bot to dim_inf_add_dim_inf_le. (g) is the filer's own statement. Classical comparison: Li21, Definitions 2.1–2.2 and Theorem 2.4.

**T6 (F6). Lax maps, reductions and exact maps.** Let O be a commutative ring, M a strict calculus over an O-algebra R, N a strict calculus over S, and σ : O → S a ring map. Define, as filed:

- lax maps along σ;
- reductions: lax maps that keep differences of values;
- exact maps M → N over the same ring: maps that keep differences of values and commute with A ∩ t⁻¹B. They form a monoid under composition, and are lax and hence reductions;
- equivariance of a reduction.

Then:

- (a) A lax map is monotone. σ(t)fA + fB ≤ f(tA + B) and f(A ∩ t⁻¹B) ≤ fA ∩ σ(t)⁻¹fB. f commutes with products. Conversely, the second inclusion for all A, B and t implies laxness.
- (b) A reduction is 1-Lipschitz (by CRLF3 2.2(h)), and d(r(A ∩ t⁻¹B), rA ∩ σ(t)⁻¹rB) = d(r(tA + B), σ(t)rA + rB).
- (c) An exact map commutes with tA + B, ⊔ and ⊓.
- (d) Between dimension modules, a reduction keeps dim and ⊥, ⊤, and satisfies the inclusions for images, kernels and preimages. An exact map commutes with images, kernels and preimages.
- (e) Comparison, owned here, through the bridge: between dimension modules over R with σ = id, reductions are exactly the lax morphisms of CRLF 12.4(a), and exact maps are exactly the rank-preserving morphisms of CRLF 12.1.

Locator: RM/Hom.lean, IsLax, IsLax.of_le_infComap, IsLax.monotone, IsLax.mapSup_le, IsLax.le_infComap, IsLax.map_pi, IsLax.map_directSum, IsLax.map_box, Reduction, dist_app_le, dist_app_infComap, Hom, the Monoid instance, app_mapSup, app_inf, app_sup and Reduction.IsEquivariant; RM/Dimension.lean, dim_app, app_comap_le, map_app_le, app_infKer_le, app_map and app_infKer. (e) is this roadmap's.

**T7 (F7). Labelled formulas and definable subspaces.** Let T be a set of labels. As filed:

- A labelled formula over R with free variables ι is (V, E, λ, k, p), with [k; p] surjective, equivalently right-invertible (RMRF 1.2). The filed text also gives box formulas, relabelling, and the formulas tw + w′ and w ∩ t⁻¹w′.
- For σ : R → S, a strict calculus N over S with least and greatest subspaces (G3), and subspaces U_a of arity one, the value is w(U) = σ(p)((∏_v U_λ(v)) ∩ ker σ(k)).
- The subspaces definable from 𝒰 are the least family that contains 𝒰 and ⊥, ⊤ of every arity and is closed under both operations.

Statements:

- (a) Values of box formulas and of tw + w′ and w ∩ t⁻¹w′, as filed. With σ = id in a submodule system this is RMRF 2.3.
- (b) φ(w(U)) = w(φU) for every exact map φ between such calculi over R and every formula over O along σ : O → R (G4).
- (c) Definable families are closed under images, kernels, preimages, finite joins and meets, products, direct sums and boxes (CRLF 9.4 through the bridge). Exact maps φ with φ⊥ = ⊥ and φ⊤ = ⊤ transport definability in both directions, as filed.
- (d) Clearing denominators (G3). Let R be a localisation of O at a submonoid and N a strict calculus over R with least and greatest subspaces. If 𝒰, ⊥ and ⊤ of arity one are among the U_a, then every subspace definable from 𝒰 is w(U) for a labelled formula w over O, along O → R. The filed case is R = Frac(O) for a domain O and N a dimension module.

Locator: RM/Definable.lean, PPFormula, box, relabel, surjective_eqn, infComap, mapSup, eval, eval_box, eval_mapSup, eval_infComap, IsDefinableFrom with its closure lemmas, and PPFormula.exists_eval_eq; Lib/LinearAlgebra/Denominator/FractionField.lean, Matrix.exists_mapAlgebraMap_eq_smul; RM/Operations.lean, mapSup_smul_of_isUnit and infComap_smul_of_isUnit; RM/Dimension.lean, app_eval, IsDefinableFrom.app and exists_app_eq.

**Suggested headlines for Suggested.lean.**

- T2 in existence form;
- T4(c) with a well-founded relation;
- the bridge of T5, both directions, against CRLF's `IsFiniteMassSystem` restated with an identical body;
- T7(d) over a localisation.

Calculi are structures with data fields, which are simple definitions, and nothing is sorry'd. Rename every source declaration: Premodule, ValuedModule, RankModule, PPFormula, IsDefinableFrom, IsLax, Reduction, Hom, Carrier and tuplesInto must not be reused.

## Suppliers

- **ContinuousRankLatticesAndFiltrations** (#6941, merge order 6, accepted package):
  - §§1.1–1.3: real-valued lattices, rank distance, complete-lattice structure;
  - §§9.1–9.4: submodule systems, constructions, morphisms, generated families and their normal form;
  - §§10.1–10.3: measured and finite-mass systems, rank formulas, distinguished lattices as continuous rank lattices;
  - §12.1: rank-preserving morphisms; §12.4(a): lax morphisms.
- **ContinuousRankLatticesAndFiltrationsPartIII** (board design #39815; not yet in the merge order): §§2.1–2.3 (rel, the rank pseudometric, isotone valuations with val ⊥ = 0), §§3.1–3.2 (metric lattices, modularity), §4.1 (complete metric ⇔ real-valued lattice). This is the filed "ML §§2–4"; its design report has the filed→design table used above.
- **RealisationOfMatrixRankFunctionals** (#7014, merge order 8): §1.2 (right-invertible matrices), §1.3 (column spans, and the Check that rational column spans are integral, a special case of T7(d)), §§2.1–2.3 (words, values, normal forms).
- **Mathlib** as in the Scope table. Tau Ceti has no carrier for these objects. Its "positive primitive" hits concern primitive binary forms.

This roadmap goes after all three in the merge order.

## Consumers

- DimensionModulesAndDefinableSubspacesPartII (#39768). It cites F1–F7 throughout.
- LogVolumesOfLabelledMatricesAndTheirModels (#39802). It cites F3, F4, F6 and F7: labelled formulas, subspaces, distance, exact maps.
- LogVolumesOfLabelledMatricesAndTheirModelsPartII (#39820). It cites F1–F6.
- LatticeSystemsAtAPlaceAndIntegralStructures (#39807). It cites F1–F6. Its lattice systems are strict calculi without ⊥ or ⊤, which is why T1–T4 and T6 must not assume them.
- Likely later entries of the same source family. In LSABC26, definability occurs in twelve files outside New/Foundations, and the codimension count with a non-constant order appears in New/ModP/Plane/Inequality.lean.

## Sources

- **LSABC26.** GitHub lsernau/abc-lean at commit 6b1a33c (2026-12-18), Apache-2.0, licence class author-page, certified.
  - Files read: RM/Premodule.lean, Points.lean, Defs.lean, Operations.lean, Products.lean, Continuity.lean, Dimension.lean, Hom.lean and Definable.lean; Lib/LinearAlgebra/MatrixOnTuples.lean and Denominator/FractionField.lean; Lib/ValuedLattice/Basic.lean.
  - Located, not restated: RM/Completion.lean, Subquotient.lean and LogVolume.lean.
  - All were read raw through the sources service, with no refusal.
  - The filed locators of the structures were checked against these files (see the report).
  - The roadmap cites files and declarations by name.
- **Li21.** Hanfeng Li, *Bivariant and extended Sylvester rank functions*, J. Lond. Math. Soc. (2) 103 (2021), arXiv 1901.07158v2, open-repository, certified. Used only as a classical comparison: Definitions 2.1–2.2, Theorem 2.4, Definition 3.1, Theorem 3.3.
- No book or paper is needed for any route. Nothing was requested: there is no `needs-references.toml`.

## Risks

- **T2 is the formalisation risk.**
  - Chains form an inductive family in universe 1.
  - The filter of almost all chains needs (P0).
  - Compatible choice is a recursion on chain length.
  - The headline should be stated existentially, to avoid data in Suggested.lean.
  - The module of points lives in the universe of the objects. The bridge to CRLF (sets of submodules indexed by types of the lowest universe, W in any universe) must be checked for universe compatibility.
- **Supplier status.**
  - CRLF3 is a submitted design and not yet in the merge order, so its numbering can change in review.
  - If it stalls, CRLF 1.1–1.3 cover the complete case (dimension modules). T4(a) for incomplete strict calculi would then need its own short route (positive valuation ⇒ rd metric).
  - CRLF and RMRF are open pull requests with accepted packages.
- **Name clashes.**
  - "Reduction" also names the finite-mass system and the map ρ of LatticeSystemsWithRealScalingAndPlaces Layer 9. Say "reduction of calculi along σ".
  - "Lax map" is CRLF's "lax morphism" for dimension modules, so the design should say so (T6(e)).
  - "Definable" is not Mathlib's model-theoretic notion.
- **Overlap pressure from Part II.** The Part II triage must import CRLF 11.6 and CRLF 12.3 where they apply. It may not restate them for calculi with ⊥.
- **The source** is machine-written and unrefereed, and none of the restated declarations is tested by its Check.lean. Every route is written in the filed text, and the triage recomputed the F₂ counts of F1. No missing foundations: everything rests on Mathlib linear algebra, filters and metric spaces, and the three suppliers.
