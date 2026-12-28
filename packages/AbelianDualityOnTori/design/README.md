# Roadmap: abelian duality on tori, part I: coefficients on the torus, characters and splittings, the duality statement and the step away from the characteristic

**Summary.** The result this roadmap serves is the Birch–Swinnerton-Dyer theorem over global function
fields (finiteness of Ш and the order and leading coefficient of the `L`-function at `s = 1` for every
abelian variety over a global function field), which DivisorClassesOnSurfacesOverFiniteFields states given
named inputs. One of those inputs, that the formula follows once one primary part of Ш is finite, is to be
derived through the planned FunctionFieldLeadingTerms roadmaps, whose route takes a duality for abelian
schemes over the torus `U_p = Spec 𝔽_p[T, T⁻¹]`; the planned AbelianDualityOnToriPartII proves that duality
at the characteristic `p`. This part states the duality and proves what it needs away from `p`, with compact
supports through the two Laurent ends `𝔽_p((T))` at `0` and `∞`: the compact cohomology `HC^i(A)` of a
commutative group `A` over `U_p`, traces `HC³(𝔾_m) → ℚ/ℤ`, and the pairing of `HC²(A)` with `D(U_p)`
through extension boundaries.

The headline theorems are these.

- *The duality statement.* A trace `tr : HC³(𝔾_m) → ℚ/ℤ` is calibrated when
  `tr(cup_n(endPair(u))) = (ord_0(u_0) + ord_∞(u_∞))/n` for every `n ≥ 1` and every pair `u` of local
  units at the two ends. It satisfies duality when, for every biextension `B` by `𝔾_m` making commutative
  groups `A`, `D` over `U_p` a dual pair with `D(U_p)` finitely generated, `HC^i(A) = 0` for `i ≥ 3` and the
  pairing through extension boundaries maps `HC²(A)` onto `Hom(D(U_p), ℚ/ℤ)` with a kernel divisible within
  itself. The duality class asserts, for every prime `p` and every proof that the compact frame of `𝔾_m`
  is good, a calibrated trace satisfying duality; it is stated here and proved in the second part.
- *The calibrated trace.* For every prime `p` and every such proof, a calibrated trace exists, and every
  calibrated trace takes, for each `n ≥ 1`, the value `1/n` on a class killed by `n`.
- *The step away from the characteristic.* For such a trace, a dual pair as above and every prime `ℓ ≠ p`,
  the pairing satisfies the lock at `ℓ`, and if it is onto, no nonzero element of `HC^i(A)`, `i ≥ 3`, is
  killed by `ℓ`. With the assembly lemma (a pairing into the characters of a finitely generated group with
  the lock at every prime splits, in particular is onto), and since `HC^i(A)` is torsion for `i ≥ 2` under
  the torsion statement (RE) of the Conventions, duality reduces to the lock and the conditional test at `p`.
- *Compact supports.* If the local terms of a coefficient pocket `F` are the inverse images of a torsion
  global term `F_U`, then `H^i(C(F)) ≅ H^i_c(U_p, F_U)`; hence for lisse `F_U` killed by a prime `ℓ ≠ p` the
  groups `H^i(C(F))` are finite and vanish above `3`, `H³(C(μ_ℓ))` has order `ℓ`, and maps `F → μ_ℓ` are the
  characters of `H³(C(F))`.

CrystalsAndSyntomicWindowsPartVI supplies complexes, frames, cup products, pockets and `endPair`;
AbelianDualityAndLifting supplies dual pairs, biextensions, row extensions and the extension criteria;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII supplies the étale sheaf of a commutative group;
EtaleCohomologyFoundations and ArithmeticGaloisDuality supply compact-support cohomology and duality on
curves and receive four sections from this roadmap; SchemeAndStackFoundations supplies Hilbert 90, Gabber's
theorem and `𝔾_m` on curves.

Layer 1 below sets up the torus, its compact complex, the coefficients and the comparison with
compact-support cohomology; Layer 2 is the algebra of characters, splittings, torsion pockets and extensions,
with the proof of the top-degree statement; Layer 3 states the duality class, builds the pairing and the
calibrated trace, and proves the step away from the characteristic.

## Conventions

- **Schemes, sites and cohomology.** Schemes lie in universe `0`, where the torus and its ends live.
  Sheaves are abelian sheaves on Mathlib's small étale site `AlgebraicGeometry.Scheme.smallEtaleTopology`
  and `H^i(X, F)` is Mathlib's `CategoryTheory.Sheaf.H`, as in DivisorClassesOnSurfacesOverFiniteFieldsPartIII,
  Conventions. `𝔾_m` is Tau Ceti's `AlgebraicGeometry.Scheme.GmEtale`. For a commutative group `A` over a
  locally noetherian `S` and `s : X → S`, `A_s` is the sheaf of points of
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, whose stalk at a geometric point is the group of
  points of `A` over the strict localisation (its clause (a)); `A_id` is the sheaf of `A` on `S`. The
  formal library works on an étale site of its own with Godement cohomology and passes to Mathlib's
  site through a bridge; every statement here is made on Mathlib's site, so no bridge enters.
- **Groups over a base and dual pairs.** Commutative groups over a scheme `S` (commutative group objects
  over `S`, separated and of finite type), their homomorphisms and their `S`-points `A(S)` are those of
  AbelianDualityAndLifting, Conventions, used throughout its §1.1. A *dual pair* `(A, D, P)` over `U_p` is
  a dual pair of AbelianDualityAndLifting §1.1 (b) whose abelian schemes `A`, `D` are projective over
  `U_p`; these are the dual pairs of the formal library (AbelianDualityAndLifting §1.1 (a3), (b)).
  Biextensions by `𝔾_m`, their classes `[B]`, flips `B^t`, bends and row extensions are those of
  AbelianDualityAndLifting §3.6 (its opening paragraph and clauses (a), (b), (d)).
- **Characters.** `ℚ/ℤ` is Mathlib's `AddCircle (1 : ℚ)`, the target of `CharacterModule`. A *character*
  of an abelian group `Y` is an additive map `Y → ℚ/ℤ`, an element of `CharacterModule Y`. For `n ≥ 1`,
  `frac_n : ℤ/n → ℚ/ℤ` sends `z` to `z/n`; it is injective with image the elements killed by `n`.
- **Complexes and fibres.** Complexes are cochain complexes of abelian groups. The fibre of
  `f : X → Y` has terms `X^i ⊕ Y^(i−1)` and differential `d(x, y) = (dx, f(x) − dy)`; the connecting
  map `H^i(Y) → H^(i+1)(fibre f)` is induced by `y ↦ (0, −y)` (CrystalsAndSyntomicWindowsPartVI §1.1,
  opening paragraph). `X/n` is the fibre of `n·id_X`. Every connecting map below uses this convention.
- **The torus and its ends.** `p` is a prime, `G_p = 𝔽_p[T, T⁻¹]` (Mathlib `LaurentPolynomial`),
  `U_p = Spec G_p` and `L_p = 𝔽_p((T))` (Mathlib `LaurentSeries`). The ends are `v ∈ {0, ∞}` with
  `sgn(0) = 1` and `sgn(∞) = −1`; `ι_v : G_p → L_p` sends `T^i` to `T^(sgn(v)·i)`, and
  `tip_v = Spec ι_v : Spec L_p → U_p` (NeronModelsAndHeights §1.1 (a) for `ι_v`;
  CrystalsAndSyntomicWindowsPartVI §1.1 (f) for `tip_v`). `U_p` is the complement of `0` and `∞` in `ℙ¹`
  over `𝔽_p` (NeronModelsAndHeights §1.1 (b)); `L_p` is the completion of `𝔽_p(T)` at `0`,
  and through `1/T ↦ T` the completion at `∞`. `k` is an algebraic closure of `𝔽_p`, `G_k = k[T, T⁻¹]`,
  and `L_k` is the subfield of `k((T))` of the series fixed by some power of the coefficientwise
  Frobenius, which is `L_p ⊗ k`; the constant extensions `G_p → G_k`, `L_p → L_k`, the ends of `G_k`, and
  the geometric Frobenius `φ`, inverse of the coefficientwise `p`-th power, on `G_k` and `L_k` are those
  of CrystalsAndSyntomicWindows §1.1 (a). `ord_v` on `L_p^×` and on `L_k^×` is the order of a Laurent
  series. `GM_p` is `𝔾_m` over `U_p`.
- **Named statements.** The formal library takes several statements as class arguments. Here each is a
  named statement, and a section that uses one names it among its hypotheses; no section asserts one
  unless it proves it.
  - (RE): for every scheme `X` whose underlying space is noetherian of Krull dimension at most `d`, every
    abelian sheaf `F` on `X` and every `i > d`, `H^i(X, F)` is torsion. It is the case of
    SchemeAndStackFoundations' section on torsion of cohomology above the non-torsion locus in which
    no point has a closure of dimension above `d`; DivisorClassesOnSurfacesOverFiniteFieldsPartIII
    writes that section into SchemeAndStackFoundations Layer 2.
  - The tame class (1.3 (c)), the top class and the coinvariants class (1.4), the duality class (3.9 (e))
    and `(W_p)` (3.11 (b)) are defined below.
  - The isogeny class is the conjunction of the statements of AbelianDualityAndLifting §2.3, and the
    extension criteria are AbelianDualityAndLifting §3.6 (e), restated in 3.12. (Rig), the rigidity of
    functions on abelian schemes, is the statement of AbelianDualityAndLifting, Conventions, which that
    roadmap records as holding over every base (through AbelianSchemesAndArithmeticModuli §A0.3) and uses
    for the existence of bends.
- **Statuses.** *T1*: the route written is complete from Mathlib, the pinned Tau Ceti, the cited sections
  of other roadmaps, the sections this roadmap adds to its suppliers (each with its route) and earlier
  sections, and every side condition it uses is written out. "Proved in the collection's Lean
  development" is said only of a declaration of the formal library with a closed term; the provenance
  section below gives the locators.
- **Numbering.** Sections are numbered consecutively across the layers, with minor ids `1` to `14`:
  Layer 1 holds §§1.1–1.5 and §1.13, Layer 2 §§2.6–2.8 and §2.14, and Layer 3 §§3.9–3.12. Clause letters
  name the clauses of a section.

**Checks.**

- *Direction of the end maps.* `ι_∞(T + T⁻²) = T⁻¹ + T²` and `ι_0` is the identity on exponents. For the
  global unit `T`, `ord_0(ι_0 T) + ord_∞(ι_∞ T) = 1 + (−1) = 0`; with `ι_∞ = ι_0` the sum would be `2`,
  and the restriction of a global unit, whose `endPair` is `0` (2.8 (c)), would contradict calibration.
- *Geometric, not arithmetic, Frobenius.* For `p = 2` and `𝔽_8 = 𝔽_2(β)` with `β³ = β + 1`, the inverse
  of squaring sends `β` to `β⁴ = β² + β`, so `φ(βT) = (β² + β)T`, while the coefficientwise square gives
  `β²T`; both preserve `ord_0`.
- *Sign of the connecting map.* For `f = 0 : ℤ → ℤ` in degree `0`, the fibre has `H⁰ = ℤ` and
  `H¹ = ℤ·[(0, 1)]`, and the connecting map sends `1` to `[(0, −1)]`, that is `−1` in this basis; the
  convention with `y ↦ (0, y)` gives `+1`.
- *frac.* `frac_6(3) = 1/2 = frac_2(1)`, as 2.6 (a) states for `m = 3`, `n = 2`, `z = 1`.

## Layer 1: The torus, its coefficients and top compact cohomology

### 1.1 The torus, its ends and the compact complex

The objects of this section are owned elsewhere and recalled here, with the conventions above.

- (a) The torus `U_p`, its ends `tip_v`, the fields `L_p`, `L_k`, the rings `G_k` and the Frobenius `φ`
  are those of the Conventions (NeronModelsAndHeights §1.1 (a), (b); CrystalsAndSyntomicWindows §1.1 (a)).
- (b) Pockets on `(S; T_0, T_∞)`, their compact complexes `C(F)`, and the short exact sequences of compact
  complexes that short exact sequences of pockets give (hence long exact sequences in cohomology) are those
  of CrystalsAndSyntomicWindowsPartVI §1.1 (e), with the fibre convention above for every connecting map. A
  *coefficient pocket* `F` is a pocket on the étale sites
  of `U_p` and, at each end, of `Spec L_p`: a sheaf `F_U` on `U_p`, sheaves `F_v` on `Spec L_p` and arrows
  `res_v` from `F_U` to `F_v` over `tip_v` (pulling, 1.3 (a), asks that they be the arrows `tip_v`
  induces). Its geometric analogue uses `G_k` and `L_k`. `C(F)` is the fibre of restriction from the
  complex of `F_U` to the sum of the complexes of the `F_v`.
- (c) The pocket of a commutative group `A` over `U_p`, its geometric pocket, and the base and Frobenius
  arrows are those of CrystalsAndSyntomicWindowsPartVI §1.1 (f): the global term is `A_id`
  (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2) and the term at `v` is the sheaf of points of
  `A` on `Spec L_p` through `tip_v`, which is not the inverse image of `A_id`. Its compact frame is that of
  CrystalsAndSyntomicWindowsPartVI §1.1 (i). `HC^i(A) = H^i(C(pocket of A))`, and `HC^i(f)` is the map a
  homomorphism `f` induces.
- (d) Frames `(ar, geo, Φ, res)` with `Φ ∘ res = res`, the complex `W = fibre(1 − Φ)`, the map
  `hs = (res, 0) : ar → W`, and good frames, those for which `hs/n` is a quasi-isomorphism for every
  `n ≥ 1`, are those of CrystalsAndSyntomicWindowsPartVI §1.1 (a). `cup_n : H^i(ar) → H^(i+2)(ar)` is the
  cup of CrystalsAndSyntomicWindowsPartVI §1.1 (b); it is natural for maps of good frames and commutes
  with connecting maps, with no sign, for short exact sequences of frames with good ends
  (CrystalsAndSyntomicWindowsPartVI §1.1 (c)).
- (e) `endPair` is the map of end classes of CrystalsAndSyntomicWindowsPartVI §1.1 (i), which the formal
  library calls `endPair`: for points `x_v ∈ A(L_p)` at the two ends, `endPair(x) ∈ HC¹(A)` is the
  connecting map of the fibre applied to the class of `(x_0, x_∞)` in `H⁰` of the local terms; `endPair_k`
  is defined likewise over `G_k` and `L_k`.

*Comparison.* `C(F)` is the fibre of restriction to the local terms, as the finite compactly supported
complex `C_c(G_(F,S), M)` of ArithmeticGaloisDuality §R02.4.5 is for Galois cochains with coefficients
prime to the characteristic, and as compact support on an open curve is defined from the henselian local
fields at the missing points (Milne, *Arithmetic Duality Theorems*, II, §2, p. 166). For a coefficient
pocket that pulls with a torsion global term, §1.13 below identifies `C(F)` with the compact-support
cohomology `RΓ_c(U_p, F_U)` of EtaleCohomologyFoundations §F.2.5, the missing points being `0` and `∞` of
`ℙ¹` over `𝔽_p`; for `𝔾_m` and for `A` itself, which are not torsion, the fibre is the definition.

Status. T1: definitions recalled from their owners.

*Needs:* CrystalsAndSyntomicWindowsPartVI §1.1; CrystalsAndSyntomicWindows §1.1; NeronModelsAndHeights §1.1;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; Mathlib `LaurentPolynomial`, `LaurentSeries`.

**Checks.**

- *Global units and `endPair`.* For `A = 𝔾_m` and `x = (T, T⁻¹) = (ι_0 T, ι_∞ T)`, `x` is the restriction of
  the global unit `T`, so `endPair(x) = 0` (2.8 (c)). For `x = (T, T)` no global unit `y` has `ι_0 y = T` and
  `ι_∞ y = T`: the units of `G_p` are the `cT^i`, `c ∈ 𝔽_p^×`, and `ι_∞(cT^i) = cT^(−i)`.
- *The zero group.* For `A = 0` every term of the pocket is `0` and `HC^i(0) = 0` for every `i`.

### 1.2 Lisse sheaves

- (a) A sheaf of abelian groups on the étale site of a scheme `X` is *lisse* if its underlying sheaf of
  sets is finite locally constant: locally constant in the sense of EtaleCohomologyFoundations §F.0.1
  (Tau Ceti's `CategoryTheory.Sheaf.IsLocallyConstantIn` for the small étale site) with finite values.
  Prove that lisse is preserved by isomorphisms, by pull-back along every morphism, and along maps
  bijective on stalks.
- (b) *Specialization maps.* For geometric points `x`, `y` of `X`, a *specialization of `y` to `x`* is a
  choice, natural in `V`, of a lift of `y` to every étale `V → X` that carries a lift of `x`;
  equivalently, a morphism over `X` from `y` to the strict localisation of `X` at `x`. One exists when the
  image of `x` lies in the closure of the image of `y` (Stacks, Remark 59.75.3, Tag 0GJ5). Its
  *specialization map* from the stalk at `x` to the stalk at `y` sends the germ of a section at a lift of
  `x` to its germ at the corresponding lift of `y` (Stacks, Section 59.75, Tag 0GJ2). Prove: lisse sheaves
  have bijective specialization maps; and on a locally noetherian `X`, a sheaf with finite stalks whose
  specialization maps are all bijective is lisse; in a short exact sequence `0 → A → B → C → 0` with `A`
  and `C` lisse, `B` is lisse; if `f : A → B` is injective on stalks, `A → B → C` is exact on stalks and
  `B`, `C` are lisse, then `A` is lisse; so the kernel of a map of lisse sheaves is lisse.
- (c) *Lifting over strictly local schemes.* A local scheme `S` with closed point `s` is *strictly local*
  if every étale morphism to `S` with a point over `s` has a section through that point; the spectrum of
  a strictly henselian local ring (Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`) is strictly local. Let `S` at
  `s` and `T` at `t` be strictly local, `f : X → Y` proper and étale, `g : S → Y`, `u : T → S` and
  `v : T → X` with `f ∘ v = g ∘ u`. Prove: there is exactly one `a : S → X` with `f ∘ a = g` and
  `a ∘ u = v`; the lifts of `g` along `f` form a finite set; and if `f` is étale and surjective, `g` has a
  lift.
- (d) Prove: for a homomorphism `f` of commutative groups over a locally noetherian `S` whose morphism is
  étale and proper, and every morphism `X → S` with `X` locally noetherian, the kernel of `f` on the
  sheaves of points over `X` is lisse; and if multiplication by `n` on a commutative group `A` over `U_p`
  is étale, proper and surjective, `A` is tame for `n` (1.3 (b)).

Route. (a) Local constancy is local and stable under pull-back (EtaleCohomologyFoundations §F.0.1); a map
bijective on stalks is an isomorphism (Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`).
(b) Bijectivity on a lisse sheaf: where the sheaf is constant, a specialization map is the identity of its
value. The criterion is the section EtaleCohomologyFoundations §F.0.A3 that this roadmap adds (below),
applied to the underlying sheaf of sets. The extension and kernel clauses follow from the five lemma and
the four lemma on the squares formed by the specialization maps of the three sheaves (Mathlib
`AddMonoidHom.bijective_of_surjective_of_bijective_of_bijective_of_injective`,
`AddMonoidHom.injective_of_surjective_of_injective_of_injective`), finiteness of the stalks of the middle or
first term coming from the exact sequences of stalks. (c) The base change `X_S = X ×_Y S → S` is proper and
étale, hence finite étale (EtaleCohomologyFoundations §F.0.2). `v` and `u` give a point `z` of `X_S` over `t`;
`X_S → S` is closed, so `z` specializes to a point `z₀` of the closed fibre, and strict locality gives a
section `a` through `z₀`. A section of a separated étale morphism is an open and closed immersion, so `a(S)`
contains every generization of `z₀`, among them `z`; the connected `T` then maps into `a(S) ≅ S`, which gives
`a ∘ u = v`. Two sections whose images meet are equal, their equalizer being open and closed in the
connected `S`; this gives uniqueness, and the lifts correspond to some of the finitely many points of the
closed fibre. For `f` étale and surjective, the closed fibre has a point, rational because the residue
field of `s` is separably closed, and strict locality gives the section. (d) The kernel of `f` is a finite étale group over `S`, and its sheaf of points over `X`
is the kernel of `f` on the sheaves of points; its stalks are the points over strict localisations
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (a)), finite by (c), and its specialization maps
are bijective by the uniqueness in (c), so (b) applies. For `A` over `U_p`, (c) gives that `n` is onto on
the points over every strict localisation (the surjective field of tameness), the lisse field is the
first part of (d), and the bijective field is the uniqueness in (c) applied to the finite étale `A[n]`.

Status. T1 with the addition §F.0.A3. EtaleHomotopyTypes, in its section 3.8a, asks EtaleCohomologyFoundations
for the same criterion for constructible sheaves of sets; constructible sheaves of sets on a noetherian
scheme have finite stalks, so §F.0.A3 answers that half of its request.

*Needs:* EtaleCohomologyFoundations §§F.0.1 and F.0.2; EtaleCohomologyFoundations Layer EC.2 (its section
on the specialization criterion for finite locally constant sheaves, which this roadmap adds);
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; Tau Ceti `CategoryTheory.Sheaf.IsLocallyConstantIn`,
`TauCeti.IsStrictlyHenselianLocalRing`; Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`,
`AddMonoidHom.bijective_of_surjective_of_bijective_of_bijective_of_injective`,
`AddMonoidHom.injective_of_surjective_of_injective_of_injective`.

**Checks.**

- *A constant sheaf.* On every `X`, the constant sheaf `ℤ/ℓ` has all specialization maps the identity of
  `ℤ/ℓ` and is lisse.
- *Extension by zero is not lisse.* For `j : 𝔾_m → 𝔸¹` over a field and `Λ = ℤ/2`, `j_!Λ` has finite stalks
  (`0` at the origin, `ℤ/2` elsewhere), and the specialization map from the stalk at the origin to the
  stalk at the generic point is `0 → ℤ/2`, not bijective; `j_!Λ` is not lisse, as (b) requires.
- *Kernels.* Multiplication by `ℓ` on the constant `ℤ/ℓ²` has kernel the constant `ℤ/ℓ`, lisse.
- *Properness is needed in (c).* For `S` the spectrum of a strictly henselian discrete valuation ring `R`,
  `X = Spec Frac(R) → Y = S` the open immersion of the generic point (étale, not proper), `g = id`, `T` a
  geometric point over the generic point and `v` its inclusion, no `a : S → X` has `f ∘ a = id`, since `X`
  misses the closed point.
- *Finiteness in (c).* For `S = T = Spec k` with `k` separably closed, `Y = S` and `X = S ⊔ S`, the lifts of
  `g = id` are the two inclusions, a finite set of two elements.
- *Multiplication by `p` on `𝔾_m`.* Over `U_p` the map `x ↦ x^p` has derivative `p·x^(p−1) = 0` and is not
  étale, so (d) does not apply to `𝔾_m` and `n = p`; 1.3 shows that `𝔾_m` is indeed not tame for `p`.

### 1.3 Pulling and tame coefficients

- (a) A coefficient pocket `F` *pulls* if each `res_v` identifies `F_v` with the inverse image of `F_U`
  along `tip_v`: the arrow is the one `tip_v` induces and each of its stalk maps is bijective.
- (b) For a commutative group `A` over `U_p` and `n ∈ ℕ`, `A` is *tame for `n`* if (surjective) for every
  scheme `X`, every `s : X → U_p` and every geometric point `x` of `X`, multiplication by `n` on the stalk
  of `A_s` at `x` is onto; (lisse) the kernel of `n` on `A_id` is lisse (1.2 (a)); and (bijective) for every
  morphism `f : Y → X` over `U_p` and every geometric point `y` of `Y`, the pull-back map from the stalk of
  `A_s` at `f(y)` to the stalk of `A_(s∘f)` at `y` is a bijection between the subsets killed by `n`.
- (c) The *tame class* is the statement: for every prime `p`, every `n` prime to `p` and every abelian
  variety `A` over `U_p` in the formal library's sense (a projective abelian scheme,
  AbelianDualityAndLifting §1.1 (a3)), `A` is tame for `n`; and `𝔾_m` over `U_p` is tame for every `n`
  prime to `p`.
- (d) Prove the tame class. The formal library closes it with no class argument.
- (e) Prove, more generally, that for every prime `p` and every `n` prime to `p`, every abelian scheme over
  `U_p` (Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianScheme`, projective or not) is tame for `n`; the
  abelian scheme case of (d) follows.

Route. (d), (e) By 1.2 (d) it is enough that multiplication by `n` is finite étale and surjective.
For an abelian scheme of relative dimension `g`, `[n]` is finite locally free of rank `n^(2g)` and étale
where `n` is invertible (AbelianSchemesAndArithmeticModuli §A3.2), and `n` is a unit on `U_p`; a finite
locally free morphism of positive rank is surjective. For `𝔾_m`, the `n`-th power map is finite free of rank
`n`, with basis `1, x, …, x^(n−1)` over the coordinate ring, and étale where `n` is invertible, since
`x^n − c` has derivative `n·x^(n−1)`, a unit.

Status. T1; the formal library closes the tame class with no class argument (provenance below).

*Needs:* §1.2; AbelianSchemesAndArithmeticModuli §A3.2; AbelianDualityAndLifting §1.1; Tau Ceti
`TauCeti.AlgebraicGeometry.AbelianScheme`.

**Checks.**

- *`𝔾_m` is not tame for `p`.* At a geometric point over the generic point of `U_p`, the stalk of `𝔾_m` is
  the unit group of a separable closure of `𝔽_p(T)`, which does not contain `T^(1/p)`; so `T` is not a
  `p`-th power there and (surjective) fails for `n = p`.
- *`n = 1`.* Every commutative group is tame for `1`: multiplication by `1` is onto, its kernel is `0`, and
  the subsets killed by `1` are `{0}`.
- *`n = 0` is excluded.* `0` is not prime to `p`; and `𝔾_m` is not tame for `0`, since multiplication by
  `0` on a nonzero stalk is not onto.
- *`n = ℓ ≠ p` for `𝔾_m`.* The kernel `μ_ℓ` is lisse: over `U_p[ζ_ℓ]`, finite étale over `U_p`, it is the
  constant `ℤ/ℓ`.

### 1.4 Top compact cohomology

- (a) For primes `ℓ ≠ p`, `μ_ℓ` is the kernel of `ℓ` on `𝔾_m` over `U_p`. *Top(p, ℓ)* is the statement:
  (i) `H²` of the kernel of `ℓ` on `𝔾_m` over the geometric torus `Spec G_k` is `0`; and for coefficient
  pockets `F`, `M` that pull, with `F_U` lisse and killed by `ℓ` and `M_U = μ_ℓ`: (ii) `H^i(C(F)) = 0`
  for `i > 3`; (iii) every `H^i(C(F))` is finite; (iv) `H³(C(M))` has `ℓ` elements; (v) the map
  `Hom(F, M) → Hom(H³(C(F)), H³(C(M)))`, `f ↦ H³(C(f))`, from maps of pockets, is bijective.
- (b) The *top class* is the statement that Top(p, ℓ) holds for all primes `p` and `ℓ ≠ p`.
- (c) *The coinvariants class.* For a sheaf `A` on the étale site of `U_p`, let `A_k` be the pocket on the
  étale sites of `Spec G_k` and, at each end, of `Spec k((T))` (all Laurent series over `k`, reached through
  `ι_v` over `k`; not `L_k`) whose three terms are the inverse images of `A`. A map `f` of such sheaves
  gives a map `f_k` of pockets, and the geometric Frobenius of `k`, acting on the coefficients of `G_k` and
  of `k((T))`, gives `Φ : C(A_k) → C(A_k)`. The coinvariants class is the statement: for every prime `p`
  and every prime `ℓ ≠ p` there are additive maps `q_F : H²(C((F_U)_k)) → H³(C(F))`, one for each
  coefficient pocket `F` over `U_p` that pulls with `F_U` lisse and every stalk of `F_U` killed by `ℓ`,
  such that for these `F`: (1) every `H^i(C(F))` is finite; (2) `H^i(C(F)) = 0` for `i > 3`; (3) `q_F` is
  onto; (4) the kernel of `q_F` is the image of `1 − H²(Φ)`; (5) `q_M ∘ H²(C((f_U)_k)) = H³(C(f)) ∘ q_F` for
  every map `f : F → M` of two such pockets. So `H³(C(F))` is the group of Frobenius coinvariants of
  `H²(C((F_U)_k))`, naturally in `F`.

*Where these statements are known.* Under the identification of §1.13 (and its analogue over `k` with the
complete fields `k((T))`, `k((1/T))`), (1)–(2) of the coinvariants class and fields (ii)–(iii) of Top are
the finiteness and vanishing of the section ArithmeticGaloisDuality §R02.4.9 that this roadmap adds
(supplier contracts below), and (3)–(5) are its isomorphism `H³_c(U, F) ≅ H²_c(U_k̄, F)_φ`, natural in `F`. Field (i) is
its last clause for `F = μ_ℓ`, (iv) the order of `H³_c(U, μ_ℓ)`, and (v) its duality with `M = μ_ℓ`.
GaloisActionOnEtaleCohomology §2.5 states the Hochschild–Serre spectral sequence over a field and
ArithmeticGaloisDuality §R02.2.1 that of a closed normal subgroup of a profinite group; the fibre of
`1 − φ` over a finite field is the first clause of GaloisActionOnEtaleCohomology Layer 2 (its section on
the Frobenius fibre sequence over a finite field, which DivisorClassesOnSurfacesOverFiniteFieldsPartIII
adds). The formal library derives the coinvariants class from its Hochschild–Serre class, its class of
local base change and its class of bounds, with `q_F` the connecting map of the fibre of `1 − Φ` followed
by the inverse of `H³(hs)` (1.1 (d)) for the good frame with terms `C(F)` and `C((F_U)_k)`; its term for the
top class takes the coinvariants class as a class argument. §2.14 proves the top class.

Status. T1: definitions. The top class and the coinvariants class are closed in the collection's Lean
development from the class arguments the provenance section lists; §§3.11 and 3.12 apply the top class, and
§2.14 proves it.

*Needs:* §§1.1 and 1.3.

**Checks.**

- *Field (i) needs the affine curve.* For the proper `ℙ¹` over `k`, `H²(ℙ¹_k, μ_ℓ) ≅ ℤ/ℓ ≠ 0`; for the affine
  `Spec G_k` it is `0` (§2.14).
- *Field (iv) against a plausible misreading.* `H³(C(M))` for `M_U = μ_ℓ` has `ℓ` elements, while for the
  constant `F_U = ℤ/ℓ` the group `H³(C(F))` has `gcd(ℓ, p − 1)` elements (§2.14, Checks): the field fixes
  the twist of the target.

### 1.5 Units and Pic of a principal ideal domain

- (a) `ord_v : 𝔾_m(L_p) → ℤ` and `ord_v : 𝔾_m(L_k) → ℤ` are additive, unchanged by the constant extension
  and by `φ`, and onto (`T^i` has order `i`). The unit condition on `𝔾_m` takes at each end the kernel of
  `ord_v`, arithmetic and geometric.
- (b) For a field `K`, `K[T, T⁻¹]` is a principal ideal domain (CrystalsAndSyntomicWindows §1.1 (b), Tau Ceti
  `LaurentPolynomial.instIsPrincipalIdealRing`), hence of Krull dimension at most one.
- (c) For a principal ideal domain `R`, the group of line bundle classes on `Spec R` is trivial, and for
  every commutative ring `K` with `Spec K` locally noetherian and every morphism `Spec R → Spec K`, `H¹`
  on `Spec R` of the sheaf of points of `𝔾_m` over `K` (the Conventions), which is `𝔾_m` of `Spec R`, is
  `0`.

Route. (a) The order of a Laurent series is additive and onto; the constant extension and `φ` act on
coefficients and do not change which coefficients vanish. (b) Tau Ceti `LaurentPolynomial.instIsPrincipalIdealRing`;
a principal ideal domain has dimension at most one, its nonzero primes being maximal. (c) A principal
ideal domain is a GCD domain, so `CommRing.Pic R` is trivial (Mathlib's instance for GCD domains in
RingTheory/PicardGroup.lean); line bundle classes on `Spec R` are `CommRing.Pic R` by Tau Ceti
`TauCeti.AlgebraicGeometry.LineBundleClass.specEquivPic` and `TauCeti.AlgebraicGeometry.LineBundleClass.subsingleton_spec`;
`H¹(Spec R, 𝔾_m)` is the group of line bundle classes by SchemeAndStackFoundations §2.11 (`hilbert90`). For
`s : Spec R → Spec K`, the sections of the sheaf of points of `𝔾_m` over `K` on an étale `V → Spec R` are
the `K`-morphisms from `V` to `𝔾_m` over `K`, the units of `O(V)`
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2), so that sheaf is `𝔾_m` of `Spec R` whatever `K`
is; the base `K` enters only through the definition of the sheaf of points, which asks `Spec K` to be
locally noetherian. The formal library's own route: a line bundle on `Spec R` has finitely presented flat,
hence free, sections over
a principal ideal domain; a basis vector is a nowhere vanishing section.

Status. T1.

*Needs:* CrystalsAndSyntomicWindows §1.1; SchemeAndStackFoundations §2.11;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; Tau Ceti `LaurentPolynomial.instIsPrincipalIdealRing`,
`TauCeti.AlgebraicGeometry.LineBundleClass.specEquivPic`,
`TauCeti.AlgebraicGeometry.LineBundleClass.subsingleton_spec`; Mathlib `LaurentSeries`, `CommRing.Pic`.

**Checks.**

- *Orders at the two ends.* For `y = T + T²`, `ord_0(ι_0 y) = 1` and `ord_∞(ι_∞ y) = ord(T⁻¹ + T⁻²) = −2`; the
  sum `−1` is nonzero, and `y` is not a unit of `G_p`. The units `cT^i` have order sum `i − i = 0`.
- *`φ` keeps orders.* `φ(βT³) = (β² + β)T³` in the Check of the Conventions has order `3`.
- *The principal ideal hypothesis is needed.* `ℤ[√−5]` is a Dedekind domain that is not principal, and its
  Picard group has two elements, the class of `(2, 1 + √−5)`.
- *The base need not be a field.* For `R = K = ℤ` and the identity of `Spec ℤ`, which is noetherian, (c) gives
  `H¹(Spec ℤ, 𝔾_m) = Pic(ℤ) = 0`, an instance that a form of (c) over fields `K` only does not reach.

### 1.13 The compact complex computes compact-support cohomology

Prove: let `F` be a coefficient pocket over `U_p` that pulls and whose global term `F_U` is torsion (every
section over a quasi-compact étale `U_p`-scheme is killed by a positive integer). Then for every `i` there
is an isomorphism `H^i(C(F)) ≅ H^i_c(U_p, F_U)`, where `H^i_c` is compact-support cohomology of
EtaleCohomologyFoundations §F.2.5 for `U_p → Spec 𝔽_p`, and these isomorphisms are natural in maps of such
pockets.

Route.

1. `C(F)` is the fibre of restriction from a complex computing `RΓ(U_p, F_U)` to the sum of complexes
   computing `RΓ(Spec L_p, F_v)` (CrystalsAndSyntomicWindowsPartVI §1.1 (e); the supplier contract below
   records that its complexes compute Mathlib's `CategoryTheory.Sheaf.H`).
2. Since `F` pulls, `F_v` is the inverse image of `F_U` along `tip_v` and `res_v` is restriction along
   `tip_v`.
3. `U_p` is the complement in `ℙ¹` over `𝔽_p` of the closed points `0` and `∞`, whose local rings are
   discrete valuation rings (NeronModelsAndHeights §1.1 (b)). The section EtaleCohomologyFoundations §F.9
   that this roadmap adds gives `RΓ_c(U_p, F_U)` as the fibre of `RΓ(U_p, F_U) → ⊕_v RΓ(Spec K^h_v, F_U)`,
   `K^h_v` the fraction field of the henselisation at `v`.
4. `tip_v` factors through `Spec K^h_v`, and `L_p` is the completion of `K^h_v` (through `1/T ↦ T` at `∞`).
   `K^h_v` is henselian, so it is separably algebraically closed in its completion and every separable
   polynomial over `L_p` has the splitting field of a nearby polynomial over `K^h_v`
   (DefectOfValuedFields §4.1); hence restriction of absolute Galois groups `G_(L_p) → G_(K^h_v)` is an
   isomorphism, and SchemeAndStackFoundations §2.15 (`etale_galois_comparison`) gives
   `RΓ(Spec K^h_v, G) ≅ RΓ(Spec L_p, G)` for every sheaf `G`.
5. For a map `f` of pulling pockets, `f_v` is the inverse image of `f_U` under step 2, because `f`
   commutes with the arrows and the adjuncts of the arrows are isomorphisms; so each step is natural in
   `f`.

Status. T1 with the addition §F.9. The formal library compares `C(F)` with no étale cohomology of the
roadmaps cited here.

*Needs:* §§1.1 and 1.3; CrystalsAndSyntomicWindowsPartVI §1.1; NeronModelsAndHeights §1.1;
EtaleCohomologyFoundations §F.2.5; EtaleCohomologyFoundations Layer EC.5 (its section on compact support
on an open curve as a fibre over the henselian local fields, which this roadmap adds); DefectOfValuedFields
§4.1; SchemeAndStackFoundations §2.15.

**Checks.**

- *Degree zero.* For `F_U = ℤ/ℓ` constant, `H⁰(C(F))` is the kernel of the diagonal
  `ℤ/ℓ → ℤ/ℓ ⊕ ℤ/ℓ`, which is `0`, and `H⁰_c(U_p, ℤ/ℓ) = 0` because `U_p` is not proper.
- *The torsion hypothesis is needed.* The lower shriek of EtaleCohomologyFoundations §0.8, and with it the
  right side, is defined on complexes with torsion cohomology; for `𝔾_m` the fibre is the definition (1.1).
- *Henselian and complete local fields.* At `0`, `K^h_0` is algebraic over the countable `𝔽_p(T)`, hence
  countable, while `𝔽_p((T))` is uncountable: the fields differ, yet their absolute Galois groups are
  isomorphic, which is all step 4 uses.

### Examples

- `GM_p`, its compact complex and `endPair` on `(T, 1)` and on the restriction `(T, T⁻¹)` of the global unit
  `T`.
- The constant sheaf `ℤ/ℓ` and `μ_ℓ` on `U_p` as lisse, pulling coefficients killed by `ℓ ≠ p`.
- `j_!(ℤ/2)` on `𝔸¹` as a sheaf with finite stalks that is not lisse.

### Dependencies

§1.1 uses CrystalsAndSyntomicWindowsPartVI §1.1, CrystalsAndSyntomicWindows §1.1, NeronModelsAndHeights §1.1,
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 and Mathlib's Laurent polynomials and series. §1.2
uses EtaleCohomologyFoundations §§F.0.1 and F.0.2, EtaleCohomologyFoundations Layer EC.2 (its section on
the specialization criterion, which this roadmap adds) and DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.2. §1.3 uses §1.2, AbelianSchemesAndArithmeticModuli §A3.2 and AbelianDualityAndLifting §1.1. §1.4 uses
§§1.1 and 1.3. §1.5 uses CrystalsAndSyntomicWindows §1.1, SchemeAndStackFoundations §2.11 and
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2. §1.13 uses
§§1.1 and 1.3, CrystalsAndSyntomicWindowsPartVI §1.1, NeronModelsAndHeights §1.1, EtaleCohomologyFoundations
§F.2.5, EtaleCohomologyFoundations Layer EC.5 (its section on compact support as a fibre over the henselian
local fields, which this roadmap adds), DefectOfValuedFields §4.1 and SchemeAndStackFoundations §2.15.

## Layer 2: Characters, splittings, torsion and extensions

### 2.6 Characters and splittings

- (a) `ℚ/ℤ` is injective: every character of a subgroup extends, and a character of `X` that vanishes on
  the kernel of an additive `a : X → Y` factors through `a`. An element on which every character vanishes
  is `0`. For finite `X`, `Hom(X, ℚ/ℤ)` is finite with `#Hom(X, ℚ/ℤ) = #X`, and every character of
  `Hom(X, ℚ/ℤ)` is evaluation at some `x ∈ X`. A character `f` with `n·f = 0` is `frac_n ∘ g` for an additive
  `g : X → ℤ/n`. For `m, n ≥ 1` and `z ∈ ℤ/n`, `frac_(mn)(m·z) = frac_n(z)`, where `m·z` is the image of `z`
  under multiplication by `m` from `ℤ/n` to `ℤ/mn`.
- (b) For additive `d : X → Y`, *Splits(d)* holds if `d` is onto and, for every `n ≥ 1`, every `x` with
  `d(x) = 0` is `n·z` for some `z` with `d(z) = 0`. Prove: Splits is preserved by precomposition with an
  isomorphism; under Splits(d), if `d(x) = n·y` with `n ≥ 1` there is `z` with `d(z) = y` and `n·z = x`; for
  `d : X → Hom(Y, ℚ/ℤ)` with Splits(d), `n ≥ 1` and an additive `f : K → X` onto the elements of `X` killed
  by `n`, some additive `q : K → Hom(Y, ℤ/n)` is onto with `frac_n(q(c)(y)) = d(f(c))(y)` for all `c`, `y`;
  and if moreover an additive `g : X → L` is onto with kernel `nX`, then `L ≅ Hom(Y[n], ℚ/ℤ)`, through the
  map that sends `g(x)` to the restriction of `d(x)` to `Y[n]`.
- (c) For pairings `d : X → Hom(Y, ℚ/ℤ)`, `d′ : X′ → Hom(Y′, ℚ/ℤ)` and additive `f : X → X′`, `g : Y′ → Y`,
  *Lock(d, d′, f, g)* holds if for every `x′ ∈ X′` and every character `χ` of `Y` with `d′(x′) = χ ∘ g` there
  is `x ∈ X` with `f(x) = x′` and `d(x) = χ`. Prove: locks compose (Lock(d, d′, f, g) and Lock(d′, d″, f′, g′)
  give Lock(d, d″, f′ ∘ f, g ∘ g′)); a lock with `d′` onto has `d` onto; Lock(d, d′, f, g) follows from
  (1) `d′(f(x))(y) = d(x)(g(y))` for all `x`, `y`, (2) every `x′` with `d′(x′)` vanishing on `ker g` lies in
  the image of `f`, and (3) every character of `Y` vanishing on the image of `g` is `d(x)` for some `x` with
  `f(x) = 0`. If `Y` is finite and `d(x)(y) = 0` for all `x` forces `y = 0`, then `d` is onto. *Detection*:
  if `Y` is finitely generated, (1) holds, some nonzero multiple of each `y` lies in the image of `g`, and
  every `y` with `d(x)(y) = 0` for all `x ∈ ker f` lies in the image of `g`, then (3) holds.
- (d) *Assembly.* If `Y` is finitely generated and Lock(d, d, `ℓ·id_X`, `ℓ·id_Y`) holds for every prime
  `ℓ`, then Splits(d).

Route. (a) Mathlib `CharacterModule`, `CharacterModule.dual_surjective_of_injective` (Baer's criterion for
the divisible `ℚ/ℤ`), `CharacterModule.exists_character_apply_ne_zero_of_ne_zero` and
`CharacterModule.eq_zero_of_character_apply`; the count is `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`
with `frac_n(1)` a primitive `n`-th root of unity in multiplicative `ℚ/ℤ`; the double dual is the
injective map `x ↦ (h ↦ h(x))` between finite sets of the same size. A character killed by `n` takes values
in the image of `frac_n`. (b) For `d(x) = n·y`, take `z₀` with `d(z₀) = y` and divide `x − n·z₀` within
`ker d`. For the torsion clause, `n·d(f(c)) = 0` gives `q` by (a), and `q` is onto: for `u : Y → ℤ/n`, the
previous clause with `x = 0` and `y = frac_n ∘ u` gives `z` with `d(z) = frac_n ∘ u` and `n·z = 0`, so
`z = f(c)` and `q(c) = u`; `q(c)` is unique, `frac_n` being injective, and `q` is additive because `d ∘ f`
is. For the cokernel, the restriction of `d(x)` to `Y[n]` vanishes exactly when
`d(x) = n·χ` for a character `χ` (extend by (a) a character defined on `nY`), exactly when
`x ∈ nX + ker d = nX`; every character of `Y[n]` extends, so `x ↦ d(x)|_(Y[n])` induces an additive
bijection from `X/nX` onto `Hom(Y[n], ℚ/ℤ)`, and the additive `g` identifies `X/nX` with `L`.
(c) Composition and onto-ness are immediate. For the criterion, (2) gives `x₁` with `f(x₁) = x′`; by (1)
`χ − d(x₁)` vanishes on the image of `g`, and (3) gives `z` with `f(z) = 0` and `d(z) = χ − d(x₁)`, so
`x = x₁ + z` works. The annihilator statement: every character of the finite `Hom(Y, ℚ/ℤ)/image(d)` is
evaluation at some `y` killed by every `d(x)`, hence `0`, so the quotient is `0`. Detection: `Y/image(g)` is
finitely generated and torsion, hence finite; by (1), `d` maps `ker f` into the characters of `Y/image(g)`,
onto by the annihilator statement. (d) Locks for every `n ≥ 1` follow by induction on the prime factors of
`n` and composition (`nm·id = m·id ∘ n·id`); for onto-ness, a character `χ` of the finitely generated `Y`
has finite image, and with `n` its order the lock at `x′ = 0` gives `x` with `d(x) = χ`; for divisibility,
the lock at `x′ = x ∈ ker d` and `χ = 0` gives `z` with `n·z = x` and `d(z) = 0`.

Status. T1.

*Needs:* Mathlib `CharacterModule`, `CharacterModule.dual_surjective_of_injective`,
`CharacterModule.exists_character_apply_ne_zero_of_ne_zero`, `CharacterModule.eq_zero_of_character_apply`,
`CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`, `AddCircle`.

**Checks.**

- *Counting characters.* `#Hom(ℤ/2 × ℤ/2, ℚ/ℤ) = 4` and `#Hom(ℤ/6, ℚ/ℤ) = 6`.
- *Onto is not enough for Splits.* Reduction `d : ℤ → Hom(ℤ/2, ℚ/ℤ) ≅ ℤ/2` is onto with kernel `2ℤ`, and
  `2 ∈ 2ℤ` is `2·1` only with `1 ∉ 2ℤ`: the kernel is not `2`-divisible within itself, so Splits(d) fails.
  A definition asking only for onto-ness would accept this `d`.
- *A divisible kernel.* For `X = ℚ/ℤ ⊕ ℚ` and `d(a, b) = (m ↦ m·a)` into `Hom(ℤ, ℚ/ℤ) ≅ ℚ/ℤ`, `d` is onto with
  kernel `0 ⊕ ℚ`, divisible within itself, so Splits(d) holds; for `X = ℚ` and `d(b) = (m ↦ m·b mod ℤ)` the
  kernel is `ℤ`, not `2`-divisible within itself, and Splits(d) fails although `d` is onto.
- *The degenerate pairing.* For `Y = 0`, Lock(d, d, `ℓ`, `ℓ`) says that `X` is `ℓ`-divisible, and Splits(d)
  says that `X` is divisible, which (d) recovers from the locks at every prime.
- *The cokernel clause.* For `d = id` on `Hom(ℤ/4, ℚ/ℤ) ≅ ℤ/4` and `n = 2`, `X/2X ≅ ℤ/2 ≅ Hom(Y[2], ℚ/ℤ)` with
  `Y[2] = 2ℤ/4ℤ`.
- *The torsion clause needs an additive `f`.* Take `K = X = Y = ℤ/3`, `n = 3` and `d(x)(y) = xy/3`, an
  isomorphism, so Splits(d) holds. For `f = id`, `q(c)(y) = cy` modulo `3`. For the bijection `f` that
  exchanges `0` and `1` and fixes `2`, onto `X[3] = X`, the equation at `c = 0`, `y = 1` asks
  `frac_3(q(0)(1)) = d(1)(1) = 1/3`, while every additive `q` has `q(0) = 0`: no `q` exists.
- *The cokernel clause needs an additive `g`.* Take `X = Y = ℤ/4`, `n = 4` and `d(x)(y) = xy/4`. A bijection
  `g : ℤ/4 → ℤ/2 × ℤ/2` with `g(0) = 0` is onto with `g⁻¹(0) = {0} = 4X`, but `ℤ/2 × ℤ/2` has exponent `2`
  and `Hom(Y[4], ℚ/ℤ) ≅ ℤ/4` has exponent `4`, so they are not isomorphic; for the additive `g = id`,
  `L = ℤ/4 ≅ Hom(ℤ/4, ℚ/ℤ)` through `x ↦ (y ↦ xy/4)`.

### 2.7 Torsion with supports

- (a) Kernels of maps of sheaves and of pockets exist: the kernel of a map `g` of pockets has the kernels
  of `g` on `U` and on each end, with the induced arrows, and the inclusion. For a sheaf `A`, `A[n]` is the
  kernel of `n`, killed by `n`; the torsion pocket `F[n]` of a pocket `F` with its inclusion is defined
  likewise and is functorial in maps of pockets.
- (b) For a commutative group `A` over `U_p` tame for `n`: pull-back along every `f : Y → X` over `U_p` is
  bijective on the subsets of stalks killed by `n`; the torsion pocket of the pocket of `A` pulls (1.3 (a)),
  and so does that of its geometric pocket; the sequence `0 → A[n] → A → A → 0` (the last map `n`) is short
  exact as sheaves on every `X` over `U_p` and as pockets, arithmetic and geometric.
- (c) Pockets with the same underlying base maps have an abelian group of maps, and `F ↦ C(F)` is additive
  on it: `C(f + g) = C(f) + C(g)` and `C(n·f) = n·C(f)`.
- (d) For a pocket `F` that pulls: a map of pockets out of `F` is determined by its global component, and
  every map of sheaves out of `F_U` extends uniquely to a map of pockets from `F` to any pocket on the same
  sites whose arrows lie over the same morphisms; in a short exact sequence of pockets whose two outer
  terms pull, the middle term pulls.

Route. (a) Kernels are computed stalkwise. (b) Bijectivity is the third field of tameness. For pulling, the
stalk of the local `n`-torsion at a geometric point of `Spec L_p` is the `n`-torsion of the points over the
strict localisation, which the same field identifies with the `n`-torsion at the image point of `U_p`.
Exactness on stalks: the kernel injects, exactness in the middle holds by definition, and onto-ness is the
first field of tameness. (c) Termwise on the complexes of CrystalsAndSyntomicWindowsPartVI §1.1 (e).
(d) An arrow out of an inverse image is determined by, and exists from, the map on global sheaves, by the
adjunction of inverse and direct image (SchemeAndStackFoundations §2.1); the middle term pulls by the five
lemma on stalks.

Status. T1.

*Needs:* §§1.1 and 1.3; CrystalsAndSyntomicWindowsPartVI §1.1; DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.2; SchemeAndStackFoundations §2.1.

**Checks.**

- *The torsion pocket of `𝔾_m`.* For `n = ℓ ≠ p` the torsion pocket of `GM_p` has global term `μ_ℓ` and
  pulls; for `n = p` the étale sheaf `μ_p` on `U_p` is `0` (a reduced ring has no nontrivial `p`-th roots of
  unity in characteristic `p`), and `0 → μ_p → 𝔾_m → 𝔾_m → 0` is not exact on the right, by the Check of 1.3.
- *Additivity.* For `f = id` on any pocket, `C(2·f)` is multiplication by `2`: it is `0` on the cohomology of
  the torsion pocket of `𝔾_m` for `n = 2`, and an isomorphism on that for `n = 3`, whose `H³` has three elements
  (§2.14), for `p ∉ {2, 3}`.

### 2.8 Extensions and compact cohomology

- (a) An *extension* of commutative groups over `S` is a pair `i : X → Y`, `p : Y → Z` of homomorphisms,
  injective and exact on points over every ring and onto on points over every local ring. For `S` locally
  noetherian it gives a short exact sequence of sheaves of points on every `s : X → S`, and short exact
  sequences of pockets, arithmetic and geometric, over `U_p`. The pull-back of an extension along a
  homomorphism `f : Z′ → Z` is an extension.
- (b) `H^i(C(−))` is functorial on maps of pockets and `HC` on homomorphisms (identities, composites,
  `HC(n·id) = n`), additive in the map, and connecting maps are natural: a commutative ladder of short exact
  sequences of pockets, in particular of the pockets of two extensions, gives commuting connecting maps.
- (c) The global sections of `A_id` are `A(U_p)`. For `x = (x_0, x_∞) ∈ A(L_p)²`, `endPair(x) = 0` if and
  only if some `y ∈ A(U_p)` restricts to `x_v` at both ends; `endPair` is onto `HC¹(A)` when
  `H¹(U_p, A_id) = 0`; homomorphisms, the base arrow and the Frobenius arrow commute with `endPair`; the same
  holds geometrically, with `A(G_k)`.
- (d) A short exact sequence of sheaves `0 → A → B → C → 0` whose first map has a retraction has a section of
  its second map. For a short exact sequence `0 → A → B → C → 0` with `n` onto on the stalks of `A`, the
  sequence `0 → A[n] → B[n] → C[n] → 0` is short exact. A four-term sequence `A → B → C → D` of sheaves or of
  pockets, injective at `A`, exact at `B` and `C` and onto `D`, splits into the short exact sequences
  `0 → A → B → K → 0` and `0 → K → C → D → 0`, `K` the kernel of `C → D`.
- (e) Under (RE): for every field `K`, `H^i(Spec K[T, T⁻¹], A)` is torsion for `i ≥ 2` and every sheaf `A`;
  for every coefficient pocket `F` over `U_p`, `H^i(C(F))` is torsion for `i ≥ 2`. A torsion abelian group
  with no nonzero element killed by a prime is `0`.

Route. (a) The stalks of the sheaf of points are points over strictly henselian local rings
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (a)); the pull-back of points along `f` is a fibre
product of point groups. (b) Naturality of the long exact sequence of a fibre. (c) The long exact sequence
of the fibre in degrees `0` and `1`. (d) Stalkwise algebra. (e) (RE) with `d = 1`, the Krull dimension of
`K[T, T⁻¹]` being at most one (1.5 (b)), gives torsion above degree `1` on the torus, and with `d = 0` at the
ends (fields) torsion in degrees at least `1`; the exact sequence `H^(i−1)(local) → H^i(C) → H^i(U)` of the
fibre passes torsion; the last statement by induction on the order of an element through its prime
factors.

Status. T1; (e) given (RE).

*Needs:* §§1.1, 1.5 and 2.7; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2.

**Checks.**

- *`endPair` on `𝔾_m`.* `endPair(T, 1) ≠ 0`: a global unit `cT^i` restricting to `T` at `0` has `i = 1`, and
  then restricts to `cT⁻¹ ≠ 1` at `∞`.
- *Onto-ness of `n` is needed in (d).* For `0 → ℤ → ℤ → ℤ/2 → 0` (first map `2`) and `n = 2`, the
  `2`-torsion sequence is `0 → 0 → 0 → ℤ/2 → 0`, not exact at `ℤ/2`; multiplication by `2` on `ℤ` is not
  onto.
- *Torsion is needed in the last clause of (e).* `ℚ` has no nonzero element killed by a prime and is not
  `0`.

### 2.14 The top class

Prove: for every prime `p` and every prime `ℓ ≠ p`, Top(p, ℓ) holds; hence the top class (1.4 (b)) holds.

Route. (i) `Spec G_k` is an affine curve over the algebraically closed `k` and `μ_ℓ` is torsion, so its `H²`
vanishes (EtaleCohomologyFoundations §F.3, `affineArtinVanishing`). (ii)–(iv) §1.13 identifies `H^i(C(F))` with
`H^i_c(U_p, F_U)` and `H^i(C(M))` with `H^i_c(U_p, μ_ℓ)`. `U_p` is a smooth geometrically connected affine
curve over `𝔽_p`, and `F_U` is lisse and killed by the prime `ℓ`, so its stalks are free over `ℤ/ℓ`; the
section ArithmeticGaloisDuality §R02.4.9 that this roadmap adds gives finiteness, vanishing above degree
`3` and `#H³_c(U_p, μ_ℓ) = ℓ`. (v) Both `F` and `M` pull, so by 2.7 (d) a map of pockets `F → M` is the same
as a map of sheaves `F_U → μ_ℓ`; by the naturality in §1.13 the map of (v) is the map
`Hom(F_U, μ_ℓ) → Hom(H³_c(U_p, F_U), H³_c(U_p, μ_ℓ))` given by functoriality, which §R02.4.9 shows bijective.

Status. T1 with the addition §R02.4.9. The formal library closes the top class from six class arguments
instead (provenance below).

*Needs:* §§1.4, 1.13 and 2.7; EtaleCohomologyFoundations §F.3; ArithmeticGaloisDuality Layer R02.4 (its
section on top-degree duality on an open curve over a finite field, which this roadmap adds).

**Checks.**

- *Constant coefficients, `p = 3`, `ℓ = 2`.* For `F_U = ℤ/2`, `H²_c` of the geometric torus is
  `ℤ/2(−1)`, on which Frobenius acts through `3^(±1) ≡ 1 (mod 2)`, so `H³(C(F)) ≅ ℤ/2`; and
  `Hom(ℤ/2, μ_2)` over `U_3` is `μ_2(𝔽_3) = {±1}`, of the same order, as (v) requires.
- *Constant coefficients, `p = 5`, `ℓ = 3`.* Frobenius acts on `ℤ/3(−1)` through `5^(±1) ≡ 2 (mod 3)`, so the
  coinvariants are `ℤ/3/(1 − 2) = 0`, and `μ_3(𝔽_5) = 1`: both sides of (v) are trivial.
- *`μ_ℓ` itself.* Frobenius acts trivially on `H²_c` of the geometric torus with coefficients `μ_ℓ`, which is
  `ℤ/ℓ`, so `#H³(C(M)) = ℓ`, field (iv).

### Examples

- The splitting criteria on `d = id` of `Hom(Y, ℚ/ℤ)` and on the reduction `ℤ → ℤ/2`.
- The Kummer sequence `0 → μ_ℓ → 𝔾_m → 𝔾_m → 0` over `U_p`, `ℓ ≠ p`, as the torsion sequence of 2.7 (b).
- Top(3, 2) and Top(5, 3) on constant coefficients.

### Dependencies

§2.6 uses Mathlib's character modules and the duality of finite abelian groups. §2.7 uses §§1.1 and 1.3,
CrystalsAndSyntomicWindowsPartVI §1.1, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 and
SchemeAndStackFoundations §2.1. §2.8 uses §§1.1, 1.5 and 2.7 and DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.2. §2.14 uses §§1.4, 1.13 and 2.7, EtaleCohomologyFoundations §F.3 and ArithmeticGaloisDuality Layer R02.4
(its section on top-degree duality on an open curve, which this roadmap adds).

## Layer 3: The duality statement, the pairing, the trace and the step away from `p`

### 3.9 The duality class

- (a) *Extensions at a point* (the row extensions of AbelianDualityAndLifting §3.6 (d), recalled). For a
  biextension `P` of `(D, A)` by `𝔾_m` over `U_p` and `y ∈ D(U_p)`, an *extension of `P` at `y`* is an
  extension `0 → 𝔾_m → G → A → 0` (maps `i`, `p`; 2.8 (a)) whose factor set is the restriction of `P` to
  `y × A`; one exists at every `y`. For such an `E`, `δ_E : HC^i(A) → HC^(i+1)(𝔾_m)` is the connecting map of
  the short exact sequence of pockets of `E`. For a biextension `B` of `(A, D)`, `B^t` is the biextension of
  `(D, A)` obtained by exchanging the factors, and `[B]` is the class of `B` on `A × D`
  (AbelianDualityAndLifting §3.6 (a)).
- (b) A *trace* is an additive map `tr : HC³(GM_p) → ℚ/ℤ`. For `h` a proof that the compact frame of `GM_p`
  is good (1.1 (d)), `tr` is *calibrated for `h`* if for every `n ≥ 1` and every
  `u = (u_0, u_∞) ∈ 𝔾_m(L_p)²`, `tr(cup_n(endPair(u))) = frac_n(ord_0(u_0) + ord_∞(u_∞))`, the integer read
  modulo `n`.
- (c) A *pairing* for `(A, D)` is an additive `d : HC²(A) → Hom(D(U_p), ℚ/ℤ)`. For a biextension `B` of
  `(A, D)`, `d` is *compatible with `tr`* if `d(x)(y) = tr(δ_E(x))` for every `y ∈ D(U_p)`, every extension `E`
  of `B^t` at `y` and every `x ∈ HC²(A)`: the pairing through extension classes followed by `tr`. Since such
  `E` exist, a compatible pairing is unique when it exists.
- (d) `tr` *satisfies duality* if for all commutative groups `A`, `D` over `U_p` and every biextension `B` of
  `(A, D)` such that `(A, D, [B])` is a dual pair and `D(U_p)` is finitely generated: `HC^i(A) = 0` for every
  `i ≥ 3`, and some pairing `d` compatible with `tr` has Splits(d) (2.6 (b)), that is, `d` is onto
  `Hom(D(U_p), ℚ/ℤ)` and its kernel is divisible within itself.
- (e) The *duality class* is the statement: for every prime `p` and every proof `h` that the compact frame of
  `GM_p` is good, there is a trace calibrated for `h` that satisfies duality.

The class takes `h` as a hypothesis. That the compact frame is good is the first clause of
GaloisActionOnEtaleCohomology Layer 2 (its section on the Frobenius fibre sequence over a finite field,
which DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds), in its form after derived reduction modulo
every `n`, carried to pockets; the users of the class supply it. AbelianDualityOnToriPartII proves the class.

Status. T1: definitions.

*Needs:* §§1.1, 1.5, 2.6 and 2.8; AbelianDualityAndLifting §§1.1 and 3.6.

**Checks.**

- *The zero pair.* For `A = D = 0` every `HC^i(A)` is `0` and `Hom(0, ℚ/ℤ) = 0`, so duality holds for that pair
  with `d = 0`.
- *The sign of calibration does not matter for the class.* If `tr` satisfies the formula of (b) with
  `−(ord_0(u_0) + ord_∞(u_∞))`, then `−tr` is calibrated; a pairing compatible with `−tr` is `−d`, and
  Splits(−d) holds exactly when Splits(d) does.
- *Calibration sees the two ends with opposite signs.* For `u` the restriction of a global unit `cT^i`,
  `ord_0(u_0) + ord_∞(u_∞) = i − i = 0`, matching `endPair(u) = 0` (2.8 (c)); a calibration with
  `ord_0 − ord_∞` would ask `tr(0) = 2i/n`, impossible for `i = 1` and `n = 4`.

### 3.10 The pairing from extension boundaries

- (a) Let `P`, `P′` be biextensions of `(D, A)` and `(D′, A′)`, `g : D′ → D`, `f : A → A′` and `σ` a bend of
  `P′` to `P` over `(g, f)` (AbelianDualityAndLifting §3.6 (b)). If `z ∈ D′(U_p)`, `g(z) = y`, `E` is an
  extension of `P` at `y` and `F` one of `P′` at `z`, then `δ_F(HC^i(f)(x)) = δ_E(x)` for every
  `x ∈ HC^i(A)`. In particular `δ_E` depends only on `y`.
- (b) For extensions `E`, `F`, `H` of `P` at `y`, `z` and `y + z`: `δ_H = δ_E + δ_F`.
- (c) For a trace `tr` and a biextension `B` of `(A, D)`, `cap(tr, B)` is the pairing compatible with `tr`
  (it exists by (a) and (b), and by 3.9 (c) it is the only one): `cap(tr, B)(x)(y) = tr(δ_E(x))` for every
  extension `E` of `B^t` at `y`. For a bend `σ` of `B` to `B′` over `(f : A → A′, g : D′ → D)`:
  `cap(tr, B′)(HC²(f)(x))(z) = cap(tr, B)(x)(g(z))`.
- (d) `tr` is *rich* if for every `n ≥ 1` some `x ∈ HC³(GM_p)` has `n·x = 0` and `tr(x) = frac_n(1)`. If
  `#X = n ≥ 1` and `f : X → ℚ/ℤ` is additive and takes the value `frac_n(1)`, then `X ≅ ℤ/n` by some `e` with
  `frac_n ∘ e = f`, and for every `Y` killed by `n`, `u ↦ f ∘ u` is a bijection `Hom(Y, X) → Hom(Y, ℚ/ℤ)`.
- (e) For biextensions `B` of `(X, Y)` and `B′` of `(X′, Y′)` and homomorphisms `f : X → X′`, `g : Y′ → Y`, a
  *watch* is: Lock(cap(tr, B), cap(tr, B′), HC²(f), `g` on points) and, if `cap(tr, B′)` is onto, `HC^i(f)` is
  injective for every `i ≥ 3`. Watches compose. The *test at `n`* is: Lock(cap, cap, `n`, `n`) and, if cap
  is onto, no nonzero element of `HC^i(X)`, `i ≥ 3`, is killed by `n`; a watch for `(n·id, n·id)` gives the
  test at `n`.

Route. (a) AbelianDualityAndLifting §3.6 (d) gives a map of extensions from `E` to `F` over `f`, the identity on
`𝔾_m`; then naturality of connecting maps (2.8 (b)). (b) The product extension `E × F` of `A × A` by `𝔾_m²`,
pulled back along the diagonal of `A` (2.8 (a)), maps to `E` and to `F` over the two projections
`𝔾_m² → 𝔾_m`, and AbelianDualityAndLifting §3.6 (d) gives a map to `H` over the sum map; by naturality
`δ_E = HC(pr_1) ∘ δ`, `δ_F = HC(pr_2) ∘ δ` and `δ_H = HC(pr_1 + pr_2) ∘ δ`, and `HC` is additive in the map
(2.8 (b)). (c) Choose an extension at every `y` and set `d(x)(y) = tr(δ_(E_y)(x))`: additive in `x`, in `y` by
(b), compatible by (a); naturality from (a) applied to the flipped bend. (d) A character with the value
`frac_n(1)` on a group of order `n` is killed by `n`, so it is `frac_n ∘ e` with `e` onto `ℤ/n`, a bijection by
counting; then compose with `e⁻¹` and use 2.6 (a). (e) Composition of locks (2.6 (c)) with onto-ness passed
along; for the test, `HC(n·id) = n` (2.8 (b)).

Status. T1.

*Needs:* §§2.6, 2.7, 2.8 and 3.9; AbelianDualityAndLifting §3.6.

**Checks.**

- *The zero point.* At `y = 0` the split extension `𝔾_m × A` has `δ = 0`, so `cap(tr, B)(x)(0) = 0`, as
  additivity in `y` forces.
- *Richness on a cyclic group.* For `X = ℤ/4` and `f(1) = 1/4`, `e = id`; for `X = ℤ/2 × ℤ/2` no additive `f`
  takes the value `1/4`, since every value is killed by `2`.

### 3.11 The trace

- (a) For a good frame `F` and an additive `deg : H²(W) → ℤ` vanishing on the image of `H²(hs)`, there is a
  trace `tr : H³(ar) → ℚ/ℤ` with `tr(cup_n(x)) = frac_n(deg(δ(H¹(res)(x))))` for every `n ≥ 1` and every
  `x ∈ H¹(ar)`, `δ` the connecting map of `fibre(1 − Φ)`. Moreover `n·cup_n(x) = 0`.
- (b) `(W_p)` is the statement: every `x ∈ H²(Spec G_k, 𝔾_m)` with `p·x = 0` is `0`. AbelianDualityOnToriPartII
  states it as a section of its own; it is the `p`-part of SchemeAndStackFoundations §2.16
  (`curve_Gm_cohomology`) for the smooth curve `Spec G_k` over the algebraically closed `k`.
- (c) Under (RE), the top class and the tame class: if `(W_p)` holds and `h` proves the compact frame of `GM_p`
  good, there is a trace calibrated for `h`.
- (d) A calibrated trace is rich.
- (e) For every prime `p` and every proof `h` that the compact frame of `GM_p` is good, there is a trace
  calibrated for `h`, with no further hypothesis, and it is rich.

*The general statement.* (c)–(e) are the case `U = U_p` of the section ArithmeticGaloisDuality §R02.4.10 that
this roadmap adds (Layer R02.4 below): the missing points `0` and `∞` have degree `1` and complete fields
`L_p` through `ι_v`; its fibre is the compact complex of `GM_p` and its complex over `k̄` that of the geometric
pocket (`L_k = L_p ⊗ k`); its `cup_n` is that of 1.1 (d), `∂u` is `endPair(u)`, its formula is calibration
and its last clause richness. The route below builds no invariant map (the sum of local invariants of
ArithmeticGaloisDuality §§R02.4.5 and D7.5): it proves existence only.

Route. (a) The connecting map `δ_hs : H²(W) → H³(fibre hs)` has kernel the image of `H²(hs)`, so `−deg`
extends along it to `w : H³(fibre hs) → ℚ` (`ℚ` is divisible). `w` reduced modulo `ℤ` vanishes on the kernel
of `H³(π) : H³(fibre hs) → H³(ar)`, which is the image of `δ_hs`, where `w` is integral; so it descends to
the image of `H³(π)` and extends to `tr` (`ℚ/ℤ` is divisible). Given `x`, put `z = δ(H¹(res)(x))` and let
`a` be the class in `H³(ar/n)` that defines `cup_n(x)`, so that `H³(hs/n)(a)` is the image of `z` under the
connecting map of `W/n`. Write `a = [(a₁, a₂)]` with `da₁ = 0` and `da₂ = n·a₁`, and `z` for a cocycle of its
class. In `W/n`, `(hs a₁, hs a₂) − (0, −z) = d(u₁, u₂)`, that is `hs(a₁) = du₁` and `hs(a₂) + z = n·u₁ − du₂`
(the fibre convention). Then `t = [(a₁, u₁)] ∈ H³(fibre hs)` has `H³(π)(t) = [a₁]`, the image of `a` in
`H³(ar)`, and `(0, −z) + n·(a₁, u₁) = d(a₂, −u₂)`, so `δ_hs(z) = −n·t`. Hence `n·w(t) = −w(δ_hs(z)) = deg(z)`
and `tr(cup_n(x)) = w(t) mod ℤ = deg(z)/n`. Finally `cup_n` factors through `ar/n → ar` followed by `n`, which
is `0` on cohomology.
(c) Step 1: `H²(Spec G_k, 𝔾_m) = 0` by SchemeAndStackFoundations §2.16 (the formal library has it from
`(W_p)`, 2.8 (e) and, for `ℓ ≠ p`, the Kummer sequence of 2.7 (b) with the tame class and field (i) of Top(p, ℓ)).
Step 2: `H²` of the compact complex of the geometric pocket of `GM_p` is `0`, from step 1 and
`H¹(Spec L_k, 𝔾_m) = 0` (1.5 (c), `L_k` a field), in the exact sequence of the fibre. Step 3: a degree
`deg_k : H¹(geo) → ℤ` with `deg_k(endPair_k(x)) = ord_0(x_0) + ord_∞(x_∞)`, vanishing on the image of `1 − Φ`:
`endPair_k` is onto (2.8 (c), since `H¹(Spec G_k, 𝔾_m) = 0` by 1.5 (b), (c)); its kernel is the restrictions of
global units `y = cT^i` (2.8 (c)), and `ord_0(ι_0 y) + ord_∞(ι_∞ y) = i − i = 0`; `Φ` commutes with `endPair_k`
and `φ` preserves orders (1.5 (a)). Step 4: by step 2 the connecting map `H¹(geo) → H²(W)` is onto with kernel
the image of `1 − Φ`, so `deg_k` induces `deg` on `H²(W)`; `deg` vanishes on the image of `H²(hs)` because
`H²(ar)` is torsion (2.8 (e)) and `ℤ` is torsion-free. Step 5: (a), with `res(endPair(u))` equal to `endPair_k`
of the base-changed `u` (2.8 (c)) and orders unchanged by base change (1.5 (a)).
(d) Take `u = (T, 1)`, whose order sum is `1`; `x = cup_n(endPair(u))` has `n·x = 0` by (a) and
`tr(x) = frac_n(1)`.
(e) The route of (c) without its hypotheses: step 1 is SchemeAndStackFoundations §2.16 itself, and step 4
needs only that `H²(ar)` is torsion. `H¹(Spec L_p, 𝔾_m) = 0` (SchemeAndStackFoundations §2.11, `hilbert90`,
for a field), so `H²(ar)` injects into `H²(U_p, 𝔾_m)`. The Hochschild–Serre spectral sequence of the
profinite Galois covering `Spec G_k → U_p` with group `Ẑ` (SchemeAndStackFoundations §2.15,
`hochschildSerre_galois_covering`) has `E₂^(a,b) = H^a(Ẑ, H^b(Spec G_k, 𝔾_m))`, with `H¹ = 0` (1.5 (c)) and
`H^b = 0` for `b ≥ 2` (SchemeAndStackFoundations §2.16); so `H²(U_p, 𝔾_m)` is a quotient of
`H²(Ẑ, G_k^×)`, which is torsion, as is every positive-degree cohomology group of a profinite group
(Stacks, Lemma 59.57.6, Tag 0DV3). Richness is (d).

Status. (a), (d) T1; (b) a definition; (c) T1 given (RE), the top class, the tame class and `(W_p)`, the
class arguments of the formal library's statement; (e) T1.

*Needs:* §§1.1, 1.4, 1.5, 2.7 and 2.8; SchemeAndStackFoundations §§2.11, 2.15 and 2.16.

**Checks.**

- *Global units have trace zero.* For `u = (T, T⁻¹)`, the restriction of the global unit `T`, the order sum is
  `0` and `endPair(u) = 0`, so calibration asks `tr(0) = 0`, which every additive map satisfies.
- *Richness witness.* For `u = (T, 1)` and `n = 6`, `x = cup_6(endPair(u))` has `6·x = 0` and `tr(x) = 1/6`; for
  `u = (T, T)` the order sum is `2` and `tr(cup_6(endPair(u))) = 2/6 = 1/3`.
- *Why `(W_p)` is a statement of its own.* For `ℓ ≠ p` the Kummer sequence makes the `ℓ`-torsion of
  `H²(Spec G_k, 𝔾_m)` a quotient of `H²(Spec G_k, μ_ℓ)`, which is `0` (field (i) of Top); for `p` this route is
  closed, `μ_p` being `0` on the étale site, and SchemeAndStackFoundations §2.16 supplies the vanishing of all
  of `H²(Spec G_k, 𝔾_m)`.

### 3.12 The step at a prime `ℓ ≠ p`

- (a) For commutative groups `A`, `B` over a locally noetherian `S` with the structure morphism of `A` étale,
  every map of sheaves `A_id → B_id` comes from exactly one homomorphism `A → B`.
- (b) For `A` over a locally noetherian `S` and `n ∈ ℕ`, `A[n]` is the kernel of `n·id`, a commutative group,
  and its sheaf of points maps to the `n`-torsion of `A_id`, onto on stalks. A homomorphism `c : A[n] → B`
  *realizes* a map of sheaves `f` from the `n`-torsion of `A_id` to `B_id` if `c` induces `f` through that map.
  Realization is compatible with composition, unique in `f` for given `c`; the inclusion realizes the
  inclusion and `0` realizes `0`; if `A[n]` is étale over `S`, every `f` is realized by exactly one `c`.
- (c) Assume the extension criteria, the isogeny class, the top class and the tame class. Let `ℓ ≠ p` be
  primes, `tr` a rich trace, `A`, `D` commutative groups over `U_p`, and `B` a biextension of `(A, D)` with
  `(A, D, [B])` a dual pair and `D(U_p)` finitely generated. Then Lock(cap(tr, B), cap(tr, B), `ℓ`, `ℓ`)
  holds, and if `cap(tr, B)` is onto, no nonzero element of `HC^i(A)`, `i ≥ 3`, is killed by `ℓ`: the test at
  `ℓ` (3.10 (e)).
- (d) The conclusion of (c) holds with none of its four class hypotheses.

*The extension criteria* (AbelianDualityAndLifting §3.6 (e)), for a scheme `S`, a dual pair `(A, D, [B])` over
`S`, `n ≠ 0` and `G_E` the middle group of an extension `E`: (divide) if `E` is an extension of `B^t` at
`y ∈ D(S)` and some `f : A[n] → G_E` has `p ∘ f` the inclusion, then `y ∈ nD(S)`; (realize) every
`c : A[n] → 𝔾_m` has some `y ∈ D(S)[n]`, zero only if `c = 0`, such that every extension `E` of `B^t` at `y`
has `s : A → G_E` with `p ∘ s = n·id` and `s = i ∘ c` on `A[n]`. The formal library states them over a locally
noetherian `Spec k`.

Route. (a), (b) An étale `A` over `S` is an object of the étale site representing `A_id`, so maps of sheaves
`A_id → B_id` are the elements of `B_id(A) = Hom_S(A, B)` (Yoneda), the additive ones being the
homomorphisms, as the group law of `A` is a point of `A` over the étale `A ×_S A`; (b) follows, the points of
`A[n]` being the `n`-torsion points of `A`.
(c) (1) `ℓ` is a unit on `U_p`, so `ℓ·id` is étale on the smooth `A` (the isogeny class) and `A[ℓ]` is étale over
`U_p`; the top class gives Top(p, ℓ) and the tame class gives tameness of `𝔾_m` and of `A` for `ℓ`.
(2) Let `K`, `M` be the `ℓ`-torsion pockets of `A` and `𝔾_m` (they pull, 2.7 (b); their global terms are lisse,
1.3 (b)), `j : M → 𝔾_m` the inclusion and `inv = tr ∘ H³(C(j))`. By richness and the Kummer sequence (2.7 (b)),
`inv` takes the value `frac_ℓ(1)`; with fields (iv), (v) of Top and 3.10 (d), for every pocket `F` that pulls
with lisse global term killed by `ℓ`, `w ↦ inv ∘ H³(C(w))` is a bijection from maps of pockets `F → M` to
characters of `H³(C(F))`, which `ℓ` kills (2.7 (c), (d)).
(3) Let `cap(x)(y) = 0` for every `x ∈ HC²(A)` killed by `ℓ`, and `E` an extension of `B^t` at `y`. The
`ℓ`-torsion pockets `0 → M → N → K → 0` of `E` are short exact (2.8 (d), `ℓ` being onto on the stalks of
`𝔾_m`); `N` pulls (2.7 (d)) and its global term is lisse (1.2 (b)). The inclusions map this sequence to that of
`E`, so `δ_E ∘ H²(C(K → A)) = H³(C(j)) ∘ δ′`, `δ′` its connecting map (2.8 (b)). `H²(C(K))` is killed by `ℓ`
(2.7 (c)), so its image in `HC²(A)` is too and, by the hypothesis, `inv ∘ δ′ = cap(·)(y) ∘ H²(C(K → A)) = 0`:
`inv` vanishes on the image of `δ′`, the kernel of `H³(C(f))` for `f : M → N`. So `inv = u ∘ H³(C(f))` for a character `u`
of `H³(C(N))` (2.6 (a)); by (2) for `N`, `u = inv ∘ H³(C(r))` for a map of pockets `r : N → M`, and by (2) for
`M`, `r ∘ f = id`. 2.8 (d) gives a section of
`G_E[ℓ] → A[ℓ]` as sheaves; (b) realizes it by `c : A[ℓ] → G_E` with `p ∘ c` the inclusion, and (divide) gives
`y ∈ ℓD(U_p)`.
(4) Every character `w` of `H³(C(K))` is `inv ∘ H³(C(w′))` for one `w′ : K → M`; (b) realizes `j ∘ w′` on `U_p` by
some `c : A[ℓ] → 𝔾_m`, zero only if `w = 0`; (realize) gives `y ∈ D(U_p)[ℓ]`, zero only if `c = 0`, and for an
extension `E` of `B^t` at `y` some `s` with `p ∘ s = ℓ·id` and `s = i ∘ c` on `A[ℓ]`. So `(j ∘ w′, s, id)` maps
`0 → K → A → A → 0` to the sequence of `E`, the left square commuting on `U_p` and hence as maps of pockets
(2.7 (d)), and 2.8 (b) gives `cap(x)(y) = w(δ(x))` for `x ∈ HC²(A)`, `δ` the connecting map of the first
sequence.
(5) The lock by 2.6 (c): criterion (1) is `cap(ℓx)(y) = cap(x)(ℓy)`; (2): if `cap(x)` vanishes on `D(U_p)[ℓ]`
then `δ(x) = 0` by (4) and 2.6 (a), so `x ∈ ℓ·HC²(A)`; (3) by detection, with `ℓ·y` in the image of `ℓ` and
step (3).
(6) Let `cap` be onto and `x ∈ HC^i(A)` be killed by `ℓ`, the image of some `κ ∈ H^i(C(K))`. For `i > 3`, field
(ii) of Top. For `i = 3` and a character `v` of `HC³(A)`, put `w = v ∘ H³(C(K → A))`: (4) gives `y` with
`cap(x′)(y) = w(δ(x′)) = 0` for every `x′` (two consecutive maps of an exact sequence), so `y = 0` (cap onto,
2.6 (a)), `w = 0` and `v(x) = w(κ) = 0`; hence `x = 0` (2.6 (a)).
(d) Each hypothesis of (c) is a theorem: the extension criteria are AbelianDualityAndLifting §3.6 (e), stated
there over every scheme; the use of the isogeny class in step (1), that `[ℓ]` is étale on `A` and `A[ℓ]` étale
over `U_p`, is AbelianSchemesAndArithmeticModuli §A3.2; the top class is §2.14; the tame class is 1.3 (d).

Status. (a), (b) T1; (c) T1 given its four class hypotheses, the class arguments of the formal library's
exported statement; (d) T1.

*Needs:* §§1.2, 1.3, 1.4, 2.6, 2.7, 2.8, 2.14 and 3.10; AbelianDualityAndLifting §§1.1, 2.3 and 3.6;
AbelianSchemesAndArithmeticModuli §A3.2.

**Checks.**

- *Why `ℓ ≠ p`.* For `ℓ = p` the étale sheaf `μ_p` on `U_p` is `0` while `𝔾_m/𝔾_m^p ≠ 0` on the étale site,
  so the Kummer step (2) fails; the step at `p` is the work of AbelianDualityOnToriPartII.
- *The zero pair.* For `A = D = 0`, `HC²(A) = 0` and `D(U_p) = 0`: the lock holds with `x = 0`, and `HC^i(A) = 0`.
- *Realization over a field.* For `S = Spec 𝔽_q`, `A = ℤ/ℓ` constant, `n = ℓ` and `B = 𝔾_m`, every map of sheaves
  `ℤ/ℓ → 𝔾_m` is `1 ↦ ζ` with `ζ ∈ μ_ℓ(𝔽_q)`, and exactly one homomorphism `A[ℓ] = ℤ/ℓ → 𝔾_m` realizes it, as
  (b) says for étale `A[n]`.

### Examples

- `cap(tr, B)` for the zero pair and at the zero point.
- The calibrated trace on `u = (T, 1)` and on the restriction of a global unit.
- The step at `ℓ` for `A = D = 0`.

### Dependencies

§3.9 uses §§1.1, 1.5, 2.6 and 2.8, AbelianDualityAndLifting §§1.1 and 3.6. §3.10 uses
§§2.6, 2.7, 2.8 and 3.9 and AbelianDualityAndLifting §3.6. §3.11 uses §§1.1, 1.4, 1.5, 2.7 and 2.8 and
SchemeAndStackFoundations §§2.11, 2.15 and 2.16. §3.12 uses §§1.2, 1.3, 1.4, 2.6, 2.7, 2.8, 2.14 and 3.10,
AbelianDualityAndLifting §§1.1, 2.3 and 3.6, and
AbelianSchemesAndArithmeticModuli §A3.2.

## Downstream consumers

Planned roadmaps of the same family use the sections above:

- AbelianDualityOnToriPartII: §§1.1, 1.1 (d), 1.3 (c), 1.4 (b), 1.5, 1.5 (b), 2.6 (a)–(d), 2.8, 2.8 (e), 3.9 (a),
  (b), (d), (e), 3.10 (c)–(e), 3.11 (b)–(d) and 3.12 (c), to prove the test at `p` and the instance of the
  duality class;
- FunctionFieldLeadingTerms: §§1.1, 1.1 (a)–(c), 1.2 (a), 1.3 (a)–(c) and 2.7 (b);
- FunctionFieldLeadingTermsPartII: §§1.5 (a), 1.5 (c), 2.6 (b), 2.8 (a) and 3.9 (e), applying the duality class;
- FunctionFieldLeadingTermsPartIII: §2.6 (b);
- FunctionFieldLeadingTermsPartIV: the formal library's closed terms of the tame, top and duality classes.

DivisorClassesOnSurfacesOverFiniteFields states the end goal; it reaches its joint through the theorem of
Kato and Trihan and does not use this roadmap.

## Provenance: the formal library and the manuscript

The formal library is OAI26lib at commit 25d68c0. Its folder lean/OAI/AlgebraicGeometry/FunctionFieldBSD is
written FF below, with CSC = FF/CompactSupportCohomology, CSD = FF/CompactSupportDuality,
SC = FF/SelmerComplexes, AV = FF/AbelianVarieties, ASM = FF/Assembly/BirchSwinnertonDyer.lean, and TR for the
folder lean/OAI/NumberTheory/Transcendence.

- §1.1: FF/LaurentSeries/Defs.lean (lines 34, 53, 74, 150–151, 204–206); SC/Pocket.lean (29, 60, 78, 95);
  SC/Cospan.lean (42); SC/AGp.lean (24–98); SC/Selmer.lean (40, 56); SC/Condition.lean (23–25); SC/Frame.lean
  (29–74); SC/FrameAPI.lean (78–121); TR/Geo/Cx/Fiber.lean (134–140, 341–343).
- §1.2: CSC/Lisse.lean (20–34); CSC/LisseGen.lean (24, 32, 42, 64, 76); TR/Deep/Et/Gen.lean (30);
  TR/Deep/Lisse/CellEtLisse.lean (37–152); CSC/Strict.lean (46, 61, 81); CSC/Tame.lean (43, 51, 56, 79, 99).
- §1.3: CSC/Pulling.lean (19); CSC/Top.lean (28–46); CSC/TameTheory.lean (37); the tame class is closed at
  ASM lines 174–176 with no class argument.
- §1.4: CSC/Top.lean (46–72); CSC/TopProof.lean (141–157); CSC/Coinv.lean (16–28); CSC/Sea.lean (33–34,
  56–57); CSC/CoinvTheory.lean (86–105). The coinvariants class is closed at ASM lines 272–277 from the
  Hochschild–Serre class at universe `0`, the class of local base change at universe `1` and the class of
  bounds; the top class at ASM lines 279–287 from the coinvariants class, the Hochschild–Serre class, the
  classes of bounds and of the compact-support bridge (which FunctionFieldLeadingTerms states), the curve
  class of TwistedBundlesAndHermitianPencils (its §2.1 (a), the trace isomorphism on curves) and the tame
  class.
- §1.5: SC/Units.lean (22–80); CSD/High.lean (16, 22); CSD/Pic.lean (45); CSD/Trace.lean (32).
- §2.6: CSD/Circ.lean (14–135); CSD/Splits.lean (18–58); CSD/Lock.lean (18–98).
- §2.7: CSD/Kernel.lean (15, 66, 71); CSD/Torsion.lean (12, 52, 66, 71); CSD/Tame.lean (17, 23, 28);
  CSD/TameExact.lean (16, 20, 24); SC/PocketAdd.lean (26, 82, 132, 151); CSC/PullingAPI.lean (24–54);
  CSC/Arrow.lean (17, 29); CSD/Pulling.lean (57).
- §2.8: CSD/Extension.lean (15, 24, 28); TR/MixedTate/AV/Motive.lean (76); TR/MixedTate/AV/ExtLift.lean (36,
  63); CSD/HC.lean (19–69); CSD/Sections.lean (18, 51); CSD/End.lean (17–147); CSD/ShortExact.lean (18, 32,
  45); CSD/ExactFour.lean (16–108); CSD/High.lean (30, 45, 56); SC/AGpAPI.lean (67, 72).
- §3.9: CSD/Spec.lean (40–64: trace, calibration, pairing, compatibility, duality and the class);
  TR/PeriodRelations/PadicHeights/IntegralFrame.lean (127–134, 136, 147); FF/Biextensions/Pic.lean (21, 27);
  CSD/Duality.lean (110, 121, 137, 150). The duality class is closed at ASM lines 295–311 by the instance of
  AbelianDualityOnToriPartII with fourteen class arguments; of them the statements of this part take, away
  from `p`, (RE), the tame class, the top class, the isogeny class and the extension criteria. The extension
  criteria are closed at ASM lines 289–293 from (Rig) and the class of the dual of AbelianDualityAndLifting
  §2.4.
- §3.10: CSD/Pair.lean (32, 40, 52, 76, 85, 87, 91, 99); FF/Biextensions/Skein.lean (34, 78); CSD/Rich.lean (18,
  24, 40); CSD/Watch.lean (20–38).
- §3.11: CSD/Cup.lean (28, 60, 80, 107); CSD/Trace.lean (40, 49, 56, 69, 79, 89, 100, 120, 142, 153): `(W_p)` at
  line 49, the existence of a calibrated trace at line 142 (given (RE) at universe `0`, the top class, the tame
  class, `(W_p)` and `h`), richness at line 153.
- §3.12: CSD/Full.lean (64, 83); CSD/Realizes.lean (20–61); AV/ExtensionSpec.lean (18–32); AV/IsogenySpec.lean
  (69); CSD/Away.lean (46–192), the exported statement at lines 175–180.
- §§1.13 and 2.14, and the clauses 1.3 (e), 3.11 (e) and 3.12 (d), have no counterpart in the formal library.

*The manuscript.* OAI26TCD, §13.2.1 (p. 64), takes duality on the open set of good reduction from its
references: Suzuki, *Duality for cohomology of curves with coefficients in abelian varieties*, Proposition
3.2.1 and Theorem 3.1.3 (the `p`-part, through groups of height one and their duals), and Milne, *Arithmetic
Duality Theorems*, III, Lemma 8.1 (p. 289) and Appendix B; its Theorem 1.2 (p. 2) is where that chain ends.
The differences, one line each:

- the manuscript works on the open set of the base where `A` has good reduction; the formal library on the
  torus over `𝔽_p` only;
- the manuscript's coefficients are the finite groups `A[n]` and `A^∨[n]` for arbitrary `n`; the library's are
  sheaves of points on the étale site;
- the manuscript's compact supports are those of Suzuki's text, which it says localization gives again after
  completion; the library's are the fibre of restriction to the two Laurent ends;
- the manuscript pairs, over algebraically closed constants, `H^i(U, N^D)` with `H^(2−i)_c(U, N)` for `N` killed
  by `m` prime to `p`; the library pairs `HC²(A)` with `D(U_p)` through extension boundaries, with Splits;
- the manuscript's trace is the degree modulo `m` after extension by zero; the library's is the calibrated
  trace of §3.11.

## Scope and ownership

This roadmap owns the duality statement for abelian schemes over the torus in the formal library's form
(3.9), the pairing from extension boundaries (3.10), the calibrated trace (3.11), the step at every prime
`ℓ ≠ p` (3.12), the algebra of characters, splittings and locks (2.6), torsion pockets (2.7), extensions and
their compact sequences (2.8), lisse, pulling and tame coefficients (1.2, 1.3), the top-degree and
coinvariants statements (1.4), with the proof of the first (2.14), the units and Pic statements of 1.5, and
the comparison of the compact complex with compact-support étale cohomology on the torus (1.13).

Four general statements on the routes above belong to the subjects of their suppliers and are sections the
roadmap adds to them (supplier contracts below): EtaleCohomologyFoundations §F.0.A3 (the specialization
criterion for finite locally constant sheaves) and §F.9 (compact support on an open curve as a fibre over
the henselian local fields); ArithmeticGaloisDuality §R02.4.9 (top-degree duality on an open curve over a
finite field, in étale form) and §R02.4.10 (a trace on `H³_c` of `𝔾_m` calibrated on cup products of local
units).

Stated by other roadmaps and cited above: the torus, its ends and the end maps (NeronModelsAndHeights §1.1);
the geometric rings, `φ` and the principal ideal property of `K[T, T⁻¹]` (CrystalsAndSyntomicWindows §1.1,
with Tau Ceti's `LaurentPolynomial.instIsPrincipalIdealRing` already in the library); complexes and fibres,
frames and good frames, `cup_n` and its naturality, pockets and their compact complexes, the pockets of a
commutative group, conditions, the compact frame and `endPair` (CrystalsAndSyntomicWindowsPartVI §1.1);
commutative groups over a base, dual pairs, the isogeny statements, the dual, biextensions with their
classes and flips, bends, row extensions, the extension criteria and (Rig) (AbelianDualityAndLifting §§1.1,
2.3, 2.4 and 3.6, and its Conventions); the étale sheaf of a commutative group
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.2); torsion of cohomology above the non-torsion locus and the Frobenius fibre sequence over a finite field
(the sections DivisorClassesOnSurfacesOverFiniteFieldsPartIII writes into SchemeAndStackFoundations Layer 2
and GaloisActionOnEtaleCohomology Layer 2), which enter here as the named statement (RE) and as the source of
the hypothesis `h`; Hilbert 90, Gabber's theorem, étale cohomology of fields and limits, Hochschild–Serre for
profinite Galois coverings and `𝔾_m` on curves (SchemeAndStackFoundations §§2.11, 2.15, 2.16). Already in the
library: the character module into `ℚ/ℤ` and its injectivity (Mathlib `CharacterModule`), the duality of finite
abelian groups (Mathlib `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`), Pic of a GCD domain (Mathlib's
instance on `CommRing.Pic`), the comparison of line bundle classes with `CommRing.Pic` (Tau Ceti
`TauCeti.AlgebraicGeometry.LineBundleClass.specEquivPic`).

AbelianDualityOnToriPartII owns the step at the characteristic: local laws on the torus over the prime field,
the residue character of vector groups, the Verschiebung and Frobenius steps, the statement `(W_p)` as a
section of its own, and the instance of the duality class. The classes of bounds and of the compact-support
bridge belong to FunctionFieldLeadingTerms, and the curve class to TwistedBundlesAndHermitianPencils; they
enter the formal library's term for the top class, which §2.14 replaces.

This roadmap does not treat the duality for abelian schemes over open curves over finite fields in its
standard form (Milne, *Arithmetic Duality Theorems*, II, Theorem 5.2, p. 199), nor the goodness of the compact
frame of `𝔾_m`, which the duality class and §3.11 take as the hypothesis `h`.

## Exact supplier contracts

### From Mathlib

- `AlgebraicGeometry.Scheme.smallEtaleTopology`, `CategoryTheory.Sheaf.H`,
  `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale` (stalks at geometric points detect isomorphisms).
- `LaurentPolynomial` and `LaurentSeries` (with the order of a Laurent series), for `G_p`, `G_k`, `L_p`.
- `AddCircle`, `CharacterModule`, `CharacterModule.dual_surjective_of_injective`,
  `CharacterModule.exists_character_apply_ne_zero_of_ne_zero`, `CharacterModule.eq_zero_of_character_apply`
  (Algebra/Module/CharacterModule.lean), and `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`
  (GroupTheory/FiniteAbelian/Duality.lean).
- `CommRing.Pic` and its instance of subsingleton for GCD domains (RingTheory/PicardGroup.lean).
- The five and four lemmas `AddMonoidHom.bijective_of_surjective_of_bijective_of_bijective_of_injective` and
  `AddMonoidHom.injective_of_surjective_of_injective_of_injective` (Algebra/FiveLemma.lean).

### From Tau Ceti

- `AlgebraicGeometry.Scheme.GmEtale` (the étale sheaf of units).
- `CategoryTheory.Sheaf.IsLocallyConstantIn` (locally constant sheaves on a site).
- `TauCeti.IsStrictlyHenselianLocalRing` (RingTheory/Henselian/Strict.lean).
- `LaurentPolynomial.instIsPrincipalIdealRing` (`K[T, T⁻¹]` is a principal ideal ring for every field `K`).
- `TauCeti.AlgebraicGeometry.LineBundleClass.specEquivPic` and
  `TauCeti.AlgebraicGeometry.LineBundleClass.subsingleton_spec` (line bundle classes on an affine scheme).
- `TauCeti.AlgebraicGeometry.AbelianScheme`.
- For the routes of the two sections this roadmap adds to ArithmeticGaloisDuality:
  `TauCeti.FiniteField.galoisGroupEquivZHat` (FieldTheory/Finite/GaloisZHat.lean: the absolute Galois group
  of a finite field is `Ẑ`, the arithmetic Frobenius going to the generator),
  `TauCeti.zHat.cohomologicalDimension_eq_one` and
  `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion`
  (Topology/Algebra/Group/Profinite/ZHat/CohomologicalDimension.lean: continuous cohomology of `Ẑ` with
  discrete primary torsion coefficients vanishes above degree `1`, and with discrete torsion coefficients in
  degree `2`).

### From TauCetiRoadmap.EtaleCohomologyFoundations

§F.0.1 (locally constant sheaves, geometric points and stalks), §F.0.2 (finite étale covers), §F.2.5
(compact-support cohomology `RΓ_c(X, K) = RΓ(Spec k, Ra_!K)` for separated finite-type `a : X → Spec k`, on
torsion coefficients, computed through a compactification), §F.3 (`affineArtinVanishing`, finiteness), §0.7
(the localization triangle `j_!j^*K → K → i_*i^*K`) and §0.11 (the trace and curve duality over a base), as
stated there. This roadmap adds two sections:

- **§F.0.A3 (end of Layer EC.2), the specialization criterion.** Let `X` be a scheme every quasi-compact open
  of which has finitely many irreducible components (for instance a locally noetherian scheme). For geometric
  points `s` of `X` and `t` of the strict localisation `Spec O^sh_(X,s)`, the *specialization map*
  `sp : F_s → F_t` of an étale sheaf of sets `F` sends the class of a section over an étale neighbourhood of
  `s` to its class at the lift of `t` that the strict localisation gives (Stacks, Section 59.75, Tag 0GJ2);
  it is natural in `F`. Then `F` is finite locally constant if and only if all stalks of `F` are finite and
  all specialization maps are bijective (Stacks, Lemma 59.75.5, Tag 0GJ7), and the same holds for sheaves of
  `Λ`-modules with finite stalks (Lemma 59.75.6, Tag 0GKC). The locally noetherian case is the form 1.2 (b)
  uses. Route: where `F` is constant, a specialization map is the identity of its value. Conversely, finitely
  many sections over an étale neighbourhood `V` of `s` give a map from the constant sheaf on the stalk at `s`,
  bijective at `s`; the set of points of `V` where it is bijective on stalks is stable under generization and
  specialization, since the specialization maps are bijective; after shrinking `V` to an affine on which
  every irreducible component passes through the image of `s`, this set is all of `V`, and `F` is constant
  there. A constructible sheaf of sets on a noetherian scheme has finite stalks, so this answers the
  half of EtaleHomotopyTypes' request (its section 3.8a) on specialization maps.
- **§F.9 (end of Layer EC.5), compact support on an open curve as a fibre.** Let `k` be a field, `X` a proper
  `k`-scheme, `x_1, …, x_r` closed points of `X` whose local rings are discrete valuation rings,
  `j : U → X` the open complement of these points, and `F` a torsion abelian sheaf on `U_ét`. Then
  `RΓ_c(U, F)` is, naturally in `F`, the fibre of `RΓ(U, F) → ⊕_i RΓ(Spec K^h_i, F)`, `K^h_i` the fraction
  field of the henselisation of `O_(X, x_i)`. (Milne, *Arithmetic Duality Theorems*, II, Lemma 2.4 and
  Proposition 2.3 (d), pp. 166–167, over a finite field and for every sheaf.) Route: `RΓ_c(U, F) = RΓ(X, j_!F)`
  through the compactification `X` (§F.2.5). The localization triangle of §0.7 for `K = Rj_*F`, with
  `j^*Rj_*F = F`, gives the fibre of `RΓ(U, F) → RΓ(Z, i^*Rj_*F)`, `Z = {x_i}`, using
  `RΓ(X, i_*−) = RΓ(Z, −)` (SchemeAndStackFoundations §2.11, `finite_pushforward_exact`). `Rj_*F` is bounded
  below with torsion cohomology sheaves, so Gabber's theorem for the henselian pairs `(O^h_(X,x_i), m)`
  (SchemeAndStackFoundations §2.15, `gabber_affine_proper_base_change`), applied to each cohomology sheaf and
  assembled by the hypercohomology spectral sequence, gives
  `RΓ(x_i, i^*Rj_*F) = RΓ(Spec O^h_(X,x_i), Rj_*F) = RΓ(Spec K^h_i, F)`, the last by SchemeAndStackFoundations
  §2.15 (`etale_cohomology_limits`), the part of `Spec O^h_(X,x_i)` over `U` being `Spec K^h_i`.

### From TauCetiRoadmap.ArithmeticGaloisDuality

§R02.4.5 (finite compact support and Poitou–Tate duality for global function fields in Galois form, with the
invariant map on `H³_c(G_(F,S), μ_m)`), §R02.2.1, §R02.2.3a (`H¹` of a procyclic group) and §D7.5, as stated
there. This roadmap adds two sections at the end of Layer R02.4:

- **§R02.4.9, top-degree duality on an open curve over a finite field.** Let `U` be a smooth geometrically
  connected affine curve over `𝔽_q`, `k̄` an algebraic closure of `𝔽_q`, `ℓ ≥ 1` an integer prime to `q`, and
  `F` a lisse sheaf on `U_ét` killed by `ℓ` whose stalks are free over `ℤ/ℓ` (automatic for `ℓ` prime). Then
  `H^i_c(U, F)` (EtaleCohomologyFoundations §F.2.5) is finite for every `i` and `0` for `i > 3`;
  `H³_c(U, μ_ℓ)` has `ℓ` elements; the map `Hom(F, μ_ℓ) → Hom(H³_c(U, F), H³_c(U, μ_ℓ))` given by functoriality
  is bijective, naturally in `F`; `H³_c(U, F)` is the group of coinvariants of the Frobenius of `k̄` over `𝔽_q`
  on `H²_c(U_k̄, F)`, naturally in `F`; and `H²(U_k̄, F) = 0`. (Milne, *Arithmetic Duality Theorems*, II,
  Theorem 3.1 and Corollary 3.3, p. 177, where compact support is the fibre over the henselian local fields.)
  Route: `H^i_c(U, F) = H^i(Spec 𝔽_q, Ra_!F)` for `a : U → Spec 𝔽_q`; through EtaleCohomologyFoundations §F.2.5
  (field-extension exchange) the geometric stalk of `H^b(Ra_!F)` is `H^b_c(U_k̄, F)`, and the hypercohomology
  spectral sequence `H^a(Gal(k̄/𝔽_q), H^b_c(U_k̄, F)) ⇒ H^(a+b)_c(U, F)` (SchemeAndStackFoundations §2.15,
  `etale_galois_comparison`) has two columns. Indeed `Gal(k̄/𝔽_q)` is `Ẑ`, the arithmetic Frobenius going to
  the generator (Tau Ceti `TauCeti.FiniteField.galoisGroupEquivZHat`); `H⁰` is the invariants and `H¹` the
  coinvariants (§R02.2.3a); and `H^a = 0` for `a ≥ 2`, because the coefficients are discrete and killed by
  `ℓ`, hence finite direct sums of their primary parts, and `Ẑ` has cohomological dimension one (Tau Ceti
  `TauCeti.zHat.cohomologicalDimension_eq_one`; in degree `2` for every discrete torsion module,
  `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion`). For the trivial module `ℤ/2` the
  three groups are `ℤ/2`, `ℤ/2` and `0`; §R02.2.3a alone gives only the middle one. So the spectral sequence
  gives `0 → H^(i−1)_c(U_k̄, F)_φ → H^i_c(U, F) → H^i_c(U_k̄, F)^φ → 0`. `H^i_c(U_k̄, F)` is finite
  (EtaleCohomologyFoundations §F.3, `RΓ_c(U_k̄, F) = RΓ(X_k̄, j_!F)` on the proper curve) and `0` for `i > 2`
  (EtaleCohomologyFoundations §F.3.0), whence finiteness, vanishing above `3` and `H³_c(U, F) = H²_c(U_k̄, F)_φ`.
  Curve duality (EtaleCohomologyFoundations §0.11, `d = 1`, `Λ = ℤ/ℓ`, `F` locally free over `Λ` hence of
  finite Tor amplitude) makes `H²_c(U_k̄, F)` dual to `H⁰(U_k̄, Hom(F, μ_ℓ)) = Hom(F_k̄, μ_ℓ)`, the pairing being
  cup product followed by the trace `H²_c(U_k̄, μ_ℓ) ≅ ℤ/ℓ` (`U_k̄` connected); §0.11 is stated over the base
  `Spec 𝔽_q` with base change, so duality and trace commute with `φ`, which acts trivially on `ℤ/ℓ`. Taking
  `φ`-coinvariants on one side and `φ`-invariants on the other, with `Hom(F_k̄, μ_ℓ)^φ = Hom(F, μ_ℓ)`
  (SchemeAndStackFoundations §2.15), gives the duality; for `F = μ_ℓ`, `H³_c(U, μ_ℓ) = (ℤ/ℓ)_φ = ℤ/ℓ`. Finally
  `H²(U_k̄, F) = 0` by EtaleCohomologyFoundations §F.3 (`affineArtinVanishing`), `U_k̄` being affine of
  dimension one.
- **§R02.4.10, a trace on `H³_c` of `𝔾_m` calibrated on cup products of local units.** Let
  `U = X ∖ {x_1, …, x_r}`, `r ≥ 1`, be a smooth geometrically connected affine curve over `𝔽_q`, `X` its smooth
  compactification, with `H¹(U_k̄, 𝔾_m) = 0` (for instance `U = 𝔾_m`), `K̂_i` the complete fraction fields at
  the `x_i`, and `RΓ_c(U, 𝔾_m)` the fibre of `RΓ(U, 𝔾_m) → ⊕_i RΓ(Spec K̂_i, 𝔾_m)` (a definition, `𝔾_m` not
  being torsion). Let `C̄` be the same fibre over `k̄` with the rings `K̂_i ⊗ k̄`, `φ` the Frobenius of `k̄` over
  `𝔽_q` acting on `C̄`, `W` the fibre of `1 − φ` on `C̄`, and `h : RΓ_c(U, 𝔾_m) → W` the map base change gives.
  The fibre of a map `f : P → Q` of complexes has terms `P^i ⊕ Q^(i−1)`, differential
  `(x, y) ↦ (dx, f x − dy)` and connecting map `y ↦ (0, −y)`, and `P/n` is the fibre of `n·id_P`. Prove
  first that for every `n ≥ 1`, `h/n` is a
  quasi-isomorphism: on each term of the fibre, the Hochschild–Serre spectral sequence of the profinite
  Galois covering with group `Ẑ` (SchemeAndStackFoundations §2.15; Tau Ceti
  `TauCeti.FiniteField.galoisGroupEquivZHat`) for the complex `𝔾_m/n` has two columns, its coefficients being
  discrete and killed by `n` (multiplication by `n` on a fibre of `n·id` is null-homotopic), so that their
  cohomology vanishes above degree `1` by Tau Ceti `TauCeti.zHat.cohomologicalDimension_eq_one`, as in
  §R02.4.9; and the five lemma on the resulting short exact sequences compares the two sides. For `n ≥ 1`,
  `cup_n : H¹_c(U, 𝔾_m) → H³_c(U, 𝔾_m)` is the composite of base change `H¹_c(U, 𝔾_m) → H¹(C̄)`, the
  connecting map `H¹(C̄) → H²(W)` of the fibre of
  `1 − φ`, the connecting map `H²(W) → H³(W/n)`, the inverse of `H³(h/n)` and the projection
  `H³(RΓ_c(U, 𝔾_m)/n) → H³_c(U, 𝔾_m)`. Then there is an additive `tr : H³_c(U, 𝔾_m) → ℚ/ℤ` with
  `tr(cup_n(∂u)) = Σ_i deg(x_i)·ord_i(u_i)/n` for every `n` and every family of local units `u_i ∈ K̂_i^×`, `∂`
  the connecting map; and if the `deg(x_i)` have greatest common divisor `1`, `tr` takes, for every `n`, the
  value `1/n` on a class killed by `n` (namely `cup_n(∂u)` for `u` of total degree `1`). (Milne,
  *Arithmetic Duality Theorems*, II, Proposition 2.6, p. 169, computes `H³_c(U, 𝔾_m) = ℚ/ℤ` with henselian local
  fields; the statement here is existence only, and the trace is not identified with the invariant map of
  §R02.4.5, which is for `μ_m`.) Route: `H²(U_k̄, 𝔾_m) = 0` (SchemeAndStackFoundations §2.16); `H¹` of `𝔾_m` on
  the geometric local terms is `0` (SchemeAndStackFoundations §2.11, `hilbert90`, on products of fields, with
  §2.15, `etale_cohomology_limits`), so `H²(C̄) = 0`. `H²_c(U, 𝔾_m)` injects into `H²(U, 𝔾_m)`, which is torsion
  by the Hochschild–Serre sequence of `U_k̄ → U` (SchemeAndStackFoundations §2.15), `H^b(U_k̄, 𝔾_m) = 0` for
  `b ≥ 1` and the torsion of positive-degree cohomology of a profinite group (Stacks, Lemma 59.57.6, Tag
  0DV3). The degree on `H¹(C̄)` is the sum of orders at the geometric points over the `x_i` (`deg(x_i)` of them
  over `x_i`, each with the order of `u_i`); it is well defined because the global units of `U_k̄` have degree
  `0` on `X_k̄` and `H¹(U_k̄, 𝔾_m) = 0` makes `∂` onto `H¹(C̄)`; `φ` permutes the geometric points over each
  `x_i`. So `H¹(C̄) → H²(W)` is onto with kernel the image of `1 − φ`, and the degree induces
  `deg : H²(W) → ℤ`, zero on the image of the torsion group `H²_c(U, 𝔾_m)`. The trace: the connecting map
  `δ_h : H²(W) → H³(fibre h)` has kernel the image of `H²(h)`, on which `deg` vanishes, so `−deg` defines an
  additive map on the image of `δ_h`, which extends to `w : H³(fibre h) → ℚ` (`ℚ` is divisible). The kernel of
  the projection `π_* : H³(fibre h) → H³_c(U, 𝔾_m)` is the image of `δ_h`, where `w` takes integer values, so
  `w` modulo `ℤ` descends to the image of `π_*` and extends to `tr` (`ℚ/ℤ` is divisible). The formula: given
  `x ∈ H¹_c(U, 𝔾_m)`, let `z ∈ H²(W)` be its image under the first two maps of `cup_n`, and `a` the class in
  `H³(RΓ_c(U, 𝔾_m)/n)` whose image under `H³(h/n)` is the image `[(0, −z)]` of `z` in `H³(W/n)`, so that
  `cup_n(x)` is the image of `a`. Write `a = [(a₁, a₂)]` with `da₁ = 0` and `da₂ = n·a₁`, and `z` also for a
  cocycle of its class; then `(h(a₁), h(a₂)) − (0, −z) = d(u₁, u₂)` for some `(u₁, u₂)`, that is,
  `h(a₁) = du₁` and `h(a₂) + z = n·u₁ − du₂`. The class `t = [(a₁, u₁)] ∈ H³(fibre h)` has `π_*(t) = cup_n(x)`,
  and `(0, −z) + n·(a₁, u₁) = d(a₂, −u₂)`, so `δ_h(z) = −n·t`. Hence `n·w(t) = −w(δ_h(z)) = deg(z)` and
  `tr(cup_n(x)) = w(t) = deg(z)/n` modulo `ℤ`; for `x = ∂u`, `deg(z) = Σ_i deg(x_i)·ord_i(u_i)`. Finally
  `n·cup_n(x) = 0`, since the projection `H³(RΓ_c(U, 𝔾_m)/n) → H³_c(U, 𝔾_m)` followed by multiplication by
  `n` is zero (two consecutive maps of the long exact sequence of the fibre of `n·id`); for `u` of total
  degree `1`, which exists when the `deg(x_i)` have greatest common divisor `1`, the class `cup_n(∂u)` is
  killed by `n` and has trace `1/n`.

### From TauCetiRoadmap.SchemeAndStackFoundations

§2.1 (pull-back and direct image on étale sites, with their adjunction), §2.11 (`hilbert90`,
`finite_pushforward_exact`), §2.15 (`gabber_affine_proper_base_change`, `etale_galois_comparison`,
`etale_cohomology_limits`, `hochschildSerre_galois_covering`) and §2.16 (`curve_Gm_cohomology`: for a smooth
curve over an algebraically closed field, `H^q(X, 𝔾_m) = 0` for `q ≥ 2`), as stated there.

### From TauCetiRoadmap.DefectOfValuedFields

§4.1, as stated there: a henselian valued field is separably algebraically closed in its completion, and a
separable polynomial over the completion has the splitting field of every polynomial over the field close
enough to it; so restriction of absolute Galois groups from the completion to the henselian field is an
isomorphism.

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A3.2, as stated there: for an abelian scheme of relative dimension `g` and `n ≠ 0`, `[n]` is finite locally
free of rank `|n|^(2g)` and étale where `n` is invertible, and `A[n]` is finite étale there.

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII

§1.2, as stated there: for a commutative group scheme `A` over a locally noetherian `S` and `s : X → S`, the
sheaf `A_s` on `X_ét` of `S`-morphisms to `A`, with its sections and stalks (clause (a): the stalk at a
geometric point is the group of points over the strict localisation), functoriality in homomorphisms (b) and
pull-back along morphisms over `S` (c). This roadmap also cites in prose the two sections that roadmap writes
into SchemeAndStackFoundations Layer 2 (torsion of cohomology above the non-torsion locus) and
GaloisActionOnEtaleCohomology Layer 2 (the Frobenius fibre sequence over a finite field), which define (RE) and
the source of `h`.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVI

§1.1, as that roadmap states it: complexes of abelian groups and fibres with the sign of the Conventions
above (its opening paragraph); frames and good frames (a), the cup product `cup_n` (b) and its naturality
and commutation with connecting maps (c); pockets, their compact complexes `C(F)`, and the short exact
sequences of compact complexes that short exact sequences of pockets give, whence the long exact sequences
(e); the pockets of a commutative group with the base and Frobenius arrows, and the ends `tip_v` (f);
conditions (g); the compact frame and its end classes, written `endPair` here as in the formal library (i).
Assumed of them: the complexes of a pocket's terms compute Mathlib's `CategoryTheory.Sheaf.H` (that
roadmap's Conventions take them to be the Godement complexes of global sections on Mathlib's small étale
site of the section of SchemeAndStackFoundations Layer 2 on Godement cochains, whose comparison with sheaf
cohomology is part of that section), and maps of pockets act termwise and additively.

### From TauCetiRoadmap.CrystalsAndSyntomicWindows

§1.1, as that roadmap states it: (a) the algebraic closure `k`, the ring `G_k`, the field `L_k` of series
returning under the coefficientwise Frobenius, the constant extensions and the geometric Frobenius `φ`;
(b) `K[T, T⁻¹]` is a principal ideal domain for every field `K`.

### From TauCetiRoadmap.NeronModelsAndHeights

§1.1, as that roadmap states it: (a) `G_p`, `L_p`, the signs of the ends and the end maps `ι_v`; (b) the torus
as the complement of `0` and `∞` in `ℙ¹` over `𝔽_p`, the two ends being closed points of degree one.

### From TauCetiRoadmap.AbelianDualityAndLifting

As that roadmap states them: its Conventions, commutative groups over a base (commutative group objects,
separated and of finite type), their homomorphisms and points, and (Rig), holding there over every base;
§1.1 (a) the comparison of projective abelian schemes with the formal library's abelian varieties (a3);
§1.1 (b) dual pairs, a dual pair of projective abelian schemes being one in the formal library's sense;
§2.3 the isogeny statements, among them (étale multiplication); §2.4 the dual; §3.6, its opening paragraph
and (a), biextensions by `𝔾_m`, their classes and flips; §3.6 (b) bends; §3.6 (c) classes and the existence
of bends; §3.6 (d) row extensions, with the maps along bends and the Baer sum; §3.6 (e) the extension
criteria (divide) and (realize), over every scheme.

## References

- [OAI26lib] OpenAI, Formal library accompanying the OpenAI Math Release preprints (github.com/openai/math,
  folder lean/OAI), commit 25d68c0, 2026. Machine-written, not refereed; read as text.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint, December 19, 2026
  edition (github.com/openai/math). Not peer reviewed.
- [MilneADT] J. S. Milne, *Arithmetic Duality Theorems*, second edition, BookSurge, 2006; electronic version on
  the author's page.
- [Stacks] The Stacks project authors, *The Stacks project*, Chapter 59: Étale Cohomology.
- [Suz20] T. Suzuki, *Duality for cohomology of curves with coefficients in abelian varieties*, Nagoya Math. J.
  240 (2020), 42–149; arXiv:1803.09291v4.
