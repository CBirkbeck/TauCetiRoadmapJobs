Verdict: part-ii
Name: DimensionModulesAndDefinableSubspacesPartII
Base: DimensionModulesAndDefinableSubspaces
Owner: none

# Dimension modules and definable subspaces, Part II: completions of submodule calculi, extension to reductions, reductions from generators, subquotients with change of scalars, and log-volume functions

This target was filed as board issue #39768. It is the second entry (filed §§8–12) of the roadmap whose first entry, DimensionModulesAndDefinableSubspaces (filed §§1–7, board issue #39767), was triaged as a new design. That base triage is `packages/DimensionModulesAndDefinableSubspaces/target.md` on its job branch; its design job has not run yet.

## Verdict and name

**Part II of DimensionModulesAndDefinableSubspaces.** Every object here is one of the base's: submodule calculi, strict calculi, their subspaces and metric lattices, dimension modules, reductions and exact maps along a ring map, and labelled formulas with their values. This entry adds limit constructions on them, in the base's direction: the completion of a calculus, extension of maps given on a dense family, generators, subquotients and log-volume functions. It starts where the base stops (the base's "Not here" list names exactly these five topics as Part II). Earlier Part II triages of this family were made on bases that were still targets (ContinuousRankLatticesAndFiltrationsPartII, EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII); this one follows them.

**Name.** DimensionModulesAndDefinableSubspacesPartII is unused on main, in the 415 open roadmap pull requests and on the board (only this job's folder exists). Three filed targets cite it by this name and by filed section number: #39802, #39820 and #39807. The name is kept.

**No merge.** No open target or design plans these constructions.

- #39767 is the base.
- #39802 and #39820 (LogVolumesOfLabelledMatricesAndTheirModels, Parts I and II) consume filed §§8 and 12; they define convex log volumes as log-volume functions with further laws and use the realisation of §12. They do not restate §§8–12.
- #39807 (LatticeSystemsAtAPlaceAndIntegralStructures) consumes only the predicate "complete in every arity" from the Notation of this entry (see Consumers).
- The ContinuousRankLatticesAndFiltrationsPartIII design (job #39773, submission #39815) supplies the lattice theory ("ML").
- The other listed jobs treat unrelated subjects.

**Not a duplicate.** Neighbours plan the special cases with an ambient module: ContinuousRankLatticesAndFiltrations (CRLF) 11.6 (completion of measured systems) and 12.3 (sub-quotients), LatticeSystemsWithRealScalingAndPlaces (LSRSP) 9.1–9.4 (reduction of closed systems over ℤ), RealisationOfMatrixRankFunctionals (RMRF) 6.1–6.6 (nonnegative functionals on all labelled matrices, realised by finite-mass systems), and the ContinuousRankLatticesAndFiltrationsPartIII design (CRLF3) 6.2 (extension in one continuous rank lattice). None states the element-free constructions, the extension to reductions along a ring map, the change of scalars through the annihilator, or log-volume functions. The report has the searches and a filed-item → owner table.

## Numbering used in this brief

- F8–F12 are the filed §§8–12 with their parts (a), (b), …; T8–T12 are the final targets below, Tk corresponding to Fk. Consumers cite F8, F8(b), F12, F12(a), (d), (e), (f) and the Notation by filed number, so the design must publish a table from F8–F12, part by part, to its own sections.
- "Part I §n" is filed §n of the base (= T_n of the base triage). The base design will renumber; the design of this roadmap translates through the base design's table once it exists.
- "CRLF3 k.n" is section k.n of the ContinuousRankLatticesAndFiltrationsPartIII design (#39815); the filed "ML §2", "ML §3(e)", "ML §3(i)" are CRLF3 2.1, 2.2(a), 2.2(f) (CRLF3 design report, filed→design table).
- "CRLF k.n" is section k.n of ContinuousRankLatticesAndFiltrations at the head of #6941; "RMRF k.n" of RealisationOfMatrixRankFunctionals at the head of #7014; "LSRSP k.n" of LatticeSystemsWithRealScalingAndPlaces at the head of #7030.

## Scope

**Owned here.**

- The completion Ĉ of any submodule calculus (strict or not, with or without least and greatest objects), its density, compatibility with the operations, the value and hom, its universal property, and its least and greatest objects (T8).
- Extension of a map given on dense families of subspaces, compatible with relative preimages and with differences of values, to the unique reduction along a ring map that agrees with it; the form for maps given on labelled formulas (T9).
- Reductions from values on generators whose spans have equal dimensions, with equivariance (T10).
- Subquotients of length m of a strict calculus, their annihilator, and the members as a strict calculus, and a dimension module, over any ring mapping to the quotient by the annihilator; restriction of monoid actions (T11).
- Log-volume functions of labelled matrices, the log volume of labelled formulas, hom of formulas, the submodule calculus C_vol of formulas, and its completion, in which boxes of subspaces U(a) realise the function and on which its symmetries act (T12).
- The comparisons with the neighbours listed below (T8 with CRLF 11.6, T11 with CRLF 12.3 and LSRSP 9.1/9.3(a), T12 with RMRF 6.1), as Checks or remarks.

**Imported, not restated.**

| Filed item | Owner |
| --- | --- |
| Calculi, (P0)–(P6), d, Part I §1(a)–(c) (contraction, uniform continuity, val 1-Lipschitz) | Part I §1 |
| Strictness, subspaces as objects, (P5) | Part I §2 |
| Lattice of subspaces, products, boxes, the rules, least and greatest subspaces | Part I §3 |
| Metric lattice of the subspaces of one arity ("complete in every arity" means this metric is complete) | Part I §4(a) |
| Dimension modules (R1)–(R4); dim p(A ∩ ker k) = dim [k; p]A − dim kA | Part I §5, §5(d) |
| Lax maps, reductions, exact maps along σ; reductions are 1-Lipschitz | Part I §6, §6(b) |
| Labelled formulas, box formulas, relabelling, tw + w′ and w ∩ t⁻¹w′; values w(U); definability; transport by exact maps; clearing denominators | Part I §7, §7(a), (b), (d) |
| "ML §2": rel and its rules | CRLF3 2.1 |
| "ML §3(e)": d(a, b) = val a + val b − 2 val(a ⊓ b) | CRLF3 2.2(a) |
| "ML §3(i)": val is 1-Lipschitz | CRLF3 2.2(f) |
| Monotone maps with equal value differences on ⊔, ⊓ are 1-Lipschitz | CRLF3 2.2(h) |
| θ respects (a′, a): θ_ii′ ≠ 0 implies a′(i′) ≤ a(i); identity and product rules | RMRF 1.1 ("label-increasing from a′ to a"; identical definition, same argument order) |
| Surjective matrices are the right-invertible ones | RMRF 1.2; Mathlib `Matrix.mulVec_surjective_iff_exists_right_inverse` |
| Completion of a pseudometric space and its API | Mathlib `UniformSpace.Completion`, `Completion.completeSpace`, `Completion.dist_eq`, `Completion.denseRange_coe`, `Completion.induction_on`, `Completion.induction_on₂`, `Completion.map₂`, `Completion.map₂_coe_coe`, `Completion.extension`, `Completion.extension_coe` |
| Extension from a dense subset into a complete space; closed equalities | Mathlib `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`, `DenseRange.induction_on₂`, `isClosed_eq` |
| Ideals, quotient rings, monoid homomorphisms and actions, dilations | Mathlib `Ideal.Quotient`, `MonoidHom`, `MulAction`, `Dilation` |

**Neighbours, compared and not restated.**

| Neighbour | Relation |
| --- | --- |
| CRLF 11.6 | Completion of a measured system with an ambient module, by an ultrapower, with a universal property. For a strict calculus with ⊥, ⊤ and val ⊥ = 0, read through the base's bridge (base triage G1), it is T8; the identification is owned here (T8(f)). |
| CRLF 12.3 | Sub-quotient A/B of a strict complete measured system. With finite mass, A, B of arity one and ℓ the quotient map, it is T11 for the interval family; T11 also covers calculi without ⊥, ⊤, closed subfamilies and change of scalars. |
| LSRSP 9.1–9.4 | Reduction of a closed system over ℤ to a finite-mass system of mass 1, over F_P or ℚ. The F_P case is an instance of T11 (𝒲 = closed lattices between scale_1(o^ι) and o^ι, m = 1); the ℚ case is not (it is a localisation). |
| CRLF3 6.1–6.2 | Val-preserving maps of continuous rank lattices, extended from a dense sublattice. One arity, no relative preimages and no ring map; T9 works across arities in calculi without ⊥. |
| RMRF 6.1–6.6 | One-sided labelled functionals: nonnegative, defined by laws on all matrices, realised in finite-mass systems. Restricted to surjective matrices each is a log-volume function (T12 Check); log-volume functions can be negative and unbounded. |

**Not here.**

- The source's Sylvester rank functions of labelled matrices and their block inequalities (filed "Not in this roadmap"); the nearest planned owners are RMRF Layers 6–7.
- Convex log volumes, their families at all primes and their lattices (#39802), lattice systems at a place (#39807), log volumes at a place (#39820).
- Any specific completion, subquotient or log-volume function beyond the Checks; the source builds none in these files.

## Generality decisions

- **G1 (T9 in its general form).** The extension theorem does not need formulas. Let M be a strict calculus over an O-algebra R, N a strict calculus over S complete in every arity, σ : O → S a ring map, and for every arity ι let D_ι be a dense set of subspaces of arity ι of M, with A ∩ t⁻¹B ∈ D_ι for A ∈ D_ι, B ∈ D_κ and t a κ × ι matrix over O (read over R). Let g send each D_ι to subspaces of arity ι of N with g(A ∩ t⁻¹B) = gA ∩ σ(t)⁻¹gB and val gA − val gA′ = val A − val A′ on D_ι. Then g is an isometry on each D_ι (taking t = 1, meets go to meets, and CRLF3 2.2(a) reads distances on meets), and exactly one reduction of M to N along σ extends g; it commutes with all relative preimages along matrices over O. Uniqueness uses density alone. The filed form (families φ, ψ on labelled formulas with filed (a)–(d)) is the case D_ι = {φ(w)}, g(φ(w)) = ψ(w), which is well defined by the isometry (the filed step (1)). The source states the formula form, without uniqueness (LSABC26, RM/Completion.lean, ValuedModule.exists_extension_of_denseRange).
- **G2 (T8 gains a universal property and keeps ⊥, ⊤).**
  - Universal property, from G1 with D = {Â}: let C be a calculus over an O-algebra R and f send objects of C to subspaces of N as in G1, commuting with relative preimages along matrices over O and keeping differences of values in each arity. Then d(fA, fA′) = d(A, A′) (by (P6) with t = 1, d(A, A′) = val A + val A′ − 2 val(A ∩ 1⁻¹A′) in every calculus), so f factors through A ↦ Â, and exactly one reduction r : Ĉ → N along σ has r(Â) = f(A). CRLF 11.6 has the analogous property for measured systems.
  - If C has a least and a greatest object in every arity, their images are least and greatest in Ĉ, with the same values: {X : 1⊥̂ + X = X} and {X : 1X + ⊤̂ = ⊤̂} are closed and contain every Â. So the completion of any calculus with least and greatest objects of values 0 and #ι is a dimension module; strictness of C is not used. The source completes such a non-strict calculus (families of subspaces with a generic dimension, LSABC26 New/Foundations/Sections/Subbundle.lean).
  - The design must confirm the identification with CRLF 11.6 (T8(f)) through the two universal properties.
- **G3 (T10 over a localisation, for strict calculi with ⊥, ⊤).** The fraction field enters only through clearing denominators, which the base triage (its G3) states for R a localisation of O at any submonoid and N any strict calculus with least and greatest subspaces. Completeness of M and (R3)–(R4) are not used. With dim = val − val ⊥ in each arity, the formula dim p(A ∩ ker k) = dim [k; p]A − dim kA holds in every strict calculus with ⊥: (P6) with B = ⊥ gives dim tA + dim(A ∩ ker t) = dim A, and A ∩ ker [k; p] = (A ∩ ker k) ∩ ker p. So T10 is stated for O any commutative ring, R a localisation of O, M a strict calculus over R and N a strict calculus over S, both with least and greatest subspaces (in arity one, base triage G5), N complete in every arity, and hypothesis (c) on dim. The filed case (O a domain, R its field of fractions, M and N dimension modules) is a Check. If the base design does not confirm its G3, T10 follows the base's generality.
- **G4 (T11: any positive length; closedness only where used).** Nothing in the routes uses that the length is an integer: for a real m > 0, val_ℓ = (val − val ⊥_ι)/m gives (b)–(d) unchanged, and m = 0 forces one member per arity. Closedness of each 𝒲(ι) is used only in (c), for completeness. So a subquotient of length m ≥ 0 is a family stable under both operations with least and greatest members and val ⊤_ι − val ⊥_ι = m·#ι; (c) assumes each 𝒲(ι) closed and N complete. The filed case n ∈ ℕ with closed members (the source's o/ϖⁿo) is the special case.
- **Kept as filed.**
  - T12: R commutative, T a nonempty preorder, (V1) and (V2) for surjective matrices only, (V1) with #κ′ = #κ, and a monoid G acting on T with no order condition. Relabelling need not preserve hom, as T9 uses only relative preimages and values.
  - T8 completes each arity separately with Mathlib's completion; objects of Ĉ are points of Mathlib's `Completion`.
  - Arities are the finite types of the lowest universe, as in the base and CRLF.

## Final targets

Locators are files of LSABC26 (lsernau/abc-lean at commit 6b1a33c), under src/, with declaration names. "RM/" is New/Foundations/RankModule/. Each statement is in the filer's and this brief's words.

**T8 (F8). The completion of a submodule calculus.** Let C be a submodule calculus over a commutative ring R. For each arity ι let Ĉ(ι) be Mathlib's completion of the objects of arity ι with the pseudometric d of Part I §1, and A ↦ Â the canonical map. The operations (A, B) ↦ tA + B and (A, B) ↦ A ∩ t⁻¹B are uniformly continuous and val is 1-Lipschitz (Part I §1(c)); extend them to Ĉ (`Completion.map₂`, `Completion.extension`). The completion Ĉ has the points of Ĉ(ι) as objects of arity ι, hom(X, Y) = {t : tX + Y = Y}, the extended operations and the extended value.

- (a) If A and A′ lie below the same objects of arity ι, then Â = Â′.
- (b) Ĉ is a strict submodule calculus over R whose distance (Part I §1) is the metric of Ĉ(ι). So Ĉ is complete in every arity.
- (c) The Â are dense in every arity; (tA + B)^ = tÂ + B̂, (A ∩ t⁻¹B)^ = Â ∩ t⁻¹B̂ and the value of Â is val A; t ∈ hom(A, B) implies t ∈ hom(Â, B̂).
- (d) (G2) If C has a least and a greatest object in every arity, their images are least and greatest in Ĉ with the same values. If moreover these values are 0 and #ι, Ĉ is a dimension module.
- (e) (G2) Universal property: for σ : O → S, C over an O-algebra R, N a strict calculus over S complete in every arity, and f from objects of C to subspaces of N commuting with relative preimages along matrices over O and keeping differences of values in each arity, exactly one reduction r : Ĉ → N along σ satisfies r(Â) = f(A); it commutes with relative preimages.
- (f) Comparison (owned): for a strict calculus C with least and greatest subspaces and val ⊥ = 0, the measured system of Ĉ (base bridge) is the completion of the measured system of C given by CRLF 11.6, by the two universal properties.

Route as filed: identities of continuous maps hold once they hold at the dense points Â (`Completion.induction_on`, `isClosed_eq`); (P0)–(P6), associativity s(tX + Y) + Z = (st)X + (sY + Z) and strictness follow, as filed. (d), (e) as in G2.

Checks: the non-strict calculus of the subspaces of F₂^ι with val = 0 has one object per arity in Ĉ, so the converse of the last claim of (c) fails; a strict calculus with finitely many objects in each arity is its own completion.

Locator: RM/Completion.lean, coe_eq_of_forall_ge_iff, completion_dist, mapSup_assoc, completionHom, mul_mem_completionHom, mem_completionHom_mapSup, mem_completionHom_infComap, Premodule.completion, completionEquiv, the CompleteSpace instance, toSub, denseRange_toSub, mem_toSub_hom, toSub_mapSup, toSub_infComap and val_toSub. (d)–(f) are this roadmap's.

**T9 (F9). Extension to reductions.** The general form of G1: with M, N, σ, D and g as there, (a) g is an isometry on each D_ι; (b) exactly one reduction r of M to N along σ extends g, and r(A ∩ t⁻¹B) = rA ∩ σ(t)⁻¹rB for all subspaces A, B of M and all matrices t over O; (c) two reductions of M to N along σ that agree on every D_ι are equal.

Formula form (filed): let T be a set, and φ, ψ assign to each labelled formula w over O with labels in T and free variables ι (Part I §7) a subspace of arity ι of M, resp. N, with (a) the φ(w) dense in every arity, (b) φ(w ∩ t⁻¹w′) = φ(w) ∩ t⁻¹φ(w′), (c) ψ(w ∩ t⁻¹w′) = ψ(w) ∩ σ(t)⁻¹ψ(w′), (d) val ψ(w) − val ψ(w′) = val φ(w) − val φ(w′) in one arity. Then a unique reduction r along σ has r(φ(w)) = ψ(w), and it commutes with relative preimages. M need not be complete, and φ, ψ need not be values of formulas.

Route as filed: (1) the isometry, by meets and CRLF3 2.2(a); (2) the continuous extension into the complete N (Mathlib `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`); (3) the value and preimage identities on dense products (`isClosed_eq`, CRLF3 2.2(f), Part I §1(c)); (4) laxness from Part I §3(c); uniqueness from Part I §6(b).

Checks: as filed, when M has one subspace per arity all ψ(w) of one arity coincide. Density is needed for uniqueness: on the dimension module of the subspaces of the (K²)^ι (dimension halved), the family of the A × A, A ⊆ K^ι, is closed under relative preimages and not dense, and the identity and the exact map induced by an element of GL₂(K) that moves a line both fix every A × A.

Locator: RM/Completion.lean, ValuedModule.exists_extension_of_denseRange (formula form, existence); Lib/ValuedLattice/Basic.lean, DenseRange.exists_continuous_extension; RM/LogVolume.lean, the uniqueness step inside exists_action. The general form and the uniqueness statement are this roadmap's.

**T10 (F10). Reductions from generators.** In the generality of G3: O a commutative ring, R a localisation of O, σ : O → S a ring map, M a strict calculus over R and N one over S, both with least and greatest subspaces, N complete in every arity, dim = val − val ⊥. Let T be a set, U_a and V_a (a ∈ T) subspaces of arity one of M and N, and 𝒰 a set of subspaces of arity one of M. Assume (a) the subspaces definable from 𝒰 are dense in every arity; (b) the members of 𝒰, ⊥ and ⊤ of arity one are among the U_a; (c) dim σ(v)(∏_i V_a(i)) = dim v(∏_i U_a(i)) for every κ × ι matrix v over O and every a : ι → T. Then a reduction r of M to N along σ has r(U_a) = V_a for all a, commutes with relative preimages along matrices over O, and is equivariant, r(bA) = c(rA), for every f : T → T and all exact maps b of M and c of N with b(U_a) = U_f(a) and c(V_a) = V_f(a).

Route as filed: T9's formula form with φ(w) = w(U), ψ(w) = w(V); filed (d) of T9 from (c) and the dimension formula (G3); density from (a), (b) and Part I §7(d); r(U_a) = V_a from the box formula of one variable; equivariance from Part I §7(b) on the dense φ(w) and continuity (Part I §6(b)).

Checks: the filed case (O a domain, R = Frac(O), dimension modules); the filed F₂ example (σ the identity, U_u = F₂, V_u = F₂² with halved dimension, r(A) = A × A), whose hypothesis (c) holds in all 101 cases with arities of at most two elements (recomputed for this triage).

Locator: RM/GeneratedHom.lean, RankModule.exists_reduction. The relative-preimage clause, which the source's proof obtains and its statement drops, and the generality of G3 are this roadmap's.

**T11 (F11). Subquotients and change of scalars.** Let N be a strict calculus over R and m ≥ 0 real (G4). A subquotient of length m assigns to every arity ι a set 𝒲(ι) of subspaces of arity ι, its members, stable under tA + B and A ∩ t⁻¹B for all matrices t over R, with a least member ⊥_ι, a greatest member ⊤_ι and val ⊤_ι − val ⊥_ι = m·#ι. Its annihilator 𝔞 is the ideal of the c ∈ R with (c) ∈ hom(⊤₁, ⊥₁). For m = 0 there is one member per arity and 𝔞 = R; for m > 0, 1 ∉ 𝔞.

- (a) A matrix with entries in 𝔞 lies in hom(A, B) for all members A, B. Hence matrices congruent modulo 𝔞 have the same hom membership and give the same tA + B and A ∩ t⁻¹B on members.
- (b) For m > 0, a commutative ring S and a ring map ℓ : S → R/𝔞, the members form a strict calculus 𝒲_ℓ over S: hom, tA + B and A ∩ t⁻¹B through any lift of ℓ(t) to R, and val_ℓ A = (val A − val ⊥_ι)/m. Its order is inclusion in N; distances and relative dimensions (CRLF3 2.1) in N are m times those in 𝒲_ℓ.
- (c) If moreover each 𝒲(ι) is closed and N is complete in every arity, 𝒲_ℓ is a dimension module over S with ⊥ = ⊥_ι and ⊤ = ⊤_ι.
- (d) A monoid homomorphism from G into the exact maps of N whose maps send members to members restricts to a monoid homomorphism into the exact maps of 𝒲_ℓ.

Route as filed: (a) by writing t as a sum of column · (t_ji) · row, with rows in hom(A, ⊤₁) and columns in hom(⊥₁, B); (b) lifts of sums and products are lifts; (c) Cauchy sequences of members converge in N to a member; (d) direct.

Checks: the filed ℤ/4 example (members the subgroups containing 2·(ℤ/4)^ι, m = 1, 𝔞 = {0, 2}, 𝒲_ℓ over F₂ the subspaces of F₂^ι), with the stability and (P6) counts (6,751 cases) and the (a) count (503) recomputed for this triage; all subgroups with m = 2 and 𝔞 = 0. Comparisons: CRLF 12.3 for an interval [B, A] of arity one in a finite-mass system with ℓ the quotient map; LSRSP 9.1 and 9.3(a) for closed systems over ℤ with m = 1.

Locator: RM/Subquotient.lean, Subquotient, annihilator, mem_hom_of_map_eq_zero, mem_hom_congr, valuedModule, val_coe, val_sub, mem_hom_iff, coe_le_coe, coe_infComap, coe_mapSup, relVal_coe, dist_coe, isUniformInducing_coe, rankModule and action. The real length, the placement of closedness, and the remarks on m = 0 and on 1 ∉ 𝔞 are this roadmap's.

**T12 (F12). Log-volume functions and their realisation.** Let T be a nonempty preorder and R a commutative ring. A labelled matrix is a κ × ι matrix v over R with labels a : ι → T on its columns; "θ respects (a′, a)" is RMRF 1.1's "label-increasing from a′ to a". A log-volume function assigns a real vol(v, a) to every labelled matrix, with:

- (V1) vol(lvθ, a′) ≤ vol(v, a) when v and lvθ are surjective, l is κ′ × κ with #κ′ = #κ, and θ respects (a′, a);
- (V2) vol(v, a) + vol(v′, a′) ≤ vol([v u; 0 v′], (a, a′)) for surjective v, v′ and every u;
- (V3) vol(diag(v, v′), (a, a′)) = vol(v, a) + vol(v′, a′).

For a labelled formula w = (k, p) with labels λ (Part I §7), vol(w) = vol([k; p], λ) − vol(k, λ). hom(w, w′) is the set of matrices t for which some θ respecting (λ, λ′) carries every solution x of kx = 0 to a solution of k′θx = 0 with p′θx = tpx.

- (a) Block triangular matrices with surjective diagonal blocks are surjective; vol(v′, a′) ≤ vol(v, a) when θ respects (a′, a), vθ and v′ are surjective with equally many rows and v′ vanishes on ker vθ; surjective matrices with the same columns, labels, kernel and number of rows have the same vol; a matrix without rows has vol 0; a formula without equations has vol(w) = vol(p, λ).
- (b) 1 ∈ hom(w, w′) implies vol(w) ≤ vol(w′).
- (c) vol(tw + w′) + vol(w ∩ t⁻¹w′) = vol(w) + vol(w′).
- (d) The labelled formulas, with this hom, the operations of Part I §7 and vol, form a submodule calculus C_vol over R.
- (e) In the completion Ĉ of C_vol (T8), let U(a) be the image of the box formula of one variable labelled a. Then U is monotone; the box formula of b : κ → T goes to ∏_j U(b(j)), of value vol(1, b); and val(v(∏_i U(a(i))) + ∏_j U(b(j))) = vol((v | 1), (a, b)) for every κ × ι matrix v, a and b.
- (f) For a monoid G acting on T and d : G → ℝ with vol(v, g·a) = vol(v, a) + #κ·d(g) for surjective κ × ι matrices v, there is a monoid homomorphism c from G into the exact maps of Ĉ with c(g)U(a) = U(g·a).

Route as filed; (f) is T9's formula form with M = N = Ĉ and φ(w) = ŵ, and T9(c) gives c(1) = id and c(gh) = c(g)c(h).

Checks: vol = C·#κ (any real C) satisfies (V1)–(V3) and gives one subspace per arity; over F₂ with T = {0 < 1}, vol(v, a) = rank of the columns labelled 1 satisfies (V1)–(V3) (case counts 2,425, 18,449 and 10,201 recomputed for this triage) and Ĉ is the dimension module of the subspaces of F₂^ι with U(0) = 0, U(1) = F₂ (formula counts 21, 38, 24 recomputed). Neighbour: every RMRF 6.1 one-sided functional, restricted to surjective matrices, is a log-volume function ((col) then (row) give (V1), (tri) is (V2), and (diag) is an equality by RMRF 6.2).

Locator: Lib/LinearAlgebra/Rank/Sylvester.lean, Matrix.RespectsLabels, .one, .mul; RM/LogVolume.lean, Matrix.mulVec_surjective_fromBlocks_zero₂₁, PPFormula.hom, mul_mem_hom, mem_mapSup_hom, mem_hom_infComap, LogVolume, PPFormula.logVolume, vol_le_of_ker_mul_le_ker, eq_of_ker, of_isEmpty, logVolume_of_isEmpty, logVolume_le_logVolume_of_one_mem_hom, logVolume_mapSup_add_logVolume_infComap, premodule, lattice, mem_toSub_box_hom, lattice_mono, toSub_box, val_box, val_mapSup_box and exists_action.

**Suggested headlines for Suggested.lean.**

- T8(b)–(c) in existence form, with T8(e): for every calculus there are a strict calculus complete in every arity and maps of dense image commuting with both operations, the value and hom, with the universal property.
- T9 in the general form of G1.
- T10 in the generality of G3.
- T11(c), with 𝒲_ℓ stated existentially (a dimension module over S whose subspaces of arity ι are the members, with the stated hom, operations and dimension).
- T12(e)–(f): every log-volume function is realised by a monotone U : T → subspaces of arity one of a strict calculus complete in every arity, on which its symmetries act.

The base's definitions (calculi as structures with data fields, strictness, subspaces, reductions, exact maps, labelled formulas) are restated with identical bodies once the base package exists; log-volume functions are a structure of Props over a function, a simple definition; nothing is sorry'd data. Rename every source declaration: Premodule, ValuedModule, RankModule, PPFormula, LogVolume, Subquotient, completion, toSub, lattice and RespectsLabels must not be reused; use RMRF's name for label-increasing matrices.

## Suppliers

- **DimensionModulesAndDefinableSubspaces** (base; board target #39767, triaged design, design pending): Part I §§1–7, chiefly §1(a)–(c), §2 (strictness, subspaces as objects), §3(a)–(d), §4(a), §5 and §5(d), §6 and §6(b), §7 and §7(a), (b), (d); its triage decisions G1 (bridge), G3 (localisation), G4 (any exact map) and G5 (⊥, ⊤ in arity one).
- **ContinuousRankLatticesAndFiltrationsPartIII** (board design job #39773, submission #39815; not yet in the merge order): 2.1, 2.2(a), (f), (h), 3.1.
- **RealisationOfMatrixRankFunctionals** (#7014, merge order 8): 1.1 (label-increasing matrices), 1.2 (right-invertible matrices); 6.1–6.2 for a Check of T12.
- **ContinuousRankLatticesAndFiltrations** (#6941, merge order 6): 11.6 and 12.3, for the comparisons T8(f) and the T11 Check only.
- **Mathlib** as in the Scope table. Tau Ceti has no carrier: its "Sylvester" files are Sylvester's criterion and equation, and its lattice completion file descends full lattices over a DVR completion.

This roadmap goes after its base in the merge order, and so after all four.

## Consumers

- **LogVolumesOfLabelledMatricesAndTheirModels** (#39802): its convex log volumes are log-volume functions (F12) with further laws; its §5 uses F8(b), F12(a), (d), (e), (f).
- **LogVolumesOfLabelledMatricesAndTheirModelsPartII** (#39820): F8 and F12.
- **LatticeSystemsAtAPlaceAndIntegralStructures** (#39807): cites only "Part II, Notation" for "complete in every arity". That predicate is the base's (Part I §4(a) and (R2) of Part I §5); its triage should cite the base, so that it need not wait for this roadmap.
- Likely later entries of the same source family: reduction to o/ϖⁿo (LSABC26 New/Foundations/Place/Reduction.lean, T11), Gaussian models of a log volume (New/Model/Gaussian/Model/OfLogVolume.lean and New/Model/Gaussian/LogVolume/Realization.lean, T11, T12), adelic step lattices (New/Model/Adelic/Lattices/StepLattice.lean, T10), subbundles and the generic fibre (New/Foundations/Sections/Subbundle.lean, T8).

## Sources

- **LSABC26.** GitHub lsernau/abc-lean at commit 6b1a33c (2026-12-18; still the head today), Apache-2.0, licence class author-page, certified. The README is in the package manifest under the folder-level locator; 14 files were read through the sources service under scratch keys of this one work, all raw, with no refusal: RM/Completion.lean, GeneratedHom.lean, Subquotient.lean, LogVolume.lean, Definable.lean, Hom.lean, Premodule.lean; Lib/LinearAlgebra/Rank/Sylvester.lean; Lib/ValuedLattice/Basic.lean; and, located only, New/Model/Gaussian/LogVolume/Realization.lean, New/Foundations/Place/Reduction.lean, New/Model/Gaussian/Model/OfLogVolume.lean, New/Foundations/Sections/Subbundle.lean, New/Model/Adelic/Lattices/StepLattice.lean. Every filed file-line locator was checked against these files (report). The roadmap cites files and declarations by name.
- No book or paper is needed: every route is written in the filed text from Mathlib, the base and CRLF3. Nothing was requested; there is no `needs-references.toml`.

## Risks

- **The base is not designed.** Its numbering, and its generality decisions G1, G3, G5 on which G2 and G3 here rest, may change in its design. This roadmap cites filed Part I §§ until the base design's table exists; if the base keeps fraction fields, T10 keeps them too.
- **Suggested.lean depends on the base package.** Calculi are structures with data and universe-polymorphic object types; Ĉ's objects are Mathlib `Completion` types of a per-arity pseudometric given by local instances (as the source does). The package must copy the base's definitions with identical bodies.
- **CRLF3 is a submitted design**, not yet in the merge order; its numbering can change in review. Its 2.1–2.2 are the only lattice facts used.
- **Name clashes.** "Subquotient" collides with Mathlib's quotients of subobjects and with CRLF 12.3's "sub-quotient"; the design should say "subquotient of length m of a calculus" and compare with CRLF 12.3. "Completion" is T8's only, compared with CRLF 11.6 in T8(f). "Log-volume function" is distinct from #39802's "convex log volume", which adds laws.
- **The source** is machine-written and unrefereed, and none of the restated declarations is tested by its Check.lean. Every route is written in the filed text, the filed locators agree with the files, and the finite counts of the Checks were recomputed. No missing foundations: everything rests on Mathlib completions, linear algebra and ideals, the base and CRLF3.
