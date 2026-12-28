# Roadmap: function-field leading terms, part II: Selmer conditions over the torus, heights as local orders at the two ends, the arithmetic package and deep local conditions

**Summary.** The result this roadmap serves is the finiteness of the Tate–Shafarevich group and the
rank and leading-coefficient formula of Birch and Swinnerton-Dyer for abelian varieties over global
function fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One of
those inputs, that the formula follows once one primary part of `Ш` is finite, is reached through
FunctionFieldLeadingTermsPartIII, which derives it over the torus `𝕋_p = Spec 𝔽_p[T, T⁻¹]` from the two
packages of this part, and FunctionFieldLeadingTermsPartIV, which carries it to every base through
TransferToTheTorus. This second part of FunctionFieldLeadingTerms is the arithmetic side of that
route: for an abelian scheme `A` over `𝕋_p` with local conditions at the two ends `0` and `∞`, it
reads the Selmer complex of the conditions in low degrees, the height pairing as a sum of local
orders at the two ends, and the volume of the deep local conditions.

The standing objects are a family over the torus (an abelian scheme `A` over `𝕋_p` in duality with a
second one `D`, with generic fibres `A_η`, `D_η` over `K = 𝔽_p(T)` and Néron models over `ℙ¹_(𝔽_p)`)
and a *condition* on `A`: subgroups of the points of `A` over the Laurent series field `𝔽_p((u))` at
each end and over its geometric counterpart, stable under Frobenius. The headline theorems are these.

- *The arithmetic package.* Let `h` be a height for the family (absolute degrees, weights
  `log_p q_v`), `D_η(K)` finitely generated, and the condition sound, near zero at the ends and with
  torsion-free kernel of localisation on `A(𝕋_p)`. Then its Selmer frame is good, its cohomology
  vanishes outside degrees `0, 1, 2`, there is an exact sequence
  `0 → H⁰ → A_η(K) → Q → H¹ → Ш(A_η) → 0` with `Q` the product of the local quotients, a pairing of
  `H²` with `D_η(K)` onto all characters with kernel divisible within itself, and for `b ∈ H⁰` and
  `y ∈ D_η(K)` the height of the image of `b` and `y` is an integer `z` such that the pairing of
  `cup_n(b)` with `y` is `z/n` modulo `ℤ` for every `n > 0`.
- *Heights as local orders.* For every height `h`, every condition `C` near zero at the ends and every
  extension `0 → 𝔾_m → E → A → 0` given by the Poincaré biextension at `y ∈ D(𝕋_p)`, there are
  valuations on the points of `E` at the two ends, additive and Frobenius invariant on the points over
  `C`, equal to the order on `𝔾_m`, whose sum on a global point `e` of `E` with image in `A(𝕋_p)` locally
  in `C` is the height of that image and `y`.
- *The depth package.* If `A_η(K)` is finitely generated and `b` is a tangent basis of `A` with `d`
  elements, then for all large `j` the deep condition of depth `j` is sound, near zero, has
  torsion-free localisation kernel and a finite quotient `Q` of order
  `volume(N, {0, ∞})·p^((2j−1)d)`, on whose geometric groups every `n` prime to `p` is bijective; and
  for every prime `ℓ`, `p` included, and `C > 0`, for all large `m` every element of the `ℓ`-primary
  part of `Q` at depth `C·m²` is killed by `ℓ^⌊√m⌋`.

The frames, conditions and cup products are those of CrystalsAndSyntomicWindowsPartVI, the deep
conditions, congruence cells and disks those of CrystalsAndSyntomicWindowsPartVII, the duality on
the torus that pairs `H²` with `D(𝕋_p)` is AbelianDualityOnTori with its Part II, Néron models,
identity models and volumes are NeronModelsAndHeights, and `Ш` with its description over a window is
DivisorClassesOnSurfacesOverFiniteFieldsPartIII.

## How to read the build

Layer 1 below reads the Selmer complex of a condition in low degrees, maps and exact triples of
conditions with the boundary against the cup product, the base change of the constant field with the
goodness of compact frames, and the soundness of the unit condition on `𝔾_m` by Lang's theorem for
units of power series; it also states the family over the torus window (an abelian scheme in duality
with a second one, with Néron models of their generic fibres over the line) on which every layer works.
Layer 2 identifies global points of a family with rational points of its
generic fibre, defines height calibrations (valuations at the two ends that read the height), proves
the band and strip algebra that turns a calibration into an exact triple of conditions with local
lifts, and proves that calibrations exist. Layer 3 states the arithmetic package and its class,
describes `Ш` through the frame, and assembles the package from the duality class and a calibration.
Layer 4 states the depth package, computes indices of congruence cells, counts with a cut of a
two-chart cover, reads the Euler characteristic of the Lie bundle from windows of Laurent
coefficients at the two ends, and proves the volume, soundness, near-zero, torsion-free and killing
statements that give the depth package, for every admissible slack.

## Conventions

- **The torus and its ends.** `p` is a prime, `G_p = 𝔽_p[T, T⁻¹]` (Mathlib's
  `LaurentPolynomial (ZMod p)`), `𝕋_p = Spec G_p`, and `𝕋_p` with its inclusion into `ℙ¹_(𝔽_p)` and its
  two ends `v ∈ {0, ∞}` is the torus window of the line (NeronModelsAndHeights §1.1, clauses (a) and
  (b)); `K = 𝔽_p(T)`. `L_p = 𝔽_p((u))` is Mathlib's `LaurentSeries (ZMod p)`, whose variable we call `u`;
  with `sgn(0) = 1` and `sgn(∞) = −1`, the end map `ι_v : G_p → L_p` sends `T^i` to `u^(sgn(v)·i)`, and
  `tip_v = Spec ι_v`. Witness: `ι_∞(T + T⁻²) = u⁻¹ + u²`. Through `ι_v`, `L_p` is the completed local
  field of `ℙ¹_(𝔽_p)` at `v` (CrystalsAndSyntomicWindowsPartVII §1.1, clause (c)), and `O_v = 𝔽_p[[u]]`.
- **The constant field and Frobenius.** `k_p` is Mathlib's `AlgebraicClosure (ZMod p)`, `a` its
  arithmetic Frobenius `x ↦ x^p` and `φ = a⁻¹` the geometric Frobenius, acting on coefficients of
  Laurent polynomials and series; `G_p^g = k_p[T, T⁻¹]`, `𝕋_p^g = Spec G_p^g`, and `L_p^g ⊂ k_p((u))` is
  the subfield of series returning under `a` (some iterate fixes them; equivalently all coefficients lie
  in one finite subfield of `k_p`), the field written `ℓ` in CrystalsAndSyntomicWindows §1.1, clause (a);
  `c` denotes the base changes `G_p → G_p^g` and `L_p → L_p^g`, and `tipg_v = Spec(c∘ι_v)`. Witness of
  the direction: for `p = 2` and `α ∈ 𝔽_8` with `α³ = α + 1`, `a(α) = α²` and `φ(α) = α⁴ = α² + α`.
- **Groups.** A commutative group over a scheme, its points `A(s)` over a ring-valued point `s`,
  homomorphisms, cartesian arrows and tangent modules `Tan_s` are those of AbelianDualityAndLifting §1.1
  (clauses (a) and (g)). `A(𝕋_p)` is the group of global points and `A(L_p)` (at the end `v`) the points
  over `tip_v`. `𝔾_m` over `𝕋_p` is written `GM`. A *family* over the torus window is that of
  1.26: a dual pair `(A, D, P)` over `𝕋_p`, the generic fibres `A_η`, `D_η` over `K`
  with the class `P_η`, Néron models `N` of `A_η` and `M` of `D_η` over `ℙ¹_(𝔽_p)` (NeronModelsAndHeights
  §2.2), and cartesian arrows from `A` to `N` and from `D` to `M` over the torus inclusion.
- **Frames, conditions and the fibre sign.** Frames, good frames, maps and short exact sequences of
  frames, the cup products `cup_n`, pockets, the compact complex `C(A)` and the compact frame of `A`,
  conditions `D = (ar_v(D), geo_v(D))_v` and sound conditions, the frame of a condition, the end classes,
  `endPair`, `Q(D) = ∏_v A(L_p)/ar_v(D)` and `loc : A(𝕋_p) → Q(D)` are those of
  CrystalsAndSyntomicWindowsPartVI §1.1. The fibre of `f : X → Y` has terms `Xⁱ × Y^(i−1)` and
  differential `d(x, y) = (dx, f x − dy)`; its connecting map sends the class of a cycle `y` to the class
  of `(0, −y)` (CrystalsAndSyntomicWindowsPartVI §1.1, opening paragraph). Witness: for `f = 0 : 0 → ℤ`
  in degree `0`, `δ(1) = −1` in `H¹(fibre f) = ℤ`; with `y ↦ (0, y)` it would be `+1`, and every sign
  statement below (1.3(b), (c), 3.11, 3.12) would change with it. The wide map of a condition and the
  operations on frames are those of FunctionFieldLeadingTerms §§5.17 and 5.18.
- **Characters.** `ℚ/ℤ` is Mathlib's `AddCircle (1 : ℚ)`; `frac_n(z) = z/n` modulo `ℤ` for `n > 0` and
  `z ∈ ℤ`; `Splits(d)` for `d : X → Hom(Y, ℚ/ℤ)` (onto, with kernel divisible within itself) is
  AbelianDualityOnTori §2.6, clause (b). An element *returns* under a self-map if some positive iterate
  fixes it (CrystalsAndSyntomicWindows §1.1, clause (a)).
- **Heights, Ш and volumes.** A height for `(A_η, D_η, P_η)` is a biadditive `h : A_η(K) × D_η(K) → ℚ`
  with `IsHeight` of NeronModelsAndHeightsPartII §3.3, clause (b) (absolute degrees, the place `v`
  weighted by `log_p q_v`, which is `1` at both ends). `Ш(A_η)` is the group of
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2. `χ(G)`, the local volume `vol_v(G)` and
  `volume(G, E)` are those of NeronModelsAndHeights §3.4, clause (c); for `ℙ¹_(𝔽_p)`, `q = p`.
- **Named statements.** The formal library takes several statements as class arguments; here each is a
  named statement, and a section that assumes one says so in its statement. They are: the
  Hochschild–Serre statement (HS) (1.4); the height calibration class (2.7(b)); the class on `Ш` (3.10);
  the class of the arithmetic package (3.9(b)); the depth package (4.13(b)); the duality class
  (AbelianDualityOnTori §3.9, clause (e)); (Rig), the rigidity of functions on abelian schemes
  (AbelianDualityAndLifting, Conventions); the class of identity models (every Néron model of an
  abelian variety over the function field of a base has an identity model, NeronModelsAndHeights §2.3,
  clause (b)); and the class of Néron models (the four clauses of NeronModelsAndHeights §2.2, clause
  (b), for every base). Sections 1.23, 2.24, 3.10(b), 3.12(b) and 4.21(b) prove the forms in which they
  are not needed.
- **Statuses.** *T1*: the route written is complete from Mathlib, the pinned Tau Ceti, the cited
  sections of other roadmaps (with the section this roadmap adds to
  NeronModelsAndSemistableAbelianVarieties) and earlier sections, every side condition written out.
  *T2*: the statement is exact and the route is an outline naming its steps in order, its side
  conditions being the formal library's. "Proved in the collection's Lean development" is said only of a
  statement that a declaration with a closed term proves in the formal library's assembly file; it
  refers to that library's own objects in universe `0` (its own étale site, complexes, groups, families
  and Néron models), which no statement here identifies with the objects of these Conventions, and
  nothing was built for it. A statement that takes a class says "given" it and holds as far as the
  class does.
- **Numbering.** The family cites this part as `§N(x)`, which is the section with minor id `N` in the
  layer that holds it, with its clause letters: Layer 1 holds 1.1–1.5 (`§§1–5`), Layer 2 holds 2.6–2.8
  (`§§6–8`), Layer 3 holds 3.9–3.12 (`§§9–12`) and Layer 4 holds 4.13–4.21 (`§§13–21`); so `§9(b)` is
  3.9(b), `§13(a)` is 4.13(a) and `§21` is 4.21. The comparison with the manuscript (`§22`) is the
  section on provenance below, and the id 22 is not used. The sections 1.23, 2.24 and 4.25 and the
  clauses 3.10(b), 3.12(b) and 4.21(b) are general forms beside the statements they generalise, which
  follow from them. Section 1.26 states the family over the torus window, which every layer uses.
- **Names.** Several words of the family have homonyms. The *arithmetic package* (3.9) and the *depth
  package* (4.13) are not the packages of a model of CrystalsAndSyntomicWindowsPartIV §3.4; *bands* and
  *strips* (2.8) are not the bands and rows of CrystalsAndSyntomicWindowsPartVII §3.5; a *height
  calibration* (2.7) is not the calibrated trace of AbelianDualityOnTori §3.9; *near zero* (1.1) is not
  the points near zero of CrystalsAndSyntomicWindowsPartIII; a *good* frame is that of
  CrystalsAndSyntomicWindowsPartVI, while a *good depth* is 4.13(a); a *cell* is a congruence cell of
  CrystalsAndSyntomicWindowsPartVII, not one of the two cells of FunctionFieldLeadingTerms §2.7; and the
  *windows* of 4.16 are the Laurent coefficients of indices `−j < i < j`, not the torus window.
- **Locators.** Paths in OAI26lib locators are relative to the folder
  `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` of the repository at the commit the references give,
  with the declaration names after the path; "the assembly file" is `Assembly/BirchSwinnertonDyer.lean`
  there.
- **Acceptance test.** The headline classes speak of families over the torus window, Selmer conditions
  and their frames, deep conditions, heights in the sense of `IsHeight` and `Ш`, which neither Mathlib
  nor Tau Ceti has at the pins, so they are stated in this README only. The Lean file states, against
  the pinned libraries, what they can carry with simple definitions: the coinvariants lemma (1.5(a)),
  the two clauses of Lang for units (1.5(b)), the tensor description of the periodic Laurent series
  (1.4(a)) and the soundness of the unit condition in its concrete form (1.5(c)), bands and strips
  (2.8(a)), counting with a cut (4.15(a)) with its Mayer–Vietoris form for quasi-coherent modules on a
  scheme over a finite field (4.15(b)), and the killing lemma of 4.20.

## Layer 1: Selmer conditions over the torus

Throughout this layer `A` is a commutative group over `𝕋_p` and `D` a condition on `A`.

### 1.1 Points near zero

Let `f` be a family over the torus window and `D` a condition on its abelian scheme `A`. Define `D` to
be *near zero* (for `f`) if for each end `v` and each `x ∈ geo_v(D) ⊂ A(L_p^g)` there are a
`k_p[[u]]`-point `b` of `ℙ¹_(𝔽_p)` whose restriction to `k_p((u))` is the point `tipg_v` followed by the
torus inclusion and the inclusion `L_p^g ⊂ k_p((u))`, and a point `z ∈ N(b)` whose restriction to
`k_p((u))` is the image of `x` in `N` (through the cartesian arrow of `A` to `N` and that inclusion) and
whose reduction at `u = 0`, along the constant coefficient `k_p[[u]] → k_p`, is the zero point.

- A condition whose geometric groups lie in those of a condition near zero is near zero.
- The point `b` is the geometric series point at `v` (CrystalsAndSyntomicWindowsPartVII §1.1, clause
  (g)), unique because `ℙ¹_(𝔽_p)` is separated and `k_p[[u]] → k_p((u))` is injective; `z` is unique
  because `N` is separated (CrystalsAndSyntomicWindowsPartVII §1.1, clause (d)(i)).

Status: definition (T1). (OAI26lib, Heights/NearZero.lean: NearZero.)

*Needs:* §1.26; NeronModelsAndHeights §1.1; CrystalsAndSyntomicWindowsPartVI §1.1;
CrystalsAndSyntomicWindowsPartVII §1.1.

**Checks.**

- *The zero condition.* For `geo_v(D) = 0` the condition holds with `b` the geometric series point and
  `z = 0`.
- *A constant point is not near zero.* For the constant family `E₀ × 𝕋_p` of an elliptic curve `E₀`
  over `𝔽_p` with a point `P ≠ 0` of `E₀(𝔽_p)`, `N = E₀ × ℙ¹_(𝔽_p)`, and a condition with `P ∈ geo_v(D)`:
  the only `z` restricting to `P` is the constant section `P`, whose reduction is `P ≠ 0`; so the
  condition is not near zero.

### 1.2 The low-degree sequence of a condition

Write `Hⁱ(D)` for `Hⁱ` of the arithmetic complex of `D`'s frame, and `diffMap` for the map of complexes
`RΓ(𝕋_p, A) × ∏_v ar_v(D)[0] → ∏_v RΓ(Spec L_p, A)`, `(x, e) ↦ (res_v x − inc_v e_v)_v`, of which that
arithmetic complex is the fibre (CrystalsAndSyntomicWindowsPartVI §1.1, clause (h)); here `RΓ` is the
complex of global sections of the Godement resolution on the small étale site, and `Hⁱ` of
`RΓ(X, F)` is Mathlib's `CategoryTheory.Sheaf.H` (SchemeAndStackFoundations Layer 2, its section on
Godement cochains). `H¹` of the source of `diffMap` is `H¹(𝕋_p, A)`, and `ker H¹(diffMap)` is the
subgroup of classes of `H¹(𝕋_p, A)` whose restrictions along `tip_0` and `tip_∞` vanish.

(a) `Hⁱ(D) = 0` for `i < 0`, and `A(𝕋_p) ≅ H⁰(𝕋_p, A)`, compatibly with restriction to the ends (the end
classes) and with homomorphisms.

(b) There is an exact sequence `0 → H⁰(D) → A(𝕋_p) → Q(D) → H¹(D) → ker H¹(diffMap) → 0` whose second
map `inc` is the class of a global point, third map is `loc`, fourth map `Δ` sends the class of
`(y_v)_v ∈ ∏_v A(L_p)` to the image of the end classes of the `y_v` under the connecting map of the
fibre, and last map is onto. Equivalently `Δ([y]) = wide_D(endPair(y))`, the wide map applied to the
compact class (the connecting maps commute with the map from the compact complex to the arithmetic
complex of `D`, induced by `u ↦ (u, 0)`).

Route. `D`'s arithmetic complex is the fibre of `diffMap`, all of whose terms sit in degrees `≥ 0`, which
gives the first clause of (a); the second is DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2,
clause (a) (global sections of the sheaf of points are the morphisms) with `H⁰` of a Godement complex
the global sections. (b) The low-degree statement of CrystalsAndSyntomicWindowsPartVI §1.1, clause (j),
in its form for a cospan, applies to `diffMap` with `X = A(𝕋_p)` and `Q = Q(D)`: at each end the map
`A(L_p) → A(L_p)/ar_v(D)` is onto with kernel `ar_v(D)`, the image of the map on `H⁰` from `ar_v(D)[0]`,
which is injective (the inclusion); the square with `loc` commutes by naturality of the end classes;
`H^(−1)` of the target vanishes. The equivalent form of `Δ` is the naturality of connecting maps of
fibres along the commutative square `(u ↦ (u, 0), id)` (CrystalsAndSyntomicWindowsPartVI §0.8, clause
(a)). Status: T1. (OAI26lib, SelmerComplexes/Sequence.lean: globalClass, globalClass_res,
globalClass_natural, endClass_natural, diffMap, q, inc_inj, inc_exact, q_res, low.)

*Needs:* CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1; DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.2; SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site);
FunctionFieldLeadingTerms §5.18.

**Checks.**

- *The unit condition on `𝔾_m`* (`ar_v(D)` the units of order `0` of `L_p`, AbelianDualityOnTori §1.5,
  clause (a)). `GM(𝕋_p) = G_p^× = {cT^i}`, `Q(D) ≅ ℤ²` through `(ord_0, ord_∞)`, and
  `loc(cT^i) = (i, −i)`. So `H⁰(D) = ker loc = 𝔽_p^×`, the cokernel of `loc` is `ℤ` through
  `(a, b) ↦ a + b`, and `H¹(𝕋_p, 𝔾_m) = Pic G_p = 0` (AbelianDualityOnTori §1.5, clause (c)), so
  `H¹(D) ≅ ℤ`, the sum of the orders at the two ends. A sequence with `loc` replaced by the order at one
  end only would have cokernel `0` and miss this `ℤ`.

### 1.3 Maps of conditions; the boundary against the cup

Let `f : A₁ → A₂` and `g : A₂ → A₃` be homomorphisms of commutative groups over `𝕋_p` and `D₁`, `D₂`,
`D₃` conditions on `A₁`, `A₂`, `A₃`.

(a) `f` *preserves* `(D₁, D₂)` if it maps `ar_v(D₁)` into `ar_v(D₂)` and `geo_v(D₁)` into `geo_v(D₂)` at both
ends; then `f` induces a map of frames from `D₁`'s frame to `D₂`'s frame, commuting with the wide maps
and with the low-degree sequences of 1.2. `(D₁, D₂, D₃)` is *exact along* `(f, g)` if `f` and `g`
preserve, the sequences of pockets `0 → A₁ → A₂ → A₃ → 0` over `𝕋_p` and its ends, over `𝔽_p` and over
`k_p`, are short exact (short exact on stalks), and `0 → ar_v(D₁) → ar_v(D₂) → ar_v(D₃) → 0` and
`0 → geo_v(D₁) → geo_v(D₂) → geo_v(D₃) → 0` are exact at each end; then the frames of `D₁`, `D₂`, `D₃`
form a short exact sequence of frames.

(b) *Boundary.* Let `(D₁, D₂, D₃)` be exact along `(f, g)`, `b ∈ H⁰(D₃)`, `x ∈ A₂(𝕋_p)` with
`g(x) = inc(b)`, and `u_v ∈ A₁(L_p)` with `res_v(x) − f(u_v) ∈ ar_v(D₂)` at each end. Then
`−∂(b) = wide_(D₁)(endPair(u))` in `H¹(D₁)`, where `∂ : H⁰(D₃) → H¹(D₁)` is the connecting map of the
short exact sequence of arithmetic complexes of (a).

(c) *Cup against boundary.* If moreover the compact frame of `A₁` and the frames of `D₁` and `D₃` are
good, `n > 0`, and `z ∈ H²(C(A₃))` has `wide_(D₃)(z) = cup_n(b)` in `H²(D₃)`, then
`−∂_c(z) = cup_n(endPair(u))` in `H³(C(A₁))`, where `∂_c` is the connecting map of the short exact
sequence of compact complexes `0 → C(A₁) → C(A₂) → C(A₃) → 0`.

Route. (a) Termwise: a homomorphism maps the pockets and the cospans of the conditions, and short
exact sequences of pockets and of local groups give short exact sequences of total complexes
(CrystalsAndSyntomicWindowsPartVI §1.1, clause (e)). (b) `loc(x)` is the image of the end classes of
`f(u)` modulo `ar_v(D₂)`; the boundary clause of CrystalsAndSyntomicWindowsPartVI §1.1, clause (j), with
`y` the class of `x` and `z` the end classes of `u`, gives `−∂ b = δ(end classes of u)` in `H¹(D₁)`, which
is `wide_(D₁)(endPair(u))` by 1.2(b). (c) `wide_(D₁)` is injective on `H³` (bijective for `i ≥ 2`,
FunctionFieldLeadingTerms §5.18, clause (d)). The frame of `D₂` is good, as the middle term of a short
exact sequence with good outer terms (CrystalsAndSyntomicWindowsPartVI §1.1, clause (c)). Then
`wide_(D₁)(−∂_c z) = −∂(wide_(D₃) z) = −∂(cup_n b) = −cup_n(∂ b) = cup_n(wide_(D₁)(endPair u))
= wide_(D₁)(cup_n(endPair u))`, by the naturality of connecting maps along the map from the compact
sequence to the sequence of (a), the commutation of cup with connecting maps without sign for a short
exact sequence of good frames (CrystalsAndSyntomicWindowsPartVI §1.1, clause (c)), (b), and the
naturality of cup for the map of good frames `wide_(D₁)`; cancel `wide_(D₁)`. Status: T1. (OAI26lib,
SelmerComplexes/ConditionMap.lean: Preserves, Preserves.map, Preserves.wide_square, Exact, Exact.ses,
Exact.boundary, Exact.cup_boundary.)

*Needs:* §1.2; CrystalsAndSyntomicWindowsPartVI §1.1; FunctionFieldLeadingTerms §§5.17 and 5.18.

**Checks.**

- *The boundary of a global point is zero.* If the `u_v` are the restrictions of a point `w ∈ A₁(𝕋_p)`,
  then `endPair(u) = 0` (AbelianDualityOnTori §2.8, clause (c)), and (b) says `∂(b) = 0`: indeed
  `x − f(w)` then lies in the kernel of `loc` for `D₂`, so `b` lifts to `H⁰(D₂)`.
- *Exactness at the ends is needed.* For `A₁ = 0`, `A₂ = A₃ = GM` with `g = id`, `D₂` the unit condition
  and `D₃` the condition with `ar_v(D₃) = L_p^×` and `geo_v(D₃) = (L_p^g)^×`, the local sequences
  `0 → 0 → O_v^× → L_p^× → 0` are not exact at `L_p^×`, and the arithmetic complexes do not form a short
  exact sequence: `H⁰(D₃) ≅ G_p^×` while `H⁰(D₂) = 𝔽_p^×`, and `H¹(D₁) = 0`.

### 1.4 Base change of the constant field and goodness of compact frames

(a) The maps `G_p ⊗_(𝔽_p) k_p → G_p^g` and `L_p ⊗_(𝔽_p) k_p → L_p^g`, `a ⊗ c ↦ a·c`, are bijective;
equivalently the squares of rings formed with `𝔽_p → k_p` are pushouts, and the squares of their spectra
are pullbacks.

(b) *The Hochschild–Serre statement (HS)* is: for every finite field `κ` with algebraic closure `Ω`,
every quasi-compact quasi-separated scheme `X` over `κ`, `Y = X ×_κ Ω` with projection `π`, `φ_Y` the base
change to `Y` of an automorphism `σ` of `Ω` with `σ(x) = x^#κ` for all `x` or `σ(x)^#κ = x` for all `x`,
every abelian sheaf `F` on `X_ét`, every abelian sheaf `F′` on `Y_ét` with an arrow `res` from `F` to `F′`
over `π` that is bijective on stalks, and every arrow `Φ` from `F′` to `F′` over `φ_Y` with `Φ∘res = res`,
the frame `(RΓ(X, F), RΓ(Y, F′), RΓ(Φ), RΓ(res))` of Godement complexes is good. Given (HS), for every
commutative group `A` over `𝕋_p` the compact frame of `A` is good.

Route. (a) Choose an `𝔽_p`-basis `(e_i)` of `k_p`. An element `x` of `L_p^g` is fixed by some `φ^m`, so its
coefficients lie in `𝔽_(p^m)`, a finite set; writing each of these finitely many values in the basis
gives `x = Σ_i a_i e_i` with finitely many `a_i ∈ L_p`; uniqueness by linear independence,
coefficientwise. The same for Laurent polynomials. (b) By (a), `𝕋_p^g → 𝕋_p` and
`Spec L_p^g → Spec L_p` are the base changes along `𝔽_p → k_p`, with `φ` the base change of the
geometric Frobenius (`σ(x)^p = x`). The pull-back arrows of the sheaves of points
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, clause (c)) along these base changes are
bijective on stalks, because the strict localisations agree (its clause (a)): both base changes are
limits of finite étale maps. So (HS) makes the global frame and the two end frames of the pocket of `A`
good; the compact frame is the fibre of the map from the global frame to the product of the end frames
(CrystalsAndSyntomicWindowsPartVI §1.1, clauses (e) and (i)), good because the fibre of a map of good
frames and the product of two good frames are good (FunctionFieldLeadingTerms §5.17, clause (b)).
Status: (a) T1; (b) T1 given (HS). 1.23 proves (HS). (OAI26lib, LaurentSeries/Tensor.lean: pushout_G,
finite_coeff_L, pushout_L; SelmerComplexes/Setup.lean: pullback_G, pullback_L, isFrob, setupG,
setupL; SelmerComplexes/Compact.lean: compact_good; EtaleCohomology/HS.lean: HS.Setup, HS.Data, HS.)

*Needs:* CrystalsAndSyntomicWindows §1.1; CrystalsAndSyntomicWindowsPartVI §1.1;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; FunctionFieldLeadingTerms §5.17; Mathlib
`LaurentSeries`, `LaurentPolynomial`, `AlgebraicClosure`.

**Checks.**

- *(a) is about periodic series only.* A series `Σ_(i≥0) c_i u^i` with `c_i` a generator of
  `𝔽_(p^(2^i))` lies in `k_p((u))` but in no `L_p ⊗ 𝔽_(p^m)`: its coefficients lie in no finite field,
  which is why `L_p^g`, not `k_p((u))`, is the geometric field at the ends.
- *Either direction of Frobenius.* `1 − φ` and `1 − a = −a(1 − φ)` have the same kernel and image, so
  (HS) for `σ = a` and for `σ = φ` are the same statement.

### 1.5 The unit condition is sound

(a) *Coinvariants.* Let `i : X → M` be an injective map of abelian groups, `f` an endomorphism of `X` and
`φ_M` of `M` with `φ_M∘i = i∘f`, such that the image of `i` is the set of elements of `M` that return
under `φ_M`, and `1 − φ_M^d` is onto `M` for every `d > 0`. Then for every `n > 0`, multiplication by `n`
is bijective on `X/(1 − f)X`.

(b) *Lang for units.* For an algebraically closed field `F`, an integer `q > 1` and `a ≠ 0`, `b` in `F`,
the equation `x^q = ax + b` has a nonzero solution. For `n > 0` and `x ∈ k_p((u))` a unit of order `0`,
there is `z ∈ k_p((u))` of order `0` with `z = φ^n(z)·x`.

(c) The unit condition on `GM` (AbelianDualityOnTori §1.5, clause (a): at each end the units of order
`0` of `L_p` and of `L_p^g`) is sound.

Route. (a) Injectivity: let `n·x = y − f(y)`; choose `d > 0` with `φ_M^d` fixing `i(x)` and `i(y)`, and
`z ∈ M` with `z − φ_M(z) = i(x)` (the hypothesis for `d = 1`). Then `(1 − φ_M)(nz − i(y)) = 0`, so
`w = nz − i(y)` is fixed by `φ_M`, and `n(z − φ_M^d z) = 0`. `c = z − φ_M^d z` is fixed by `φ_M`, so
`z − φ_M^(nd) z = n·c = 0`: `z` returns, `z = i(w′)`, and `i(w′ − f w′) = i(x)`, so `x ∈ (1 − f)X`.
Surjectivity: given `x`, choose `d > 0` with `φ_M^d i(x) = i(x)` and `z` with `z − φ_M^(nd) z = i(x)`;
`y = z − φ_M^d z` is fixed by `φ_M^(nd)`, so `y = i(y′)`, and `Σ_(j<n) f^(jd) y′ = x`, each term having the
class of `y′` in `X/(1 − f)X`, so `n[y′] = [x]`. (b) First clause: `x^q − ax − b` has degree `q > 0` and
a root (Mathlib `IsAlgClosed.exists_root`), nonzero if `b ≠ 0`; if `b = 0` take a root of
`x^(q−1) = a` (Mathlib `IsAlgClosed.exists_pow_nat_eq`), nonzero as `a ≠ 0`. Second clause: with
`σ = a^n` coefficientwise, the case of `1 × 1` matrices of Tau Ceti's Lang theorem over `k_p⟦u⟧`
(`PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq`) applied to `x⁻¹ ∈ k_p⟦u⟧^×` gives a unit `y` with
`σ(y) = y·x`; then `z = σ(y)` has order `0` and `φ^n(z)·x = y·x = z`. It is Lang's theorem for the
pro-algebraic group of units of `k_p[[u]]`, the inverse limit over `m` of the groups of `k_p`-points of
the unit group schemes of `𝔽_(p^n)[u]/(u^m)` over `𝔽_(p^n)` (ReductiveGroupsPartII §RG2.3.7, its form for
pro-algebraic groups). (c) Apply (a) with `M` the units of
order `0` of `k_p((u))` written additively, `X` those of `L_p^g`, `i` the inclusion and `φ_M = φ`: the
elements of `M` returning under `φ` are those of `L_p^g` (CrystalsAndSyntomicWindowsPartVII §2.3,
clause (b)); `1 − φ^d` is onto `M` by (b) with `n = d`. The `φ`-fixed elements of `L_p^g` are those of
`L_p` (CrystalsAndSyntomicWindowsPartVII §2.3, clause (a)), and base change preserves the order and is
injective, which gives injectivity and exactness at the ends. Status: T1. (OAI26lib,
SelmerComplexes/Periodic.lean: coinv; SelmerComplexes/UnitLang.lean: artin, solve, unit_lang;
SelmerComplexes/Fixed.lean: fixed_φk, fixed_φL; SelmerComplexes/Units.lean: ord, ordG, units;
SelmerComplexes/UnitSound.lean: units_sound.)

*Needs:* CrystalsAndSyntomicWindowsPartVI §1.1; CrystalsAndSyntomicWindowsPartVII §2.3;
AbelianDualityOnTori §1.5; ReductiveGroupsPartII §RG2.3.7; Mathlib `IsAlgClosed.exists_root`,
`IsAlgClosed.exists_pow_nat_eq`; Tau Ceti `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq`.

**Checks.**

- *The Lang hypothesis is needed in (a).* For `X = M = ℤ` and `f = φ_M = id`, every element returns and
  `i = id`, but `1 − φ_M^d = 0` is not onto, and `X/(1 − f)X = ℤ`, on which `2` is not onto.
- *`a ≠ 0` is needed in (b).* For `a = b = 0`, `x^q = 0` has only the solution `0`.
- *A computed solution.* For `p = 2`, `n = 1` and the constant `x = α ∈ 𝔽_4 ∖ 𝔽_2`, the constant `z = α²`
  works: `φ(α²) = α`, so `φ(z)·x = α² = z`.
- *Order `0` is needed in (c).* The condition with `ar_v(D) = L_p^×` and `geo_v(D) = (L_p^g)^×` is not
  sound: `ord` is `φ`-invariant and onto `ℤ`, so the `φ`-coinvariants of `(L_p^g)^×` map onto `ℤ`, on
  which `2` is not onto.

### 1.23 Goodness of étale frames over a finite field

(a) (HS) (1.4(b)) holds. (b) If moreover every stalk of `F` is torsion, the comparison map
`hs : RΓ(X, F) → W` of the frame is a quasi-isomorphism. (c) For every commutative group `A` over `𝕋_p`
the compact frame of `A` is good.

Route. (a) The Godement complexes compute derived global sections functorially: the Godement resolution
on the small étale site is exact with acyclic terms, its complex of global sections has the sheaf
cohomology `CategoryTheory.Sheaf.H` as cohomology, and it is strictly functorial along morphisms of
schemes (SchemeAndStackFoundations Layer 2, its section on Godement cochains). Under this,
`RΓ(Y, F′) = RΓ(Y, π⁻¹F)` through `res`, the Weil complex `W = fibre(id − Φ)` represents the fibre of
`1 − φ_Y^*` on `RΓ(Y, π⁻¹F)`, and `hs` represents the canonical map into it. `X ⫽ n` is the fibre of `n`,
which is `X ⊗^L ℤ/n` shifted by one, so `hs ⫽ n` is a quasi-isomorphism exactly when the canonical map
is an isomorphism after derived reduction modulo `n`; that holds for every `n ≥ 1` by the first clause
of the Frobenius fibre sequence over a finite field (GaloisActionOnEtaleCohomology Layer 2, its section
on the Frobenius fibre sequence over a finite field). (b) The same section gives the fibre sequence
itself for sheaves with torsion stalks. (c) 1.4(b) with (a). Status: T1. The formal library takes (a) and
(b) as its class `HS` and states no proof of them in the files this roadmap reads; the form on the
Godement cochains of Mathlib's small étale site is written here, CrystalsAndSyntomicWindowsPartVI §1.1
leaving it to the section of GaloisActionOnEtaleCohomology cited above.

*Needs:* §1.4; CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1; SchemeAndStackFoundations Layer 2 (its
section on Godement cochains on the small étale site); GaloisActionOnEtaleCohomology Layer 2 (its
section on the Frobenius fibre sequence over a finite field); FunctionFieldLeadingTerms §5.17.

**Checks.**

- *Goodness is weaker than a quasi-isomorphism.* For `X = Spec κ` and `F = ℤ`: `Hⁱ(κ, ℤ)` is `ℤ`, `0`,
  `ℚ/ℤ` in degrees `0, 1, 2`, while `W = fibre(0 : ℤ → ℤ)` has `H⁰ = H¹ = ℤ`. So `hs` is not a
  quasi-isomorphism, and `H²(fibre hs)` is an extension of `ℚ/ℤ` by `ℤ`. It is `ℚ`: with `ℚ/ℤ`
  coefficients `hs` is a quasi-isomorphism by (b), so the fibre of `hs` for `ℤ` is quasi-isomorphic to
  that for `ℚ`, whose `H²` is the cokernel of `H¹(κ, ℚ) = 0 → H¹(W_ℚ) = ℚ`. `ℚ` is uniquely divisible,
  so the frame is good (CrystalsAndSyntomicWindowsPartVI §0.8, clause (c)).
- *Torsion coefficients.* For `X = Spec κ` and `F = ℤ/m`, `H¹(κ, ℤ/m) = ℤ/m` and `W` has
  `H⁰ = H¹ = ℤ/m` (the middle map `1 − φ` is `0`): `hs` is a quasi-isomorphism, as (b) says.

### 1.26 Families over the torus window

A *family over the torus window* `f` consists of:

- projective abelian schemes `A`, `D` over `𝕋_p` and a biadditive `P ∈ Pic(A ×_(𝕋_p) D)` such that
  `(A, D, P)` is a dual pair (AbelianDualityAndLifting §1.1, clause (b); with `A` and `D` projective
  these are the dual pairs of the formal library, AbelianDualityAndLifting §1.1, clause (a), item (a3));
- abelian varieties `A_η`, `D_η` over `K` and Néron models `N` of `A_η` and `M` of `D_η` over
  `ℙ¹_(𝔽_p)`, each with its cartesian arrow along `η : Spec K → ℙ¹_(𝔽_p)` (NeronModelsAndHeights §2.2,
  clause (a), for the line of NeronModelsAndHeights §1.1, clause (b));
- cartesian arrows `a_U : A → N` and `d_U : D → M` along the torus inclusion `j : 𝕋_p → ℙ¹_(𝔽_p)`.

In this section `D` is the second abelian scheme of the pair, not a condition. Prove:

- (a) (generic arrows) for the factorisation `η = j ∘ η_U` that the window of the line carries
  (NeronModelsAndHeights §1.1, clause (b)), the arrow `A_η → N` of the Néron model is `a_U ∘ a_η` for
  exactly one morphism `a_η : A_η → A` over `η_U`, and `a_η` is a cartesian arrow of groups along `η_U`;
  likewise there is exactly one `d_η : D_η → D` with `d_U ∘ d_η` the arrow of `M`, and it is cartesian;
- (b) (generic class) for `P_η` the pull-back of `P` along `a_η × d_η`, `A_η` and `D_η` are in duality by
  `P_η`.

Route. (a) `a_U` identifies `A` with `N ×_(ℙ¹) 𝕋_p` and the arrow of the Néron model identifies `A_η` with
`N ×_(ℙ¹) Spec K`. The arrow `A_η → N` and the structure map `A_η → Spec K → 𝕋_p` agree over `ℙ¹_(𝔽_p)`
because `η = j ∘ η_U`, so they factor through the fibre product `A` in exactly one way; by the pasting of
cartesian squares the factor identifies `A_η` with `A ×_(𝕋_p) Spec K`, and it is a homomorphism because
the two composites of the group laws with it agree after `a_U`, which is an open immersion (the base
change of `j`), hence a monomorphism. The same for `D` and `M`. (b) is the definition of a dual pair at
the field point `η_U` with the cartesian arrows `a_η`, `d_η`. Status: definition, (a) and (b) T1.
(OAI26lib, DualAbelianFamily.lean: Family, Family.aη, Family.dη, Family.aη_comp, Family.dη_comp,
Family.Pη, Family.isDual.)

Families over a window of any base belong in TransferToTheTorus Layer 1; this section states their case
for the torus window of the line, the case every layer here uses. The ends, grids and deep conditions of
CrystalsAndSyntomicWindowsPartVII §1.1, clauses (g) and (h), are defined on exactly these data.

*Needs:* AbelianDualityAndLifting §1.1; NeronModelsAndHeights §§1.1 and 2.2.

**Checks.**

- *The constant family.* For an elliptic curve `E₀` over `𝔽_p`, `A = D = E₀ × 𝕋_p` with `P` the class of
  the Mumford bundle `m^*O(0) ⊗ pr₁^*O(0)⁻¹ ⊗ pr₂^*O(0)⁻¹` (biadditive by the theorem of the cube, and
  a duality on every fibre because `φ_(O(0)) : E₀ → E₀^∨` is an isomorphism), `N = M = E₀ × ℙ¹_(𝔽_p)`
  (an abelian scheme over the line, hence a Néron model of `E₀ ⊗ K`, NeronModelsAndHeights §2.2, Checks)
  and the inclusions over `j` form a family, with `A_η = D_η = E₀ ⊗ K` and `a_η` the inclusion of the
  generic fibre. It is the family of the Checks of 1.1, 2.6, 3.10 and Layer 4.
- *The zero family.* `A = D = 𝕋_p` (the zero group), `P = 0`, `A_η = D_η = Spec K` and `N = M = ℙ¹_(𝔽_p)`
  (the Néron model of the zero group, NeronModelsAndHeights §2.2, Checks) with the identity arrows:
  `(0, 0, 0)` is a dual pair (AbelianDualityAndLifting §1.1, Checks). The groups of sections and of
  rational points of 2.6 are `0` (`A(𝕋_p) = D(𝕋_p) = A_η(K) = D_η(K) = 0`); the row extensions of 2.7 are
  not: every `E` has `i_E : GM → G_E` an isomorphism, so `G_E(𝕋_p) ≅ G_p^× = 𝔽_p^× × T^ℤ ∋ T ≠ 1`, and by
  (toric) its only calibration is `val_v = ord` (2.7, Checks).
- *Duality is a condition.* With `A = D = E₀ × 𝕋_p` and the rest of the constant family but `P = 0`, the
  triple is not a dual pair: the map `D_η → Pic⁰(A_η)` classifying `P_η = 0` is zero, not an isomorphism,
  as `E₀ ≠ 0`. A triple of abelian schemes with an arbitrary biadditive class is not a family.
- *The Néron models are over the line.* The point `b` of 1.1 at the end `0` is a `k_p[[u]]`-point of
  `ℙ¹_(𝔽_p)` whose closed point maps to `0`, outside `𝕋_p`, so `N(b)` needs `N` over `ℙ¹_(𝔽_p)` and not
  only `A` over `𝕋_p`. For the constant family `N(b) = E₀(k_p[[u]])`, reducing onto `E₀(k_p)`.

### Examples

- The unit condition on `𝔾_m` (1.2, 1.5): `H⁰(D) = 𝔽_p^×`, `H¹(D) ≅ ℤ`, and soundness by Lang for units.
- The frame of `ℤ` on `Spec κ` (1.23): good, with `hs` not a quasi-isomorphism.

### Dependencies

1.1 needs 1.26, NeronModelsAndHeights §1.1, CrystalsAndSyntomicWindowsPartVI §1.1
(clause (g)) and CrystalsAndSyntomicWindowsPartVII §1.1 (clauses (d) and (g)). 1.2 needs
CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1 (clauses (h)–(j)),
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (clause (a)), the section on Godement cochains on
the small étale site that RankGapsOnThickCrosses adds to SchemeAndStackFoundations Layer 2, and
FunctionFieldLeadingTerms §5.18 (clause (b)). 1.3
needs 1.2, CrystalsAndSyntomicWindowsPartVI §1.1 (clauses (c), (e), (j)) and FunctionFieldLeadingTerms
§§5.17 and 5.18 (clauses (b), (d)). 1.4 needs CrystalsAndSyntomicWindows §1.1 (clause (a)),
CrystalsAndSyntomicWindowsPartVI §1.1 (clauses (e), (i)), DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.2 (clauses (a), (c)) and FunctionFieldLeadingTerms §5.17 (clause (b)). 1.5 needs
CrystalsAndSyntomicWindowsPartVI §1.1 (clause (g)), CrystalsAndSyntomicWindowsPartVII §2.3 (clauses (a),
(b)), AbelianDualityOnTori §1.5 (clause (a)) and ReductiveGroupsPartII §RG2.3.7. 1.23 needs 1.4,
CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1, the section on Godement cochains on the small étale
site that RankGapsOnThickCrosses adds to SchemeAndStackFoundations Layer 2, clause (a) of the section on
the Frobenius fibre sequence over a finite field that DivisorClassesOnSurfacesOverFiniteFieldsPartIII
adds to GaloisActionOnEtaleCohomology Layer 2, and FunctionFieldLeadingTerms §5.17. 1.26 needs
AbelianDualityAndLifting §1.1 (clauses (a) and (b)) and NeronModelsAndHeights §§1.1 (clause (b)) and
2.2 (clause (a)).

## Layer 2: Heights as local orders at the two ends

Throughout this layer `f` is a family over the torus window, with dual pair `(A, D, P)`, generic fibres
`A_η`, `D_η` over `K = 𝔽_p(T)`, class `P_η` and Néron models `N`, `M`.

### 2.6 Rational points of a family

Restriction to the generic fibre gives additive bijections `ratA : A(𝕋_p) → A_η(K)` and
`ratD : D(𝕋_p) → D_η(K)`, whose inverses extend a `K`-point to a section of the Néron model over `𝕋_p`
and read it in `A` (or `D`) through the cartesian arrow.

Route. `N` has the Néron mapping property relative to `Spec K → ℙ¹_(𝔽_p)` (NeronModelsAndHeights §2.2,
clause (a)). It passes to `A` relative to `Spec K → 𝕋_p`: for `R` smooth over `𝕋_p`, sections of `A` over
`R` are sections of `N` over `R`, `A` being the base change of `N` along the open immersion
`𝕋_p → ℙ¹_(𝔽_p)` (smooth and a monomorphism, so `R ×_(ℙ¹) Spec K = R ×_(𝕋_p) Spec K`), and the property
of `N` puts these in bijection with their restrictions over `R ×_(𝕋_p) Spec K`. For `R = 𝕋_p`,
restriction `A(𝕋_p) → A(Spec K)` is bijective, and the arrow from `A_η` identifies its target with
`A_η(K)`; restriction of points is additive. The same for `D` with `M`. Equivalently, `A` is an abelian
scheme over the Dedekind scheme `𝕋_p`, hence the Néron model of its generic fibre
(NeronModelsAndSemistableAbelianVarieties §1.8), and the sections clause of NeronModelsAndHeights §2.2,
clause (a), applies. Status: T1. (OAI26lib, Heights/Rat.lean: mappingA, mappingD, secA, secD, ratA,
ratD; Heights/Mapping.lean: bijective, of_bijective, bijective_res, bijective_base, base, restrict.)

*Needs:* §1.26; NeronModelsAndHeights §2.2; NeronModelsAndSemistableAbelianVarieties §1.8.

**Checks.**

- *A constant family.* For `E₀ × 𝕋_p` with `E₀` an elliptic curve over `𝔽_p`, `A(𝕋_p)` is the morphisms
  `𝕋_p → E₀`, which are constant (a rational curve maps constantly to a curve of genus one), so
  `A(𝕋_p) = E₀(𝔽_p)`, and `A_η(K) = E₀(𝔽_p(T)) = E₀(𝔽_p)`: `ratA` is the identity.
- *The Néron property is needed.* For `𝔾_m` over `𝕋_p`, which is not the Néron model of its generic fibre,
  restriction `G_p^× → K^×` is injective but not onto: `T + 1` is not a unit of `G_p`.

### 2.7 Height calibrations

(a) Let `h : A_η(K) × D_η(K) → ℚ` be biadditive, `C` a condition on `A`, `B` a biextension of `(A, D)` by
`𝔾_m` (AbelianDualityAndLifting §3.6, clauses (a)–(d)), `y ∈ D(𝕋_p)`, and `E` an extension of the flip
`B^t` at `y` (AbelianDualityOnTori §3.9, clause (a): an extension
`0 → GM → G_E → A → 0` of commutative groups over `𝕋_p`, with maps `i_E` and `p_E`, whose factor set is
the restriction of `B^t` to `y × A`). A *calibration* of `(f, h, C, E)` consists of maps
`val_v : G_E(L_p^g) → ℤ` at the two ends (points over `tipg_v`) such that:

- (add) `val_v(a + b′) = val_v(a) + val_v(b′)` whenever `p_E(a)` and `p_E(b′)` lie in `geo_v(C)`;
- (toric) `val_v(i_E(w)) = ord(w)`, the order in `u` of `w ∈ GM(L_p^g) = (L_p^g)^×`;
- (frob) `val_v(φ a) = val_v(a)` whenever `p_E(a) ∈ geo_v(C)`;
- (height) for every `e ∈ G_E(𝕋_p)` with `loc(p_E(e)) = 0` in `Q(C)`,
  `Σ_v val_v(e at tipg_v) = h(ratA(p_E(e)), ratD(y))` in `ℚ`.

(b) *The height calibration class* is the statement:

- (exists) for every prime `p`, every family `f`, every `h` with `IsHeight` for `(A_η, D_η, P_η)`, every
  condition `C` near zero for `f` (1.1), every biextension `B` of `(A, D)` with class `P`, every
  `y ∈ D(𝕋_p)` and every extension `E` of `B^t` at `y`, a calibration of `(f, h, C, E)` exists;
- (surjective) for every prime `p`, all commutative groups `A′`, `D′` over `𝕋_p`, every biextension `B′` of
  `(D′, A′)`, every `y′ ∈ D′(𝕋_p)` and every extension `E` of `B′` at `y′`, `p_E : G_E(𝕋_p) → A′(𝕋_p)` is
  onto.

(c) *The collection's instance.* The height calibration class is proved in the collection's Lean
development given the class of identity models and (Rig) (a closed term in the assembly file). Its
route, recorded: the row of the biextension at `y` extends to a rigidified line on the identity
component of the Néron model with a product rule on frames; `val_v` compares frames at the end `v`; the
degree of a line framed over `𝕋_p` is the sum of the orders at the two ends, and `IsHeight` reads the
height as that degree; points near zero lie in the identity component, and multiples landing there are
divided by `n` in `ℚ`; surjectivity holds because the Picard group of the principal ideal domain `G_p` is
trivial, so the `𝔾_m`-torsor `G_E` over every point of `A′(𝕋_p)` is trivial (AbelianDualityOnTori §1.5,
clause (c)). The formal library makes no comparison of `val_v` with local Néron functions; it proves the
height clause directly. The known form of the statement read here is the pairing by local orders of a
trivialisation of the Poincaré class extended to the identity components of the Néron models (the
section that NeronModelsAndHeightsPartII adds to HeightsRationalPointsAndObstructions Layer 1, its
clause (e)); GrossZagierAndArithmeticHeights §1.1 states the Poincaré height pairing over number
fields. 2.24 proves the class.

Status: (a), (b) definitions (T1); (c) records the collection's instance and its route. (OAI26lib,
Heights/CalibrationSpec.lean: Calibration, HeightCalibration; Heights/CalibrationProof.lean:
locVal, toric, adds, frob, height, calibrate, heightCalibration; CompactSupportDuality/Pic.lean.)

*Needs:* §§1.1, 1.26 and 2.6; AbelianDualityAndLifting §3.6; AbelianDualityOnTori §§1.5 and 3.9;
NeronModelsAndHeights §2.3; NeronModelsAndHeightsPartII §3.3.

**Checks.**

- *The two ends with opposite orientation.* For the zero family (`A = D = 0`), `G_E = GM` and every
  `e = cT^i ∈ G_p^×` has `loc(p_E(e)) = 0`; with `h = 0`, (height) asks `val_0(e) + val_∞(e) = 0`, and
  (toric) gives `ord(ι_0(cT^i)) + ord(ι_∞(cT^i)) = i − i = 0`, as it must. With `ι_∞ = ι_0` the sum
  would be `2i ≠ 0`, and no calibration of the zero family would exist.
- *(add) is only asked over `geo_v(C)`.* For `geo_v(C) = 0`, (add) holds on the image of `i_E` by
  (toric), and nothing is asked of `val_v` on points over nonzero points of `A`.

### 2.8 Bands, strips and local lifts

(a) A *band* is an exact sequence `0 → X → Y → Z → 0` of abelian groups (maps `i`, `π`) with an onto
additive `v : X → ℤ`, a subgroup `Z₀ ⊂ Z` and a map `t : Y → ℤ` that is additive on elements with image in
`Z₀` (`t(a + b′) = t(a) + t(b′)` when `π(a), π(b′) ∈ Z₀`) and satisfies `t∘i = v`. Its *strip*
`{y : π(y) ∈ Z₀, t(y) = 0}` is a subgroup; for `π(y) ∈ Z₀` there is `x ∈ X` with `y − i(x)` in the strip and
`v(x) = t(y)`; and `0 → ker v → strip → Z₀ → 0` (through `i` and `π`) is exact.

(b) For a calibration `c` of `(f, h, C, E)` (2.7), let `cond(c)` be the condition on `G_E` with
`cond(c).geo_v = {e ∈ G_E(L_p^g) : p_E(e) ∈ geo_v(C), val_v(e) = 0}` and
`cond(c).ar_v = {e ∈ G_E(L_p) : p_E(e) ∈ ar_v(C), val_v(base change of e) = 0}`, the strips of the bands at
the ends. Then `(units, cond(c), C)` is exact along `(i_E, p_E)` (1.3(a)), `units` the unit condition on
`GM`.

(c) *Local lifts.* For `x ∈ G_E(𝕋_p)` with `loc(p_E(x)) = 0` in `Q(C)` there are `u_v ∈ GM(L_p)` with
`res_v(x) − i_E(u_v) ∈ cond(c).ar_v` at each end and `h(ratA(p_E(x)), ratD(y)) = Σ_v ord_v(u_v)`.

Route. (a) For `y`, `y′` in the strip, `t(y + y′) = 0` and `t(−y) = −t(y)` by additivity over `Z₀`; given
`π(y) ∈ Z₀` choose `x` with `v(x) = t(y)` (`v` onto), then `t(y − i(x)) = t(y) − v(x) = 0` (additivity,
`π(i(x)) = 0 ∈ Z₀`); the kernel of `π` on the strip is `i(X) ∩ {t = 0} = i(ker v)`, and it is onto `Z₀` by
the previous clause. (b) At each end the sequence of points `0 → GM → G_E → A → 0` over `L_p` and over
`L_p^g` is exact (an extension is onto on points over local rings, AbelianDualityOnTori §2.8, clause
(a)); with `v = ord` (onto: `u ↦ 1`), `t = val_v` and `Z₀ = geo_v(C)`, (a) gives the geometric rows;
Frobenius stability by (frob); for the arithmetic rows the band over `L_p` has `v = ord` and `t = val_v`
after base change, additive over `ar_v(C)` because base change sends `ar_v(C)` into `geo_v(C)`, with
`t∘i = ord` as base change preserves orders (AbelianDualityOnTori §1.5, clause (a)); the sequences of
pockets are short exact by the extension property (AbelianDualityOnTori §2.8, clause (a)). (c) Put
`y_v = res_v(x)`; then `p_E(y_v) ∈ ar_v(C)`; choose `u_v ∈ GM(L_p)` with `ord(u_v) = val_v(base change of
y_v)`; then `val_v(base change of (y_v − i_E(u_v))) = 0` by (add) and (toric), and
`Σ_v ord(u_v) = Σ_v val_v(x) = h(…)` by (height). Status: T1. (OAI26lib, SelmerComplexes/Calibration.lean:
Band, Band.strip, Band.lower, Band.ses, Calibration.geo, Calibration.ar, Calibration.condition,
Calibration.exact, Calibration.local_lifts.)

*Needs:* §§1.3, 1.5, 2.6 and 2.7; AbelianDualityOnTori §§1.5 and 2.8; CrystalsAndSyntomicWindowsPartVI
§1.1.

**Checks.**

- *A band.* `X = ℤ`, `Y = ℤ²`, `Z = Z₀ = ℤ`, `i(x) = (x, 0)`, `π = pr₂`, `v = id`, `t(a, b′) = a + 2b′`: the
  strip is `ℤ·(−2, 1)`, mapped isomorphically onto `Z₀`, `ker v = 0`; for `y = (a, b′)`, `x = a + 2b′`
  gives `y − i(x) = (−2b′, b′)` in the strip.
- *`v` onto is needed.* With `v = 2·id` and `t(a, b′) = 2a + b′`, the strip `{2a + b′ = 0}` maps onto `2ℤ`
  only: `0 → ker v → strip → Z₀ → 0` is not exact at `Z₀`.

### 2.24 The height calibration class holds

The height calibration class (2.7(b)) holds.

Route. (surjective) A point `x ∈ A′(𝕋_p)` lifts to the extension `E` exactly when the pull-back along `x` of
the line whose frames form `E` is trivial (the lifting criterion of AbelianDualityAndLifting §3.6, clause
(d)); line bundles on `𝕋_p = Spec G_p`, `G_p` a principal ideal domain, are trivial (AbelianDualityOnTori
§1.5, clauses (b) and (c)). (exists) Let `N⁰` and `M⁰` be the identity components of `N` and `M`
(NeronModelsAndHeights §2.3, clause (c): good, with the extension, finite-index and lifting clauses of
its clause (b)); the cartesian arrow of `A` lifts into `N⁰`. By the section that NeronModelsAndHeightsPartII
adds to HeightsRationalPointsAndObstructions Layer 1 (clauses (a) and (e)), `P_η` extends to a class `𝒫`
on `N⁰ ×_(ℙ¹) M⁰` rigidified along the zero section, and the row of `P` at `y` extends to exactly one line
`𝒫_y` on `N⁰` rigidified along the zero section; by uniqueness the partial composition law of `B` at `y`
extends to an isomorphism `m^*𝒫_y ≅ pr₁^*𝒫_y ⊗ pr₂^*𝒫_y` on `N⁰ ×_(ℙ¹) N⁰`. For `a ∈ G_E(L_p^g)` with
`p_E(a) ∈ geo_v(C)`, near zero (1.1) gives a `k_p[[u]]`-point `z` of `N` through the end with reduction `0`,
hence of the open subgroup `N⁰`; `z^*𝒫_y` is a free `k_p[[u]]`-module of rank one, and `a` is a frame of its
base change to `k_p((u))`; put `val_v(a)` = the `u`-adic order of `a` against a basis. (toric) holds
because `𝔾_m` scales frames and the rigidification gives the canonical frame at the origin; (add) by the
product isomorphism; (frob) because everything is defined over `𝔽_p` and `φ` preserves orders. (height)
For `e ∈ G_E(𝕋_p)` with `loc(p_E(e)) = 0`, `x = p_E(e)` lies in `ar_v(C)` at both ends, so its base change
is near zero and `x` extends to a section `s_x` of `N⁰` over `ℙ¹_(𝔽_p)` (over `𝕋_p`, `N` is `A`, whose
fibres are connected); `e` is a nowhere vanishing section of `s_x^*𝒫_y` over `𝕋_p`, so the divisor of
`e` on `ℙ¹_(𝔽_p)` is `val_0(e)·[0] + val_∞(e)·[∞]` (orders computed after the faithfully flat base change
`𝔽_p[[u]] → k_p[[u]]`), of absolute degree `val_0(e) + val_∞(e)`, both ends having degree one. Choose
`n > 0` with `n·y` extending to a section `s_(ny)` of `M⁰` (finite index of the sections of `M⁰`,
NeronModelsAndHeights §2.3, clause (b)). `IsHeight` for `G = N⁰`, `H = M⁰`, `L = 𝒫` and the section
`(s_x, s_(ny))` gives `h(ratA x, n·ratD y)` as the absolute degree of `(s_x, s_(ny))^*𝒫 = s_x^*𝒫_(ny)`,
and `𝒫_(ny) = n·𝒫_y` by biadditivity and uniqueness; dividing by `n` gives (height). Status: (surjective)
T1; (exists) T2, written here, beside the collection's instance recorded in 2.7(c).

*Needs:* §§1.1, 2.6 and 2.7; NeronModelsAndHeights §§2.2 and 2.3; NeronModelsAndHeightsPartII §3.3;
HeightsRationalPointsAndObstructions Layer 1 (its section on the Néron–Tate pairing over a global
function field by Néron models, which NeronModelsAndHeightsPartII adds); AbelianDualityAndLifting §3.6;
AbelianDualityOnTori §§1.5 and 3.9; CrystalsAndSyntomicWindowsPartVII §1.1.

**Checks.**

- *A constant family.* For `E₀ × 𝕋_p` with its self-duality, `N⁰ = N = E₀ × ℙ¹`, and for `y ∈ E₀(𝔽_p)` the
  row `𝒫_y` is the pull-back of a line of degree `0` on `E₀`, and for `x ∈ E₀(𝔽_p)` the line `s_x^*𝒫_y` on
  `ℙ¹_(𝔽_p)` is constant, hence trivial. A global point `e` over `x` is a frame of it over `𝕋_p`, a
  constant frame times some `cT^i`, so `val_0(e) = i` and `val_∞(e) = −i`: the values need not vanish
  one by one, but their sum is the degree `0` of the trivial line, matching `h = 0` on the torsion group
  `E₀(𝔽_p)`.

### Examples

- The zero family: `G_E = GM` and the calibration `val_v = ord`.
- The band `t(a, b′) = a + 2b′` on `ℤ²` and its strip `ℤ·(−2, 1)`.

### Dependencies

2.6 needs 1.26, NeronModelsAndHeights §2.2 (clause (a)) and
NeronModelsAndSemistableAbelianVarieties §1.8. 2.7 needs 1.1, 1.26, 2.6,
AbelianDualityAndLifting §3.6 (clauses (a)–(d)), AbelianDualityOnTori §§1.5 (clause (c), for (c)) and 3.9
(clause (a)), NeronModelsAndHeights §2.3 (clause (b), the class of identity models in (c)) and
NeronModelsAndHeightsPartII §3.3 (clause (b)). 2.8 needs 1.3, 1.5, 2.6, 2.7, AbelianDualityOnTori §§1.5
(clause (a)) and 2.8 (clause (a)) and CrystalsAndSyntomicWindowsPartVI §1.1 (clause (g)). 2.24 needs
1.1, 2.6, 2.7, NeronModelsAndHeights §§2.2 and 2.3 (clauses (b), (c)), NeronModelsAndHeightsPartII §3.3,
the section that NeronModelsAndHeightsPartII adds to HeightsRationalPointsAndObstructions Layer 1 (its
clauses (a) and (e)), AbelianDualityAndLifting §3.6 (clause (d)), AbelianDualityOnTori §§1.5 (clauses
(b), (c)) and 3.9 (clause (a)) and CrystalsAndSyntomicWindowsPartVII §1.1 (clause (g)).

## Layer 3: The arithmetic package of a sound condition

### 3.9 The package and the class of the arithmetic package

(a) Let `F` be a frame, `X`, `Y` abelian groups, `h : X × Y → ℚ` biadditive and `Q`, `S` abelian groups. A
*package* for `(F, h, Q, S)` consists of:

- `F` is good;
- `Hⁱ(ar) = 0` for `i < 0` and for `i > 2`, and `H⁰(ar)` is torsion-free;
- additive maps `inc : H⁰(ar) → X`, `loc : X → Q`, `delta : Q → H¹(ar)` and `out : H¹(ar) → S`, with `inc`
  injective, the sequence exact at `X`, at `Q` and at `H¹(ar)`, and `out` onto;
- an additive `dual : H²(ar) → Hom(Y, ℚ/ℤ)` with `Splits(dual)`;
- for every `b ∈ H⁰(ar)` and `y ∈ Y` an integer `z` with `h(inc b, y) = z` and
  `dual(cup_n b)(y) = frac_n(z)` for every `n > 0`.

(b) *The class of the arithmetic package* is the statement: for every prime `p`, every family `f` over the
torus window, every `h` with `IsHeight` for `(A_η, D_η, P_η)` such that `D_η(K)` is finitely generated,
and every condition `D` on `A` that is sound, near zero (1.1) and has torsion-free kernel of
`loc : A(𝕋_p) → Q(D)`, there is a package for `(D's frame, h, Q(D), Ш(A_η))`, with `X = A_η(K)` and
`Y = D_η(K)`.

Status: definitions (T1); the instance is 3.12. (OAI26lib, SelmerComplexes/Package.lean: Package;
SelmerComplexes/Arithmetic.lean: Arithmetic.)

*Needs:* §§1.1 and 1.26; CrystalsAndSyntomicWindowsPartVI §1.1; AbelianDualityOnTori §2.6;
NeronModelsAndHeightsPartII §3.3; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2.

**Checks.**

- *`n = 1`.* `frac_1 = 0`, so the second equation of the pairing clause says nothing at `n = 1`; the first
  says that `h(inc b, y)` is an integer for every `b ∈ H⁰(ar)` and `y ∈ Y`.
- *The zero frame.* For `F = 0` and `X = Y = Q = S = 0`, all maps `0` form a package: `Hom(0, ℚ/ℤ) = 0`, and
  `Splits` holds for the zero map onto `0`.
- *Integrality.* A pairing with a non-integral value `h(inc b, y) = 1/2` admits no package, whatever
  `dual` is: the clause asks an integer `z` with `h(inc b, y) = z`, the same for every `n`.

### 3.10 Ш from the frame

*The class on `Ш`* is the statement of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3, clauses
(a)–(c), for every base.

(a) Given the class on `Ш`: for every family `f` over the torus window and every condition `D` on `A`,
`ker H¹(diffMap) ≅ Ш(A_η)`.

(b) The same holds with no hypothesis.

Route. (a) A class of `H¹(𝕋_p, A)` lies in the kernel if and only if it vanishes at `tip_0` and `tip_∞`
(1.2; `H¹` of the source of `diffMap` is that of the sheaf, the terms `ar_v(D)[0]` sitting in degree `0`).
Through the identification of the completed local fields of `ℙ¹_(𝔽_p)` at `0` and `∞` with `L_p`, under
which `G_p → K → K_v` is `ι_v` (CrystalsAndSyntomicWindowsPartVII §1.1, clause (c)), this is the subgroup
of classes trivial over `K_v` at the two places outside `𝕋_p`. The window clause of the class on `Ш`
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3, clause (b)), for the window `𝕋_p` of the line
(NeronModelsAndHeights §1.1, clause (b)) and the abelian scheme `A` with generic fibre `A_η` through the
family's arrows, identifies that subgroup with `Ш(A_η)`. The same identification is the abelian-scheme
case of the section this roadmap adds to NeronModelsAndSemistableAbelianVarieties Layer 6 (Exact
supplier contracts below). (b) DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 proves its three
clauses for every base, with no hypothesis; so (a) applies. Status: (a) T1 given the class on `Ш`; (b)
T1. (OAI26lib, SelmerComplexes/Sha.lean: restrict_zero, mem_endKer, Condition.sha;
TateShafarevich/Spec.lean: Window.endKer, ShaOpen; GlobalFunctionFields/LineLocal.lean:
completeEquiv, localEquiv, localEquiv_generic.)

*Needs:* §§1.2 and 1.26; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3;
CrystalsAndSyntomicWindowsPartVII §1.1; NeronModelsAndHeights §1.1;
NeronModelsAndSemistableAbelianVarieties Layer 6 (its section on
connected Néron localization over an open of a curve over a finite field, which this roadmap adds);
SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site).

**Checks.**

- *A constant family.* For `E₀ × 𝕋_p`, `Ш(E₀ ⊗ K) = 0` (DivisorClassesOnSurfacesOverFiniteFieldsPartIII
  §2.3, Checks, for the constant curve over `ℙ¹`), so `ker H¹(diffMap) = 0`: every class of
  `H¹(𝕋_p, E₀)` that vanishes at both ends is zero.

### 3.11 The assembler

Let `D` be a condition on a commutative group `A` over `𝕋_p` whose frame is good, with `Hⁱ(C(A)) = 0` for
`i ≥ 3` and `ker loc` torsion-free. Let `X`, `Y`, `Y₀`, `S` be abelian groups, `h : X × Y → ℚ` biadditive,
`a : A(𝕋_p) → X`, `e : Y₀ → Y` and `s : ker H¹(diffMap) → S` additive bijections, and
`d : H²(C(A)) → Hom(Y₀, ℚ/ℤ)` additive with `Splits(d)`, such that for every `b ∈ H⁰(D)` and `y ∈ Y₀`
there is `z ∈ ℤ` with `h(a(inc b), e(y)) = z` and `−d(x)(y) = frac_n(z)` for every `n > 0` and every
`x ∈ H²(C(A))` with `wide_D(x) = cup_n(b)` in `H²(D)`. Then a package for `(D's frame, h, Q(D), S)`
exists, whose dual sends `w ∈ H²(D)` to `e(y) ↦ −d(wide_D⁻¹(w))(y)`.

Route. Vanishing below degree `0`: 1.2(a). Vanishing above degree `2`: for `i ≥ 3`, `Hⁱ(D) ≅ Hⁱ(C(A))` by
the wide map (FunctionFieldLeadingTerms §5.18, clause (d)), which vanishes. `H⁰` is torsion-free: `inc` is
injective with image `ker loc` (1.2(b)). `inc`, `loc`, `delta` and `out`: 1.2(b) composed with `a` and
`s`. `dual`: `wide_D` is bijective in degree `2`; negation and transport along `e` keep `Splits` (onto:
compose a character with `e`; divisibility of the kernel: the kernel is transported). The pairing clause:
given `b`, `y`, put `x = wide_D⁻¹(cup_n b)`; then `dual(cup_n b)(e y) = −d(x)(y) = frac_n(z)`. Status: T1.
(OAI26lib, SelmerComplexes/Assembler.lean: post, Low.tf, Low.assemble, Condition.assemble.)

*Needs:* §§1.2 and 3.9; FunctionFieldLeadingTerms §5.18; AbelianDualityOnTori §2.6.

**Checks.**

- *The sign.* With `+d` in place of `−d` the pairing clause would read `dual(cup_n b)(y) = frac_n(−z)`,
  which differs from `frac_n(z)` whenever `2z` is not divisible by `n`, for instance `z = 1`, `n = 3`.
  `Splits(−d)` holds exactly when `Splits(d)` does, so only the pairing clause sees the sign.

### 3.12 The instance

(a) Given the height calibration class (2.7(b)), the class on `Ш` (3.10), (HS) (1.4(b)), (Rig)
(AbelianDualityAndLifting, Conventions) and the duality class (AbelianDualityOnTori §3.9, clause (e)), the
class of the arithmetic package (3.9(b)) holds. It is proved in the collection's Lean development by a
closed term in the assembly file, which applies this statement to closed terms of the five classes.

(b) The class of the arithmetic package holds.

Route. (a) Let `f`, `h`, `D` be as in 3.9(b). (1) The compact frames of `GM` and of `A` are good (1.4(b));
`D`'s frame is good (FunctionFieldLeadingTerms §5.18, clause (c), `D` being sound). (2) A biextension `B`
of `(A, D)` with class `P` exists (AbelianDualityAndLifting §3.6, clause (c), given (Rig)); `(A, D, [B])` is
the family's dual pair. (3) The duality class with (1) gives a trace `tr : H³(C(GM)) → ℚ/ℤ` with
`tr(cup_n(endPair u)) = frac_n(ord_0 u_0 + ord_∞ u_∞)` for `n > 0` and local units `u`, which satisfies
duality; as `D(𝕋_p) ≅ D_η(K)` (2.6) is finitely generated, `Hⁱ(C(A)) = 0` for `i ≥ 3` and some
`d : H²(C(A)) → Hom(D(𝕋_p), ℚ/ℤ)` has `Splits(d)` and `d(x)(y) = tr(δ_E x)` for every extension `E` of `B^t`
at `y`, `δ_E` the connecting map of the compact sequence of `E`. (4) 3.10 gives
`ker H¹(diffMap) ≅ Ш(A_η)`. (5) Apply 3.11 with `a = ratA` and `e = ratD`. For `b ∈ H⁰(D)` and
`y ∈ D(𝕋_p)`, take an extension `E` of `B^t` at `y` (AbelianDualityOnTori §3.9, clause (a)) and a
calibration `c` of `(f, h, D, E)` (the class, `D` being near zero); lift `inc(b)` to `e₀ ∈ G_E(𝕋_p)`
(surjective); `loc(p_E(e₀)) = loc(inc b) = 0` (1.2(b)); 2.8(c) gives `u_v` with
`h(ratA(inc b), ratD(y)) = z := Σ_v ord_v(u_v)`. The unit condition is sound (1.5(c)), so its frame is
good (FunctionFieldLeadingTerms §5.18, clause (c)), and `(units, cond(c), D)` is exact along `(i_E, p_E)`
(2.8(b)). For `n > 0` and `x` with `wide_D(x) = cup_n(b)`, 1.3(c), with `A₁ = GM`, `A₂ = G_E`, `A₃ = A`,
gives `−δ_E(x) = cup_n(endPair u)` in `H³(C(GM))`, so
`−d(x)(y) = tr(−δ_E x) = tr(cup_n(endPair u)) = frac_n(z)`. 3.11 concludes; the package's dual is `−d`
transported along `ratD`. (b) (a), with (HS) by 1.23; the class on `Ш` by
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3; (Rig) by AbelianSchemesAndArithmeticModuli §A0.3,
clause (1), which holds over every base; the duality class by AbelianDualityOnToriPartII §3.12, clause (b),
given the top class (AbelianDualityOnTori §2.14 proves it) and the torsion statement (RE) of
AbelianDualityOnTori, Conventions (the section on torsion of cohomology above the non-torsion locus that
DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds to SchemeAndStackFoundations Layer 2); and the height
calibration class by 2.24. Status: (a) T1 given the five classes; (b) T2, because 2.24 is, and T1 at the
other steps as far as the owners named prove them. (OAI26lib, SelmerComplexes/Proof.lean: the instance
of Arithmetic; Biextensions/Construct.lean: exists_biext; the assembly file: Sel.Arithmetic.functionBSD,
from HeightCalibration.functionBSD, ShaOpen.functionBSD, HS.functionBSD, RigidTheory.functionBSD and
Flat.Theory.functionBSD.)

*Needs:* §§1.2, 1.3, 1.4, 1.5, 1.23, 2.6, 2.7, 2.8, 2.24, 3.9, 3.10 and 3.11; FunctionFieldLeadingTerms §5.18;
AbelianDualityAndLifting §3.6; AbelianSchemesAndArithmeticModuli §A0.3; AbelianDualityOnTori §§2.14 and
3.9; AbelianDualityOnToriPartII §3.12; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3;
SchemeAndStackFoundations Layer 2 (its section on torsion of cohomology above the non-torsion locus).

**Checks.**

- *Calibration against the trace.* For `u = (T, 1)` at the two ends, `ord_0 + ord_∞ = 1`, so
  `tr(cup_n(endPair u)) = frac_n(1)`. For `u` the restriction of a global unit `cT^i`, `endPair(u) = 0`
  (AbelianDualityOnTori §2.8, clause (c)) and `ord_0 + ord_∞ = i − i = 0`, as step (5) needs; a trace
  calibrated against `ord_0 − ord_∞` would need `frac_n(2i) = 0`, false for `i = 1`, `n = 4`.

### Examples

- The zero package: `F = 0`, all groups `0`.
- The sign of the dual: `z = 1`, `n = 3`, `frac_3(1) = 1/3 ≠ 2/3 = frac_3(−1)`.

### Dependencies

3.9 needs 1.1, 1.26, CrystalsAndSyntomicWindowsPartVI §1.1 (frames, cup, conditions),
AbelianDualityOnTori §2.6 (clause (b)), NeronModelsAndHeightsPartII §3.3 (clause (b)) and
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2. 3.10 needs 1.2, 1.26,
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3 (clause (b)), CrystalsAndSyntomicWindowsPartVII
§1.1 (clause (c)), NeronModelsAndHeights §1.1 (clause (b)), the section this roadmap adds to
NeronModelsAndSemistableAbelianVarieties Layer 6 (its abelian-scheme clause), and the section on Godement
cochains on the small étale site that RankGapsOnThickCrosses adds to SchemeAndStackFoundations Layer 2. 3.11
needs 1.2, 3.9, FunctionFieldLeadingTerms §5.18 (clause (d)) and AbelianDualityOnTori §2.6 (clause (b)).
3.12 needs 1.2–1.5, 1.23, 2.6–2.8, 2.24, 3.9–3.11, FunctionFieldLeadingTerms §5.18 (clause (c)),
AbelianDualityAndLifting §3.6 (clause (c)), and for (b) AbelianSchemesAndArithmeticModuli §A0.3,
AbelianDualityOnTori §§2.14 and 3.9, AbelianDualityOnToriPartII §3.12 (clause (b)),
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 and the section on torsion of cohomology above the
non-torsion locus that DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds to SchemeAndStackFoundations
Layer 2.

## Layer 4: Deep local conditions

Throughout this layer `f` is a family over the torus window, `d` a natural number and `b` a tangent
basis of `A` indexed by `{1, …, d}` (CrystalsAndSyntomicWindows §2.3, clause (g)). At the end `v`:

- the *integral point* of the end is the series point `seriesPt_v ∈ ℙ¹_(𝔽_p)(O_v)`, `O_v = 𝔽_p[[u]]`
  (CrystalsAndSyntomicWindowsPartVII §1.1, clause (c)); `N(O_v)` is the group of points of `N` over it,
  and `along_v : N(O_v) → A(L_p)` reads them in `A` (transport to `L_p` followed by the inverse of the
  cartesian arrow; CrystalsAndSyntomicWindowsPartVII §1.1, clause (g));
- `Tan_v` is the tangent module of `N` at the integral point, a free `O_v`-module of rank `d`; the grids
  of `b` at `v` over `𝔽_p` and over `k_p` give coordinates to tangent vectors, and `lattice_v(j)` is the set
  of tangent vectors at depth `j`, those whose coordinates lie in `u^j·O_v^d`; `Q_v(j) = Tan_v/lattice_v(j)`
  (CrystalsAndSyntomicWindowsPartVII §§1.1 and 2.2, clauses (f));
- a natural number `γ` is an *admissible slack* at `v` if both grids have gap `γ` (every integral
  coordinate vector times `u^γ` is the coordinate vector of an integral tangent vector, and `u^γ` times
  every integral tangent vector has integral coordinates); `slack_v` is the admissible slack that
  CrystalsAndSyntomicWindowsPartVII §1.1, clause (g), chooses once (one exists, the index set being
  finite: its §2.3, clause (c));
- `cell_γ(j) ⊂ N(O_v)` is the congruence cell of depth `j`: the points that match, at `u^(j−γ)`, a tangent
  vector whose coordinates are `u^γ` times integral ones (CrystalsAndSyntomicWindowsPartVII §1.1, clauses
  (e) and (f); natural-number subtraction);
- `level_v(l) ⊂ N(O_v)` is the congruence subgroup of points trivial modulo `u^l`
  (CrystalsAndSyntomicWindowsPartVII §2.2, clauses (b) and (f));
- the deep condition `deep_b(j)` is that of CrystalsAndSyntomicWindowsPartVII §1.1, clause (h): its
  arithmetic group at `v` is `along_v(cell_(slack_v)(j))`, and its geometric group the points of
  `A(L_p^g)` whose image over `k_p((u))` lies in the geometric disk of depth `j`.

### 4.13 Good depths and the depth package

(a) `Good(f, b, j)` is the statement: `deep_b(j)` is sound; it is near zero (1.1); the kernel of its
`loc` on `A(𝕋_p)` is torsion-free; its `Q` is finite with `#Q = volume(N, {0, ∞})·p^((2j−1)d)` in `ℚ`
(natural subtraction, so the exponent is `0` for `j = 0`); and for each end `v` and each `n` prime to `p`,
multiplication by `n` is bijective on its geometric group at `v`.

(b) *The depth package* is the statement:

- (eventual) for every prime `p`, family `f`, `d` and tangent basis `b` as above with `A_η(K)` finitely
  generated, `Good(f, b, j)` holds for all large `j`;
- (kills) for every prime `p`, family `f`, `d`, `b`, prime `ℓ` (`ℓ = p` allowed) and natural number
  `C > 0`, for all large `m` every element of the `ℓ`-primary part of the `Q` of `deep_b(C·m²)` is killed by
  `ℓ^⌊√m⌋`. No finite generation is asked in (kills).

Status: definitions (T1); the instance is 4.21. (OAI26lib, SelmerFiltrations/Package.lean: Good,
Package.)

*Needs:* §1.1; CrystalsAndSyntomicWindowsPartVI §1.1; CrystalsAndSyntomicWindowsPartVII §1.1;
CrystalsAndSyntomicWindows §2.3; NeronModelsAndHeights §3.4; Mathlib `AddCommGroup.primaryComponent`.

**Checks.**

- *The exponent counts window coefficients.* `(2j − 1)d` is the number of Laurent coefficients of indices
  `−j < i < j` of `d` coordinates (4.16).
- *A constant family.* For `E₀ : y² = x³ − x` over `𝔽_3` (four points) and `E₀ × 𝕋_3` with the constant
  tangent basis (`d = 1`, every slack admissible), `volume(N, {0, ∞}) = 3·(4/3)² = 16/3`
  (NeronModelsAndHeights §3.4, Checks), so the order asked at depth `j ≥ 1` is `16·3^(2j−2)`; the
  arithmetic groups have index `4·3^(j−1)` at each end (4.17(b); for the slack `0` they are the points
  trivial modulo `u^j`), whose product is `16·3^(2j−2)`.

### 4.14 The index of a deep cell

Let `κ` be a finite field, `G` a smooth commutative group over a separated scheme `S`, `s` a
`κ[[u]]`-point of `S`, `level_l ⊂ G(s)` the points trivial modulo `u^l` and `Tan = Tan_s G`. For `v ∈ ℚ`, a
subgroup `H ⊂ G(s)` and a subgroup `K ⊂ Tan`, *`Cost(v, H, K)`* is the equation `[G(s) : H] = v·[Tan : K]`
in `ℚ` (an infinite index read as `0`, as Mathlib's `AddSubgroup.index` reads it).

(a) For `l > 0`, `level_l` has finite index.

(b) If `κ[[u]] → κ′` is a ring map onto a finite field and `t` the induced `κ′`-point, then
`Cost(#G(t)/#Tan_t G, level_1, u·Tan)`.

(c) *Cost passes down the levels.* If `Cost(v, level_1, u·Tan)`, then `Cost(v, level_l, u^l·Tan)` for every
`l ≥ 1`.

(d) If a grid of `G` at `s` has gap `c`, `3c < j` and `Cost(v, level_1, u·Tan)`, then
`Cost(v, cell_c(j), lattice(j))`, and `cell_c(j)` has finite index.

Route. (a) `level_l` is the kernel of reduction to the finite local ring `κ[u]/(u^l)`, over which the base
change of `G` has finitely many points (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1, clause (c)).
(b) Reduction `G(s) → G(t)` is onto (smooth lifting along the complete ring,
CrystalsAndSyntomicWindowsPartVII §2.2, clause (c)) with kernel `level_1`; `Tan → Tan_t G` is onto with
kernel `u·Tan` (the Lie algebra of a smooth group commutes with base change: NeronModelsAndHeights'
section (A3) on the Lie bundle of a smooth group scheme, which it adds to
NeronModelsAndSemistableAbelianVarieties Layer 1, read on tangent modules by
CrystalsAndSyntomicWindowsPartVII §2.2, clause (e)), and `Tan_t G` is the Lie algebra of the fibre
(AbelianDualityAndLifting §1.1, clause (g)). (c), (d) by steps: if `H ≤ level_l`, `K ≤ u^l·Tan` and, for `x` matching `t₀` at `u^l`,
`x ∈ H` if and only if `u^l·t₀ ∈ K`, then `level_l/H ≅ u^l Tan/K`, which carries the cost from
`(level_l, u^l·Tan)` to `(H, K)`. The pairs `(x, t₀)` with `x` matching `t₀` at `u^l` form a subgroup
(CrystalsAndSyntomicWindowsPartVII §1.1, clause (e)); for `l > 0` every point of `level_l` matches some
`t₀` at `u^l` and every `t₀` occurs, and for `x` matching `t₀` at `u^l`, `x ∈ level_(l+1)` if and only if
`t₀ ∈ u·Tan` (CrystalsAndSyntomicWindowsPartVII §2.2, clause (f), levels); `u^l·t₀ ∈ u^(l+1)·Tan` if and
only if `t₀ ∈ u·Tan`, `u` being injective on the free module `Tan`. For (d): with the gap `c` and
`3c < j`, a point matching `t₀` at `u^(j−c)` lies in `cell_c(j)` if and only if `t₀` lies in `lattice(c)`,
`lattice(j) = u^(j−c)·lattice(c)`, `cell_c(j) ≤ level_(j−c)` and `level_(j+c) ≤ cell_c(j)`
(CrystalsAndSyntomicWindowsPartVII §2.2, clause (f), lattices and cells), so the step applies with
`l = j − c ≥ 1`; finiteness from `level_(j+c) ≤ cell_c(j)` and (a). The statements on levels are the
congruence filtration of a smooth group scheme that CrystalsAndSyntomicWindowsPartVII adds to
NeronModelsAndSemistableAbelianVarieties Layer 2, in the form of its §2.2. Status: T1 given the cited
statements.
(OAI26lib, SelmerFiltrations/Index.lean: finite_cut, local_cut, level_finite, mulLevel, Cost,
Cost.step, Cost.levels, Cost.cell, cost_base; SelmerFiltrations/Depth.lean; SelmerFiltrations/Grid.lean.)

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; CrystalsAndSyntomicWindowsPartVII §§1.1 and
2.2; AbelianDualityAndLifting §1.1; NeronModelsAndSemistableAbelianVarieties Layer 1 (its section on the
Lie bundle of a smooth group scheme, which NeronModelsAndHeights adds); Mathlib `AddSubgroup.index`.

**Checks.**

- *(b) reads `#G(κ′)`.* `Tan/u·Tan ≅ Tan_t G`, so `[Tan : u·Tan] = #Tan_t G` and (b) says
  `[G(s) : level_1] = #G(t)`. For `𝔾_m` over `𝔽_p[[u]]`: `[𝔽_p[[u]]^× : 1 + u𝔽_p[[u]]] = p − 1 = #𝔾_m(𝔽_p)`,
  and `(#𝔾_m(𝔽_p)/#Tan)·[Tan : u·Tan] = ((p − 1)/p)·p`.
- *A cell.* For `𝔾_a` over `𝔽_p[[u]]` with the grid `e = u⁻¹` (gap `1`), `cell_1(j) = u^(j+1)𝔽_p[[u]]` and
  `lattice(j) = u^(j+1)𝔽_p[[u]]` for `j ≥ 4`, both of index `p^(j+1)`, and `v = p/p = 1`.
- *`3c < j` is needed for the sandwich.* For the same grid and `j = 2`, `cell_1(2) = u²𝔽_p[[u]]` while
  `lattice(2) = u³𝔽_p[[u]]`: the indices `p²` and `p³` differ, and (d) fails outside its range.

### 4.15 Counting with a cut

(a) Let `d : B → C` be additive and `r : B → P`, `s : C → Q` onto additive maps. A *cut* of `d` through
`(r, s)` is: `r(x) = 0` implies `s(d x) = 0`; every `y` with `s(y) = 0` is `d(x)` for some `x` with
`r(x) = 0`; and `d` is injective on `ker r`. If `0 → A′ → B → C → D′ → 0` is exact (through maps `f`, `d`,
`g`) and `P`, `Q` are finite, then `A′` and `D′` are finite and `#A′·#Q = #D′·#P`.

(b) Let `X` be a scheme over a finite field `κ`, `M` a quasi-coherent sheaf of modules on `X`, and `U`, `V`,
`I` affine opens with `I ⊂ U ∩ V`, `U ∪ V = X` and `U ∩ V ⊂ I`. If the difference map
`M(U) × M(V) → M(I)`, `(x, y) ↦ x|_I − y|_I`, has a cut through `(r, s)` with `P`, `Q` finite, then
`H⁰(X, M)` and `H¹(X, M)` are finite, `Hⁱ(X, M) = 0` for `i ≥ 2`, and `#κ^χ(M)·#Q = #P` in `ℚ`, where
`χ(M) = dim_κ H⁰(X, M) − dim_κ H¹(X, M)`, the Euler characteristic of NeronModelsAndHeights §3.4, clause (c)
(here `Hⁱ` is Tau Ceti's `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, and `χ(M)` is
`AlgebraicGeometry.Scheme.Modules.eulerCharBelow` at `2`).

Route. (a) `d` restricts to a bijection `ker r → ker s` and induces `d′ : P → Q`; the snake lemma for the
map from `0 → ker r → B → P → 0` to `0 → ker s → C → Q → 0` gives `ker d ≅ ker d′` and
`coker d ≅ coker d′`, and for the map `d′` of finite groups `#ker d′·#Q = #coker d′·#P`. (b) `I = U ∩ V`. The
Mayer–Vietoris sequence of sheaf cohomology for the two opens (Tau Ceti
`TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact`, the case of sheaves of modules
of Mathlib's `CategoryTheory.GrothendieckTopology.MayerVietorisSquare.sequence_exact` for
`Opens.mayerVietorisSquare`, in the files CategoryTheory/Sites/SheafCohomology/MayerVietoris.lean
and Topology/Sheaves/MayerVietoris.lean) and the vanishing of the higher cohomology of a quasi-coherent
module on an affine scheme (SchemeAndStackFoundations §2.6; Tau Ceti's instance
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` and
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen`) give
`0 → H⁰(X, M) → M(U) × M(V) → M(I) → H¹(X, M) → 0` and `Hⁱ = 0` for `i ≥ 2`. By (a), `H⁰` and `H¹` are finite
and `#H⁰·#Q = #H¹·#P`; they are `κ`-vector spaces, so `#Hⁱ = #κ^(hⁱ)` and `χ = h⁰ − h¹`. Status: (a) T1;
(b) T1 given the cited statements. (OAI26lib, SelmerFiltrations/MVCut.lean: Cut, Cut.count, diff,
cut_cart, mv_cut.)

*Needs:* NeronModelsAndHeights §3.4; SchemeAndStackFoundations §2.6; Tau Ceti
`TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact`,
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`,
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen`,
`AlgebraicGeometry.Scheme.Modules.eulerCharBelow`; Mathlib
`CategoryTheory.GrothendieckTopology.MayerVietorisSquare.sequence_exact`,
`CategoryTheory.ShortComplex.SnakeInput`.

**Checks.**

- *(a) on `ℤ`.* For `B = C = ℤ`, `d = 2`, `P = 0`, `Q = ℤ/2` with `s` the reduction: `d` is a cut, the exact
  sequence is `0 → 0 → ℤ → ℤ → ℤ/2 → 0`, and `#A′·#Q = 2 = #D′·#P`.
- *(b) on `ℙ¹`.* For `X = ℙ¹_κ`, `M = O`, `U`, `V` the two charts and `I` the torus: the difference map
  `κ[t] × κ[t⁻¹] → κ[t, t⁻¹]` has a cut through `P = κ` (the constant term of the first component) and
  `Q = 0`: Laurent polynomials split into parts of positive and of non-positive degree, and `f = g` with
  `f(0) = 0` forces `f = g = 0`. So `#κ^χ(O) = #κ`, `χ(O) = 1`.
- *The cut must be injective on `ker r`.* With `P = 0` the difference map above is not injective (its
  kernel is the constants `κ`), and the formula would give `#κ^χ = 1`, false.

### 4.16 The Euler characteristic of the Lie bundle

For `0 < j`, with `slack_v ≤ j` at both ends and `Q_0(j)`, `Q_∞(j)` finite,
`p^χ(N)·p^((2j−1)d) = #Q_0(j)·#Q_∞(j)`, where `χ(N)` is the Euler characteristic over `𝔽_p` of the Lie
bundle `Lie N` (NeronModelsAndHeights §3.4, clauses (b) and (c)).

Route. `ℙ¹_(𝔽_p)` is covered by the affine charts `U_0 = Spec 𝔽_p[t]` and `U_∞ = Spec 𝔽_p[t⁻¹]` with
intersection `𝕋_p` (CrystalsAndSyntomicWindowsPartVII §1.1, clause (a)). The sections of `Lie N` over each
chart are the tangent module of `N` at the chart's point, over its polynomial ring (tangent modules are the
sections of the pull-back of the Lie bundle, CrystalsAndSyntomicWindowsPartVII §2.2, clause (e), with
AbelianDualityAndLifting §1.1, clause (g), and its Addition 8, for a ring that need not be local; the
pull-back of `Lie N` along an open immersion is its restriction). An element of `G_p` and one of
`𝔽_p[[u]]` with the same image in `L_p` come from exactly one polynomial of the chart. Over `𝕋_p` the basis
`b` gives `Lie N(𝕋_p) ≅ G_p^d`. Take `B = Lie N(U_0) × Lie N(U_∞)`, `C = G_p^d`, `P = Q_0(j) × Q_∞(j)` and
`Q = (𝔽_p)^(d × (2j−1))`, with `s` reading the coefficients of indices `−j < i < j`. The cut (4.15(a)): `r`
is onto (the polynomial ring of a chart maps onto `𝔽_p[[u]]/(u^n)` and tangent modules of the smooth `N`
commute with this base change, so every tangent vector at the integral point is congruent modulo
`u^n·Tan_v` to the image of a section over the chart; for `n = j + slack_v`, `u^n·Tan_v ⊂ lattice_v(j)` by
the gap); `s` is onto (Laurent polynomials with prescribed window coefficients); a section whose reduction
vanishes modulo `lattice_v(j)` has coordinates of order at least `j` at that end, so `r(x) = 0` forces zero
window coefficients; given zero window coefficients, split the Laurent polynomial into parts of order at
least `j` at `0` and at `∞` and lift each: as `slack_v ≤ j`, the gap gives a tangent vector at the integral
point in `lattice_v(j)` with the coordinates of the part at `v`, and that vector and the section over
`𝕋_p` come from exactly one section over the chart (the tangent module of the chart is finite projective
over the principal ideal domain of the chart, hence free, and commutes with the base changes);
injectivity on `ker r`: a Laurent polynomial of order at least `j > 0` at both ends is `0`, and restriction
from each chart is injective. 4.15(b) with `κ = 𝔽_p` concludes. Status: T1 given the cited statements.
(OAI26lib, SelmerFiltrations/ROT.lean: toc, toc_eq, toc_res, UP_eq, UT_eq, cover_UP;
SelmerFiltrations/ChartGlue.lean: glue_free, glue_series, chart_sq, chart_inj, chart_glue;
SelmerFiltrations/Chart.lean: chart_dense, order_eq, global, global_ι, r_inj, Q, q, q_surj;
SelmerFiltrations/Euler.lean: read, read_surj, read_kernel, read_split, read_cut, lie_euler;
LaurentSeries/Window.lean.)

*Needs:* §§1.26 and 4.15; CrystalsAndSyntomicWindowsPartVII §§1.1 and 2.2; AbelianDualityAndLifting §1.1;
NeronModelsAndHeights §3.4; CrystalsAndSyntomicWindows §2.3.

**Checks.**

- *A constant family.* For `E₀ × 𝕋_p` with the constant basis (`d = 1`), `Lie N = O`, `χ(N) = 1`, the grids
  have gap `0`, `lattice_v(j) = u^j𝔽_p[[u]]` and `#Q_v(j) = p^j`: both sides are `p^(2j)`.

### 4.17 Volumes of the deep conditions

Given the class of Néron models:

(a) `along_v : N(O_v) → A(L_p)` is bijective;

(b) for `3·slack_v < j`, the arithmetic group of `deep_b(j)` at `v` has finite nonzero index in `A(L_p)`,
`Q_v(j)` is finite, and the index is `vol_v(N)·#Q_v(j)`;

(c) for all large `j`, the `Q` of `deep_b(j)` is finite with `#Q = volume(N, {0, ∞})·p^((2j−1)d)`.

Route. (a) The clause on points over discrete valuation rings of the class of Néron models
(NeronModelsAndHeights §2.2, clause (b)(4)) with the completed local ring at the end
(CrystalsAndSyntomicWindowsPartVII §1.1, clause (c)), through the cartesian arrow. (b) (a) carries the
arithmetic group `along_v(cell)` to `cell_(slack_v)(j)`; 4.14(b) with `κ′ = κ(v) = 𝔽_p` gives the cost
`vol_v(N)` of `level_1` (`vol_v(N) = #N(κ(v))/#Lie_v(N)`), and 4.14(d) gives the index. (c) For `j` larger
than `3·slack_v` at both ends, `Q = ∏_v A(L_p)/(arithmetic group)`, so
`#Q = ∏_v vol_v(N)·#Q_v(j) = (∏_v vol_v(N))·p^χ(N)·p^((2j−1)d)` by 4.16 (`j > 0`, `slack_v ≤ j`), which is
`volume(N, {0, ∞})·p^((2j−1)d)`, as `q = p` for `ℙ¹_(𝔽_p)`. Status: T1 given the class of Néron models
and 4.14, 4.16. (OAI26lib, SelmerFiltrations/Volume.lean: base_cost, along_ar, ar_volume, deep_volume.)

*Needs:* §§1.26, 4.14 and 4.16; NeronModelsAndHeights §§2.2 and 3.4;
CrystalsAndSyntomicWindowsPartVII §1.1.

**Checks.**

- *A constant family.* For `E₀ × 𝕋_3` as in 4.13, `vol_v(N) = 4/3` and `#Q_v(j) = 3^j`, so the index is
  `4·3^(j−1)`, the index of the points trivial modulo `u^j` in `E₀(𝔽_3[[u]])`.

### 4.18 Soundness and bijectivity on the geometric groups

(a) If `3·slack_v < j` at both ends, `deep_b(j)` is sound.

(b) If `3·slack_v < j` and `n` is prime to `p`, multiplication by `n` is bijective on the geometric group
of `deep_b(j)` at `v`.

Route. (a) Base change `A(L_p) → A(L_p^g)` is injective (`L_p → L_p^g` is injective and `A` separated); the
`φ`-fixed points of the geometric group are the base changes of the arithmetic group (Frobenius descent,
CrystalsAndSyntomicWindowsPartVII §2.3, clause (d)); 1.5(a) applies with `M` the geometric disk over
`k_p((u))`, `X` the geometric group, the points of `M` returning under `φ` being those over `L_p^g`
(CrystalsAndSyntomicWindowsPartVII §2.3, clause (b)) and `1 − φ^e` onto `M` for every `e > 0` (Lang on
disks, its clause (e)). (b) `n` is invertible in `k_p`, so it is bijective on the geometric disk (its clause
(c)); if `n·w = x` with `x` returning, `n·φ^e(w) = x` for `φ^e` fixing `x`, so `φ^e(w) = w` and `w` returns,
hence lies over `L_p^g`. Status: T1 given the cited statements. (OAI26lib, SelmerFiltrations/Sound.lean:
deep_sound, deep_geo_bij.)

*Needs:* §§1.5 and 1.26; CrystalsAndSyntomicWindowsPartVI §1.1; CrystalsAndSyntomicWindowsPartVII §§1.1
and 2.3.

**Checks.**

- *`n` prime to `p` is needed in (b).* Multiplication by `p` maps `level(l)` into `level(2l)`
  (CrystalsAndSyntomicWindowsPartVII §2.2, clause (f)), so it is not onto a nonzero cell; for `𝔾_m`,
  `x ↦ x^p` sends `1 + u^l k_p[[u]]` into `1 + u^(pl) k_p[[u]]`.

### 4.19 Near zero and torsion-free kernels

(a) If `3·slack_v < j` at both ends, `deep_b(j)` is near zero.

(b) If `A_η(K)` is finitely generated, then for all large `j` the kernel of the `loc` of `deep_b(j)` on
`A(𝕋_p)` is torsion-free.

Route. (a) A point of the geometric group gives a point of `cell_(slack_v)(j) ⊂ level(j − slack_v)` over
`k_p[[u]]`, with `j − slack_v ≥ 1`, at the geometric series point; it reduces to `0` at `u = 0`. (b)
`A(𝕋_p) ≅ A_η(K)` (2.6) is finitely generated, so its torsion `T` is finite. The disks at the end `0` form a
complete, hence separated, filtration (CrystalsAndSyntomicWindowsPartVII §2.3, clause (c)), and a nonzero
`x` has nonzero image in `A(L_p)` at the end `0` (`ι_0` is injective and `A` separated), so `loc(x) ≠ 0` for
all large `j`; apply this to the finitely many nonzero elements of `T`. Status: T1. (OAI26lib,
SelmerFiltrations/Global.lean: deep_near, eventual_sep, eventual_deep_loc, deep_torsFree.)

*Needs:* §§1.1 and 2.6; CrystalsAndSyntomicWindowsPartVII §§1.1, 2.2 and 2.3.

**Checks.**

- *A constant family.* For `E₀ × 𝕋_3`, `A(𝕋_3) = E₀(𝔽_3)` is finite; a constant point `P ≠ 0` is not
  trivial modulo `u`, so it lies in no deep group of depth `j > 3·slack_v`, and `ker loc = 0`.

### 4.20 Killing at depth `C·m²`

Given the class of Néron models: for every prime `ℓ`, natural number `C > 0` and end `v`, for all large
`m`, `ℓ^⌊√m⌋` kills the `v`-component of every element of the `ℓ`-primary part of the `Q` of
`deep_b(C·m²)`.

Route. Let `c = slack_v` and `N₁ = [N(O_v) : level_v(1)]`, nonzero (4.14(a)). (i) Room: for all large `m`,
`3c < C·m²` and some `r` has `r + N₁ ≤ ⌊√m⌋` and `C·m² + c ≤ 2^r`. With `K₀ = (C + c)·2^(N₁+1)`,
`K₀·n⁴ ≤ 2^n` for all `n ≥ n₀`; for `m` large put `s₀ = ⌊√m⌋ ≥ n₀ + N₁` and `r = s₀ − N₁`; since
`m < (s₀ + 1)²` and `m ≥ 1`, `C·m² + c ≤ (C + c)·m² ≤ (C + c)(s₀ + 1)⁴ = K₀(s₀ + 1)⁴/2^(N₁+1) ≤ 2^r`.
(ii) For `z ∈ N(O_v)` (any point of `A(L_p)`, by 4.17(a)), `N₁·z ∈ level_v(1)`; multiplication by `p` maps
`level_v(l)` into `level_v(2l)` (`l > 0`, `p = 0` in `𝔽_p`), so
`p^r·N₁·z ∈ level_v(2^r) ⊂ level_v(j + c) ⊂ cell_c(j)` for `j = C·m²` (the gap and `3c < j`; both steps
CrystalsAndSyntomicWindowsPartVII §2.2, clause (f)). So `p^r·N₁` kills `A(L_p)` modulo the arithmetic
group. (iii) An `ℓ`-primary element killed by `p^r·N₁` is killed by `ℓ^(r + v_ℓ(N₁))` (for `ℓ ≠ p` by
`ℓ^(v_ℓ(N₁))`, for `ℓ = p` by `p^(r + v_p(N₁))`), and `r + v_ℓ(N₁) ≤ r + N₁ ≤ ⌊√m⌋`. Status: T1 given the
class of Néron models. (OAI26lib, SelmerFiltrations/SelmerFiltrations.lean: room, kill, killed_end;
SelmerFiltrations/Depth.lean.)

*Needs:* §§4.14 and 4.17; CrystalsAndSyntomicWindowsPartVII §2.2; Mathlib
`AddCommGroup.primaryComponent`.

**Checks.**

- *The killing lemma (iii).* For `ℓ = 2`, `p = 3`, `N₁ = 12`, `r = 5`: an element of order `4` in a
  `2`-primary group killed by `3^5·12` is killed by `2^(v_2(12)) = 4`, and `v_2(12) = 2 ≤ 12`.
- *`ℓ = p`.* For `ℓ = p = 2`, `N₁ = 3` and `r = 3`, an element of order `8` killed by `2³·3` is killed by
  `2^(r + v_2(3)) = 8` and by no smaller power of `2`: the bound `r + v_ℓ(N₁)` is attained.

### 4.21 The instance

(a) Given the class of Néron models, the depth package (4.13(b)) holds. It is proved in the collection's
Lean development by a closed term in the assembly file given the class of Néron models, whose own closed
term takes the class of the dual of AbelianDualityAndLifting §2.4 and the resolution statement (R₀)
(ResolutionInPositiveCharacteristic §8.1; DivisorClassesOnSurfacesOverFiniteFields §10.6).

(b) The depth package holds, and so do 4.17 and 4.20, with no hypothesis.

Route. (a) (eventual): for `j` larger than `3·slack_v` at both ends and than the bounds of 4.17(c) and
4.19(b): soundness 4.18(a), near zero 4.19(a), torsion-free kernel 4.19(b), finiteness and order 4.17(c),
bijectivity 4.18(b). (kills): the `ℓ`-primary part of `Q = ∏_v A(L_p)/(arithmetic group)` has
`ℓ`-primary components at both ends, killed by 4.20. (b) The class of Néron models enters 4.17, 4.20 and
(a) only through the clause (4) of NeronModelsAndHeights §2.2, clause (b), on points over discrete
valuation rings, which that section proves with no hypothesis; the Néron models themselves are part of
the family. Status: (a) T1 given the class of Néron models and 4.17–4.20; (b) T1. (OAI26lib,
SelmerFiltrations/SelmerFiltrations.lean: instPackageOfNeron; the assembly file: Depth.Package.functionBSD,
from Neron.functionBSD, which takes DualTheory.functionBSD and Resolution.Available.functionBSD.)

*Needs:* §§4.13, 4.17, 4.18, 4.19 and 4.20; NeronModelsAndHeights §2.2.

**Checks.**

- *(kills) needs no finite generation.* At depth `C·m²` the quotients `A(L_p)/(arithmetic group)` are
  killed by `p^r·N₁` whatever `A(𝕋_p)` is; finite generation enters only (eventual), through 4.19(b).

### 4.25 Deep conditions for every admissible slack

Let `γ = (γ_0, γ_∞)` be admissible slacks at the two ends and `deep_(b,γ)(j)` the condition of
CrystalsAndSyntomicWindowsPartVII §1.1, clause (h), with `γ_v` in place of `slack_v` (its §3.9). Then 4.16,
4.17(b), (c), 4.18, 4.19 and 4.20 hold with `γ_v` in place of `slack_v`, and the depth package holds for
`deep_(b,γ)`: for all large `j`, `Good` holds for `deep_(b,γ)(j)` when `A_η(K)` is finitely generated, and the
killing statement holds at depth `C·m²`.

Route. The routes of 4.16–4.21 use `slack_v` only through the gaps of both grids (4.14(d), the cut of
4.16, Frobenius descent and Lang on disks in 4.18, the sandwich in 4.20) and through inequalities
`3·slack_v < j` and `slack_v ≤ j`, which hold for all large `j` and for `j = C·m²` with `m` large, whatever
the admissible `γ`. Status: T1, written here.

*Needs:* §§4.16, 4.17, 4.18, 4.19, 4.20 and 4.21; CrystalsAndSyntomicWindowsPartVII §§1.1, 2.3 and 3.9.

**Checks.**

- *The order does not depend on the slack.* By 4.14(d) the index of `cell_γ(j)` is `vol_v(N)·#Q_v(j)` for
  every admissible `γ` with `3γ < j`; for the constant family of 4.13 it is `4·3^(j−1)` for every `γ`.

### Examples

- `E₀ : y² = x³ − x` over `𝔽_3`: `volume = 16/3`, `#Q = 16·3^(2j−2)`, `χ(N) = 1`.
- `𝔾_a` over `𝔽_p[[u]]` with the grid `e = u⁻¹`: cells of index `p^(j+1)` for `j ≥ 4`.
- The two charts of `ℙ¹_κ` and the cut of the structure sheaf through its constant terms.

### Dependencies

4.13 needs 1.1, CrystalsAndSyntomicWindowsPartVI §1.1 (clause (g)), CrystalsAndSyntomicWindowsPartVII §1.1
(clause (h)), CrystalsAndSyntomicWindows §2.3 (clause (g)) and NeronModelsAndHeights §3.4 (clause (c)).
4.14 needs DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (clause (c)),
CrystalsAndSyntomicWindowsPartVII §§1.1 (clauses (e), (f)) and 2.2 (clauses (b), (c), (e), (f)) and
AbelianDualityAndLifting §1.1 (clause (g)), and the section (A3) that NeronModelsAndHeights adds to
NeronModelsAndSemistableAbelianVarieties Layer 1. 4.15 needs NeronModelsAndHeights §3.4 (clause (c)) and
SchemeAndStackFoundations §2.6. 4.16 needs 1.26, 4.15, CrystalsAndSyntomicWindowsPartVII §§1.1
(clauses (a), (f), (g)) and 2.2 (clauses (e), (f)), AbelianDualityAndLifting §1.1 (clause (g)),
NeronModelsAndHeights §3.4 (clauses (b), (c)) and CrystalsAndSyntomicWindows §2.3 (clause (g)). 4.17 needs
1.26, 4.14, 4.16,
NeronModelsAndHeights §§2.2 (clause (b)) and 3.4 (clause (c)) and CrystalsAndSyntomicWindowsPartVII §1.1
(clauses (c), (g)). 4.18 needs 1.5, 1.26, CrystalsAndSyntomicWindowsPartVI §1.1 (clause (g)) and
CrystalsAndSyntomicWindowsPartVII §§1.1 and 2.3 (clauses (b)–(e)). 4.19 needs 1.1, 2.6 and
CrystalsAndSyntomicWindowsPartVII §§1.1, 2.2 (clause (f)) and 2.3 (clause (c)). 4.20 needs 4.14, 4.17 and
CrystalsAndSyntomicWindowsPartVII §2.2 (clause (f)). 4.21 needs 4.13 and 4.17–4.20, and NeronModelsAndHeights
§2.2 (clause (b)). 4.25 needs 4.16–4.21 and CrystalsAndSyntomicWindowsPartVII §§1.1, 2.3 and 3.9.

## Downstream consumers

- FunctionFieldLeadingTermsPartIII uses the package and the class of the arithmetic package (3.9(a),
  (b)) with its instance (3.12), and good depths and the depth package (4.13(a), (b)) with its instance
  (4.21): its input over the torus takes the arithmetic package at every prime, the killing bound at a
  depth `H·m²` and the bijectivity of `ℓ ≠ p` on the geometric local groups. The general forms 3.12(b),
  4.21(b) and 4.25 make that input independent of class arguments and of the choice of slack.
- FunctionFieldLeadingTermsPartIV names the closed terms of the height calibration class (2.7), of the
  arithmetic package (3.12) and of the depth package (4.21) among the classes of its assembly, as
  provenance.
- Through FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV the family reaches the
  finiteness of `Ш` and the leading-coefficient formula that DivisorClassesOnSurfacesOverFiniteFields
  states given named inputs.

## Provenance: the formal library and the manuscript

The statements of Layers 1–4 restate, in their own words and on the objects of the Conventions,
declarations of the formal library OAI26lib, folder `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`; each
section names its files and declarations. The classes of this part are closed in the library's assembly
file: HeightCalibration.functionBSD from NeronIdentity.functionBSD and RigidTheory.functionBSD;
Sel.Arithmetic.functionBSD from HeightCalibration.functionBSD, ShaOpen.functionBSD, HS.functionBSD,
RigidTheory.functionBSD and Flat.Theory.functionBSD; Depth.Package.functionBSD from Neron.functionBSD,
which takes DualTheory.functionBSD and Resolution.Available.functionBSD, the library's resolution
statement (R₀); ShaOpen.functionBSD takes Resolution.Available.functionBSD among its arguments;
RigidTheory.functionBSD takes no class argument. Sections 1.23, 2.24, 3.10(b), 3.12(b), 4.21(b) and 4.25
are written here and have no counterpart in the formal library.

The manuscript *The Tate conjecture for divisors in positive characteristic* (OAI26TCD) computes the
right side of its leading-term formula (1.1) (§1.2, p. 2) through Weil-étale groups (Definition 13.6,
p. 65: the cohomology of the infinite cyclic group generated by Frobenius acting on geometric étale
cohomology, for the Néron model of `A` and for the open subgroup of fibrewise identity components of
the Néron model of the dual, with differential the cup product with the character sending arithmetic
Frobenius to `1`), Lemma 13.7 (p. 65, whose proof has the exact sequence
`0 → (H^(i−1))_γ → W^i → (H^i)^γ → 0`), the trace and Lang–Néron group (Definition 13.3, p. 63) and the
Frobenius polynomials of the trace and of the divisible subgroup (Definition 13.5, p. 64). Against this
part:

- (i) frames take any pair of complexes, their cup lives on the arithmetic complex, needs goodness and
  works modulo each `n`, with no integral statement; the manuscript has Weil-étale groups with an
  integral differential;
- (ii) this part uses the geometric Frobenius and local conditions at the two ends of the torus over
  `𝔽_p`; the manuscript uses the arithmetic Frobenius `γ` and Néron models over the whole curve;
- (iii) heights here are `ℚ`-valued with weights `log_p q_v` and are sums of local orders at the two ends
  (2.7, 2.8, 2.24); the manuscript weights by `log q_v` (§1.2, p. 2) and, in the proof of Lemma 13.7
  (p. 65), reads the height as `log q` times the degree of the pull-back of the extended Poincaré
  biextension along a pair of sections over the whole curve, a sum of local contributions with weights
  `deg v`; FunctionFieldLeadingTermsPartIV restores the factor `(log p)^r`;
- (iv) for the package (3.9), the same proof (p. 65) states that the torsion of `W¹` is the étale `H¹` of
  the model over the curve, that the image of the connected model in the full one is the group of locally
  trivial classes (over the whole curve; 3.10 and the section this part adds to
  NeronModelsAndSemistableAbelianVarieties have the form over an open), and that the biextension pairs
  `W¹` of one model with `W⁰` of the other through the degree pairing on the image of the differential; it
  imposes no subgroups of local points at chosen places, and its duality is integral (`W¹` modulo torsion
  embeds in an integral dual, p. 65; integral duality, p. 66), with no statement modulo `n` and no map onto
  characters with a divisible kernel; a duality modulo `m` with compact supports over the open of good
  reduction is its §13.2.1 (p. 64);
- (v) §§13.1–13.4.1 of the manuscript (pp. 62–70) have no counterpart of the reading of the height at
  two ends, of the deep local conditions or of their indices and killing bounds; the power of `q` there
  comes from the arithmetic calculation the proof of Lemma 13.7 cites (p. 66) and from deformations of
  torsors under the Néron model with curves in formal groups (§13.3, pp. 67–69).

## Scope and ownership

This roadmap owns, above: points near zero (1.1); the low-degree sequence of a condition (1.2); maps
and exact triples of conditions with the boundary and cup-against-boundary identities (1.3); the tensor
description of `G_p^g` and `L_p^g`, the named statement (HS) and the goodness of compact frames on the
torus (1.4); the coinvariants lemma, Lang for units of power series and the soundness of the unit
condition (1.5); the goodness of étale frames over a finite field on Godement cochains (1.23); the
family over the torus window (1.26), the case of the torus window of the families over a window of any
base, which belong in TransferToTheTorus Layer 1; rational points of a family (2.6); height calibrations,
their class and its proof (2.7, 2.24); bands, strips and local lifts (2.8); the arithmetic package, its
class, `Ш` from the frame, the assembler and the instance (3.9–3.12); good depths and the depth package,
indices of congruence cells, counting with a cut, the Euler characteristic of the Lie bundle from
windows of coefficients, volumes, soundness, near zero,
torsion-free kernels, killing and the instance (4.13–4.21), for every admissible slack (4.25). It adds
one section to NeronModelsAndSemistableAbelianVarieties, at the end of its Layer 6 (Exact supplier
contracts below).

It leaves to named roadmaps:

- CrystalsAndSyntomicWindowsPartVI: frames, good frames, cup products, maps and short exact sequences
  of frames, point frames, banks, cospans and pockets, conditions and sound conditions, the frame of a
  condition, the compact frame, end classes, `endPair`, `Q(D)`, `loc` and the low-degree lemma (§§0.8,
  1.1);
- FunctionFieldLeadingTerms: fibres and products of frames and the wide map of a condition (§§5.17,
  5.18);
- CrystalsAndSyntomicWindowsPartVII: the completed local fields at the ends, matching, grids, gaps,
  congruence cells, the ends of a family, the slack, disks and the deep condition (§1.1); complete
  filtrations, congruence subgroups, smooth lifting, base change of tangent modules, levels, lattices and
  the sandwich (§2.2); fixed and returning points, disks, Frobenius descent and Lang on disks (§2.3); and
  deep conditions for every admissible slack (§3.9);
- CrystalsAndSyntomicWindows: `k_p`, `φ`, `L_p^g` and returning elements (§1.1), tangent bases (§2.3);
- AbelianDualityOnTori: the unit condition and the Picard group of a principal ideal domain (§1.5),
  characters and `Splits` (§2.6), extensions and their pockets (§2.8), the top class (§2.14), and
  extensions at a point, traces, calibration and the duality class (§3.9); AbelianDualityOnToriPartII:
  the duality class (§§3.9, 3.12);
- AbelianDualityAndLifting: commutative groups over a base and tangent modules (§1.1), biextensions, their
  classes and row extensions (§3.6), and (Rig) as a named statement;
- NeronModelsAndHeights: the line, its torus window and ends (§1.1), Néron models (§2.2), identity models
  (§2.3), the Lie bundle, `χ`, local volumes and volumes (§3.4); NeronModelsAndHeightsPartII: heights (§3.3)
  and the pairing by local orders on identity components that it adds to
  HeightsRationalPointsAndObstructions Layer 1;
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII: bases and points over finite local rings (§1.1), the
  sheaf of points and `Ш` (§1.2), `Ш` over windows (§2.3), and the sections it adds to
  GaloisActionOnEtaleCohomology Layer 2 (the Frobenius fibre sequence over a finite field), to
  NeronModelsAndSemistableAbelianVarieties Layer 6 (localization over a Dedekind scheme of finite type
  over `ℤ`) and to SchemeAndStackFoundations Layer 2 (henselian local cohomology, torsion above the
  non-torsion locus); RankGapsOnThickCrosses: the section on Godement cochains on the small étale site it
  adds to SchemeAndStackFoundations Layer 2;
- NeronModelsAndSemistableAbelianVarieties: abelian schemes are Néron models (§1.8);
  ReductiveGroupsPartII: Lang's theorem (§RG2.3.7); AbelianSchemesAndArithmeticModuli: (Rig) over every
  base (§A0.3);
- FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV: the use of the two packages.

Comparisons, used by no route: SelmerIwasawaCohomology §2.21 and ArithmeticGaloisDuality §D7.7 (Selmer
complexes as mapping fibres over number fields, the shape of 1.2); GrossZagierAndArithmeticHeights §1.1
(the Poincaré height pairing over number fields); HeightsRationalPointsAndObstructions §§0.10 and 1.11
(polarized function fields and the function-field height kernel); NeronModelsAndSemistableAbelianVarieties
§6.4b (connected Néron localization over number rings, beside the section this roadmap adds).

Already in the library, and not restated: Lang's theorem for invertible matrices over `k⟦X⟧` (Tau Ceti
`PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq`), whose `1 × 1` case 1.5(b) reads for units; and
the Mayer–Vietoris sequence of a sheaf of modules on a scheme with the vanishing of quasi-coherent
cohomology on affine opens (Tau Ceti, named in the contracts below), which 4.15(b) applies.

## Exact supplier contracts

### From Mathlib

`LaurentPolynomial`, `LaurentSeries`, `PowerSeries`, `AlgebraicClosure`, `AddCircle` (Conventions, 1.4);
`CategoryTheory.Sheaf.H`, `AlgebraicGeometry.Scheme.smallEtaleTopology` (1.2, 1.23);
`IsAlgClosed.exists_root`, `IsAlgClosed.exists_pow_nat_eq` (1.5(b)); `AddSubgroup.index` (4.14);
`CategoryTheory.ShortComplex.SnakeInput` (4.15(a)); `CategoryTheory.GrothendieckTopology.MayerVietorisSquare.sequence_exact`
and `Opens.mayerVietorisSquare` (4.15(b), through Tau Ceti); `AddCommGroup.primaryComponent` (4.13, 4.20).

### From Tau Ceti

- `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq` (RingTheory/PowerSeries/Matrix/Frobenius.lean):
  for an algebraically closed field of characteristic `p` and `σ` the `p^f`-power map, `f ≠ 0`, every
  invertible matrix `A` over `k⟦X⟧` has an invertible `B` with `A·σ(B) = B` (1.5(b)).
- `TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact`
  (AlgebraicGeometry/Cohomology/MayerVietoris.lean), `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen`
  (same file), the instance `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`
  (AlgebraicGeometry/Cohomology/Affine.lean), `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` and
  `AlgebraicGeometry.Scheme.Modules.eulerCharBelow` (AlgebraicGeometry/Cohomology/EulerCharacteristic.lean):
  the Mayer–Vietoris sequence, vanishing above degree `1` for two affine opens with affine intersection,
  vanishing on affine schemes, and the truncated Euler characteristic over a field (4.15(b)).

### From TauCetiRoadmap.FunctionFieldLeadingTerms

§5.17, clause (b) (fibres of maps of good frames, shifts and products of good frames are good) and §5.18,
clauses (b)–(d) (the wide map of a condition, the goodness of the frame of a sound condition when the
compact frame is good, and the bijectivity of the wide map on `Hⁱ` for `i ≥ 2`); for 1.2, 1.3, 1.4, 1.23,
3.11 and 3.12.

### From TauCetiRoadmap.CrystalsAndSyntomicWindows

§1.1, clause (a) (`k_p`, `a`, `φ`, `L_p^g` and returning elements), for the Conventions and 1.4; §2.3, clause
(g) (tangent bases), for Layer 4.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVI

§0.8 (fibres with their sign, frames, goodness as unique divisibility) and §1.1, clauses (a)–(j) (frames,
cup, maps and short exact sequences of frames with the two cases of goodness and the sign-free commutation
of cup with connecting maps, point frames, banks, cospans and pockets, the pocket of a group, conditions
and sound conditions, the frame of a condition, the compact frame, end classes, `Q(D)`, `loc`, and the
low-degree lemma with its boundary clause and its form for cospans); for Layers 1–4.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVII

§1.1, clauses (a), (c)–(h) (charts, the completed local fields at the ends, joint families, matching,
grids and congruence cells, the ends of a family with `along_v`, `slack_v` and disks, and the deep
condition); §2.2, clauses (b), (c), (e), (f) (congruence subgroups, smooth lifting, base change of tangent
modules, levels, lattices, the sandwich and `n·level(l) ≤ level(2l)` for `n = 0` in the residue field);
§2.3, clauses (a)–(e) (fixed and returning points, disks, Frobenius descent and Lang on disks); §3.9 (deep
conditions for every admissible slack); for 1.1, 1.5, 3.10 and Layer 4.

### From TauCetiRoadmap.AbelianDualityOnTori

§1.5, clauses (a)–(c) (orders at the ends, the unit condition, principal ideal domains and their trivial
Picard groups); §2.6, clause (b) (`Splits`); §2.8, clauses (a) and (c) (extensions and their pockets,
`endPair` of global points); §2.14 (the top class); §3.9, clauses (a)–(e) (extensions at a point, traces,
calibration, compatible pairings, duality and the duality class); for 1.2, 1.3, 1.5, 2.7, 2.8, 2.24, 3.9,
3.11 and 3.12.

### From TauCetiRoadmap.AbelianDualityOnToriPartII

§3.9 (the duality class, given fourteen named classes) and §3.12, clause (b) (the duality class given the
top class and (RE)); for 3.12.

### From TauCetiRoadmap.AbelianDualityAndLifting

§1.1, clauses (a), (b) and (g) (commutative groups over a base, their points and tangent modules, with
its Addition 8 for sections of the pull-back of the Lie bundle; projective abelian schemes and dual pairs,
for 1.26); §3.6, clauses (a)–(d) (biextensions by `𝔾_m`, bends, classes, the existence of a biextension
with a given biadditive class on abelian schemes, row extensions and their lifting criterion); the named
statement (Rig) of its Conventions; for 1.26, 2.7, 2.24, 3.12, 4.14 and 4.16.

### From TauCetiRoadmap.NeronModelsAndHeights

§1.1, clauses (a) and (b) (the Laurent rings, the end maps, the line over `𝔽_p` with its torus window and
ends); §2.2, clauses (a) and (b) (Néron models over a base, the mapping property, the sections
isomorphism, and the four clauses of existence, quasi-projectivity given (R₀), good reduction on a dense
open, and points over discrete valuation rings); §2.3, clauses (b) and (c) (identity models and their
existence); §3.4, clauses (b) and (c) (the Lie bundle, `χ`, `vol_v` and `volume`); for the Conventions, 1.1,
1.26, 2.6, 2.24, 3.10 and Layer 4.

### From TauCetiRoadmap.NeronModelsAndHeightsPartII

§3.3, clause (b) (`IsHeight`: heights as absolute degrees on good models), for 2.7, 2.24 and 3.9; and the
section it adds to HeightsRationalPointsAndObstructions Layer 1, *The Néron–Tate pairing over a global
function field by Néron models*, its clauses (a) (the extension of the Poincaré class to the product of
the identity components, unique once rigidified) and (e) (the extension of the row at a point to the
identity component and the pairing by local orders), for 2.24.

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII

§1.1 (bases, places, windows, and finiteness of points over finite local rings), §1.2, clauses (a) and (c)
(the sheaf of points of a commutative group, its sections, stalks and pull-backs, and `Ш(A/K)`), §2.3
(torsion, windows and transfer: the class on `Ш` of 3.10, proved there); and the sections it adds: to
GaloisActionOnEtaleCohomology Layer 2, *The Frobenius fibre sequence over a finite field and rational
descent of Picard groups* (its clause (a), for 1.23); to NeronModelsAndSemistableAbelianVarieties Layer 6,
*The localization description over a Dedekind scheme of finite type over `ℤ`* (on the route of the section
this roadmap adds); and to SchemeAndStackFoundations Layer 2, *Cohomology of henselian local rings with
arbitrary coefficients* (on the same route) and *Torsion of cohomology above the non-torsion locus*
((RE), for 3.12(b)).

### From TauCetiRoadmap.RankGapsOnThickCrosses

The section it adds to SchemeAndStackFoundations Layer 2, *Godement cochains on the small étale site*
(resolution, acyclicity, cohomology and strict functoriality), for 1.2, 1.23 and 3.10.

### From TauCetiRoadmap.GaloisActionOnEtaleCohomology

Layer 2, through the section on the Frobenius fibre sequence over a finite field that
DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds there, for 1.23.

### From TauCetiRoadmap.SchemeAndStackFoundations

§2.6 (vanishing of quasi-coherent cohomology on affine schemes), for 4.15; §§0.14, 1.15 and 2.15 on the
route of the section this roadmap adds to NeronModelsAndSemistableAbelianVarieties; and the sections of
Layer 2 named under DivisorClassesOnSurfacesOverFiniteFieldsPartIII and RankGapsOnThickCrosses above.

### From TauCetiRoadmap.ReductiveGroupsPartII

§RG2.3.7 (Lang's theorem for smooth connected groups over a finite field and its form for pro-algebraic
groups), for 1.5 and on the route of the section this roadmap adds.

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A0.3, clause (1) ((Rig) over every base), for 3.12(b).

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuliPartII

§F5.1 (Lang surjectivity for an abelian variety over a finite field), on the route of the section this
roadmap adds.

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties

§1.8 (abelian schemes are Néron models), for 2.6; the section (A3) that NeronModelsAndHeights adds at the
end of Layer 1 (the Lie bundle of a smooth group scheme is finite locally free and commutes with base
change), for 4.14; §§1.10, 2.1 and 6.4b, on the route of the section this roadmap adds. This roadmap adds one section at the end of Layer 6 (interfaces for modularity and
finiteness), after the section on the localization description over a Dedekind scheme of finite type over
`ℤ` that DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds there:

**Connected Néron localization over an open of a curve over a finite field.** Let `B` be a smooth
projective geometrically connected curve over a finite field with function field `K`, `U ⊂ B` a dense open,
`A` an abelian variety over `K`, `M` its Néron model over `U`, `G = M⁰` the open subgroup of fibrewise
identity components, `Φ_v` the component group of the fibre at a closed point `v` of `U`, and
`j : Spec K → U`; `H¹` is étale cohomology and `K_v` the completion at `v`. Then:

- (a) the image of `H¹(U, G) → H¹(K, A)` is `L_U(A)`, the group of classes trivial in `H¹(K_v, A)` for every
  closed point `v` of `U`;
- (b) the kernel of `H¹(U, G) → H¹(K, A)` is the cokernel of `A(K) → ⊕_v Φ_v(κ(v))`, so that
  `0 → G(U) → A(K) → ⊕_v Φ_v(κ(v)) → H¹(U, G) → L_U(A) → 0` is exact;
- (c) `Ш(A/K)` is the subgroup of `L_U(A)` of classes trivial in `H¹(K_v, A)` for every closed point
  `v ∉ U`;
- (d) if `A` extends to an abelian scheme over `U`, that abelian scheme is `M = G` (§1.8), every `Φ_v` is
  `0`, and `H¹(U, G) → H¹(K, A)` is injective and maps the classes trivial in `H¹(K_v, A)` for every
  `v ∉ U` bijectively onto `Ш(A/K)`.

Route. By the Néron mapping property `M ≅ j_*A` on the étale site of `U`. The localization description
over a Dedekind scheme of finite type over `ℤ` (the section DivisorClassesOnSurfacesOverFiniteFieldsPartIII
adds to this layer), applied to `U`, gives that `H¹(U, M) → H¹(K, A)` is injective and maps the classes
trivial at every `Spec κ(v)`, `v ∈ U`, bijectively onto `L_U(A)`; a class is trivial at `Spec κ(v)` if and
only if its restriction to `Spec O^h_v` is `0` (cohomology of henselian local rings with arbitrary
coefficients, the section DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds to SchemeAndStackFoundations
Layer 2). `H¹(O^h_v, G) = 0`: a `G`-torsor over the henselian `O^h_v` is an algebraic space
(SchemeAndStackFoundations §1.15), smooth over `O^h_v`; its closed fibre is a torsor under the smooth
connected `G_v` over the finite field `κ(v)` and has a rational point by Lang's theorem
(ReductiveGroupsPartII §RG2.3.7; AbelianSchemesAndArithmeticModuliPartII §F5.1 for an abelian variety),
and the point lifts (SchemeAndStackFoundations §0.14). The component sequence
`0 → G → M → ⊕_v (i_v)_*Φ_v → 0`, built over `U` as §6.4b builds it over a number ring (`G` is an open
subgroup scheme of `M`, §2.1, and the quotient is supported at the finitely many `v` with `Φ_v ≠ 0`), gives
the kernel of `H¹(U, G) → H¹(U, M)` as the cokernel of `M(U) = A(K) → ⊕_v Φ_v(κ(v))` and the exactness of
`H¹(U, G) → H¹(U, M) → ⊕_v H¹(κ(v), Φ_v)`; over `O^h_v`, with `H¹(O^h_v, G) = 0`, it gives that
`H¹(O^h_v, M) → H¹(κ(v), Φ_v)` is injective. So a class of `H¹(U, M)` is trivial at every `Spec κ(v)` if and
only if its image in `⊕_v H¹(κ(v), Φ_v)` is `0`, if and only if it comes from `H¹(U, G)`: (a) and (b). (c) is
the definition of `Ш`, the places of `K` being the closed points of `B`; (d) is (a)–(c) with every
`Φ_v = 0` (§1.10 for the restriction to `U`). The case `U = B` is Milne, *Arithmetic Duality Theorems*, III,
Proposition 9.2 (p. 295) with its proof (pp. 295–296); the open case follows II, Lemma 5.5 and (5.5.1)
(pp. 201–202); the local component calculation is I, Proposition 3.8 (p. 46). *Needs:* §§1.8, 1.10, 2.1 and
6.4b, and Layer 6 (its section on the localization description over a Dedekind scheme of finite type over
`ℤ`); ReductiveGroupsPartII §RG2.3.7; AbelianSchemesAndArithmeticModuliPartII §F5.1;
SchemeAndStackFoundations §§0.14 and 1.15, and SchemeAndStackFoundations Layer 2 (its section on cohomology
of henselian local rings with arbitrary coefficients). Checks: for `U = B`, `B = ℙ¹_k` and the constant `A = E₀ ⊗ K` of an elliptic
curve `E₀` over `k`, `M = E₀ × B`, every `Φ_v = 0` and `H¹(B, G) ≅ Ш(A/K) = 0`; for `A = 0`, every group is
`0`; and the identity component is needed in (b): with `M` in place of `G`, `H¹(U, M) → H¹(K, A)` is
injective (`M = j_*A`), so the cokernel of `A(K) → ⊕_v Φ_v(κ(v))` appears only for `G`; and the restriction
in (d) to classes trivial outside `U` is needed: for `K = 𝔽_3(T)`, `U = ℙ¹ ∖ {0, ∞}` and the constant
`A = E₀ ⊗ K` with `E₀ : y² = x³ − x`, the point `(0, 0)` spans a constant subgroup `H ≅ ℤ/2 ≅ μ₂`, and the
`H`-torsor `z² = T` over `U` pushed into `G = E₀ × U` is a class of `H¹(U, G)` whose image in `H¹(K_0, A)`,
`K_0 = 𝔽_3((T))` with ring of integers `O_0 = 𝔽_3[[T]]`, is not `0`: the Kummer class of `T` has odd
valuation, while the classes coming from `(E₀/H)(K_0) = (E₀/H)(O_0)` are unramified, `E₀ → E₀/H` being
finite étale; so the image of `H¹(U, G)` is `L_U(A)`, larger than `Ш(A/K) = 0`.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, github.com/openai/math,
  folder `lean/OAI`, commit 25d68c0 (2026). Machine-written, not refereed; read as text, nothing built.
  Files under `AlgebraicGeometry/FunctionFieldBSD`: Heights (NearZero, Rat, Mapping, CalibrationSpec,
  CalibrationProof), SelmerComplexes (Sequence, ConditionMap, Compact, Setup, Periodic, UnitLang,
  UnitSound, Fixed, Units, Calibration, Package, Arithmetic, Sha, Assembler, Proof), LaurentSeries (Tensor,
  Window), SelmerFiltrations (Package, Index, Depth, Grid, MVCut, ROT, ChartGlue, Chart, Euler, Volume,
  Sound, Global, SelmerFiltrations), EtaleCohomology/HS.lean, TateShafarevich/Spec.lean,
  GlobalFunctionFields/LineLocal.lean, Biextensions/Construct.lean, CompactSupportDuality/Pic.lean and
  Assembly/BirchSwinnertonDyer.lean.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math Release
  preprint, December 19, 2026 edition (not peer reviewed): §1.2 (p. 2), §13.1 (p. 62), Definition 13.3
  (p. 63), §13.2.1 and Definition 13.5 (p. 64), Definition 13.6, Lemma 13.7 and its proof (pp. 65–67),
  §13.3 (pp. 67–69), §13.4 (p. 69) and §13.4.1 (p. 70). Comparison and provenance only.
- [MilneADT] J. S. Milne, *Arithmetic Duality Theorems*, second edition, 2006: I, Proposition 3.8 (p. 46);
  II, Lemma 5.5 and (5.5.1) (pp. 201–202); III, Proposition 9.2 with its proof (pp. 295–296). For the
  section added to NeronModelsAndSemistableAbelianVarieties.
