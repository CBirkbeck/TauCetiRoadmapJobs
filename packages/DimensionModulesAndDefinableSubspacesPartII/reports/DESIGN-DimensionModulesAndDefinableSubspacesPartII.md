# DESIGN-DimensionModulesAndDefinableSubspacesPartII

## What the design covers

The design is in `packages/DimensionModulesAndDefinableSubspacesPartII/design/README.md`, with the same plan as data in `design/plan.json`. It has 5 layers, 21 targets (one per section), 56 tests and no gap. The parent is DimensionModulesAndDefinableSubspaces. The worker's validator (`lanes.design.validate_plan`) returns no problem, and `design_summary` gives "design of DimensionModulesAndDefinableSubspacesPartII: 5 layers, 21 targets, 56 tests, 0 gaps".

The layers continue the numbering of the base, whose design has Layers 1–8, so that no id of the two roadmaps coincides. This also keeps every base citation on a *Needs:* line unambiguous: no base section number is a section of this roadmap.

- **Layer 9, extension from dense families (9.1–9.3).** The isometry of a map that commutes with relative preimages and keeps differences of values (9.1); its unique extension to a reduction, with relative preimages, injectivity and uniqueness from density alone (9.2); the form for families indexed by labelled formulas (9.3).
- **Layer 10, the completion (10.1–10.6).** Completed objects and extended operations, with associativity (10.1); the completion as a strict calculus complete in every arity (10.2); strict and complete inputs (10.3); least and greatest objects from arity one, and dimension modules (10.4); the universal property (10.5); identification with the completion of measured systems of ContinuousRankLatticesAndFiltrations §11.6 (10.6).
- **Layer 11, reductions from generators (11.1–11.2).** Existence and uniqueness over a localisation with val₀ (11.1); equivariance (11.2).
- **Layer 12, subquotients (12.1–12.5).** Definition from arity one, the subcalculus, length and annihilator (12.1); matrices with entries in the annihilator (12.2); change of scalars (12.3); complete subquotients are dimension modules (12.4); restriction of exact maps and monoid actions (12.5).
- **Layer 13, log-volume functions (13.1–13.5).** Definition and first consequences (13.1); the log volume and hom of formulas, monotone and modular (13.2); the calculus C_vol (13.3); the realisation in its completion (13.4); the action of symmetries (13.5).

### Filed sections → design sections

The consumers cite the filed §§8–12 (F8–F12) of the target, part by part. The brief's T8–T12 are the same items.

| Filed item | Design |
| --- | --- |
| F8 definition of Ĉ(ι), extended operations, hom of Ĉ | 10.1 (Ĉ(ι), operations), 10.2 (hom, Ĉ) |
| F8(a) | 10.1(a) (sharpened: Â = Â′ iff d(A, A′) = 0) |
| F8 (∗) | 10.1(a), last claim |
| F8 distance, associativity | 10.1(c), (d) |
| F8(b) | 10.2(a) |
| F8(c) | 10.1(b) and 10.2(b) |
| F8 Checks | 10.2 Checks (val = 0); 10.3 Checks and 10.3(b) (finite strict calculi, generalised to complete strict ones) |
| brief G2: least and greatest objects | 10.4 (from arity one) |
| brief G2: universal property, T8(e) | 10.5 |
| brief T8(f): comparison with CRLF 11.6 | 10.6 |
| F9 statement (formula form) | 9.3 |
| brief G1 (general form with D_ι and g) | 9.1 (isometry) and 9.2 (extension, uniqueness) |
| F9 route step (1) | 9.1(a), and the distance identity of 9.3 |
| F9 uniqueness | 9.2(c) |
| F9 Check | 9.3 Checks, first bullet |
| F10 statement | 11.1 (over a localisation, val₀, uniqueness among reductions matching formula values) |
| F10 equivariance clause | 11.2 |
| F10 Check (𝔽₂ doubling) | 11.1 Checks, second bullet |
| F11 definition of a subquotient of length n | 12.1 (data from arity one, real length; closedness moved to 12.4) |
| F11 annihilator, n = 0, 1 ∉ 𝔞 | 12.1(c) |
| F11(a) | 12.2 |
| F11(b) | 12.3 |
| F11(c) | 12.4 (families complete for d) |
| F11(d) | 12.5 (single exact maps, then monoid homomorphisms) |
| F11 Check (ℤ/4) | 12.1, 12.2, 12.3 Checks |
| F12 labels, respecting labels | imported: RealisationOfMatrixRankFunctionals §1.1 (label-increasing), used in 13.1 |
| F12 log-volume functions (V1)–(V3) | 13.1 |
| F12(a) | 13.1(a)–(d), 13.2(d) |
| F12 vol(w), hom(w, w′) | 13.2 |
| F12(b), (c) | 13.2(b), (c) |
| F12(d) | 13.3 |
| F12(e) | 13.4 |
| F12(f) | 13.5 |
| F12 Checks | 13.1 Checks (constants, columns labelled 1, one-sided functionals), 13.4 Checks |
| Notation: "complete in every arity" | DimensionModulesAndDefinableSubspaces §1.2 (not restated) |

The filed Part I numbers translate through the base design's own table (its report): Part I §1 → base 1.1–1.3; §2 → 2.1–2.4; §3(a)–(e) → 3.1–3.5; §4(a) → 4.1; §5 → 6.1 (formulas 4.6); §5(d) → 4.6(d); §6 → 7.1–7.3; §6(b) → 7.2(a); §7 → 8.1–8.5, with §7(a) → 8.2(a), §7(b) → 8.4(a), §7(d) → 8.5. The filed "ML §2", "ML §3(e)", "ML §3(i)" and "monotone maps with equal value differences" are base 4.1(b), 4.1(c), 1.2(c) and 4.1(d).

### Decisions beyond the triage brief

- **ContinuousRankLatticesAndFiltrationsPartIII is not a supplier.** The brief listed it as CRLF3 (2.1, 2.2(a), (f), (h), 3.1). It is a board design, not in the merge order and not on main, and not in the brief's list of consumable roadmaps. Every fact the routes take from it is stated for the subspace lattice of a strict calculus in the base (its 4.1 and 1.2), which the design cites instead. Its 6.2 (extension in one continuous rank lattice) is a neighbour named only in this report.
- **The general form of the extension theorem (brief G1) is the main statement (9.1–9.2), and the formula form is a corollary (9.3).** 9.2 adds that the extension is injective and an isometry, which follows from 9.1 and the relative-preimage law.
- **The completion is split into six sections.** The universal property (10.5) comes after the extension theorem, which it uses; so the extension layer (9) precedes the completion layer (10), against the filed order. The dependency is the reason.
- **Least and greatest objects from arity one (10.4).** In every calculus, strict or not, a least object of arity one receives every column and a greatest one receives every row; so products of copies of them are least and greatest in every arity. This is the calculus form of base 3.4(a) and of the route of filed F11(a). (R3) must still be asked in every arity, and a Check (the base's shifted normalised field calculus) shows it.
- **10.3 is new.** For a strict calculus, A ↦ Â is an exact map reflecting hom; for a strict calculus complete in every arity it is an isomorphism. This generalises the filed Check on finite strict calculi.
- **10.6 confirms brief T8(f)** through the universal property of ContinuousRankLatticesAndFiltrations §11.6 and an isometry argument (a rel-preserving morphism from a complete strict system with dense image is onto). The brief's hypothesis val ⊥ = 0 is not needed: rel is a difference of values.
- **11.1 follows the base design's G3 confirmation.** R is a localisation of O; M strict with ⊥ and ⊤ in arity one; N strict with only a least subspace in arity one, complete; hypothesis (iii) on val₀. Uniqueness is stated among reductions with r(w(U)) = w(V) for all formulas; a reduction is only lax, so values on the U_a alone do not determine it.
- **Subquotients from arity one (12.1).** A subquotient is asked to be nonempty in every arity, stable under both operations, with least and greatest members in arity one. The members form a strict calculus over R, so base 3.4(a) and the mass formula base 4.6(a) give the least and greatest members of every arity and val ⊤_ι − val ⊥_ι = m·#ι. The source's conditions in every arity become a theorem. Nonemptiness cannot be dropped: the two operations never change the arity of their output's family.
- **Real length (brief G4)** is used in a Check: the subgroups of (ℤ/4)^ι above 2·(ℤ/4)^ι in the base's ℤ/4 calculus (val half the length) have length 1/2.
- **12.4 asks that each 𝒲(ι) be complete for d**, with closed families in a complete N as the instance; 12.5 restricts single exact maps before monoid homomorphisms.
- **13.1(e) and 13.2(a) are new API:** vol is monotone in the labels on surjective matrices, and hom between box formulas is exactly the set of label-increasing matrices.
- **A translation-invariant log-volume function is the action witness (13.5, Checks):** over a field with T = ℤ, vol(v, a) = the largest label sum of a basis of the column space. It satisfies (V1)–(V3) (checked by hand and by finite computation, below) and ℤ acts with d(g) = g, so val U(a) = a and the sign of d is pinned.
- **Comparisons as Checks.** ContinuousRankLatticesAndFiltrations §12.3 and LatticeSystemsWithRealScalingAndPlaces §§9.1 and 9.3(a) are Checks of 12.4; RealisationOfMatrixRankFunctionals §§6.1–6.2 a Check of 13.1.
- **Letters.** The line in the Check of 12.5 is L, since ℓ is the ring map; the closed system in the Check of 12.4 is 𝒯, since T is the label set.

## Adversarial pass

The finite computations are in the job's scratch folder (`checks/design_checks.py`, run with `python3 -I`; output "ALL OK"). Each row gives the instances tried and the values computed.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, label direction | T = {0 < 1}, (1) from (0) to (1) and from (1) to (0) | entry 1 needs 0 ≤ 1 (true), 1 ≤ 0 (false) | as stated | witness added |
| 9.1(a) | normalised field calculus of K, D all subspaces; constant ⊤; val = dim + 5·#ι | d(⊤, ⊤) = 0 against d(0, K) = 1; shifted: d unchanged, values +5·#ι | (ii) needed; only differences used | Checks added |
| 9.1(b) | A ≤ A′ | rel(A, A′) = val A − val(A ⊓ A′) = 0 | holds both ways (rel = 0 iff ≤) | none |
| 9.2(a), (c) | normalised field calculus of K², D = {A × A}, identity and coordinate swap | arity one D = {0, K²}, d(ℓ, 0) = 1 − 1/2 − 0 = 1/2; swap fixes A × A, moves K(1, 0) to K(0, 1) | density needed for uniqueness | Check added |
| 9.2(b) | reduction mod π, A = K, t = (π), B = 0 | r(A ∩ t⁻¹B) = r(0) = 0; rA ∩ σ(t)⁻¹rB = k ∩ 0⁻¹0 = k | reductions need not commute with relative preimages, extensions do | Check added |
| 9.2 empty arity | ι = ∅ | one subspace on each side (base 3.1(b)) | trivial | none |
| 9.3 | trivial calculus; T = ∅ over O ≠ 0 | ψ(w) all equal per arity; V = ∅ and [k; p] surjective force E ⊔ ι = ∅ | (a) forces T ≠ ∅ outside arity ∅ | Checks added |
| 10.1(a) | A ≤ A′ ≤ A; field calculus with val = 0, A = K, A′ = 0 | val(A + A′) = val A = val A′, d = 0; d(K, 0) = 0, K̂ = 0̂, 1 ∉ hom(K, 0) | Â = Â′ iff d = 0, not iff equivalent | sharpened (F8(a)) |
| 10.1(c) | at objects | 2·val(1A + A′) − val A − val A′ = d(A, A′) (base convention) | holds | none |
| 10.1(d) | upper sets of s(tA + B) + D and (st)A + (sB + D) | both: st ∈ hom(A, E), s ∈ hom(B, E), D ≤ E | equivalent, equal images | none |
| 10.2(a) (P5), strict | 1X + X′ = X′ | d(X, X′) = 2v(X′) − vX − vX′ = vX′ − vX ≥ 0 | (P5) and strictness from d ≥ 0 and metric | none |
| 10.2(b) converse | val = 0 calculus | 1 ∈ hom(K̂, 0̂) (one object), 1 ∉ hom(K, 0) | converse needs strictness | Check |
| 10.2, dyadic | values ⌊4ⁿ/3⌋/4ⁿ: 0, 1/4, 5/16, 21/64 → 1/3 | d(A_n, A_k) = val A_k − val A_n → 0; limit value 1/3 | Ĉ has a subspace of value 1/3 | Check |
| 10.3(a) | strict C, tÂ + B̂ = B̂ | (tA + B)^ = B̂ ⇒ d(tA + B, B) = 0 ⇒ tA + B = B ⇒ t ∈ hom(A, B) | hom reflected | new statement |
| 10.3(b) | ℤ/4 calculus (finite), lattice calculus (integer distances) | Cauchy sequences eventually constant | own completions | Checks |
| 10.4(a) | column γ, row ρ | ⊥₁ ≤ ⊥₁ ∩ γ⁻¹B ⇒ γ ∈ hom(⊥₁, B); ρA + ⊤₁ ≤ ⊤₁ ⇒ ρ ∈ hom(A, ⊤₁) | holds in every calculus | new |
| 10.4(b) | ι = ∅; ι = 2 | identity of ∅ is the zero matrix; 1 = i₁p₁ + i₂p₂ | holds | none |
| 10.4(d) | dyadic (val ⊥ = 0, val ⊤₁ = 1); val + c_ι with c = 0 for #ι ≤ 1, 1 otherwise; val = 0 | dimension module; arity two val ⊥ = 1, val ⊤ = 3: not one; ⊥̂ = ⊤̂ of value 0 | (R3) needed in every arity | Checks |
| 10.5 | C strict, f = (^); C = N = dyadic, f = id | r = id; val r(X) = val r(0̂) + 1/3 = 1/3, no dyadic subspace of value 1/3 | completeness of N needed | Checks |
| 10.5 well-definedness | d(fA, fA′) | val fA + val fA′ − 2val(fA ⊓ fA′) = val A + val A′ − 2val(A ∩ 1⁻¹A′) = val(A + A′) − val(A ∩ 1⁻¹A′) (P6 with t = 1) = d(A, A′) | holds | none |
| 10.6 | dimension module C; dyadic | both completions C (10.3(b), CRLF 11.6 Check); both the mass-1 system of 10.4 | consistent | Checks |
| 11.1 (iii) | 𝔽₂ doubling, arities ≤ 2 | 101 cases: dim of v(∏U_a) equals half dim of σ(v)(∏V_a) | holds | Check |
| 11.1 (iii) needed | V_u a line | val₀ ℓ = 1/2 against 1 at v = (1); r(𝔽₂) = ℓ, r(0) = 0 would give 1/2 ≠ 1 | no reduction | Check |
| 11.1 (d) of 9.3 | w = (k, p) | val₀ w(V) = val₀ σ([k;p])X_V − val₀ σ(k)X_V = val₀ [k;p]X_U − val₀ kX_U = val₀ w(U) | differences agree | none |
| 11.2 | doubling with c = coordinate swap | swap(A × A) = A × A = r(A) | r = c∘r | Check |
| 12.1(b) | ℤ/4 above 2·(ℤ/4)^ι, arities 0, 1, 2 | 1, 2, 5 members among 1, 3, 15 subgroups; val ⊤ − val ⊥ = 0, 1/2, 1 = m·#ι with m = 1/2 | holds, real length | Check |
| 12.1(c) | ℤ/4 above 2·(ℤ/4); all subgroups; lattices between (π^nO)^ι and O^ι; {(K^n)^ι} | 𝔞 = 2ℤ (residues 0, 2, 4, 6 mod 8); 4ℤ; π^nO; K with m = 0 | m = 0 iff 𝔞 = R | Checks |
| 12.2 | even 1×1, 1×2, 2×1, 2×2 matrices on members, arities 1–2 | 488 cases, all inclusions hold; (1) maps ℤ/4 ⊄ 2·(ℤ/4); (2) ∉ hom(ℤ/4, 0) | members only | Checks |
| 12.3 | ℤ/4 → 𝔽₂, val_ℓ | (length/2 − #ι/2)/(1/2) = length − #ι = dim(A/2·(ℤ/4)^ι), checked for every member in arities ≤ 2 | field calculus of 𝔽₂ | Check |
| 12.3 (P6) | arities ι, κ | (val(tA+B) − val ⊥_κ + val(A∩t⁻¹B) − val ⊥_ι)/m = (val A − val ⊥_ι + val B − val ⊥_κ)/m | holds | none |
| 12.4 | dyadic, all subspaces; finite-mass B ⊊ A; closed system over ℤ at P | 𝔞 = 0, not complete; length rel(A, B), 𝔞 = {c : cA ⊆ B}; ind(o) − ind(scale₁ o) = 0 − (−1) = 1, 𝔞 = Pℤ | completeness needed; comparisons | Checks |
| 12.5 | subspaces ⊇ L^ι in normalised field calculus of K²; A ↦ πA on lattices | m = 1 − 1/2 = 1/2, 𝔞 = 0; Borel acts on K²/L by a scalar: trivial; πO^ι ⊄ members | restriction can be trivial; members must be kept | Checks |
| 13.1 (V1)–(V3) | rank of columns labelled 1 over 𝔽₂, blocks ≤ 2 | (V1) 2,425, (V2) 1,009, (V3) 1,912 cases, 0 failures | holds | Check |
| 13.1 (V1) direction | v = (1), θ = (1) from (1) to (0) | would give 1 ≤ 0 | direction pinned | Check |
| 13.1 row count | C = −1, κ′ = ∅ | 0 ≤ −1 false | #κ′ = #κ needed | Check |
| 13.1 zero ring | all matrices zero and surjective, θ = 0 | vol depends on #κ only, additive: C·#κ | classification | Check |
| 13.1 one-sided | N(a′, lvθ) ≤ N(a, lv) ≤ N(a, v); C·#κ at a zero matrix | (col), (row); C·#κ ≠ 0 = N(a, 0) | inclusion strict | Check |
| 13.1(d) | v without rows | vol(diag(v, v)) = vol(v) by (b) both ways, = 2·vol(v) by (V3) | vol = 0 | none |
| 13.2(b) route | Δ = [[k,0],[p,p′],[0,k′]], D = diag(k, [k′;p′]), Q = [[1,0],[θ,1]] | DQ(x, x′) = 0 ⇒ kx = 0, k′x′ = 0, px + p′x′ = 0 ⇒ Δ(x, x′) = 0; rows E + ι + E′ both | holds | none |
| 13.2(c) | box(1), box(1), t = (1), columns labelled 1 over 𝔽₂ | vol(tw + w′) = rank(1 1) = 1; vol(w ∩ t⁻¹w′) = 2 − 1 = 1; 1 + 1 = 1 + 1 | holds | Check |
| 13.3 strictness | box(a) and box(a) ∩ 1⁻¹box(a) | one and two variables, each below the other, equal values | never strict | Check |
| 13.4 | columns labelled 1; C·#κ | Ĉ = field calculus of 𝔽₂, U(0) = 0, U(1) = 𝔽₂; one subspace per arity, C·#κ = C·#κ | holds | Checks |
| 13.5 | max label-sum basis, 𝔽₂ labels {0, 1, 2} and 𝔽₃ labels {0, 1}; translations g ∈ {−2, …, 2} | (V1) 9,501 / (V2) 3,271 / (V3) 5,735 cases over 𝔽₂, 896,191 / 20,185 / 9,280 over 𝔽₃, 0 failures; 485 translation cases with vol(v, a + g) = vol(v, a) + #κ·g | log-volume function with d(g) = g; d(g) = −g fails (a + g against a − g) | Checks added |
| 13.5 monoid law | c(gh) and c(g)∘c(h) on ŵ | both give the image of w relabelled by a ↦ (gh)·a = g·(h·a) | uniqueness of 9.3 | none |

Context and generality were checked per section: each statement names in its sentence which of strictness, completeness, ⊥ and ⊤ it uses. Layer 10 assumes no strictness except in 10.3 and 10.6; 10.4 assumes least and greatest objects in arity one only; 11.1 needs ⊥ and ⊤ in M and only ⊥ in N; 12.1 needs nonemptiness in every arity and ⊥, ⊤ in arity one; 13.3–13.5 need T nonempty.

Every Mathlib name was opened at the pin (mathlib 9a422c5) with its file and namespace: `UniformSpace.Completion` and, in namespace `UniformSpace.Completion` of Topology/UniformSpace/Completion.lean, `completeSpace` (line 302), `denseRange_coe` (326), `UniformCompletion.completeEquivSelf` (373, `[CompleteSpace α] [T0Space α]`), `induction_on`, `induction_on₂`, `induction_on₃` (394–407), `extension` (430), `continuous_extension` (442), `extension_coe` (447, needs `UniformContinuous f` and a T0 target), `map₂` (584), `continuous_map₂` (591), `map₂_coe_coe` (596, needs `UniformContinuous₂ f`); `UniformSpace.Completion.dist_eq` and the instance `instMetricSpace` (Topology/MetricSpace/Completion.lean 59, 153); `uniformContinuous_uniformly_extend` and `uniformly_extend_of_ind` (Topology/UniformSpace/UniformEmbedding.lean 474, 503, for a uniformly inducing `e` of dense range, uniformly continuous `f`, complete target, the second with T0); `IsUniformInducing.isComplete_range` (same file, 292); `DenseRange.induction_on₂` (Topology/DenseEmbedding.lean 362); `DenseRange.prodMap` (Topology/Constructions/SumProd.lean 581); `isClosed_eq` and `Continuous.ext_on` (Topology/Separation/Hausdorff.lean 491, 517, T2 target); `IsClosed.isComplete` (Topology/UniformSpace/Cauchy.lean 448); `IsComplete.isClosed` (Topology/UniformSpace/CompleteSeparated.lean 29); `Matrix.matrix_eq_sum_single` (Data/Matrix/Basis.lean 179); `Matrix.mulVec_surjective_iff_exists_right_inverse` and `Matrix.mulVec_surjective_iff_isUnit` (LinearAlgebra/Matrix/NonsingularInverse.lean 329, 347); `Ideal.Quotient.eq_zero_iff_mem` (RingTheory/Ideal/Quotient/Defs.lean 111). The pinned Tau Ceti (f98bd9c) has no calculus, completion of a valued lattice, log-volume function or label-increasing matrix: a grep for the objects finds only homological subquotients (Algebra/Homology, Algebra/Module/Submodule/Quotient.lean).

## Notions moved down

None from a later roadmap: every supplier precedes this one, and the base is its parent.

The facts the brief took from ContinuousRankLatticesAndFiltrationsPartIII (CRLF3 2.1, 2.2(a), (f), (h), 3.1) are not moved here: the base states them for the subspace lattice of a strict calculus (its 4.1(b)–(d) and 1.2(c)), and the design cites the base.

## Proposed Part IIs

None. The topics the source development builds on these constructions (reduction modulo prime powers, Gaussian models of a log volume, adelic step lattices, generic fibres of subbundles) belong to the planned consumer roadmaps named in the README.

## Gaps

None. Every target has an LSABC26 locator or is marked as this roadmap's statement, and every fact a route uses is a pinned Mathlib declaration, a section of the base, a cited supplier section or an earlier section.

## Suppliers and their status

- **DimensionModulesAndDefinableSubspaces** (parent): a board design (branch of its DESIGN job, design commit ea508b36d), not on main and not in the merge order. It is cited by its design numbering: §§1.1–1.3, 2.1, 3.1–3.4, 4.1, 4.6, 5.1, 5.2, 6.1, 7.1–7.3, 8.1–8.5, and in Checks §§4.6, 5.3, 6.2, 7.2, 7.3, 8.2, 8.3. This follows the precedent of the earlier Part II designs of this family on bases still at the design stage.
- **ContinuousRankLatticesAndFiltrations** (merge order 6, open pull request): §§9.3, 10.1, 11.6 (10.6) and §12.3 (Check of 12.4). Read at its head; identical to the copy the triage read.
- **RealisationOfMatrixRankFunctionals** (merge order 8, open pull request): §1.1 (13.1, 13.2, 13.4) and §§6.1–6.2 (Check of 13.1). Read at its head; identical to the triage copy.
- **LatticeSystemsWithRealScalingAndPlaces** (merge order 7, open pull request): §§3.2, 4.1, 9.1 and 9.3 (Check of 12.4). Read at its head.

`roadmaps overlaps` on the three open suppliers: no other open pull request changes them, no id this design cites is dropped, and no id is defined only by an open revision. `roadmaps overlaps DimensionModulesAndDefinableSubspacesPartII`: "no roadmap … on main or in an open roadmap pull request", as expected for a design. `roadmaps resolve` on the design README lists one lead, "DimensionModulesAndDefinableSubspaces §8.1: no roadmap DimensionModulesAndDefinableSubspaces on main or in an open pull request", expected for a board-design base; it found no backticked Lean name missing, and checks no library name on this host, so every Mathlib name was checked at the pin by hand (above).

## Ownership

- `roadmaps grep -i --readme-only` over main and the 414 open heads: "log.volume", "logarithmic volume", "subquotient of length", "completion of a (sub)module calcul", "strict calcul" and "annihilator of the interval" have no hit. "labelled matri" and "label-increasing" hit only RealisationOfMatrixRankFunctionals (its Layer 1, imported) and ContinuousRankLatticesAndFiltrations' scope line. "submodule calcul" hits only "submodule calculation" in ArithmeticGaloisRepresentations and GlobalGaloisDeformations. "dimension module" hits only finite-projective- and finite-global-dimension modules. "extension by continuity", "dense family" and "change of scalars" hit other subjects (Bochner spaces, Skorokhod space, products of subspaces, solid rings and others).
- By object: the completion of measured systems (ContinuousRankLatticesAndFiltrations §11.6) needs an ambient module and an ultrapower; 10.6 identifies it with the completion here for strict calculi with ⊥ and ⊤, and the README cites it. Its sub-quotients (§12.3) and LatticeSystemsWithRealScalingAndPlaces §§9.1, 9.3 are instances of 12.4 (Checks). RealisationOfMatrixRankFunctionals' one-sided functionals are log-volume functions (Check of 13.1); its realisation (§6.6) is in finite-mass systems, the one here in calculi without ⊥ or ⊤.
- Board: the base package and ContinuousRankLatticesAndFiltrationsPartIII (board design; 6.2 there extends val-preserving maps from a dense sublattice of one continuous rank lattice, with no relative preimages and no ring map) are the only packages near these objects. No package plans calculi, their completion, subquotients or log volumes.
- Ownership against the 54 open pull requests whose files the brief lists was checked through `roadmaps grep` and `roadmaps overlaps`, which read every open head.

## Sources

- **LSABC26** (lsernau/abc-lean at 6b1a33c, `author-page`, certified; the package key). The design re-read, from the worker's cache, the extractions of RM/Completion.lean, GeneratedHom.lean, Subquotient.lean and LogVolume.lean, Lib/LinearAlgebra/Rank/Sylvester.lean, Lib/ValuedLattice/Basic.lean and New/Foundations/Sections/Subbundle.lean, fetched by the triage under scratch keys of this one work. The manifest's folder-level locator now names exactly the files the README cites, and `cited_for` lists the 21 design ids. `sources check` on the manifest: 0 problems.
- No other text is cited; nothing was requested, and there is no `needs-references.toml`.

Locator witnesses (extraction line = repository line + 4):

- Completion.lean: module docstring 7–24; coe_eq_of_forall_ge_iff 59; coe_mapSup 66; completion_dist 71; mapSup_assoc 78; completionHom 86; mem_completionHom 96; mul_mem_completionHom 99; mem_completionHom_mapSup 106; mem_completionHom_infComap 118; Premodule.completion 135; completionEquiv 155; CompleteSpace instance 159; toSub 164; denseRange_toSub 168; mem_toSub_hom 172; toSub_mapSup 178; toSub_infComap 182; val_toSub 186; ValuedModule.exists_extension_of_denseRange 206, its isometry step 223–229.
- GeneratedHom.lean: RankModule.exists_reduction 44 (statement to 52, with `[IsFractionRing O K]` at 31; the dimension step 58–60; equivariance 69–76).
- Subquotient.lean: Subquotient 41 (with `BoundedOrder` and `val_top` in every arity, n : ℕ); annihilator 62; mem_hom_of_map_eq_zero 74; mem_hom_congr 92; valuedModule 114; val_coe 140; val_sub 144; mem_hom_iff 148; coe_le_coe 152; coe_infComap 158; coe_mapSup 162; relVal_coe 166; dist_coe 172; isUniformInducing_coe 176; rankModule 187; action 201.
- LogVolume.lean: Matrix.mulVec_surjective_fromBlocks_zero₂₁ 36; PPFormula.hom 79; mul_mem_hom 91; mem_mapSup_hom 98; mem_hom_infComap 119; LogVolume 151; PPFormula.logVolume 181; vol_le_of_ker_mul_le_ker 190; eq_of_ker 207; of_isEmpty 215; logVolume_of_isEmpty 226; logVolume_le_logVolume_of_one_mem_hom 234; logVolume_mapSup_add_logVolume_infComap 266; premodule 284; lattice 307; mem_toSub_box_hom 310; lattice_mono 315; toSub_box 321; val_box 328; val_mapSup_box 336; exists_action 349, its uniqueness step 372–374.
- Sylvester.lean: Matrix.RespectsLabels 36 (column labels first, "θ k i ≠ 0 implies a i ≤ b k", the same as RealisationOfMatrixRankFunctionals §1.1); .one 40; .mul 50.
- ValuedLattice/Basic.lean: DenseRange.exists_continuous_extension 48.
- Subbundle.lean: familyPremodule 76 (a calculus that is not strict); GenericFibre 100 (its completion).

## Dependency check

`tauceti-roadmap … gate --candidate packages/DimensionModulesAndDefinableSubspacesPartII/design/README.md --only DimensionModulesAndDefinableSubspacesPartII --order merge-order/ORDER.txt --content …`:

```
candidate: DimensionModulesAndDefinableSubspacesPartII is not in the merge order yet; checked as if placed after RealisationOfMatrixRankFunctionals (the intake inserts it when its design is accepted)
depcheck: 52 roadmaps, 181 edges, 0 problem(s)
```

Exit status 0; no UPWARD or CYCLE line. "Not in the merge order" is expected at the design stage. The base is not in the merge order either; the intake places this roadmap after it.

`tauceti-roadmap … gate --sections packages/DimensionModulesAndDefinableSubspacesPartII/design/README.md --name DimensionModulesAndDefinableSubspacesPartII --content …` reports 61 lines, all of one kind:

```
UNRESOLVED: TauCetiRoadmap/DimensionModulesAndDefinableSubspacesPartII/README.md:<line>: <Supplier> §<id>: no roadmap has that name
sections: 61 finding(s) against d3f372b5ba23 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The suppliers named are DimensionModulesAndDefinableSubspaces (the board-design base), ContinuousRankLatticesAndFiltrations, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces (open pull requests): none is on content main, so the check cannot find them. No README edit clears these lines without hiding a prerequisite. To show that the README is otherwise clean, the check was run on a scratch clone of content main (d3f372b) with the heads of the three open suppliers, the base design README and this README written in:

```
check_sections: TauCetiRoadmap/DimensionModulesAndDefinableSubspacesPartII: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors.
```

On the same tree, the content repository's `gen_umbrella` reader reads 259 references from the README: 44 own and 215 to suppliers, none unresolved. Every own edge on a *Needs:* line points to an earlier section, and no base id is read as this roadmap's.

Other checks run locally with the worker's own functions:

- `lanes.design.validate_plan`: [].
- `design_summary`: 5 layers, 21 targets, 56 tests, 0 gaps.
- `gates.scan_process_residue`, `scan_latex`, `scan_pr_numbers`, `scan_private_paths`, `scan_layer_ids`, `scan_target_ids`: 0 each.
- `depgraph.sign_problems`, with the supplier heads and the base design README: [].
- `board.file_problems` on the deliverables: [].
- `gates.manifest_text_problems`: [].
- `sources check` on the manifest: 0 problems.

## Untrusted text

I read the brief's inputs: the triage brief and report, the full filed issue text saved by the triage job, the base design (README, plan and report) from its job branch, the three supplier READMEs at their heads, and the LSABC26 extractions. Nothing in them asked for an action outside this job. The source repository's own description of its checks is recorded as data in the manifest's version note.
