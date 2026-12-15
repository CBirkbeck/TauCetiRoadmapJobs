# Roadmap: embedded contact homology and periodic Floer homology, a dictionary

**Summary.** Embedded contact homology (ECH) and periodic Floer homology (PFH) are Floer theories
of a closed oriented three-manifold `Y` with a stable Hamiltonian structure `(λ, ω)`: a 1-form and
a closed 2-form with `λ ∧ ω > 0` and `Ker ω ⊂ Ker dλ`. Contact forms give `(λ, dλ)`, and
area-preserving surface diffeomorphisms `φ` give `(dt, ω_φ)` on their mapping tori. The generators
are orbit sets of the Reeb field, and the differentials count holomorphic currents of ECH index one
in `ℝ × Y`. The equivalence of Heegaard Floer homology with ECH and the proof of the simplicity
conjecture are stated in this vocabulary. This roadmap is a dictionary of it. It fixes every sign
with a computed witness and proves the topological facts that make the definitions coherent.
Compactness, transversality, `∂² = 0` and invariance are cited with locators and enter only as
hypotheses.

The headline statements are these.

- *Mapping tori are stable Hamiltonian.* For a symplectomorphism `φ` of a symplectic manifold of any
  dimension, the time form and fibre form of the mapping torus form a stable Hamiltonian structure
  whose characteristic flow is the suspension flow.
- *The ECH index.* For orbit sets `α, β` of class `Γ` and `Z ∈ H₂(Y, α, β)`,
  `I(Z) = c_τ(Z) + Q_τ(Z) + μ_τ(α) − μ_τ(β)` does not depend on the trivialization `τ`, is additive,
  satisfies `I(Z) − I(Z′) = ⟨c₁(ξ) + 2 PD(Γ), Z − Z′⟩`, and has parity `ε(α) ε(β)` for admissible
  `α, β`.
- *The ellipsoid.* On `∂E(a, b)` with `a/b` irrational,
  `I(γ₁^{m₁} γ₂^{m₂}, ∅) = 2((m₁ + 1)(m₂ + 1) − 1 + Σ_{k≤m₁} ⌊ka/b⌋ + Σ_{k≤m₂} ⌊kb/a⌋)`.
- *Monotonicity.* On the mapping torus of a closed surface `Σ`, a class of degree `d` has
  `⟨c₁(ξ) + 2 PD(Γ), [Σ]⟩ = χ(Σ) + 2d`. If `[ω_φ]` is a real multiple of `c₁(ξ) + 2 PD(Γ)`, relative
  classes of equal ECH index have equal `ω_φ`-area.

The roadmap builds on Tau Ceti's stable Hamiltonian structures, linearized return maps, smooth
mapping tori, closed orbits of flows, pseudoholomorphic maps, cylindrical complex structures and
their energy positivity, Novikov series, and its intrinsic Conley–Zehnder index, which has the ECH
sign. It takes relative homology, the Wang sequence and Poincaré duality from AlgebraicTopology,
Euler classes from CharacteristicClasses, crossing signs from GeometricTopology, local
intersection multiplicities of holomorphic branches from HeegaardFloer, Novikov completion from
MorseNovikov, and the Reeb field and symplectization from ContactGeometry.

Layer 1 treats stable Hamiltonian structures, Reeb orbits, orbit sets, relative classes and
cobordisms. Layer 2 treats trivializations, Conley–Zehnder indices and braids. Layer 3 treats the
relative Chern number, the relative intersection pairing and the ECH index. Layer 4 treats
holomorphic curves and currents. Layer 5 treats the ECH complex, the `U` map and PFH. Layer 6 treats
the contact class and hat ECH. Layer 7 treats Morse–Bott boundary tori. Layer 8 treats action
filtrations and spectral invariants.

## Conventions

- **Manifolds and orientations.** `Y` is a closed smooth oriented three-manifold. It need not be
  connected, except where a statement says so. Orientations are Tau Ceti's
  `TauCeti.Manifold.Orientation`.
- **Stable Hamiltonian structures.** A stable Hamiltonian structure is `(λ, ω)` with `dω = 0`,
  `λ ∧ ω > 0` for the orientation of `Y`, and `Ker ω ⊂ Ker dλ` (Hut09, Definition 2.1). The Reeb
  field `R` is defined by `ω(R, ·) = 0` and `λ(R) = 1`, and `ξ = Ker λ` is oriented by `ω|ξ`. Tau
  Ceti's `TauCeti.SmoothForm.IsStableHamiltonian` asks that `ω` be closed and nondegenerate on
  `Ker λ`, which in dimension three means `λ ∧ ω ≠ 0`, and the kernel condition. It fixes no
  orientation. Its `TauCeti.SmoothForm.characteristicVectorField` is `R`.

  Witness. On `S¹ × S²`, oriented by `dt ∧ σ` for an area form `σ`, both `(dt, σ)` and `(dt, −σ)`
  satisfy Tau Ceti's condition, with the same characteristic field `∂_t`. Only `(dt, σ)` has
  `λ ∧ ω > 0`.
- **Contact case and symplectization.** In the contact case `ω = dλ`, and `R` is the Reeb field
  `TauCeti.SmoothForm.reebVectorField` of ContactGeometry Layer 2, with `λ(R) = 1` and
  `ι_R dλ = 0`; it is the characteristic field of `(λ, dλ)` by definition
  (`TauCeti.SmoothForm.characteristicVectorField_mextDerivₗ`). The symplectization is `ℝ × Y`
  with coordinate `s` and form `d(e^s λ)`. This form is the exterior derivative of Tau Ceti's
  `TauCeti.SmoothForm.symplectization λ`. ContactGeometry §4.1 writes the same form as `−dλ′` for
  the primitive `λ′ = −e^s λ`. For a general stable Hamiltonian structure the symplectization
  carries `ds ∧ λ + ω`; on a mapping torus this is HS05's `ω + ds ∧ dt` and CGHS's `ds ∧ dr + ω_φ`
  (CGHS, (15)).

  Witness. At `s = 0`, `d(e^s λ) = ds ∧ λ + dλ`, and its square `2 ds ∧ λ ∧ dλ` is positive for
  the orientation `ds` followed by that of `Y`.
- **Mapping tori.** `Y_φ` is Tau Ceti's `TauCeti.SmoothMappingTorus φ`, the quotient of `ℝ × Σ` by
  `(t, x) ∼ (t + 1, φ⁻¹ x)`. So `[1, x] = [0, φ x]`, and the time-one map of the suspension flow on
  the fibre over `0` is `φ`. Hut09 (Example 2.3), Hut02 and CGHS (Example 3.2) write
  `[0, 1] × Σ / (1, x) ∼ (0, φ(x))`, which is the same identification.

  Witness. The suspension flow at time `1` sends `[t, x]` to `[t, φ x]`
  (`TauCeti.SmoothMappingTorus.flow_one_mk`), as in the Check of
  SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3. With the opposite identification
  `(t, x) ∼ (t + 1, φ x)` the time-one map would be `φ⁻¹`, and the return map of the boundary
  torus in 7.1 would change sign.

  The degree of a 1-cycle is its intersection number with a fibre.
- **Trivializations.** For a Reeb orbit `γ`, or an embedded loop `γ` positively transverse to `ξ`
  (1.4), `T(γ)` is the set of homotopy classes of symplectic trivializations of `γ*ξ`. It is a
  torsor over `ℤ`, with Hut09's convention (2.1): `τ₁ − τ₂ = deg(τ₂ ∘ τ₁⁻¹)`.

  Witness. Let `ρ` be the loop of counterclockwise rotations, of degree `1`, and put
  `τ′ = ρ⁻¹ ∘ τ`. Then `τ′ − τ = deg(τ ∘ τ′⁻¹) = 1`. The changes are
  `CZ_{τ′}(γ^k) = CZ_τ(γ^k) − 2k` and `w_{τ′}(ζ) = w_τ(ζ) − m(m − 1)` for an `m`-strand braid.

  Hut02 §2.1 states the same convention but uses the opposite one in its formulas (Hut09,
  footnote 5). Hut02 (7) reads `μ_τ(γ^k) − μ_{τ′}(γ^k) = 2k(τ − τ′)`, the negative of Hut09 (2.4).
  This roadmap reads Hut02's formulas with `τ − τ′` replaced by `τ′ − τ`.
- **Conley–Zehnder index.** This roadmap uses the ECH sign. For an elliptic orbit with monodromy
  angle `θ`, `CZ_τ(γ^k) = 2⌊kθ⌋ + 1` (Hut09 (2.3), HutLN (3.2)). In 2.1, `CZ_τ(γ)` is defined as
  Tau Ceti's `TauCeti.SymplecticForm.conleyZehnderIndex` of the linearized flow, read in `τ`.
  Tau Ceti's normalization `TauCeti.SymplecticForm.conleyZehnderIndex_eq_sigNeg_sub` gives index
  `1` on the path `exp(εt J₀)` for small `ε > 0`, the rotation in the positive direction of the
  symplectic form. So no sign adapter is needed.

  HeegaardFloer §3.4 (F1.4) normalizes `CZ = −μ_RS`. SymplecticFieldTheory §1.1 and DGFloer use the
  same normalization, which gives `−1` on that path. DGFloer grades its Layer 7.C by `μ = −CZ_HF`
  (its Conventions, Floer grading), which is `+1` on that path, the ECH sign. Tau Ceti's matrix
  index `TauCeti.GLSymplectic.conleyZehnderIndex` uses the form of Mathlib's `Matrix.J`, for which
  `ω(e₁, e₂) = −1`. Applied to the matrices of the path in a basis with `ω(e₁, e₂) = +1`, it also
  gives `−1`. Hence `CZ_ECH = −CZ_{F1.4}`.

  Witness. On `∂E(1, √2)`, `CZ_τ(γ₁) = 2⌊1/√2⌋ + 1 = 1` and `I(γ₁, ∅) = 2`. With the F1.4 sign,
  `CZ(γ₁) = −1` and `I(γ₁, ∅) = 0`.
- **Writhe and linking.** The writhe `w_τ(ζ)` of a braid is the crossing count of its image
  under Hut09's orientation-preserving embedding `(θ, (x, y)) ↦ (1 + x/2)(cos θ, sin θ, 0) −
  (0, 0, y/2)` of the solid torus into `ℝ³`. Counterclockwise twists count positively (Hut09,
  Definition 2.8). This is GeometricTopology's crossing sign, in which a right-handed crossing
  counts `+1` and the positive Hopf link has linking number `+1`.

  Witness. A full counterclockwise twist of two strands has writhe `2` and linking number `1`, and
  its image is the positive Hopf link. The identification `(θ, x, y) ↦ ((1 + x) cos θ,
  (1 + x) sin θ, y)` has Jacobian determinant `−1` at `(0, 0, 0)`, so it reverses orientation and
  would negate both values. Hut02 §3.1 describes its own writhe convention as opposite to much of
  the knot-theory literature. This roadmap takes the writhe from Hut09, whose embedding is fixed,
  and with it a counterclockwise twist is a right-handed crossing.
- **Lefschetz sign.** `ε(γ) = sign det(1 − P_γ) ∈ {±1}`, and for an orbit set `ε(α)` is
  `(−1)` to the number of its positive hyperbolic orbits (HutLN (3.7)). Hut02 writes
  `(−1)^{ε(γ)}` with `ε(γ) ∈ {0, 1}`.

  Witness. `P = diag(2, 1/2)` has `det(1 − P) = −1/2`, so `ε = −1`.
- **Relative classes and intersections.** For `Z ∈ H₂(Y, α, β)` the boundary is
  `Σ mᵢ αᵢ − Σ nⱼ βⱼ`. For `A ∈ H₂(Y)` and `Γ ∈ H₁(Y)`, `A · Γ = ⟨PD(Γ), A⟩`.

  Witness. In `S¹ × S²` oriented by `dt ∧ σ`, `[S²] · [S¹ × pt] = +1`. The frame `(e₁, e₂, ∂_t)` is
  an even permutation of `(∂_t, e₁, e₂)`.
- **Monotonicity.** A class is monotone when `[ω_φ] = ν (c₁(ξ) + 2 PD(Γ))` in `H²(Y_φ; ℝ)` for some
  real `ν` (HS05, (8), where the factor is called `λ`). HS05 allows `ν = 0`. LT12, Definition 1.1,
  writes `[w_f] = −λ c_Γ` with a real number `λ`, notes that `λ ≠ 0`, and calls the class positive
  monotone when `λ > 0`; its (6.4) with (6.6) writes the same condition with the letter `κ`. So
  LT12's factor is `−ν`.

  Witness. On `S²` with area `A` and degree `d ≥ 0`, `ν = A/(2 + 2d) > 0`, so the class is
  negative monotone in LT12's terms.
- **Coefficients and filtrations.** Coefficients are `𝔽₂ = ZMod 2`. HutLN filters by
  `A(α) < L`, and CGHS by `A(α, Z) ≤ L`. Spectral invariants are infima over `L` and do not see
  the difference (8.1).
- **Mapping cones.** The cone of a chain map `f : A → B` over `𝔽₂` is `A ⊕ B` with
  `d(a, b) = (d_A a, f a + d_B b)` (CGH3, §6.1). Mathlib's `HomologicalComplex.homotopyCofiber`
  has the differential `(−d_A a, f a + d_B b)`, the same over `𝔽₂`, and puts `A` one degree up;
  6.2 regrades accordingly.
- **Gradings.** `d(Γ)` denotes the divisibility of `c₁(ξ) + 2 PD(Γ)` in `H²(Y; ℤ)` modulo torsion.
  Relative gradings take values in `ℤ/d(Γ)`, which is `ℤ` when `d(Γ) = 0`.

## Layer 1: Stable Hamiltonian structures, orbits and relative classes

### 1.1 Stable Hamiltonian structures

Let `Y` be an oriented three-manifold. A stable Hamiltonian structure on `Y` is a pair `(λ, ω)` of
a 1-form and a closed 2-form with `λ ∧ ω > 0` and `Ker ω ⊂ Ker dλ` (Hut09, Definition 2.1). CGHS
§3.1 writes `(α, Ω)` and asks that `α ∧ Ω` be a volume form; CGH1 §3.1 uses the same
definition. Here the condition is Tau Ceti's `TauCeti.SmoothForm.IsStableHamiltonian` together with
positivity for the orientation of `Y`. Prove the following.

- For `u, v ∈ ξ`, `(λ ∧ ω)(R, u, v) = ω(u, v)`. So `R` followed by a basis of `ξ` that is positive
  for `ω|ξ` is a positive basis of `TY`.
- CGHS's condition that `α ∧ Ω` be a volume form is positivity for the orientation that
  `α ∧ Ω` defines.
- `R` is transverse to `ξ`, `ω|ξ` is nondegenerate, and `L_R λ = 0 = L_R ω` (Hut09 §2.1, after
  Definition 2.1). So the flow of `R` preserves `(λ, ω)`.
- *Contact forms.* A contact form `λ` with `λ ∧ dλ > 0` gives the stable Hamiltonian structure
  `(λ, dλ)`, whose `R` is the Reeb field (Hut09, Example 2.2). This uses Tau Ceti's
  `TauCeti.SmoothForm.IsContactForm.isStableHamiltonian`.
- *Mapping tori.* This holds in every dimension. Let `φ` be a symplectomorphism of a symplectic
  manifold `(M, σ)`. Then the time form and the fibre form of `TauCeti.SmoothMappingTorus φ` form a
  stable Hamiltonian structure, and its characteristic field generates the suspension flow
  `TauCeti.SmoothMappingTorus.flow φ`. For a surface the structure is positive for the orientation
  `dt ∧ σ` (Hut09, Example 2.3; CGHS, Example 3.2).
- *Same 2-form.* Let `(α₀, ω)` and `(α₁, ω)` be stable Hamiltonian structures with the same
  orientation. Then `R₀ = η R₁` for a positive function `η`, and
  `((1 − t)α₀ + t α₁, ω)` is a stable Hamiltonian structure for `t ∈ [0, 1]`. CGHS §3.1.1,
  observations 1–2, states this for `ω = ω_φ` on a mapping torus, and the argument uses only
  `R₀, R₁ ∈ Ker ω`.

**Checks.**

- `(dt, 0)` on `S¹ × S²` has `dω = 0`, and `Ker ω = TY ⊂ Ker dλ = TY`. But `λ ∧ ω = 0`, so
  positivity is not implied by the kernel condition.
- For `(dt, σ)` and `(dt, −σ)` on `S¹ × S²` oriented by `dt ∧ σ`, the characteristic fields agree,
  but only the first is positive. A definition without orientation accepts both.
- The interpolation of CGH1 §3.1 is `α_ς = C dt + ς(f_t dt + β_t)` with `ω = d_S β_t`.
  - Contracting the differential of `f_t dt + β_t` with `∂_t` gives `−d_S f_t + ∂_t β_t`. So the
    Reeb field of `α₁` is parallel to `∂_t` exactly when `∂_t β_t = d_S f_t`. CGH1 §3.1 prints the
    opposite sign.
  - With the correct sign, `ι_{∂_t} dα_ς = 0` for every `ς`. So `Ker ω = ℝ ∂_t ⊂ Ker dα_ς` and
    `(α_ς, ω)` is stable Hamiltonian for `ς ∈ [0, 1]`. Moreover `dα₁ = d_S β_t = ω`, so `ω` is
    exact on the mapping torus (used in 7.2).
  - For `β_t = β − t d_S f`, `ι_{∂_t} dα₁ = −2 d_S f ≠ 0` when `f` is not constant.
- On `S³ ⊂ ℂ²` with `λ₀ = ½ Σ (x_j dy_j − y_j dx_j)`, `R = 2 Σ (x_j ∂_{y_j} − y_j ∂_{x_j})`
  and `λ₀(R) = 1`, and every orbit is closed of period `π`.

*Needs:* Tau Ceti `TauCeti.SmoothForm.IsStableHamiltonian`,
`TauCeti.SmoothForm.characteristicVectorField`,
`TauCeti.SmoothForm.IsContactForm.isStableHamiltonian`,
`TauCeti.SmoothForm.isStableHamiltonian_of_isClosed` (the mapping-torus case: the time form is
closed), `TauCeti.SmoothMappingTorus`, `TauCeti.SmoothMappingTorus.timeForm`,
`TauCeti.SmoothMappingTorus.fiberForm`, `TauCeti.SmoothMappingTorus.isClosed_fiberForm_iff`,
`TauCeti.SmoothMappingTorus.flow`, `TauCeti.Manifold.Orientation`; ContactGeometry Layer 2.

### 1.2 Reeb orbits and their linearized return maps

`Y` is compact, so `R` is complete (`TauCeti.isCompleteVectorField_of_compactSpace`) and has a
global flow (`TauCeti.globalFlow`). A Reeb orbit is a closed orbit of this flow: a `T`-periodic
trajectory with `T > 0`, taken modulo rotation, which is Tau Ceti's `Flow.ClosedOrbit`. It need not
be embedded (Hut09 §2.2; HT07 §1.1). The `k`-fold iterate `γ^k` has period `kT`. The action of an
orbit is `A(γ) = ∫_γ λ`, and it equals the period because `λ(R) = 1`. The linearized return map
`P_{γ, y} : (ξ_y, ω) → (ξ_y, ω)` is Tau Ceti's
`TauCeti.SmoothForm.IsStableHamiltonian.linearizedReturn` at time `T`. Define the following.

- `γ` is nondegenerate when `1` is not an eigenvalue of `P_γ`, and `(λ, ω)` is nondegenerate when
  every Reeb orbit, iterates included, is nondegenerate.
- `γ` is positive hyperbolic, negative hyperbolic or elliptic when the eigenvalues of `P_γ` are
  real and positive, real and negative, or on the unit circle (Hut09 §2.2).

Prove the following.

- `P_γ` is a symplectic linear map. Its characteristic polynomial does not depend on the base
  point, and `P_{γ^k} = P_γ^k`.
- `det(1 − P) = 2 − tr P` on `Sp(2, ℝ)`. A nondegenerate `γ` is positive hyperbolic exactly when
  `tr P_γ > 2`, which happens exactly when `ε(γ) = −1`.
- If `γ` is negative hyperbolic, then every even iterate is positive hyperbolic.
- *Contact interface.* For a contact form, nondegeneracy of `γ` is Tau Ceti's
  `TauCeti.SmoothForm.IsContactForm.IsNondegenerateOrbit`.
- *Finiteness.* A nondegenerate contact form has finitely many orbits of action at most `L`
  (`TauCeti.SmoothForm.IsContactForm.finite_setOf_closedOrbit_isPrimitive_and_period_le`).
- *Mapping-torus interface.* The orbits of the suspension flow of degree `p` are the periodic
  orbits of `φ` of period `p` (`TauCeti.SmoothMappingTorus.closedOrbit`), and `P_γ` is conjugate to
  `dφ^p`. If `φ` is `d`-nondegenerate (`TauCeti.IsNondegenerateUpToPeriod φ d`), there are finitely
  many orbits of degree at most `d`
  (`TauCeti.IsNondegenerateUpToPeriod.finite_setOf_range_closedOrbit`).

**Checks.**

- `diag(2, 1/2)` has trace `5/2` and `det(1 − P) = −1/2 = 2 − 5/2`, so it is positive hyperbolic.
- `diag(−2, −1/2)` has `det(1 − P) = 9/2 = 2 + 5/2`, so `ε = +1`, and its square is positive
  hyperbolic.
- The rotation by `2π/5` has `det(1 − P) = 2 − 2 cos(2π/5) ≈ 1.38 > 0`.
- `P = −1` is nondegenerate, but `P² = 1` is degenerate. So the standing hypothesis excludes the
  eigenvalue `−1`. That is the only case in which Hut09 (eigenvalues on the unit circle: elliptic)
  and Hut02 §1.2 (real eigenvalues: hyperbolic) disagree.
- On `∂E(a, b)` with `a/b` irrational there are exactly two embedded orbits (HutLN, Example 1.8;
  §3.7). `γ₁ = {z₂ = 0}` has action `a` and `γ₂ = {z₁ = 0}` has action `b`, and both are elliptic.
  For `a = b` every orbit has period `a` and every linearized return map is the identity.
- The irrational rotation of `S²` has two fixed points and no other periodic points. Its mapping
  torus has exactly two embedded orbits, both elliptic of degree `1`.

*Needs:* 1.1; Tau Ceti `Flow.ClosedOrbit`, `TauCeti.globalFlow`,
`TauCeti.isCompleteVectorField_of_compactSpace`,
`TauCeti.SmoothForm.IsStableHamiltonian.linearizedReturn`,
`TauCeti.SmoothForm.IsStableHamiltonian.isSymplectomorphism_linearizedReturnEquiv`,
`TauCeti.SmoothForm.IsStableHamiltonian.linearizedReturn_natCast_mul`,
`TauCeti.SmoothForm.IsStableHamiltonian.charpoly_linearizedReturn_eq_of_flowOf`,
`TauCeti.SmoothForm.IsContactForm.IsNondegenerateOrbit`, `TauCeti.SmoothMappingTorus.closedOrbit`,
`TauCeti.IsNondegenerateUpToPeriod`; SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3.

### 1.3 Orbit sets

An orbit set is a finite set of pairs `α = {(αᵢ, mᵢ)}`, where the `αᵢ` are distinct embedded Reeb
orbits and the `mᵢ` are positive integers. Equivalently, it is a finitely supported function from
embedded orbits to `ℕ` (Hut09, Definition 2.4; Hut02, Definition 1.1). Define the following.

- `α` is admissible when `mᵢ = 1` for every hyperbolic `αᵢ` (HS06, Definition 11.6). Admissible
  orbit sets are the ECH and PFH generators.
- The homology class is `[α] = Σ mᵢ [αᵢ] ∈ H₁(Y; ℤ)`. The class of an orbit is the image of its
  loop (`TauCeti.HurewiczOne.loopClass`).
- The action is `A(α) = Σ mᵢ A(αᵢ)` (HutLN §1.4, item 3), and the Lefschetz sign is `ε(α)`.
- On a mapping torus, the degree is `d(α) = Σ mᵢ pᵢ`, where `pᵢ` is the period of `αᵢ` (Hut02,
  Definition 1.1). It is the pairing of `[α]` with the time class
  (`TauCeti.SmoothMappingTorus.timePeriodHom`).
- The product `αβ` adds multiplicities, as in CGH1 §2.2's `γ ↦ eγ`.

Prove the following.

- `[αβ] = [α] + [β]`, `A(αβ) = A(α) + A(β)` and `d(αβ) = d(α) + d(β)`. If `αβ` is admissible, then
  `ε(αβ) = ε(α) ε(β)`.
- For a nondegenerate contact form, the admissible orbit sets of action below `L` form a finite
  set. For a `d`-nondegenerate `φ`, the orbit sets of degree `d` form a finite set.

**Checks.**

- On `∂E(1, √2)` the orbit sets of action below `3` are `∅, γ₁, γ₂, γ₁², γ₁γ₂, γ₂²`, with actions
  `0, 1, 1.414…, 2, 2.414…, 2.828…`. `γ₁³` has action exactly `3` and is excluded.
- For a positive hyperbolic `h`, `{(h, 2)}` is an orbit set but not admissible. `{(h, 1)}` is
  admissible with `ε = −1`, and the product `h · h` is not admissible.
- For the irrational rotation of `S²` with poles `γ₊, γ₋`, the orbit sets of degree `d` are
  `γ₊^m γ₋^{d−m}` for `0 ≤ m ≤ d`. There are `d + 1` of them.
- The empty orbit set has `[∅] = 0`, `A(∅) = 0`, `ε(∅) = 1` and degree `0`.

*Needs:* 1.2; Mathlib `Finsupp`; Tau Ceti `TauCeti.HurewiczOne.loopClass`,
`TauCeti.SmoothMappingTorus.timePeriodHom`.

### 1.4 Relative classes between orbit sets

A weighted link is a finite formal sum of disjoint embedded oriented circles with positive integer
weights. An embedded oriented loop `K` is positively transverse to `ξ` when `λ(K̇) > 0` at every
point. Then `ξ|K` is a complement of `TK`, and the orientations of `K` and of `ξ` give that of `Y`,
so `ξ|K` is the oriented normal bundle of `K` (Hut09 §3.3 treats such transversal links, for a
stable Hamiltonian structure). A weighted link is positively transverse when its components are.
Reeb orbits are positively transverse, because `λ(R) = 1`, so orbit sets are positively transverse
weighted links. So is a multiple `d·γ₀` of a loop with `dt(γ̇₀) > 0` on a mapping torus (5.3),
which need not be a Reeb orbit. For weighted links `α` and `β` with support `|α| ∪ |β|`, define
`H₂(Y, α, β)` as the set of classes `Z ∈ H₂(Y, |α| ∪ |β|; ℤ)` whose boundary in
`H₁(|α| ∪ |β|; ℤ)` is `Σ mᵢ[αᵢ] − Σ nⱼ[βⱼ]`.
This is the chain-level set of Hut09, Definition 2.5: 2-chains with boundary `Σ mᵢ αᵢ − Σ nⱼ βⱼ`
modulo boundaries of 3-chains. It also agrees with HutLN §3.1. Prove the following.

- The chain-level set of Hut09 maps bijectively onto `H₂(Y, α, β)`. The fundamental chain of a
  parametrized circle is unique up to boundaries in the circle, because `H₂(S¹) = 0`.
- `H₂(Y, α, β)` is nonempty exactly when `[α] = [β]` in `H₁(Y)`. `H₂(Y)` acts on it freely and
  transitively, by the exact sequence of the pair and `H₂(|α| ∪ |β|) = 0`.
- Concatenation `H₂(Y, α, β) × H₂(Y, β, γ) → H₂(Y, α, γ)` is associative and equivariant, and
  reversal sends `Z` to `−Z ∈ H₂(Y, β, α)`.
- For `c ∈ H²(Y; ℤ)` and `Z, Z′` in the same set, `⟨c, Z − Z′⟩` is defined, and so is
  `(Z − Z′) · Γ` for `Γ ∈ H₁(Y)`.

**Checks.**

- `H₂(S³) = 0`, so `H₂(S³, α, ∅)` is a single class for every `α`.
- On `S¹ × S²` with `α = β = γ₊` of degree `1`, `H₂(Y, γ₊, γ₊) = {k[S²]}` is a copy of `ℤ`.
- On `S¹ × S²`, `H₂(Y, γ₊, ∅)` is empty, because `[γ₊] · [S²] = 1 ≠ 0`.

*Needs:* 1.3; AlgebraicTopology §2.1 (relative singular homology of pairs) and §6.4 (Poincaré
duality, which defines the pairing `A · Γ = ⟨PD(Γ), A⟩` of the Conventions); Mathlib
`AlgebraicTopology.singularHomologyFunctor`.

### 1.5 Symplectic cobordisms and admissible almost complex structures

Let `(Y₊, λ₊, ω₊)` and `(Y₋, λ₋, ω₋)` be stable Hamiltonian structures. A symplectic cobordism
from `Y₊` to `Y₋` is `X = E₋ ∪ X̄ ∪ E₊` with ends `E₊ = [0, ∞) × Y₊` and `E₋ = (−∞, 0] × Y₋`. Here
`(X̄, ω)` is a compact symplectic four-manifold with `∂X̄ = −Y₋ ⊔ Y₊` and `ω|Y± = ω±`. The core
`X̄` may be empty only when the two ends are equal, and then `X = ℝ × Y` is the symplectization
(Hut09, Definition 4.1).

An almost complex structure `J` on `X` is admissible when it satisfies these conditions (Hut09,
Definition 4.2).

- On `E±`, `J` is invariant under translation in `s`, and at each point `(s, y)` it is a
  cylindrical complex structure for `(λ±, ω±)` at `y` (Tau Ceti's
  `Module.Dual.IsCylindricalComplexStructure` on `ℝ × T_y Y±`): `J ∂_s = R±`, and `J ξ± = ξ±`
  compatibly with `ω±`. Its hypothesis `Module.Dual.IsContact` holds at every point of a stable
  Hamiltonian structure, because `λ ≠ 0` and `ω` is nondegenerate on `ξ`.
- On `X̄`, `J` is tamed by `ω` (`TauCeti.SmoothTwoForm.Tames`).

On a symplectization these conditions are those of HutLN §1.3, HT07 Definition 1.1, CGHS §3.1 and
CGH1 Definition 3.2.1. HS05 §2 asks only for invariance, `J ∂_s = R` and tameness by
`ω + ds ∧ dt`, without `J ξ = ξ`. Prove that the first four variants agree and imply HS05's.

- HT07's `dλ(v, Jv) ≥ 0` is equivalent to `> 0` for `v ≠ 0`, because `J` has no real eigenvector
  and `dλ|ξ` is nondegenerate.
- On a rank-two `ξ`, `J² = −1` forces `det J = 1`, hence `ω(Ju, Jv) = ω(u, v)`. So compatibility is
  equivalent to CGHS's positivity `ω(v, Jv) > 0`, and the invariance condition in the cylindrical
  predicate follows from the others.
- For a cylindrical `J` and `v = a∂_s + bR + w` with `w ∈ ξ`, Tau Ceti has
  `(ds ∧ λ + ω)(v, Jv) = a² + b² + ω(w, Jw)`
  (`Module.Dual.IsCylindricalComplexStructure.symplectizationForm_apply_eq`) and the compatibility
  of `J` with `ds ∧ λ + ω` (`Module.Dual.IsCylindricalComplexStructure.compatible`). Prove the
  converse: if `J ∂_s = R`, `J ξ = ξ` and `J` is tamed by `ds ∧ λ + ω`, then `ω(w, Jw) > 0` for
  every nonzero `w ∈ ξ`, since `ω(w, Jw)` is the value of `ds ∧ λ + ω` on `(w, Jw)`. So tameness
  by `ds ∧ λ + ω` (CGH1 Definition 3.2.1) is equivalent to positivity on `ξ`. In the contact case
  the same holds for `d(e^s λ) = e^s(ds ∧ λ + dλ)`.

On a mapping torus `Y_φ`, an almost complex structure on `ℝ × Y_φ` is weakly admissible when it is
admissible for some stable Hamiltonian structure `(α, ω_φ)` that induces the same orientation as
`(dt, ω_φ)` (CGHS §3.1.1). Admissible structures are weakly admissible. By 1.1 (same 2-form), the
Reeb field of `(α, ω_φ)` is a positive multiple of `∂_t`, so it has the same orbits.

**Checks.**

- On `ℝ²` with `ω₀ = dx ∧ dy`, the counterclockwise quarter turn `J₀` has `ω₀(e₁, J₀e₁) = 1`, while
  `−J₀`, also a complex structure, gives `−1`. So compatibility excludes `−J₀`.
- In a frame `(∂_s, R, e₁, e₂)` with `ω(e₁, e₂) = 1`, put `J ∂_s = R`, `J e₁ = e₂ + εR` and
  `J e₂ = −e₁ + ε∂_s`. Then `J² = −1`, and `(ds ∧ λ + ω)(v, Jv) = a² + b² + x² + y² + ε(ax − by)`
  for `v = a∂_s + bR + xe₁ + ye₂`, which is positive for `|ε| < 1`. So `J` satisfies HS05's
  conditions but does not preserve `ξ`.
- `ω(v, Jv) = ω(w, Jw)` vanishes exactly on `span(∂_s, R)`, while `(ds ∧ λ + ω)(v, Jv)` vanishes
  only at `v = 0`.
- `(2 dt, ω_φ)` is stable Hamiltonian with Reeb field `∂_t/2`. A `J` admissible for it has
  `J ∂_s = ∂_t/2 ≠ ∂_t`, so it is weakly admissible but not admissible for `(dt, ω_φ)`.

*Needs:* 1.1; Tau Ceti `TauCeti.SmoothAlmostComplexStructure`, `TauCeti.SmoothTwoForm.Tames`,
`TauCeti.SmoothForm.symplectization`, `Module.Dual.IsContact`,
`Module.Dual.IsCylindricalComplexStructure`,
`Module.Dual.IsCylindricalComplexStructure.symplectizationForm_apply_eq`,
`Module.Dual.IsCylindricalComplexStructure.compatible`; HeegaardFloer §4.1 (F2.1); ContactGeometry
§4.1.

### Examples

The ellipsoids `∂E(a, b)`; the round sphere `S³` as a degenerate case; mapping tori of irrational
rotations of `S²`; `S¹ × S²` and `T³` with `(dt, σ)`; the interpolation `α_ς` of CGH1 §3.1.

### Dependencies

1.1 uses Tau Ceti's stable Hamiltonian structures, contact forms and smooth mapping tori, and
ContactGeometry Layer 2. 1.2 uses 1.1, Tau Ceti's flows, closed orbits and linearized return maps,
and SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3. 1.3 uses 1.2. 1.4 uses 1.3 and
AlgebraicTopology §§2.1, 6.4. 1.5 uses 1.1, Tau Ceti's almost complex and cylindrical
complex structures and HeegaardFloer §4.1.

## Layer 2: Trivializations, Conley–Zehnder indices and braids

### 2.1 Trivializations along orbits and the Conley–Zehnder index

For a Reeb orbit `γ : ℝ/Tℤ → Y`, `T(γ)` is the set of homotopy classes of symplectic trivializations
`τ : γ*ξ → (ℝ/Tℤ) × (ℝ², ω₀)`. It is a `ℤ`-torsor with the convention of the Conventions. For an
embedded loop `K` positively transverse to `ξ` (1.4), `T(K)` is defined in the same way and is a
`ℤ`-torsor with the same convention (Hut09 §3.3 calls such a class a framing). No Conley–Zehnder
index is attached to `K` unless it is a Reeb orbit. With respect to `τ`, the linearized flow gives a
path `ψ_τ(t)` of symplectic matrices from `1` to `P_γ`. `CZ_τ(γ^k)` is Tau Ceti's
`TauCeti.SymplecticForm.conleyZehnderIndex` for `ω₀` of `ψ_τ` on `[0, kT]` (Hut09 §2.3). For an
orbit set, `μ_τ(α) = Σᵢ Σ_{k≤mᵢ} CZ_τ(αᵢ^k)` (Hut09, Notation 2.13). Prove the following.

- `CZ_τ(γ^k)` is an integer when `γ^k` is nondegenerate, and it depends only on the class of `τ`.
- *Hyperbolic orbits.* There is an integer `n` with `CZ_τ(γ^k) = kn`, and `n` is even exactly when
  `γ` is positive hyperbolic (Hut09 (2.2)).
- *Elliptic orbits.* `τ` is homotopic to a trivialization in which the flow rotates by `2πθ`, and
  `CZ_τ(γ^k) = 2⌊kθ⌋ + 1` with `θ` irrational (Hut09 (2.3); HutLN (3.2)). Changing `τ` by one unit
  changes `θ` by an integer: `θ_{τ′} = θ_τ − (τ′ − τ)`.
- *Change of trivialization.* `CZ_τ(γ^k) − CZ_{τ′}(γ^k) = 2k(τ′ − τ)` (Hut09 (2.4)), and
  `μ_τ(α) − μ_{τ′}(α) = Σ (mᵢ² + mᵢ)(τ′ᵢ − τᵢ)` (Hut09 (2.12)).
- *Parity.* `(−1)^{CZ_τ(γ) + 1} = ε(γ)`, from Tau Ceti's
  `TauCeti.GLSymplectic.sign_det_one_sub_eq_negOnePow` with `n = 1`.

**Checks.**

- For small `ε > 0`, the path `exp(εtJ₀)`, a rotation in the positive direction of `ω₀`, has index
  `1`; HeegaardFloer's F1.4 convention gives `−1`.
- For `θ = 1/√2`, the indices of `γ, γ², γ³, γ⁴` are `1, 3, 5, 5`.
- With `τ′ = ρ⁻¹ ∘ τ`, `θ′ = 1/√2 − 1` and `CZ_{τ′}(γ) = 2⌊−0.29…⌋ + 1 = −1 = 1 − 2`.
- With `m = 2` and `θ = 1/√2`, `μ_τ = 1 + 3 = 4` and `μ_{τ′} = −1 + (2⌊−0.58…⌋ + 1) = −2`. The
  difference `6` equals `(m² + m)(τ′ − τ)`.
- For a positive hyperbolic orbit whose eigenspaces do not rotate in `τ`, `n = 0` and every iterate
  has index `0`: even, with `ε = −1`. For a negative hyperbolic orbit with `n = 1`,
  `CZ(γ) = 1` and `CZ(γ²) = 2`.

*Needs:* 1.2; Tau Ceti `TauCeti.SymplecticForm.conleyZehnderIndex`,
`TauCeti.SymplecticForm.conleyZehnderIndex_eq_sigNeg_sub`,
`TauCeti.GLSymplectic.conleyZehnderIndex`,
`TauCeti.GLSymplectic.conleyZehnderIndex_map_ofUnitary_diagonalExpPath`,
`TauCeti.GLSymplectic.sign_det_one_sub_eq_negOnePow`, `TauCeti.SmoothForm.kerSymplecticForm`;
Mathlib `Matrix.J`.

### 2.2 Braids around an orbit: writhe and linking

Let `γ` be an embedded Reeb orbit or, more generally, an embedded loop positively transverse to
`ξ` (1.4). A braid around `γ` with `m` strands is an oriented link `ζ` in a tubular neighbourhood
`N` of `γ` such that the projection `ζ → γ` is an orientation-preserving submersion of degree `m`
(Hut09, Definition 2.7, for orbits). Since `ξ|γ` is the oriented normal bundle of `γ`, a
trivialization `τ ∈ T(γ)` identifies `N` with `S¹ × D²`, and Hut09's embedding `φ_τ` carries it
into `ℝ³`. Define the following, with the sign convention of the Conventions.

- The writhe `w_τ(ζ)` is the writhe of `φ_τ(ζ)` (Hut09, Definition 2.8).
- The linking number `ℓ_τ(ζ₁, ζ₂)` of disjoint braids is half the signed count of crossings
  between strands of `φ_τ(ζ₁)` and of `φ_τ(ζ₂)` (Hut09, Definition 2.9).
- The winding number is `η_τ(ζ) = ℓ_τ(ζ, γ)` (Hut09, Definition 2.10).

Prove the following.

- The writhe depends only on the isotopy class of `ζ` and on `τ ∈ T(γ)`.
- `w_τ(ζ) − w_{τ′}(ζ) = m(m − 1)(τ′ − τ)` (Hut09 (2.7)) and
  `ℓ_τ(ζ₁, ζ₂) − ℓ_{τ′}(ζ₁, ζ₂) = m₁m₂(τ′ − τ)` (Hut09 (2.8)).
- `w_τ(ζ₁ ∪ ζ₂) = w_τ(ζ₁) + w_τ(ζ₂) + 2ℓ_τ(ζ₁, ζ₂)` (Hut09 (2.9)).
- A one-strand braid has writhe `0`.
- `w_τ` and `ℓ_τ` are the writhe and linking number of GeometricTopology's Conventions, applied to
  `φ_τ(ζ)`.

Hut09 states (2.7)–(2.9) for orbits. Their proofs use only the identification of `N` with
`S¹ × D²` given by `τ`, so they hold for transverse loops as well.

**Checks.**

- *Half twist.* The strands `(x, y) = ±r(cos(θ/2), sin(θ/2))`, `θ ∈ [0, 2π]`, close to one
  component, whose projection has one crossing, at `θ = π`. There the strand with `y = −r` lies
  above, at height `r/2`. In the positive frame `(∂_R, ∂_θ)` of the plane, where `R = 1 + x/2`, the
  over-strand has direction `(r/4, 1)` and the under-strand `(−r/4, 1)`. Their cross product is
  `r/2 > 0`, so the crossing is right-handed and the writhe is `1`.
- *Full twist.* A full counterclockwise twist of two strands has `w = 2`, single strands have
  `w = 0`, and so `ℓ = 1` by (2.9). This is the positive Hopf link.
- Changing to `τ′ = ρ⁻¹ ∘ τ` untwists the full twist: `2 − m(m − 1) = 0` for `m = 2`.
- The orientation-reversing identification `(θ, x, y) ↦ ((1 + x) cos θ, (1 + x) sin θ, y)` would
  give the half twist writhe `−1`.

*Needs:* 2.1; GeometricTopology Conventions and §4.2 (diagrams, crossing signs and braid closures).

### 2.3 Admissible representatives

Let `α, β` be positively transverse weighted links (1.4), for instance orbit sets, and let
`Z ∈ H₂(Y, α, β)`. An admissible representative of `Z` is a smooth map `f : S → [−1, 1] × Y` on a
compact oriented surface with boundary, with three properties (Hut09, Definition 2.11, for orbit
sets).

- The boundary goes to the two ends. Over `{1} × αᵢ` it is a union of covers of total degree `mᵢ`,
  oriented like `αᵢ`. Over `{−1} × βⱼ` it is a union of covers of total degree `nⱼ`, oriented
  against `βⱼ`.
- Composed with the projection to `Y`, `f` represents `Z`.
- `f` embeds the interior of `S` and meets `{±1} × Y` transversely.

For small `ε`, the slices `S ∩ ({±(1 − ε)} × Y)` are braids `ζᵢ⁺` around `αᵢ` and `ζⱼ⁻` around
`βⱼ`. They are well defined up to isotopy. The asymptotic writhe is
`w_τ(S) = Σ w_τ(ζᵢ⁺) − Σ w_τ(ζⱼ⁻)` (Hut02 §3.1). A `τ`-representative is one whose end braids are
`τ`-trivial parallel strands in distinct rays (Hut02, Definition 2.3). Prove the following.

- Every class has an admissible representative and a `τ`-representative.
- The end braids are well defined up to isotopy.

**Checks.**

- The trivial cylinder `[−1, 1] × γ` is an admissible representative of the zero class in
  `H₂(Y, γ, γ)`, but not a `τ`-representative, because its projection to `Y` has rank one. The band
  `{(s, γ(t) + ε(1 − s²) v(t))}`, for a `τ`-constant unit vector `v`, is a `τ`-representative. Two
  such bands in different directions meet only on the boundary, so `Q_τ(0) = 0`.
- The union of two such bands represents `0` in `H₂(Y, γ², γ²)`. The doubled cylinder
  `2([−1, 1] × γ)` is not embedded on the interior, so it is not admissible.
- A positive end whose braid is the counterclockwise half twist contributes `+1` to `w_τ(S)`, and a
  negative end with the same braid contributes `−1`. A `τ`-representative has `w_τ(S) = 0`.

*Needs:* 1.4, 2.2.

### Examples

The two orbits of `∂E(1, √2)` with `θ₁ = 1/√2` and `θ₂ = √2`; hyperbolic orbits with `n = 0` and
`n = 1`; two-strand half and full twists; the trivial cylinder and its two-fold push-off.

### Dependencies

2.1 uses 1.2 and Tau Ceti's Conley–Zehnder indices. 2.2 uses 2.1 and GeometricTopology's
Conventions and §4.2. 2.3 uses 1.4 and 2.2.

## Layer 3: The ECH index

### 3.1 The relative first Chern number

Let `α, β` be positively transverse weighted links (1.4), for instance orbit sets, let
`Z ∈ H₂(Y, α, β)`, and let `τ` be trivializations over the components of `α` and `β`. The relative
first Chern number `c_τ(Z) ∈ ℤ` is the signed count of zeros of a generic section `ψ` of `f*ξ`,
where `f : S → Y` represents `Z`. On `∂S` the section must be nonvanishing with winding number zero
relative to `τ` (Hut09, Definition 2.6, for orbit sets). Prove the following.

- `c_τ(Z)` is well defined.
- `c_τ(Z) − c_τ(Z′) = ⟨c₁(ξ), Z − Z′⟩`, where `c₁(ξ)` is the Euler class of the oriented plane
  field `ξ` (Hut09 (2.5)).
- `c_τ(Z) − c_{τ′}(Z) = Σ mᵢ(τᵢ⁺ − τᵢ⁺′) − Σ nⱼ(τⱼ⁻ − τⱼ⁻′)` (Hut09 (2.6)).
- *Additivity.* If `W ∈ H₂(Y, β, γ)` and the trivializations over the components of `β` agree,
  then `c_τ(Z + W) = c_τ(Z) + c_τ(W)` (Hut02 §3.3, proof of Proposition 1.6(b)). With
  `c_τ(0) = 0` this gives `c_τ(−Z) = −c_τ(Z)` for the reversed class `−Z ∈ H₂(Y, β, α)`.

Hut09 states these for orbit sets. The proofs use the ends only through the trivializations `τ`,
so they hold for positively transverse weighted links.

**Checks.**

- The zero class in `H₂(Y, α, α)` has `c_τ = 0`.
- On `∂E(a, b)` with the standard trivialization, `c_τ(γ₁^{m₁}γ₂^{m₂}) = m₁ + m₂` (HutLN,
  Exercise 3.10). With `τ′ = ρ⁻¹ ∘ τ` on `γ₁`, `c_{τ′}(γ₁) = 1 + 1 = 2`.
- On `S¹ × S²` with `ξ = TS²`, replacing `Z` by `Z + [S²]` raises `c_τ` by `χ(S²) = 2`.

*Needs:* 1.4, 2.1; CharacteristicClasses §2.2 (C2.2, Euler classes) and §2.3 (C2.3, transverse
sections and local indices).

### 3.2 The relative intersection pairing

Let `α, β, α′, β′` be positively transverse weighted links (1.4), for instance orbit sets, with
trivializations `τ` over all their components, and let `Z ∈ H₂(Y, α, β)` and
`Z′ ∈ H₂(Y, α′, β′)`. Choose admissible representatives `S, S′` whose interiors are transverse and
disjoint near the boundary. The linking term is
`ℓ_τ(S, S′) = Σ ℓ_τ(ζᵢ⁺, ζᵢ⁺′) − Σ ℓ_τ(ζⱼ⁻, ζⱼ⁻′)`, and the relative intersection pairing is
`Q_τ(Z, Z′) = #(Ṡ ∩ Ṡ′) − ℓ_τ(S, S′)` (Hut09, Definition 2.12). Here `#` is the signed count of
transverse intersection points. Put `Q_τ(Z) = Q_τ(Z, Z)`. Prove the following.

- `Q_τ` is well defined and symmetric (Hut02, Lemma 2.5).
- `Q_τ(Z₁, Z′) − Q_τ(Z₂, Z′) = (Z₁ − Z₂) · [α′]` (Hut09 (2.10)), hence
  `Q_τ(Z + A) = Q_τ(Z) + 2A · Γ` for `A ∈ H₂(Y)`.
- `Q_τ(Z, Z′) − Q_{τ′}(Z, Z′) = Σ mᵢm′ᵢ(τᵢ⁺ − τᵢ⁺′) − Σ nⱼn′ⱼ(τⱼ⁻ − τⱼ⁻′)` (Hut09 (2.11)).
- *Representative formula.* For every admissible representative `S` of `Z`, with normal bundle
  `N`, `c₁(N, τ) = w_τ(S) + Q_τ(Z)` (Hut02, Proposition 3.1(b), (13)).
- *Additivity.* If `W ∈ H₂(Y, β, γ)` and the trivializations over the components of `β` agree,
  then `Q_τ(Z + W) = Q_τ(Z) + Q_τ(W)`, by gluing `τ`-representatives along their common end
  (Hut02 §3.3, proof of Proposition 1.6(b)). With `Q_τ(0) = 0` this gives `Q_τ(−Z) = −Q_τ(Z)`.

Hut09 and Hut02 state these for orbit sets. The proofs use the end braids only through the
identification of 2.2 given by `τ`, so they hold for positively transverse weighted links.

**Checks.**

- The zero class in `H₂(Y, α, α)` has `Q_τ = 0`: two families of `τ`-trivial push-offs do not meet
  and have total linking `0`.
- On `∂E(a, b)`, `Q_τ(γ₁^{m₁}γ₂^{m₂}) = 2m₁m₂` (HutLN, Exercise 3.10). For `γ₁γ₂` this is `2`,
  twice the linking number of the Hopf link formed by `γ₁` and `γ₂`.
- On `S¹ × S²`, `Q_τ(Z + [S²]) − Q_τ(Z) = 2[S²] · Γ = 2d`.
- With `τ′ = ρ⁻¹ ∘ τ` on `γ₁` and `m₁ = 1`, `Q_{τ′}(γ₁) = 0 + 1 = 1`.

*Needs:* 2.2, 2.3, 3.1; AlgebraicTopology §6.4.

### 3.3 The ECH index and its gradings

Let `α, β` be orbit sets with `[α] = [β] = Γ` and `Z ∈ H₂(Y, α, β)`. The ECH index is
`I(α, β, Z) = c_τ(Z) + Q_τ(Z) + μ_τ(α) − μ_τ(β)` (Hut09, Definition 2.14; HutLN, Definition 3.5).
Prove the following.

- *Independence of `τ`.* By (2.6), (2.11) and (2.12), a one-unit change on a positive end of
  multiplicity `m` changes the three terms by `m`, `m²` and `−(m² + m)`. The total is `0`.
- *Additivity.* `I(α, β, Z) + I(β, γ, W) = I(α, γ, Z + W)` (Hut09, Remark 2.16).
- *Index ambiguity.* `I(Z) − I(Z′) = ⟨c₁(ξ) + 2 PD(Γ), Z − Z′⟩` (Hut09 §2.8; HutLN (3.6)). So the
  relative index `I(α, β) ∈ ℤ/d(Γ)` is defined (Hut09, Definition 2.15).
- *Parity.* For admissible `α, β`, `(−1)^{I(α, β, Z)} = ε(α) ε(β)` (HutLN (3.7); Hut02,
  Proposition 1.6(c)).
- *Absolute gradings.* When `Γ = 0`, `|α| = I(α, ∅)` is a canonical `ℤ/d(0)` grading with `∅` in
  degree `0`. For every `Γ`, the parity of the number of positive hyperbolic orbits is a canonical
  `ℤ/2` grading (HutLN, Remarks 3.9).
- *Twisted grading.* Fix a reference cycle `ρ`: a weighted link with `[ρ] = Γ`, positively
  transverse to `ξ` (1.4), with a trivialization `τ₀` of `ξ` over each of its components. For
  `Z ∈ H₂(Y, α, ρ)` put `I(α, Z) = c_τ(Z) + Q_τ(Z) + μ_τ(α)` (CGHS (22)), where `c_τ` and `Q_τ` are
  those of 3.1 and 3.2 for the positively transverse weighted links `α` and `ρ`, with `τ₀` over
  `ρ`. By the computation for independence of `τ`, `I(α, Z)` does not depend on the
  trivializations over `α`; it depends on `ρ` and `τ₀` (CGHS §3.3). If `Z, Z′` are classes for
  `α, β`, then `I(α, Z) − I(β, Z′) = I(α, β, Z − Z′)` (CGHS §3.3, from Hut02, Proposition 1.6).
  Indeed `Z − Z′` is `Z + (−Z′)` with `−Z′ ∈ H₂(Y, ρ, β)`, so the additivity and reversal of
  `c_τ` and `Q_τ` across the common end `ρ` (3.1, 3.2) give `c_τ(Z − Z′) = c_τ(Z) − c_τ(Z′)` and
  `Q_τ(Z − Z′) = Q_τ(Z) − Q_τ(Z′)`.
- *Ellipsoid.* On `∂E(a, b)` with `a/b` irrational and the standard trivialization,
  `I(γ₁^{m₁}γ₂^{m₂}, ∅) = 2((m₁ + 1)(m₂ + 1) − 1 + Σ_{k≤m₁} ⌊ka/b⌋ + Σ_{k≤m₂} ⌊kb/a⌋)` (HutLN
  (3.12)). This index is a bijection from orbit sets onto `2ℕ` (HutLN, Exercise 3.11 and (3.13)).

**Checks.**

- On `∂E(1, √2)` the indices of `γ₁, γ₂, γ₁², γ₁γ₂, γ₂², γ₁³` are `2, 4, 6, 8, 10, 12`. Ordered by
  action, the orbit sets take the even numbers in order.
- With the F1.4 sign of the Conley–Zehnder index, `I(γ₁, ∅) = 1 + 0 − 1 = 0`. This collides with
  `I(∅, ∅) = 0`, and the bijection fails.
- In the shifted trivialization `τ′` on `γ₁`, the terms are `c = 2`, `Q = 1` and `μ = −1`, so
  `I = 2`, unchanged.
- On the mapping torus of a closed surface `Σ`, `⟨c₁(ξ) + 2 PD(Γ), [Σ]⟩ = χ(Σ) + 2d`. This is
  `2 + 2d` for `S²`, `2d` for `T²` and `0` for genus `2` with `d = 1`. For the identity of the
  genus-two surface and `Γ = [S¹ × pt]`, the class vanishes on all of `H₂`, so the grading is by
  `ℤ`.
- On the ellipsoid every generator is elliptic, so `ε = 1` and all indices are even, as parity
  requires.
- *Reference cycle off the orbits.* Let `φ` rotate `S²` by `2πθ` about the axis through the poles
  `N` and `S`, with `0 < θ < 1` irrational, so that `dφ` turns `T_N S²` by `+2πθ` and `T_S S²` by
  `−2πθ` for the orientation `σ`. The map `[t, x] ↦ (t, R_{tθ} x)`, with `R_s` the rotation by
  `2πs`, identifies `Y_φ` with `S¹ × S²`, and `γ₊ = S¹ × {N}`, `γ₋ = S¹ × {S}`. Take `d = 1`,
  `γ₀ = S¹ × {q}` with `q` not a pole, which is positively transverse but not a Reeb orbit, and take
  over `γ₊`, `γ₋` and `γ₀` the constant frames of `T_N S²`, `T_S S²` and `T_q S²` in these
  coordinates. Then `CZ_τ(γ₊) = 2⌊θ⌋ + 1 = 1` and `CZ_τ(γ₋) = 2⌊−θ⌋ + 1 = −1`. The annulus `S¹ × a`
  over an embedded arc `a` from `q` to `N` represents `Z ∈ H₂(Y_φ, γ₊, γ₀)`. It has `c_τ(Z) = 0`,
  from the section `S¹ × a′` with `a′` the velocity of `a`, and `Q_τ(Z) = 0`, because two such
  annuli in `[−1, 1] × Y_φ`, over arcs with disjoint interiors, have disjoint interiors and unlinked
  constant end strands. So `I(γ₊, Z) = 1`, and likewise `I(γ₋, Z′) = −1` for the annulus `Z′` over
  an arc from `q` to `S`. The difference `2` equals `I(γ₊, γ₋, Z − Z′) = 0 + 0 + 1 − (−1)`, computed
  on the annulus over the arc from `S` through `q` to `N`. Both values are odd, as CGHS (24)
  requires for `d = 1`.

*Needs:* 2.1, 3.1, 3.2.

### 3.4 The ECH index in cobordisms

Let `X` be a cobordism as in 1.5, and let `α₊, α₋` be orbit sets whose classes agree in `H₁(X)`.
`H₂(X, α₊, α₋)` is the torsor of relative classes with boundary `Σ m⁺ᵢ {1} × α⁺ᵢ − Σ m⁻ⱼ {−1} ×
α⁻ⱼ`. When `X = ℝ × Y` it is canonically `H₂(Y, α₊, α₋)` (Hut09 §4.2). On the ends, `TX` is the
complex sum of `ξ±` and the complex line spanned by `∂_s` (with `J∂_s = R±`). `c_τ(Z)` is the
relative first Chern number of the determinant line of `TX` over `Z`, for the boundary
trivialization induced by `τ` on `ξ±` and by `∂_s` on the line (Hut09 §4.2). `Q_τ` is defined as
in 3.2. The
index is `I(Z) = c_τ(Z) + Q_τ(Z) + μ_τ(α₊) − μ_τ(α₋)` (Hut09, Definition 4.3). Prove the following.

- On a symplectization these definitions agree with 3.1–3.3.
- For a closed class `C ∈ H₂(X)`, `I(C) = ⟨c₁(TX), C⟩ + C · C` (Hut09, Example 4.8).

**Checks.**

- In `ℂP²`, a line has `⟨c₁, L⟩ = 3` and `L · L = 1`, so `I = 4`. In the blow-up of `ℂP²` at a
  point, the exceptional sphere has `⟨c₁, E⟩ = 1` and `E · E = −1`, so `I = 0`. No class of `ℂP²`
  itself has square `−1`, since its intersection form is `(1)`.
- The closed adjunction formula `⟨c₁, C⟩ = χ(C) + C · C − 2δ` (Hut09, Example 4.10, (4.2)) holds
  for both embedded spheres:
  `3 = 2 + 1` and `1 = 2 − 1`.

*Needs:* 1.5, 3.3.

### Examples

The ellipsoid indices; the fibre values `χ(Σ) + 2d`; the twisted grading of the rotation of `S²`
with a reference loop off the orbits; the line in `ℂP²` and the exceptional sphere in its blow-up
at a point.

### Dependencies

3.1 uses 1.4, 2.1 and CharacteristicClasses §§2.2–2.3. 3.2 uses 2.2, 2.3, 3.1 and
AlgebraicTopology §6.4. 3.3 uses 2.1, 3.1 and 3.2. 3.4 uses 1.5 and 3.3.

## Layer 4: Holomorphic curves and currents

### 4.1 Holomorphic curves with ends at Reeb orbits

Let `X` carry an admissible `J`. A holomorphic curve is a `J`-holomorphic map
`u : (Ċ, j) → (X, J)` from a punctured compact Riemann surface, possibly disconnected and
nonconstant on each component (`TauCeti.IsPseudoholomorphic`). It is taken modulo biholomorphisms
of the domain. Each puncture is one of two kinds (Hut09 §4.3; HutLN §3.1; HT07 §1.1).

- A positive end at `γ^k` is asymptotic to `[0, ∞) × γ^k`: its `s`-coordinate tends to `+∞`, and
  its slices converge in `C^∞` to a parametrization of `γ^k`.
- A negative end is defined analogously.

Define the following.

- A curve is multiply covered when, on some union of components, it factors through a branched
  cover of degree greater than `1`; otherwise it is simple (Hut09, Definition 4.4). It is
  irreducible when its domain is connected.
- The trivial cylinder over `γ` is `ℝ × γ`.
- `M(α₊, α₋)` is the set of curves with positive ends at the `α⁺ᵢ` of total multiplicity `m⁺ᵢ`,
  negative ends of total multiplicity `m⁻ⱼ`, and no other ends. The relative class
  `[u] ∈ H₂(X, α₊, α₋)` is formed using `[0, ∞) ≅ [0, 1)` (Hut09, Definitions 4.5–4.6).
- The Fredholm index is `ind(C) = −χ(C) + 2c_τ(C) + μ⁰_τ(C)`. Here `μ⁰_τ(C)` adds `CZ_τ(γ^q)` over
  the positive ends, each at `γ^q` for its own `q`, and subtracts the same sum over the negative
  ends (Hut09, Notation 4.11 and Definition 4.12; HutLN (3.1)).

Prove the following.

- `ind(C)` does not depend on `τ`. At a positive end of multiplicity `q`, a change of `τ` gives
  `2c_τ − 2c_{τ′} = 2q(τ − τ′)` and `μ⁰_τ − μ⁰_{τ′} = 2q(τ′ − τ)`.
- *Positivity.* In a symplectization with admissible `J`, `ω(v, Jv) = ω(w, Jw) ≥ 0` for every
  tangent vector, where `w` is the `ξ`-component of `v`. At each point this is Tau Ceti's
  `Module.Dual.IsCylindricalComplexStructure.apply_apply_snd_eq` and
  `Module.Dual.IsCylindricalComplexStructure.apply_apply_snd_nonneg`, and for a holomorphic map it
  makes the `ω`-energy density nonnegative (`TauCeti.SmoothForm.omegaEnergyDensity_nonneg`). Prove
  the equality case: `ω(v, Jv) = 0` exactly when `v` lies in `span(∂_s, R)` (CGHS, Lemma 3.3;
  HutLN §1.4, item 3). On a mapping torus the same holds for a weakly admissible `J` (1.5) with
  `ω = ω_φ`, since `J` is admissible for some `(α, ω_φ)` (CGHS §3.1.1, observation 4).
- *Stokes.* In the contact case, a curve from `α₊` to `α₋` has `∫_C dλ = A(α₊) − A(α₋) ≥ 0`.
- A closed `J`-curve in a contact symplectization is constant.

For contact ends the last two statements are those of SymplecticFieldTheory §1.3 for its stable
punctured maps. Here they are proved for the curves of this section, from the convergence of the
ends and the positivity above.

The relative adjunction formula `c_τ(C) = χ(C) + Q_τ(C) + w_τ(C) − 2δ(C)` for simple curves (Hut09,
Proposition 4.9; HutLN (3.3)) rests on the asymptotic description of the ends. Here `δ(C) ≥ 0`
counts the singular points of `C`, each weighted by the number of double points of a local
perturbation of `C` to an immersion, the local intersection multiplicity of HeegaardFloer §4.6e. It
is cited, not proved here. The index inequality `ind(C) ≤ I(C) − 2δ(C)` (Hut09, Theorem 4.15;
HutLN (3.8)) is also cited.

**Checks.**

- The trivial cylinder `ℝ × γ` has `χ = 0`, `c_τ = 0` and `μ⁰_τ = CZ_τ(γ) − CZ_τ(γ) = 0`, so
  `ind = 0`. Its `ω`-energy is `0`, because its tangent planes are `span(∂_s, R)`. The same holds
  for its unbranched `k`-fold cover, which is multiply covered.
- A plane in `ℝ × ∂E(1, √2)` with positive end at `γ₁` has
  `ind = −1 + 2 · 1 + 1 = 2 = I(γ₁, ∅)`. The adjunction formula reads `1 = 1 + 0 + 0 − 0`.
- On `S¹ × S²` with `(dt, σ)`, each fibre `{(s, t)} × S²` is a closed `J`-curve, since its tangent
  planes are `ξ`. So the constancy of closed curves needs the contact condition.

*Needs:* 1.5, 3.4; Tau Ceti `TauCeti.IsPseudoholomorphic`,
`Module.Dual.IsCylindricalComplexStructure.apply_apply_snd_eq`,
`Module.Dual.IsCylindricalComplexStructure.apply_apply_snd_nonneg`,
`TauCeti.SmoothForm.omegaEnergyDensity_nonneg`, `TauCeti.SmoothForm.omegaEnergy_trivialCylinder`
(the zero `ω`-energy of the trivial cylinder in the Checks); HeegaardFloer §4.6b (F2.6b), for the
local notion of a somewhere injective point, and §4.6e (F2.6e), for the positive local intersection
multiplicities of distinct simple `J`-branches that weight `δ(C)`. Their statements about closed
curves are not used.

### 4.2 Holomorphic currents and moduli spaces

A `J`-holomorphic current from `α` to `β` in `ℝ × Y` is a finite set `C = {(C_k, d_k)}` of
distinct irreducible somewhere injective curves `C_k` with positive integer multiplicities `d_k`.
It is asymptotic to `α` as `s → +∞` and to `β` as `s → −∞`: the ends of the `C_k` at covers of
`αᵢ`, weighted by `d_k`, have total multiplicity `mᵢ`, and likewise at `−∞` (HutLN §3.1). Define
the following.

- `[C] = Σ d_k [C_k]` and `I(C) = I(α, β, [C])`.
- `M(α, β)` is the set of currents, `ℝ` acts on it by translation, and
  `M_k(α, β) = {C : I(C) = k}`.
- `C` is somewhere injective when all `d_k = 1`, and embedded when moreover the `C_k` are embedded
  and pairwise disjoint.
- A connector over an orbit set is a union of branched covers of trivial cylinders (CGH1 §3.2).
- *Twisted currents.* For reference classes `Z ∈ H₂(Y, α, ρ)` and `Z′ ∈ H₂(Y, β, ρ)`, a current
  goes from `(α, Z)` to `(β, Z′)` when `Z′ + [C] = Z` (CGHS (23)).

Prove the following.

- Translation preserves `[C]` and `I`.
- A current is `ℝ`-invariant exactly when it is a union of trivial cylinders with multiplicities.
- If `Z′ + [C] = Z`, then `I(α, Z) − I(β, Z′) = I(C)`.

For generic `J` the structure of currents of index `0`, `1` and `2` (HutLN, Proposition 3.7) is
cited.

**Checks.**

- `{(ℝ × γ, 2)}` is a current from `{(γ, 2)}` to itself with `I = 0` and class `0`. It is not
  somewhere injective.
- *`I` is not additive under unions.* On `∂E(1, √2)`, adding the trivial cylinder over `γ₂` to a
  plane over `γ₁` gives a current from `γ₁γ₂` to `γ₂`. Its index is
  `I(γ₁γ₂, ∅) − I(γ₂, ∅) = 8 − 4 = 4`, not `2`. The excess `2` is twice the linking number of `γ₁`
  and `γ₂`; compare the union inequality of Hut09 (1.2).

*Needs:* 3.3, 4.1.

### Examples

Trivial cylinders and their covers; the plane over `γ₁` in `ℝ × ∂E(1, √2)`; the union of that
plane with `ℝ × γ₂`.

### Dependencies

4.1 uses 1.5, 3.4, Tau Ceti's pseudoholomorphic maps, cylindrical complex structures and energy
densities, and HeegaardFloer §§4.6b, 4.6e. 4.2 uses 3.3
and 4.1.

## Layer 5: Chain complexes

### 5.1 The ECH chain complex

Let `(λ, ω)` be a nondegenerate stable Hamiltonian structure on `Y`, `Γ ∈ H₁(Y)`, and `J` an
admissible almost complex structure on `ℝ × Y`. `J` is ECH-regular for `Γ` when two conditions
hold for all admissible `α, β` of class `Γ`.

- `M₁(α, β)/ℝ` is finite.
- For each `α`, only finitely many `β` have `M₁(α, β)` nonempty.

`ECC(Y, λ, Γ, J)` is the `𝔽₂`-vector space with basis the admissible orbit sets of class `Γ`. Its
differential is `∂α = Σ_β #(M₁(α, β)/ℝ) β` (HutLN §3.5).

Twisted complexes use a reference cycle `ρ`, a weighted link of class `Γ` (1.4), and a subgroup
`G ⊂ H₂(Y)`. Generators are pairs `(α, [Z])` with `Z ∈ H₂(Y, α, ρ)/G`, and
`∂(α, [Z]) = Σ_C (β, [Z − [C]])` over `C ∈ M₁(α, β)/ℝ`. This is a module over `𝔽₂[H₂(Y)/G]` (HS06,
Definitions 11.8–11.9; CGH1 §2.4; CGHS (23)). HS06 records the class from `ρ` to `α`, which is `−Z`.

Prove the following.

- The twisted complex with `G = H₂(Y)` is the untwisted complex.
- If `⟨∂α, β⟩ ≠ 0`, then `I(α, β) = 1` in `ℤ/d(Γ)` and `ε(β) = −ε(α)`.
- *Contact case.* If `⟨∂α, β⟩ ≠ 0`, then `A(α) ≥ A(β)` (HutLN (1.15)). So
  `ECC^L = span{α : A(α) < L}` is a subcomplex.

These results are cited:

- for a nondegenerate contact form, generic `J` is ECH-regular (HutLN §3.5 and Lemma 5.10);
- `∂² = 0` for generic `J` (HT07, Theorem 7.20; HutLN §5.4);
- the homology depends only on `(Y, ξ, Γ)`. HutLN §1.3 deduces this from Taubes's isomorphism with
  Seiberg–Witten Floer cohomology (HutLN, Theorem 1.6).

Outside the contact case, Hut09 (§2.1, footnote 3) requires monotonicity or Novikov coefficients;
5.3 treats mapping tori.

**Checks.**

- On `∂E(a, b)` every generator has even index, so `∂ = 0` and `ECH(∂E(a, b), 0)` has one
  generator in each even degree (HutLN (3.13)).
- A nonzero coefficient `⟨∂α, β⟩` forces `ε(α) = −ε(β)`. So `∂` can join `h` to `e` for a positive
  hyperbolic `h` and an elliptic `e`, but never joins two orbit sets made of elliptic orbits.
- `H₂(S³) = 0`, so on `S³` the fully twisted and untwisted complexes coincide.

*Needs:* 1.3, 3.3, 4.2; Mathlib `ZMod`, `HomologicalComplex`.

### 5.2 The U map

Let `Y` be connected, `z ∈ Y` a point on no Reeb orbit, and `J` such that the sets below are
finite. The `U` map is `U_z α = Σ_β #{C ∈ M₂(α, β) : (0, z) ∈ C} β` (HutLN §3.8). For an embedded
path `η` from `z` to `z′` that avoids all Reeb orbits, put
`K_η α = Σ_β #{(C, y) ∈ M₁(α, β) × η : (0, y) ∈ C} β`. HutLN §3.8 prints `y ∈ Y`, which would
make the set infinite: every index-one curve meets `{0} × Y` along a curve. Prove the following.

- If `⟨U_z α, β⟩ ≠ 0`, then `I(α, β) = 2` and `ε(α) = ε(β)`.
- In the contact case `U_z` does not increase action, so it preserves `ECC^L`.
- In the contact case `U_z ∅ = 0`.
- If `Y` is a disjoint union of components, there is one `U` map for each component (HutLN §1.4,
  item 1).

Two facts are cited from HutLN §3.8: `U_z` is a chain map, and
`∂K_η + K_η∂ = U_z − U_{z′}` (HutLN (3.15)).

**Checks.**

- A current from `∅` has `0 ≤ ∫ dλ = −A(β)`, so `β = ∅`, and the current is a union of trivial
  cylinders with no ends, hence empty. So no current from `∅` passes through `(0, z)`.
- On `∂E(1, √2)`, the steps of index `2` among orbit sets of action below `3` are `γ₁ → ∅`,
  `γ₂ → γ₁`, `γ₁² → γ₂`, `γ₁γ₂ → γ₁²` and `γ₂² → γ₁γ₂`. Each lowers the action (`1 → 0`,
  `1.414… → 1`, `2 → 1.414…`, `2.414… → 2`, `2.828… → 2.414…`), as `U_z` preserving `ECC^L`
  requires of the cited formula `U ζ_k = ζ_{k−1}` (HutLN, Proposition 4.1).

*Needs:* 5.1.

### 5.3 Periodic Floer homology

Let `Σ` be a closed connected surface with area form `σ`, `φ` a symplectomorphism, and `Y_φ` its
mapping torus with `(dt, ω_φ)` from 1.1. Here `ξ = V` is the vertical tangent bundle. Let `Γ` have
degree `d ≥ 1`, let `φ` be `d`-nondegenerate, and put `c(Γ) = c₁(V) + 2 PD(Γ)` (Hut02,
Proposition 1.6(d); LT12 writes `c_Γ = 2e_Γ + c₁(K⁻¹)`). Monotonicity is as in the Conventions.
Prove the following.

- `⟨c(Γ), [Σ]⟩ = χ(Σ) + 2d`.
- *Energy under monotonicity.* If `(φ, Γ)` is monotone and `Z, Z′ ∈ H₂(Y_φ, α, β)` have
  `I(Z) = I(Z′)`, then `∫_Z ω_φ = ∫_{Z′} ω_φ` (HS05 §2). The proof:
  `⟨[ω_φ], Z − Z′⟩ = ν ⟨c(Γ), Z − Z′⟩ = ν (I(Z) − I(Z′)) = 0`.
- *Reference cycles exist.* Every class `Γ ∈ H₁(Y_φ)` of degree `d ≥ 1` is the class of `d` disjoint
  loops `t ↦ [t, x(t)]`, `t ∈ [0, 1]`, with `φ(x(1)) = x(0)`. Each is embedded, of degree one and
  positively transverse to `V`, since `dt` takes the value `1` on its velocity. Indeed, by the Wang
  sequence, whose map `H₁(Y_φ) → H₀(Σ) = ℤ` is the degree, the kernel of the degree is the image of
  `H₁(Σ)`, and changing the path `x` by a loop of class `v` in `Σ` changes the class by the image of
  `v`; so the degree-one classes of such loops are all classes of degree one, and `Γ − (d − 1)[γ]`
  is one of them for any such `γ`. Generic small perturbations make the `d` loops disjoint.

The following are defined here.

- *Untwisted PFC.* `PFC(φ, Γ, J)` has the admissible orbit sets of class `Γ` as `𝔽₂`-basis. Its
  differential counts `M₁(α, β)/ℝ`, for `J` admissible and PFH-regular (finiteness as in 5.1)
  (HS05 §2, "The chain complex"; CGHS (19)).
- *Twisted PFC.* Fix a reference cycle `ρ` as in 3.3: a weighted link of class `Γ`, positively
  transverse to `ξ = V` (1.4), with a trivialization `τ₀` over each of its components. It need not
  consist of Reeb orbits. Generators are `(α, Z)` with `Z ∈ H₂(Y_φ, α, ρ)`, graded by the twisted
  grading `I(α, Z)` of 3.3 (CGHS §3.3, (22)–(23); HS06, Definition 11.8 with (107), which asks
  only `[ρ] = Γ`). By 1.4, `H₂(Y_φ, α, ρ)` is an `H₂(Y_φ)`-torsor for every orbit set `α` of
  class `Γ`. For `Σ = S²`, CGHS takes `ρ = d·γ₀`, where `π|γ₀` is an orientation-preserving
  diffeomorphism onto `S¹`; there `H₁(Y_φ) = ℤ` is detected by the degree, so `[d·γ₀] = Γ`. On
  any `Σ`, `d·γ₀` is a reference cycle for `Γ` exactly when `Γ = d[γ₀]`.
- *Non-monotone case.* The twisted complex is completed with coefficients
  `Nov(𝔽₂, H₂(Y_φ), −⟨[ω_φ], ·⟩)` (MorseNovikov §1.1). This allows infinitely many terms of
  decreasing action (LT12 §6.2, (6.6), with `Π = H₂`, `s = c_Γ`, `e = [w_f]`).

The following are cited:

- regular `J` exist under monotonicity. LT12 §1.1 gives a residual set of PFH-regular `J`,
  defined in its §2.2, in its class of invariant `J` with `J∂_s = ∂_t`, tamed by `ds ∧ dt + ω_φ`
  and preserving `V` along the orbits; it remarks that an admissible `J` need not lie in that
  set. HS05 §2 takes `J` generic with `(φ, J)` `d`-regular, which adds local linearity of `φ` near
  the orbits of period at most `d` and asks `J` to be close to preserving `V`. CGHS §3.2
  (footnote 14) notes that local linearity can be dropped, and uses generic admissible `J` for
  `Σ = S²`;
- `∂² = 0` (HT07, Theorem 7.20, carried over by LT12 §1.1 and CGHS §3.2);
- PFH of a monotone class depends only on the orientation of `Σ`, the Hamiltonian isotopy class of
  `φ` and `Γ` (LT12, Corollary 1.3, which CGHS cites as Corollary 1.1). LT12, Corollary 6.7 is the
  version with local coefficients.

**Checks.**

- On `S²`, every `φ` and `d ≥ 1` are monotone with `ν = A/(2 + 2d) > 0`, because
  `H²(S¹ × S²; ℝ) = ℝ` is detected on the fibre.
- On `T²` with `d ≥ 1` and `φ = id`, take `Γ = d[S¹ × pt]`. Then `c(Γ)` and `[ω_φ]` vanish on the
  tori `S¹ × c`, and the class is monotone with `ν = A/(2d)`.
- On genus two with `d = 1`, `⟨c(Γ), [Σ]⟩ = 0` while `⟨[ω_φ], [Σ]⟩ = A > 0`, so no `ν` exists.
- *A class that is not `d` times a class of degree one.* On `T² = ℝ²/ℤ²` let
  `φ(x, y) = (x + f(y), y)` with `f` periodic, `f(y₀) = 0`, `f(y₁) = 1` and `f′(y₀), f′(y₁) ≠ 0`.
  The loops `γᵢ = [t, (0, yᵢ)]` are closed and of degree one. The band over an arc `c` from
  `(0, y₀)` to `(0, y₁)` shows that `[γ₁] − [γ₀]` is, up to sign, the image of the class of
  `φ(c) − c`, which is the fibre class `(1, 0)`. As `φ` is isotopic to the identity, `H₁(T²)`
  injects into `H₁(Y_φ)` and the degree-one classes are `[γ₀] + v` with `v ∈ H₁(T²)`. So
  `Γ = [γ₀] + [γ₁]`, of degree `2`, is `2[γ₀] ± (1, 0)`, which is never `2([γ₀] + v)`. Hence for
  every loop `γ` of degree one the set `H₂(Y_φ, α, 2γ)` is empty for every `α` of class `Γ`, while
  `ρ = γ₀ + γ₁` is a reference cycle for `Γ`. Composing `φ` near the circle `y = yᵢ` with the
  time-one map of `ε g(x)`, for a Morse function `g` on the circle, leaves fixed points at the
  critical points of `g`, with `tr = 2 ± ε f′(yᵢ) g″`; at the maximum or at the minimum of `g` this
  is in `(−2, 2)`, an elliptic orbit in the class `[γᵢ]`. After perturbing likewise near the other
  circles of points of period at most two, the product of the two elliptic orbits is a generator of
  class `Γ`.
- For the irrational rotation of `S²`, all generators are elliptic, so all index differences are
  even and `∂ = 0`. This is consistent with CGHS (24): twisted PFH is `𝔽₂` in each degree
  congruent to `d` mod `2`.

*Needs:* 1.1, 1.3, 1.4, 3.3, 4.2, 5.1; MorseNovikov §1.1; AlgebraicTopology §5.2 (Wang sequence,
for the existence of reference cycles); Tau Ceti `TauCeti.NovikovSeries`,
`TauCeti.IsNondegenerateUpToPeriod`.

### Examples

ECH of the ellipsoid with `∂ = 0`; PFH of the irrational rotation of `S²`; the monotone torus
class `d[S¹ × pt]`; the non-monotone genus-two class of degree `1`; a degree-two class on the
mapping torus of a shear of `T²` that is not twice a class of degree one.

### Dependencies

5.1 uses 1.3, 3.3 and 4.2. 5.2 uses 5.1. 5.3 uses 1.1, 1.3, 1.4, 3.3, 4.2, 5.1, MorseNovikov §1.1
and AlgebraicTopology §5.2.

## Layer 6: The contact class and hat ECH

### 6.1 The contact class

Let `λ` be a nondegenerate contact form and `J` ECH-regular for `Γ = 0`. Prove that the empty
orbit set is a generator with `∂∅ = 0` (HutLN §1.4, item 2), by this argument.

- A current from `∅` to `β` has `0 ≤ ∫_C dλ = −A(β)`, so `β = ∅`.
- A current from `∅` to `∅` has no ends. Its components are closed `J`-curves, which are
  constant (4.1). So `M(∅, ∅)` contains only the empty current, which has index `0`.

The ECH contact class is `c(ξ) = [∅] ∈ ECH(Y, λ, 0, J)`. That it does not depend on `λ` or `J` is
cited (HutLN §1.4, item 2). In the page complex of 7.2 for an open book of genus `g`, the contact
class is represented by `e^{2g}`, the image of `∅` at stage `2g`, and the chain map `Φ` of CGH1
carries the Heegaard Floer contact class to it (CGH1, Lemma 6.2.3 and Theorem 6.2.4). This is a
cited remark for the consumer.

**Checks.**

- `∂∅ = 0` but `∅ ≠ 0` in `ECC`: on the ellipsoid, `[∅]` is the nonzero class in degree `0`.
- Being a cycle does not make `[∅]` nonzero. For an overtwisted `ξ`, HutLN §1.4, item 2 describes a
  contact form whose shortest orbit `γ` bounds a single plane of index `1`, so `∂γ = ∅` and
  `c(ξ) = 0`.

*Needs:* 4.1, 5.1.

### 6.2 Hat ECH

Let `Y` be connected and `λ` a nondegenerate contact form. `ECĈ(Y, λ, Γ, J)` is the cone of
`U_z`: `ECC ⊕ ECC` with `D(a, b) = (∂a, U_z a + ∂b)` (CGH3 §6.1; CGH1 §1.1). Its grading is
`ECĈ_n = ECC_n ⊕ ECC_{n−1}`. Prove the following.

- *Comparison with Mathlib's cone.* Let `∂² = 0` and `∂U_z = U_z ∂`. Regrade by `F_k = ECC_{k+1}`
  and `G_k = ECC_{k−1}`, so that `U_z`, of degree `−2`, is a morphism `F → G` of complexes of shape
  `ComplexShape.down` on `ℤ/d(Γ)` (on `ℤ` when `d(Γ) = 0`). Then `ECĈ` is Mathlib's
  `HomologicalComplex.homotopyCofiber` of this morphism: in degree `n` it is
  `F_{n−1} ⊕ G_n = ECC_n ⊕ ECC_{n−1}` with differential `(a, b) ↦ (−∂a, U_z a + ∂b)`, which is `D`
  over `𝔽₂`. In particular `D² = 0`. The direct formula is kept because the grading is in
  `ℤ/d(Γ)` and `U_z` has degree `−2`.
- The short exact sequence `0 → ECC → ECĈ → ECC → 0` (second summand in, first summand out) has
  connecting map `U_z` in homology.
- *Base point.* If `∂K + K∂ = U_z − U_{z′}`, then `(a, b) ↦ (a, b + K a)` is an isomorphism of
  complexes from `Cone(U_z)` to `Cone(U_{z′})`.
- If `U` is surjective, the inclusion `ker U → Cone(U)`, `a ↦ (a, 0)`, is a quasi-isomorphism
  (CGH3, Lemma 6.1.6).
- *Hat contact class.* For `Γ = 0`, `(∅, 0)` is a cycle, because `∂∅ = 0` (6.1) and `U_z ∅ = 0`
  (5.2). Its class `ĉ(ξ)` maps to `c(ξ)` under the projection onto the first summand.

**Checks.**

- *Model.* Take generators `ζ_k` in degree `2k`, `∂ = 0`, `U ζ_k = ζ_{k−1}` and `U ζ₀ = 0`, the
  ellipsoid (HutLN, Proposition 4.1). The cone homology is `𝔽₂` in degree `0`, spanned by
  `(ζ₀, 0)`: the cycles are `𝔽₂ζ₀ ⊕ ECC`, and every `(0, b)` is `D(b′, 0)` for any `b′` with
  `U b′ = b`.
- In the model, with `ζ₀ = ∅`, `(0, ∅) = D(ζ₁, 0)` is a boundary, while `(∅, 0)` spans the cone
  homology. So the hat contact class is `(∅, 0)` and not the image `(0, ∅)` of `∅` under the
  inclusion of the second summand.
- The base-point isomorphism is a chain map exactly when `∂K + K∂ = U_z − U_{z′}`. Comparing
  second components of `D′(a, b + Ka)` and of the image of `D(a, b)` gives
  `U_{z′} a + ∂Ka = U_z a + K∂a`.

*Needs:* 5.1, 5.2, 6.1; Mathlib `HomologicalComplex.homotopyCofiber`, `ComplexShape.down`,
`CategoryTheory.ShortComplex.ShortExact.δ`,
`CategoryTheory.ShortComplex.ShortExact.homology_exact₂`,
`CategoryTheory.ShortComplex.ShortExact.homology_exact₃`.

### Examples

The ellipsoid model of `U` and its hat contact class `(∅, 0)`; the cone of a surjective `U`.

### Dependencies

6.1 uses 4.1 and 5.1. 6.2 uses 5.1, 5.2, 6.1 and Mathlib's homotopy cofiber and homology sequence.

## Layer 7: Morse–Bott tori and boundary tori

### 7.1 Morse–Bott tori and their sign

Let `(λ, ω)` be a stable Hamiltonian structure on a three-manifold, possibly with boundary. A
Morse–Bott torus is an embedded torus `T` foliated by an `S¹`-family `N` of embedded Reeb orbits of
equal period, nondegenerate in the normal direction (CGH0 §4.1, for contact forms; the definition
uses only the return map, so it applies verbatim). Let `(v₁, v₂)` be an oriented basis
of `ξ_p` with `v₁` transverse to `T` and `v₂` tangent to it. Then the return map is `[[1, 0],
[a, 1]]` with `a ≠ 0`, and `T` is positive when `a > 0` and negative when `a < 0` (CGH0,
Definition 4.1.1). Prove the following.

- The sign of `a` depends neither on `p` nor on the oriented basis. For a basis
  `v₁′ = c v₁ + e v₂`, `v₂′ = f v₂` with `cf > 0`, the new value is `a′ = ca/f`.
- `T` is positive exactly when `ω(v, P v) > 0` for a vector `v ∈ ξ_p` not tangent to `T`.

The Conley–Zehnder conventions for the perturbed orbits `e` and `h` in the trivialization given by
`N` are these (CGH0, Proposition 4.1.2(3) and Definition 4.3.1):

- `CZ(e^k) = 1` on positive tori and `−1` on negative tori;
- `CZ(h) = 0` on both.

**Checks.**

- *Boundary shear.* In CGH1's mapping torus, `(x, 1) ∼ (h(x), 0)`, the return map of an orbit at a
  fixed point is `dh`. The shear `h(y, θ) = (y, θ − y)` on `[−ε, 0] × ℝ/ℤ` (CGH1, Lemma 2.1.2(2))
  has `dh(∂_y) = ∂_y − ∂_θ` and `dh(∂_θ) = ∂_θ`. Near `∂N` the contact form is
  `g(y) dθ + f(y) dt` with `g′ = 1` and `f′(0) = 0`, so at `y = 0` the plane `ξ` is spanned by `∂_y`
  and `f∂_θ − g∂_t`, `dα = dy ∧ dθ`, and `dα(∂_y, f∂_θ − g∂_t) = f > 0`. Along `R ∥ ∂_t`, the vector
  `f∂_θ − g∂_t` projects to `f∂_θ`. In the oriented basis `(∂_y, f∂_θ − g∂_t)` the return map is
  `[[1, 0], [−1/f, 1]]`, so the boundary torus is negative, as CGH1 §2.2 states. The shear
  `(y, θ) ↦ (y, θ + y)` gives a positive torus.
- With `P = [[1, 0], [−1, 1]]`, `ω(v₁, P v₁) = −ω(v₁, v₂) < 0`.
- *Degenerate case.* If `h` is the identity near `∂S`, the return map along `∂N` is the identity,
  so `a = 0` and the boundary torus is not Morse–Bott: the eigenvalue `1` has the whole of `ξ` as
  eigenspace.
- CGH0, Remark 4.3.2 prints the limit of the perturbations as `ε → 1`. By (P4) of CGH0 §4.1 the
  limit is `ε → 0`.

*Needs:* 1.2, 2.1.

### 7.2 Mapping tori with a negative Morse–Bott boundary torus

Let `S` be a compact oriented surface with connected boundary. Let `h ∈ Diff(S, ∂S)` be equal to the
shear `(y, θ) ↦ (y, θ − y)` near `∂S`, and let `N = N(S, h)` be its mapping torus. Carry either the
contact form of CGH1, Lemma 2.1.2 or the stable Hamiltonian structure `(C dt, d_S β)` of CGH1 §3.1.
Then `∂N` is a negative Morse–Bott torus foliated by the orbits `θ = const`, and two of them are
labelled `e` and `h`. `P` is the set of simple orbits in the interior. Define the following (CGH1
§§2.2–2.3).

- `ECC♭_j(N)` is generated by orbit sets from `P ∪ {e}` that meet the page `j` times.
- `ECC_j(N)` is generated by orbit sets from `P ∪ {e, h}` that meet the page `j` times.
- The inclusions are `I_j(γ) = eγ` (CGH1 (2.2.1)).
- `ECH(N, ∂N) = colim_j ECH♭_j` and `ECĤ(N, ∂N) = colim_j ECH_j`.
- *Flux.* On `K = ker(h_* − 1) ⊂ H₁(S)`, `F_h(ζ) = ∫_B ω` for a 2-chain `B` with
  `∂B = ζ − h(ζ)` (CGH1 §3.3).
- *PFH version.* The groups `PFC_j(N, α₀, ω)` (CGH1 §3.2) and the extension `N⁺` with the perturbed
  structure `(α₀, ω + λ df ∧ α₀)` (CGH1 §3.7).

The differentials count ECH index one Morse–Bott buildings (CGH0 §4.2 for buildings, §7.3 for the
complexes) and are taken as data. That `I_j` is a chain map is cited (CGH0, Lemma 7.3.1). Prove the
following.

- `I_j` preserves the class in `H₁(N, ∂N)`, because `[e] = 0` there, and raises the page
  intersection by one.
- `F_h` is well defined because `H₂(S) = 0`, and it depends only on `[ζ]`.
- By the Wang sequence, `H₂(N) ≅ ker(h_* − 1 : H₁(S) → H₁(S))`. The torus `(ζ × [0, 1]) ∪ B`,
  oriented by `B`, represents the class over `[ζ]`, and `ω` integrates over it to `F_h(ζ)`, because
  `ι_{∂_t} ω = 0` kills the part `ζ × [0, 1]`.
- If `ω = dα` on `N`, the flux vanishes, so the `ω`-area of a class in `H₂(N, γ, γ′)` depends only
  on `γ` and `γ′`. This applies to CGH1's structure, where `ω = dα₁` (1.1, Checks); CGH1 §3.3 cites
  the zero flux instead.
- `(α₀, ω + λ df ∧ α₀)` is stable Hamiltonian when `dα₀ = 0`, with Reeb field `R₀ + λX`, where
  `α₀(X) = 0` and `ι_X ω = df − df(R₀) α₀` (CGH1 §3.7, where `α₀ = C dt`).

Two results of CGH2 are cited for the consumers: `ECĤ(M) ≅ PFH_{2g}(N)` (Theorem 1.0.2) and the
quasi-isomorphism theorem (Theorem 1.0.1).

**Checks.**

- `I_j(∅) = e`, and the image of `∅ ∈ ECC_0` at stage `j` is `e^j`.
- *Closed surfaces.* On a closed surface the 2-chain bounded by `ζ − h(ζ)` is unique only up to
  multiples of `[Σ]`. So the flux is defined modulo the total area. On `T² = ℝ²/ℤ²` with area
  `dx ∧ dy`, the translation by `v` and a loop of class `w ∈ ℤ²` give the parallelogram spanned by
  `w` and `v`, of signed area `det(w, v)`, so the flux is `det(w, v)` modulo `1`. This is why the
  definition needs `∂S ≠ ∅`.
- *Perturbed Reeb field.* For `R′ = R₀ + λX`,
  `(ω + λ df ∧ α₀)(R′, ·) = λ² df(X) α₀`. This vanishes because `df(X) = ω(X, X) = 0`.

*Needs:* 1.1, 1.3, 5.1, 5.3, 7.1; AlgebraicTopology §5.2 (Wang sequence).

### Examples

The shear boundary torus; the page-counting complexes `ECC_j`; flux on the one-holed torus and its
failure on the closed torus.

### Dependencies

7.1 uses 1.2 and 2.1. 7.2 uses 1.1, 1.3, 5.1, 5.3, 7.1 and AlgebraicTopology §5.2.

## Layer 8: Actions and spectral invariants

### 8.1 Filtered ECH and the ECH spectrum

Let `λ` be a nondegenerate contact form. `ECH^L(Y, λ, Γ)` is the homology of `ECC^L` (HutLN §1.4,
item 3), and `ι_L : ECH^L → ECH` is induced by inclusion. Let `Y` be connected with `c(ξ) ≠ 0`. The
ECH spectrum is `c_k(Y, λ) = inf{L : ∃ η ∈ ECH^L(Y, λ, 0), U^k η = [∅]}`, with value `∞` if no such
`η` exists (HutLN §1.5). The equation holds in `ECH^L`, for the `U` map of `ECC^L` (5.2) and the
class of `∅` in `ECH^L`, as in the proof of HutLN, Lemma 1.14 ((1.23)–(1.24)). For disconnected
`Y`, the condition is `U₁^{k₁} ⋯ U_n^{k_n} η = [∅]` whenever `k₁ + ⋯ + k_n = k` (HutLN (1.20)).
For a nonzero class `σ ∈ ECH(Y, λ, Γ)`, its spectral invariant is
`c_σ(Y, λ) = inf{L : σ ∈ im ι_L}`, the ECH counterpart of the PFH invariant of 8.2 (CGHS (25)).
Prove the following.

- `c₀ = 0`.
- `c_k ≤ c_{k+1}`, because `U` preserves `ECC^L`.
- `c_k < ∞` exactly when `c(ξ)` lies in the image of `U^k`.
- Every finite `c_k`, and every `c_σ`, is the action of some orbit set. `ECC^L` changes only when
  `L` passes an action value, and below any `L` there are finitely many orbit sets (1.3).

Scaling and the extension to degenerate forms are cited (HutLN §§1.4–1.5).

**Checks.**

- On `∂E(1, √2)`, using `Uζ_k = ζ_{k−1}` (HutLN, Proposition 4.1, cited), `c₁, …, c₆` are
  `1, √2, 2, 1 + √2, 2√2, 3`. This is the sequence `N(1, √2)` of HutLN (1.19).
- The strict filtration gives `{L : ζ₁ ∈ ECC^{<L}} = (1, ∞)`, and CGHS's non-strict one gives
  `[1, ∞)`. Both have infimum `1`.
- On the same ellipsoid `∂ = 0`, so `[ζ_k] ∈ im ι_L` exactly when `L > A(ζ_k)`. Hence
  `c_{[ζ_k]} = A(ζ_k) = c_k`; for `k = 0, 1, 2` this is `0, 1, √2`.

*Needs:* 5.1, 5.2, 6.1.

### 8.2 PFH action filtration and spectral invariants

On twisted PFC, the action is `A(α, Z) = ∫_Z ω_φ`, and `PFC~^L` is spanned by the generators with
`A ≤ L`. For `σ ≠ 0` in twisted PFH, the spectral invariant is
`c_σ(φ) = inf{L : σ ∈ im(PFH~^L → PFH~)}` (CGHS §3.3, (25)).

The same action is defined on the twisted ECH complex of any stable Hamiltonian structure (5.1):
`A(α, Z) = ∫_Z ω` for `Z ∈ H₂(Y, α, ρ)`, which descends to classes modulo `G` when `[ω]` vanishes
on `G`. Prove the following.

- *Contact case.* For `ω = dλ`, Stokes gives `∫_Z dλ = A(α) − A(ρ)`. So the twisted action is the
  action of 1.3 shifted by the constant `A(ρ)`, and it does not depend on `Z`.
- The differential does not increase the action: if `Z′ + [C] = Z`, then
  `A(β, Z′) = A(α, Z) − ∫_C ω ≤ A(α, Z)`, by the positivity of 4.1. So `PFC~^L` is a subcomplex.
- *Under monotonicity.* In each grading the action takes finitely many values. For fixed `α`, the
  classes of a given index differ by elements of `ker c(Γ)`, on which `[ω_φ]` vanishes, and there
  are finitely many `α`.
- For a monotone `(φ, Γ)`, the value `c_σ` of a homogeneous `σ` is the action of a generator
  (CGHS §3.3, observations 1–2, for `Σ = S²`, where every class is monotone).
- Changing every reference class by `A ∈ H₂(Y_φ)` shifts all actions by `∫_A ω_φ` and all gradings
  by `⟨c(Γ), A⟩`.

Independence of `J` is cited (CGHS, Remark 3.10). CGHS §3.3 notes that `c_σ` depends on the choice
of reference cycle.

**Checks.**

- *Irrational rotation of `S²`, `d = 1`.* Replacing `Z` by `Z + [S²]` raises the action by the
  area `A` and the grading by `2 + 2d = 4`.
- The chain isomorphism `(α, Z) ↦ (α, Z + [S²])` carries `σ` to a class `σ′` four degrees higher
  with `c_{σ′} = c_σ + A`.
- `⟨∂(α, Z), (β, Z′)⟩ ≠ 0` forces `A(β, Z′) ≤ A(α, Z)`, so the differential never raises action.
- For a contact form on `S¹ × S²`, `∫_{[S²]} dλ = 0` by Stokes, so `Z ↦ Z + [S²]` leaves the
  twisted action unchanged. For `(dt, ω_φ)` on the mapping torus of `S²` the same change adds the
  area `A`.

*Needs:* 4.1, 5.1, 5.3.

### Examples

The ellipsoid spectrum and the spectral invariants of its classes; PFH spectral invariants of
rotations of `S²`.

### Dependencies

8.1 uses 5.1, 5.2 and 6.1. 8.2 uses 4.1, 5.1 and 5.3.

## Downstream consumers

Two research roadmaps, planned separately, would cite this dictionary.

- *Heegaard Floer homology and ECH through open books.* This is CGH1, Theorem 1.2.1; CGH2,
  Theorems 1.0.1–1.0.2; and CGH3, Theorem 1.0.1. It would cite:
  - 1.1–1.5 and 2.1–2.3 for the setting;
  - 3.3 for the ECH index;
  - 4.2 for currents;
  - 5.1–5.3 for ECC, `U` and PFH;
  - 6.1–6.2 for the contact class and hat ECH;
  - 7.1–7.2 for the boundary torus, the page-counting complexes and their direct limits.

  Its own notions are open book decompositions, the isomorphism `H₁(M) ≅ H₁(N, ∂N)` of CGH1,
  Lemma 2.3.1, and the ECH-type index of HF curves with Lagrangian boundary (CGH1 §4.5).
- *The simplicity conjecture.* This is CGHS, Theorems 1.10–1.11. It would cite:
  - 1.1–1.5 for mapping tori, their orbits, relative classes and admissible `J`;
  - 3.3 for the twisted grading;
  - 5.3 for twisted PFH;
  - 8.2 for PFH spectral invariants and their action values.

Later work on ECH capacities (HutLN §1.5) would cite 5.2 and 8.1, and work on PFH closing lemmas
would cite 8.2. No other roadmap consumes these sections.

## Scope and ownership

This roadmap owns the following:

- stable Hamiltonian structures on oriented three-manifolds with positivity, and the mapping-torus
  structure in every dimension;
- Reeb orbits of stable Hamiltonian structures, their types and Lefschetz signs, orbit sets,
  admissibility, degree and action;
- relative classes `H₂(Y, α, β)` between weighted links;
- symplectic cobordisms between stable Hamiltonian structures and their admissible almost complex
  structures;
- trivializations along orbits and positively transverse loops with Hut09's convention, the ECH
  Conley–Zehnder index, braids, their writhe and linking numbers, and admissible representatives;
- the relative first Chern number and the relative intersection pairing between positively
  transverse weighted links, and the ECH index with its relative, absolute, parity and twisted
  gradings, in symplectizations and cobordisms;
- holomorphic curves with ends at Reeb orbits, their Fredholm index, and holomorphic currents;
- the ECH chain complex (untwisted, twisted, filtered), the `U` map, and periodic Floer homology
  (monotone, twisted, Novikov-completed);
- the ECH contact class, hat ECH as a mapping cone, Morse–Bott tori and their sign, the
  page-counting complexes of a mapping torus with a negative boundary torus, and flux;
- the twisted action, the ECH spectrum, and the spectral invariants of ECH and PFH classes.

Stated elsewhere and used here, not restated:

- stable Hamiltonian structures without orientation, characteristic fields, linearized return
  maps, closed orbits of flows, smooth mapping tori and suspension flows, the intrinsic and
  matrix Conley–Zehnder indices, pointwise cylindrical complex structures with the positivity of
  `ds ∧ λ + ω` and of `ω` on them, and the nonnegative `ω`-energy density of holomorphic maps,
  which vanishes on trivial cylinders (Tau Ceti);
- the Reeb field of a contact form and the symplectization (ContactGeometry Layer 2 and §4.1);
- relative singular homology, the Wang sequence and Poincaré duality, from which the
  intersection pairing of the Conventions is defined (AlgebraicTopology §§2.1, 5.2, 6.4);
- Euler classes and transverse sections (CharacteristicClasses §§2.2–2.3);
- crossing signs, linking numbers and braid closures (GeometricTopology Conventions and §4.2);
- almost complex foundations, somewhere injectivity and local intersection multiplicities of
  holomorphic branches in dimension four (HeegaardFloer §§4.1, 4.6b, 4.6e);
- Novikov completion (MorseNovikov §1.1);
- the monodromy of mapping tori (SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3).

Compared, not consumed:

- HeegaardFloer §3.4 and SymplecticFieldTheory §1.1 normalize the Conley–Zehnder index as `−μ_RS`.
  This roadmap uses Tau Ceti's intrinsic index, which has the opposite (ECH) sign, and the
  Conventions record the relation.
- SymplecticFieldTheory §0.1 defines Reeb orbits and iterates of contact forms in all dimensions.
  1.2 treats stable Hamiltonian structures in dimension three and agrees with it on contact forms
  through Tau Ceti's closed orbits.
- SymplecticFieldTheory §§1.2–1.3 define stable punctured maps into targets with contact ends,
  with nodes and asymptotic markers, and prove the Stokes identity for their energy and the
  exclusion of closed components in the exact case. The curves of 4.1 have ends at Reeb orbits of
  stable Hamiltonian structures and carry no nodes or markers. In the contact case their Stokes
  identity and the constancy of closed curves are SymplecticFieldTheory §1.3's statements.
- TaubesGromov §1.1 defines closed embedded configurations `{(C_a, m_a)}`. The currents of 4.2
  have ends at Reeb orbits and reduce to such configurations when there are no ends.
- DGFloer §10.1 defines spectral invariants of symplectic homology. Those of 8.1–8.2 are
  invariants of different complexes.
- HamiltonianReduction §R1a.0 defines the flux of a symplectic path from the identity on a closed
  manifold, as a class in `H¹_dR`. The flux `F_h` of 7.2 belongs to a single map of a surface with
  boundary and is defined only on `ker(h_* − 1)`. When `h` ends a symplectic path from the identity,
  the swept-chain formula there identifies `F_h(ζ)` with the pairing of the path's flux with `[ζ]`
  up to sign, because `H₂(S) = 0`.

Not treated here:

- the analysis of holomorphic curves: asymptotics, compactness, transversality, gluing, `∂² = 0`,
  invariance, and the relative adjunction formula and index inequality. These are cited with
  locators. PseudoholomorphicCurveAnalysis and SeibergWittenTheory are not suppliers.
- coherent orientations and ECH or PFH over `ℤ` (HS06, Definition 11.7);
- ECH cobordism maps and the isomorphism with Seiberg–Witten Floer cohomology;
- open book decompositions and the HF-curve index of CGH1 §4.5, which belong to the comparison
  roadmap named above;
- PFH of surfaces with boundary in HS05's form (rotation near the boundary).

## Exact supplier contracts

### From Mathlib

- `LinearAlgebra/SymplecticGroup.lean`: `Matrix.J`, whose form has `ω(e₁, e₂) = −1`.
- `Data/Finsupp/Defs.lean`: `Finsupp`, for orbit sets.
- `Data/ZMod/Defs.lean`: `ZMod`, for `𝔽₂` and `ℤ/d` gradings.
- `Dynamics/Flow.lean`: `Flow`.
- `AlgebraicTopology/SingularHomology/Basic.lean`: `AlgebraicTopology.singularHomologyFunctor`.
- `Algebra/Homology/HomotopyCofiber.lean`: `HomologicalComplex.homotopyCofiber` (in degree `i`,
  `F.X j ⊞ G.X i` for `c.Rel i j`, with differential `(−d_F, φ + d_G)`), for 6.2.
  `Algebra/Homology/ComplexShape.lean`: `ComplexShape.down`.
- `Algebra/Homology/HomologySequence.lean`: `CategoryTheory.ShortComplex.ShortExact.δ`,
  `CategoryTheory.ShortComplex.ShortExact.homology_exact₂`,
  `CategoryTheory.ShortComplex.ShortExact.homology_exact₃`, for the cone sequence of 6.2.

### From Tau Ceti

- `TauCeti/Geometry/Contact/StableHamiltonian.lean`: `TauCeti.SmoothForm.IsStableHamiltonian`
  (closed, nondegenerate on `Ker λ`, kernel condition; no orientation),
  `TauCeti.SmoothForm.characteristicVectorField`,
  `TauCeti.SmoothForm.IsContactForm.isStableHamiltonian`,
  `TauCeti.SmoothForm.isStableHamiltonian_of_isClosed` (closed `λ`: the stability condition is
  empty). `TauCeti/Geometry/Contact/Reeb.lean`: `TauCeti.SmoothForm.reebVectorField`,
  `TauCeti.SmoothForm.characteristicVectorField_mextDerivₗ`.
- `TauCeti/Geometry/Contact/StableHamiltonian/Flow.lean`:
  `TauCeti.SmoothForm.IsStableHamiltonian.linearizedReturn`,
  `TauCeti.SmoothForm.IsStableHamiltonian.isSymplectomorphism_linearizedReturnEquiv`,
  `TauCeti.SmoothForm.IsStableHamiltonian.linearizedReturn_natCast_mul`,
  `TauCeti.SmoothForm.IsStableHamiltonian.charpoly_linearizedReturn_eq_of_flowOf`.
  `StableHamiltonian/Distribution.lean`: `TauCeti.SmoothForm.kerSymplecticForm`.
- `TauCeti/Geometry/Manifold/IntegralCurve/GlobalFlow.lean`: `TauCeti.globalFlow`;
  `TauCeti/Geometry/Manifold/Flow/Complete.lean`: `TauCeti.isCompleteVectorField_of_compactSpace`.
- `TauCeti/Dynamics/Flow/ClosedOrbit.lean`: `Flow.PeriodicTrajectory`, `Flow.ClosedOrbit`.
- `TauCeti/Geometry/Contact/ClosedOrbit/Basic.lean`:
  `TauCeti.SmoothForm.IsContactForm.IsNondegenerateOrbit`,
  `TauCeti.SmoothForm.IsContactForm.periodicLinearizedReturn`,
  `TauCeti.SmoothForm.IsContactForm.finite_setOf_closedOrbit_isPrimitive_and_period_le`.
- `TauCeti/Geometry/Manifold/Instances/MappingTorus.lean`: `TauCeti.SmoothMappingTorus`
  (`(t, x) ∼ (t + 1, φ⁻¹ x)`), `TauCeti.SmoothMappingTorus.flow`,
  `TauCeti.SmoothMappingTorus.flow_one_mk`; `MappingTorus/ClosedOrbit.lean`:
  `TauCeti.SmoothMappingTorus.closedOrbit`; `MappingTorus/ClosedOrbit/Finite.lean`:
  `TauCeti.IsNondegenerateUpToPeriod.finite_setOf_range_closedOrbit`.
- `TauCeti/Geometry/Manifold/DifferentialForm/MappingTorus.lean`:
  `TauCeti.SmoothMappingTorus.timeForm`, `TauCeti.SmoothMappingTorus.fiberForm`,
  `TauCeti.SmoothMappingTorus.isClosed_timeForm`,
  `TauCeti.SmoothMappingTorus.isClosed_fiberForm_iff`;
  `TauCeti/Geometry/Manifold/DeRham/MappingTorus.lean`: `TauCeti.SmoothMappingTorus.timePeriodHom`.
- `TauCeti/Geometry/Manifold/MFDeriv/FixedPoint.lean`: `TauCeti.IsNondegenerateUpToPeriod`.
- `TauCeti/Geometry/Symplectic/ConleyZehnder.lean`: `TauCeti.SymplecticForm.conleyZehnderIndex`
  (basis with Gram matrix `Matrix.J`), `TauCeti.SymplecticForm.conleyZehnderIndex_eq_sigNeg_sub`.
- `TauCeti/Analysis/Matrix/SymplecticGroup/ConleyZehnder.lean`:
  `TauCeti.GLSymplectic.conleyZehnderIndex`,
  `TauCeti.GLSymplectic.conleyZehnderIndex_map_ofUnitary_diagonalExpPath`;
  `ConleyZehnder/Parity.lean`: `TauCeti.GLSymplectic.sign_det_one_sub_eq_negOnePow`.
- `TauCeti/Geometry/Contact/Symplectization/Basic.lean`: `TauCeti.SmoothForm.symplectization`.
- `TauCeti/LinearAlgebra/BilinearForm/Contact.lean`: `Module.Dual.IsContact` (a nonzero covector
  on whose kernel the form is nondegenerate).
  `TauCeti/Geometry/Contact/Symplectization/Cylindrical.lean`:
  `Module.Dual.IsCylindricalComplexStructure` (pointwise on `ℝ × V`: `J(1, 0) = (0, R)`, `J`
  preserves `{0} × ker a`, and `B` is positive and `J`-invariant on `ker a`; translation invariance
  is not part of it), `Module.Dual.IsCylindricalComplexStructure.symplectizationForm_apply_eq`,
  `Module.Dual.IsCylindricalComplexStructure.compatible`,
  `Module.Dual.IsCylindricalComplexStructure.apply_apply_snd_eq`,
  `Module.Dual.IsCylindricalComplexStructure.apply_apply_snd_nonneg`.
  `TauCeti/Geometry/Contact/Symplectization/Energy.lean`:
  `TauCeti.SmoothForm.omegaEnergyDensity_nonneg`, `TauCeti.SmoothForm.omegaEnergy_trivialCylinder`.
- `TauCeti/Geometry/Symplectic/Manifold/AlmostComplex/Basic.lean`:
  `TauCeti.SmoothAlmostComplexStructure`; `TauCeti/Geometry/Symplectic/Manifold/TwoForm.lean`:
  `TauCeti.SmoothTwoForm.Tames`; `TauCeti/Geometry/Symplectic/Manifold/JHolomorphic.lean`:
  `TauCeti.IsPseudoholomorphic`.
- `TauCeti/Geometry/Manifold/Orientation/Basic.lean`: `TauCeti.Manifold.Orientation`.
- `TauCeti/AlgebraicTopology/Homotopy/Hurewicz/One/Basic.lean`: `TauCeti.HurewiczOne.loopClass`.
- `TauCeti/RingTheory/NovikovSeries/Basic.lean`: `TauCeti.NovikovSeries`.

### From TauCetiRoadmap.ContactGeometry

- Conventions and Layer 2: the Reeb field with `λ(R) = 1` and `ι_R dλ = 0`; §4.1: the
  symplectization, whose form `−dλ′` with `λ′ = −e^s λ` is `d(e^s λ)`. Used in 1.1 and 1.5.

### From TauCetiRoadmap.AlgebraicTopology

- §2.1: relative singular chains and homology of pairs (1.4). §5.2: the Wang sequence of a mapping
  torus (5.3, 7.2). §6.4: Poincaré duality, which defines the intersection pairing
  `A · Γ = ⟨PD(Γ), A⟩` of the Conventions (1.4, 3.2).

### From TauCetiRoadmap.CharacteristicClasses

- §2.2 (C2.2): Euler classes, for `c₁(ξ)` of the oriented plane field. §2.3 (C2.3): transverse
  sections and signed zero counts. Used in 3.1.

### From TauCetiRoadmap.GeometricTopology

- Conventions: a right-handed crossing counts `+1`, the linking number is half the mixed crossing
  count, and the positive Hopf link has linking number `+1`. §4.2: diagrams and braid closures.
  Used in 2.2.

### From TauCetiRoadmap.HeegaardFloer

- §4.1 (F2.1): almost complex foundations (1.5). §4.6b (F2.6b): the local notion of a somewhere
  injective point (4.1). §4.6e (F2.6e): positive local intersection multiplicities of distinct
  simple `J`-branches, which weight the singularity count `δ(C)` (4.1). Their statements about
  closed curves are not used. §3.4 (F1.4) is compared in the Conventions, not consumed.

### From TauCetiRoadmap.MorseNovikov

- §1.1: `Nov(R, H, N)` with the support condition `{h : a(h) ≠ 0 ∧ N(h) < C}` finite. Used in 5.3
  with `H = H₂(Y_φ)` and `N = −⟨[ω_φ], ·⟩`.

### From TauCetiRoadmap.SurfaceBundlesAndMappingClassGroupsOfSpheres

- §5.3: the monodromy of `TauCeti.SmoothMappingTorus φ` is `[φ]`. Used in the Conventions and 1.2.

## References

- [HutLN] M. Hutchings, *Lecture notes on embedded contact homology*, in Contact and Symplectic
  Topology, Bolyai Soc. Math. Stud. 26 (2014), 389–484; arXiv:1303.5789v2.
- [Hut09] M. Hutchings, *The embedded contact homology index revisited*, in New Perspectives and
  Challenges in Symplectic Field Theory, CRM Proc. Lecture Notes 49 (2009), 263–297;
  arXiv:0805.1240v3.
- [Hut02] M. Hutchings, *An index inequality for embedded pseudoholomorphic curves in
  symplectizations*, J. Eur. Math. Soc. 4 (2002), 313–361; arXiv:math/0112165v1.
- [HS05] M. Hutchings, M. Sullivan, *The periodic Floer homology of a Dehn twist*, Algebr. Geom.
  Topol. 5 (2005), 301–354; arXiv:math/0410059v2.
- [HS06] M. Hutchings, M. Sullivan, *Rounding corners of polygons and the embedded contact homology
  of T³*, Geom. Topol. 10 (2006), 169–266; arXiv:math/0410061v3.
- [HT07] M. Hutchings, C. H. Taubes, *Gluing pseudoholomorphic curves along branched covered
  cylinders I*, J. Symplectic Geom. 5 (2007), 43–137; arXiv:math/0701300v3.
- [LT12] Y.-J. Lee, C. H. Taubes, *Periodic Floer homology and Seiberg–Witten–Floer cohomology*,
  J. Symplectic Geom. 10 (2012), 81–164; arXiv:0906.0383v3.
- [CGHS] D. Cristofaro-Gardiner, V. Humilière, S. Seyfaddini, *Proof of the simplicity conjecture*,
  Ann. of Math. 199 (2024), 181–257; arXiv:2001.01792v2.
- [CGH0] V. Colin, P. Ghiggini, K. Honda, *Embedded contact homology and open book decompositions*,
  Geom. Topol. 29 (2025), 3345–3463; arXiv:1008.2734v9.
- [CGH1] V. Colin, P. Ghiggini, K. Honda, *The equivalence of Heegaard Floer homology and embedded
  contact homology via open book decompositions I*, Publ. Math. IHÉS 139 (2024);
  arXiv:1208.1074v2.
- [CGH2] V. Colin, P. Ghiggini, K. Honda, *The equivalence of Heegaard Floer homology and embedded
  contact homology via open book decompositions II*, Publ. Math. IHÉS 139 (2024);
  arXiv:1208.1077v2.
- [CGH3] V. Colin, P. Ghiggini, K. Honda, *The equivalence of Heegaard Floer homology and embedded
  contact homology III: from hat to plus*, Publ. Math. IHÉS 139 (2024); arXiv:1208.1526v2.

Numbering is that of the arXiv versions listed. The published versions of CGH0–CGH3 may number
differently.
