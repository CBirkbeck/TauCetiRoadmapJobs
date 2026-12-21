Verdict: design
Name: SymplecticContactAndFloerTopologyDictionary
Base: none
Owner: none

## Scope

This is a dictionary roadmap, filed as board issue #41461. It states definitions, and with each
definition the sanity checks that test it. It states no research theorem. It covers three strands:

- symplectic capacities and ellipsoid embeddings;
- Legendrian links in the standard contact ℝ³ and their exact Lagrangian fillings;
- monopole Floer homology and the Seiberg–Witten Floer homotopy type of three-manifolds.

**Why a design.** No open target or design covers any of the three strands, and no roadmap on main or
in an open pull request owns their definitions; the report gives the searches. The roadmap is not a
Part II: it extends no single base roadmap. It cites a dozen roadmaps (DGFloer, HeegaardFloer,
ContactGeometry, WrappedFukayaCategoriesDictionary, SeibergWittenTheory, SpinGeometry, …) for
their sections and adds new subject matter beside them. The name is the filed one; no folder,
package or pull request uses it.

**The filed list is corrected in two ways.**

- Five of the 25 filed definitions are owned elsewhere. The filed claim that "no roadmap on main or
  in an open pull request states them" is wrong for these five. They are cited by section, not
  restated (D1).
- The filed Needs lines name notions no roadmap states: symplectic embeddings and the capacity axioms,
  Legendrian links and Reeb chords, augmentations, exact Lagrangian fillings, the gauge group,
  rational homology spheres, the equivariant Conley index and the equivariant suspension category.
  The filed rule "No gaps" requires a section for each, so each gets one here. Three filed Needs
  lines name roadmaps that do not exist ("SymplecticCapacitiesAndEmbeddings", "MonopoleFloerHomology
  (proposed)", "DifferentialGeometry (symplectic volume)"). They become this roadmap's own sections
  or Mathlib's volume.

**Owned here** (layer, section, filed entry; *new* marks a section the filing only needed):

- Layer 1, symplectic capacities and ellipsoid embeddings:
  - §1.1 model domains, symplectic embeddings and capacities (*new*);
  - §1.2 Gromov width;
  - §1.3 cylindrical capacity;
  - §1.4 Hofer–Zehnder capacity;
  - §1.5 generalized closed characteristics and the Ekeland–Hofer–Zehnder capacity;
  - §1.6 the circle cohomological index (*new*) and the Ekeland–Hofer capacities;
  - §1.7 ellipsoid embedding function;
  - §1.8 full filling;
  - §1.9 infinite staircase;
  - §1.10 stabilized ellipsoid embedding function.
- Layer 2, Legendrian links in the standard contact ℝ³ and their fillings:
  - §2.1 Legendrian links, their projections, Reeb chords and classical invariants (*new*);
  - §2.2 Maslov potentials;
  - §2.3 the Chekanov–Eliashberg algebra (filed "Legendrian contact differential graded algebra");
  - §2.4 augmentations and the augmentation variety (*new*);
  - §2.5 exact Lagrangian cobordisms and fillings (*new*);
  - §2.6 L-compressing disks and Lagrangian disk surgery;
  - §2.7 merodromy of a framed rank-one local system.
- Layer 3, monopole Floer homology of three-manifolds:
  - §3.1 three-dimensional Seiberg–Witten configurations and the gauge group (gauge group *new*);
  - §3.2 the Chern–Simons–Dirac functional and the global Coulomb slice;
  - §3.3 blown-up configuration space;
  - §3.4 the blown-up gradient, perturbations and the types of critical points (*new*: split out
    of the filed chain complex, since the moduli spaces need it first);
  - §3.5 moduli spaces of Seiberg–Witten trajectories;
  - §3.6 monopole Floer chain complexes;
  - §3.7 monopole Floer homology;
  - §3.8 rational homology 3-spheres (*new*);
  - §3.9 the equivariant Conley index (*new*);
  - §3.10 equivariant graded suspension categories (*new*);
  - §3.11 the Seiberg–Witten Floer homotopy type.

**Cited, not restated** (D1). These five filed entries are owned elsewhere:

- Relative first Chern number: EmbeddedContactHomologyDictionary §3.1, for contact three-manifolds,
  mapping tori and stable Hamiltonian structures, and §3.4 for cobordisms. That roadmap is an open
  pull request (#6433) and comes before this one in the merge order.
- Liouville manifold: WrappedFukayaCategoriesDictionary §1.1 for finite type
  (`TauCeti.IsLiouvilleCompletion`), and §3.1 for open Liouville sectors, including `T*M` for
  noncompact `M`. The filed "complete Liouville field, possibly of infinite type" is wider. No
  section here needs it; if a consumer does, it is a planned addition to that roadmap.
- Pseudoholomorphic polygon: FukayaTheory FK2.1–FK2.2 (associahedra, strip-like ends, the CR
  section) and WrappedFukayaCategoriesDictionary §6.2 (Floer data for stopped sectors).
- Lagrangian brane: WrappedFukayaCategoriesDictionary §6.1 with §§5.1–5.2, and FukayaTheory FK1.1
  for the compact case.
- Lagrangian Floer cochain complex: WrappedFukayaCategoriesDictionary §§6.2, 6.4 and 6.5,
  HeegaardFloer §5.2, and FukayaTheory FK4.

Six filed papers use only these five entries: the two Ganatra–Pardon–Shende papers, Kartal,
Cristofaro-Gardiner–Humilière–Seyfaddini, and Colin–Ghiggini–Honda II and III. They are consumers of
the owning roadmaps, and this roadmap does not cite them.

**Not in scope.**

- Computations of capacities, beyond checks that follow from the definitions.
- McDuff's ellipsoid embedding theorem and ECH capacities (EmbeddedContactHomologyDictionary §8.1).
- Nonsqueezing, which is HeegaardFloer §4.6f.
- Invariance of the Chekanov–Eliashberg algebra, and the existence of fillings.
- Microlocal sheaf categories (WrappedFukayaCategoriesDictionary), four-dimensional
  Seiberg–Witten theory (SeibergWittenTheory), and higher-dimensional contact homology
  (SymplecticFieldTheory).
- Compactness, gluing and invariance in monopole Floer theory, and its isomorphisms with ECH and
  Heegaard Floer homology.
- Seiberg–Witten Floer homotopy types of manifolds with `b₁ > 0`.

**Decisions.**

- **D1. One place per notion.** The five entries above are cited. Where a supplier states a
  narrower form, the section here states the general one and says which supplier holds the narrow
  case.
- **D2. Capacities.** Both kinds are stated:
  - *intrinsic* capacities, on classes of `2n`-dimensional symplectic manifolds with all symplectic
    embeddings;
  - *relative* capacities, on subsets of `ℂⁿ`, monotone only under inclusions composed with
    symplectomorphisms of `ℂⁿ` (ABE25 §1).

  The normalization is by area, `c(B(1)) = c(Z(1)) = π` (ABE25, HKO26). CHLS07 normalizes by
  `c(B(1)) = 1`, and §1.1 records the conversion.
- **D3. Closed characteristics** on convex bodies are absolutely continuous loops. AAO14
  Definition 2.6 uses piecewise smooth loops, which are a special case; §1.5 records this as a check.
- **D4. Infinite staircase** is CGHMP Definition 1.2: infinitely many non-smooth points. The filed
  form, alternating up-sloping and horizontal pieces accumulating at one point, is a named special
  case with its own corners.
- **D5. Maslov potentials** are ℤ-valued on the front minus cusps and base points (EN18 §3.1, links
  paragraph). The filed `ℤ/2r`-valued potential without base points is the reduction, and §2.2
  relates the two. The Chekanov–Eliashberg algebra is defined combinatorially over
  `ℤ[t_1^{±1}, …, t_m^{±1}]`. The count of holomorphic disks is a cited comparison, not the
  definition.
- **D6. Fillings and surgery.** Exact Lagrangian cobordisms live in exact symplectic cobordisms
  with symplectization ends (EHK16 Definition 1.1), and a filling is a cobordism to ∅. Disk surgery
  applies to every embedded exact Lagrangian surface in a symplectic four-manifold. PT20 treats
  tori only; CG24 treats `(ℝ⁴, λ_st)`.
- **D7. Merodromy** is a topological notion: a homomorphism from relative homology
  `H₁(L ∖ T, ∂L ∖ T)` to `k^×`, defined by a rank-one local system on a surface with flat
  trivializations on the boundary arcs (CW Definition 4.10). The filed form uses `H₁(L, T)` with
  framings at the points of `T`. It is the same notion once one point is chosen on each arc, but
  there its `T` plays the role of CW's chosen points, not of CW's marked points. §2.7 states CW's
  form and the translation as a check. The identification of sheaf moduli with local systems is
  cited from CW §4.5 and STZ19.
- **D8. Monopole Floer homology** is stated for every closed oriented three-manifold and every
  Spinᶜ structure. Coefficients are ℤ, through orientation lines, or 𝔽₂. The Morse–Bott version of
  Lin18 Definition 4.2.1 is included, because KLMM26 §6.1 uses it.
- **D9. The Conley index** is stated for flows of a compact Lie group `G` on locally compact
  `G`-spaces. The suspension category is stated for `G = S¹` (Man03 §6), with its `Pin(2)` analogue
  (Man16 §2) and its `S¹ × ℤ/p` analogue (KPT26 §3). The Seiberg–Witten Floer homotopy type is
  stated only for rational homology spheres.

## Final targets

**Conventions.**

- `ℂⁿ = ℝ²ⁿ` carries `ω₀ = Σ dx_j ∧ dy_j = Im⟨·,·⟩`, as in HeegaardFloer §4.6f.
- The volume of a `2n`-dimensional symplectic manifold is `∫ ωⁿ/n!`.
- `B²ⁿ(r)` is the open ball, `Z²ⁿ(r) = B²(r) × ℂⁿ⁻¹` the cylinder, and `E(a_1, …, a_n) =
  {Σ_j π|z_j|²/a_j < 1}` the ellipsoid.
- Capacities are measured in units of area, so `B²ⁿ(r) = E(πr², …, πr²)`.
- MS12 uses closed ellipsoids and the radius convention; §1.7 records the translation.
- Each section below has a Needs line, so that a consumer can cite it alone. A check that rests on a
  cited theorem says so.

**Layer 1: symplectic capacities and ellipsoid embeddings.**

- **1.1 Model domains, symplectic embeddings and capacities.**
  - Definition. A *symplectic embedding* `(M, ω) ↪ (M′, ω′)` between manifolds of equal dimension is
    a smooth embedding `φ` with `φ*ω′ = ω`. For a subset `A ⊂ ℂⁿ` that is not open, an embedding of
    `A` is the restriction of one defined on an open neighbourhood.
  - Definition. A *symplectic capacity* on a class `𝒞` of `2n`-dimensional symplectic manifolds,
    closed under `ω ↦ λω` for `λ > 0`, is a map `c : 𝒞 → [0, ∞]` that satisfies:
    - monotonicity under symplectic embeddings;
    - conformality, `c(M, λω) = λ c(M, ω)`;
    - nontriviality, `0 < c(B(1))` and `c(Z(1)) < ∞`.

    It is *normalized* if `c(B(1)) = c(Z(1)) = π`. A *relative capacity* on subsets of `ℂⁿ` requires
    monotonicity only along `A ⊂ ψ(A′)`, for `ψ` a symplectomorphism of `ℂⁿ`.
  - Locator: CHLS07 §2.1, which normalizes by `c(B) = 1`; ABE25 §1, for the area normalization and
    the relative kind; HKO26 Definition 1.1.
  - Needs: HeegaardFloer §4.1; Mathlib `EuclideanSpace ℂ (Fin n)` and `MeasureTheory.volume`;
    Tau Ceti `TauCeti.SmoothTwoForm` and its pullback.
  - Checks.
    - `E(a) ⊂ E(a′)` when `a_j ≤ a′_j` for every `j`.
    - `vol E(a_1, …, a_n) = a_1⋯a_n/n!`, so `vol B⁴(r) = (πr²)²/2`.
    - `z ↦ √λ z` maps `(A, λω₀)` symplectically onto `(√λ A, ω₀)`. Hence on subsets of `ℂⁿ`
      conformality reads `c(√λ A) = λ c(A)`.
    - Unitary maps, coordinate permutations among them, are symplectomorphisms of `ℂⁿ`.
    - A CHLS07-normalized capacity times π is area-normalized.
- **1.2 Gromov width.**
  - Definition. `w(M, ω) = sup{πr² : B²ⁿ(r) ↪ (M, ω)}`. The relative form on `A ⊂ ℂⁿ` uses
    embeddings `ψ|_{B(r)}` with `ψ` a symplectomorphism of `ℂⁿ` and `ψ(B(r)) ⊂ A`.
  - That `w` is a normalized capacity is nonsqueezing, HeegaardFloer §4.6f. It is cited, not
    checked.
  - Locator: CHLS07 §2.2 (the Gromov radius, in units of `r²`); ABE25 §1.
  - Needs: §1.1.
  - Checks.
    - `w` is monotone and conformal.
    - `w(B²(r)) = πr²` in dimension two, by inclusion and by area.
    - `w(B(r)) ≥ πr²` and `w(Z(r)) ≥ πr²`.
    - `w ≤ c` for every normalized capacity `c`, by monotonicity, conformality and normalization.
- **1.3 Cylindrical capacity.**
  - Definition. `c_Z(M) = inf{πr² : M ↪ Z²ⁿ(r)}`, with the relative form on `ℂⁿ` as in §1.2.
  - Locator: CHLS07 §2.1; ABE25 §1.
  - Needs: §1.1.
  - Checks.
    - `c_Z(Z(r)) ≤ πr²` and `c_Z(B(r)) ≤ πr²`.
    - A polydisc `Π_j B²(r_j)` has `c_Z ≤ π min_j r_j²`, by a coordinate permutation.
    - `c ≤ c_Z` for every normalized capacity `c`, by the same three axioms.
    - `c_Z(B²(r)) = πr²` in dimension two, by area.
- **1.4 Hofer–Zehnder capacity.**
  - Definition. A smooth `H` on `(M, ω)` is *HZ-admissible* if three conditions hold:
    - it is Hofer–Zehnder normalized for `M` (`TauCeti.IsHZNormalized`);
    - it attains its maximum on a nonempty open set;
    - the flow of `X_H` has no nonconstant periodic orbit of period in `(0, 1]`.
  - Then `c_HZ(M) = sup{max H : H HZ-admissible}`.
  - This is Tau Ceti's `TauCeti.SmoothTwoForm.contractibleHZCapacity` without the clause "contractible
    in `W`". The roadmap states it beside that declaration and does not replace it.
  - Locator: HZ94 Chapter 3 (uncertified); CHLS07 §2.3.2. CHLS07 uses a different class, the
    "simple" Hamiltonians: they vanish near `∂M` and have only the critical values 0 and `max H`.
    The section fixes HZ94's class, which matches Tau Ceti's normalization, and records CHLS07's
    class as a variant. Whether the two suprema agree is not claimed.
  - Needs: DGFloer §§6.0–6.1; DGFloer §6.5 for comparison; HamiltonianReduction §R1a.4;
    Tau Ceti `TauCeti.SmoothTwoForm.hamiltonianVectorField`.
  - Checks.
    - A radial `H = f(π|z|²)` on `B²(r)` with `|f′| < 1` is admissible, so `c_HZ(B²(r)) ≥ πr²`.
    - `c_HZ` is monotone, and conformal by rescaling `H` and time.
    - `c_HZ ≤ contractibleHZCapacity` on every manifold.
    - On the annulus `{1 < |z| < 2}` the contractible capacity is infinite
      (`TauCeti.SmoothTwoForm.contractibleHZCapacity_annulus_eq_top`). `c_HZ` of the annulus is at
      most `c_HZ` of the disc of radius 2, and that value, `4π`, is a cited theorem.
- **1.5 Generalized closed characteristics and the Ekeland–Hofer–Zehnder capacity.**
  - Definition. Let `K ⊂ ℝ²ⁿ` be a convex body: compact, convex, with nonempty interior. A
    *generalized closed characteristic* on `∂K` is an absolutely continuous `T`-periodic loop
    `γ ⊂ ∂K` with `γ̇(t) ∈ J N_K(γ(t))` for almost every `t`, where `N_K` is the normal cone. Its
    action is `½ ∫ ⟨−Jγ̇, γ⟩ dt`.
  - Definition. `c_EHZ(K)` is the minimal positive action of a generalized closed characteristic on
    `∂K`. That the minimum is attained, and the comparisons with `c_HZ` and the first Ekeland–Hofer
    capacity, are cited theorems (AAO08 Theorem 1.3).
  - Locator: AAO14 §2.3, Definition 2.6 and Proposition 2.7; AAO08 §1.3 and (1.3.1); HK19
    §§2.1–2.3.
  - Needs: §1.4; DGFloer §6.1 (action) and §6.4 (closed characteristics on hypersurfaces);
    ConvexAnalysisAndDuality §3.7 (normal cones).
  - Checks.
    - When `∂K` is smooth, `N_K` is the normal ray, and the definition reduces to closed
      characteristics as in DGFloer §6.4.
    - A piecewise smooth loop as in AAO14 Definition 2.6 is absolutely continuous.
    - The Hopf circles on `∂B(r)` have action `πr²`.
    - On `∂E(a)` the circles in the coordinate planes have actions `m a_j`. For a nonresonant `a`
      these are all closed characteristics, so `c_EHZ(E(a)) = min_j a_j`.
    - `c_EHZ(λK) = λ² c_EHZ(K)`.
    - `c_EHZ` is invariant under translations, since a closed loop gives `∫ γ̇ = 0`, and under
      linear symplectic maps.
- **1.6 The circle cohomological index and the Ekeland–Hofer capacities.**
  - Definition. Let `X` be a paracompact `S¹`-space without fixed points. Its *Fadell–Rabinowitz
    index* is the supremum of the `k` with `u^{k−1} ≠ 0` in `H*(X ×_{S¹} ES¹; ℚ)`, where `u` is the
    pullback of the generator of `H²(BS¹; ℚ)`; the index of ∅ is 0.
  - Definition. `E = H^{1/2}(S¹, ℝ²ⁿ) = E⁻ ⊕ E⁰ ⊕ E⁺`, with the shift action of `S¹`.
  - Definition. For a Hamiltonian `H` in Ekeland–Hofer's class:
    - `H ≥ 0` and time independent;
    - `H` vanishes on an open set;
    - `H = a|z|²` near infinity, with `a > π` and `a ∉ ℕπ`.

    Set `c_{H,k} = inf sup_ξ A_H` over `S¹`-invariant `ξ ⊂ E` of index at least `k`. For bounded
    `U`, `c_k(U) = inf{c_{H,k} : H = 0 near Ū}`; for unbounded `U`, `c_k(U)` is the supremum over
    bounded subsets.
  - Definition. `N_k(a)` is the `k`-th term of the nondecreasing rearrangement, with repetitions, of
    `{m a_j : m ≥ 1, 1 ≤ j ≤ n}`. That `c_k(E(a)) = N_k(a)` is a cited theorem (EH90 Proposition
    4). So is the agreement with the Gutt–Hutchings capacities on ellipsoids (GH18 Theorem 1.1 and
    Example 1.8).
  - Locator: CHLS07 §2.3.1 for the definition and the values on `B` and `Z`; EH90 Propositions 4
    and 5 (uncertified); FR78 for the index (uncertified).
  - Needs: §1.5; DGFloer §6.1; GeneralizedCohomology §5.7 (Borel cochains for torus actions);
    Mathlib `AddCircle`, `fourierCoeff`.
  - Checks.
    - `c_k ≤ c_{k+1}`.
    - `c_k` is monotone in `U` and satisfies `c_k(λU) = λ² c_k(U)`.
    - The index of the free orbit `S¹` is 1, and that of the unit sphere of `ℂᵏ`, with the diagonal
      action, is `k`.
    - `N_k(1, 2)` runs 1, 2, 2, 3, 4, 4, ….
    - `N_k(πr², …, πr²) = ⌈k/n⌉ πr²`, which matches CHLS07's value on the ball.
- **1.7 Ellipsoid embedding function.**
  - Definition. For a symplectic four-manifold `(X, ω)` of finite volume and `x ≥ 1`,
    `c_X(x) = inf{λ > 0 : E(1, x) ↪ (X, λω)}`.
  - Locator: MSi25 §1.2, (1.2.3); MS12 §1.1, (1.1) and Lemma 1.1.1, in the radius convention with
    closed ellipsoids.
  - Needs: §§1.1–1.2; Mathlib `MeasureTheory.volume`.
  - Checks.
    - Volume bound: `c_X(x) ≥ √(x/(2 vol X))`.
    - `c_X` is nondecreasing.
    - `c_X(1) = 1/w(X)`.
    - For the ball `X = E(1, 1)`, `c_X(x) ≤ x`, and `c_X(1) = 1` equals the volume bound.
    - The translation between MS12's `c(a)` and `c_{B⁴(1)}` holds.
- **1.8 Full filling.**
  - Definition. A domain `D` *fully fills* a finite-volume `M` if rescalings of `D` embed into `M`
    with volumes arbitrarily close to `vol M`. For a packing, `D` is a disjoint union of balls.
  - Locator: MSi25 Theorem A and §1.2.
  - Needs: §1.7.
  - Checks.
    - Every domain fully fills itself.
    - `E(1, x)` fully fills `X` iff `c_X(x) = √(x/(2 vol X))`.
    - Full filling is invariant under `ω ↦ sω`.
- **1.9 Infinite staircase.**
  - Definition. `c_X` *has an infinite staircase* if its graph has infinitely many non-smooth points.
  - Definition. A *staircase-shaped* one is the filed form:
    - on a bounded interval, `c_X` is piecewise linear with pieces alternating between up-sloping
      and horizontal;
    - its corners accumulate at a single point, called `a_acc`;
    - it has *outer* and *inner* corners.
  - Locator: CGHMP (1.1) and Definition 1.2; MSi25 §1.2.
  - Needs: §§1.7–1.8.
  - Checks.
    - A staircase-shaped `c_X` has an infinite staircase.
    - A function with finitely many corners on bounded intervals has none.
    - On `[1, 2)`, alternating slope-one and horizontal pieces on `[2 − 2^{−k}, 2 − 2^{−k−1}]` give
      a staircase-shaped function with `a_acc = 2`.
- **1.10 Stabilized ellipsoid embedding function.**
  - Definition. For `N ≥ 0`, `c_{X×ℂ^N}(x) = inf{λ : E(1, x) × ℂ^N ↪ (X × ℂ^N, λω ⊕ ω₀)}`. The
    case `N = 0` is §1.7.
  - Locator: MSi25 (1.3.1); CGHM18 §1.1.
  - Needs: §1.7.
  - Checks.
    - `c_{X×ℂ^N}` is nondecreasing.
    - `c_{X×ℂ^N} ≤ c_X`, by taking the product with the identity.
    - For `X = B⁴(1)`, `c_{X×ℂ^N}(x) ≤ x`.
    - Replacing `ω` by `μω` divides the function by `μ`, since `(ℂ^N, μω₀) ≅ (ℂ^N, ω₀)`.

**Layer 2: Legendrian links in `(ℝ³, ξ_st)` and their fillings.** Here `ξ_st = ker(dz − y dx)`,
which is `J¹ℝ` in ContactGeometry §5.3.

- **2.1 Legendrian links.**
  - Definition. A *Legendrian link* is a compact Legendrian one-dimensional submanifold. It has
    two projections:
    - the front projection, to the `xz`-plane;
    - the Lagrangian projection, to the `xy`-plane.

    The definition also covers:
    - Reeb chords, which are the double points of the Lagrangian projection;
    - chord genericity;
    - the rotation number of an oriented component;
    - the Thurston–Bennequin number.
  - Locator: EN18 §§2.1–2.2.
  - Needs: ContactGeometry §5.3; Mathlib's winding number tools.
  - Checks.
    - The standard unknot has one Reeb chord, `tb = −1` and `rot = 0`.
    - `tb` equals the writhe minus half the number of cusps in the front.
    - Reversing the orientation negates `rot`.
- **2.2 Maslov potentials.**
  - Definition. A Maslov potential is a ℤ-valued function on the front minus its cusps and base
    points. It is locally constant there, and at each cusp it is one larger on the upper strand.
    The degree of a chord is the difference of potentials, shifted by the fixed convention. The
    filed form without base points is `ℤ/2r`-valued, where `r` is the gcd of the rotation numbers.
  - Locator: EN18 §3.1, links paragraph; Ng03 §§2.1–2.2.
  - Needs: §2.1.
  - Checks.
    - On the standard unknot the potential is `1` on the upper strand and `0` on the lower one, up
      to a constant.
    - Around a component the potential changes by `2 rot`. So a base-point-free ℤ-valued potential
      exists iff `rot = 0`, and reducing the base-pointed one mod `2r` gives the filed form.
    - Two potentials of a knot differ by a constant.
- **2.3 The Chekanov–Eliashberg algebra.**
  - Definition. Fix a chord-generic `Λ`, base points `t_1, …, t_m` with at least one per component,
    and a Maslov potential. The algebra is the unital free associative graded algebra over
    `ℤ[t_i^{±1}]` on the Reeb chords.
  - Definition. On a chord `a`, `∂a` is the signed sum, over admissible immersed polygons in the
    Lagrangian projection with positive corner `a`, of base-point monomials times the words of
    negative corners. `∂` extends by the graded Leibniz rule.
  - That `∂² = 0` and that `∂` has degree −1 are cited (EN18 Theorem 3.8; ENS02 Theorem 3.7). So is
    invariance.
  - Locator: EN18 §§3.1 and 3.3; ENS02 §§3.1–3.2; Ng03 §2.5 (fronts of links); Che02, the ℤ/2
    origin (uncertified).
  - Needs: §2.2; Mathlib `FreeAlgebra` and `LaurentPolynomial`; DGAInfinity §1.1; comparison with
    SymplecticFieldTheory §0.3.
  - Checks.
    - The unknot has one generator `a` of degree 1, with `∂a = 1 + t` up to the convention's signs.
    - `t ↦ 1` and reduction mod 2 give Chekanov's ℤ/2 algebra.
- **2.4 Augmentations and the augmentation variety.**
  - Definition. For a field `k`, an augmentation is a graded DGA map to `k` with `ε(t_i) ∈ k^×`.
    The *augmentation variety* is the affine variety of these maps, cut out by `ε ∘ ∂ = 0` on the
    chords.
  - Locator: EN18 §4.1.
  - Needs: §2.3; Tau Ceti `TauCeti.DGAlgAugmentation`; comparison with SymplecticFieldTheory §6.1.
  - Checks.
    - Over 𝔽₂ the standard unknot has exactly one augmentation.
    - Over a field of characteristic other than 2, `ε(t) = −1` for the convention `∂a = 1 + t`.
- **2.5 Exact Lagrangian cobordisms and fillings.**
  - Definition. An *exact Lagrangian cobordism* from `Λ₊` to `Λ₋` is an exact Lagrangian `L` in an
    exact symplectic `(X, β)` whose ends agree with those of the symplectization `(ℝ × ℝ³, e^t α₀)`.
    It must satisfy:
    - `L` is cylindrical over `Λ±` outside a compact set;
    - a primitive of `β|_L` is constant on each end;
    - `L` is compact after the ends are removed.

    A *filling* is a cobordism to ∅.
  - Locator: EHK16 Definition 1.1; EN18 §6.3.
  - Needs: §2.1; ContactGeometry §4.1; CotangentLagrangian §2.2; WrappedFukayaCategoriesDictionary
    §1.2 (cylindrical objects, comparison).
  - Checks.
    - The trivial cylinder `ℝ × Λ` is a cobordism from `Λ` to `Λ`.
    - Concatenation of cobordisms is a cobordism.
    - The Lagrangian disk bounded by the standard unknot is a filling.
- **2.6 L-compressing disks and Lagrangian disk surgery.**
  - Definition. An *L-compressing disk* for an embedded exact Lagrangian surface `L` is an embedded
    Lagrangian disk `D` with these properties:
    - `D` meets `L` cleanly along `∂D`;
    - the interior of `D` avoids `L`;
    - the framing condition of CG24 Definition 4.1 holds.
  - Definition. The surgery `μ_D(L)` replaces a collar of `∂D` in `L` by the other annulus of the
    standard local model. Its well-definedness up to compactly supported Hamiltonian isotopy is
    cited.
  - Locator: CG24 Definition 4.1 and §4.4; PT20 Definition 4.10, §4.5 and Lemma 4.17, the torus
    case.
  - Needs: §2.5; CotangentLagrangian §4.7; HamiltonianReduction §§R1a.1 and R1a.4.
  - Checks.
    - `μ_D(L)` agrees with `L` outside a neighbourhood of `D`. So a filling stays a filling of the
      same link.
    - `μ_D(L)` is diffeomorphic to `L`.
- **2.7 Merodromy.**
  - Definition. Let `L` be a compact oriented surface and `T ⊂ ∂L` finite, meeting every boundary
    component. Let `Φ` be a rank-one local system of `k`-lines, with a flat nonvanishing section on
    each component of `∂L ∖ T`.
  - Definition. For an oriented arc `η` from `s` to `t` in `∂L ∖ T`, the merodromy `A_η ∈ k^×` is
    the ratio of the parallel transport of the section at `s` to the section at `t`. It extends to
    a homomorphism `H₁(L ∖ T, ∂L ∖ T; ℤ) → k^×`.
  - The identification of cluster `A`-coordinates with merodromies is cited, not stated.
  - Locator: CW §4.6.1 and Definition 4.10; CG24 §4.4; STZ19 §§2–3 for comparison only.
  - Needs: SmoothBundlesConnections B5.2 and B6.6; AlgebraicTopology Layer 2; ClusterAlgebras
    §§1.1–1.2 for the consumers' use.
  - Checks.
    - On closed cycles the merodromy is the holonomy and does not depend on the sections.
    - Choosing one point on each arc of `∂L ∖ T` identifies `H₁(L ∖ T, ∂L ∖ T)` with the relative
      homology of `L` rel those points. Under this identification §2.7 becomes the filed form.
    - Rescaling the section on one arc by `c` multiplies `A_η` by `c^{±1}` for each end of `η` on
      that arc.
    - The merodromy is multiplicative under concatenation.

**Layer 3: monopole Floer homology.** Here `(Y, g)` is a closed oriented Riemannian three-manifold
with a Spinᶜ structure `s = (S, ρ)`, where `ρ : TY → End(S)` is Clifford multiplication on a rank-two
Hermitian bundle.

- **3.1 Configurations and the gauge group.**
  - Definition. A *Spinᶜ connection* is a unitary connection `B` on `S` compatible with `ρ` and the
    Levi-Civita connection. A configuration is a pair `(B, Ψ)`; it is reducible iff `Ψ = 0`. The
    configurations form an affine space over `iΩ¹(Y) × Γ(S)`.
  - Definition. The gauge group `Map(Y, S¹)` acts by `u·(B, Ψ) = (B − u⁻¹du, uΨ)`. Both are taken
    with Sobolev completions.
  - Locator: KMOS07 §2.1; LM18 §3.1.
  - Needs: SpinGeometry §§3.2–3.3 and §5.1; FourManifolds §4.1; SeibergWittenTheory §4.1 for the
    Sobolev conventions; the four-dimensional case is SeibergWittenTheory §§1.2–1.3.
  - Checks.
    - Two Spinᶜ connections differ by an element of `iΩ¹(Y)`.
    - Stabilizers are the constant circle at reducibles, and trivial elsewhere.
    - In temporal gauge, slices of a configuration on `ℝ × Y` are configurations on `Y`.
- **3.2 The Chern–Simons–Dirac functional and the global Coulomb slice.**
  - Definition. With reference `B₀`, `L(B, Ψ) = −⅛ ∫ (B^t − B₀^t) ∧ (F_{B^t} + F_{B₀^t}) + ½ ∫ ⟨D_B Ψ,
    Ψ⟩`.
  - Definition. On a rational homology sphere, take `B₀` flat and `B = B₀ + a`. On the global Coulomb
    slice `d*a = 0`, `L` becomes `½(∫ ⟨φ, D_a φ⟩ − ∫ a ∧ da)`.
  - Locator: KMOS07 §4.2; LM18 §3.2 (Coulomb slice) and §3.3 (CSD and its gradient).
  - Needs: §3.1; SpinGeometry §6.1 (Dirac operators); SeibergWittenTheory §1.4 (curvature
    normalization).
  - Checks.
    - `L(B₀, 0) = 0`.
    - Changing `B₀` changes `L` by a constant.
    - Since `B^t = B₀^t + 2a`, the two normalizations agree with factor 1.
    - A gauge transformation `u` changes `L` by `2π² ([u] ∪ c₁(s))[Y]`, so `L` is invariant when
      `c₁(s)` is torsion.
    - The `L²`-gradient is `(½ ∗F_{B^t} + ρ⁻¹(ΨΨ*)₀, D_B Ψ)`, which matches LM18 §3.3 for `B₀`
      flat.
- **3.3 Blown-up configuration space.**
  - Definition. Triples `(B, r, ψ)` with `r ≥ 0` and `‖ψ‖_{L²} = 1`. The blow-down map is
    `(B, rψ)`. The gauge action is free, and the quotient `B^σ` is a Hilbert manifold with boundary
    `{r = 0}`.
  - Locator: KMOS07 §4.1; LM18 §4.1.
  - Needs: §3.1; comparison with SeibergWittenTheory §10.1, the four-dimensional parametrized
    blow-up.
  - Checks.
    - The blow-down is a bijection over the irreducibles.
    - Its fibre over a reducible is the unit sphere of spinors.
    - The boundary fibre of `B^σ` over a reducible is a projective space.
- **3.4 The blown-up gradient, perturbations and critical points.**
  - Definition. The vector field on `C^σ` lifting `grad L`.
  - Definition. Tame, very tame and admissible perturbations `L + f`. Lin18 Definition 4.2.1 gives
    the Morse–Bott admissible variant.
  - Definition. Critical points split into irreducibles `C^o`, boundary-stable reducibles `C^s` and
    boundary-unstable reducibles `C^u`.
  - Locator: KMOS07 §4.2; LM18 §§4.2–4.5; Lin18 Definition 4.2.1.
  - Needs: §§3.2–3.3.
  - Checks.
    - At a reducible, the boundary critical points are the eigenvectors of the perturbed Dirac
      operator.
    - Stability is the sign of the eigenvalue.
- **3.5 Moduli spaces of trajectories.**
  - Definition. `M(𝔞, 𝔟)` is the space of gauge classes of solutions on `ℝ × Y` of the perturbed
    blown-up equations, asymptotic to `𝔞` at `−∞` and to `𝔟` at `+∞`. It has:
    - the reduced space `M̆`;
    - boundary-obstructed trajectories (KMOS07 Definition 4.5);
    - the broken space `M̆⁺`.
  - Locator: KMOS07 §4.5; LM18 §4.6.
  - Needs: §3.4; HeegaardFloer §2.4.
  - Checks.
    - Translation acts freely on nonconstant trajectories.
    - Boundary trajectories over a reducible are flow lines of the Rayleigh quotient, from larger to
      smaller eigenvalue.
- **3.6 Monopole Floer chain complexes.**
  - Definition. `Č = C^o ⊕ C^s`, `Ĉ = C^o ⊕ C^u` and `C̄ = C^s ⊕ C^u`. They are free over ℤ through
    orientation lines, or over 𝔽₂.
  - Definition. Their differentials are given by KMOS07's matrices of counts of zero-dimensional
    `M̆`. The Morse–Bott version replaces critical points by critical submanifolds.
  - Locator: KMOS07 §4.7; Lin18 Definition 4.2.1; KLMM26 §6.1.
  - Needs: §3.5; HeegaardFloer §2.2 (determinant lines).
  - Checks.
    - With no irreducibles, `Č = C^s`, `Ĉ = C^u` and `C̄ = C^s ⊕ C^u`.
    - Over 𝔽₂ no orientation lines are needed.
- **3.7 Monopole Floer homology.**
  - Definition. `ȞM`, `ĤM` and `H̄M` are the homologies of `Č`, `Ĉ` and `C̄`, with the maps `i`, `j`
    and `p`. `HM_red` is the image of `j`.
  - `∂² = 0`, exactness and independence of choices are cited.
  - Locator: KMOS07 §4.7; LM18 §§4.7–4.8.
  - Needs: §3.6.
  - Checks.
    - `im j ≅ ȞM / im i` by exactness.
    - For `S³` with the round metric every critical point is reducible. `HM_red(S³) = 0` is a cited
      computation.
- **3.8 Rational homology 3-spheres.**
  - Definition. A closed oriented three-manifold with `H₁(Y; ℚ) = 0`.
  - Needs: AlgebraicTopology Layer 2 and §6.4.
  - Checks.
    - `S³` and the lens spaces qualify; `S¹ × S²` does not.
    - On a rational homology sphere every `c₁(s)` is torsion.
- **3.9 The equivariant Conley index.**
  - Definition. Let `G` be a compact Lie group and `φ` a `G`-flow on a locally compact `G`-space.
    For an isolated invariant set `S` with a `G`-invariant isolating neighbourhood, an index pair is
    `(N, L)`, and the index is the pointed `G`-homotopy type of `N/L`.
  - Independence of the pair is cited.
  - Locator: Man03 §5; LM18 §3.5.
  - Needs: Mathlib `Flow`; Tau Ceti `Flow.exitTime`, whose exit-time lemmas give index pairs.
  - Checks.
    - The index of the empty set is a point.
    - For a linear hyperbolic flow on a representation `V`, the index of `{0}` is the one-point
      compactification of the unstable subspace, as a pointed `G`-space.
- **3.10 Equivariant graded suspension categories.**
  - Definition. Objects are `(X, m, n)`: a pointed `S¹`-CW complex `X` with `m ∈ ℤ` and `n ∈ ℚ`.
    Morphisms are the colimit of `S¹`-maps after suspension by `ℝᵏ ⊕ ℂˡ`.
  - Definition. The analogues for `Pin(2)` and for `S¹ × ℤ/p`.
  - Locator: Man03 §6; Man16 §2; KPT26 §3.
  - Needs: §3.9; GeneralizedCohomology §2.4; comparison with RefinedTraceMethods §2.11 (finite
    groups only) and BauerFurutaInvariants §1.3 (cohomotopy, open pull request #7220).
  - Checks.
    - Desuspension by a trivial `E` is the same object as `Ω^E`.
    - `(X, m, n)` and `(X′, m′, n′)` have no morphisms unless `n − n′ ∈ ℤ`.
- **3.11 The Seiberg–Witten Floer homotopy type.**
  - Definition. For a rational homology sphere `Y`, `SWF(Y, s) = (Σ^{−V^0_λ} I^μ_λ, 0, n(Y, s, g))`
    in §3.10's category, where `I^μ_λ` is §3.9's index of the finite-dimensional approximation.
  - Definition. With spin structures, or with `ℤ/p` symmetry, the `Pin(2)` and `S¹ × ℤ/p` versions.
  - Independence is cited.
  - Locator: Man03 §1 and §§3–4; Man16 §3.4; KPT26 §3 and Definition 5.1; LM18 §3.5.
  - Needs: §§3.2, 3.8–3.10.
  - Checks.
    - `SWF(S³)` with the round metric is `S⁰`.
    - The `S¹`-fixed points of `I^μ_λ` form a sphere.

**Suggested.lean.** It holds the Layer 1 definitions over `EuclideanSpace ℂ (Fin n)` and Tau Ceti's
symplectic manifolds, together with §§2.1–2.4 and 2.7, and their short checks as `sorry`d
statements. The rest is a README target: the Ekeland–Hofer index needs Borel cohomology of subsets
of a Hilbert space, and Layer 3 needs gauge-theoretic carriers. These have no Lean carrier yet.

## Suppliers

All are by section; none is restated.

- HeegaardFloer: §2.2 (determinant lines), §2.4 (trajectory charts and Fredholm theory), §4.1
  (symplectic foundations), §4.6f (nonsqueezing) and §5.2 (comparison).
- DGFloer:
  - §6.0, Hamiltonian vector fields;
  - §6.1, flows, periodic orbits and the action;
  - §6.4, closed characteristics on hypersurfaces;
  - §6.5, almost existence and the π₁-sensitive capacities.
- SymplecticGeometry/HamiltonianReduction §§R1a.1 and R1a.4; SymplecticGeometry/CotangentLagrangian
  §§2.2 and 4.7; ConvexAnalysisAndDuality §3.7; SymplecticGeometry/ContactGeometry §§4.1 and 5.3.
- WrappedFukayaCategoriesDictionary §§1.1–1.2, 3.1, 5.1–5.2 and 6.1–6.5. These are the owners of
  four of the five cited entries.
- EmbeddedContactHomologyDictionary §§3.1 and 3.4 (open pull request #6433). It is the owner of the
  relative first Chern number, and it comes before this roadmap in the merge order.
- FukayaTheory FK1.1, FK2.1–FK2.2 and FK4.
- SymplecticFieldTheory §0.3 and §6.1, for comparison.
- DGAInfinity §1.1; ClusterAlgebras §§1.1–1.2; SmoothBundlesConnections B5.2 and B6.6;
  AlgebraicTopology Layer 2 and §6.4.
- SpinGeometry §§3.2–3.3, 5.1 and 6.1; FourManifolds §4.1; SeibergWittenTheory §§1.2–1.4, §4.1 and
  §10.1.
- GeneralizedCohomology §2.4 and §5.7.
- Compare only: CombinatorialHeegaardFloer §3.11 (Legendrian grid invariants); RefinedTraceMethods
  §2.11; BauerFurutaInvariants §1.3 (open pull request #7220).
- Tau Ceti:
  - `TauCeti.IsHZNormalized`, `TauCeti.SmoothTwoForm.contractibleHZCapacity` and
    `TauCeti.SmoothTwoForm.contractibleHZCapacity_annulus_eq_top`;
  - `TauCeti.SmoothTwoForm.hamiltonianVectorField`;
  - `TauCeti.IsLiouvilleDomain` and `TauCeti.IsLiouvilleCompletion`;
  - `TauCeti.DGAlgAugmentation`;
  - `Flow.exitTime`.
- Mathlib: `EuclideanSpace`, `MeasureTheory.volume`, `FreeAlgebra`, `LaurentPolynomial`,
  `AddCircle` and `fourierCoeff`, and `Flow`.

## Consumers

- Research roadmaps on symplectic capacities of convex domains and Viterbo's conjecture (HKO26,
  ABE25).
- Research roadmaps on infinite staircases (MSi25, CGHMP).
- Research roadmaps on cluster structures on fillings (CG24, CW).
- Research roadmaps on Dehn twists in dimension four (KLMM26, KPT26).
- EmbeddedContactHomologyDictionary §8.1, whose ECH capacities compare with Layer 1.
- DGFloer §6.5, whose capacities compare with §1.4.

## Sources

The sources are recorded in `packages/SymplecticContactAndFloerTopologyDictionary/sources.toml`.
There are 30 keys, all fetched through the sources service, and no text was requested.

- **Certified, from arXiv** (26): CHLS07, AAO08, AAO14, HK19, GH18, MS12, CGHMP, CGHM18, ABE25,
  MSi25, HKO26, EN18, ENS02, Ng03, EHK16, PT20, CG24, CW, STZ19, KMOS07, LM18, Lin18, Man03, Man16,
  KLMM26, KPT26.
  - The locators were checked in the extracted texts.
  - The theorem-level locators are Definition 1.1 (EHK16), Definition 1.2 (CGHMP), Definition 2.6
    (AAO14), Definition 4.1 (CG24), Definition 4.10 (CW), Definition 4.2.1 (Lin18) and Theorem 3.8
    (EN18).
- **Uncertified, paywalled** (4): HZ94, EH90, FR78 and Che02. They are cited by locator, without the
  text. EH90 Propositions 4 and 5 are confirmed by their citations in GH18 and ABE25.
- Six filed sources are not cited, because their definitions belong to the owning roadmaps:
  - the two Ganatra–Pardon–Shende papers;
  - Kartal;
  - Cristofaro-Gardiner–Humilière–Seyfaddini;
  - Colin–Ghiggini–Honda II and III.
- Two works have no legal copy, so they are not cited, and their content comes from open texts:
  - Kronheimer–Mrowka's monograph: the publisher's host is in no licence class. KMOS07 §§2 and 4,
    LM18 and Lin18 cover the definitions.
  - Salamon's Conley index paper: the host refused access. Man03 §5 and LM18 §3.5 cover it.

## Risks

- **The monopole layer is far above the library.** Layer 3 has no Lean carriers: no Sobolev gauge
  theory in three dimensions, no Hilbert-manifold blow-up and no equivariant stable category for
  `S¹`. It is a README target. Suggested.lean declares only what the pinned libraries express.
- **Uncertified definitions.**
  - EH90's minimax class uses a group of equivariant homeomorphisms, and CHLS07 §2.3.1 only
    abbreviates it. The precise class in §1.6 must come from EH90 by locator. FR78 is cited as a
    whole work.
  - If no open restatement exists, §1.6 states the CHLS07 form, flags the difference, and the
    design reports it.
  - The choice of cohomology in the index (Čech or singular Borel) is a design decision. The
    continuity property of the index needs Čech cohomology.
- **Convention clashes.**
  - Capacities are normalized to `π` (ABE25, HKO26) or to `1` (CHLS07).
  - Ellipsoids are open with area parameters (MSi25) or closed with radius parameters (MS12).
  - The sign of the Liouville form differs between WrappedFukayaCategoriesDictionary and
    ContactGeometry; ContactGeometry's example uses `dz − x dy`.
  - The signs of the algebra differ between EN18 and ENS02.
  - The Chern–Simons–Dirac functional has the KM and Manolescu normalizations.

  Each section fixes one convention and states the conversion as a check.
- **Two forms of two definitions.** The infinite staircase (D4) and the Maslov potential (D5) each
  have a general form and the filed one. The filed checks hold only for the filed forms, and the
  sections keep both.
- **Two readings of the marked points in merodromy.** The filed text frames the local system at
  the points of `T` and uses `H₁(L, T)`. CW Definition 4.10 frames it on the arcs of `Λ ∖ T` and
  uses `H₁(L ∖ T, Λ ∖ T)`. The two agree after one point is chosen on each arc, but the letter `T`
  names different sets, so each use must say which set it means. §2.7 follows CW and states the
  translation (D7).
- **Surgery sources.** The local model of disk surgery is written for tori in PT20 and for
  `(ℝ⁴, λ_st)` in CG24. The general surface case rests on the local model alone.
- **Checks resting on theorems.** These checks rest on cited theorems and are marked as such:
  - `c_HZ` of a disc;
  - `HM_red(S³) = 0`;
  - the Ekeland–Hofer values on balls;
  - the degree −1 of `∂`.
- **Dependency on an open pull request.** The relative first Chern number is cited from
  EmbeddedContactHomologyDictionary, an open pull request (#6433). If it changes its numbering, this
  roadmap's citations must follow.
