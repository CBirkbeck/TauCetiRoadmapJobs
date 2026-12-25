Verdict: part-ii
Name: NeronModelsAndHeightsPartII
Base: NeronModelsAndHeights
Owner: none

## Scope

NeronModelsAndHeightsPartII is Part II of the two-part roadmap NeronModelsAndHeights. Part I is the
open board target TARGET-NeronModelsAndHeights (#45398, claimed, no triage file yet): the projective
line over 𝔽_p with its torus and ends, the two base tools, Néron models over the base curves with
the class of Néron models, identity models, the Lie bundle and volumes. This part starts where
Part I stops and consumes it; the two do not overlap, so this target is not merged into Part I.
Like DivisorClassesOnSurfacesOverFiniteFieldsPartII and PartIII and AbelianDualityAndLifting, it
restates, in the shape the formal library OAI26lib gives them, statements about the library's own
objects, each with a route through the tree.

The roadmap owns:

- **Frobenius polynomials (filed §1, Layer 1).** For a commutative group `G` over a finite field
  `k`: polynomials fitted to the normalised point counts, the chosen Frobenius polynomial, its
  trace and its arithmetic polynomial (a); the theorem for `G` as a conjunction of six clauses
  (b); the Frobenius-polynomial hypothesis as a statement (c); the consequences given the theorem
  (d), with the extension of the field.
- **Local factors at every place (filed §2, Layer 2).** Local Galois data with the root-of-unity
  tests for inertia and geometric Frobenius and the library's first ℓ-adic cohomology `H_ℓ(A)` of
  `A_K̄` (a); local polynomials (b); the local factors class, the headline (c); the comparison
  `e : V_ℓ A ≅ H_ℓ(A)` up to the factor `q` on tested elements (d); the route of (c) through the
  unramified ring (e); the equal-characteristic reading of the tests (f); the local setup, the
  equivalence of the residue tests with the root-of-unity tests (g).
- **Heights (filed §§3–5, Layer 3).** Absolute degrees, the height of a pairing characterised by
  ALL good models with connected fibres, witnesses, regulators (§3); the weak Mordell–Weil
  statement over the torus and the Mordell–Weil package, the headline (§4); the proper-height
  class (§5).
- **Five additions to roadmaps on main** (filed Needs of §1, numbered (1)–(5), with the clauses
  (3b), (3c)), planned as gaps of the design, each reduced to what is not already stated (see
  Suppliers).

Boundaries.

- **Upstream, not downstream, of nothing in the DivisorClasses family.** The filing says the
  roadmap "supplies" DivisorClassesOnSurfacesOverFiniteFields (DIV, roadmap PR #8015). That is the
  formal route only: OAI26lib proves the class of DIV §10.7 (a) through the classes of this family,
  while DIV proves §10.7 (a) itself from §10.7 (c) (Kato–Trihan) and cites no roadmap of this
  family. This part builds on DIV-II and DIV-III, which cite DIV; so DIV, DIV-II and DIV-III are
  suppliers here, and no Needs edge from DIV to this family may be written.
- **What DIV already states is cited, not planned again.** DIV §4.3 (a) (local Euler factors at
  every place: integral, value 1 at 0, independent of ℓ), §4.4 (a)–(d) (finite generation over a
  global function field; the Néron–Tate pairing through the Poincaré bundle, equal to `log q` times
  HeightsRationalPointsAndObstructions (HRPO) §0.21's pairing; nondegeneracy modulo torsion and
  equal ranks; `Reg(A/K) ≠ 0`), §4.5 (`c_v ≥ 1`, `c_v = 1` at good places) and §10.4 (the
  statement-file notions; every place satisfies `Setup(v)`; `NT` determines the pairing of §4.4,
  which includes the existence of a proper model and unique extension of points). The design must
  cite these where filed §§2(c), 2(g), 3(d), 4(b) and 5 use the same mathematics, and own only the
  library's forms, the passage between the library's objects and the tree's, and the clauses DIV
  does not state (the local volume `P(1)·c_v`, the reverse of the Frobenius polynomial of a good
  fibre, the residue-test equivalences, the height characterised by all good models, the witness,
  the bounded difference of §5).
- **No cycle with TransferToTheTorus.** The filed route of §4(b), step (5), takes the restricted
  models of TransferToTheTorus §3(c) (open target #45400), and TransferToTheTorus cites this part
  (§§1(a), 1(c), 1(d), 3(b), 3(d), 4(b) and steps (1)–(3) of its route). Kept as filed this is a
  cycle. The design breaks it by moving the edge: finite generation is HRPO §5.13b (any field
  finitely generated over its prime field), so §4(b) has a complete route through the tree (G4
  below) and step (5) becomes a recorded paragraph of the Lean's route, not a Needs item.
- **Hypotheses that the tree proves become theorems** (General forms): the Frobenius-polynomial
  hypothesis §1(c) (addition (1)); the weak Mordell–Weil statement §4(a) (HRPO §1.6 with
  NeronModelsAndSemistableAbelianVarieties (NM) §1.8); the class of the dual (AbelianDualityAndLifting
  2.4, a board design). The filed conditional forms stay final targets as filed.
- Resolution enters only as provenance: (R₀) is DIV §10.6 and ResolutionInPositiveCharacteristic
  §8.1 (PR #7690); the filing's "RPC §3" is stale. No statement here assumes (R) or (R₀). The
  library's instance routes (étale local surjectivity, Gysin maps, the Weil theorem for its own
  cohomology, Hochschild–Serre, the bounds class, tameness on the torus, Weil restriction) are
  recorded paragraphs, not suppliers.
- Nothing on the Néron models, identity models or volumes themselves (Part I), on the comparison of
  §§2(g), 3 and 5 with the objects of DIV §10.4's final statement (FunctionFieldLeadingTerms, as
  filed), or on the instance route of §1(c).

Organisation and numbering. Layers as filed: Layer 1 (§1) Frobenius polynomials: 1.1; Layer 2
(§2) local factors: 2.2; Layer 3 (§§3–5) heights: 3.3, 3.4, 3.5. The filed `§N` becomes the
section with minor id `N`; clause letters, the numbered steps (1)–(7) of §4(b)'s route and the
addition numbers (1)–(5), (3b), (3c) are kept. Six sibling targets cite this part by filed `§N(x)`,
by "steps (1)–(3)" and by "addition (1)" and "addition (5) … clause (e)" (Consumers), so all three
numberings must survive the design.

Filed ids of other entries, mapped to their current ids (the design cites the right-hand side):

- "DIV-III §1(a)–(b)" (bases, places, completions) → DIV-III §1.1 (a)–(c) (PR #8864).
- "DIV-III §2(b)" (commutative groups over a scheme) → DIV-III Conventions, "Group schemes", and
  for the library's point-functor form AbelianDualityAndLifting 1.1 (filed ADL §1).
- "DIV-III §6, Needs" (surjectivity of Pic onto the generic fibre for factorial local rings) →
  SchemeAndStackFoundations §3.9 as DIV-III states it (surjectivity of Pic along flat monomorphisms
  with noetherian source), an addition of DIV-III at PR #8864.
- "DIV-III §9" (Hochschild–Serre) → no section: DIV-III replaces it by cited theorems; provenance
  only (weak Mordell–Weil instance).
- "DIV-II §2(b)" (duality predicate) → DIV-II §1.2 (b) (PR #8589). "DIV-II §3" (Weil restriction
  class) → its home is AbelianSchemesAndArithmeticModuli (ASAM) §A6.30; provenance only.
- "the top §3(b)/§3(c)/§3(d)/§3(e)" → DIV §10.4 (duals, Néron–Tate functions, local data, Néron
  models and volume data); "the top §12(a)" → DIV §10.7 (a).
- "RPC §3" ((R₀)) → DIV §10.6 and ResolutionInPositiveCharacteristic §8.1.
- "ADL §1", "ADL §4", "ADL §1, Addition 6" → AbelianDualityAndLifting 1.1, 2.4 and its Addition 6
  (`[n]` étale on a smooth commutative group over any base; home GroupSchemesOverABase Layer 5).
- Part I's filed ids (§§1(d), 2(a)–(c), 3(b)–(c), 4(c), addition (A2)) stay as filed until Part I
  has a design.

Statuses as filed: T1 (route complete from Mathlib, Tau Ceti, cited sections, the additions and
earlier sections); T2 (exact statement, the library's route in order). The library works in
universe 0 (`k : Type`, `Scheme.{0}`): "proved in the collection's Lean development" refers to the
universe-0 case and only to declarations with closed terms (OAI26lib,
FunctionFieldBSD/Assembly/BirchSwinnertonDyer.lean: §1(c) file lines 142–151, §4(a) 178–183, §4(b)
189–197, §2(c) 464–469, §5 518–523, §2(g) 525; all checked).

## Final targets

Locators are files of OAI26lib at commit 25d68c0, folder lean/OAI/AlgebraicGeometry/FunctionFieldBSD.
Every filed line locator of the Source lines was checked against that commit (report).

**As filed (the library's shape).**

1. *Frobenius polynomials (1.1; FrobeniusPolynomials/Defs.lean `ByCounts`, `poly`, `tr`;
   Spec.lean `arithPoly`, `Result`, class `Available`).* For `k` a finite field and `G` a
   commutative group over `Spec k`: (a) `P ∈ ℚ[X]` is fitted to the counts of `G` if monic,
   `P(0) ≠ 0`, every complex root `α` has `‖α‖² ≤ 1/#k`, and, whenever all relative dimensions
   of `G` equal `d`, for every finite field `k′` with `k → k′` and `#k′ = (#k)^n`, the product of
   `1 − α^n` over the complex roots with multiplicity is `#G(k′)/(#k′)^d`; the Frobenius polynomial
   is a chosen fitted polynomial, its trace minus its subleading coefficient, the arithmetic
   polynomial `P(0)⁻¹·X^(deg P)·P(1/X)`. (b) The theorem for `G`: (i) fitted, (ii) unique,
   (iii) `G(Ω)[ℓ]` finite for `Ω` algebraically closed over `k` and `ℓ` prime nonzero in `k`,
   (iv) for every ring endomorphism `σ` of `Ω` with `σ(x)^#k = x` fixing the point, the image in
   `ℚ_ℓ[X]` is the characteristic polynomial of `σ` on `V_ℓ G(Ω)`, (v) degree `2d` and (vi) value
   `(#k)^(−d)` at 0 for an abelian variety. (c) The hypothesis: (b) for every finite field and
   every good `G`. (d) The consequences given (b) (T1), with the extension of the field
   (FrobeniusPolynomials/API.lean, Extension.lean:89, 111). Status: (a)–(c) definitions, (d) T1.
2. *Local factors (2.2; NeronModels/LocalPoly.lean `inertia`, `geomFrob`, `H`, `invSpace`,
   `IsLocalPoly`; LocalFactors.lean `LocalFactorFacts`, class `LocalFactors`;
   StatementComparison/LocalSetup.lean class `LocalSetup`).* (c), the headline: for every base,
   every abelian variety `A` over `K` and every place `v` (with `loc_v` and `q = q_v`), there is
   exactly one local polynomial; for every Néron model `N` of `A` and every local polynomial `P`:
   `P(0) = 1`, `P(1) > 0`, `c_v(N) ≠ 0`, the local volume of `N` at `v` is `P(1)·c_v(N)`, and for
   every good `G` over `k_v` identified with the fibre of `N` at `v`, `P` is the reverse of the
   Frobenius polynomial of `G` and `c_v(N) = 1`. Every reduction type. Status T2, proved in the
   collection's Lean development given the class of the dual, the class of Néron models and
   §1(c). (d) Given the class of the dual: `H_ℓ(A)` finite-dimensional and a `ℚ_ℓ`-isomorphism
   `e : V_ℓ A(K_v^alg) → H_ℓ(A)` with `σ(e(x)) = q·e(σ_* x)` for every geometric Frobenius `σ`
   for `q` (T2). (g) For every base and place: `O_v^alg` (integral closure of `Ô_v` in `K_v^alg`)
   is local; `σ` acts on residues by the first power iff it is inertia, by the `q_v`-th power iff
   it is a geometric Frobenius for `q_v`; such a `σ` exists (T1, proved in the collection's Lean
   development, no class argument).
3. *Heights and regulators (3.3; Heights/NeronTateHeight.lean `Base.absDeg`, `IsHeight`;
   Witness.lean `HeightWitness`; Reg.lean `IsRegulator`).* The absolute degree; `h` is a height
   for `(A, D, P)` if for ALL good `G`, `H` over `X` with cartesian identifications along `η`,
   every `L ∈ Pic(G ×_X H)` restricting to `P` and trivial along the zero section, and every
   section `z` extending `(x, y)`, `h(x, y)` is the absolute degree of `z^*L`; witnesses; two
   heights agree given a witness; regulators as absolute determinants on bases modulo torsion
   (empty determinant 1). Status T1 (definitions and the uniqueness remark).
4. *Finite generation and the Mordell–Weil package (3.4; Heights/Weak.lean class `WeakMW`;
   MWSpec.lean class `MWPackage`).* (a) For every prime `p` and abelian scheme `A` over
   `Spec 𝔽_p[T, T⁻¹]`, some `n ≥ 2` has `A(torus)/n` finite (a statement). (b), the headline: for
   every base, `A(K)` is finitely generated for every abelian variety `A` over `K`; for every dual
   triple `(A, D, P)` there is exactly one height, a witness exists, and every height has a
   regulator `r > 0`. Status T2, proved in the collection's Lean development given the class of the
   dual, the classes of Néron models and identity models, the Weil restriction class, (a) and the
   base tools. The design keeps steps (1)–(3) of the route (identity models; extension of `P`
   normalised along the zero section, unique by addition (2); the height as the absolute degree on
   sections extended by the finite indices) as named clauses, because TransferToTheTorus cites
   them.
5. *Heights from proper models (3.5; Heights/ProperSpec.lean class `ProperHeights`).* For every
   base and dual triple: (model) a proper `M → X` with `A × D` its generic fibre and `L ∈ Pic M`
   restricting to `P`; (extend) every `K`-point of a proper `M → X` extends to exactly one section;
   (bound) for every height `h`, proper `M` and `L` restricting to `P`, the absolute degree of
   `s^*L` differs from `h(x, y)` by a bounded amount, uniformly in `(x, y)` and sections `s`.
   Flatness not asked. Status T2, proved in the collection's Lean development given the classes of
   Néron models, identity models and the dual.

**General forms (final targets beside the filed ones).**

- *G1, the Frobenius-polynomial hypothesis holds.* For every finite field `k` and every
  commutative group scheme `G` of finite type over `k`, smooth with geometrically connected
  fibre, the theorem (b) holds; in particular §1(c) holds. Route: addition (1) (below) read through
  the identification of the library's groups, points and relative dimensions with the
  scheme-theoretic ones (AbelianDualityAndLifting 1.1; DIV-II §1.1). T1 given addition (1). The
  filed §1(c) stays a final target as a statement.
- *G2, local factors over every local field.* For every nonarchimedean local field `K` with finite
  residue field `k` of `q` elements (any characteristic), every abelian variety `A` over `K` with
  Néron model `N` and every `ℓ ≠ char k`: `P_v(A, T)` of ArithmeticGaloisRepresentations (AGR)
  §6.3 is `det(1 − qT·Φ | V_ℓ N⁰_k(k̄))`, which is the reverse of the Frobenius polynomial of
  `N⁰_k` evaluated at `qT`; `#N_k(k) = #Φ_A(k)·#N⁰_k(k)`; and `P_v(A, 1/q)·#Φ_A(k) = #N_k(k)/q^d`.
  This is additions (3) and (4) read with (1). The filed §2(c) is its global-function-field form
  in the library's objects, and with G1 and AbelianDualityAndLifting 2.4 it holds without the class
  of the dual and without §1(c) as hypotheses (Part I's classes of Néron models remain inputs
  until Part I settles them).
- *G3, the weak Mordell–Weil statement holds.* §4(a) holds for every `p` and every abelian scheme
  over the torus, with every prime `n ≠ p`: `A(torus) = A(𝔽_p(T))` because an abelian scheme over
  the regular one-dimensional torus is the Néron model of its generic fibre (NM §1.8), and HRPO
  §1.6 gives `A(K)/mA(K)` finite for every global `K` and `m` prime to `char K`. The general form
  is HRPO §1.6 itself, cited and not restated.
- *G4, the Mordell–Weil package with a route through the tree.* §4(b) holds without (a), without the
  Weil restriction class and without TransferToTheTorus §3(c): finite generation is HRPO §5.13b
  (`AbelianVariety.finitelyGeneratedField_points_fg`, every field finitely generated over its prime
  field; DIV §4.4 (a) is the same statement over global function fields); existence and uniqueness
  of the height and the witness come from addition (5) (a) with addition (2) and the Néron property
  (every good model maps to the identity components); positivity of the regulator from the
  identification in addition (5) (d) with DIV §4.4 (c)–(d) (or HRPO §1.11 directly, the trace
  points being finite).
- *G5, Picard groups of a faithfully flat family (addition (2) at its published generality).* For
  `f : X → Y` faithfully flat, quasi-compact or open, `X`, `Y` locally noetherian, `Y` normal, and
  the fibres of `f` over the points of codimension one of `Y` integral: every invertible
  `O_X`-module trivial on the fibres over the generic points of `Y` is `f^*` of an invertible
  `O_Y`-module (EGA IV₄, Corollaire 21.4.13, p. 361, with 21.4.9 and 21.4.11). The filed form
  (noetherian regular integral base, smooth separated finite-type `π` with geometrically integral
  fibres) is a special case and stays a final target as filed.

## Suppliers

On main (all earlier than any open roadmap):

- NeronModelsAndSemistableAbelianVarieties: §1.8 (abelian schemes are Néron models), §1.9 (global
  Néron models over Dedekind bases), §1.10 (étale base change), §2.1 (identity component, and
  `M_k⁰` geometrically irreducible), §2.2 (component group; rational components are the Galois-fixed
  ones), §2.3 (Chevalley's decomposition, stated for EVERY smooth connected commutative group over a
  perfect field), §2.6 (elliptic case of the count with Lang), §5.0a (finite-étale specialization of
  torsion for abelian schemes over a henselian discrete valuation ring), §§5.0b–5.0c (good
  reduction), §5.3i (Mathlib's local polynomial), §5.6 (`P_v` integral and independent of ℓ, for
  semistable `A` and by descent), §6.4b (connected Néron localization; local component calculation
  at number-field places), §6.8 (elliptic Tamagawa numbers count rational components).
- HeightsRationalPointsAndObstructions: §0.10 (polarized function fields, weights `[k_v : k]`),
  §§0.18–0.21 (Tate limit, Néron–Tate heights, the symmetric bilinear form), §0.27a (generically
  trivial bundles on abelian schemes over a normal base), §0.34 (model heights agree with local
  heights), §1.6 (weak Mordell–Weil over global fields), §1.10 (Lang–Néron), §1.11 (function-field
  height kernel; definiteness modulo trace), §5.13b (finite generation over any field finitely
  generated over its prime field). §0.31 needs algebraically closed constants and is not used.
- AbelianVarietiesOverFiniteFields §1.2 (points over every finite extension:
  `#A(L) = charpoly(π^r)(1)`, `∏(1 − α_i^r)`).
- WeightsInEtaleCohomology §2.1 (geometric Frobenius acts on `V_ℓ A` as `π_A⁻¹`; the
  Frobenius-equivariant `H¹ ≅ Hom(V_ℓ A, ℚ_ℓ)` over finite fields).
- SchemeAndStackFoundations: §0.14 (henselian pairs, smooth and étale lifting), §2.11 (Hilbert 90,
  Kummer sequence), §2.15 (étale–Galois comparison), §3.4 (`classGroup_picard_locallyFactorial`,
  Picard excision).
- AbelianSchemesAndArithmeticModuli: §A1.5 (cube, `[n]^*L`), §A2.3 (Mumford map and biextension
  identities), §A4.1 (Tate module, Weil pairing), §A4.4 (2) (`H¹_ét ≅ Hom(T_ℓ A, ℤ_ℓ)` over
  algebraically closed fields), §A6.30 (Weil restriction; provenance only).
- ArithmeticGaloisRepresentations §6.3 (local Euler factors on `H¹ = (V_ℓ A)^∨` with geometric
  Frobenius); EtaleCohomologyFoundations §F.3a (inertia of a henselian trait);
  ReductiveGroupsPartII §RG2.3.7 (Lang's theorem); AdditivePolynomialsAndWoundUnipotentGroups
  §§4.2–4.3 (a smooth connected unipotent group over a perfect field is an affine space as a scheme).
- Mathlib: `Matrix.charpolyRev`, `Matrix.reverse_charpoly` (LinearAlgebra/Matrix/Charpoly/Coeff.lean:290,
  292), `Matrix.charpoly_inv` (:313), `IsAdicComplete.henselianRing` (RingTheory/Henselian.lean:153),
  `FiniteField.pow_card_sub_one_eq_one` (FieldTheory/Finite/Basic.lean:218), `AddCommGroup.fg_of_descent`
  (additive form of `CommGroup.fg_of_descent`, GroupTheory/Descent.lean:110; route record only),
  `WeierstrassCurve.localPolynomial` (AlgebraicGeometry/EllipticCurve/LFunction.lean:43; Checks).
- Tau Ceti: `TauCeti.GroupScheme.surjective_langMap` (AlgebraicGeometry/GroupScheme/Lang/Surjective.lean:105,
  Lang's theorem for geometrically connected commutative group schemes locally of finite
  presentation over a finite field, carrier `CommGrp (Over (Spec k))`),
  `TauCeti.AlgebraicGeometry.LineBundleClass.pullback_eq_one_iff_exists_prod_of_isOpenImmersion`
  (AlgebraicGeometry/CartierDivisor/Excision.lean:271, Picard excision),
  `AlgebraicGeometry.Scheme.Hom.pullback_genericFiberι_eq_one_iff`
  (AlgebraicGeometry/SpecialFiber/Picard.lean:68, the kernel over a discrete valuation ring).

Open roadmap pull requests, earlier in the merge order:

- DivisorClassesOnSurfacesOverFiniteFields (#8015): §§4.3 (a), 4.4 (a)–(d), 4.5, 10.4, 10.6, 10.7
  (see Scope).
- DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589): §§1.1, 1.2 (b).
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864): §1.1 (a)–(c), Conventions ("Group
  schemes"), and its addition SchemeAndStackFoundations §3.9.
- TwistedBundlesAndHermitianPencils (#7673): Conventions (i) (étale cohomology, plain limits).
- ResolutionInPositiveCharacteristic (#7690): §8.1, provenance only.

Board (not yet roadmap pull requests):

- NeronModelsAndHeights, Part I (TARGET #45398): filed §§1(d), 2(a)–(c), 3(b)–(c), 4(c), addition
  (A2) (finite index of `N⁰(X)` in `A(K)`; MilneADT, Chapter III, Proposition 9.2, p. 295, is a
  published form over a curve over a finite field).
- AbelianDualityAndLifting (DESIGN #45481): 1.1 (objects over a base, duality by `P`), 2.4 (the
  class of the dual), Addition 6 (`[n]` étale on a smooth commutative group over any base).

The five filed additions, searched by object (report lists the searches):

- *(1) AbelianVarietiesOverFiniteFields, after §1.2: Frobenius polynomials of smooth connected
  commutative groups.* Already stated: AbelianVarietiesOverFiniteFields §1.2 (counts for abelian
  varieties), WeightsInEtaleCohomology §2.1 (geometric Frobenius is `π_A⁻¹`), so clause (c) is a
  citation of these two; NM §2.3, AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3,
  ReductiveGroupsPartII §RG2.3.7 and `TauCeti.GroupScheme.surjective_langMap` supply the dévissage
  of the route. No roadmap, Mathlib or Tau Ceti declaration states point counts or a Frobenius
  polynomial for tori or for non-proper smooth connected commutative groups: clauses (a), (b), (d)
  are the addition. Scope note for the design: AbelianVarietiesOverFiniteFields states everything
  on Tau Ceti's `AbelianVariety`, so the addition widens its carrier to `CommGrp (Over (Spec k))`;
  if that is refused, the statement becomes an own section of Layer 1 here, not a new roadmap.
- *(2) SchemeAndStackFoundations §3.4: Picard group of a smooth family over a regular base.* Stated
  in the source at greater generality: EGA IV₄ Corollaire 21.4.13 (G5). Stated in the tree only in
  special cases: HRPO §0.27a (abelian schemes over a normal base) and Tau Ceti over a discrete
  valuation ring. The whole statement, at EGA's generality, is the addition.
- *(3) NM §5.6: the local polynomial through the identity component of the special fibre.* NM §5.6
  has integrality and ℓ-independence; the formula `det(1 − qT·Φ | V_ℓ N⁰_k(k̄))` for every reduction
  type is stated nowhere: addition. Clause (3b) (ASAM §A4.4): §A4.4 (2) gives the comparison over
  algebraically closed fields, WeightsInEtaleCohomology §2.1 its Frobenius-equivariant form over
  finite fields; the equivariance for automorphisms over a separably closed field is the addition.
  Clause (3c) (NM §5.0a): §5.0a has abelian schemes over a henselian discrete valuation ring;
  AbelianDualityAndLifting Addition 6 with SchemeAndStackFoundations §0.14 give the route; the
  statement for every smooth commutative group over a henselian local ring is the addition.
- *(4) NM after §6.8: counting points of the special fibre.* NM §6.8 and §2.6 are elliptic, NM §6.4b
  is at number-field places; `#N_k(k) = #Φ_A(k)·#N⁰_k(k)` for abelian varieties over a complete
  discrete valuation ring with finite residue field: addition (route: Lang, ReductiveGroupsPartII
  §RG2.3.7, with NM §2.2).
- *(5) HRPO §1.11a (new): the Néron–Tate pairing over a global function field by Néron models.* The
  extension of the Poincaré biextension to the identity component of one Néron model times the
  other is MilneADT, Appendix C, Proposition C.12 (p. 323; Grothendieck's SGA 7 VIII 7.1b), stated
  there over a discrete valuation ring, unique, so it glues over the curve;
  `log q` times HRPO §0.21's pairing, nondegeneracy and `Reg ≠ 0` are DIV §4.4 (b)–(d) with HRPO
  §1.11 (Conrad06, Remark 9.9, Theorems 9.10 and 9.15, Corollary 9.17). The addition is clauses
  (a) (the pairing as the degree `λ(s^*𝒫)` on `N⁰ ×_X M⁰`, independent of the models), (b) (the sum
  of local orders), (c) (bounded difference on every proper model, hence the limit), (e) (the
  one-sided form, which FunctionFieldLeadingTermsPartII cites), and in (d) only the identification
  of the degree pairing with `log q` times HRPO's form; the kernels and the determinant are cited
  (HRPO §1.11), not restated. No roadmap has a §1.11a or any pairing defined by degrees on Néron
  models.

## Consumers

Open board targets that cite this part by filed id:

- TransferToTheTorus (#45400): §§1(a), 1(c), 1(d), 3(b), 3(d), 4(b) and steps (1)–(3) of its route.
- FunctionFieldLeadingTerms (#45410): §1. FunctionFieldLeadingTermsPartII (#45411): §§1, 3(b) and
  addition (5) (e) at HRPO §1.11a. FunctionFieldLeadingTermsPartIV (#45413): §1. The filing also
  names FunctionFieldLeadingTerms for every class of this part and for the comparisons with DIV
  §10.4.
- CrystalsAndSyntomicWindowsPartV (#45405): §1(a)–(c) and addition (1) (degree and trace of the
  Frobenius polynomial).

## Sources

Every text below was read through the sources service and is recorded in
`packages/NeronModelsAndHeightsPartII/sources.toml`; no text is missing, so no references request
is made.

- OAI26TCD: OpenAI, *The Tate conjecture for divisors in positive characteristic*, December 19,
  2026 edition (github.com/openai/math at 25d68c0, `paper.pdf`; Apache-2.0; author-page; not peer
  reviewed). Cite printed numbers: §1.2 and formula (1.1) (p. 2: `P_v` with inertia invariants and
  geometric Frobenius at all places, `c_v` the rational components, `Reg` with natural logarithms);
  Definition 13.3 (p. 63, the Lang–Néron group, finite generation by citation of Conrad06 Theorem
  7.1); Lemma 13.7 and its proof (pp. 65–67: the degree pairing of the Poincaré biextension on the
  Néron model and the identity component of the dual's, times `log q`, through MilneADT III C.12);
  Lemma 13.12 and its proof (pp. 69–73: `[ℓ]` étale surjective on the identity component, `V_ℓ A ≅
  H¹(1)` through a polarization). The filing's "l." numbers fit neither `paper.pdf` nor
  `build/main.tex`; never cite them.
- OAI26lib: the formal library at the same commit (Apache-2.0, author-page; machine-written,
  read as text). The 46 files of the Source lines were read; all filed line locators match.
- EGA4-4: Grothendieck–Dieudonné, EGA IV₄, Publ. Math. IHÉS 32 (1967), Numdam (open repository):
  Proposition 21.4.9 (p. 358), Corollaires 21.4.11 (p. 360) and 21.4.13 (p. 361), for addition (2)
  and G5.
- MilneADT: J. S. Milne, *Arithmetic Duality Theorems*, 2nd ed. (author's PDF): Chapter III,
  Proposition 9.2 (p. 295; Part I's (A2) and the localization sequence over a curve over a finite
  field), Appendix C, Proposition C.12 (p. 323; extension of the Poincaré biextension over a
  discrete valuation ring), for addition (5).
- Conrad06: B. Conrad, *Chow's K/k-image and K/k-trace, and the Lang–Néron theorem*, Enseign. Math.
  52 (2006) (author's page; preprint pagination): Theorem 7.1 and Corollary 7.2 (p. 23), Remark 9.9
  and Theorem 9.10 (p. 34), Theorem 9.15 (p. 35), Corollary 9.17 (p. 37); the sources HRPO §§1.10,
  1.11, 5.13b already cite, for §4(b) and addition (5) (d).

The routes of the additions in the filing, of §1(d), §2(g) and of the uniqueness remark of §3(c)
are the filer's own and need no further text. For addition (3) the classical reference is
Serre–Tate, *Good reduction of abelian varieties*, Ann. of Math. 88 (1968), §1; it is paywalled and
not needed by the filed route, so it is not recorded.

## Risks

- *Base not yet designed.* Part I is an open target (#45398) without a triage file. If its verdict
  or name changes, Base and every "Part I §…" citation change with it; its filed ids must be mapped
  to its design ids when it has one.
- *Board-only suppliers.* Part I and AbelianDualityAndLifting are board packages, not roadmap pull
  requests, so the section check reports their citations UNRESOLVED until they are ported: a
  sequencing matter, not a defect of this design. The open pull requests #8015, #8589, #8864, #7673
  and #7690 may still renumber the cited sections.
- *Duplication with DIV.* A design that restates DIV §§4.3–4.5 or §10.4 (finite generation, the
  pairing, its nondegeneracy, `Reg ≠ 0`, `c_v` facts, `Setup(v)`, proper models and unique
  extension) plans DIV's theorems a second time; cite them.
- *Cycle with TransferToTheTorus.* If step (5) of §4(b) stays a Needs item the dependency graph has
  a cycle; G4 is the route that avoids it.
- *Home of addition (1).* AbelianVarietiesOverFiniteFields is about abelian varieties on Tau Ceti's
  `AbelianVariety`; the addition introduces tori and unipotent groups there. If the review refuses
  the widening, the theorem becomes an own section of Layer 1 (it is then this roadmap's T1 theorem,
  not a gap).
- *Statability of `Suggested.lean`.* The library's objects (point-functor groups, its own étale
  site and `H_ℓ`, its Néron models) are not in Mathlib or Tau Ceti. Headlines must be stated on the
  pinned carriers: `CommGrp (Over (Spec k))` for 1.1 (the carrier of `surjective_langMap`), Tau
  Ceti's `AbelianVariety` and Mathlib's `CategoryTheory.Sheaf.H` on the small étale site (as DIV-III
  does) for 2.2, simple definitions for heights and regulators. The local-factors class needs the
  ℓ-adic `H¹` of `A_K̄` with its Galois action and a Néron-model predicate; if a clause cannot be
  stated without sorry'd data, the design must say so and keep that clause in the README only.
- *Sources.* All read legally; nothing far above the library is needed beyond what the five
  additions and Part I state.
