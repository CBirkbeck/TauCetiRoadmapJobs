# Roadmap: Langlands parameters and packets, a dictionary

**Summary.** Research papers on the local and global Langlands programme state their theorems
through a common vocabulary: L-parameters valued in the L-group, their relevance to an inner form,
rigidified inner twists, component groups, L-packets, enhancements normalized by a Whittaker datum,
tempered parameters, and local and global Arthur parameters. This roadmap defines these objects for
a connected reductive group G over a local field F, archimedean or not and of any characteristic,
each at the generality the papers use, and gives every definition the basic theorems and the Checks
that pin down its meaning. It constructs no correspondence and asserts no conjecture: an assignment
of parameters to representations, and an enhancement of it, are data subject to stated axioms.

Three statements carry the roadmap. First, for nonarchimedean F, Frobenius-semisimple Weil–Deligne
parameters (ρ, N) with `Ad(ρ(w)) N = ‖w‖ N` and the parameters of `W_F × SL₂(ℂ)` that are
algebraic on `SL₂(ℂ)` give the same set of Ĝ-conjugacy classes; for `GLₙ` this is Tau Ceti's
Weil–Deligne parameter with its Frobenius-semisimplicity predicate. Second, if Kaletha's profinite
group u is attached to a local field F of characteristic zero, then `H¹(Γ, u) = 0` and
`H²(Γ, u)` is `ℤ̂` for F nonarchimedean and `ℤ/2` for `F = ℝ`; this makes rigid inner twists
canonical, and Kaletha's duality pairs their classes with the components of the centre of the
dual of `G/Z`. Third, a parameter of `W_F` into the L-group is essentially tempered exactly when a
twist by a continuous cocycle with values in the centre of Ĝ makes it tempered.

The roadmap sits on four suppliers. ReductiveGroupsPartII provides the dual group and the L-group
over `ℤ`; ClassFieldTheory and Tau Ceti provide the Weil groups of all local fields with the
arithmetic Artin map; EndoscopicTransferAndUnitaryTraceComparison provides nonabelian Galois
cohomology, Tate–Nakayama for tori and Kottwitz's map; BunGAndNewtonStrata provides the Kottwitz set
`B(G)` of a nonarchimedean local field with its basic classes. LanglandsParameterStacks, which
studies moduli of parameters with ℓ-adic coefficients, is compared with, not restated.

Layer 0 fixes the Weil group, its norm and the complex L-group with its semisimple elements.
Layer 1 builds inner twists and their three rigidifications (pure, extended pure, rigid) with the
characters of the dual centre that they define. Layer 2 builds parabolic subgroups of the L-group
and relevance. Layer 3 defines L-parameters in both forms and the coefficient-general parameters.
Layer 4 defines centralizers, the four component groups and temperedness. Layer 5 defines Whittaker
data, local Langlands assignments, L-packets and enhancements. Layer 6 defines local Arthur
parameters and Layer 7 the formal global Arthur parameters of quasi-split classical groups.

## How to read the build

Layers are in build order; each section ends with a *Needs:* line naming exactly what its statement
and its proof route use. Layers 0, 2, 3 and 4 hold over every local field. In Layer 1 the pure and
extended pure inner twists hold over every local field and the rigid ones over local fields of
characteristic zero, which is Kaletha's setting. Layer 5 inherits the hypotheses of the
rigidification it uses. Layer 7 is global, over number fields. The proposed names of definitions
are written in prose; `Suggested.lean` will declare the few that the pinned libraries can state.

## Conventions

**Local fields and Weil groups.** F is a local field: `ℝ`, `ℂ`, or a nonarchimedean local field of
any characteristic, with residue field of cardinality q. `F^sep` is a separable closure,
`Γ = Γ_F = Gal(F^sep/F)`, and `W_F` the Weil group with its continuous map to `Γ_F`: Tau Ceti's
`TauCeti.ClassFieldTheory.WeilGroup` with `TauCeti.ClassFieldTheory.weilToAbsolute` for
nonarchimedean F, `TauCeti.ClassFieldTheory.WeilGroupReal` (the group `ℂˣ ∪ jℂˣ`) with its
quotient by `ℂˣ` for `ℝ`, and `TauCeti.ClassFieldTheory.WeilGroupComplex = ℂˣ` for `ℂ`. The degree
`TauCeti.ClassFieldTheory.weilDegree` gives arithmetic Frobenius lifts degree 1.

**The norm on `W_F`.** `‖w‖ = q^{deg w}` for nonarchimedean F; `‖w‖ = |N(w)|` on `W_ℝ`, where
`N : W_ℝ → ℝˣ` is the norm (`z ↦ |z|²`, `j ↦ −1`); `‖z‖ = |z|²` on `W_ℂ`. Thus
`‖Fr_arith‖ = q` and a geometric Frobenius has norm `q⁻¹`, as in Deligne, Gross–Reeder and Haines.
Tau Ceti's Artin map is arithmetic (`TauCeti.ClassFieldTheory.weilDegreeAbelianization_weilArtinMap`:
the degree of `Art(x)` is the normalized valuation of x), so `‖Art(x)‖ = |x|_F⁻¹`. Witness: for
`F = ℚ₃` and a uniformizer `ϖ = 3`, `‖Art(3)‖ = 3` while `|3|_F = 1/3`; the plausible wrong norm
`|Art⁻¹(w)|_F` gives `1/3` on arithmetic Frobenius and reverses every Weil–Deligne relation below.

**Characters of `W_F` and of `Fˣ`.** A continuous character χ of `Fˣ` corresponds to the character
`χ ∘ Art⁻¹` of `W_F` through Tau Ceti's `TauCeti.ClassFieldTheory.localWeilArtinEquiv`
(characteristic 0) or the norm isomorphism of `W_ℝ^ab` with `ℝˣ`. An unramified χ with
`χ(ϖ) = z` gives value `z` at arithmetic Frobenius; the geometric normalization of Haines §4 gives
`z⁻¹`.

**Dual group and L-group.** Ĝ is the pinned dual group of ReductiveGroupsPartII §RG2.5.1 over `ℤ`,
taken over `ℂ`, with the pinned Galois action `μ̂_G`; `Ĝ(ℂ)` carries Tau Ceti's point topology
(`TauCeti.PointTopology.instTopologicalSpaceWithConv`), a topological group by
`TauCeti.PointTopology.isTopologicalGroup`. The L-group is the Weil form
`ᴸG = Ĝ(ℂ) ⋊ W_F` of ReductiveGroupsPartII §RG2.5.2 (*l-group*, `WeilLGroup` there) with the product
topology, and `pr : ᴸG → W_F` its projection. For a finite Galois `K/F` through which `μ̂_G` factors,
`ᴸG_K = Ĝ ⋊ Gal(K/F)` is the finite form, an affine algebraic group over `ℂ` with identity
component Ĝ.

**Parameters.** `L_F = W_F × SL₂(ℂ)` for nonarchimedean F and `L_F = W_F` for archimedean F.
Write `d(w) = diag(‖w‖^{1/2}, ‖w‖^{−1/2}) ∈ SL₂(ℂ)` with positive square roots, and
`e = [[0,1],[0,0]]`. A parameter is identified with the 1-cocycle given by its Ĝ-coordinate
(the section equivalence of LanglandsParameterStacks §0.1). Conjugation is by `Ĝ(ℂ)` acting on the
first coordinate.

**Cocycles and twisting.** A 1-cocycle satisfies `z(στ) = z(σ) σ(z(τ))`; `b` and `g b σ(g)⁻¹` are
equivalent. An inner twist is an `F^sep`-isomorphism `ψ : G → G'` with `ψ⁻¹ ∘ σ(ψ)` inner for all
σ, and the twisted action on `G(F^sep)` by a cocycle z is `σ_z(g) = z(σ) σ(g) z(σ)⁻¹`.

**Representations.** For nonarchimedean F, `Irr(G(F))` is the set of isomorphism classes of
irreducible smooth complex representations (SmoothRepresentationsOfLocalGroups SR.0.4); for
archimedean F it is `IrrAdmissible(G)` of AutomorphicFormsOnReductiveGroups §2.4, the irreducible
Harish-Chandra modules.

**Characteristic.** Everything except §§1.6–1.8, the rigid part of §1.9, and the rigid cases of
§§4.1 and 5.3 holds in every characteristic. Rigid inner twists are Kaletha's and are defined over
local fields of characteristic zero.

## Layer 0: Weil groups, the norm and the complex L-group

The interface between the Weil groups of the library and the L-group, fixed once so that every later
sign is the same.

### 0.1 The Weil datum of a local field

Define the local Weil datum of F as the triple consisting of `W_F`, its continuous map to `Γ_F`
(for `ℝ` the quotient map `W_ℝ → W_ℝ/ℂˣ ≅ Gal(ℂ/ℝ)`, for `ℂ` the trivial map), and the norm
`‖·‖ : W_F → ℝ_{>0}` of the Conventions (Haines, §4, p. 9; Gross–Reeder, §2, p. 6).

- The norm is a continuous homomorphism; it is trivial on inertia for nonarchimedean F
  (`TauCeti.ClassFieldTheory.ker_weilDegree`) and on the unit circle of `ℂˣ`.
- For nonarchimedean F of characteristic 0, `‖Art(x)‖ = |x|_F⁻¹` for every `x ∈ Fˣ`; in every
  characteristic the same holds through `TauCeti.ClassFieldTheory.weilArtinMap`.
- On `W_ℝ` the norm restricts on `W_ℂ = ℂˣ` to the norm of `W_ℂ`.

*Needs:* Tau Ceti `TauCeti.ClassFieldTheory.WeilGroup`, `TauCeti.ClassFieldTheory.weilToAbsolute`,
`TauCeti.ClassFieldTheory.weilDegree`, `TauCeti.ClassFieldTheory.ker_weilDegree`,
`TauCeti.ClassFieldTheory.weilArtinMap`, `TauCeti.ClassFieldTheory.weilDegreeAbelianization_weilArtinMap`,
`TauCeti.ClassFieldTheory.WeilGroupReal`, `TauCeti.ClassFieldTheory.WeilGroupReal.normHom`,
`TauCeti.ClassFieldTheory.WeilGroupReal.includeComplex`, `TauCeti.ClassFieldTheory.WeilGroupComplex`;
ClassFieldTheory Layer 9.

**Checks.**

- An arithmetic Frobenius lift has norm `q`, a geometric one `q⁻¹`; for `F = ℚ₂` these are `2` and
  `1/2`.
- On `W_ℝ`, `‖2‖ = 4` (the normalized absolute value of `ℂ` is `|z|²`), `‖j‖ = 1` although
  `N(j) = −1`, and `‖j·2‖ = 4`.
- Non-example: `w ↦ |Art⁻¹(w)|_F` for the arithmetic Artin map takes the value `q⁻¹` at arithmetic
  Frobenius, so it is the inverse of the norm used here.

### 0.2 The Langlands group and the Weil–Deligne group

Define `L_F` as in the Conventions and the embedding `ι_F : W_F → L_F`, `w ↦ (w, d(w))` (the
identity for archimedean F). For nonarchimedean F define the Weil–Deligne group `W_F ⋉ ℂ` with
`w z w⁻¹ = ‖w‖ z` (Haines, §4, p. 9, and Remark 4.0.2, p. 10).

- `ι_F` is a continuous homomorphism, because `d` is the composite of the norm with a homomorphism
  `ℝ_{>0} → SL₂(ℂ)`.
- For every algebraic homomorphism `η : SL₂(ℂ) → GL(V)`, `η(d(w))` acts on `dη(e)` by
  `Ad(η(d(w))) dη(e) = ‖w‖ dη(e)`.

*Needs:* §0.1; Tau Ceti `TauCeti.SpecialLinear.coordinateHopfAlgebra`, `TauCeti.SpecialLinear.pointsMulEquiv`;
Mathlib `Matrix.SpecialLinearGroup`.

**Checks.**

- For `q = 3` and arithmetic Frobenius Fr, `d(Fr) = diag(√3, 1/√3)` and
  `Ad(d(Fr)) e = 3e = ‖Fr‖ e`; the opposite choice `diag(‖w‖^{−1/2}, ‖w‖^{1/2})` gives `e/3` and
  fails the relation.
- On inertia `d` is the identity.

### 0.3 The complex L-group and its finite forms

Construct `ᴸG = Ĝ(ℂ) ⋊ W_F` as a topological group, with `W_F` acting through `W_F → Γ_F` and
`μ̂_G`, and for each finite Galois `K/F` splitting the action the continuous homomorphism
`ᴸG → ᴸG_K(ℂ)` (ReductiveGroupsPartII §RG2.5.2, *l-group*; Kaletha, *Rigid inner forms*, §2, p. 9).

- The action of `W_F` on `Ĝ(ℂ)` is continuous, because it factors through the finite discrete
  group `Gal(K/F)` (ReductiveGroupsPartII §RG2.5.1, `galoisActionOnPoints_finite` there).
- `ᴸG` is a topological group, `pr` is continuous and open, and `Ĝ(ℂ)` is closed and normal.
- For `K ⊂ K'` the maps to `ᴸG_{K'}` and `ᴸG_K` are compatible and the transition map is a
  morphism of algebraic groups with finite kernel.

*Needs:* §0.1; ReductiveGroupsPartII §RG2.5.1 (*langlands-dual-group*, *galois-action-on-dual-group*),
§RG2.5.2 (*l-group*); Tau Ceti `TauCeti.PointTopology.instTopologicalSpaceWithConv`,
`TauCeti.PointTopology.isTopologicalGroup`; Mathlib `SemidirectProduct`.

**Checks.**

- For `GLₙ`, `ᴸG = GLₙ(ℂ) × W_F` as topological groups.
- For the norm-one torus `U(1)` of `ℂ/ℝ`, `Ĝ(ℂ) = ℂˣ` and `j` acts by `z ↦ z⁻¹`; the section does
  not commute with `Ĝ(ℂ)`, so `ᴸG` is not a direct product.

### 0.4 Semisimple elements of the L-group

Define an element `x ∈ ᴸG` to be semisimple if its image in `ᴸG_K(ℂ)` is semisimple, that is, equal
to its semisimple part in Tau Ceti's multiplicative Jordan decomposition
`TauCeti.HopfAlgebra.Point.jordanDecomposition` (Borel, *Automorphic L-functions*, §8;
Haines, §4, p. 9).

- The definition does not depend on K: for `K ⊂ K'` the transition map preserves semisimplicity,
  and reflects it because its kernel is finite and a unipotent element of finite order over `ℂ` is
  trivial.
- Semisimplicity is invariant under conjugation in `ᴸG`.

*Needs:* §0.3; Tau Ceti `TauCeti.HopfAlgebra.Point.jordanDecomposition`,
`TauCeti.HopfAlgebra.Point.isSemisimple_isUnipotent_unique`; ReductiveGroups §4.1.

**Checks.**

- For split G, `(g, w)` is semisimple exactly when `g ∈ Ĝ(ℂ)` is.
- For `GL₂`, `([[1,1],[0,1]], Fr)` is not semisimple, while `(1, w)` is semisimple for every w,
  its image in `ᴸG_K` having finite order.

### Examples

For `GLₙ` the whole layer reduces to `GLₙ(ℂ) × W_F` with the norm of the Conventions; for the
unitary groups of a quadratic extension the Galois action is the transpose-inverse involution of
ReductiveGroupsPartII §RG2.5.1, check *galoisAction_unitary*.

### Dependencies

ClassFieldTheory Layer 9 and Tau Ceti's Weil groups; ReductiveGroupsPartII §§RG2.5.1–RG2.5.2; Tau
Ceti point topology and Jordan decomposition.

## Layer 1: inner twists and their rigidifications

Inner forms share the L-group but have too many automorphisms to index packets. The layer builds
the three rigidifications that papers use and the characters of the dual centre attached to them.

### 1.1 Inner twists and the identification of L-groups

Inner twists of a connected reductive group over an arbitrary field, their classification by
`H¹(F, G_ad)` and the quasi-split inner form are the section on inner twists over an arbitrary field
that this roadmap adds to ReductiveGroups Layer 9D (Exact supplier contracts). Prove that an inner
twist `ψ : G → G'` over a local field induces a Γ-equivariant isomorphism of based root data
`Ψ₀(G) ≅ Ψ₀(G')`, independent of ψ within its class, hence an identification `ᴸG = ᴸG'` over
`W_F` canonical up to conjugation by `Ĝ(ℂ)` (Kaletha, *Rigid inner forms*, §1, p. 2).

- An inner automorphism acts trivially on the based root datum, so equivalent inner twists induce
  the same isomorphism.
- The identification is compatible with composition of inner twists.

*Needs:* ReductiveGroups Layer 9D (inner twists over an arbitrary field, added by this roadmap);
ReductiveGroups §7.2; ReductiveGroupsPartII §RG2.5.1 (*dual-based-root-datum*) and §RG2.5.2
(*l-group-change-of-pinning*).

**Checks.**

- `GL₂` and `D^×`, for D the quaternion division algebra over a p-adic field, have the same L-group
  `GL₂(ℂ) × W_F`.
- The unitary group of a quadratic extension is not an inner twist of `GLₙ`, `n ≥ 2`: the Galois
  actions on `Ψ₀` differ, so the L-groups differ.

### 1.2 Pure inner twists

Define a pure inner twist of G as a triple `(G', ψ, z)` with ψ an inner twist and
`z ∈ Z¹(Γ, G(F^sep))` such that `ψ⁻¹ ∘ σ(ψ) = Ad(z(σ))` for all σ; an isomorphism
`(G'₁, ψ₁, z₁) → (G'₂, ψ₂, z₂)` is a pair `(f, g)` with `g ∈ G(F^sep)`, `z₂(σ) = g z₁(σ) σ(g)⁻¹`
and `f ∘ ψ₁ = ψ₂ ∘ Ad(g)`, f an F-isomorphism (Kaletha, *Rigid inner forms*, §1, p. 2, and §5.1,
p. 28; Gan–Gross–Prasad, §9, p. 30).

- Isomorphism classes of pure inner twists are in bijection with `H¹(F, G)`.
- Every automorphism of a pure inner twist is conjugation by an element of `G'(F)`
  (Kaletha, *Rigid inner forms*, Fact 5.1, p. 28).
- The forgetful map to inner twists is `H¹(F, G) → H¹(F, G_ad)`.

*Needs:* §1.1; EndoscopicTransferAndUnitaryTraceComparison §1.1 (nonabelian `H¹` and twisting);
ReductiveGroups Layer 9D (inner twists over an arbitrary field, added by this roadmap).

**Checks.**

- Over a p-adic field `H¹(F, GL₂) = 1`, so `D^×` is an inner form of `GL₂` that is not a pure inner
  form; likewise `H¹(F, SL₂) = 1`, so `SL₁(D)` is not a pure inner form of `SL₂`.
- For `PGL₂` both inner forms are pure: `H¹(F, PGL₂) → H¹(F, PGL₂)` is the identity of a two-element
  set.
- For `U(1)` over `ℝ`, `H¹(ℝ, U(1)) = ℤ/2`: two pure inner twists with the same group.

### 1.3 Extended pure inner twists over a nonarchimedean field

Let F be nonarchimedean, `F^nr` its maximal unramified extension and σ the arithmetic Frobenius.
Define an extended pure inner twist of G as a triple `(G', ψ, b)` with `b ∈ G(F^nr)` basic in the
sense of BunGAndNewtonStrata §1.18 and `ψ : G_{F^nr} → G'_{F^nr}` an isomorphism with
`ψ⁻¹ ∘ σ(ψ) = Ad(b)`; isomorphisms are pairs `(f, g)` with `g ∈ G(F^nr)`, `b₂ = g b₁ σ(g)⁻¹` and
`f ∘ ψ₁ = ψ₂ ∘ Ad(g)` (Hansen–Kaletha–Weinstein, §2.1–2.2, pp. 9–10; Kaletha, *Rigid inner forms vs
isocrystals*, §4, p. 12).

- ψ extends to an inner twist over `F^sep`; `G'` is isomorphic to the σ-centralizer `J_b` of
  BunGAndNewtonStrata §1.13.
- Every automorphism `(f, g)` of an extended pure inner twist has `g ∈ J_b(F)` and f equal to
  conjugation by `ψ(g) ∈ G'(F)`.
- Isomorphism classes of extended pure inner twists are in bijection with `B(G)_basic`, the inverse
  using decent representatives (BunGAndNewtonStrata §1.12) and `J_b`.
- A pure inner twist gives an extended pure one: a class of `H¹(F, G)` is inflated from
  `H¹(Gal(F^nr/F), G(F^nr))` by Steinberg's theorem, and `z ↦ z(σ)` lands in the basic classes
  with Newton point 0 (Kottwitz, *B(G) for all local and global fields*, §1.3.3, p. 3).
- If `Z(G)` is connected, every inner twist underlies an extended pure one (BunGAndNewtonStrata
  §1.44).

*Needs:* §1.1; §1.2; BunGAndNewtonStrata §0.6, §1.11, §1.12, §1.13, §1.18, §1.44;
ReductiveGroupsPartII §RG2.1.1 (*steinberg-quasi-split*).

**Checks.**

- For `GL₂` and b the simple isocrystal of slope `1/2`, `J_b = D^×` (BunGAndNewtonStrata §1.13), so
  `D^×` underlies an extended pure inner twist of `GL₂` though not a pure one.
- For `SL₂`, `B(SL₂)_basic ≅ π₁(SL₂)_Γ = 0`, so `SL₁(D)` underlies no extended pure inner twist of
  `SL₂`: the centre of `SL₂` is not connected.

### 1.4 The Kottwitz set of an archimedean field

Let F be `ℝ` or `ℂ` and G a linear algebraic group over F. Define an algebraic 1-cocycle of `W_F`
in `G(ℂ)` as a pair `(ν, x)` of a cocharacter `ν : G_m → G_ℂ` and a 1-cocycle `x` of `W_F` in
`G(ℂ)` (through `W_F → Γ`) with `x(z) = ν(z)` for `z ∈ ℂˣ` and `Ad(x(w)) ∘ σ(ν) = ν` when w maps to
σ; define `B(F, G)` as the quotient by `G(ℂ)`, the Newton map `(ν, x) ↦ ν`, the basic subset (ν
factors through `Z(G)`), and for a basic class the inner form `J_b` (Kottwitz, *B(G) for all local
and global fields*, §§2.3–2.7, pp. 8–9, §10.2, p. 46, and Definition 10.2, p. 48).

- `H¹(F, G)` embeds in `B(F, G)` as the kernel of the Newton map; for a torus T,
  `B(F, T) ≅ X_*(T)_Γ` (Kottwitz, §1.3.3, p. 3, and (1.3), p. 2).
- For a central torus `Z ⊂ G'` with quotient G, `B(F, G') → B(F, G)` is surjective and maps basic
  classes onto basic classes (Kottwitz, Proposition 10.4, pp. 50–51).
- For connected reductive G there is a natural map `κ_G : B(F, G)_basic → π₁(G)_Γ`
  (Kottwitz, §11.5, p. 53); for `F = ℂ`, `B(ℂ, G)_basic = X_*(C(G))` with `C(G)` the maximal central
  torus (Kottwitz, §13.4, p. 66).

*Needs:* §0.1; Tau Ceti `TauCeti.ClassFieldTheory.WeilGroupReal`, `TauCeti.ClassFieldTheory.WeilGroupReal.j`;
EndoscopicTransferAndUnitaryTraceComparison §1.1 and §1.2 (Tate–Nakayama for tori);
ReductiveGroupsPartII §RG2.1.5 (`π₁(G)`); ReductiveGroups §4.3.

**Checks.**

- `B(ℝ, G_m) ≅ X_*(G_m)_Γ = ℤ`, while `H¹(ℝ, G_m) = 0`. An algebraic cocycle `(z ↦ z^m, x)` exists
  only for even m, because `x(j)·σ(x(j)) = |x(j)|²` is positive and must equal `ν(−1) = (−1)^m`;
  a definition that dropped the condition `x(z) = ν(z)` would admit every m.
- For `U(1)` of `ℂ/ℝ`, `X_*(T)_Γ = ℤ/2` and every class has Newton point 0: `B(ℝ, U(1)) = H¹(ℝ, U(1))`.
- For `GL₂` over `ℝ`, `b = (z ↦ zI, j ↦ J)` with `J = [[0,1],[−1,0]]` is a basic algebraic cocycle
  (`J·σ(J) = J² = −I = ν(−1)`), and `J_b(ℝ)` is the group `ℍˣ` of the Hamilton quaternions, while
  `H¹(ℝ, GL₂) = 1`.

### 1.5 Extended pure inner twists over an archimedean field

For F archimedean define an extended pure inner twist of G as a triple `(G', ψ, b)` with b a basic
algebraic 1-cocycle of §1.4 and ψ an inner twist with `ψ⁻¹ ∘ σ(ψ) = Ad(x(w))` whenever w maps to σ;
isomorphisms as in §1.3 with `g ∈ G(ℂ)` (Kaletha, *Rigid inner forms vs isocrystals*, §4, p. 12;
Kottwitz, §2.6, p. 9).

- Isomorphism classes are in bijection with `B(F, G)_basic`; `G' ≅ J_b`.
- Every automorphism is conjugation by an element of `G'(F)`, the stabilizer `J_b(F)` of b
  (Kottwitz, §2.6, p. 9).
- Pure inner twists are the extended pure ones with Newton point 0.

*Needs:* §1.1; §1.2; §1.4.

**Checks.**

- The class of §1.4 makes `ℍˣ` an extended pure inner twist of `GL₂` over `ℝ`, the archimedean
  analogue of `D^×` in §1.3.

### 1.6 Kaletha's profinite group u and the canonical class

Let F be a local field of characteristic 0. For finite Galois `E/F` and `n ≥ 1` let
`u_{E/F,n} = Res_{E/F} μ_n / μ_n`, with the transition maps of Kaletha, (3.2), and
`u = lim u_{E/F,n}`, a profinite group with continuous Γ-action. Prove `H¹(Γ, u) = 0` and
`H²(Γ, u) ≅ ℤ̂` for F nonarchimedean, `ℤ/2` for `F = ℝ` and `0` for `F = ℂ`; let ξ be the class of
`−1`, and fix an extension `1 → u → W → Γ → 1` of class ξ, unique up to isomorphism, its automorphisms
over both ends being conjugations by `u` (Kaletha, *Rigid inner forms*, §3.1, Theorem 3.1,
pp. 10–11, and §3.2, p. 12).

- Proof route: cohomology commutes with the inverse limit of the finite modules `u_{E/F,n}`
  (Tate's theorem); local duality computes `H²(Γ, u_{E/F,n}) ≅ ℤ/(n, [E:F])`; for `H¹`, Shapiro's
  lemma identifies `H¹(Γ, Res_{E/F}μ_n)` with `Eˣ/Eˣⁿ`, and norm groups of large extensions lie in
  `n`-th powers by local existence.
- `Hom(u_{E/F,n}, Z)^Γ ≅ Hom(μ_n, Z)^{N_{E/F}}` for finite multiplicative Z (Kaletha, (3.3), p. 10).

*Needs:* ArithmeticGaloisDuality §R02.1.2 (Tate's inverse-limit theorem), §R02.1.5 (continuous
extensions classified by `H²`, automorphisms by `Z¹`), §R02.4.2 (local terms, archimedean included);
ClassFieldTheory Layers 5 and 8 (local duality, local existence); ProfiniteCohomology Layer 7
(Shapiro's lemma); ReductiveGroups §9D.1 (groups of multiplicative type).

**Checks.**

- For F p-adic and `Z = μ₂`, `Hom(u, μ₂)^Γ = ℤ/2`: for `[E:F]` even the norm kills
  `Hom(μ_n, μ₂) = ℤ/2`.
- For `F = ℂ`, Γ is trivial and `W = u`.

### 1.7 Rigid inner twists

Let F be of characteristic 0, G an affine algebraic group and `Z ⊂ G` a finite central subgroup,
both over F. Define `Z¹(u → W, Z → G)` as the continuous 1-cocycles of W in `G(F^sep)` whose
restriction to u is an algebraic homomorphism `u → Z`, `H¹(u → W, Z → G)` its quotient by
`G(F^sep)`, and for connected reductive G a rigid inner twist realized by Z as a pair `(ψ, z)` with
`ψ⁻¹ ∘ σ(ψ) = Ad(z̄(σ))`, z̄ the image of z in `Z¹(Γ, G_ad)`, with isomorphisms `(f, g)` as in §1.2
(Kaletha, *Rigid inner forms*, §3.2, p. 12, and §5.1, pp. 28–29).

- `H¹(u → W, Z → G)` is, up to canonical bijection, independent of the extension W of §1.6, and
  functorial in `[Z → G]`; for `Z ⊂ Z'` the transition map is injective.
- The inflation–restriction sequence
  `1 → H¹(Γ, G) → H¹(u → W, Z → G) → Hom(u, Z)^Γ → H²(Γ, G)` is exact, the last term taken only for
  commutative G (Kaletha, (3.5), p. 12, and Proposition 3.6, pp. 13–14).
- `H¹(u → W, Z → G)` is finite (Kaletha, Fact 3.4, p. 13); for a split torus S it is trivial
  (Proposition 3.5, p. 13).
- For `Z = Z(G_der)` the maps `H¹(u → W, Z → G) → H¹(Γ, G/Z) → H¹(Γ, G_ad)` are surjective, and
  bijective when F is p-adic and G split (Kaletha, Corollary 3.8, p. 15): every inner twist is
  rigidified.
- Isomorphism classes of rigid inner twists realized by Z are `H¹(u → W, Z → G)`; their
  automorphisms are conjugations by `G'(F)`; those realized by `Z = 1` are the pure inner twists
  (Kaletha, §5.1, pp. 28–29).

*Needs:* §1.1; §1.2; §1.6; EndoscopicTransferAndUnitaryTraceComparison §1.1, §1.9 (surjectivity from
a fundamental torus) and §1.11; ReductiveGroups Layer 9D (inner twists over an arbitrary field,
added by this roadmap).

**Checks.**

- For `SL₂` over a p-adic field and `Z = μ₂`, `H¹(u → W, μ₂ → SL₂)` has two elements, mapping
  bijectively to `H¹(F, PGL₂)`: `SL₁(D)` is a rigid inner twist of `SL₂` though neither pure nor
  extended pure.
- For `Z = 1`, `H¹(u → W, 1 → G) = H¹(Γ, G)`.
- For `SL₂` over `ℝ` and `Z = μ₂`, the fibre over the nontrivial inner form `SU(2)` has two elements
  (Kaletha, Remark after Corollary 3.8, p. 15): over `ℝ` the bijectivity of the p-adic split case
  fails.

### 1.8 Duality for rigid inner twists

For `[Z → G]` with G connected reductive over F of characteristic 0, define Kaletha's functor
`Ȳ_{+,tor}` (from `X_*(S/Z)` modulo the augmentation of `X_*(S)` for maximal tori S, glued along
conjugation), prove that there is a unique isomorphism `Ȳ_{+,tor} → H¹_sc(u → W)` extending the
Tate–Nakayama isomorphism of tori and lifting the map to `Hom(u, Z)^Γ`, and define the pairing
`H¹(u → W, Z → G) × π₀(Z(Ĝ̄)⁺) → ℚ/ℤ`, where `Ĝ̄` is the dual of `G/Z` and `Z(Ĝ̄)⁺` the preimage of
`Z(Ĝ)^Γ` (Kaletha, *Rigid inner forms*, §4.1, pp. 16–18, Theorem 4.8, p. 24, Theorem 4.11, p. 26,
Proposition 5.3, p. 33, Corollary 5.4, p. 34).

- The left kernel of the pairing is trivial; it is perfect when F is p-adic or G a torus.
- For `Z = 1` it is Kottwitz's pairing of EndoscopicTransferAndUnitaryTraceComparison §1.11.
- Proof route: the explicit cocycles of Kaletha §4.5–§4.6 use the unbalanced cup products of
  ArithmeticGaloisDuality §R02.1.5; the extension to reductive groups uses a fundamental maximal
  torus (Kaletha, Lemmas 4.9–4.10, pp. 25–26).

*Needs:* §1.7; EndoscopicTransferAndUnitaryTraceComparison §1.2, §1.9, §1.11;
ArithmeticGaloisDuality §R02.1.5 (unbalanced cochain products); ReductiveGroupsPartII §RG2.5.2
(*dual-centre-and-fundamental-group*, *dual-isogenies-and-products*).

**Checks.**

- For `SL₂` over a p-adic field with `Z = μ₂`, `Ĝ̄ = SL₂(ℂ)` and `π₀(Z(Ĝ̄)⁺) = μ₂`; the pairing
  identifies the two rigid inner twists of §1.7 with the two characters of `μ₂`.
- For a torus and `Z = 1` the isomorphism is the Tate–Nakayama isomorphism `X_*(S)_{Γ,tor} ≅ H¹(F, S)`.

### 1.9 The characters of the dual centre attached to a rigidification

Define the central character of a rigidified inner twist: for a pure inner twist, the character of
`π₀(Z(Ĝ)^Γ)` given by Kottwitz's map of `[z]`; for an extended pure inner twist, the character
`λ_b` of `Z(Ĝ)^Γ` given by `κ([b]) ∈ π₁(G)_Γ = X^*(Z(Ĝ)^Γ)`; for a rigid inner twist realized by Z,
the character of `π₀(Z(Ĝ̄)⁺)` given by §1.8 (Kaletha, *Rigid inner forms*, §5.4, p. 41;
Hansen–Kaletha–Weinstein, §2.1, p. 9; Kaletha, *Rigid inner forms vs isocrystals*, §3.1, p. 6).

- For nonarchimedean F of any characteristic, the pure character is the restriction of κ along
  `H¹(F, G) → B(G)_basic` (§1.3) and is torsion; in characteristic 0 it agrees with Kottwitz's map
  of EndoscopicTransferAndUnitaryTraceComparison §1.11.
- `X^*(Z(Ĝ)^Γ) = π₁(G)_Γ`, because `X^*(Z(Ĝ)) = π₁(G)` Γ-equivariantly and the characters of the
  invariants of a diagonalizable group are the coinvariants of its characters.

*Needs:* §1.2; §1.3; §1.4; §1.5; §1.8; BunGAndNewtonStrata §1.11, §1.18;
EndoscopicTransferAndUnitaryTraceComparison §1.11; ReductiveGroupsPartII §RG2.5.2
(*dual-centre-and-fundamental-group*); ReductiveGroups §9D.1.

**Checks.**

- For `GL₂` and the slope-`1/2` class, `κ = 1 ∈ π₁(GL₂)_Γ = ℤ` gives the identity character of
  `Z(Ĝ)^Γ = ℂˣ`.
- For `PGL₂` over a p-adic field, `Z(Ĝ)^Γ = μ₂ ⊂ SL₂(ℂ)` and the nontrivial pure inner twist gives
  its nontrivial character.

### Examples

The running examples are `GL₂` with `D^×` (extended pure, not pure), `SL₂` with `SL₁(D)` (rigid
only), `PGL₂` (all pure) and `GL₂` over `ℝ` with `ℍˣ`.

### Dependencies

ReductiveGroups Layer 9D (with the section this roadmap adds); EndoscopicTransferAndUnitaryTraceComparison
§§1.1, 1.2, 1.9, 1.11; BunGAndNewtonStrata §§0.6, 1.11–1.13, 1.18, 1.44; ArithmeticGaloisDuality
§§R02.1.2, R02.1.5, R02.4.2; ClassFieldTheory Layers 5 and 8; ProfiniteCohomology Layer 7;
ReductiveGroupsPartII §§RG2.1.1, RG2.1.5, RG2.5.

## Layer 2: parabolic subgroups of the L-group and relevance

A parameter is relevant to an inner form when every parabolic of the L-group with a Levi containing
its image corresponds to a rational parabolic of the inner form.

### 2.1 Parabolic and Levi subgroups of the L-group

Define a parabolic subgroup of `ᴸG` as a closed subgroup P with `pr(P) = W_F` whose identity part
`P° = P ∩ Ĝ(ℂ)` is a parabolic subgroup of Ĝ and with `P = N_{ᴸG}(P°)`; a Levi subgroup of P is
`N_P(M°)` for a Levi subgroup `M°` of `P°` such that `N_P(M°) → W_F` is surjective. For a
Galois-stable subset J of the simple roots of the pinning, the standard parabolic is
`P_J = P̂_J ⋊ W_F` with standard Levi `ᴸM_J`, the subgroup `LLevi` of ReductiveGroupsPartII
§RG2.5.2 (Borel, *Automorphic L-functions*, §3; Kaletha, *Rigid inner forms*, proof of Lemma 5.7,
p. 45).

*Needs:* §0.3; ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*); ReductiveGroups §7.3.

### 2.2 Standard representatives of parabolics

Prove that every parabolic subgroup of `ᴸG` is `Ĝ(ℂ)`-conjugate to exactly one standard parabolic
`P_J`, J Galois-stable, and that every Levi subgroup of `P_J` is `P̂_J`-conjugate to `ᴸM_J`
(Borel, §3).

- Proof route: conjugate `P°` to a standard `P̂_J`; an element `(g, w)` of P normalizes `P̂_J`, so
  `μ̂_G(w)` fixes the type J and `(1, w)` normalizes `P̂_J`; self-normalization of parabolics of Ĝ
  gives `P = P̂_J ⋊ W_F`; uniqueness of J is uniqueness of the type over `ℂ`.

*Needs:* §2.1; ReductiveGroups §7.3 (conjugacy of parabolics over an algebraically closed field,
Levi complements); ReductiveGroupsPartII §RG2.5.1 (*galois-action-on-dual-group*).

**Checks.**

- For `GL₂` the standard parabolics are `B̂ × W_F` and `ᴸG`.
- For the quasi-split unitary group in three variables (Ĝ = `GL₃`, the Galois involution exchanging
  the two simple roots) the standard parabolics are `B̂ ⋊ W_F` and `ᴸG` only: `P̂_{α₁}` is not
  normalized by `(1, γ)`, so `P̂_{α₁} ⋊ W_F` is not a subgroup.

### 2.3 Relevant parabolics

Let `ψ : G* → G'` be an inner twist with `G*` quasi-split, identifying `ᴸG' = ᴸG*` (§1.1). Define a
parabolic P of `ᴸG*` to be `G'`-relevant if its standard representative `P_J` has J equal, under
the identification of simple roots of §1.1 and the duality of ReductiveGroupsPartII §RG2.5.1, to the
type of a parabolic subgroup of `G'` defined over F; types of parabolics are those of the section on
types of parabolic subgroups that this roadmap adds to ReductiveGroups Layer 7 (Borel, §3;
Haines, §4, p. 9; Arthur, *Unipotent automorphic representations*, §6, p. 37).

- Relevance depends only on the `Ĝ`-conjugacy class of P and on the class of ψ.
- If `G'` is quasi-split, every parabolic of `ᴸG'` is relevant.

*Needs:* §1.1; §2.2; ReductiveGroups Layer 7 (types of parabolic subgroups, added by this roadmap).

**Checks.**

- For `D^×` over a p-adic field only `ᴸG` itself is relevant: the maximal split torus of `D^×` is
  its centre, so every rational cocharacter is central and `D^×` has no proper parabolic subgroup
  over F (ReductiveGroups §7.3, parabolics as `P_G(λ)`).
- For `GL₂` the Borel `B̂ × W_F` is relevant.

### 2.4 Relevant homomorphisms

For a group H with a homomorphism `H → W_F` and a homomorphism `φ : H → ᴸG*` over `W_F`, define φ
to be `G'`-relevant if every parabolic P of `ᴸG*` having a Levi subgroup that contains `φ(H)` is
`G'`-relevant (Borel, §8.2; Haines, §4, p. 9; Kaletha, *Rigid inner forms*, §5.5, p. 44).

- Relevance is invariant under `Ĝ(ℂ)`-conjugation of φ.
- If `φ(H)` lies in no proper Levi subgroup of `ᴸG*`, φ is relevant for every inner twist.

*Needs:* §2.3.

**Checks.**

- For `D^×`, a homomorphism through the diagonal torus `T̂ × W_F` of `GL₂(ℂ) × W_F` is not relevant,
  and one whose image is irreducible on `ℂ²` is relevant.

### Examples

`GL₂` versus `D^×`, and the unitary group in three variables, test every section.

### Dependencies

Layer 0; §1.1; ReductiveGroups §7.3 and Layer 7 (with the section this roadmap adds);
ReductiveGroupsPartII §§RG2.5.1–RG2.5.2.

## Layer 3: Langlands parameters

### 3.1 L-parameters

Define an L-parameter of G as a homomorphism `φ : L_F → ᴸG` that is continuous, lies over `W_F`
(`pr ∘ φ` is the projection of `L_F`), sends every element of `W_F` to a semisimple element (§0.4),
and whose restriction to `SL₂(ℂ)` is algebraic, that is induced by a morphism of algebraic groups
`SL₂ → Ĝ` over `ℂ`; `Φ(G)` is the set of `Ĝ(ℂ)`-conjugacy classes, and for an inner twist `G'`
of `G*` the subset `Φ(G') ⊂ Φ(G*)` consists of the `G'`-relevant classes (§2.4) (Haines, §4, p. 9;
Gross–Reeder, §3.2, pp. 14–15; Borel, §8.2).

- `φ(I_F)` is finite for nonarchimedean F, because `Ĝ(ℂ)` has no small subgroups and inertia is
  profinite.
- The restrictions of φ to `W_F` and to `SL₂(ℂ)` commute.
- In cocycle form, an L-parameter is a continuous 1-cocycle of `L_F` in `Ĝ(ℂ)` with the same
  conditions (LanglandsParameterStacks §0.1).

*Needs:* §0.2; §0.3; §0.4; §2.4; LanglandsParameterStacks §0.1; Tau Ceti
`TauCeti.SpecialLinear.coordinateHopfAlgebra`, `TauCeti.SpecialLinear.pointsMulEquiv`; Mathlib
`ContinuousMonoidHom`.

**Checks.**

- For `G = GL₁` and F nonarchimedean of characteristic 0, `Φ(G)` is the set of continuous
  characters of `W_F`, hence of `Fˣ` by `TauCeti.ClassFieldTheory.localWeilArtinEquiv`; for `F = ℝ`
  the continuous characters of `W_ℝ` are those of `ℝˣ` through the norm.
- Conjugate homomorphisms define the same class, and the class of a relevant φ consists of relevant
  homomorphisms.
- For split G over a p-adic field of characteristic 0, `Φ(G)` is the set of complex parameters of
  ExceptionalThetaCorrespondencesForG2 §0.7 (relevance is automatic for quasi-split G).
- Non-example: dropping semisimplicity admits the unramified `GL₂` homomorphism with
  `φ(Fr) = [[1,1],[0,1]]`, which is not an L-parameter; over `ℝ`, Tau Ceti's
  `TauCeti.ClassFieldTheory.WeilGroupReal.logNormUnipotent` is likewise excluded.

### 3.2 The Weil–Deligne form

Let F be nonarchimedean. Define a Weil–Deligne parameter of G as a pair `(ρ, N)` with
`ρ : W_F → ᴸG` a homomorphism over `W_F`, trivial on an open subgroup of inertia, with `ρ(w)`
semisimple for every w, and N a nilpotent element of `Lie Ĝ` with `Ad(ρ(w)) N = ‖w‖ N`, up to
`Ĝ(ℂ)`-conjugacy. Prove that `φ ↦ (ρ, N)` with `ρ(w) = φ(w, d(w))` and `N = dφ(e)` is a bijection
from `Φ(G)` onto the classes of Weil–Deligne parameters, compatible with relevance (Gross–Reeder,
§2.1, Lemma 2.1, p. 9, and Proposition 2.2, p. 10).

- Proof route: apply Gross–Reeder's Proposition 2.2 to the complex group `ᴸG_K` with identity
  component Ĝ; its geometric Frobenius `Fr` with `|Fr| = q⁻¹` is the inverse of the arithmetic one,
  and its formula `ρ(Fr) = φ(Fr) φ(diag(q^{−1/2}, q^{1/2}))` is `ρ(w) = φ(w, d(w))`. The inverse map
  uses the refined Jacobson–Morozov theorem of Gross–Reeder's Lemma 2.1.

*Needs:* §3.1; §0.2; NilpotentOrbits Layer 2 (Jacobson–Morozov and conjugacy of `sl₂`-triples).

**Checks.**

- For `GLₙ`, the Weil–Deligne parameters are Tau Ceti's `TauCeti.LocalWeilDeligneParameter` on
  `ℂⁿ` satisfying `TauCeti.WeilDeligneParameter.IsFrobeniusSemisimple`, up to isomorphism; both
  impose `r(w) N r(w)⁻¹ = q^{deg w} N`.
- The principal parameter of `GLₙ`, trivial on `W_F` and the irreducible n-dimensional
  representation on `SL₂(ℂ)`, goes to `ρ = ⊕_{j=0}^{n−1} ‖·‖^{(n−1)/2−j}` with N regular nilpotent,
  which is the twist of `TauCeti.WeilDeligneParameter.special n` by `‖·‖^{−(n−1)/2}`.
- For `q = 3` and `n = 2`, `ρ(Fr) = diag(√3, 1/√3)` and `N = E₁₂` satisfy `Ad(ρ(Fr)) N = 3N`; this
  is the conversion `r_LP` of ExceptionalThetaCorrespondencesForG2 §0.7, whose own pairs use
  `|w| = q^{−deg w}`.
- After an isomorphism `ℂ ≅ ℚ̄_ℓ`, `(ρ, N)` is a Weil–Deligne parameter of LanglandsParameterStacks
  §1.13: for a geometric Frobenius σ, `Ad(ρ(σ)) N = q⁻¹ N`.

### 3.3 Weil parameters and Galois parameters with general coefficients

For a commutative topological ring Λ, with `Ĝ(Λ)` given Tau Ceti's point topology, define a Weil
parameter over Λ as a continuous homomorphism `W_F → Ĝ(Λ) ⋊ W_F` over `W_F`, and for a global
field K a Galois parameter over Λ as a continuous homomorphism `Γ_K → Ĝ(Λ) ⋊ Γ_K` over `Γ_K`, both
up to `Ĝ(Λ)`-conjugacy, with no semisimplicity condition (Fargues–Scholze, Definition VIII.1.1,
p. 278, for the relatively discrete variant).

- Equivalently, continuous 1-cocycles of `W_F` (resp. `Γ_K`) in `Ĝ(Λ)` (LanglandsParameterStacks
  §0.1).
- A continuous ring map `Λ → Λ'` induces a map on parameters, compatible with conjugation.

*Needs:* §0.3; ReductiveGroupsPartII §RG2.5.2 (*l-group*, Galois and Weil forms);
LanglandsParameterStacks §0.1; Tau Ceti `TauCeti.PointTopology.isTopologicalGroup`.

**Checks.**

- For `Λ = ℂ` with its usual topology, the restriction to inertia of a Weil parameter has finite
  image.
- For `Λ = ℚ_ℓ`, `ℓ ≠ p`, the unipotent tame `GL₂` example of LanglandsParameterStacks §0.2 is a Weil
  parameter with infinite inertia image.
- For Λ a finite extension of `ℚ_ℓ`, a map from a profinite set to Λ is continuous exactly when it
  lies in, and is continuous for, a finitely generated `ℤ_ℓ`-submodule, so Weil parameters over Λ
  are the L-parameters of LanglandsParameterStacks §0.2.

### Examples

`GL₁` (characters), `GL₂` (the special and the unramified principal series parameters) and the
principal parameter of `GLₙ` run through the layer.

### Dependencies

Layers 0 and 2; LanglandsParameterStacks §0.1; NilpotentOrbits Layer 2; ReductiveGroupsPartII
§RG2.5.2.

## Layer 4: centralizers, component groups and temperedness

### 4.1 Centralizers and the four component groups

For an L-parameter φ define `S_φ = Cent(φ(L_F), Ĝ)`, the closed subgroup of `g ∈ Ĝ(ℂ)` with
`g φ(x) g⁻¹ = φ(x)` for all x; it contains `Z(Ĝ)^Γ`. Define:
(a) `S̄_φ = π₀(S_φ / Z(Ĝ)^Γ)` for G alone;
(b) `π₀(S_φ)` with the map from `π₀(Z(Ĝ)^Γ)`, for pure inner twists;
(c) `S♮_φ = S_φ / [S_φ ∩ Ĝ_sc]°`, the quotient by the image of the identity component of the
fixed points of `Ad ∘ φ` on the simply connected cover `Ĝ_sc` of `Ĝ_der`, with the map from
`Z(Ĝ)^Γ`, for extended pure inner twists;
(d) for a finite central `Z ⊂ G`, `S⁺_φ`, the preimage of `S_φ` in the dual `Ĝ̄` of `G/Z`, and
`π₀(S⁺_φ)` with the map from `π₀(Z(Ĝ̄)⁺)`, for rigid inner twists realized by Z
(Kaletha, *Rigid inner forms*, (1.1), p. 1, p. 2, and §5.4, p. 41; Kaletha, *Rigid inner forms vs
isocrystals*, §4, p. 13).

- `π₀(S_φ / Z(Ĝ)^Γ)` is the quotient of `π₀(S_φ)` by the image of `π₀(Z(Ĝ)^Γ)`, which need not
  inject.
- Each group depends on φ only up to the isomorphism induced by conjugation.
- φ is discrete (no proper Levi of `ᴸG` contains its image) exactly when `S_φ / Z(Ĝ)^Γ` is finite
  (Gross–Reeder, §3.2, p. 15); then `S♮_φ = S_φ`, the fixed points of `Ad ∘ φ` in `Ĝ_sc` being
  finite (Hansen–Kaletha–Weinstein, §2.3, p. 12).

*Needs:* §3.1; §1.9; ReductiveGroups §§3.1, 3.3, 3.5 (closed subgroups, quotients, identity
component and component group); ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*,
*dual-isogenies-and-products*); §2.1.

**Checks.**

- For `SL₂` over a p-adic field with p odd and φ with Klein-four image in `SO₃(ℂ) = PGL₂(ℂ)`,
  `S̄_φ = (ℤ/2)²`; for `Z = μ₂`, `S⁺_φ` is the quaternion group of order 8 in `SL₂(ℂ)`, with four
  characters trivial on its centre `π₀(Z(Ĝ̄)⁺) = μ₂` and one two-dimensional representation
  nontrivial on it (Kaletha, *Rigid inner forms*, remark in §5.4, p. 43).
- For `GLₙ` every centralizer is a product of general linear groups, so all four groups are
  trivial or connected.
- For `G = PGL₃` (Ĝ = `SL₃(ℂ)`) and its principal parameter, `S_φ = Z(Ĝ) = μ₃`, so `π₀(S_φ) = μ₃`
  and `S̄_φ = 1`; for `G = SL₃` (Ĝ = `PGL₃(ℂ)`) both are trivial. For split G these are the raw
  and fixed-split groups of ExceptionalThetaCorrespondencesForG2 §0.8, and for quasi-split classical
  groups `S̄_φ` is the group `S_ϱ` of ModularityAndLanglandsExtensions §3.13.

### 4.2 Tempered and essentially tempered parameters

Define φ (or a homomorphism of `W_F` into `ᴸG`) to be tempered if the `Ĝ(ℂ)`-coordinate of
`φ(W_F)` is relatively compact, with no condition on `SL₂(ℂ)`, and essentially tempered if its image
in `Ĝ_ad(ℂ)` is relatively compact. Prove that φ is essentially tempered exactly when `a·φ` is
tempered for some continuous 1-cocycle `a : W_F → Z(Ĝ)(ℂ)` (Arthur, *The endoscopic
classification*, outline §1, p. 3; Borel, §10).

- Proof route: the composite with `Ĝ → Ĝ/Ĝ_der`, a torus, splits as a bounded cocycle times a
  cocycle valued in the positive real points, a decomposition preserved by the finite Galois action;
  the positive part lifts uniquely through the isogeny `Z(Ĝ)° → Ĝ/Ĝ_der`, and twisting by its
  inverse bounds the coordinates in `Ĝ_ad` and `Ĝ/Ĝ_der`, hence in Ĝ, the map
  `Ĝ → Ĝ_ad × Ĝ/Ĝ_der` being an isogeny.
- Both properties are invariant under conjugation and under twisting by bounded central cocycles.

*Needs:* §3.1; ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*);
ReductiveGroups §4.3; Tau Ceti `TauCeti.ClassFieldTheory.IsBoundedParameter`.

**Checks.**

- For `GL₁`, a character is tempered exactly when it is unitary, and every character is essentially
  tempered.
- For `GL₂`, `χ‖·‖^s ⊕ χ‖·‖^{−s}` with χ unitary and real `s ≠ 0` is neither tempered nor
  essentially tempered.
- For `GLₙ`, temperedness of the restriction to `W_F` is Tau Ceti's
  `TauCeti.ClassFieldTheory.IsBoundedParameter` (archimedean and nonarchimedean), and it is the
  boundedness of ExceptionalThetaCorrespondencesForG2 §0.7.
- The principal parameter of `GLₙ` is tempered: a condition on all of `φ(L_F)` would wrongly exclude
  the parameter of the Steinberg representation.

### Examples

The `SL₂` Klein-four parameter and the principal parameters of `GLₙ` and `SL₃` are computed in every
group.

### Dependencies

Layers 1 and 3; ReductiveGroups §§3.1, 3.3, 3.5, 4.3; ReductiveGroupsPartII §RG2.5.2.

## Layer 5: Whittaker data, assignments, packets and enhancements

### 5.1 Whittaker data and generic representations

For quasi-split G over a local field define a Whittaker datum as a `G(F)`-conjugacy class of pairs
`(B, ϑ)` with B a Borel subgroup over F with unipotent radical U and `ϑ : U(F) → ℂˣ` a continuous
unitary character nontrivial on every relative simple root subgroup; a representation is
`(B, ϑ)`-generic if it has a nonzero ϑ-Whittaker functional, in the sense of
SmoothRepresentationsOfLocalGroups SR.2.3 (*whittaker-functionals*) for nonarchimedean F and of
`HasWhittakerModel` of AutomorphicFormsOnReductiveGroups §2.6 on the Casselman–Wallach globalization
for archimedean F (Gan–Gross–Prasad, §9, pp. 30–31; Kaletha, *Rigid inner forms*, §5.4, p. 41).

- Genericity depends only on the Whittaker datum.

*Needs:* SmoothRepresentationsOfLocalGroups SR.2.3; AutomorphicFormsOnReductiveGroups §§2.6–2.7;
ReductiveGroupsPartII §RG2.1.2 (root subgroups).

**Checks.**

- For `SL₂`, the characters `x ↦ ψ(ax)` with `a ∈ Fˣ` are generic and `diag(t, t⁻¹)` sends a to
  `t²a`, so Whittaker data are indexed by `Fˣ/Fˣ²`: four for a p-adic field with p odd, two for
  `ℝ`, one for `ℂ`; the stabilizer of a generic character in `T(F)` is the centre, as in
  Gan–Gross–Prasad's definition.
- `GLₙ` has exactly one Whittaker datum.

### 5.2 Local Langlands assignments and L-packets

Let `G*` be quasi-split and 𝒯 one of the groupoids of inner twists, pure, extended pure, or rigid
inner twists realized by Z (Layer 1). Define a local Langlands assignment for 𝒯 as a function `LL`
on pairs `(t, π)` with t an object of 𝒯 and `π ∈ Irr(G_t(F))`, with values in `Φ(G*)`, invariant
under isomorphisms `(t₁, π) ↦ (t₂, π ∘ f⁻¹)` and such that `LL(t, π)` is `G_t`-relevant. The L-packet
`Π_φ(t)` is the fibre over φ, and `Π_φ` the union over the classes of 𝒯 (Haines, §4,
Conjecture 4.0.1, p. 9; Kaletha, *Rigid inner forms*, §5.4, pp. 41–42; Gan–Gross–Prasad, §9, p. 30).

- Packets of distinct parameters are disjoint and the packets exhaust each `Irr(G_t(F))`.
- `Π_φ(t)` is empty when φ is not `G_t`-relevant.
- For pure, extended pure and rigid 𝒯 every automorphism of t is conjugation by `G_t(F)` (§§1.2,
  1.3, 1.5, 1.7), so `Π_φ(t)` depends only on the class of t; for bare inner twists the outer
  action of `G_t,ad(F)` can permute `Irr(G_t(F))`.

*Needs:* §3.1; §2.4; Layer 1; SmoothRepresentationsOfLocalGroups SR.0.4;
AutomorphicFormsOnReductiveGroups §2.4.

**Checks.**

- For `GLₙ` with a bijective assignment every packet is a singleton.
- For an extended pure or rigid class containing `D^×`, the packets of `D^×` over the parameters
  through the diagonal torus are empty; without the relevance axiom an assignment could send a
  representation of `D^×` there.

### 5.3 Enhancements and Whittaker normalization

Define an enhancement of an assignment at φ as an injective map ι from `Π_φ` to: (a) `Irr(S̄_φ)` for
G alone; (b) `Irr(π₀(S_φ))` for pure 𝒯, the restriction to `π₀(Z(Ĝ)^Γ)` of `ι(t, π)` being the
character of §1.9 of t; (c) the irreducible algebraic representations of `S♮_φ` for extended pure 𝒯,
whose restriction to `Z(Ĝ)^Γ` is `λ_b`-isotypic; (d) `Irr(π₀(S⁺_φ))` for rigid 𝒯 realized by Z, with
central character on `π₀(Z(Ĝ̄)⁺)` given by §1.9. It is Whittaker-normalized for a Whittaker datum 𝔴
if for tempered φ the unique 𝔴-generic member of `Π_φ(G*, trivial rigidification)` goes to the
trivial representation (Kaletha, *Rigid inner forms*, (1.1), p. 1, and diagram (5.7), p. 41;
Kaletha, *Rigid inner forms vs isocrystals*, §4, p. 13; Gan–Gross–Prasad, §§9–10, pp. 30–33).

- For nonarchimedean F the expected maps are bijections; over `ℝ` they are injective only
  (Kaletha, *Rigid inner forms*, (1.1), p. 1).

*Needs:* §4.1; §5.1; §5.2; §1.9.

**Checks.**

- For the `SL₂` Klein-four parameter with `Z = μ₂`, a bijective enhancement sends the four members
  on `SL₂(F)` to the four characters of the quaternion group trivial on its centre and the member on
  `SL₁(D)` to the two-dimensional representation: packet sizes 4 and 1.
- For `GLₙ` every enhancement is the trivial labelling.
- For quasi-split classical groups over p-adic fields an enhancement of type (a) is a pair
  `(ϱ, χ_ϱ)` of ModularityAndLanglandsExtensions §3.13; for split G, type (a) agrees with the
  enhancements of ExceptionalThetaCorrespondencesForG2 §0.8.
- Non-example: type (a) labels only representations of `G*`: its characters are trivial on the image
  of `Z(Ĝ)^Γ`, so it cannot label `SL₁(D)`.

### Examples

The `SL₂` Klein-four parameter (packets 4 and 1) and `GLₙ` (singletons) test the layer.

### Dependencies

Layers 1–4; SmoothRepresentationsOfLocalGroups SR.0.4, SR.2.3; AutomorphicFormsOnReductiveGroups
§§2.4, 2.6–2.7.

## Layer 6: local Arthur parameters

### 6.1 Arthur parameters and the associated L-parameter

Define `Ψ⁺(G)` as the `Ĝ(ℂ)`-classes of continuous homomorphisms `ψ : L_F × SL₂(ℂ) → ᴸG` over `W_F`
sending `W_F` to semisimple elements and algebraic on both copies of `SL₂(ℂ)`, and `Ψ(G)` as those
whose `Ĝ(ℂ)`-coordinate on `W_F` is relatively compact; no relevance condition is imposed. Define
`φ_ψ(x) = ψ(x, d(w))` for `x ∈ L_F` over `w ∈ W_F` (Arthur, *Unipotent automorphic
representations*, §4, pp. 24–26, and §6, p. 37; Arthur, *The endoscopic classification*, outline §1,
pp. 3–5; Mok, §2.2, p. 10).

- `φ_ψ` is an L-parameter and `ψ ↦ φ_ψ` respects conjugation.
- `φ ↦ (φ, trivial on the second SL₂)` identifies tempered L-parameters with the elements of `Ψ(G)`
  trivial on the second `SL₂(ℂ)`, and then `φ_ψ = φ`.

*Needs:* §3.1; §4.2; §0.2.

**Checks.**

- For `GLₙ` and ψ trivial on `L_F` and irreducible on the second `SL₂(ℂ)`,
  `φ_ψ = ⊕_{j=0}^{n−1} ‖·‖^{(n−1)/2−j}` on `W_F` with trivial `SL₂(ℂ)` part; the opposite
  `diag(‖w‖^{−1/2}, ‖w‖^{1/2})` gives a conjugate parameter, by the Weyl element of the second
  `SL₂(ℂ)`. That this is the parameter of the trivial representation is the property of the `GLₙ`
  correspondence `rec` of SmoothRepresentationsOfLocalGroups SR.5.2 and `recGL` of
  AutomorphicFormsOnReductiveGroups §2.5, whose check gives `|·|^{1/2} ⊕ |·|^{−1/2}` for the trivial
  representation of `GL₂(ℝ)`.
- A localization of a global parameter can be unbounded (§7.3), which is why `Ψ⁺(G)` is needed.

### 6.2 Component groups of Arthur parameters and the standard embedding

Define `S_ψ = Cent(ψ, Ĝ)`, `S̄_ψ = π₀(S_ψ / Z(Ĝ)^Γ)` and `s_ψ = ψ(1, −1)` with −1 in the second
`SL₂(ℂ)`; for a classical group with standard representation `Ĝ → GL_N(ℂ)`, composition defines a
map from `Ψ(G)` to self-dual parameters of `GL_N`, injective on `Ĝ(ℂ)`-classes for `Sp_{2n}` and
`SO_{2n+1}` and on `O_{2n}(ℂ)`-classes for `SO_{2n}` (Arthur, outline §1, pp. 2–4, and §4, p. 10;
Gan–Gross–Prasad, §8, p. 26).

- `s_ψ` is central in `S_ψ`; for split `SO_{2n}`, each `O_{2n}(ℂ)`-class contains one or two
  `Ĝ(ℂ)`-classes.

*Needs:* §6.1; §4.1; ReductiveGroups §9B.6 (orthogonal groups).

**Checks.**

- For `GLₙ`, `S̄_ψ` is trivial.
- For split `SO₂ ≅ GL₁` and ψ a character χ with `χ² ≠ 1`, the classes of χ and of its composite
  `χ⁻¹` with the outer automorphism differ (Ĝ is commutative), and the `O₂(ℂ)`-class contains both;
  for `χ² = 1` the two coincide.

### Examples

The principal Arthur parameter of `GLₙ` and parameters of `SO_{2n}` test the layer.

### Dependencies

Layers 3 and 4; ReductiveGroups §9B.6.

## Layer 7: formal global Arthur parameters of quasi-split classical groups

Let F be a number field and, for unitary groups, `E/F` a quadratic extension with conjugation c.

### 7.1 Formal global parameters of general linear groups

Define a simple formal parameter of `GL_N` as a pair `μ ⊠ ν_b` with μ a unitary cuspidal automorphic
representation of `GL_m(𝔸_F)` (resp. `GL_m(𝔸_E)`) and `ν_b` the b-dimensional irreducible
representation of `SL₂(ℂ)`, `N = mb`; `Ψ(N)` as the formal sums `⊞ ℓ_i (μ_i ⊠ ν_{b_i})` of
distinct simple parameters with multiplicities `ℓ_i ≥ 1` and `Σ ℓ_i m_i b_i = N`; `Ψ̃(N)` as those
stable under `μ ↦ μ^∨` (resp. `μ ↦ (μ^c)^∨`), constituents being permuted by an involution
`i ↦ i*` with `ℓ_i = ℓ_{i*}`; and the elliptic parameters as those with `i* = i` and `ℓ_i = 1` for
all i (Mok, §2.3, pp. 15–17; Arthur, *The endoscopic classification*, §1.4).

- A non-self-dual constituent occurs together with its dual, with equal multiplicity.

*Needs:* AutomorphicFormsOnReductiveGroups §§3.2, 4.2 (automorphic and cuspidal representations);
AutomorphicLFunctionsAndLocalFactors Layer AL.3 (strong multiplicity one).

**Checks.**

- For `N = 1`, `Ψ(1)` is the set of unitary Hecke characters and `Ψ̃(1)` its quadratic ones.
- `μ ⊞ μ^∨ ⊞ 1` with μ a non-self-dual cuspidal representation of `GLₙ` lies in `Ψ̃(2n+1)` and is not
  elliptic.

### 7.2 Global Arthur parameters of a quasi-split classical group

For G one of split `SO_{2n+1}` (Ĝ = `Sp_{2n}`), `Sp_{2n}` (Ĝ = `SO_{2n+1}`), quasi-split
`SO_{2n}` attached to a quadratic character η (Ĝ = `SO_{2n}`), or the quasi-split unitary group
`U_{E/F}(N)` with an L-embedding of sign κ, define `Ψ(G) ⊂ Ψ̃(N)` as the parameters in which every
self-dual constituent `μ_i ⊠ ν_{b_i}` whose parity differs from that of Ĝ has even multiplicity, and,
for `Sp_{2n}` and `SO_{2n}`, `∏ ω_{μ_i}^{ℓ_i b_i}` equals 1, resp. η. The parity of `μ ⊠ ν_b` is
the type of μ (symplectic or orthogonal, ModularityAndLanglandsExtensions §3.4; for unitary groups
the conjugate-symplectic or conjugate-orthogonal sign of the section on signs of conjugate self-dual
cuspidal representations that this roadmap adds to EndoscopicTransferAndUnitaryTraceComparison
Layer 11) multiplied by `(−1)^{b−1}`; the parity of Ĝ is symplectic for `Sp_{2n}(ℂ)`, orthogonal for
`SO_N(ℂ)`, and `(−1)^{N−1}κ` for unitary groups. The discrete parameters `Ψ₂(G)` are the elliptic
ones in `Ψ(G)` (Mok, Definitions 2.4.3 and 2.4.5, pp. 23–24; Arthur, outline §2, p. 7, and §4,
p. 10; Arthur, *The endoscopic classification*, §1.4).

- Equivalently, the representation of Mok's group `L_ψ × SL₂(ℂ)`, built from the types instead of
  Mok's Theorem 2.4.2, preserves a nondegenerate form of the type of Ĝ (with the determinant
  condition): a self-dual representation preserves a form of a given sign exactly when its
  irreducible self-dual constituents of the opposite sign have even multiplicity
  (Gan–Gross–Prasad, §§3–4, pp. 7–14).

*Needs:* §7.1; ModularityAndLanglandsExtensions §3.4; EndoscopicTransferAndUnitaryTraceComparison
Layer 11 (signs of conjugate self-dual cuspidal representations, added by this roadmap).

**Checks.**

- For split `SO_{2n+1}`, `1 ⊠ ν_{2n}` lies in `Ψ(G)` (orthogonal times symplectic is symplectic),
  and `(1 ⊠ ν_{2n−1}) ⊞ 1` does not (two orthogonal constituents of multiplicity one).
- For `Sp_{2n}`, `μ ⊞ μ^∨ ⊞ 1` with μ non-self-dual lies in `Ψ(G)` and is not discrete.
- For `SO₃ ≅ PGL₂`, `2·(χ ⊠ ν₁)` with χ quadratic lies in `Ψ(G)` but not in `Ψ₂(G)`, while
  `(χ ⊠ ν₁) ⊞ (χ' ⊠ ν₁)` with distinct quadratic χ, χ' does not lie in `Ψ(G)`.
- The multiplicity-free self-dual parameters with the determinant condition are the discrete
  parameters of ModularityAndLanglandsExtensions §3.8; for unitary groups they are those of
  EndoscopicTransferAndUnitaryTraceComparison §11.0e.

### 7.3 Localization

For a place v define the localization `ψ_v = ⊕ ℓ_i (φ_{μ_{i,v}} ⊠ ν_{b_i})`, where `φ_{μ_{i,v}}` is
the L-parameter of `μ_{i,v}` given by `rec` (SmoothRepresentationsOfLocalGroups SR.5.2) at finite
places and `recGL` (AutomorphicFormsOnReductiveGroups §2.5) at infinite places, converted by §3.2
(Mok, §2.3, p. 18; Arthur, outline §2, p. 6).

- `ψ_v ∈ Ψ⁺(GL_N)` and it is self-dual (resp. conjugate self-dual), because both correspondences
  commute with contragredients.
- For `ψ ∈ Ψ(G)`, `ψ_v` factors through `ᴸG_v` once the local parameters of the self-dual
  constituents have the type of the constituent, which the classifications of
  EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e and §§11.0g–11.0h supply.

*Needs:* §7.2; §6.1; §3.2; SmoothRepresentationsOfLocalGroups SR.5.2;
AutomorphicFormsOnReductiveGroups §2.5; EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e,
§§11.0g–11.0h.

**Checks.**

- For `ψ = χ` a unitary Hecke character, `ψ_v` is the character `χ_v ∘ Art⁻¹` of `W_{F_v}`.
- Nothing in the definition bounds `ψ_v`: if a cuspidal μ on `GL₂` had at v the complementary-series
  component `Ind(|·|^β, |·|^{−β})`, `0 < β < 1/2`, then `ψ_v = ‖·‖^β ⊕ ‖·‖^{−β}`, which is not
  bounded; since the Ramanujan conjecture is open, localizations are taken in `Ψ⁺`.

### Examples

The `SO_{2n+1}` parity examples and the non-discrete `μ ⊞ μ^∨ ⊞ 1` for `Sp_{2n}` test the layer.

### Dependencies

Layer 6; AutomorphicFormsOnReductiveGroups §§2.5, 3.2, 4.2; AutomorphicLFunctionsAndLocalFactors
Layer AL.3; ModularityAndLanglandsExtensions §3.4; EndoscopicTransferAndUnitaryTraceComparison Layer 11;
SmoothRepresentationsOfLocalGroups SR.5.2.

## Downstream consumers

The roadmaps on main that state narrower forms of these objects precede this one and are compared
with in Checks, not rewired. New roadmaps stating the Kottwitz conjecture for local shtuka spaces
(Hansen–Kaletha–Weinstein), depth-zero L-packets of classical groups (Lust–Stevens) and Arthur
parameters of cuspidal automorphic modules (Jiang–Zhang) use Layers 1, 4, 5 and 7.

## Scope and ownership

This roadmap owns: the Weil datum and complex L-group interface (Layer 0); the identification of
L-groups along inner twists, pure, extended pure and rigid inner twists over local fields, the
archimedean Kottwitz set, Kaletha's group u with its canonical class, and the duality for rigid
inner twists (Layer 1); parabolic subgroups of the L-group and relevance (Layer 2); L-parameters,
their Weil–Deligne form and coefficient-general Weil and Galois parameters (Layer 3); centralizers,
the four component groups and temperedness (Layer 4); Whittaker data over every local field,
assignments, L-packets and enhancements (Layer 5); local Arthur parameters (Layer 6); and formal
global Arthur parameters of quasi-split classical groups with their localizations (Layer 7).

It leaves to named roadmaps:

- the dual group, the L-group and their functoriality: ReductiveGroupsPartII §RG2.5;
- inner twists over an arbitrary field and types of parabolic subgroups: ReductiveGroups Layers 9D
  and 7, in the sections this roadmap adds; inner twists in characteristic 0 are stated by
  EndoscopicTransferAndUnitaryTraceComparison §1.6, a special case;
- nonabelian Galois cohomology, Tate–Nakayama for tori and Kottwitz's map:
  EndoscopicTransferAndUnitaryTraceComparison §§1.1, 1.2, 1.11;
- `B(G)`, basic classes and `J_b` over nonarchimedean fields: BunGAndNewtonStrata;
- moduli, stacks and semisimple parameters with ℓ-adic coefficients: LanglandsParameterStacks
  §§0.2, 1.13, 2.5, compared in §§3.2–3.3;
- the existence of packets, character identities and endoscopic transfer:
  EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.4, ModularityAndLanglandsExtensions §§3.13,
  3.17, 5.3, LocalLanglandsCorrespondenceForG2;
- the `GLₙ` correspondences: SmoothRepresentationsOfLocalGroups SR.5.2 (`rec`) and
  AutomorphicFormsOnReductiveGroups §2.5 (`recGL`);
- the type of a self-dual cuspidal representation: ModularityAndLanglandsExtensions §3.4, and the
  sign of a conjugate self-dual one: EndoscopicTransferAndUnitaryTraceComparison Layer 11, in the
  section this roadmap adds.

Narrower forms on main, recorded as agreement Checks: ExceptionalThetaCorrespondencesForG2 §§0.7–0.8
(split groups, p-adic fields of characteristic 0; §§3.1, 3.2, 4.1, 4.2, 5.3);
ModularityAndLanglandsExtensions §3.8 (discrete parameters; §7.2) and §3.13 (§§4.1, 5.3);
EndoscopicTransferAndUnitaryTraceComparison §11.0e (§7.2); AutomorphicFormsOnReductiveGroups §2.5
(`IsBoundedParameter`, §4.2); Tau Ceti's Weil–Deligne parameters (§3.2).

Rigid inner twists over local fields of positive characteristic, which need Dillery's gerbes for
the non-smooth profinite group scheme u (Dillery, *Rigid inner forms over local function fields*,
§3 and §7.1), are outside this roadmap; over such fields the rigidifications stated here are the
pure and the extended pure ones. Discrete series parameters of specific families, Vogan packets of
specific groups, stable characters and the Arthur-packet conjectures are not in scope.

## Exact supplier contracts

### From Mathlib

`SemidirectProduct` (L-group carrier), `Matrix.SpecialLinearGroup`, `ContinuousMonoidHom`,
`TopologicalAbelianization`; assumed as at the pin.

### From Tau Ceti

- Weil groups: `TauCeti.ClassFieldTheory.WeilGroup`, `TauCeti.ClassFieldTheory.weilToAbsolute`,
  `TauCeti.ClassFieldTheory.weilDegree` (arithmetic Frobenius has degree 1,
  `TauCeti.ClassFieldTheory.weilDegree_eq_ofAdd_one_iff`), `TauCeti.ClassFieldTheory.ker_weilDegree`,
  `TauCeti.ClassFieldTheory.weilArtinMap`, `TauCeti.ClassFieldTheory.weilDegreeAbelianization_weilArtinMap`,
  `TauCeti.ClassFieldTheory.localWeilArtinEquiv` (characteristic 0 only),
  `TauCeti.ClassFieldTheory.WeilGroupReal`, `TauCeti.ClassFieldTheory.WeilGroupReal.j`,
  `TauCeti.ClassFieldTheory.WeilGroupReal.includeComplex`, `TauCeti.ClassFieldTheory.WeilGroupReal.normHom`,
  `TauCeti.ClassFieldTheory.WeilGroupReal.logNormUnipotent`, `TauCeti.ClassFieldTheory.WeilGroupComplex`,
  `TauCeti.ClassFieldTheory.IsBoundedParameter` (relatively compact image in `GLₙ(ℂ)`).
- Weil–Deligne parameters: `TauCeti.WeilDeligneParameter` (with `r(w) N r(w)⁻¹ = q^{deg w} N`),
  `TauCeti.LocalWeilDeligneParameter`, `TauCeti.WeilDeligneParameter.IsFrobeniusSemisimple`,
  `TauCeti.WeilDeligneParameter.special` (weights `ω^i`, `ω = q^{deg}`).
- Algebraic groups: `TauCeti.SpecialLinear.coordinateHopfAlgebra`, `TauCeti.SpecialLinear.pointsMulEquiv`,
  `TauCeti.HopfAlgebra.Point.jordanDecomposition`,
  `TauCeti.HopfAlgebra.Point.isSemisimple_isUnipotent_unique`,
  `TauCeti.PointTopology.instTopologicalSpaceWithConv`, `TauCeti.PointTopology.isTopologicalGroup`.

### From TauCetiRoadmap.ReductiveGroupsPartII

§RG2.5.1 (*dual-based-root-datum*, *langlands-dual-group*, *galois-action-on-dual-group*: Ĝ over
`ℤ` with pinned Galois action of finite image), §RG2.5.2 (*l-group* in its Galois, finite and Weil
forms, *l-group-change-of-pinning*, *dual-centre-and-fundamental-group*, *l-group-levi-subgroup*,
*dual-isogenies-and-products*), §RG2.1.1 (*steinberg-quasi-split*), §RG2.1.2 (root subgroups),
§RG2.1.5 (`π₁(G)`). The construction of RG2.5 uses only the Galois group of the base field and is
applied here over every local field and number field.

### From TauCetiRoadmap.ReductiveGroups

§4.1 (Jordan decomposition), §4.3 (tori), §§3.1, 3.3, 3.5 (closed subgroups, quotients, component
groups), §7.2 (root datum), §7.3 (parabolic subgroup schemes, conjugacy over `ℂ`, parabolics as
`P_G(λ)`), §9B.6 (orthogonal groups), §9D.1 (groups of multiplicative type), §9D.8 (forms). The
package adds two sections:

- at the end of Layer 7, *types of parabolic subgroups over a field*: for G connected reductive over
  a field F, the type of a parabolic subgroup of `G_{F̄}` as a subset of the simple roots of the
  canonical based root datum, its independence of the Borel, `t(σP) = μ_G(σ) t(P)` so that rational
  parabolics have Galois-stable types, and, for G quasi-split with an F-Borel B, existence for every
  Galois-stable J of exactly one F-parabolic containing B of type J (Borel–Tits);
- at the end of Layer 9D, *inner twists over an arbitrary field*: inner twists of a connected
  reductive group over any field via `F^sep`, their equivalence, the bijection with
  `H¹(F, G_ad)`, the existence and uniqueness of the quasi-split inner form, and composition of
  inner twists.

### From TauCetiRoadmap.EndoscopicTransferAndUnitaryTraceComparison

§1.1 (nonabelian `H¹` of a profinite group with twisting), §1.2 (Tate–Nakayama for tori over local
fields of characteristic 0), §1.6 (inner twists in characteristic 0), §1.9 (abelianization, and
surjectivity from a fundamental torus), §1.11 (Kottwitz's map), §§11.0d–11.0e and §§11.0g–11.0h
(classifications used in §7.3). The package adds, at the end of Layer 11, *signs of conjugate
self-dual cuspidal representations*: for a unitary conjugate self-dual cuspidal representation of
`GL_m(𝔸_E)`, exactly one of the two partial Asai L-functions has a pole at `s = 1`, which defines its
sign, independent of the finite set of excluded places.

### From TauCetiRoadmap.BunGAndNewtonStrata

§0.6 (`B(G)`), §1.11 (classification by Newton point and κ), §1.12 (decent representatives), §1.13
(`J_b`), §1.18 (basic classes and `B(G)_basic ≅ π₁(G)_Γ`), §1.44 (connected-centre surjectivity),
over nonarchimedean local fields of any characteristic.

### From TauCetiRoadmap.ArithmeticGaloisDuality and TauCetiRoadmap.ClassFieldTheory

ArithmeticGaloisDuality §R02.1.2 (Tate's inverse-limit theorem), §R02.1.5 (continuous extensions and
`H²`, automorphisms and `Z¹`, unbalanced cochain products), §R02.4.2 (local terms, archimedean
included); ClassFieldTheory Layers 5, 8 and 9 (local duality and the Brauer invariant, local
existence, the Weil group).

### From TauCetiRoadmap.SmoothRepresentationsOfLocalGroups and TauCetiRoadmap.AutomorphicFormsOnReductiveGroups

SR.0.4 (admissible representations), SR.2.3 (*whittaker-functionals*), SR.5.2 (*wd-raw-parameters*,
*classical-llc-normalization*: `rec`); AutomorphicFormsOnReductiveGroups §2.4 (`IrrAdmissible`),
§2.5 (`recGL`, commuting with contragredients), §§2.6–2.7 (`HasWhittakerModel`, Casselman–Wallach
globalization), §§3.2, 4.2 (automorphic and cuspidal representations).

### From the other suppliers

LanglandsParameterStacks §0.1 (section equivalence), §0.2 and §1.13 (comparison);
NilpotentOrbits Layer 2 (Jacobson–Morozov); ProfiniteCohomology Layer 7 (Shapiro's lemma);
AutomorphicLFunctionsAndLocalFactors Layer AL.3 (strong multiplicity one);
ModularityAndLanglandsExtensions §3.4 (types), §3.8 and §3.13 (comparison);
ExceptionalThetaCorrespondencesForG2 §§0.7–0.8 (comparison).

## References

- T. Kaletha, *Rigid inner forms of real and p-adic groups*, Ann. of Math. 184 (2016); arXiv
  1304.3292v5.
- T. Kaletha, *Rigid inner forms vs isocrystals*, J. Eur. Math. Soc. (2018); arXiv 1502.00650v2.
- R. E. Kottwitz, *B(G) for all local and global fields*, arXiv 1401.5728v1.
- T. J. Haines, *The stable Bernstein center and test functions for Shimura varieties*, arXiv
  1304.6293v3.
- B. H. Gross, M. Reeder, *Arithmetic invariants of discrete Langlands parameters*, Duke Math. J.
  154 (2010).
- W. T. Gan, B. H. Gross, D. Prasad, *Symplectic local root numbers, central critical L-values, and
  restriction problems*, Astérisque 346 (2012); arXiv 0909.2999v1.
- C. P. Mok, *Endoscopic classification of representations of quasi-split unitary groups*, Mem.
  AMS 235 (2015); arXiv 1206.0882v5.
- J. Arthur, *Unipotent automorphic representations: conjectures*, Astérisque 171–172 (1989).
- J. Arthur, *The endoscopic classification of representations: orthogonal and symplectic groups*,
  AMS Colloquium Publications 61 (2013), read in the author's outline of the same title.
- A. Borel, *Automorphic L-functions*, Proc. Sympos. Pure Math. 33, Part 2 (1979), cited by section.
- L. Fargues, P. Scholze, *Geometrization of the local Langlands correspondence*, arXiv 2102.13459v4.
- D. Hansen, T. Kaletha, J. Weinstein, *On the Kottwitz conjecture for local shtuka spaces*, Forum
  Math. Pi (2022); arXiv 1709.06651v4.
- P. Dillery, *Rigid inner forms over local function fields*, Adv. Math. 430 (2023); arXiv
  2008.04472v4.
