Verdict: design
Name: AlgebraicFoliations
Base: none
Owner: none

## Scope

The roadmap owns the algebraic and formal theory of singular foliations on schemes over a field,
together with the commutative algebra of derivations it rests on. No roadmap on main, no open
roadmap pull request, no package on the board and nothing in the pinned Mathlib or Tau Ceti owns
these objects (see the report). The filed statement (board issue #26492, Layers 0 to 5) is the
input; this brief records what the triage changed or settled in it and where the boundaries lie.
The layer order below is forced by the dependencies (the singularity theory needs discrepancies,
which need the sheaf and birational forms, which need the algebra of derivations); the design names
each layer by its mathematics.

**Owned here.**

- *Derivations and stable ideals* (filed Layer 0): stability of an ideal under a derivation or a
  higher derivation; associated primes and stable primary decompositions (Brown–Kuan); derivations
  and the almost integral and integral closure of a domain containing `ℚ` (Seidenberg 1966), with
  the conductor and the "differentiably simple implies integrally closed" corollary; the splitting
  `O = O₁[[x]]` of a complete local ring along an element on which a (higher) derivation is a unit
  (Brown–Kuan's theorem in §II and its corollary, Zariski's lemma); extension of derivations to
  localizations, along formally étale maps and to adic completions; derivations of finitely
  generated field extensions in characteristic zero.
- *Derivations of formal power series rings* (filed Layer 1): `Der_k(k[[x₁,…,x_n]])` as a free
  module on the partials, formal coordinates, linear part, the formal Jordan decomposition of a
  derivation preserving the maximal ideal, the semisimple normal form and the Poincaré–Dulac
  (resonant) normal form, completed differential forms and the integrability of a formal 1-form.
- *Foliations on normal integral schemes* (filed Layer 2): the tangent sheaf as the dual of
  `Scheme.relativeDifferentials k X`, foliations as saturated subsheaves closed under the bracket,
  rank and codimension, the bijection with Lie–Rinehart subalgebras of `Der_k(K)` (the birational
  form), pullback along dominant rational maps, the conormal description by twisted integrable
  forms, the canonical class and (ℚ-)Gorenstein foliations, Pfaff fields, the three singular loci of
  the sources kept apart, and invariant closed subschemes.
- *Vector fields along a closed subscheme or a divisor* (filed Layer 3): the stabiliser sheaf of an
  ideal sheaf; Saito's logarithmic vector fields and forms along a reduced divisor and his freeness
  criterion, in an algebraic form over a field of characteristic zero; the bases along a strict
  normal crossings divisor and the identification with AlgebraicModuliForArithmeticGeometry's
  `logDeRhamComplex`; `F(log D)`.
- *Discrepancies and singularity classes of foliations* (filed Layer 4): the discrepancy of a foliated
  pair, the classes terminal, canonical, log terminal and log canonical in the sense of
  Cascini–Spicer, their behaviour under birational and finite maps, and the criteria for foliations
  by curves in terms of smooth points and the linear part.
- *Foliations by curves on surfaces* (filed Layer 5): presimple and reduced (Seidenberg) singular
  points, their formal types, and Seidenberg's reduction theorem by point blow-ups, in an algebraic
  form over a field of characteristic zero.

**Generality settled at triage** (each is a change to the filed wording; the design states the
general form and keeps the filed form as a Check or corollary).

1. *Definitions over an arbitrary field.* McQuillan 2008, §I.1, and Druel 2021, Definition 3.1, both
   define a foliation over an arbitrary ground field `k` (McQuillan's Counterexamples I.2.10–I.2.11 are
   in positive characteristic). The definitions and the characteristic-free facts of the filed
   2.1–2.3, 2.6, 2.9 and 3.1 (tangent sheaf, bracket, saturation, the generic-fibre bijection, the
   canonical class, invariance, stabiliser sheaves) use no hypothesis on the characteristic and are
   stated over an arbitrary field; characteristic zero is a hypothesis of the statements that use it
   (Seidenberg-type results for a single derivation, the formal Frobenius and Zariski splittings, the
   discrepancy criteria, the reduction theorems). Where `K/k` is not separable the generic rank of
   `T_X` exceeds `dim X`, so the codimension of a foliation is measured against the rank of `T_X`, or
   the numerical statements carry the hypothesis that `K/k` is separable. The theory proper to
   positive characteristic (p-closed foliations, the correspondence with purely inseparable
   quotients, McQuillan's Fact I.2.12) stays out of scope.
2. *Zariski's lemma is a target, from an opened source.* Brown–Kuan 1972, §II, prove it: Theorem 6
   is the general form (a complete local ring of any characteristic, a higher derivation `(δ_i)` and
   `x ∈ m` with `δ₁(x)` a unit and `δ_i(x) = 0` for `i > 1`; then `O = O₁[[x]]` with `O₁` a complete
   local subring over which `x` is analytically independent), and Corollary 1 there is Zariski's
   lemma (characteristic zero, one derivation, via the higher derivation of the divided powers of a
   rescaled derivation). The filed "as recalled, form to be checked against Zariski" is replaced by
   these locators; Zariski 1965, Lemma 4, remains an attribution. The vanishing of the derivation on
   `O₁` (property (a) of the recalled statement in Brown–Kuan's Introduction) is not part of
   Theorem 6 and Corollary 1 says only that the rest follows easily: the design proves it from the
   construction of `O₁` as the image of `Σ (−x)^i δ_i`. Brown–Kuan's Example 2 in §II (characteristic
   `q`, the curve `y^q = x^q + x^{q+1}`) is the Check that the one-derivation form fails.
3. *Formal Jordan decomposition over a perfect field.* The filed 1.3 is stated for `k` algebraically
   closed of characteristic zero (Martinet 1981, §1.1, over `ℂ`; Cascini–Spicer 2025, §2.7, over `ℂ`).
   McQuillan 2008, Reminder I.2.3, assumes only a complete regular local ring with an algebraically
   closed coefficient field, and Mathlib's Jordan–Chevalley theorem
   (`Module.End.exists_isNilpotent_isSemisimple`) needs only a perfect field. The general statement to
   establish before design is: `k` perfect, `R = k[[x₁,…,x_n]]`, `D` a `k`-derivation with `D(m) ⊆ m`;
   the Jordan–Chevalley parts of the endomorphisms induced on the `R/m^j` are again derivations
   (over `k̄` the generalized eigenspaces multiply additively, and the parts descend because they are
   polynomials in `D`), are compatible, and define the unique decomposition. If this is not
   established, the design states the sources' case. The normal forms of the filed 1.4 need the
   eigenvalues of the linear part in `k` and stay with `k` algebraically closed of characteristic zero
   unless the design establishes more.
4. *Higher derivations are imported, not defined.* The higher derivations of Brown–Kuan (and of
   Seidenberg 1966, §5) are the infinite-order Hasse–Schmidt derivations `A → A` with `δ₀ = id` of
   JetSchemesAndArcSpaces §0.2 (open pull request #3792), whose Checks already contain the divided
   powers `δᵏ/k!` of a derivation over a `ℚ`-algebra. The roadmap imports that section by name; it
   does not define Hasse–Schmidt derivations.

**Prerequisite amendments** (outside this roadmap, before its design is accepted):

- K3Surfaces §0.2 defines the openwise bracket of vector fields only for a scheme over a field of
  characteristic `p > 0`. Its definition and laws use no characteristic hypothesis; that section (or,
  if its owners prefer, SchemeAndStackFoundations) is amended to state the bracket over every field,
  with the restricted `p`-th power kept in characteristic `p`. This roadmap does not define a second
  bracket.
- SchemeAndStackFoundations §0.6 has duals, reflexive hulls and torsion-freeness of coherent sheaves
  but no saturation of a coherent subsheaf of a torsion-free coherent sheaf on an integral locally
  Noetherian scheme (the only saturation in the repository is VectorBundlesAndIsocrystals's, on the
  Fargues–Fontaine curve). It is added there. If that amendment cannot precede this design, this
  roadmap owns it in a layer named for it and later roadmaps import it from here; it is not planned
  twice.

**Not here** (as filed, confirmed by the searches): foliations of smooth manifolds (`TauCeti.Foliation`,
DifferentialGeometry Layer 4, GeometricTopology Layer 10, FoliationCStarAlgebras); restricted Lie
structures and `p`-th powers of derivations (PCurvature §0.2–§0.3, K3Surfaces §0.2); differential
modules and cyclic vectors (PadicDifferentialEquationsAndRigidCohomology §RD.1.2–§RD.1.5); Hasse–Schmidt
derivations as a theory, jets and arcs (JetSchemesAndArcSpaces); integral closure of ideals
(IntegralClosureOfIdealsAndReductions and the open design IntegralClosureOfIdealsAndReductionsPartII,
whose target file leaves "derivations and integral closure" to this roadmap's 0.5); weighted blow-ups,
root stacks and the lifting of vector fields to weighted blow-ups (target WeightedBlowUps;
SchemeAndStackFoundations §1.21); resolution of singularities of schemes
(ResolutionOfSingularitiesCharacteristicZero; target WeightedResolutionCharacteristicZero, which
names this roadmap as the owner of foliations); log structures in general (CrystallineCohomology Layer
CR.5:log-algebra); valuations and local uniformization (target LocalUniformization;
AdicCoefficientsAndComparisonsPartII Layer PA.1); the reduction theory of foliations in codimension one
and in dimension three, the forms adapted to a normal crossings divisor (including Seidenberg's
theorem adapted to a divisor, Cano 2004, p. 912), dicritical points and separatrices (a later
roadmap, not yet filed); the analytic theory (convergence of normalising coordinates, holonomy,
indices); the minimal model programme and birational classification of foliations; anything in
dimension at least four.

## Final targets

Each target names its setting. "Sourced" means an opened source contains the statement in the form
given; "to establish" means the design derives it before it becomes a target (the filed convention);
"by reference" means the opened source states it with the proof referred elsewhere, and it is not a
target until a proof is read or checked independently. Numbers in brackets are the filed items.

**T1. Stable primary decompositions** [0.4]. *Sourced* (Brown–Kuan 1972, Theorem 1; any
characteristic). Let `A` be a Noetherian ring, `(δ_i)` a higher derivation of `A` (JetSchemesAndArcSpaces
§0.2, `δ₀ = id`) and `I` a proper ideal with `δ_i(I) ⊆ I` for all `i`. Then every associated prime of
`I`, embedded ones included, is stable under all `δ_i`, and `I` is an irredundant intersection of
primary ideals each stable under all `δ_i`. Corollary: for a derivation `D` of a Noetherian ring
containing `ℚ` (the family `Dⁱ/i!`), the associated primes of a `D`-stable ideal are `D`-stable
(Seidenberg 1967, Theorem 1, uncertified). Check: in `k[x, y]`, `I = (x², xy)` is stable under
`x∂_x + (x + y)∂_y`, its component `(x², y)` is not, and `I = (x) ∩ (x, y)²` has stable components.
This extends NashBlowups §4.3 (radical and minimal primes), which is imported, not restated.

**T2. Derivations and integral closure** [0.5]. *Sourced* (Seidenberg 1966, §3: the Theorem and its
corollaries). Let `A` be a domain containing `ℚ` with fraction field `K`, and `D` a derivation of `K`
with `D(A) ⊆ A`. Then `D` maps the ring of elements of `K` almost (quasi-) integral over `A` into itself;
for `A` Noetherian this is the integral closure, so every derivation of `A` extends uniquely to its
integral closure, and the conductor (Tau Ceti `TauCeti.Algebra.conductor`) is stable under every such
`D`. If `A` is Noetherian with integral closure contained in a finite `A`-module, and `A` has no ideal
other than `0` and `A` stable under some family of its derivations, then `A` is integrally closed.
Checks (same paper): §4, `A = V[[t]]` for a valuation ring `V` of rank two containing `ℚ`, `D = d/dt`
(the Noetherian hypothesis is needed for the integral closure); §5, the curve `y^p = x^p + x^{p+1}`
with `D(y) = 1`, `D(x) = 0` (characteristic `p`). The higher-derivation form of §5 (any domain) is a
target if the design states it with JetSchemesAndArcSpaces §0.2.

**T3. Splitting along a parameter (Zariski's lemma)** [0.6]. *Sourced* (Brown–Kuan 1972, §II,
Theorem 6 and Corollary 1), in the general form of item 2 of the Scope. The several-derivation form
(formal Frobenius theorem, Matsumura 1986, Theorem 30.1) is named only and is not a target here.

**T4. Formal Jordan decomposition** [1.2–1.3]. Setting `R = k[[x₁,…,x_n]]`, `m` its maximal ideal,
`D` a `k`-derivation with `D(m) ⊆ m`. *Sourced* for `k` algebraically closed of characteristic zero
(Martinet 1981, §1.1 with Remarques 1 and 2 and the remark after the definition of normal forms;
McQuillan 2008, Reminder I.2.3; Cascini–Spicer 2025, §2.7): unique commuting derivations `D_S`
semisimple and `D_N` nilpotent preserving `m` with `D = D_S + D_N`, inducing the Jordan–Chevalley
parts on every `R/m^j`; natural under automorphisms of `R`; every `D`-stable ideal is `D_S`- and
`D_N`-stable; `D` is nilpotent exactly when its linear part on `m/m²` is. *To establish*: the form over a
perfect field (Scope, item 3), and the descent to quotients `R/I` independent of the lift
(Cascini–Spicer 2025, §2.7, over `ℂ`).

**T5. Normal forms** [1.4]. *Sourced* (Martinet 1981, Proposition 1, the definition of normal form
and the remark after it, §2.1; McQuillan 2008, Reminder I.2.3), `k` algebraically closed of
characteristic zero: a semisimple `D` is `Σ λ_i y_i ∂/∂y_i` in suitable formal coordinates, with the
`λ_i` the eigenvalues of the linear part; in coordinates diagonalising `D_S`, `D_N` lies in the closed
span of the resonant monomial fields `y^Q y_i ∂/∂y_i` (`⟨Q, λ⟩ = 0`, `q_i ≥ −1`, `q_j ≥ 0` for
`j ≠ i`, `|Q| ≥ 0`); `D_S` and `D_N` are intrinsic, the coordinate expression of `D_N` is determined
up to automorphisms commuting with `D_S`. *To establish* [1.1, 1.5]: freeness of `Der_k(R)` on the
partials for `n ≥ 1` and the formal inverse function theorem; completed differential forms with
Cartan's formula; integrability of a formal 1-form `ω` (`ω ∧ dω = 0`) exactly when its kernel is
closed under the bracket.

**T6. Foliations and their birational form** [2.1–2.3, 2.6]. Setting: `X` a normal integral scheme
locally of finite type over a field `k` (Scope, item 1), function field `K`. *Sourced* definitions
(Druel 2021, Definition 3.1; McQuillan 2008, §I.1 and Definition I.1.1; Araujo–Druel 2013,
Definition 2.2): a foliation is a coherent subsheaf of `T_X` that is saturated and closed under the
bracket (`0` and `T_X` allowed); rank, codimension, `K_F` with `O_X(−K_F) ≅ (∧^r F)^∨∨`,
Gorenstein and ℚ-Gorenstein foliations. *To establish*: `F ↦ F_η` is a bijection from foliations on
`X` to Lie–Rinehart subalgebras of `Der_k(K)` (Mathlib `LieRinehartSubalgebra K (Derivation k K K)`),
inverse `V ↦ {sections with generic value in V}`, with `F_x = V ∩ Der_k(O_{X,x})`; this supersedes the
sources' rank-one and valuation-ring uses (Cano–Roche–Spivakovsky 2014, §0; McQuillan 2008, §I.1),
which become Checks.

**T7. Pullback and conormal description** [2.4–2.5], `k` of characteristic zero. *Sourced* over `ℂ`
(Druel 2021, §3.1 and §3.2; Araujo–Druel 2013, 4.4; Cascini–Spicer 2021, §2.3). *To establish*: the
generic-fibre description of `φ⁻¹F` along a dominant rational map (DynamicalDegreesOfRationalMaps
§1.1); the correspondence of codimension-`q` foliations with `q`-dimensional subspaces of `Ω_{K/k}`
satisfying the integrability condition (codimension one: nonzero `ω` with `ω ∧ dω = 0` up to `K^×`);
the precise inverse-constructions statement of Druel 2021, §3.1, on pairs `(L, ω)`.

**T8. Singular loci and invariance** [2.7–2.9]. *Sourced* definitions, kept apart: Druel 2021,
Definition 5.4 (weakly regular; reflexive Pfaff field); Araujo–Druel 2013, Definition 2.5 and
Lemma 2.7 (regular, smooth `X` over `ℂ`); McQuillan 2008, Definition I.1.4 (smooth points of a
foliation by curves); Druel 2021, §3.4 and Cascini–Spicer 2021, §2.2 (invariant subvarieties, `ε(D)`,
formal invariant branches, Definition 2.17). *To establish* over a field of characteristic zero
(Layer T1–T3 inputs): reductions and associated-prime components of invariant closed subschemes are
invariant; vector fields on an integral scheme of finite type lift uniquely to its normalization and
the conductor subscheme is invariant (from T2); the non-smooth locus of `X` is invariant (Seidenberg
1967, Theorem 5, uncertified; Brown–Kuan 1972, Theorem 5 and its Corollary give the passage to higher
derivations); on smooth `X` every component of the singular locus of `F` is invariant (Druel 2021,
Lemma 3.5, complex manifolds); vector fields stabilising an ideal sheaf lift to its blow-up (Tau Ceti
`Scheme.IdealSheafData.blowup`); at a smooth point with residue field `k` the completion splits as
`O₁[[t]]` with `∂ = u·∂/∂t` (from T3).

**T9. Vector fields along a divisor** [3.1–3.4]. *Characteristic-free definition*: the stabiliser
subsheaf of `T_X` of an ideal sheaf (affine-locally `TauCeti.stableDerivations` of the ideal, read as
an `O_X`-submodule). *Sourced* analytically (Saito 1980, (1.1)–(1.8), complex manifolds): logarithmic
forms and vector fields, their duality and reflexivity, local freeness in dimension two, and the
freeness criterion (1.8). One algebraic statement is sourced (Druel 2021, §2.6). *To establish* for
`X` smooth of finite type over a field of characteristic zero: Saito's (1.3)–(1.8); along a divisor
SNC relative to `k` (AlgebraicModuliForArithmeticGeometry §9.10), the bases of `T_X(−log D)` and
`Ω^q_X(log D)` (Cano 2004, §1.1, analytic), their duality and the identification with
`logDeRhamComplex`; `F(log D) := F ∩ T_X(−log D)` is saturated, involutive and in bijection with
foliations, and equals `F(−Σ ε(D_i) D_i)` in rank one.

**T10. Discrepancies and singularity classes** [4.1–4.3]. Setting: `X` normal, integral, separated,
of finite type over a field of characteristic zero; `(F, Δ)` with `K_F + Δ` ℚ-Cartier. *Sourced*
definitions (Cascini–Spicer 2021, Definitions 2.1 and 2.2; Druel 2021, Definition 4.1; McQuillan 2008,
Definitions I.1.2 and I.1.5, with his different boundary weighting kept as a remark): `a(E, F, Δ)` on
prime divisors over `X` (MultiplierIdealsOfPairsAndPointSeparation §9.10a), terminal, canonical, log
terminal, log canonical, globally and at a point; for `F = T_X` the classes of §9.10a. *Sourced over
`ℂ`, to establish over characteristic-zero fields*: invariance of discrepancies under crepant pullback
(Cascini–Spicer 2021, Lemma 2.6); canonicity under `K_F̃ ∼_ℚ p^*K_F` (Druel 2021, Lemma 4.2); regular
and weakly regular Gorenstein foliations are canonical (Araujo–Druel 2013, Lemma 3.10; Druel 2021,
Lemma 5.9 with Example 5.11 as the Check); the canonical class and the classes under finite covers
(Cascini–Spicer 2025, Proposition 2.2 and Lemma 2.8; Druel 2021, Lemma 3.4).

**T11. Criteria for foliations by curves** [4.4–4.5]. *Sourced over `ℂ`*: terminal at a closed point
exactly when the point is outside `Sing⁺(F)`, and for `K_F` Cartier exactly when the point is not
invariant (Cascini–Spicer 2025, Lemma 2.9; its proof passes through an analytic submersion
condition and refers to Bogomolov–McQuillan 2016, Lemmas I.1.3 and I.2.1, uncertified, so the
algebraic proof is to establish, with T3's formal splitting `Ô = O₁[[t]]`, `∂ = u·∂/∂t` in place of
the submersion). *By reference*: McQuillan 2008, Facts I.1.6, I.1.8, I.1.9,
Triviality I.1.11, Fact I.1.12 (proofs referred to the author's earlier preprint), and Cascini–Spicer
2025, Propositions 2.16 and 2.17 (proofs referred to McQuillan–Panazzolo 2013, Facts I.ii.4 and III.i.3;
that paper is waived and cited by these locators alone): log canonical at a singular point exactly
when the linear part is not nilpotent; the log canonical non-canonical germs; index-one covers;
canonical foliations by curves are non-dicritical (Cascini–Spicer 2025, Lemma 2.6, by reference to
McQuillan–Panazzolo 2013, Corollary III.i.4). McQuillan 2008, §I.2 (Facts I.2.1, I.2.4, I.2.8,
Corollary I.2.2, Observation I.2.6) shares this status. These are not targets until the design reads
a proof in another opened source or establishes one independently (from T3–T5 and T10); otherwise
they stay named results with their locators, outside the final targets.

**T12. Reduction of singularities on surfaces** [5.1–5.3]. Setting: `X` smooth surface of finite
type over a field `k` of characteristic zero, `F` a foliation by curves. *Sourced* definitions:
presimple and reduced (simple) singular points (Cano 2004, Introduction, pp. 911–912; Mattei–Moussu
1980, IV.3 for their weaker notion, kept apart); the formal types a), b-1), b-2) (Cano 2004, p. 911,
holomorphic, with the misprint in b-2) corrected from the general form b-k) on p. 913). *Sourced
analytically* (Mattei–Moussu 1980, Appendice I, Théorèmes 2 and 3; the proof there follows van den
Essen and is formal in nature): reduction by point blow-ups to order at most one with reduced 1-jets.
*Headline, to establish*: after finitely many blow-ups of closed points, each at a non-reduced
singular point, every singular point of the transform is reduced (Seidenberg 1968, uncertified,
recalled in Cano 2004, Introduction, p. 911), first for `k` algebraically closed, then over any
field of characteristic zero with reducedness tested over `k̄`. McQuillan 2008, Fact I.2.9 (canonical
singularities after blow-ups in invariant centres) is by reference to Seidenberg 1968 and follows
from the headline with T11; Counterexample I.2.10 (characteristic 5) is a Check that characteristic
zero is needed.

## Suppliers

All on main unless stated; each is imported by name and section. The merge order
(`merge-order/ORDER.txt`) places every listed roadmap that it contains before a new roadmap.

- **NashBlowups** §4.2 (Lie derivative on `Ω_{R/k}`, stable annihilators) and §4.3 (radical and
  minimal primes over a derivation-stable ideal in a Noetherian `ℚ`-algebra).
- **DiophantineApproximationAndTranscendence** §5.4 (in characteristic zero the differentials of a
  transcendence basis are a basis of `Ω_{E/C}`) and §5.6 (`lieDerivativeOneForm`, Cartan's formula in
  degree one).
- **K3Surfaces** §0.2 (openwise bracket of vector fields from
  `Scheme.relativeDifferentialsHomEquiv`), after the amendment to every characteristic.
- **SchemeAndStackFoundations** §0.6 (reflexive sheaves, hulls, Hartogs; saturation to be added),
  §0.30 (normal schemes), §3.4 (Weil divisor classes, `picardToClassGroup`), §4.17 (strict normal
  crossings divisors). Two pull requests revising this roadmap are open; the design reads the section
  numbers at their heads before citing.
- **AlgebraicModuliForArithmeticGeometry** §9.10 (`logDeRhamComplex`, SNC relative to `k`, the
  comparison with the absolute notion over a perfect field) with **CrystallineCohomology** §CR.5.1 and
  §CR.5:log-algebra.4 (log differentials of a divisorial log structure).
- **AlgebraicModuliForArithmeticGeometryPartII** §0.7 (ℚ-Cartier divisors) and
  **MultiplierIdealsOfPairsAndPointSeparation** §9.10a (folder
  `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/MultiplierIdealsOfPairsAndPointSeparation`:
  prime divisors over `X`, pullback of ℚ-Cartier Weil divisors, discrepancies, klt and lc pairs).
- **DerivedDeRhamCohomology** §2.7, §2.10, §2.12 (de Rham differential and complex of an algebra).
- **DynamicalDegreesOfRationalMaps** §1.1 (pullback of function fields along a dominant rational map).
- **FormalLaurentPuiseux** §1.4 and §1.6 (formal coordinates and derivations of `K[[t]]`).
- **JetSchemesAndArcSpaces** §0.2 (open pull request #3792, not yet in `ORDER.txt`): infinite-order
  Hasse–Schmidt derivations. It must merge before this roadmap.
- **Mathlib** (pinned): `Derivation` and its Lie bracket, `LieRinehartAlgebra`, `LieRinehartSubalgebra`,
  `KaehlerDifferential`, `KaehlerDifferential.tensorKaehlerEquivOfFormallyEtale`,
  `MvPowerSeries.pderiv`, `Module.End.exists_isNilpotent_isSemisimple`,
  `Module.End.isNilpotent_isSemisimple_unique`, `Scheme.RationalMap`.
- **Tau Ceti** (pinned): `TauCeti.stableDerivations` and `TauCeti.mem_stableDerivations` (a Lie
  subalgebra of `TauCeti.derivationLieAlgebra R A` preserving a submodule; the bridge to
  `Derivation k A A` and its `A`-module structure is part of the design),
  `TauCeti.Algebra.conductor`, `Derivation.extendOfIsLocalization`, `Derivation.continuous_adic`,
  `Derivation.apply_eq_zero_of_isAlgebraic`, `Derivation.isNilpotent_apply_of_isNilpotent`,
  `PowerSeries.mkDerivationEquiv`, `MvPowerSeries.pderiv_subst`, `Scheme.relativeDifferentials`,
  `Scheme.Modules.Derivation`, `Scheme.relativeDifferentialsHomEquiv`,
  `TauCeti.AlgebraicGeometry.relativeDifferentialsGenericStalkEquiv`, `IsNormalScheme`,
  `Scheme.IdealSheafData.blowup`.

## Consumers

No filed roadmap consumes it yet; the likely consumers are:

- the planned roadmap on the reduction of singularities of foliations in codimension one and in
  dimension three (Cano 2004; Cano–Roche–Spivakovsky 2014; Panazzolo; McQuillan–Panazzolo), which the
  targets WeightedBlowUps and WeightedResolutionCharacteristicZero already name as the owner of the
  lifting of vector fields to weighted blow-ups;
- roadmaps on the birational geometry and minimal model programme of foliated varieties (McQuillan
  2008 Parts II–IV, Cascini–Spicer, Druel, Araujo–Druel), and on algebraicity of leaves
  (PCurvature's research context and the Bost criterion cited by ArakelovGeometryAndAbelianHeights);
- roadmaps using logarithmic vector fields and free divisors (hyperplane arrangements, Painlevé
  spaces of initial conditions) and formal normal forms of vector fields (singular ODEs);
- IntegralClosureOfIdealsAndReductionsPartII and later resolution roadmaps, for T2 and the lifting of
  vector fields to normalizations and blow-ups, provided they come later in the merge order.

## Sources

The thirteen open texts below were read through the sources service and recorded in `sources.toml`
with their locators; the operator holds local copies of them (licence class `operator-local`; the
public origin is in the last column). Five paywalled works are recorded as `uncertified` and cited by
locator only, as attributions with an opened alternative or a route to establish.
McQuillan–Panazzolo 2013 is subscription content with no open copy and has no opened alternative for
the proofs T11 needs; its request was answered by a waiver, and it is recorded in `sources.toml` as
`waived`, cited by its locators alone. It is not requested again.

| key | work | locators used | access |
|---|---|---|---|
| seidenberg1966 | Seidenberg, Derivations and integral closure, Pacific J. Math. 16 (1966) 167–173 | §3 Theorem and corollaries, §4, §5 | publisher open (MSP) |
| brownKuan1972 | Brown–Kuan, Ideals and higher derivations in commutative rings, Canad. J. Math. 24 (1972) 400–415 | Introduction, Preliminaries, Theorems 1, 5, 6, Corollary 1 of Theorem 6, Example 2 | publisher open (Cambridge Core) |
| martinet1981 | Martinet, Normalisation des champs de vecteurs holomorphes, Sém. Bourbaki exp. 564 (1981) 55–70 | §1.1, Remarques 1–2, Proposition 1, definition of normal form, §2.1 | Numdam |
| mcquillan2008 | McQuillan, Canonical models of foliations, PAMQ 4 (2008) 877–1012 | §I.1 (Definitions I.1.1–I.1.5, Facts I.1.6–I.1.12), §I.2 (I.2.1–I.2.11) | published version (International Press), operator-local |
| araujoDruel2013 | Araujo–Druel, On Fano foliations, Adv. Math. 238 (2013); arXiv:1112.4512 | Definitions 2.1, 2.2, 2.4, 2.5, Remark 2.3, Lemmas 2.7, 3.10, paragraph 4.4 | arXiv |
| druel2021 | Druel, Codimension one foliations with numerically trivial canonical class on singular spaces, Duke 170 (2021); arXiv:1809.06905 | §2.5, §2.6, Definition 3.1, §3.1–§3.4, Lemmas 3.4, 3.5, 4.2, 5.9, Definitions 4.1, 5.4, Examples 5.5, 5.11 | arXiv |
| cascSpicer2021 | Cascini–Spicer, MMP for co-rank one foliations on threefolds, Invent. Math. 225 (2021); arXiv:1808.02711 | §2.1–§2.4, Definitions 2.1, 2.2, 2.17, Lemma 2.6 | arXiv |
| cascSpicer2025 | Cascini–Spicer, On the MMP for rank one foliations on threefolds, Forum Math. Pi 13 (2025) e20; arXiv:2012.11433 | §2.1, §2.2, §2.7, §2.8, Lemmas 2.1, 2.8, 2.9, Propositions 2.2, 2.16, 2.17, 2.32 | arXiv; published version open access, same numbering |
| saito1980 | K. Saito, Theory of logarithmic differential forms and logarithmic vector fields, J. Fac. Sci. Univ. Tokyo 27 (1980) 265–291 | (1.1)–(1.8) | UTokyo repository scan (OCR) |
| cano2004 | Cano, Reduction of the singularities of codimension one singular foliations in dimension three, Ann. of Math. 160 (2004) 907–1011 | Introduction pp. 908–913, §1.1, Appendix Definition 15 | publisher open (Annals) |
| canoRocheSpivakovsky2014 | Cano–Roche–Spivakovsky, Reduction of singularities of three-dimensional line foliations, RACSAM 108 (2014); arXiv:1009.1348 | Introduction, §0 | arXiv |
| rebeloReis | Rebelo–Reis, On resolution of 1-dimensional foliations on 3-manifolds, arXiv:1712.10286v3 (2020) | §1 (terminology only) | arXiv |
| matteiMoussu1980 | Mattei–Moussu, Holonomie et intégrales premières, Ann. Sci. ÉNS 13 (1980) 469–523 | IV.3, Appendice I Théorèmes 2 and 3 | Numdam |
| seidenberg1967 | Seidenberg, Differential ideals in rings of finitely generated type, Amer. J. Math. 89 (1967) 22–42 | Theorems 1 and 5 | paywalled, uncertified |
| seidenberg1968 | Seidenberg, Reduction of singularities of the differential equation A dy = B dx, Amer. J. Math. 90 (1968) 248–269 | the reduction theorem | paywalled, uncertified |
| zariski1965 | Zariski, Studies in equisingularity I, Amer. J. Math. 87 (1965) 507–536 | Lemma 4 (attribution) | paywalled, uncertified |
| matsumura1986 | Matsumura, Commutative ring theory, CUP (1986) | Theorem 30.1 (named only) | paywalled, uncertified |
| bogomolovMcQuillan2016 | Bogomolov–McQuillan, Rational curves on foliated varieties, Simons Symposia, Springer (2016) 21–51 | Lemmas I.1.3, I.2.1 (as cited by Cascini–Spicer 2025) | paywalled, uncertified |
| mcquillanPanazzolo2013 | McQuillan–Panazzolo, Almost étale resolution of foliations, J. Differential Geom. 95 (2013) 279–319 | Facts I.ii.4, III.i.3, Corollary III.i.4 | subscription content; waived (cited by locator alone) |

The arXiv versions of Araujo–Druel, Druel and Cascini–Spicer 2021 are the numbering cited; the design
checks the published numbering for each locator it keeps (for Cascini–Spicer 2025 the published
numbering of the cited lemmas and propositions was checked and agrees).

## Risks

- **Much of the filed text is "to establish".** The sources of Layers 2–4 work over `ℂ` and several
  arguments are analytic (Saito 1980 throughout; Cascini–Spicer 2025, Lemma 2.9 (3); the
  holomorphic normal forms of Cano 2004). The algebraic forms over a field of characteristic zero
  (T7–T12) must be derived before they become targets; a design that cannot derive them keeps them
  as named results with their analytic setting, not as targets.
- **Proofs by reference.** McQuillan 2008's facts on foliations by curves (I.1.6–I.1.12, I.2.x) refer
  their proofs to a preprint, and Cascini–Spicer 2025, Propositions 2.16–2.17 and Lemma 2.6, to
  McQuillan–Panazzolo 2013, which has no open copy and is waived (cited by locator alone); the log
  canonical criterion (T11) and the surface classification depend on them. No text of their proofs
  will be supplied, so the design either proves them (the log canonical criterion from the formal
  Jordan decomposition and normal forms, T4–T5, with the discrepancy computations of T10) or leaves
  them named, with their locators, outside the final targets. Seidenberg 1968 (the original reduction
  theorem) is also paywalled; T12 must be proved from Mattei–Moussu's Appendice I. If these proofs
  cannot be supplied, T11 and the canonical-singularity form of T12 stay out of the final targets.
- **Prerequisite amendments.** K3Surfaces §0.2 (bracket only in characteristic `p`) and
  SchemeAndStackFoundations §0.6 (no saturation) must be amended first, or the design takes
  ownership of saturation as stated in the Scope.
- **An open supplier.** JetSchemesAndArcSpaces (#3792) is an open pull request and is not in the
  merge order; T1–T3 in their higher-derivation form wait for it. Stating them only for one
  derivation in characteristic zero would be the route-specific special case the principles forbid.
- **Divisors on non-proper schemes.** AlgebraicModuliForArithmeticGeometryPartII §0.7 sets up
  ℚ-Cartier divisors for a proper morphism; T10 needs ℚ-Cartier Weil divisors and their pullback on
  normal schemes of finite type, which MultiplierIdealsOfPairsAndPointSeparation §9.10a uses on normal
  varieties. The design confirms that §9.10a covers the non-proper case before importing it.
- **Carrier mismatch.** `TauCeti.stableDerivations` is a Lie subalgebra over the base ring of the
  derivations of a possibly non-associative algebra; the roadmap needs the stabiliser as a
  Lie–Rinehart subalgebra of `Derivation k A A` (an `A`-submodule). The bridge is small but must be
  planned once.
- **Size.** Six layers with nineteen sources is a large design; the design may defer T11–T12 to a
  Part II if the by-reference proofs cannot be closed, rather than weaken the general statements.
