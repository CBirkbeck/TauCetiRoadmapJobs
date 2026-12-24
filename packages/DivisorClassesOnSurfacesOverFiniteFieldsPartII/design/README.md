# Roadmap: divisor classes on surfaces over finite fields, part II: Picard functors of pointed varieties and Jacobian retracts

**Summary.** The result this part serves is the finiteness of the Tate–Shafarevich group `Ш(A/K)`,
with the rank and leading-coefficient formula of Birch and Swinnerton-Dyer, for every abelian variety
`A` over a global function field `K`, which DivisorClassesOnSurfacesOverFiniteFields states given named
inputs; it is reached through DivisorClassesOnSurfacesOverFiniteFieldsPartIII, which derives the
finiteness of one primary part of `Ш(A/K)`, one of the two inputs of the last step of the formal route
to that formula, from the Brauer group of a surface and the Jacobian retracts built here. This part
builds, over an arbitrary field `k`, the Picard functor of a pointed variety, the group that represents
it, its tangent space, and the retractions of an abelian variety through the Picard group of a curve.

The objects are a variety `X` over `k` with a rational point `x`, and for every `k`-scheme `T` the group
`Pic⁰_x(T)` of line-bundle classes on `X × T` that vanish along `{x} × T` and are algebraically trivial
on every geometric fibre, algebraic triviality meaning one connected family with two rational end
points. A commutative group scheme `D` over `k` with a class `P` on `X × D` *represents* `(X, x)` when
`P` lies in `Pic⁰_x(D)`, respects the group law, and pulls back to every element of every `Pic⁰_x(T)`
along exactly one morphism `T → D`. The headline theorems are these.

- *Representability and tangent space.* If `X` is projective, smooth and geometrically connected over
  `k` and `x ∈ X(k)`, the identity component of the Picard scheme of `X`, with the restricted universal
  class, represents `(X, x)`; it is projective and geometrically connected over `k`, and the tangent space
  at the origin of every group representing `(X, x)` is `H¹(X, O_X)`, naturally in pointed maps.
- *Abelian quotients and splitting.* Every proper, geometrically connected commutative group scheme
  over `k` is projective and maps onto an abelian variety by a finite, flat, surjective and universally
  injective homomorphism; a finite homomorphism `f : D → A` between two such groups has a homomorphism
  `r : A → D` with `r ∘ f = n·1_D` for some integer `n ≠ 0`.
- *Jacobian retracts.* For every abelian variety `A` over `k` there are a smooth projective geometrically
  connected curve `C` over `k` with a rational point and an integer `n ≠ 0` such that, for every field `K`
  containing `k`, additive maps `A(K) → Pic(C_K) → A(K)` compose to multiplication by `n` and commute
  with every endomorphism of `K` over `k`. Over an infinite field the curve is cut out by hypersurface
  sections through a point; over a finite field Poonen's Bertini theorem supplies them.

The part builds on the Picard scheme of a proper variety and its torsion component in
AlgebraicModuliForArithmeticGeometryPartII, to which it adds properness of the identity component and
the description of its points by one family; on identity components and component groups in
GroupSchemesOverABase, to which it adds the abelian quotient of a proper group scheme by a power of
Frobenius; on Jacobians and dual abelian varieties in JacobianChallenge and on images and Poincaré
reducibility in AbelianSchemesAndArithmeticModuli; and on Bertini's theorem in
SchemeAndStackFoundations and the Bertini quotient of NeronModelsAndSemistableAbelianVarieties, to which
it adds hypersurface sections through a rational point, over finite fields too, and pointed curve
sections with finite restriction of Picard varieties.

Layer 1 defines the neutral based families and the representing predicate and derives their formal
consequences, with the comparison to the duals of DivisorClassesOnSurfacesOverFiniteFields. Layer 2
proves representability, computes the tangent space and describes the degree-zero classes of a pointed
curve. Layer 3 proves the abelian quotient and the splitting theorems, the finite curve sections and the
three point-level statements on Jacobian retracts, torsion classes and projectors, and extends the curve
sections and the retracts to every field.

## Conventions

- **Fields, schemes, universes.** `k` and `K` are fields and all schemes lie in one universe; the formal
  library OAI26lib works in universe `0`, so its statements are the case of that universe. A *variety*
  over `k` is a scheme separated and of finite type over `k`; `X × T` is `X ×_k T` and `X_K` the base
  change to a field `K` over `k`. A *rational point* is a section of the structure morphism. For a field
  `K` and a `K`-point `i : Spec K → Spec k`, `X′` denotes the base change of `X` along `i`.
- **Projectivity.** A `k`-scheme is *projective* when it is a closed subscheme of a projective space over
  `k`: the projectivity of a morphism of DivisorClassesOnSurfacesOverFiniteFields §10.1 for the target
  `Spec k`. Smooth, proper and geometrically connected are Mathlib's.
- **Group schemes.** A *commutative group scheme over `k`* is a commutative group object of schemes over
  `k` whose underlying scheme is a variety. Homomorphisms are morphisms of group objects, equivalently
  maps of points natural in ring maps and additive. `n·1_G` is multiplication by the integer `n`.
- **Line classes, cohomology, degree.** `Pic X` is Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass X`,
  written additively, with pullback `f^*`. `Hⁱ(X, F)` is the cohomology of quasi-coherent modules of
  SchemeAndStackFoundations §2.6, Tau Ceti's `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`,
  a `k`-vector space for `X` over `k`, and `h¹(X, O_X)` its dimension. The degree of a line class on a
  proper curve over `k` is `χ(L) − χ(O_X)`, Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree`
  of JacobianChallenge §A.3.
- **Numbering.** Sections are numbered consecutively across the layers: Layer 1 holds §§1.1–1.2,
  Layer 2 §§2.3–2.5 and Layer 3 §§3.6–3.9.
- **Routes.** Every route of §§1.1–3.9 is complete from Mathlib, the pinned Tau Ceti, the cited sections
  of other roadmaps, the sections this roadmap adds to them, and earlier sections; none is an outline. The
  sections this roadmap adds to other roadmaps (Exact supplier contracts below) give their routes with the
  locators of the proofs they follow. The formal library OAI26lib proves the corresponding statements for
  its own line classes, cohomology and degree (§1.1); the section on provenance below records where.

## Layer 1: Pointed varieties, neutral families and the representing predicate

### 1.1 Points, commutative group schemes, Lie algebras and line classes

An `R`-point of a `k`-scheme `S` is a morphism `Spec R → S`; an `R`-point of `Spec k` is a ring map
`k → R`. For a commutative group scheme `G` over `k` and an `R`-point `s` of `Spec k`, `G(s)` is the group
of morphisms `Spec R → G` over `s`, natural in ring maps. For a field `K`, a `K`-point `i` of `Spec k` and
a ring endomorphism `σ` of `K` with `σ ∘ i = i`, define the *transport* `G(σ) : G(i) → G(i)`,
`a ↦ a ∘ Spec σ`, and let `σ` act on `Pic X′` by pullback along the endomorphism `id_X × Spec σ` of `X′`,
which exists because `Spec i ∘ Spec σ = Spec i`. Call `G` *good* when it is smooth and geometrically
connected over `k`, and an *abelian variety* when it is good and projective.

Define the *Lie algebra* `Lie(G)` as the kernel of the reduction `G(k[ε]) → G(k)`, `ε² = 0`, a group
under the group law of `G`, with `a ∈ k` acting through the endomorphism `ε ↦ aε` of `k[ε]`.

- `Lie(G)` is a `k`-vector space, and a homomorphism `f : G → H` induces a `k`-linear `Lie(f)`,
  functorially.
- `Lie(G)` is the Zariski tangent space of `G` at the origin: a `k[ε]`-point over the origin is a
  `k`-derivation of the local ring at the origin into `k`, scalars correspond through `ε ↦ aε`, and the
  addition of tangent vectors agrees with the group law because the group law restricts to the identity
  on `G × {0}` and on `{0} × G` (KLE05, Theorem 5.11 and its proof, the identification (5.11.1),
  p. 42). For an abelian variety `A` this is Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety.TangentSpace`,
  of dimension `dim A` (`TauCeti.AlgebraicGeometry.AbelianVariety.finrank_tangentSpace_eq_dim`).
- The abelian varieties are Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety` (proper geometrically
  integral group schemes): projectivity is JacobianChallenge §E.2, a smooth geometrically connected
  group scheme with its origin is geometrically integral (`TauCeti.AlgebraicGeometry.Smooth.geometricallyIntegral_of_section`),
  and commutativity is Mathlib's `isCommMonObj_of_isProper_of_geometricallyIntegral`.

The formal library OAI26lib works with objects of its own: its line classes are subsheaves of the sheaf
of families of stalk elements, locally the multiples of one unit family, modulo the principal ones; its
cohomology is that of its own Godement resolution; its degree is `χ(L) − χ(O_X)` in that cohomology.
What would identify them with the objects above: the sections of such a line over each open form an
invertible `O_X`-module, every invertible module arises so, two lines give isomorphic modules exactly
when they differ by a global unit family, and the map is additive and commutes with pullback; and an
equivalence between the library's sheaves of abelian groups on the Zariski site and the usual ones,
respecting global sections, `O_X`, `k`-linearity and pullback, for the cohomology. The library proves a
comparison of its cohomology of a sheaf of modules with Mathlib's `CategoryTheory.Sheaf.H` of the
underlying abelian sheaf on the Zariski site, natural in maps of its abelian sheaves. The statements
below are made on the objects above; no statement of this roadmap asserts the identification.

*Needs:* JacobianChallenge §§A.1, A.3 and E.2; SchemeAndStackFoundations §2.6; Tau Ceti
`TauCeti.AlgebraicGeometry.LineBundleClass`, `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`,
`TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree`, `TauCeti.AlgebraicGeometry.AbelianVariety`,
`TauCeti.AlgebraicGeometry.AbelianVariety.TangentSpace`,
`TauCeti.AlgebraicGeometry.AbelianVariety.finrank_tangentSpace_eq_dim`,
`TauCeti.AlgebraicGeometry.Smooth.geometricallyIntegral_of_section`; Mathlib `CommGrpObj`,
`isCommMonObj_of_isProper_of_geometricallyIntegral`.

**Checks.**

- For `X = Spec k`, `Pic X = 0` and `H¹(X, O_X) = 0`; `Lie(Spec k) = 0`.
- `Lie(𝔾_m)` is `{1 + bε}` with `(1 + bε)(1 + b′ε) = 1 + (b + b′)ε` and `a` acting by
  `1 + bε ↦ 1 + abε`, so `Lie(𝔾_m) ≅ k`; in characteristic different from `2`, `a = 2` multiplies `b` by
  `2`, not by `1/2`, which pins the direction of the scalar action.
- `Lie(μ_p) = k` over a field of characteristic `p`, since `(1 + bε)^p = 1` for every `b`, although
  `μ_p(k̄) = 1`: a definition of `Lie` through points or through the reduced subgroup would give `0`.
- *Direction of the action of `σ`.* For an elliptic curve `E` over `k` with origin `O`, a field `K`
  over `k`, an automorphism `σ` of `K` over `k` and `P ∈ E(K)` with coordinates `(x₀, y₀)`, the transport
  `E(σ)` sends `P` to the point with coordinates `(σx₀, σy₀)`, and pullback along `id × Spec σ` sends
  `O([P] − [O])` to `O([σP] − [O])`, the ideal `(x − x₀, y − y₀)` pulling back to `(x − σx₀, y − σy₀)`; so
  `P ↦ O([P] − [O])` commutes with `σ`. Pushforward of classes, or `σ⁻¹` on points, would intertwine `σ`
  with `σ⁻¹`.

### 1.2 Neutral and based families and the representing predicate

Let `X` be a variety over `k` with a rational point `x`.

(a) *Families.* A family over a `k`-scheme `T` (no finiteness asked of `T`) is a class in `Pic(X × T)`;
a `k`-morphism `f : T′ → T` pulls it back by `1 × f`. A class `L ∈ Pic X` is *algebraically trivial* if
there are a connected variety `T` over `k`, `F ∈ Pic(X × T)` and rational points `s, t` of `T` with
`F|_{X×{s}} = L` and `F|_{X×{t}} = 0`: one family with rational end points, the one-step form of
algebraic equivalence (KLE05, Definition 5.9, p. 41). A class `L ∈ Pic(X × T)` is *neutral* if, for every
algebraically closed field `K`, every `K`-point `i` of `Spec k` and every `k`-morphism `t : Spec K → T`
over `i`, the pullback of `L` to `X′` along `t` is algebraically trivial over `K`; it is *based* if its
pullback along `T → X × T`, `τ ↦ (x, τ)`, is `0` in `Pic T`. Neutral based classes form a subgroup
`Pic⁰_x(T)`, functorial in `T`. For a commutative group scheme `B` over `k`, `Q ∈ Pic(X × B)` is
*primitive* if `(1 × m)^*Q = (1 × pr₁)^*Q + (1 × pr₂)^*Q` on `X × B × B`, `m` the group law.

(b) *Representing.* For a commutative group scheme `D` over `k` and `P ∈ Pic(X × D)`, `D` *represents
`(X, x)` with family `P`* if `P` is neutral, based and primitive and, for every `k`-scheme `T` and every
neutral based `L ∈ Pic(X × T)`, there is exactly one `k`-morphism `f : T → D` with `(1 × f)^*P = L`. For
abelian varieties `A`, `D` over `k`, `D` is *dual to `A` with Poincaré class `P`* if `D` represents
`(A, 0)` with family `P`.

(c) Prove, for `D` representing `(X, x)` with family `P`:

- (i) `f ↦ (1 × f)^*P` is a group isomorphism `D(T) ≅ Pic⁰_x(T)`, natural in `T`;
- (ii) a neutral, based, primitive `Q ∈ Pic(X × B)` is `(1 × g)^*P` for exactly one homomorphism
  `g : B → D`;
- (iii) if `E` represents `(Y, y)` with family `Q` and `u : Y → X` has `u(y) = x`, some homomorphism
  `g : D → E` is compatible with `u`: `(1 × g)^*Q = (u × 1)^*P` on `Y × D`;
- (iv) two representing pairs for `(X, x)` are isomorphic by a unique isomorphism matching the families;
- (v) representing is preserved by base change along every field extension `K/k`: `D_K` represents
  `(X_K, x_K)` with family `P_K`;
- (vi) for every field `K` and `K`-point `i` of `Spec k`, the evaluation `D(i) → Pic X′`, `a ↦` the
  pullback of `P` along `a`, is injective, commutes with the transports `D(σ)` and the action of `σ` on
  `Pic X′` (§1.1), and, for `K` algebraically closed, has as image the algebraically trivial classes;
- (vii) over an algebraically closed field the algebraically trivial classes form a subgroup; over every
  field a family over a geometrically connected variety that vanishes at one rational point is neutral.

(d) *Comparison with the statement file.* For an abelian variety `A` over a global function field `K`
and the Picard packages of DivisorClassesOnSurfacesOverFiniteFields §10.1, the `0`-families on `A × T` of
DivisorClassesOnSurfacesOverFiniteFields §10.4 are the neutral classes based at `0`, and its `Dual(D, L)` is
"`D` is dual to `A` with Poincaré class `L`".

The API of the definitions:

- `Pic⁰_x(T)` is a subgroup: a family for `L` over `T` and one for `L′` over `T′` give the external
  product over `T × T′`, connected because both factors are connected with rational points, hence
  geometrically connected (`TauCeti.geometricallyConnected_of_section`), and a product of a
  geometrically connected scheme with a connected one is connected (Mathlib
  `GeometricallyConnected.connectedSpace`); inverses use the inverse family.
- When `X` is proper, geometrically connected and geometrically reduced, `H⁰(X_T, O) = O(T)` for every
  `T`, and the based classes on `X × T` are the classes of line bundles rigidified along `{x} × T`
  (AlgebraicModuliForArithmeticGeometry §7.6.1a, `sectionPicardSplit`): `Pic⁰_x` is a subfunctor of Tau
  Ceti's `TauCeti.AlgebraicGeometry.rigidifiedPicardFunctor` of `X → Spec k` with the section `x`.
- Based, neutral and primitive classes are stable under pullback along `1 × f` and under sums.

Route for (c). (i) is (b), additivity coming from primitivity:
`(1 × (f + f′))^*P = (1 × (f, f′))^*(1 × m)^*P = (1 × f)^*P + (1 × f′)^*P`. (ii) By (b) there is exactly
one morphism `g` with `(1 × g)^*P = Q`; primitivity of `P` and of `Q` and uniqueness in (b) give
`g ∘ m = m ∘ (g × g)`. (iii) `(u × 1)^*P` is neutral, based at `y` and primitive; apply (ii) to `E`. (iv)
(iii) with `u = id` both ways and the uniqueness of (ii). (v) Families over `X_K ×_K T′` are families over
`X × T′` regarded over `k`, morphisms `T′ → D_K` over `K` are morphisms `T′ → D` over `k`, and neutrality
and basedness correspond. (vi) Injectivity is (i) for `T = Spec K`; equivariance holds because `P` is
pulled back along points and `σ` acts on `D(i)` and on `Pic X′` through `Spec σ`; over an algebraically
closed `K` every class on `X′` is based (`Pic(Spec K) = 0`) and is neutral exactly when it is
algebraically trivial, the base change of a connecting family to an algebraically closed extension
`F/K` still connecting since a connected variety over `K` with a rational point is geometrically
connected. (vii) The first clause is the subgroup statement of the API; for the second, the base change
of the family to each geometric point is a connecting family. Route for (d): the standard Picard package
of DivisorClassesOnSurfacesOverFiniteFields §10.2 (b) is `Pic`; its algebraic triviality (a connected,
separated, quasi-compact `K`-scheme locally of finite type) is algebraic triviality over a connected
variety; and §10.2 (a) of that roadmap carries the statement to every Picard package.

*Needs:* §1.1; AlgebraicModuliForArithmeticGeometry §7.6.1a; DivisorClassesOnSurfacesOverFiniteFields
§§10.1, 10.2 and 10.4; Tau Ceti `TauCeti.geometricallyConnected_of_section`,
`TauCeti.AlgebraicGeometry.rigidifiedPicardFunctor`; Mathlib `GeometricallyConnected.connectedSpace`,
`CategoryTheory.Over`, `CategoryTheory.yoneda`.

**Checks.**

- For `X = Spec k` the based classes on `X × T = T` are `0`, and `D = Spec k` represents `(X, x)` with
  `P = 0`.
- *Basedness is needed.* For `X = ℙ¹` and `T = ℙ¹`, `pr₂^*O(1)` on `X × T` is neutral, its fibres being
  trivial, but not based, and no morphism `T → Spec k` pulls `P = 0` back to it: without basedness the
  functor would contain `Pic T` and could not be represented.
- *Neutrality is needed.* For `X = ℙ¹`, `pr₁^*O(1)` on `X × T` is based but its fibres have degree `1`,
  while the classes of a connecting family all have the degree of its end point `0`: without neutrality
  the functor would be `T ↦` locally constant integers, represented by `∐_ℤ Spec k`, which is not
  geometrically connected.
- *Primitivity pins the group law.* For an elliptic curve `E` with origin `O`, `x = O`, `D = E` and `P`
  the class of `O(Δ − {O} × E − E × {O})`, the universal property in (b) holds. Give `D` instead the
  group law `y ⋆ z = y + z − O′` with origin `O′ ≠ O`: restricting primitivity to `X × {O′} × {O′}` would
  force `P|_{X×{O′}} = O([O′] − [O])` to vanish, which it does not, so primitivity fails.

### Examples

`X = Spec k` with `D = Spec k`; `ℙ¹` with `D = Spec k`; an elliptic curve with its origin, represented by
itself; the duals of the statement file over a global function field.

### Dependencies

§1.1 uses JacobianChallenge §§A.1, A.3 and E.2, SchemeAndStackFoundations §2.6 and the Tau Ceti carriers.
§1.2 uses §1.1, AlgebraicModuliForArithmeticGeometry §7.6.1a, and, for its comparison (d),
DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2 and 10.4.

## Layer 2: Picard varieties of pointed varieties

### 2.3 Representability for smooth projective pointed varieties

Prove: for every field `k`, every projective, smooth, geometrically connected variety `X` over `k` and
every rational point `x`, some commutative group scheme `D` over `k`, projective and geometrically
connected, represents `(X, x)` with some family `P`. Smoothness of `D` is not asserted. The group is the
identity component of the Picard scheme: `D = Pic⁰_{X/k}` inside Tau Ceti's
`TauCeti.AlgebraicGeometry.picardScheme` of `X → Spec k`, with the restriction of the universal class
(KLE05, Theorem 5.4, p. 37, for the projectivity).

Route. Let `G = Pic_{X/k}`, a separated commutative group scheme locally of finite type, compatible with
field extension and a disjoint union of open quasi-projective subschemes
(AlgebraicModuliForArithmeticGeometryPartII §2.1), and `G⁰` its identity component, open, closed,
quasi-compact and geometrically irreducible, compatible with field extension (GroupSchemesOverABase §4.6).
`H⁰(X, O_X) = k`: it is a finite `k`-algebra `B` with `X → Spec B` surjective
(AlgebraicModuliForArithmeticGeometryPartII §2.2), and `B ⊗ k̄ = H⁰(X_k̄, O)` (SchemeAndStackFoundations
§0.11) is reduced with connected spectrum, so it is `k̄`. By AlgebraicModuliForArithmeticGeometry
§7.6.1a for `X → Spec k`, with `H⁰(X_T, O) = O(T)` by flat base change (SchemeAndStackFoundations §2.6),
`G(T)` is the group of classes on `X × T` trivial on `{x} × T`; by ComplexComparisonPartII §C3.2f.1,
`G⁰(T)` is the subgroup of those whose restriction to `X_Ω` at every geometric point `Spec Ω → T` lies in
`G⁰(Ω)`, so `G⁰` with the restricted universal class `P` represents that subfunctor. By the addition to
AlgebraicModuliForArithmeticGeometryPartII, clause (ii), for `X_Ω` over each algebraically closed `Ω`, a
fibre lies in `G⁰(Ω)` exactly when it is algebraically trivial; so the subfunctor is `Pic⁰_x` and
`D = G⁰` represents `(X, x)` with family `P`, primitivity holding because the group law of `G` is the
tensor product of rigidified classes. `D` is proper (the same addition, clause (i)); being connected it
lies in one open quasi-projective piece of `G`, in which it is closed; a proper quasi-projective
`k`-scheme is projective, its immersion into projective space being closed. `D` is geometrically
connected (GroupSchemesOverABase §4.6). No resolution statement, no Weil restriction and no fpqc descent
outside the cited sections enters.

*Needs:* §1.2; AlgebraicModuliForArithmeticGeometryPartII §§2.1 and 2.2; AlgebraicModuliForArithmeticGeometry
§7.6.1a; ComplexComparisonPartII §C3.2f.1; GroupSchemesOverABase §4.6; SchemeAndStackFoundations §§0.11 and
2.6; AlgebraicModuliForArithmeticGeometryPartII Layer 2 (its section on properness of the Picard variety
and algebraic triviality by one family, which this roadmap adds); Tau Ceti
`TauCeti.AlgebraicGeometry.picardScheme`.

**Checks.**

- `X = Spec k`: `D = Spec k`.
- `X = ℙ¹`: `G = ∐_{d∈ℤ} Spec k` (AlgebraicModuliForArithmeticGeometryPartII §2.1) and `D = Spec k`.
- `X` an elliptic curve with origin `x`: `D ≅ X`, through `z ↦ O([z] − [x])`.
- *Smoothness is not claimed.* For an Enriques surface over an algebraically closed field of
  characteristic `2` of the type with `Pic^τ = μ₂` (AlgebraicModuliForArithmeticGeometryPartII §2.5,
  ComplexComparisonPartII §C3.2f.1), with a rational point, `D = μ₂`: finite, connected, projective and
  not reduced. A statement asserting that `D` is an abelian variety would be false here.

### 2.4 The tangent space of a representing group

Prove: for every field `k`, every variety `X` over `k` with rational point `x` and every `D` representing
`(X, x)` with family `P` (no further hypothesis), there is a `k`-linear isomorphism
`Lie(D) ≅ H¹(X, O_X)`; for `(Y, y)`, `E`, `Q`, `u`, `g` as in §1.2 (c) (iii), it carries `Lie(g)` to
`u^* : H¹(X, O_X) → H¹(Y, O_Y)`. For `X` smooth and proper the dimension of `Lie(D)` is therefore
`h¹(X, O_X)` (KLE05, Theorem 5.11, p. 42).

Route. `X[ε] = X × Spec k[ε]` has the space of `X` and `O_{X[ε]} = O_X ⊕ εO_X`; `a ↦ 1 + εa` gives an exact
sequence of Zariski sheaves of groups `1 → O_X → O_{X[ε]}^× → O_X^× → 1`, split by `O_X^× ⊂ O_{X[ε]}^×`.
With `Pic = H¹(−, 𝔾_m)` (SchemeAndStackFoundations §2.11, `hilbert90`; JacobianChallenge §A.1) the exact
sequence of SchemeAndStackFoundations §2.3 gives `0 → H¹(X, O_X) → Pic X[ε] → Pic X → 0`, the left map
injective because units of `X[ε]` map onto units of `X`. A class on `X[ε]` vanishing on `X` is based
(`Pic Spec k[ε] = 0`) and neutral (a geometric point of `Spec k[ε]` factors through `Spec k`); by §1.2
(c) (i) for `Spec k[ε]` and `Spec k`, such classes are the `k[ε]`-points of `D` reducing to `0`, that is
`Lie(D)`. `a ∈ k` acts on `Lie(D)` through `ε ↦ aε`, which sends `1 + εb` to `1 + εab`: `k`-linearity.
Naturality in `u` is that of the sequence. For `X` proper this is the case `X ⊂ X[ε]` of the deformation
statement `picard_infinitesimal_lifting` of AlgebraicModuliForArithmeticGeometry §7.3 (for `X` smooth and
proper, SchemeAndStackFoundations §4.6; for curves, JacobianChallenge §D.6).

*Needs:* §§1.1 and 1.2; SchemeAndStackFoundations §§2.3 and 2.11; JacobianChallenge §A.1.

**Checks.**

- `X = Spec k`: `H¹ = 0`, `D = Spec k`, `Lie(D) = 0`.
- `X` an elliptic curve: both sides have dimension `1`.
- `X = E₁ × E₂`, a product of elliptic curves with origin: `D = E₁ × E₂` and `h¹(X, O_X) = 2` by Künneth,
  both of dimension `2`.
- For the Enriques surface of the Checks of §2.3, `Lie(μ₂) = k` although `μ₂(k) = 1`: the isomorphism
  sees the non-reduced structure of `D`.

### 2.5 Degree-zero classes on a pointed curve

Let `X` be a smooth, proper, geometrically connected variety over `k` of Krull dimension `1` with rational
point `x`, and let `D`, proper and geometrically connected over `k`, represent `(X, x)` with family `P`.
Let `K` be a field, `i` a `K`-point of `Spec k` and `X′` the base change of `X` along `i`. Prove:

- (a) the image of the evaluation `D(i) → Pic X′` of §1.2 (c) (vi) is the set of classes of degree `0`;
- (b) there is an additive `g : Pic X′ → D(i)`, a left inverse of the evaluation, with
  `g(σ·L) = D(σ)(g(L))` for every endomorphism `σ` of `K` with `σ ∘ i = i`; the evaluation is itself
  equivariant;
- (c) for `k` algebraically closed, `X` with a projective smooth morphism to `Spec k`, connected and of
  Krull dimension `1`, `L ∈ Pic X` of degree `0` and an integer `n` nonzero in `k`, `L = n·M` for some
  `M ∈ Pic X`;
- (c′) the conclusion of (c) holds for every nonzero integer `n`; (c) is its case `n ≠ 0` in `k`.

Route. (a) Over an algebraically closed field a class on `X` is algebraically trivial exactly when it
has degree `0`, by clause (ii) of the addition to AlgebraicModuliForArithmeticGeometryPartII, the
identity component of the Picard scheme of the curve being its degree-zero locus (JacobianChallenge
§§D.5 and D.6); so `Pic⁰_x` is the rigidified degree-zero functor, represented by `Pic⁰_{X/k}`
(JacobianChallenge §§D.4 and D.5, rigidified at `x`), and `(D, P)` is that pair by §1.2 (c) (iv). Then
`D(i)` is the group of degree-zero classes of `Pic X′`, the degree being invariant under extension of the
field (JacobianChallenge §A.3). (b) The pullback `[x′]` of the class of `x` has degree `1`; `g(L)` is the
point whose evaluation is `L − deg(L)·[x′]`, additive since degree is and the evaluation injective. `σ`
acts on `Pic X′` by pullback along a base change of `Spec σ`, which preserves degree (JacobianChallenge
§A.3, for the extension `σ : K → K`) and fixes `[x′]`, and the evaluation commutes with `σ` (§1.2 (c)
(vi)), hence so does `g`. (c′) and (c): `X` has a rational point, and by (a) its degree-zero classes are
the `k`-points of `Pic⁰_{X/k}`, an abelian variety (JacobianChallenge §§D.6 and D.7) on which `n·1` is
finite and surjective for every `n ≠ 0` (JacobianChallenge §E.7), hence onto on `k`-points.

*Needs:* §§1.1 and 1.2; JacobianChallenge §§A.3, D.4, D.5, D.6, D.7 and E.7;
AlgebraicModuliForArithmeticGeometryPartII Layer 2 (its section on properness of the Picard variety and
algebraic triviality by one family, which this roadmap adds).

**Checks.**

- `X = ℙ¹`: `D = Spec k`, the image is `{0}`, the degree-zero part of `Pic ℙ¹_K = ℤ`, and `g = 0`.
- `X` an elliptic curve with origin `x`: `D(K) = X(K)`, the evaluation is `z ↦ O([z] − [x])` and `g` sends
  `O([z])` to `z`, since `O([z]) − [x′]` has degree `0`.
- In (c′) the integer may be the characteristic: for a supersingular elliptic curve over `k̄` of
  characteristic `p`, `[p]` is finite and surjective, so every degree-zero class is `p` times a class,
  although `E[p](k̄) = 0`.

### Examples

Projective space and curves (`D = Spec k` for `ℙⁿ`, the curve itself for an elliptic curve); products of
elliptic curves; an Enriques surface in characteristic `2` with non-reduced `D = μ₂`.

### Dependencies

§2.3 uses §1.2, AlgebraicModuliForArithmeticGeometryPartII §§2.1 and 2.2 and the section this roadmap adds
to its Layer 2, AlgebraicModuliForArithmeticGeometry §7.6.1a, ComplexComparisonPartII §C3.2f.1,
GroupSchemesOverABase §4.6 and SchemeAndStackFoundations §§0.11 and 2.6. §2.4 uses §§1.1 and 1.2,
SchemeAndStackFoundations §§2.3 and 2.11 and JacobianChallenge §A.1. §2.5 uses §§1.1 and 1.2,
JacobianChallenge §§A.3, D.4–D.7 and E.7 and the section this roadmap adds to
AlgebraicModuliForArithmeticGeometryPartII Layer 2.

## Layer 3: Abelian quotients, finite curve sections and Jacobian retracts

### 3.6 Abelian quotients and splitting of finite homomorphisms

Prove:

- (a) for a proper, geometrically connected commutative group scheme `D` over `k` there are an abelian
  variety `Q` and a homomorphism `q : D → Q` that is finite, flat, surjective and universally injective,
  so bijective on points over every algebraically closed field; and `D` is projective over `k` (BRI16,
  Theorem 5.2.2 and its proof, pp. 44–45, and Proposition 2.9.2, p. 26);
- (b) for proper, geometrically connected commutative group schemes `D`, `A` over `k` (smoothness not
  asked) and a finite homomorphism `f : D → A`, there are an integer `n ≠ 0` and a homomorphism
  `r : A → D` with `r ∘ f = n·1_D`.

Route. (a) In characteristic `0`, `D` is smooth (GroupSchemesOverABase §4.5, `smooth_of_charZero`),
hence an abelian variety (JacobianChallenge §E.2), and `q = id`; in characteristic `p`, clause (ii) of the
addition to GroupSchemesOverABase. (b) An isogeny `h : G → H` of commutative group schemes over `k` has
a quasi-inverse: its finite kernel is killed by its rank `m` (ModularCurves §0.2), and `h` is an fppf
epimorphism with that kernel, so `m·1_G = e ∘ h` for some `e : H → G` (ModularCurves §0.10), and then
`h ∘ e = m·1_H` because `h` is an epimorphism. Take `q_D : D → Q`, `q_A : A → R` by (a) and `e` with
`e ∘ q_D = m·1_D`, `q_D ∘ e = m·1_Q`; `e` is finite, since `q_D ∘ e = m·1_Q` is finite (JacobianChallenge
§E.7) and `q_D` is separated. `φ = q_A ∘ f ∘ e : Q → R` is a finite homomorphism of abelian varieties;
its image `B` is an abelian subvariety and `Q → B` is an isogeny (AbelianSchemesAndArithmeticModuli
§§A3.1 and A6.3); `B` has a complement `B′` with `B × B′ → R` an isogeny (AbelianSchemesAndArithmeticModuli
§A6.5), so with quasi-inverses there is `s : R → Q` with `s ∘ φ = n′·1_Q`, `n′ ≠ 0`. Put
`r = e ∘ s ∘ q_A ∘ (m·1_A)`: since `q_A ∘ f ∘ (m·1_D) = φ ∘ q_D`,
`r ∘ f = e ∘ s ∘ φ ∘ q_D = n′m·1_D`.

*Needs:* §1.1; GroupSchemesOverABase §4.5; JacobianChallenge §§E.2 and E.7; ModularCurves §§0.2 and 0.10;
AbelianSchemesAndArithmeticModuli §§A3.1, A6.3 and A6.5; AlgebraicModuliForArithmeticGeometry §1.4;
GroupSchemesOverABase Layer 4 (its section on Frobenius images and abelian quotients of proper group
schemes, which this roadmap adds).

**Checks.**

- `D = μ_p` over `𝔽_p`: `q : μ_p → Spec 𝔽_p`, finite, flat, surjective and universally injective, onto
  the zero abelian variety.
- `D = α_p × E` over a field of characteristic `p`, `E` an elliptic curve: the projection onto `E` is
  finite, flat, surjective and universally injective, and `D(k̄) = E(k̄)`.
- `D = A = Spec k` in (b): `n = 1`.
- *Finiteness of `f` is needed in (b).* For the projection `f : E × E → E` no `r : E → E × E` has
  `r ∘ f = n·1`, since `r ∘ f` kills `{0} × E`.

### 3.7 Pointed curve sections with finite restriction

Prove: let `k` be infinite, `X` a projective, smooth, geometrically connected variety over `k` with
rational point `x`, and `D`, proper over `k`, represent `(X, x)` with family `P`. There are a projective,
smooth, geometrically connected variety `C` over `k` of Krull dimension `1` with rational point `y`, a
morphism `u : C → X` with `u(y) = x`, a projective geometrically connected `E` representing `(C, y)` with
family `Q`, and a homomorphism `g : D → E`, compatible with `u` (§1.2 (c) (iii)), that is finite.

Route. Clause (a) of the addition to NeronModelsAndSemistableAbelianVarieties gives `(C, y, u)` with
`u^*` injective on `H¹(O)`; §2.3 gives `(E, Q)`; §1.2 (c) (iii) gives `g`; by §2.4 the tangent map of `g`
at the origin is `u^*` on `H¹`, injective, so `g` is unramified at the origin (SchemeAndStackFoundations
§0.11, `unramified_criteria`), hence, after extension to `k̄`, at every point by translations, and so
locally quasi-finite; `g` is proper because `D` is proper and `E` separated, hence finite (Mathlib
`IsFinite.of_isProper_of_locallyQuasiFinite`). The method of cutting a curve out of a variety by
hypersurface sections is the one of MILJV, Theorem 10.1 and its proof, pp. 198–200.

*Needs:* §§1.2, 2.3 and 2.4; SchemeAndStackFoundations §0.11; Mathlib
`IsFinite.of_isProper_of_locallyQuasiFinite`; NeronModelsAndSemistableAbelianVarieties Layer 3 (its section
on pointed curve sections and finite restriction of Picard varieties, which this roadmap adds);
AlgebraicModuliForArithmeticGeometryPartII Layer 2 (its section on properness of the Picard variety and
algebraic triviality by one family, which this roadmap adds).

**Checks.**

- `dim X = 1`: `C = X`, `u = id`, and `g` is an isomorphism.
- `dim X = 0`: `X = Spec k`, `C = ℙ¹`, `D = E = Spec k`.
- *Injectivity on `H¹` is what makes `g` finite.* For `X = E₁ × E₂` and the curve `E₁ × {0}`,
  `u^* : H¹(X, O_X) → H¹(E₁, O)` goes from dimension `2` to dimension `1`, and the induced
  `E₁ × E₂ → E₁` is the projection, not finite.

### 3.8 Jacobian retracts, Picard varieties and projectors

Prove:

- (a) for every infinite field `k` and every abelian variety `A` over `k` there are a variety `C` over `k`
  with a rational point and an integer `n ≠ 0` such that `C` is projective, smooth, geometrically
  connected of Krull dimension `1` and, for every field `K`, every `K`-point `i` of `Spec k` and every
  base change `C′` of `C` along `i`, there are additive `f : A(i) → Pic C′` and `g : Pic C′ → A(i)` with
  `f(A(σ)a) = σ·f(a)` and `g(σ·L) = A(σ)(g(L))` for every ring endomorphism `σ` of `K` with `σ ∘ i = i`
  (§1.1), and `g(f(a)) = n·a`. `C` and `n` do not depend on `K`; `f` and `g` are maps into and out of the
  whole Picard group of `C′`, nothing relates them for different `K`, and `f` is not asserted injective;
- (b) for every field `k` and every projective, smooth, geometrically connected `X` over `k` with a
  rational point there is an abelian variety `A` over `k` such that, for every algebraically closed `K`,
  `K`-point `i` and base change `X′`, there are an injective additive `f : A(i) → Pic X′`, equivariant
  as in (a), and an integer `n ≠ 0` with `n·L` in the image of `f` for every torsion `L ∈ Pic X′`;
- (c) for every infinite `k` and `X` as in (b) with rational point `x` there are `C` as in (a) with
  rational point `p` and `u : C → X` with `u(p) = x` such that, for every algebraically closed `K`,
  `K`-point `i` and base changes `X′`, `C′`, there are an additive equivariant `f : Pic C′ → Pic X′` and
  an integer `n ≠ 0` with `f(u′^*L) = n·L` for every torsion `L ∈ Pic X′`, `u′` the base change of `u`.

Route. (a) Let `B` be the dual of `A` with its Poincaré class (JacobianChallenge §E.3), and swap the
factors, so that `A` represents `(B, 0)` (biduality, JacobianChallenge §E.4). §3.7 for `(B, 0)` gives
`(C, y, u, E, Q)` and a finite `g₀ : A → E`; §3.6 (b) gives `s : E → A` with `s ∘ g₀ = n·1_A`. Put
`f = (evaluation of Q) ∘ g₀(K)` (§1.2 (c) (vi)) and `g = s(K) ∘ (the retraction of §2.5 (b) for
(C, y, E, Q))`; `g ∘ f = s ∘ g₀ = n` on points, and equivariance follows from §2.5 (b) and the naturality
of homomorphisms on points. (b) Take `D` of §2.3 with its quotient `q` of §3.6 (a), bijective on `K`-points;
`A = Q` and `f` is the evaluation after `q(K)⁻¹`, injective by §1.2 (c) (vi). A torsion class is
numerically trivial, hence a point of `Pic^τ_{X/k}` (AlgebraicModuliForArithmeticGeometryPartII §2.5),
which is of finite type; its component group `Pic^τ/Pic⁰` is a finite étale group
(GroupSchemesOverABase §4.8) whose `K`-points are killed by its rank `n`, so `n·L` lies in `Pic⁰(K)`, the
image of the evaluation (§§2.3 and 1.2 (c) (vi)). (c) §3.7 and §3.6 (b) give `r : E → D` with
`r ∘ g₀ = n₁·1_D`, and (b) an `m` bringing torsion classes into `D(K)`; put
`f = m·(evaluation of P) ∘ r(K) ∘ (the retraction for (C, p))`. For torsion `L` with `m·L` the evaluation
of `d ∈ D(K)`, compatibility of `g₀` with `u` gives that `u′^*(m·L)` is the evaluation of `g₀(d)`, so
`f(u′^*L) = n₁m·L`. That every abelian variety is a quotient of the Jacobian of a curve section is the
theorem of MILJV, Theorem 10.1, p. 198.

*Needs:* §§1.1, 1.2, 2.3, 2.4, 2.5, 3.6 and 3.7; AlgebraicModuliForArithmeticGeometryPartII §2.5;
GroupSchemesOverABase §4.8; JacobianChallenge §§E.3 and E.4; AlgebraicModuliForArithmeticGeometryPartII
Layer 2 (its section on properness of the Picard variety and algebraic triviality by one family, which this
roadmap adds); GroupSchemesOverABase Layer 4 (its section on Frobenius images and abelian quotients of
proper group schemes, which this roadmap adds); NeronModelsAndSemistableAbelianVarieties Layer 3 (its
section on pointed curve sections and finite restriction of Picard varieties, which this roadmap adds).

**Checks.**

- `A = 0`: `C = ℙ¹`, `n = 1`, `f = g = 0`.
- `X = Spec k` in (b): `A = 0` and `Pic X′ = 0`.
- `A = E` an elliptic curve with origin: `B = E^∨` has dimension one, so §3.7 takes `C = B`, `u = id`, and
  `g₀ : A → E` the isomorphism of §1.2 (c) (iv) between two groups representing `(B, 0)`; then `s = g₀⁻¹`,
  `n = 1` and `g ∘ f` is the identity of `A(i)`.
- *`n` is needed in (b).* For an Enriques surface over an algebraically closed field of characteristic
  different from `2` with a rational point, `Pic⁰ = 0` and `Pic^τ = ℤ/2` (AlgebraicModuliForArithmeticGeometryPartII
  §2.5), so `A = 0`, `f = 0`, and the canonical class is torsion with `2·K_Y = 0` in the image while
  `K_Y` is not: `n = 2` works and `n = 1` does not.

### 3.9 Curve sections and Jacobian retracts over every field

Prove:

- (a) the statement of §3.7 with `k` an arbitrary field, finite fields included;
- (b) the statement of §3.8 (a) with `k` an arbitrary field;
- (c) the statement of §3.8 (c) with `k` an arbitrary field.

§§3.7, 3.8 (a) and 3.8 (c) are the cases where `k` is infinite.

Route. The routes of §§3.7 and 3.8, with clauses (a′) and (b′) of the addition to
NeronModelsAndSemistableAbelianVarieties in place of (a) and (b): over a finite field the curve section is
cut out one hypersurface section at a time by Poonen's Bertini theorem with a Taylor condition at the
rational point (POO04, Theorem 1.2, p. 2), the degree at each step chosen after the previous section.

*Needs:* §§1.2, 2.3, 2.4, 2.5, 3.6 and 3.8; SchemeAndStackFoundations §0.11; Mathlib
`IsFinite.of_isProper_of_locallyQuasiFinite`; JacobianChallenge §§E.3 and E.4;
NeronModelsAndSemistableAbelianVarieties Layer 3 (its section on pointed curve sections and finite
restriction of Picard varieties, which this roadmap adds); SchemeAndStackFoundations Layer 4 (its section
on Bertini theorems through a rational point and over finite fields, which this roadmap adds).

**Checks.**

- Over a finite field one degree does not serve every `X`: for every `d` there is a smooth projective
  hypersurface `X` over `𝔽_q` all of whose hypersurface sections of degree at most `d` are singular
  (POO04, Theorem 3.1, p. 9), so the degrees in (a) depend on `X`, as the route chooses them.
- `A = 0` over `𝔽_q`: `C = ℙ¹`, `n = 1`.

### Examples

`μ_p` and `α_p × E` (abelian quotients); products of elliptic curves (curve sections and the failure of
finiteness for a non-injective `H¹`); an elliptic curve as its own Jacobian retract; an Enriques surface
(torsion classes outside `Pic⁰`); projective space over a finite field (curve sections over every field).

### Dependencies

§3.6 uses §1.1, GroupSchemesOverABase §4.5 and the section this roadmap adds to its Layer 4,
JacobianChallenge §§E.2 and E.7, ModularCurves §§0.2 and 0.10, AbelianSchemesAndArithmeticModuli §§A3.1,
A6.3 and A6.5 and AlgebraicModuliForArithmeticGeometry §1.4. §3.7 uses §§1.2, 2.3 and 2.4,
SchemeAndStackFoundations §0.11 and the sections this roadmap adds to NeronModelsAndSemistableAbelianVarieties
Layer 3 and to AlgebraicModuliForArithmeticGeometryPartII Layer 2. §3.8 uses §§1.1–3.7,
AlgebraicModuliForArithmeticGeometryPartII §2.5, GroupSchemesOverABase §4.8, JacobianChallenge §§E.3 and E.4,
and the sections this roadmap adds to AlgebraicModuliForArithmeticGeometryPartII Layer 2,
GroupSchemesOverABase Layer 4 and NeronModelsAndSemistableAbelianVarieties Layer 3. §3.9 uses §§1.2, 2.3–2.5, 3.6 and 3.8, SchemeAndStackFoundations §0.11,
JacobianChallenge §§E.3 and E.4, and the sections this roadmap adds to NeronModelsAndSemistableAbelianVarieties
Layer 3 and to SchemeAndStackFoundations Layer 4.

## Downstream consumers

- DivisorClassesOnSurfacesOverFiniteFieldsPartIII uses §3.8 (a), the Jacobian retract over an infinite
  field, in its route from Brauer groups of surfaces to the finiteness of one primary part of `Ш(A/K)`
  over a global function field.

## Provenance: the formal library and the manuscript

The formal library OAI26lib (folder lean/OAI, read as text; machine-written and not refereed) proves the
statements of this roadmap for its own line classes, cohomology and degree:

- §1.2 in FunctionFieldBSD/PicardSchemes/Spec.lean, Neutral.lean, Eval.lean and Morph.lean, with the
  comparison (d) in FunctionFieldBSD/AbelianVarieties/IsDual.lean and
  FunctionFieldBSD/StatementComparison/Dual.lean, with no class argument.
- §2.3 as the class Picard of FunctionFieldBSD/PicardSchemes/RepSpec.lean, whose instance in
  PicardSchemes/Rep.lean takes three instance arguments (fpqc descent of lines, whose home is
  SchemeAndStackFoundations §1.1; Weil restriction along a finite flat morphism, whose home is
  AbelianSchemesAndArithmeticModuli §A6.30; and the resolution statement (R₀) of
  DivisorClassesOnSurfacesOverFiniteFields §10.6), all three supplied by the closed term of FunctionFieldBSD/Assembly/BirchSwinnertonDyer.lean. Its
  route: the library's own Picard scheme of a connected smooth projective variety over an algebraic
  closure, its neutral component proper through a smooth compactification of an affine source (in
  characteristic `p` the compactification that ResolutionInPositiveCharacteristic §9.4 (c) derives from
  (R₀), in characteristic `0` the library's own resolution term), projectivity through
  the abelian quotient of §3.6 (a), spreading to a finite extension and descent of representability by
  Weil restrictions and an equaliser, the family obtained by fpqc descent of lines. The route of §2.3 takes
  none of the three as an input.
- §2.4 as the class Tangent of PicardSchemes/TanSpec.lean, which records the equality of dimensions,
  with a closed term (PicardSchemes/Tangent.lean, the same units sequence on its own cohomology of units).
- §2.5 (a) and (b) in PicardSchemes/Degree.lean with no class argument (its route for (a): every class on
  a curve over an algebraically closed field is a sum of points, and the diagonal of `X × X` is cut by a
  section of a line bundle with fibres of degree `1`); (c) as the class DegreeDivisible of
  PicardSchemes/DegreeSpec.lean, its instance taking the class Picard.
- §3.6 (a) in PicardSchemes/Projective.lean and ReducedImage.lean with no class argument (through a power
  of relative Frobenius whose image is reduced after perfect base change, and Cartier's theorem in
  characteristic `0`); (b) in PicardSchemes/Project.lean, given the library's classes on duals and on
  isogenies.
- §3.7 as the field pointed of the class Bertini of PicardSchemes/BertiniSpec.lean, with its statement in
  PicardSchemes/Bertini.lean, given the class Picard: one hypersurface section at a time, a regularity
  bound for `O_X` and a negative-vanishing bound fixing a power `n ≥ 3`, its pointed Bertini class through
  `x`, `ℙ¹` in dimension `0`.
- §3.8 (a), (b) and (c) as the classes JacobianRetract, PicVar and PicProjector of
  PicardSchemes/ProjectSpec.lean, the first two with closed terms in Assembly/BirchSwinnertonDyer.lean
  given the classes Picard, DualTheory and IsogenyTheory, the third with an instance in
  PicardSchemes/Project.lean and no term in the assembly file; its route for the torsion step of (b) is a
  uniform regularity bound for torsion classes by Bertini cuts and a pigeonhole on components.

The manuscript OAI26TCD, in §13.1, states in Lemma 13.1 (p. 62) that a smooth projective surface over a
finite field satisfying the divisor statement at one `ℓ ≠ p` has finite Brauer group, and in
Proposition 13.2 (pp. 62–63) that `Ш(A/K)` is finite for every abelian variety over a global function
field; its proof cuts a smooth complete-intersection curve through `0` out of `A^∨` and embeds `A` into
its Jacobian. Against it, this roadmap and the formal library (1) cut one hypersurface section at a time,
each of a power of a very ample class on the previous section, with vanishing for `O_X` only, where the
manuscript takes a complete intersection of `g − 1` members of one very ample system with vanishing for
every algebraically trivial twist and a Koszul resolution; (2) produce a finite homomorphism of Picard
varieties, not a closed immersion into the Jacobian; (3) retract up to a fixed integer on points over
every field by splitting up to isogeny, where the manuscript controls the kernel on torsors by the rational
points of the quotient and Mordell–Weil, mentioning a reduction up to isogeny that it does not take;
(4) work over every infinite field (and over every field in §3.9), not a global function field; (5)
prove the existence of `Pic⁰`, of the dual and of the tangent space of `Pic⁰`, which the manuscript uses
as known. Lemma 13.1 and the passage to `Ш` are DivisorClassesOnSurfacesOverFiniteFieldsPartIII's.

## Scope and ownership

This roadmap owns the neutral based families and the representing predicate with its formal
consequences (§1.2), representability for smooth projective pointed varieties (§2.3), the tangent
space of every representing group (§2.4), the degree-zero classes of a pointed curve (§2.5), the abelian
quotient and the splitting theorems for proper geometrically connected commutative group schemes (§3.6),
finite pointed curve sections (§§3.7 and 3.9 (a)) and the point-level statements on Jacobian retracts,
torsion classes and projectors (§§3.8, 3.9 (b) and (c)). It adds four sections to roadmaps it builds on (Exact supplier contracts
below).

It leaves to named roadmaps:

- the Picard scheme of a proper scheme over a field, its torsion component and its constants:
  AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2 and 2.5; rigidification and infinitesimal lifting
  of line bundles: AlgebraicModuliForArithmeticGeometry §§7.3 and 7.6.1a; the identity-component Picard
  sheaf: ComplexComparisonPartII §C3.2f.1;
- identity components, component groups and Cartier's theorem: GroupSchemesOverABase §§4.5, 4.6 and
  4.8; the image of a high Frobenius over an algebraically closed field:
  GeometricSatakeAndFusion §4.9, whose statement the addition to GroupSchemesOverABase extends to every
  field of characteristic `p` by a route that does not use it;
- Jacobians, dual abelian varieties, biduality and multiplication by `n`: JacobianChallenge Layers D and E;
  images, isogenies and Poincaré reducibility: AbelianSchemesAndArithmeticModuli §§A3.1, A6.3 and A6.5;
  quasi-inverses of isogenies: ModularCurves §§0.2 and 0.10;
- abelian varieties as isogeny factors of Jacobians over an infinite field: NeronModelsAndSemistableAbelianVarieties
  §3.10 (`JacobianIsogenyFactor`); the closed immersion of an abelian variety into the Jacobian of a curve
  section of its dual is the section on abelian varieties in Jacobians of curves that
  DivisorClassesOnSurfacesOverFiniteFields adds to JacobianChallenge Layer E, and over every field it is
  Gabber's theorem (GAB01, Corollary 1.6, as POO04 cites it after Theorem 3.7, p. 11). This roadmap uses
  neither: its retract of §3.8 (a) is the point-level statement for which a finite homomorphism and
  splitting up to an integer suffice, and it is stated here, not added to NeronModelsAndSemistableAbelianVarieties,
  because its form (maps on points over every field, equivariant, into and out of the whole Picard group)
  is the one the formal route uses;
- the Picard and Kummer packages, the duals of the statement file and the resolution statements:
  DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4 and 10.6; the finiteness of `Ш`, Brauer
  groups of surfaces and the joints of the formal route: DivisorClassesOnSurfacesOverFiniteFields §§5.2,
  10.7 and DivisorClassesOnSurfacesOverFiniteFieldsPartIII.

This roadmap does not treat Tate–Shafarevich or Brauer groups, closed immersions into Jacobians,
smoothness of the representing groups of §§2.3 and 3.6, injectivity of `f` or any relation between
different fields `K` in §3.8 (a), or an identification of the formal library's line classes, cohomology
or degree with Tau Ceti's beyond the description in §1.1. No statement here has a resolution statement,
a statement of fpqc descent or Weil restriction, or a joint statement as a hypothesis.

## Exact supplier contracts

### From Mathlib

- `CommGrpObj`, `CategoryTheory.Over`: commutative group schemes over `k` as commutative group objects.
- `GeometricallyConnected.connectedSpace`: a geometrically connected scheme times a connected one is
  connected (Geometrically/Connected.lean).
- `isCommMonObj_of_isProper_of_geometricallyIntegral`: proper geometrically integral group schemes are
  commutative.
- `IsFinite.of_isProper_of_locallyQuasiFinite` (ZariskisMainTheorem.lean): a proper locally quasi-finite
  morphism is finite (§§3.7 and 3.9).
- `AlgebraicGeometry.smooth_of_grpObj` (Group/Smooth.lean): a geometrically reduced group scheme locally of
  finite type over a field is smooth; `UniversallyClosed.of_comp_surjective`
  (Morphisms/UniversallyClosed.lean): universal closedness descends along a surjection (the addition to
  GroupSchemesOverABase).

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.LineBundleClass` (AlgebraicGeometry/LineBundle/Class.lean): `Pic`.
- `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` (AlgebraicGeometry/Cohomology/Basic.lean): the
  cohomology of modules.
- `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree` (AlgebraicGeometry/LineBundle/Degree.lean): the
  degree.
- `TauCeti.AlgebraicGeometry.rigidifiedPicardFunctor` (AlgebraicGeometry/PicardFunctor/Rigidified.lean)
  and `TauCeti.AlgebraicGeometry.picardScheme` (AlgebraicGeometry/PicardFunctor/Scheme.lean): the
  rigidified Picard functor and the Picard scheme.
- `TauCeti.AlgebraicGeometry.AbelianVariety` (AlgebraicGeometry/AbelianVariety/Basic.lean),
  `TauCeti.AlgebraicGeometry.AbelianVariety.TangentSpace` and
  `TauCeti.AlgebraicGeometry.AbelianVariety.finrank_tangentSpace_eq_dim`
  (AlgebraicGeometry/AbelianVariety/TangentSpace.lean): abelian varieties and their tangent spaces.
- `TauCeti.geometricallyConnected_of_section` (AlgebraicGeometry/Geometrically/Connected.lean) and
  `TauCeti.AlgebraicGeometry.Smooth.geometricallyIntegral_of_section`
  (AlgebraicGeometry/Morphisms/Smooth/GeometricallyIntegral.lean): a connected (smooth) scheme over a field
  with a rational point is geometrically connected (integral).

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFields

§10.1 (atlases, lines and the Picard packages, projective morphisms), §10.2 (uniqueness and existence of
the packages) and §10.4 (`0`-families and `Dual(D, L)` over a global function field), for the comparison
§1.2 (d). Its §§10.6 and 10.7 (b) are named in the overview and in the section on provenance only.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometryPartII

§2.1 (the Picard scheme of a proper scheme over a field: separated, locally of finite type, a disjoint
union of open quasi-projective subschemes, compatible with field extension), §2.2 (constants and units),
§2.5 (`Pic^τ_{X/k}` open, closed, of finite type, with points the numerically trivial classes), and the
addition below.

**Addition, *Properness of the Picard variety and algebraic triviality by one family*, a new section at
the end of Layer 2 (proper Picard schemes and the numerical local system).** Let `X` be proper over a
field `k` with `H⁰(X, O_X) = k`, `G = Pic_{X/k}` (§2.1) and `G⁰` its identity component
(GroupSchemesOverABase §4.6). (i) If `X` is smooth over `k`, `G⁰` is proper over `k` (KLE05, Theorem 5.4,
p. 37, and Remark 5.6, p. 39, which prove it for every proper geometrically normal `X`). (ii) If `k` is
algebraically closed, `L ∈ Pic X` lies in `G⁰(k)` exactly
when there are a connected `k`-scheme `T` of finite type, `F ∈ Pic(X × T)` and `t₀, t₁ ∈ T(k)` with
`F|_{X×{t₁}} ≅ L` and `F|_{X×{t₀}} ≅ O_X` (the one-family form of KLE05, Proposition 5.10, pp. 41–42, whose
chains of families JacobianChallengePartII §4.1 uses for projective `X`). Route of (ii): `X ≠ ∅` has a
rational point `x`; `F`, rigidified at `x` (AlgebraicModuliForArithmeticGeometry §7.6.1a), gives `T → G`
with connected image containing `0`, so in `G⁰`; conversely take `T = G⁰`, connected and of finite type,
the universal class, `t₁` the point `L` and `t₀ = 0`. Route of (i), by the valuative criterion (KLE05,
Exercise 5.7, p. 39): properness descends along `k̄/k` (SchemeAndStackFoundations §0.11), `H⁰ = k` is
preserved, and `G`, `G⁰` commute with field extension, so let `k` be algebraically closed and
`x ∈ X(k)`; `G⁰` is of finite type and separated, and by FunctorOfPoints §6.2 it suffices to extend to
`Spec V` every `K`-point of `G⁰`, `V` a discrete valuation ring over `k` with fraction field `K`. Such a point
is a class on `X_K`; `X_V` is smooth over `V`, hence regular (`TauCeti.AlgebraicGeometry.IsRegular.of_smooth`,
SchemeAndStackFoundations §4.13), and integral, with special fibre an integral Cartier divisor whose
complement is `X_K`; regular local rings are factorial (PurityForFlatCohomology §7.4), so `Pic(X_V) →
Pic(X_K)` is onto (SchemeAndStackFoundations §3.4, `picard_excision_sequence`); the extension, rigidified
at `x`, is a `V`-point of `G` lying in `G⁰`, which is open and closed, `Spec V` being connected. Its
prerequisites are §§2.1 and 2.2 of AlgebraicModuliForArithmeticGeometryPartII,
AlgebraicModuliForArithmeticGeometry §7.6.1a, GroupSchemesOverABase §4.6, FunctorOfPoints §6.2,
JacobianChallengePartII §4.1, PurityForFlatCohomology §7.4, SchemeAndStackFoundations §§0.11, 3.4 and 4.13
and Tau Ceti's `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`. Checks: for `X = ℙ¹`, `G⁰ = Spec k`; for an
elliptic curve, `G⁰` is the curve; for the nodal rational curve, proper with `H⁰ = k` but not smooth,
`G⁰ = 𝔾_m` (§2.1) is not proper; for `k`
algebraically closed and `X = E`, the family `O(Δ − {O} × E)` on `E × E` connects `O([t₁] − [O])` at `t₁`
with `O_E` at `t₀ = O`. Used in §§2.3 and 2.5 and in the addition to
NeronModelsAndSemistableAbelianVarieties.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§1.4 (`amplePowersAndFixedTwists`, for the addition to GroupSchemesOverABase), §7.3
(`picard_infinitesimal_lifting`, the torsor form of the tangent space), §7.6.1a (`sectionPicardSplit`:
with a section and universal functions, the relative Picard sheaf is the kernel of restriction along the
section).

### From TauCetiRoadmap.ComplexComparisonPartII

§C3.2f.1 (the identity-component Picard sheaf: membership is the condition at every geometric point).

### From TauCetiRoadmap.GroupSchemesOverABase

§4.5 (`smooth_of_charZero`, and the passage from reduced to geometrically reduced over a perfect field), §4.6 (the identity component
over a field), §4.8 (the group of connected components), and the addition below.

**Addition, *Frobenius images and abelian quotients of proper group schemes*, a new section at the end
of Layer 4 (groups over a field and their ranks).** Let `k` have characteristic `p > 0` and `G` be a group
scheme of finite type over `k`. (i) For some `n` the scheme-theoretic image `Q` of the `n`-fold relative
Frobenius `F : G → G^(pⁿ)` is a geometrically reduced, hence smooth, closed subgroup scheme (BRI16,
Lemma 2.9.1 and Proposition 2.9.2, p. 26). GeometricSatakeAndFusion §4.9 states (i) for `k` algebraically
closed; the route below does not use it. (ii) If `G` is proper and geometrically connected, `Q` is an
abelian variety, `G → Q` is finite, flat, surjective and universally injective, hence bijective on points
over algebraically closed fields, and `G` is projective over `k` (BRI16, Theorem 5.2.2 and its proof,
pp. 44–45). Route of (i): `F` is a homomorphism and a universal homeomorphism (SchemeAndStackFoundations
§0.29), so integral (SchemeAndStackFoundations §0.23) and, being of finite type, finite. On an affine open
`Spec A` the image is `Spec` of the `k`-subalgebra `k[A^(pⁿ)]`; scheme-theoretic images commute with flat
base change, and for a perfect `K ⊇ k`, `K[(A_K)^(pⁿ)] = (A_K)^(pⁿ) ≅ A_K/{a : a^(pⁿ) = 0}`. Choose `n`
with `pⁿ` at least the nilpotency index of the nilradical of `A ⊗ k^perf` on each of finitely many affines
covering `G`; `(A ⊗ k^perf)_red` is geometrically reduced (§4.5), so the nilradical of `A_K` is that of
`A ⊗ k^perf` extended to `K`, of the same index, and the image ring is reduced for every perfect `K`, hence
after every extension of `k`. `G × G → Q × Q` is schematically dominant, so the group law and the inverse
of `G^(pⁿ)` preserve `Q`, a closed subgroup, smooth by Mathlib's `AlgebraicGeometry.smooth_of_grpObj`.
Route of (ii): `G → Q` is dominant with closed image, so surjective; `Q` is proper (Mathlib
`UniversallyClosed.of_comp_surjective`), geometrically connected and smooth, hence geometrically integral
(§4.6), an abelian variety (JacobianChallenge §E.2). `G → Q` is finite and universally injective as a
corestriction of `F`, and flat by the route of `surjectiveHom_flat` of AbelianSchemesAndArithmeticModuli
§A3.1 (generic flatness over the integral `Q_k̄`, SchemeAndStackFoundations §4.12, moved by translations
through `k̄`-points of `G`, then descent of flatness along `k̄/k`); on `K`-points, `K` algebraically closed,
it is injective, and onto since a nonempty fibre of finite type over `K` has a `K`-point. For `L` ample on
`Q` (JacobianChallenge §E.2) the opens `Q_s`, `s` a section of a power of `L` with `Q_s` affine, cover `Q`,
and their preimages are affine, `G → Q` being affine; so the pullback of `L` is ample on `G`, and a power
of it embeds the proper `G` in a projective space over `k` (AlgebraicModuliForArithmeticGeometry §1.4).
Its prerequisites are §§4.5 and 4.6 of GroupSchemesOverABase, SchemeAndStackFoundations §§0.23, 0.29 and
4.12, JacobianChallenge §E.2, AbelianSchemesAndArithmeticModuli §A3.1 and AlgebraicModuliForArithmeticGeometry
§1.4. Checks: `G = μ_p` over `𝔽_p` with `n = 1` has `Q = 1`, and `G → Q` is the structure map; `G = 𝔾_a`
has `Q = 𝔾_a^(p)` and `F` itself onto it; for `G = α_p × E` the image of `F` is `E^(p)`, an abelian
variety, while `G` is not reduced. Used in §3.6 (a).

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.11 (`field_extension_descent`, `unramified_criteria`), §0.23 (universal homeomorphisms), §0.29 (scheme
Frobenius), §2.3 (torsors and the exact sequence of `H¹`), §2.6 (quasi-coherent cohomology, flat base
change, `ample_serre_vanishing`), §2.11 (`hilbert90`), §2.20 (Serre duality on Cohen–Macaulay schemes),
§3.4 (Picard groups and divisor classes, `picard_excision_sequence`), §4.6 (deformations of line bundles), §4.12 (`generic_flatness`), §4.13 (regular
schemes and `bertini_smoothness`), and the addition below. The addition to NeronModelsAndSemistableAbelianVarieties
also uses §4.27, connectedness of zero schemes of regular sections of ample line bundles, the section
TwistedBundlesAndHermitianPencilsPartII adds at the end of Layer 4.

**Addition, *Bertini theorems through a rational point and over finite fields*, a new section at the end
of Layer 4 (deformations, formal schemes, models and alterations), following `bertini_smoothness` of
§4.13.** Let `X` be a smooth, projective, geometrically connected variety over a field `k` with
`x ∈ X(k)`, `dim X ≥ 1`, and `L` very ample on `X`. (p) If `k` is infinite and `n ≥ 2`, let `V` be the span
of the products `l·m`, `l` a section of `L` vanishing at `x` and `m` a section of `L^(n−1)`; for `s` in a
dense open subset of `V` the zero scheme of `s` is smooth over `k` of pure dimension `dim X − 1` and
contains `x`. (q) (Poonen's Bertini theorem with Taylor conditions, POO04, Theorem 1.2, p. 2.) Let `k = 𝔽_q`, `S_d`
the forms of degree `d` in `n + 1` variables and, for a set `P` of forms, `μ(P) = lim_{d→∞} #(P ∩ S_d)/#S_d`
when the limit exists; for a quasi-projective `U` over `𝔽_q` let `ζ_U(s) = ∏_P (1 − q^(−s·deg P))⁻¹`, the
product over the closed points of `U`. If `X ⊆ ℙⁿ` is quasi-projective, `Z ⊂ ℙⁿ` is a finite subscheme with
`U = X − (Z ∩ X)` smooth of dimension `m ≥ 0`, and `T ⊆ H⁰(Z, O_Z)`, the set of forms `f` with `H_f ∩ U`
smooth of dimension `m − 1` and `f|_Z ∈ T` has `μ = (#T/#H⁰(Z, O_Z))·ζ_U(m + 1)⁻¹`, where `f|_Z` is the
restriction to each component of `Z` of `f` divided by the `d`-th power of the first coordinate not
vanishing there. (p′) If `k` is finite, then for every
sufficiently large `n` some section of `L^n` vanishing at `x` has zero scheme smooth over `k` of pure
dimension `dim X − 1`. Route of (p): `V` generates `L^n` off `x`, and on `X ∖ {x}` the morphism it defines
to projective space is `z ↦` (the evaluation at `z` of the sections of `L` vanishing at `x`, the image of
`z` under the embedding by `L^(n−1)`) followed by the Segre embedding, an immersion as the graph of its
first component followed by a base change of an immersion; so for `s` in a dense open subset of `V` the
zero scheme is smooth off `x` (`bertini_smoothness` for the smooth quasi-projective `X ∖ {x}`); it is
smooth at `x` exactly when the image of `s` in `(m_x/m_x²) ⊗ L^n(x)` is nonzero, a nonempty open
condition (a section of `L` with nonzero differential at `x` times a section of `L^(n−1)` not vanishing at
`x`); `k` being infinite, the two dense opens share a rational point. Route of (q): Poonen's closed-point
sieve: the conditions at the points of degree below `r` are finitely many Taylor conditions, of density the
product of the local densities (POO04, Lemma 2.2, p. 4), and the points of medium and of high degree
contribute densities tending to `0` (POO04, Lemmas 2.4 and 2.6, pp. 5–6). Route of (p′): embed `X` by `L`
and apply (q) with `Z` the first-order neighbourhood of `x` in the ambient projective space and `T` the
jets that vanish at `x` with differential nonzero on the tangent space of `X` at `x`, a nonempty set as
`dim X ≥ 1`; the density is positive, so such forms exist in every sufficiently large degree, and their
zero schemes are smooth off `x` and smooth of dimension `dim X − 1` at `x`. Its prerequisite is §4.13 of
SchemeAndStackFoundations (`bertini_smoothness`).
Checks: for `X = ℙ¹` and `n = 2`, `V` is the forms of degree `2` vanishing at `x`, and its general member is
`x` plus one other point, smooth of dimension `0`; for `Z = ∅` and `T = {0}`, (q) is the density
`ζ_U(m + 1)⁻¹` of smooth hypersurface sections (POO04, Theorem 1.1); over `𝔽_q`, `#T = q^N − q^(N−dim X)`
in (p′) for `X ⊆ ℙ^N`, positive. Used in §§3.7 and 3.9 through the addition to
NeronModelsAndSemistableAbelianVarieties.

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties

§3.10 (`JacobianIsogenyFactor`, named in Scope), and the addition below.

**Addition, *Pointed curve sections and finite restriction of Picard varieties*, a new section at the end
of Layer 3 (semistable reduction and uniformisation), after the Bertini quotient `JacobianIsogenyFactor`
of §3.10.** Let `X` be a smooth, projective, geometrically connected variety over a field `k` with
`x ∈ X(k)`. (a) If `k` is infinite, there are a smooth, projective, geometrically connected curve `C` over
`k`, `y ∈ C(k)` and `u : C → X` with `u(y) = x` and `u^* : H¹(X, O_X) → H¹(C, O_C)` injective; for
`dim X ≥ 2` and `L` very ample on `X` there is `n₀` such that, for every `n ≥ n₀`, `C` can be cut out of `X` by
`dim X − 1` successive hypersurface sections through `x`, each the zero scheme of a section of `L^n` on the
previous one. (a′) For every field `k` the first clause of (a) holds. (b) If `k` is infinite, for every
`(C, y, u)` as in the first clause of (a) the homomorphism `Pic⁰_{X/k} → Pic⁰_{C/k}` induced by `u` is
finite. (b′) The conclusion of (b) holds over every field `k`; (b) is its case of infinite `k`. Route of (a),
by induction on `d = dim X`: `d = 0`, `C = ℙ¹_k` and `u` constant; `d = 1`, `C = X`. For `d ≥ 2`: `X` is
Cohen–Macaulay of pure dimension `d`, so `Hⁱ(X, L^(−a))` is dual to `H^(d−i)(X, ω_X ⊗ L^a)`
(SchemeAndStackFoundations §2.20), and there is `m₀` with `Hⁱ(X, L^(−a)) = 0` for all `i < d` and `a ≥ m₀`
(SchemeAndStackFoundations §2.6, `ample_serre_vanishing`); call this `N(m₀)` for `(X, L)`. For
`n ≥ max(2, m₀)` the pointed Bertini theorem (clause (p) of the addition to SchemeAndStackFoundations)
gives `Y ∋ x`, the zero scheme of a section of `L^n`, smooth of pure dimension `d − 1`, projective and
geometrically connected (SchemeAndStackFoundations §4.27 (b); equivalently, `H⁰(O_X) → H⁰(O_Y)` is onto as
`H¹(X, L^(−n)) = 0`); `0 → L^(−n) → O_X → O_Y → 0` with `H¹(X, L^(−n)) = 0` makes `H¹(O_X) → H¹(O_Y)`
injective; the sequences `0 → L^(−a−n) → L^(−a) → L^(−a)|_Y → 0` give `N(m₀)` for `(Y, L|_Y)`, since
`Hⁱ(Y, L^(−a))` lies between `Hⁱ(X, L^(−a))` and `H^(i+1)(X, L^(−a−n))`, both zero for `i + 1 < d` and
`a ≥ m₀`; induct with the same `L`, `n` and `m₀`, so `n₀ = max(2, m₀)`. Route of (a′): over a finite field
the same induction, each step using clause (p′) of the addition to SchemeAndStackFoundations with a degree
`n_j ≥ max(2, m₀)` large enough for the previous section; `N(m₀)` passes down as before. Route of (b′):
`Pic⁰_{X/k}` is proper (clause (i) of the addition to AlgebraicModuliForArithmeticGeometryPartII); the
tangent map of the induced `g` at `0` is `u^*` on `H¹`, the tangent space of `Pic_{X/k}` at `0` being the
kernel of `Pic X[ε] → Pic X` (AlgebraicModuliForArithmeticGeometry §7.6.1a), identified with `H¹(X, O_X)`
`k`-linearly and naturally in `u` by the units sequence (SchemeAndStackFoundations §§2.3 and 2.11; the
torsor form is AlgebraicModuliForArithmeticGeometry §7.3 and SchemeAndStackFoundations §4.6); so `g` is
unramified at `0` (SchemeAndStackFoundations §0.11), hence after extension to `k̄` at every point by
translations, so locally quasi-finite; `g` is proper, hence finite (Mathlib
`IsFinite.of_isProper_of_locallyQuasiFinite`). Its prerequisites are SchemeAndStackFoundations §§0.11, 2.3,
2.6, 2.11, 2.20, 4.6 and 4.27 and the addition to its Layer 4, AlgebraicModuliForArithmeticGeometry §§7.3
and 7.6.1a, the addition to AlgebraicModuliForArithmeticGeometryPartII Layer 2, and JacobianChallenge
§§D.4–D.7 (the Picard variety of `C`). Checks: `dim X = 1` gives `C = X`; for `X = ℙ²` every pointed line
works, `H¹ = 0`; for `X = E₁ × E₂` and the curve `E₁ × {0}` through `0`, `u^*` on `H¹` is not injective and
`Pic⁰_{X/k} → Pic⁰_{C/k}` is the projection `E₁^∨ × E₂^∨ → E₁^∨`, not finite: (b) needs the injectivity of (a). Used in §§3.7 and 3.9.

### From TauCetiRoadmap.JacobianChallenge

§A.1 (the Picard group), §A.3 (degree, invariant under field extension), §§D.4–D.7 (Picard
representability, the degree-zero piece, the neutral component of a curve, smooth, proper and projective),
§E.2 (abelian varieties are projective), §§E.3–E.4 (the dual abelian variety, Poincaré bundle and
biduality), §E.7 (multiplication by `n ≠ 0` is finite, flat and surjective).

### From TauCetiRoadmap.JacobianChallengePartII

§4.1 (algebraic equivalence by chains of families, compared in the addition to
AlgebraicModuliForArithmeticGeometryPartII).

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A3.1 (isogenies and `surjectiveHom_flat`), §A6.3 (images of homomorphisms), §A6.5 (Poincaré complete
reducibility).

### From TauCetiRoadmap.ModularCurves

§0.2 (a finite locally free commutative group scheme of rank `N` is killed by `N`), §0.10 (fppf quotients by
finite locally free subgroups).

### From TauCetiRoadmap.FunctorOfPoints

§6.2 (the valuative criterion with discrete valuation rings over a locally Noetherian base), in the addition
to AlgebraicModuliForArithmeticGeometryPartII.

### From TauCetiRoadmap.PurityForFlatCohomology

§7.4 (regular local rings are factorial), in the addition to AlgebraicModuliForArithmeticGeometryPartII.

## References

- **KLE05** — Steven L. Kleiman, *The Picard scheme*, in *Fundamental Algebraic Geometry: Grothendieck's
  FGA Explained*, Math. Surveys Monogr. 123, AMS, 2005; arXiv:math/0504020v1, numbering and pages cited:
  Theorem 5.4 (p. 37), Remark 5.6 and Exercise 5.7 (p. 39), Definition 5.9 (p. 41), Proposition 5.10
  (pp. 41–42), Theorem 5.11 (p. 42).
- **BRI16** — Michel Brion, *Some structure theorems for algebraic groups*, Proc. Sympos. Pure Math.;
  arXiv:1509.03059v3, numbering and pages cited: Lemma 2.9.1 and Proposition 2.9.2 (p. 26), Theorem 5.2.2
  and its proof (pp. 44–45).
- **POO04** — Bjorn Poonen, *Bertini theorems over finite fields*, Ann. of Math. 160 (2004), 1099–1127;
  arXiv:math/0204002v1, numbering and pages cited: Theorems 1.1 and 1.2 (p. 2), Lemma 2.2 (p. 4), Lemmas 2.4
  and 2.6 (pp. 5–6), Theorem 3.1 (p. 9), the remarks after Theorem 3.7 (p. 11).
- **MILJV** — J. S. Milne, *Jacobian varieties*, in G. Cornell and J. H. Silverman (eds.), *Arithmetic
  Geometry*, Springer, 1986, Chapter VII: Theorem 10.1 and its proof (pp. 198–200).
- **GAB01** — O. Gabber, *On space filling curves and Albanese varieties*, Geom. Funct. Anal. 11 (2001),
  1192–1200: Corollary 1.6, as cited by POO04 (cited by its locator).
- **OAI26TCD** — OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math
  Release preprint, December 19, 2026 edition, not peer reviewed: §13.1, Lemma 13.1 (p. 62) and
  Proposition 13.2 with its proof (pp. 62–63).
- **OAI26lib** — OpenAI, formal library accompanying the OpenAI Math Release preprints (github.com/openai/math,
  folder lean/OAI), machine-written and not refereed, read as text: the files named in the section on
  provenance.
