Verdict: part-ii
Name: IntegralClosureOfIdealsAndReductionsPartII
Base: IntegralClosureOfIdealsAndReductions
Owner: none

# IntegralClosureOfIdealsAndReductions, Part II: valuations, Rees valuations, multiplicity and normalized blow-ups

The base roadmap `TauCetiRoadmap/IntegralClosureOfIdealsAndReductions` is an open pull request
(#4514, opened 2026-12-07, labelled awaiting-review, by another author). It builds the integral
closure of an ideal with its basic laws (§§1.1–1.6), the fibre cone, the analytic spread, the
Northcott–Rees count and the generator bound (§§2.1–2.3), Rees's characterization of analytically
unramified local rings with the finiteness of the integral closure of the Rees algebra (§§3.1–3.3),
and the invariance of multiplicity under integral closure (§4.1). Its section "Scope and ownership"
names what it leaves out: Rees's converse multiplicity theorem, the inequalities
`ht I ≤ ℓ(I) ≤ dim R`, Rees valuations and the valuative criterion. The filed target opens with
"beyond IntegralClosureOfIdealsAndReductions" and is built from exactly those items, then carries
the same theory to graded, relative and scheme forms, base change and normalized blow-ups. It
continues the base in the same direction, so it is that roadmap's Part II.

**Name.** The board names a Part II `<Base>PartII` and drops the suggested name (as with
`LieGroupsPartII` and `EllipticCurveModularityImaginaryQuadraticPartII`). The roadmap folder will be
`TauCetiRoadmap/IntegralClosureOfIdealsAndReductionsPartII/`; this job's files stay in
`packages/ReesValuationsAndNormalizedBlowUps/`. Three sibling targets on the board (WeightedBlowUps,
NormalizedLinksAndModelFunctions, ConeComplexesAndSubdivisions) already cite "ReesValuationsAndNormalizedBlowUps
Layer x (y)" by the filed item labels. The design keeps a table from the filed labels (Layer 0 (a)
to Layer 7 (j)) to its own section numbers, and the sibling designs cite the new name.

**Input.** The full filed statement (issue #26489 of the board) is the design's input. Its
statements, hypotheses and locators were checked on a sample (listed in the report) and are
careful. The corrections, generalisations and settled marks below take precedence over it.

## Scope

**Owned here.** Statements are at the generality of their sources, with hypotheses written in each.

1. *Graded, relative and sheaf forms of integral closure.* The graded integral closure of
   `ℕ^d × ℤ^e`-graded rings; the integral closures of the extended Rees algebra `R[It, t⁻¹]` and of
   multi-Rees algebras; the integral closure `J‾` of an `R`-submodule `J` of an `R`-algebra `S`
   (so that the base's closure is the case `S = R`, TorsionCohomologyInfrastructure §0.7 the case of
   `IS` in a finite algebra, and Lipman's completion the case of a submodule of a function field);
   quasi-coherence of integral closures of graded `𝒪_X`-algebras and of ideal sheaves.
2. *Laws beyond the base.* Localization, reduction to `R_red`, contraction along integral
   extensions, persistence and preimages, colons, the module criteria, principal and invertible ideals
   in normal rings and schemes, monomial ideals (convex hull, Reid–Roberts–Vitulli).
3. *Valuative theory.* The valuative criterion in its ring, Noetherian, ideal-inclusion and scheme
   forms; existence of discrete valuation rings; minima of valuations on ideals; the consequences of
   HS §6.8; valuation ideals; the asymptotic Samuel function.
4. *Reductions and analytic spread beyond the base.* Reduction numbers, the behaviour of reductions
   under maps, minimal reductions, dimensions of Rees algebras and of `gr_I(R)`,
   `ht I ≤ ℓ(I) ≤ dim R`, the passage to `R(X)`.
5. *Finiteness.* The stability criterion for the integral closure of `R[It]`, the remaining
   condition of Rees's characterization, Rees's theorem on finitely generated birational algebras,
   permanence of analytic unramifiedness, the Nagata form for finitely generated subalgebras of
   `R[t₁, …, t_k]` and its sheaf form, the integral closure of `R[It]` in its total ring of fractions.
6. *Rees valuations.* Existence, uniqueness and construction; the asymptotic Samuel function as a
   minimum of Rees valuations; asymptotic primes (Ratliff); centres and analytic spread (McAdam,
   Burch); Ratliff's characterization of locally formally equidimensional rings; divisorial
   valuations; products, polynomial extensions, monomial ideals; rational powers.
7. *Multiplicity.* Rees's multiplicity theorem and Böger's theorem, the Cohen–Macaulay colength
   formula for minimal reductions; the j-multiplicity criterion only as below (Risks 3).
8. *Base change.* Normal ring homomorphisms; integral closure of ideals and of rings along smooth
   maps (any rings), along normal maps of Noetherian rings, and under completion; the limiting
   examples.
9. *Normalized blow-ups.* Definition, universal property, normalization of blow-ups, the Rees
   algebra description, reading `I‾` and `(Iⁿ)‾` on the normalized blow-up, complete and contracted
   ideals (Lipman), normal ideals, dependence on the integral closure only, normalized blow-ups as
   blow-ups, towers and their pullback and descent along regular and normal morphisms.
10. *Foundations nobody owns* (found in no roadmap on main, at any open head, in Mathlib or in Tau
    Ceti): Krull domains with the Mori–Nagata theorem (HS 4.10.1–4.10.5), needed for the
    construction of Rees valuations when the integral closure is not Noetherian; formally
    equidimensional Noetherian local rings, those whose completion is equidimensional (HS B.4.1,
    B.4.2, B.4.8, B.5.2), with the Dimension Formula theorem of Ratliff: a Noetherian domain is
    universally catenary iff it satisfies the dimension formula iff it is locally formally
    equidimensional (HS B.5.1). They are needed for Rees's and Böger's theorems and for 6 above.
    The filing asks for them "from SchemeAndStackFoundations §0.20 and §0.16, once amended", but no
    such amendment exists or is filed. They are owned here, at the generality of HS, and recorded as
    candidates for SchemeAndStackFoundations; if an amendment lands before the design, they are
    imported instead. Definitions and the parts that use no integral closure of ideals go in a
    first layer; the implication from the dimension formula to local formal equidimensionality in
    HS B.5.1 is proved there through Mori–Nagata and HS 5.4.5, so it comes after 6. Tau Ceti's
    universally catenary rings (`TauCeti/RingTheory/UniversallyCatenary.lean`) are reused.
    DeformationAndDerivedPatchingAlgebra §3.13's `FormallyUnmixed` (every associated prime of the
    completion, embedded ones included, has full dimension) is stronger than formal
    equidimensionality (minimal primes of the completion only). The design proves that it implies
    formal equidimensionality and does not define a second unmixedness predicate.

**Imported, never restated.** The base: Conventions (`IsIntegralOverIdeal`, `idealIntegralClosure`,
`IsReductionOf`, `IsMinimalReductionOf`, `fibreCone`, `analyticSpread`, analytically unramified),
§§1.1–1.6, 2.1–2.3, 3.1–3.3, 4.1. Since the base is not in the library, the Part II's
`Suggested.lean` copies the base's definitions byte for byte, as the base does for
DeformationAndDerivedPatchingAlgebra's. The Hilbert–Samuel theory (PadicLocalLanglandsForGL2Qp
§0.5, DeformationAndDerivedPatchingAlgebra §§3.11–3.13). Normalization of schemes
(AlgebraicModuliForArithmeticGeometry §5.4, Mathlib `Scheme.Hom.normalization`). The blow-up
(Tau Ceti `Scheme.IdealSheafData.blowup`, `blowupToBase`, `Ideal.affineBlowup`, affine charts,
universal property `blowupLift`).

**Not here** (as filed, confirmed): the Briançon–Skoda theorem, tight closure, Lipman–Sathaye and
adjoint ideals; Zariski's theory of complete ideals in dimension two (HS 14.4.4, 14.4.8);
joint reductions and mixed multiplicities; integral closure of modules and Buchsbaum–Rim
multiplicity; algorithms. Rees algebras of filtrations as objects, weighted blow-ups and valuative
ℚ-ideals (target WeightedBlowUps); monomial and quasi-monomial valuations (target
LocalUniformization (2.2)); derivations and integral closure (target AlgebraicFoliations (0.5));
spaces of valuations and model functions (target NormalizedLinksAndModelFunctions); monoidal ideals
and saturated log blow-ups (AdicCoefficientsAndComparisonsPartII §4.2); blow-up sequences and
projective birational morphisms as blow-ups (SchemeAndStackFoundations §4.11, the Tau Ceti blow-up
library, ResolutionOfSingularitiesCharacteristicZero).

**Organisation.** The dependencies force the order of the filing: foundations (10, apart from the
part of HS B.5.1 noted there), then relative and graded closure, the valuative criterion,
reductions and spread, finiteness, Rees valuations, multiplicity, base change, normalized blow-ups.
Layers are named by their mathematics; the design chooses its own numbering after the base's four
layers.

## Final targets

`R` is a commutative ring; `I‾` is the base's `idealIntegralClosure I`. Every statement marked
*settled in triage* was marked "to be established before design" or "not a target" in the filing,
and triage found a proof from cited results, sketched here; the design re-checks it.

**T1. Graded and multigraded closure.** (a) For `G = ℕ^d × ℤ^e` and `G`-graded rings `A ⊆ B`, the
integral closure of `A` in `B` is a `G`-graded subring [HS 2.3.2]. (b) The integral closure of
`R[It, t⁻¹]` in `R[t, t⁻¹]` is `⊕_{n∈ℤ} (Iⁿ)‾ tⁿ` with `(Iⁿ)‾ = R` for `n ≤ 0` [HS 5.2.1]. (c) For
ideals `I₁, …, I_r` the integral closure of `R[I₁t₁, …, I_rt_r]` in `R[t₁, …, t_r]` is
`⊕_{n∈ℕ^r} (I₁^{n₁}⋯I_r^{n_r})‾ tⁿ` [Das–Roy, Lemma 3.1, preprint; *settled in triage*: by (a) the
closure is `ℕ^r`-graded, and the multidegree-`kn` part of an equation of `c tⁿ` of degree `k` is an
equation of `c` over `I₁^{n₁}⋯I_r^{n_r}`, the argument of HS 5.2.1]. (d) The integral closure of a
homogeneous ideal of a `ℤ^d × ℕ^e`-graded ring is homogeneous [HS 5.2.3, with the errata's
exponent]; `J ⊇ I` is integral over `I` when a generating set of `J` is [HS 5.2.2].

**T2. Relative and sheaf forms.** For a ring map `R → S` and an `R`-submodule `J ⊆ S`, let `J‾`
be the set of `s ∈ S` with `sⁿ + a₁sⁿ⁻¹ + ⋯ + aₙ = 0` for some `n ≥ 1` and `aᵢ ∈ Jⁱ`. Then the
integral closure of `⊕ₙ Jⁿtⁿ` (Tau Ceti `submoduleBlowup.gradedRing`) in `S[t]` is `⊕ₙ (Jⁿ)‾ tⁿ`;
in particular `J‾` is a module over the integral closure of `R` in `S` [*settled in triage*: the
proof of HS 5.2.1 with `S[t]` for `R[t]`, which uses only T1 (a) and the degree-`kn` part of an
equation]. Special cases: `S = R` (base §1.4); `J = IS` with `S` finite (TorsionCohomologyInfrastructure
§0.7); `S` the function field of an integral scheme and `J` quasi-coherent, where `J‾` is Lipman's
completion [L §5, Definition (5.1), Remarks a)–c)]. For a scheme `X` and quasi-coherent `ℕ`-graded
`𝒪_X`-algebras `𝒜 ⊆ ℬ`, the integral closure of `𝒜` in `ℬ` is a quasi-coherent graded subalgebra
computed on affine opens [L §5, the paragraph before (iii)]. For `I : X.IdealSheafData`, `I‾` is
quasi-coherent with sections `Γ(U, I)‾` on affine `U` [HS 1.1.4], and `I‾·𝒪_Y ⊆ (I·𝒪_Y)‾` for every
`Y → X`.

**T3. Laws.** Localization and the local criteria [HS 1.1.4]; `I‾` is the preimage of the closure of
`I·R_red` [HS 1.1.5 (1)]; `(IS)‾ ∩ R = I‾` for integral extensions `R ⊆ S` [HS 1.6.1]; the laws
of HS 1.1.3 and 1.3.2 not in the base; the module criteria of HS 1.1.8; monomial ideals over a
field [HS 1.4.2, 1.4.6, 1.4.10]. *Principal and invertible ideals.* If `R` is integrally closed in its
total ring of fractions and `f` is a nonzerodivisor, `(fI)‾ = f·I‾` [HS 1.5.2]. On a normal
scheme an invertible ideal `I` is integrally closed and is the only ideal `J` with `J‾ = I`
[L §5 Remark e); Temkin, Lemma A.1.1, preprint; *settled in triage*: locally `I = tR` with `t` a
nonzerodivisor of a normal domain; `J ⊆ J‾ = tR` gives `J = tJ′`; HS 1.5.2 gives `tR = t·(J′)‾`, so
`(J′)‾ = R`, and `(J′)‾ ⊆ √J′` (base §1.2) forces `J′ = R`].

**T4. Valuative criterion.** (a) For a domain `R ⊆ V ⊆ Frac R` with `V` a valuation ring,
`IV = I‾V = (IV)‾` [HS 6.8.1]. (b) For any ring `R`, ideal `I` and `r ∈ R` the following are
equivalent: `r ∈ I‾`; `φ(r) ∈ IV` for every ring map `φ : R → V` to a valuation ring; the same for the
maps `R → R/P ⊆ V ⊆ κ(P)` with `P` minimal [HS 6.8.3 (1)⇔(2); the form with all ring maps is
*settled in triage*: one direction by persistence and (a), the other is HS 6.8.3]. If `R` is
Noetherian it suffices to take the discrete valuation rings between `R/P` and `κ(P)`, together with
`V = κ(P)` when `R/P` is a field [HS 6.8.3 (3), as corrected here: for `R` a field, `I = 0`, `r = 1`
the printed (3) holds vacuously]. For a Noetherian domain that is not a field, `I‾` is the
intersection of the `IV ∩ R` over discrete valuation rings centred on maximal ideals [HS 6.8.4, as
corrected here for `R` a field]. (c) Existence of dominating discrete valuation rings [Stacks 00PH;
HS 6.4.3]. (d) *Scheme form*, for `X` locally Noetherian, an ideal sheaf `I` and `f ∈ Γ(U, 𝒪_X)`:
`f ∈ Γ(U, I‾)` iff `h*f ∈ I·V` for every `h : Spec V → U` with `V` a discrete valuation ring or a
field [*settled in triage*: on affine opens, (b) in its Noetherian form gives one direction, and
persistence with (a) the other]. (e) `v(I‾) = v(I)` when `v` attains its minimum on `I` [HS 6.8.9,
6.8.10]. (f) The consequences HS 6.8.5, 6.8.7, 6.8.8, 6.8.11, 6.8.12, 6.8.14, and integral
closedness of the ideals `φ⁻¹(Valuation.leIdeal γ)` [HS 6.8.1 with 1.1.3].

**T5. Asymptotic Samuel function.** For any ring `R` and proper ideal `I`,
`v̄_I(x) = lim ord_I(xⁿ)/n` exists in `[0, ∞]` [LJT, Lemme 0.2.1, Définition 0.2.3]; for `R`
Noetherian, `r ≠ 0` and `c ∈ ℕ`, `r ∈ (I^c)‾` iff `v̄_I(r) ≥ c` [HS 6.9.1, 6.9.2]; with Rees
valuations, `v̄_I = min vᵢ/vᵢ(I)`, so its values are rational or `∞` [HS 10.1.5 and the display
after it]. Check: an irrational value in a non-Noetherian monoid algebra [LJT, 0.2.4].

**T6. Reductions and analytic spread.** For a Noetherian local `(R, m)` and a proper ideal `I`:
`ht I ≤ ℓ(I) ≤ dim R` [HS 8.3.9, 8.4.3, stated here for proper ideals: with the base's `ℓ(R) = 1`
the upper bound fails for `I = R` when `dim R = 0`]; `ℓ(I) = max_P ℓ(I(R/P))` over minimal primes
[HS 5.1.7]; `dim gr_I(R) = dim R` [HS 5.1.6 with the errata's maximal ideal, for proper `I`];
dimensions of the Rees algebras [HS 5.1.4]. Reduction numbers and the theory of HS 8.1.1–8.1.10,
8.2.1–8.2.3, 8.3.1–8.3.8 (online numbering: the text marks 8.3.5 and 8.3.6 with their exchanged
print numbers), 8.6.6, 8.6.7; the passage to `R(X)` [HS 8.4.2], with DeformationAndDerivedPatchingAlgebra
§§3.12–3.13.

**T7. Finiteness.** (a) For `R` Noetherian, the integral closure of `R[It]` in `R[t]` is finite over
`R[It]` iff the filtration `n ↦ (Iⁿ)‾` is stable (Mathlib `Ideal.Filtration.Stable`) [HS 5.2.5].
(b) The fourth condition of Rees's characterization [HS 9.1.2 (4)]; Rees's theorem: a Noetherian
local domain is analytically unramified iff every finitely generated birational algebra has finite
integral closure [HS 9.2.2]; permanence [HS 9.1.3, 9.1.4; Stacks 032Y, 0331]. (c) *Nagata form.* If
`R` is a reduced Nagata ring, every finitely generated `R`-subalgebra `A ⊆ R[t₁, …, t_k]` has finite
integral closure in `R[t₁, …, t_k]` [Stacks 03GH applied to the Nagata ring `A`, Stacks 0334]; hence
for every ideal `I` there is `k` with `(Iⁿ)‾ = I^{n−k}(I^k)‾` for `n ≥ k`; the same for quasi-coherent
graded subalgebras of finite type of `𝒪_X[t]` on a reduced locally Noetherian Nagata scheme. (d)
*Absolute closure.* For `R` reduced with finitely many minimal primes and `R̄` its integral
closure in its total ring of fractions, the integral closure of `R[It]` in its total ring of fractions
is `⊕ₙ (IⁿR̄)‾ tⁿ`, and likewise for `R[It, t⁻¹]` [HS 5.2.4, as corrected here: the printed
statement, for any ring, fails for `R = k[ε]/(ε²)`, `I = 0`; the filing corrects it to domains, and
the reduced case follows because `R̄` is the product of the `(R/P)‾` and the closures split
componentwise; the design checks this generalisation]. For a normal domain and `I ≠ 0`, `R[It]` is
normal iff `I` is normal.

**T8. Rees valuations.** `R` Noetherian, `I` of positive height. (a) `I` has a set of Rees valuation
rings, unique up to equivalence [HS 10.2.2 (1), 10.1.6; the errata drop the Noetherian hypothesis of
10.1.6]; they lie among those of the `I(R/P)` [HS 10.2.2 (2)]. (b) Construction for a domain:
localizations of the integral closures of the `R[I/aᵢ]` at primes minimal over `aᵢ`, and
`(Iⁿ)‾ = ⋂ᵢ aᵢⁿ(R[I/aᵢ])‾ ∩ R` [HS 10.2.2 (3), which needs the Mori–Nagata theorem HS 4.10.5]; one
element suffices under the unit hypothesis [HS 10.2.5, with the errata: units of `R`]; principal
ideals of normal domains [HS 10.1.2]. (c) Asymptotic primes: `Ass(R/(Iⁿ)‾)` increases with `n` and
its union is the finite set of centres of the Rees valuations [HS 6.8.8, 10.2.4]. (d) Localization
[HS 10.4.1]; centres and spread: `ℓ(I_P) = dim R_P` implies `P` is a centre, conversely when `R` is
locally formally equidimensional [HS 10.4.2]; McAdam and Burch for proper ideals [HS 5.4.6, 5.4.7];
Ratliff's characterization of locally formally equidimensional rings [HS 5.4.1, 5.4.5]. (e)
Divisorial valuations [HS 9.3.1–9.3.3, 10.4.3, 10.4.4]; products [HS 10.4.5, 10.4.7, 10.4.8];
Gauss extensions to `R[X]` [HS 10.4.9; ClassicalAdicEtaleCohomology §5.3]. (f) Monomial ideals over a
field: the Rees valuations are the monomial valuations of the facets of the Newton polyhedron that
do not lie in coordinate hyperplanes [HS 10.3.4; 10.3.5 as corrected by the book's own remark after
it]. (g) Rational powers `I_α` [HS 10.5.1, 10.5.2, 10.5.5, 10.5.6].

**T9. Multiplicity.** `(R, m)` Noetherian local, multiplicities those of PadicLocalLanglandsForGL2Qp
§0.5. (a) `e(I; M) = e(J; M)` for `m`-primary `I`, `J` with `I‾ = J‾` [HS 11.2.1; the base's §4.1
apart from the reduction clause]; Cohen–Macaulay colength of minimal reductions [HS 11.2.2]. (b)
*Rees.* If `R` is formally equidimensional and `I ⊆ J` are `m`-primary, `J ⊆ I‾` iff
`e(I; R) = e(J; R)` [HS 11.3.1], with a Check that formal equidimensionality cannot be dropped. (c)
*Böger.* If `R` is formally equidimensional, `I ⊆ J`, `ℓ(I) = ht I` and `J ⊆ √I`, then `J ⊆ I‾` iff
`e(I_P) = e(J_P)` for every prime `P` minimal over `I` [HS 11.3.2; `J ⊆ √I` makes each `J_P`
primary to the maximal ideal].

**T10. Base change.** (a) Normal homomorphisms [HS 19.0.1; EGA IV (6.8.1)]. (b) *Smooth maps, any
rings.* For every smooth `R → S` and every ideal `I`, `(IS)‾ = I‾·S`; in particular
`(I·R[X])‾ = I‾·R[X]` [*settled in triage*: Stacks 03GG, which is Mathlib's
`TensorProduct.toIntegralClosure_bijective_of_smooth`, applied over the base ring `R[It]` to its
smooth base change and `B = R[t]`; flatness of `S` identifies `S ⊗_R (Iⁿ)‾` with `(Iⁿ)‾S`, and
the base's §1.4 in degree one gives the claim; this is the argument of HS 19.5.2]. (c) *Normal maps
of Noetherian rings.* For a normal `R → R′`: normal `R`-algebras base change to normal rings, integral
closures base change, and `(IR′)‾ = I‾·R′` [EGA IV (6.14.1), (6.14.4), (6.14.5); HS 19.4.2, 19.5.1,
19.5.2]. (d) Completion: `(IR̂)‾ = I‾R̂` for `m`-primary `I` [HS 9.1.1], for all `I` when
`R → R̂` is normal [HS 19.2.5]. (e) Checks: flatness is not enough (`(X², Y²)` along
`k[X², Y²] ⊆ k[X, Y]`), and HS Example 19.2.6.

**T11. Normalized blow-ups.** (a) *Definition.* For a scheme `X` whose quasi-compact opens have
finitely many irreducible components and a quasi-coherent ideal `I` of finite type, the normalized
blow-up is the normalization (Stacks 035N; AlgebraicModuliForArithmeticGeometry §5.4) of
`I.blowup` with its morphism to `X`; the centre is part of the datum [IT 2.2.3; Stacks 0BBS for a
closed point]. The filing restricts to reduced Noetherian `X`; Stacks and the published IT do not
need it. (b) *Universal property.* For `X` reduced with finitely many irreducible components and
`V(I)` of finite presentation, it is the universal maximally dominating `Y → X` with `Y` normal
and `I·𝒪_Y` invertible; the normalization of `I.blowup` over `X^nor` is the normalized blow-up of
`X^nor` along `I·𝒪_{X^nor}` [IT 2.2.4 (i), (ii)]. (c) *Rees algebra description*, `X` integral,
`I ≠ 0`: the normalized blow-up is `Proj` of `⊕ₙ (Iⁿ)‾ tⁿ`, the closures taken in the function
field (T2) [L §5 (ii), (iii), Remarks a), b); HS 5.2.4]. (d) *Reading the closure*: with
`π : X′ → X` the normalized blow-up, `I·𝒪_{X′} = I‾·𝒪_{X′}` is invertible [L §5 Remarks e), f)];
on an affine open, `f ∈ (Iⁿ)‾` iff `π*f` is a section of `Iⁿ𝒪_{X′}` (`I` of finite type; the
argument of HS 10.2.2 (3) through HS 6.8.7 and 1.6.1); for `X` locally Noetherian, the Rees
valuation rings of `I` are the local rings of `X′` at the generic points of `V(I𝒪_{X′})`
[HS 10.2.2 (3)]; for `X`
normal, irreducible, Noetherian and separated and `g : Z → X` proper birational with `Z` normal and
`I𝒪_Z` invertible, `(Iⁿ)‾ = g_*(Iⁿ𝒪_Z)` [L, proof of Lemma (6.3)]. (e) *Lipman.* On an irreducible
normal Noetherian (separated) scheme, a coherent ideal is complete iff it is contracted for every
proper birational map [L (6.2)]; direct images of complete submodules along quasi-compact
quasi-separated birational maps of integral schemes are complete [L (5.3)]; if all positive powers of
`J ≠ 0` are complete, the blow-up of `J` is normal [L (5.2)]. (f) *Only the closure matters.* On a
normal scheme, `J‾ = (I^d)‾` for some `d ≥ 1` implies that `I` and `J` have the same normalized
blow-up [Temkin, Corollary A.1.2, preprint; *settled in triage*: by (b) it suffices that `I𝒪_Y` and
`J𝒪_Y` are invertible together on normal `Y`; with `K = J + I^d`, `K` is integral over `J` and over
`I^d`, and T3's invertible-ideal statement with persistence gives equality of the pulled-back
ideals in each case; `I^d𝒪_Y` is invertible iff `I𝒪_Y` is]. (g) *As a blow-up.* `R` normal, `I`
finitely generated, normalization of the blow-up finite: the normalized blow-up is the blow-up of
`(I^e)‾` for some `e ≥ 1` [Ma–Schwede, Lemma A.4]; the hypothesis holds for `R` Noetherian Nagata
[Stacks 035S]; projective birational morphisms to a scheme with an ample invertible sheaf are
blow-ups [EGA III (2.3.5), (2.3.6)]. (h) *Towers and base change.* Towers of normalized blow-ups and
the normalization of blow-up towers [IT 2.2.5, 2.2.6]; pullback along regular morphisms of reduced
Noetherian schemes [IT 2.2.9] and along normal morphisms [IT, arXiv v1 Remark 2.2.10]; descent along
quasi-compact surjective regular morphisms [IT 2.2.10 of Astérisque, 2.2.11 of arXiv]; smooth base
change of normalization [Stacks 07TD]; `(I𝒪_Y)‾ = I‾𝒪_Y` for normal `Y → X` (T10 (c)).

**Kept as marked in the filing** (not targets until settled by the design): the scheme forms of
T11 (c), (d) for reduced non-integral `X`; the composition of normalized blow-ups along `IJ`
(Stacks 080A is the blow-up case; DeformationAndDerivedPatchingAlgebraPartII §K3.5 has it over an
affine base); regular ⇒ normal ring maps; the generic-rank form of `e((x); R)` (filed Layer 5 (e));
the finiteness of integral closures of multi-Rees algebras over analytically unramified rings
(Kodiyalam–Verma, Theorem 1, preprint).

## Suppliers

All on main except the base. The latest supplier in `merge-order/ORDER.txt` is
LogicAndDefinabilityInNumberTheoryPartII (position 426); the base #4514 is not in the order yet. The
Part II goes after both, and before the sibling designs that consume it.

- **IntegralClosureOfIdealsAndReductions** (base, #4514): Conventions; §§1.1–1.6, 2.1–2.3, 3.1–3.3,
  4.1, with its `Suggested.lean` definitions.
- **TorsionCohomologyInfrastructure** §0.7: the equation of integral dependence of `I` in a finite
  algebra (T2).
- **GroebnerGeometry** §4.2: `R[It, t⁻¹]` and `gr_I R` (T1, T6).
- **AdicSpacesPartII** §R0.2 with Tau Ceti `submoduleBlowup.gradedRing`: the graded ring `⊕ Jⁿtⁿ` of
  a submodule of an algebra and its `Proj` (T2).
- **PadicLocalLanglandsForGL2Qp** §0.5 and **DeformationAndDerivedPatchingAlgebra** §§3.11–3.13:
  Hilbert–Samuel multiplicity, `R(X)`, superficial elements, `FormallyUnmixed` (T6, T9).
- **DeformationAndDerivedPatchingAlgebraPartII** §K3.5: blow-up of a product (affine).
- **AlgebraicModuliForArithmeticGeometry** §5.4: normalization of schemes (T11).
- **LogicAndDefinabilityInNumberTheoryPartII** §6.3: Noetherian normal domains as intersections of
  height-one localizations (T8).
- **ClassicalAdicEtaleCohomology** §5.3: Gauss extensions (T8 (e)).
- **SchemeAndStackFoundations** §0.3 (relative `Proj`, Veronese), §0.16 (catenary rings), §0.20
  (Japanese and Nagata rings), §0.21 (regular maps, G-rings), §0.30 (normal schemes and codimension
  one), §4.11 (modifications).
- **StableReduction** §4.1 (projectivity of blow-ups), §0.1 (conductor).
- **ResolutionOfSingularitiesCharacteristicZero** §7.0 (regular morphisms of schemes).
- **LocalFieldsRamificationPartII**, Conventions: valuations as Mathlib `ValuationSubring` with
  `ValuationSubring.valuation` and `ValueGroup`.
- *Mathlib* (checked at the pin): `reesAlgebra`, `Ideal.Filtration` with `Stable` and
  `submodule_fg_iff_stable`, `integralClosure`, `IsIntegrallyClosed`, `ValuationSubring`,
  `Valuation.leIdeal`, `AddValuation`, `LocalSubring.exists_le_valuationSubring`,
  `Subring.eq_iInf_of_isIntegrallyClosedIn`, `MvPolynomial.mem_ideal_span_monomial_image`,
  `TensorProduct.toIntegralClosure_bijective_of_smooth`, `AlgebraicGeometry.Scheme.Hom.normalization`
  with `normalizationPullback`. The filed `Valuation.addValValueGroup` does not exist; additive
  notation stays in prose, and the carriers are `ValuationSubring.valuation` or `AddValuation`.
- *Tau Ceti* (checked at the pin): `reesAlgebra.grade`, `Ideal.affineBlowup`,
  `submoduleBlowup.gradedRing`, `Scheme.IdealSheafData.blowup`, `blowupToBase`, `blowupLift`,
  `IsNormalScheme`, `Ring.IsNagata`, `Excellence.RegularAlgebraMap`,
  `IsIntegralClosure.isNoetherianRing` (Krull–Akizuki), `Scheme.Hom.isFinite_fromNormalization_iff`,
  universally catenary rings.

## Consumers

- **WeightedBlowUps** (open target #26496): filed Layer 0 (k), Layer 1 (f), Layer 3 (h), Layer 4 (k),
  Layer 4 (l), the definition opening Layer 7.
- **NormalizedLinksAndModelFunctions** (open target #26497): filed Layer 0 (c); Layer 1 (b), (f),
  (h); Layer 4 definitions, (a), (c), (d); Layer 7 (a), (c), (d).
- **ConeComplexesAndSubdivisions** (open target #26493): the Newton polyhedron of filed Layer 4 (k).
- Later: the planned ToroidalEmbeddings (no board job yet), a Briançon–Skoda roadmap, complete
  ideals in dimension two, equimultiplicity.
- *Not consumers*, though the filing names them: StableReduction (§4.4 builds closed-point
  normalized blow-ups itself, and §§0.1, 4.1 supply this roadmap), TorsionCohomologyInfrastructure
  (§0.7 supplies it), AdicCoefficientsAndComparisonsPartII §§0.11, 4.2, NashBlowups Layer 6 and
  ShimuraCompactifications §7.31. They are on main and own their special cases; the design may
  record Checks comparing them with T11 (for instance Stacks 0BBS against StableReduction §4.4).

## Sources

Every text was read; nothing is missing (no `needs-references.toml`). Manifest: `packages/ReesValuationsAndNormalizedBlowUps/sources.toml`.

- **[HS]** I. Swanson, C. Huneke, *Integral Closure of Ideals, Rings, and Modules*, LMS Lecture Note
  Series 336, CUP 2006: the online version on the authors' book page, whose numbering the filing
  uses. Read from the operator's copy (the service did not accept the author URL, which does not
  spell an author's name). With the authors' errata list.
- **[L]** J. Lipman, Rational singularities…, Publ. Math. IHÉS 36 (1969), 195–279 (Numdam; operator's
  copy): §5, §6 as cited.
- **[IT]** L. Illusie, M. Temkin, Exposé VIII, Astérisque 363–364 (2014) (Numdam) and arXiv:1207.3648v1:
  §2.2. The versions differ: Astérisque is more general (finitely many irreducible components,
  centres of finite presentation) and numbers descent 2.2.10, with no remark on normal morphisms;
  arXiv assumes Noetherian schemes, has Remark 2.2.10 (normal morphisms) and numbers descent 2.2.11.
  One manifest key with both.
- **[LJT]** M. Lejeune-Jalabert, B. Teissier, arXiv:0803.2369v1: Lemme 0.2.1, Définition 0.2.3,
  0.2.4.
- **[MS]** L. Ma, K. Schwede, arXiv:1705.02300v2: Appendix A, Lemma A.4.
- **[T]** M. Temkin, arXiv:2303.00407v1 (preprint): Lemma A.1.1, Corollary A.1.2 (checked in triage).
- Das–Roy, arXiv:2112.14587v2 (preprint): Lemma 3.1 (checked in triage). Kodiyalam–Verma,
  arXiv:2507.12781v1 (preprint): Theorem 1 (Named only).
- **EGA** III₁ (2.3.5)–(2.3.7) and IV₂ (6.8.1), (6.14.1), (6.14.4), (6.14.5) (Numdam; operator's copies).
- **Stacks**: 00PH, 03GG, 03GH, 032Y, 0331, 0334 (Algebra); 035N, 035S (Morphisms); 080A (Divisors);
  07TD (More on Morphisms); 0BBS (Resolution of Surfaces).
- Flenner–Manaresi, Math. Z. 238 (2001): paywalled, recorded `uncertified`.
- Pham–Teissier, arXiv:2006.10982v1: complex analytic comparison only.
- The original papers behind HS's attributions (Northcott–Rees, Rees, Böger, Ratliff, McAdam,
  Burch, Reid–Roberts–Vitulli) are cited through HS, as filed.

## Risks

1. **The base is young and by another author.** #4514 was opened on 2026-12-07 and is awaiting
   review. The Part II cites its sections by number and title and copies its definitions; a
   revision of the base moves them. The design re-reads the base at its head and records the head it
   used. The base must enter the merge order before this Part II.
2. **Unowned foundations enlarge the scope.** Krull domains with Mori–Nagata, formal
   equidimensionality with Ratliff's theorem, and the dimension formula used in HS 9.3.3 are
   substantial and are owned here (Scope 10). Restricting Rees valuations to analytically unramified
   or Nagata rings to avoid Mori–Nagata would be a bypass of the general theory and is not allowed.
3. **Flenner–Manaresi has no readable proof.** HS 11.3.5 states the j-multiplicity criterion and
   says its proof is beyond the book; HS also gives no proof that `j(I) ≠ 0` iff `ℓ(I) = dim R`.
   The original is paywalled (`uncertified`). The criterion (filed Layer 5 (f)) is a Named statement,
   not a final target, until the design obtains the text (a later request) or a human waives it.
4. **Size.** About 150 statements across nine areas. If the design cannot keep one reviewable
   roadmap, the natural cut is after Rees valuations and multiplicity, with base change and
   normalized blow-ups (T10, T11) as a Part III; sibling citations of filed Layers 6–7 would then
   move with them.
5. **Version numbering.** HS online numbering differs from the print (§§6.3–6.4, 8.3.5/8.3.6); IT
   differs between arXiv and Astérisque after 2.2.9. The design cites one version per work and says
   which.
6. **Triage settlements are short proofs, not sources.** T1 (c), T2, T3 (Temkin A.1.1), T4 (b), (d),
   T10 (b), T11 (f) and the generalisation in T7 (d) were settled here from cited results. The design
   re-checks each before making it a target.
7. **Library gaps.** Mathlib and Tau Ceti have no integral closure of ideals (the base defines it in
   `Suggested.lean`), no normalized blow-up, no Krull domains and no formal equidimensionality.
   `Scheme.Hom.normalization` needs a quasi-compact quasi-separated morphism, so the inclusion of the
   generic points needs the finiteness of irreducible components on quasi-compact opens assumed in
   T11 (a).
