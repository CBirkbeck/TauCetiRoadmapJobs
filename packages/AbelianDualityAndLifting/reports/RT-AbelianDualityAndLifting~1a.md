<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48261#issuecomment-8145463785 -->
Red team round 1 pass a (claude) of 3cd0646

Verdict: accepted

**Source independence:** 26 passages compared with 4 sources (OAI26lib, OAI26TCD, EGA4-4, Stacks), and a seven-word comparison of the README, the Lean file and the units against the 1053 cached files of the formal library and the two texts: none shared beyond formulas, titles and declaration names; largest share OAI26lib, 117 of 126 locators; contents compared with OAI26lib (its assembly file orders the classes Rig, upper bound, dual, isogenies, Frobenius, lower bound, extension, spreading; the README's order 1.1, 1.2, 2.3, 2.4, 3.5, 3.6, 3.7 is the one its `*Needs:*` lines force): independent. SGA7VII could not be read.

**Research link:** The sections are the duality inputs of the proof of the Birch–Swinnerton-Dyer formula over global function fields in OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026 preprint), Proposition 13.2, Lemma 13.7 and §§13.3–13.4, as formalised in the accompanying library; README Summary and OAI26TCD pp. 62–70.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test, the headlines being the classes DualTheory, FVAdjunction, VerschDegree, ExtensionCriteria and PairSpreadTheory of OAI26lib, read in its files. Field: algebraic geometry. Authors: OpenAI, no match with the pull request's author. Use: the function-field Birch–Swinnerton-Dyer route; lowest rung on pinned abelian schemes.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Two small corrections and two format notes, none blocking; one
question for the author. Every line of `README.md`, `Suggested.lean`, the eight units under `additions/`
and the filed text was read. All 13 Lean declarations were compared with their README statements, every
supplier citation was opened in the cited roadmap (on main, or at the head of the open pull request that
adds it), every cited library declaration was opened at the pins, and every Check was recomputed.

## Findings

None.

## Small corrections

## C01 — The supplier contracts say that AbelianSchemesAndArithmeticModuli §A1.10 is used by §§2.4 (comparison) and 3.7, but neither section lists it

A reader who follows the needs of §3.7 does not reach the isomorphism locus, although the last Check of
§3.7 ("Closedness needs properness", README line 844) cites AbelianSchemesAndArithmeticModuli §A1.10 for
the closedness, and the route (line 828) describes §A2.11 as an application of §A1.10. The `*Needs:*`
lines of §2.4 (line 575) and §3.7 (line 837) and the two Dependencies paragraphs (lines 612 and 862)
list §A2.11 only, while the contract under "From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli"
(line 1155) reads "§A1.10 (… for §§2.4 (comparison) and 3.7)". No supplier edge is lost (the roadmap is
the same), so this is bookkeeping. Either add §A1.10 to the needs of §3.7, marked as used by the Check
only, or say in the contract that §A1.10 is reached through §A2.11.

## C02 — The route of §3.5 (b′) uses that the absolute Frobenius multiplies line-bundle classes by `pⁿ`, a general fact that no cited section or pinned declaration states

In the route of (b′) (README line 665) the right side is identified with `pⁿ·P` because "the absolute
Frobenius [raises] the transition functions of a line bundle to the power `pⁿ`". The one-clause argument
is correct, so nothing stated is unsupported; but an implementer has to prove, for Tau Ceti's
`TauCeti.AlgebraicGeometry.LineBundleClass`, that pullback along
`AlgebraicGeometry.Scheme.iterateFrobenius` is the `pⁿ`-th power, and will find it nowhere: the pinned
`TauCeti/AlgebraicGeometry/LineBundle/` has no statement on Frobenius, SchemeAndStackFoundations §0.29
(scheme Frobenius) lists none, and the Provenance paragraph records it as a separate step of the formal
library ("Frobenius acts on the Picard group of a scheme over `𝔽_p` by `pⁿ`"). It would help to name it
as a clause of §3.5 to be proved (for every scheme `X` with `p = 0` and every class `c` on `X`,
`(F_X^n)^*c = pⁿ·c`), or to state it with the Frobenius of SchemeAndStackFoundations; the choice is the
author's.

## Format notes

## N01 — The status *T2* is defined in the Conventions (line 125) and carried by no section

Every Status paragraph reads T1. A reader who looks for the statements whose "route is the library's"
finds none; say so in the Conventions, or drop the definition.

## N02 — In the last Check of §2.4 (line 599) the letter `P` is introduced as "the Poincaré class transported by `[2]`" and then used for the untransported class

The sentence goes on with "`(1 × [2])^*P = 2P`" and "the class `P` itself", where `P` is the Poincaré
class of `E × E` under the self-duality and `2P` the transported one. Every assertion of the Check is
true under either reading (computed: `(1 × g)^*(2P) = P` forces `[2] ∘ g = 1`, which has no solution);
"`P` the Poincaré class under the positive self-duality", as in the Check of §1.1, would remove the
ambiguity.

## Questions for the author

- AbelianSchemesAndArithmeticModuli §A2.12 and the References cite SGA 7 I, Exposé VII "by its locator",
  but give the Exposé only. The text is behind a paywall and was not opened here, so no change is asked:
  would the number of the definition of a biextension in that Exposé serve the reader better than the
  whole Exposé?

## Adversarial pass: the Lean declarations

All statements are in `namespace TauCetiRoadmap.AbelianDualityAndLifting`, inside one
`noncomputable section`; there is no `variable` or `include` line, so every binder is in the declaration's
own signature. The elaborated types supplied with the brief were compared with the file: no binder is
lost.

| declaration (README) | context and binders | instances tried, values on each side | result |
|---|---|---|---|
| `IsBiadditive` (1.1 (b)) | `{S} {G H : Over S} [GrpObj G] [GrpObj H]`, `P` on `(G ⊗ H).left` | `P = pr₁^*O(0)` on `E × E`: `(1 × m)^*P = pr₁^*O(0)`, `p₁₂^*P·p₁₃^*P = 2·pr₁^*O(0)`, unequal, so not biadditive. `P = 0`: both sides `0`. Pull back along `(0, 0, y)`: `P(0, y) = 2P(0, y)`, so a biadditive class vanishes on the axes | agrees with README; the wrong model (a class not trivial on an axis) is excluded |
| `pairingBaseChange` (1.1 (b)) | `u : T ⟶ S`, `P` on `(G ⊗ H).left`; value on `((Over.pullback u).obj G ⊗ (Over.pullback u).obj H).left` | `u = 𝟙`: the counits are isomorphisms and the class is `P` transported. `T = S`, `u` Frobenius: both factors lie in `Over S`, which is what `exists_verschiebung_adjunction` needs | source and target as the README says |
| `fibreAt` (Conventions) | `A : AbelianScheme S`, `{K : Type u} [Field K]`, `v : Spec K ⟶ S` | `S = Spec k`, `v = 𝟙`: `A` itself as an abelian variety | real body, both carriers at the pin |
| `finrank_cohomology_one_eq_dim` (1.2) | `k`, `A : AbelianVariety k`; both sides in `WithBot ℕ∞`, as in the pinned `finrank_tangentSpace_eq_dim` | `A = Spec k`: `0 = 0`. Elliptic curve: `1 = 1`. `E₁ × E₂`: `1·1 + 1·1 = 2 = 2`. Outside the carrier, `E × α_p`: `h¹ = 1·p + 1·0 = p ≠ 1`, so smoothness is used | true |
| `IsUniversalPairing` (2.4) | `{k} {A D : AbelianVariety k}`, quantifies over `B : AbelianVariety k`, biadditive `Q`, `∃!` homomorphism | `A = 0`: every biadditive `Q` on `0 × B` is `0`, so universality forces `D = 0`. `A = D = E`, class `2P`: `(1 × g)^*(2P) = P` needs `[2] ∘ g = 1`, impossible, so `2P` is not universal | separates duality from an isogeny |
| `exists_dual` ((existence), (dim), (universal)) | `k`, `A` | `A = Spec k`: `D = Spec k`, `P = 0`, `0 = 0`. `A = E`: `D = E`, dimension `1 = 1` | true |
| `isUniversalPairing_swap` ((swap)) | `P`, `hP`, `hu`; conclusion for the pullback along `lift snd fst : D ⊗ A ⟶ A ⊗ D` | `A = D = E`, `P` symmetric: `P^t = P` | true; the exchange has the right source and target |
| `exists_polarisation` ((polar)) | `P`, `hP`, `hu`, `L` on `A.toScheme` | `E`, `L = O(0)`: `f(a) = O([−a] − [0])`, both sides have degree `0` on each fibre and `(1, f)^*` gives `4 − 2 = 2 = deg(L + [−1]^*L)`. The map `a ↦ O([a] − [0])` gives the equation for `−L`, of degree `−1`, so the sign is pinned. Over a field the term `π^*e^*L` vanishes, so the Lean right side is the Mumford class | true |
| `isUniversalPairing_of_baseChange` ((descent)) | `P`, `hP`, `K : Type u`, `[Algebra k K]`, hypothesis on `fibreAt (ofAbelianVariety ·)` and `pairingBaseChange` | `K = k`: the hypothesis is the conclusion transported. `2P` on `E × E`: not universal over `k` nor over `K`, consistent | true; the biadditivity that (characterisation) needs is a hypothesis |
| `exists_verschiebung_adjunction` (3.5 (b′)) | `p`, `[Fact p.Prime]`, `hS`, `n`, `A D`, `[IsCommMonObj _]` twice, `P`, `hP` | `n = 0`: `V` is the inverse of `F`, both sides `P` transported. `S = ∅`: vacuous. `E` with the Poincaré class, `n = 1`: after `1 × F` both sides are `p·P`. Types: both classes live on `(A ⊗ D′).left` | true over every base with `p = 0` |
| `exists_verschiebung_isogeny` (3.5 (c′)) | as above, `g`, `[SmoothOfRelativeDimension g A.toOver.hom]` | `g = 0`: `A = S`, rank `1 = p⁰`. `g = 1`, `n = 1`: `p² / p = p`. General: `p^(2ng) / p^(ng) = p^(ng)` | true |
| `IsDualPair` (1.1 (b)) | `A D : AbelianScheme S`, `P`; all `K : Type u` | `S = ∅`: holds for every biadditive `P`. `(S, S, 0)`: fibres `Spec K` with `0`, universal | agrees with the README's fibrewise definition, in the universe of the Conventions |
| `isClopen_dualityLocus` (3.7 (b)) | `A D`, `P`, `hP` | `S = Spec k`: locus `S` or `∅`. `E` over `ℤ_(p)` with the class transported by `[p]`: classifying map `[p]`, degree `p²` on both fibres, locus `∅`. Two copies of `Spec ℤ_(p)` with the two classes: locus the first copy. Outside the carrier, `x ↦ px` on `𝔾_a`: locus the generic point only, open and not closed | true; properness is what the closedness uses |

No declaration is padding: none follows from one library lemma, restates a definition or mirrors a Check.
The headline theorems of the Summary are all stated (the dual, with `h¹ = dim`; openness of duality;
Frobenius and Verschiebung) except the extension criteria of §3.6 (e), which the module docstring names
as not statable, with the missing carriers (biextensions and their row extensions); the dual abelian
scheme, needed for §2.4 (comparison), is absent from the pinned Tau Ceti (searched: no dual abelian
scheme or Poincaré bundle under `TauCeti/AlgebraicGeometry/AbelianScheme` or `AbelianVariety`). The
duality statements are written through universality among abelian varieties; this is the form the
README states as §2.4 (characterisation), and the representing predicate itself is declared only in
another roadmap's file.

## Adversarial pass: the README targets and the added units

| statement | instances tried and values | result |
|---|---|---|
| 1.1 (a1), (a3) | `Spec k`; an elliptic curve; `𝔾_m` (good, not proper, not projective): excluded on both sides | true |
| 1.1 (c) rows | biadditive `P`: `P(0, y) = 2P(0, y)` gives `0`; `P(nx, y) = n·P(x, y)` for `n = −1` from `P(x, y) + P(−x, y) = P(0, y) = 0` | true |
| 1.1 (d), (e) | `P = 0` on `E × E`: every row `0`, not faithful. `([2], [2])` on `P`: `2P = 2P`; kernel `j` of `[2]`: `([2] × j)^*P = P(x, 2j) = P(x, 0) = 0` | true |
| 1.1 (e), last clause | faithfulness of the Poincaré class: equal classes in `Pic(A_T)` of bundles rigidified along zero differ by a unit of `T` (units of `A_T` come from `T`), so the points agree | true |
| 1.1 (f) | `i = [2]`: `(1 × [2])^*P = 2P` classifies `[2]`, not injective on `E[2]`, so it does not represent | true |
| 1.1 (g) | `𝔾_m`: `(1 + bε)(1 + b′ε) = 1 + (b + b′)ε`, `a·(1 + bε) = 1 + abε`. `μ_p`: `(1 + bε)^p = 1 + pbε = 1`, module `R`. `[2] + [3]`: `(1 + 2bε)(1 + 3bε) = 1 + 5bε` | true |
| 1.2 (a), (b) | as in the row of `finrank_cohomology_one_eq_dim`; `𝔾_a`: `0 < 1`, so properness is used in (b) | true |
| 2.3, the six proved clauses | (finiteness criterion): `E → E × E` finite, `2 > 1`, not surjective. (surjectivity criterion): `E × E → E`, `2 > 1`, not finite. (image): target `𝔾_m`, image `0`. (fibrewise criterion): `[p]` over `ℤ_(p)`, degree `p²` on both fibres | true |
| 2.3, cited clauses | (quasi-inverse): Frobenius of `E`, `n = p`, `V ∘ F = [p]`; `n = 1` impossible. (degree of a composite): `36 = 4·9`. (étale multiplication): `[2]` on `𝔾_a` over `𝔽₂` is `0` | the cited declarations state them |
| 2.4 (diagonal) | `[2]^*L − 2L = 3L + [−1]^*L − 2L = L + [−1]^*L` | true |
| 2.4 (cube) | cube for `(x, y, −y)`: `x^*L − (x+y)^*L − (x−y)^*L − 0 + x^*L + y^*L + (−y)^*L = 0`. With `x = y = id`, `L = O([a])`: `[2]^*L = 3L + [−1]^*L`, against `4L` of the parallelogram law, equal only if `2a = 0` | true; the Check separates the two laws |
| 2.4 (torsion) | `E`, `t ∈ E[2]`, `L = O([t] − [0])`: `2L = 0`, point `−t = t`, `2t = 0` | true |
| 2.4 (product) | empty family: `A = D = 0`, `P = 0` | true |
| 2.4 (injective rows after base change) | `S′` with `Pic S′ ≠ 0`: rows are rigidified along zero, so equal classes give equal points | true |
| 2.4 (characterisation), (comparison) | two universal pairs: `h ∘ g = 1` and `g ∘ h = 1` by uniqueness. `2P`: not universal, not a duality | true |
| 3.5 (a) | `𝔾_m`: `F = x ↦ x^p`, `V = 1`. `𝔾_a`: `V = 0 = [p]`. `α_p`: `F = 0 = [p]`, every `V` satisfies the equation, so smoothness is used in the uniqueness. `n = 0`: `F = c⁻¹`, `V = c` | true |
| 3.5 (b′), route | after `1 × F_d`: left `(1 × [pⁿ])^*P = pⁿ·P`, right the Frobenius pullback `pⁿ·P`; the difference is a character of `ker(F_d)` over `A`, trivial on `{0} × ker F_d`, hence trivial. Second identity: the first for `P^t`, checked by exchanging the factors | true (see C02) |
| 3.5 (c), (c′), (d) | `deg V = p^(2ng)/p^(ng)`; `g = 0`: `1` | true |
| 3.6 (a), (b) | the laws compared with the formal library's structure: vanishing clauses, symmetry, associativity `l(a+b, c, y) + l(a, b, y) = l(a, b+c, y) + l(b, c, y)`, compatibility, and the three equations of a bend: identical | faithful |
| 3.6 (e), signs | frames of a line `M` under scaling: weight-one functions are the sections of `M⁻¹`, so the row extension at `y` is `E_(−y)`. Push-out `(𝔾_m × A)/{(c(h), −h)}`: `Φ(t, a) = t·F(a)` is invariant iff `F(v + h) = c(h)F(v)`, so its class is `β⁻¹(c)`. `s(a) = (1, a)`, `s(h) = (1, h) ~ (c(h), 0)`. Hence (realize) with `y = −∂c`; for `c` of order `3`, `−∂c ≠ ∂c`. With the pinned frame torsor's action `g • φ = φ ∘ g⁻¹` the weight-one functions are the sections of `M`, as the Check says | true |
| 3.6 (e), (divide) | `0 → Hom(A[n], 𝔾_m) → A^∨(S) → A^∨(S) → Ext¹(A[n], 𝔾_m)`, middle map `[n]`; `n = ±1`: `z = ±y`. `A = D = S`: row extension `𝔾_m`, `z = 0` | true |
| 3.7 (a), (b) | as in the row of `isClopen_dualityLocus` | true |
| §A1.10 (unit) | `[n]`, `n ≠ ±1`, positive dimension: empty. Dimension `0`: all of `S`. Over a discrete valuation ring the inverse on the generic fibre extends and both composites are the identity. The Lean statement uses `AbelianScheme.baseChangeFunctor`, present at the pin | true |
| §A2.11 (unit) | trivial bundle, positive dimension: `c_P = 0`, empty locus. Poincaré bundle: `S` | true |
| §A2.12 (unit) | `X = Y = S`: laws `t ↦ a·t⊗t`, `t ↦ b·t⊗t`; compatibility gives `ab² = ba²`, so `a = b`: one structure for each unit at the origin. `X = Y = ℤ`: `(m, n) ↦ u^(mn)` is an automorphism equal to `1` at the origin, so abelian schemes are needed | true |
| §A3.14 (unit) | `[2]` on `E`: four characters, four bundles. `α_p` over `k[t]/(t²)`: `h ↦ 1 + th`, `(1 + th)(1 + th′) = 1 + t(h + h′)` | true |
| §A7.10 (unit) | as in the rows of 3.6 (e) | true |
| ShimuraCompactifications §6.19 (unit) | `V_n ∘ F_n = V_1 ∘ [pⁿ⁻¹] ∘ F_1 = [pⁿ]`, `F_n ∘ V_n = F′ ∘ [p] ∘ V′ = [pⁿ]`; `𝔾_m`, `𝔾_a`, `α_p` | true |
| GroupSchemesOverABase §5.6 (unit) | `ℤ/2` over `ℤ[1/2]`: `[2]` étale, not surjective. `𝔾_a` over `𝔽_p`: `[p] = 0` | true |
| SchemeAndStackFoundations §3.15 (unit) | `GL₂`: `(I + εM)(I + εN) = I + ε(M + N)` in both orders | true |

Checks recomputed: 71 (44 in the README, 27 in the units), all true; none is vacuous or a restatement of
its definition.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, open head | yes | good groups, abelian varieties, `Lie`, line classes |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes, open head | yes | `Represents`, (c) (i), (ii), (iv), (v), (d), the Check for `Spec k` |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, open head | yes | projective morphisms, as quoted |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes, open head | yes | abelian varieties and `Dual(D, L)` over the function field |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.1 | yes, main | yes | carrier, base change, field equivalence, points API |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.3 | yes, main | yes | (1) is (Rig) |
| 1.1 | AbelianSchemesAndArithmeticModuli §A1.2 | yes, main | yes | (2) commutativity and the instance argument |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.2 | yes, main | yes | dual, Poincaré bundle, dual homomorphism |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.10 | yes, main | yes | `Pic⁰` as the kernel of `L ↦ φ_L` |
| 1.1 | JacobianChallenge §E.2 | yes, main | yes | projectivity |
| 1.1 | JacobianChallenge §E.4 | yes, main | yes | characterisation of `f^∨` |
| 1.1 | FunctorOfPoints §4.4 | yes, main | yes | the comparison of schemes with functors of points |
| 1.1 | FunctorOfPoints §5.1 | yes, main | yes | `tangentSpace` through dual numbers |
| 1.1 | SchemeAndStackFoundations Layer 3 (§3.15) | unit of this package | yes | last unit of the layer on main is 3.8 |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | (c) (iv) |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3 | yes | yes | `exists_represents` |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.4 | yes | yes | `Lie(D) ≅ H¹(X, O_X)` |
| 1.2 | AbelianSchemesAndArithmeticModuli §A2.1 | yes | yes | (2) same relative dimension |
| 1.2 | AbelianSchemesAndArithmeticModuli §A2.2 | yes | yes | field comparison |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | `surjectiveHom_flat` |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | (1) |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.1 | yes | yes | degree as `[K(A) : K(B)]`; multiplicative in equal dimensions |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.3 | yes | yes | image, for an abelian-variety target |
| 2.3 | GroupSchemesOverABase §4.9 | yes | yes | `exists_flat_closedImmersion_factorization` |
| 2.3 | GroupSchemesOverABase Layer 5 (§5.6) | unit of this package | yes | last unit of the layer on main is 5.5 |
| 2.3 | ModularCurves §0.2 | yes | yes | killed by the rank |
| 2.3 | ModularCurves §0.10 | yes | yes | fppf quotients |
| 2.3 | JacobianChallenge §E.7 | yes | yes | `[n]` over a field |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3, 2.4 | yes | yes | as above |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 | yes | yes | (b), for finite homomorphisms of proper connected groups |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | the duality predicate |
| 2.4 | AbelianSchemesAndArithmeticModuli §A1.1 | yes | yes | relative dimension locally constant |
| 2.4 | AbelianSchemesAndArithmeticModuli §A1.5 | yes | yes | `[2]^*L ≅ L³ ⊗ [−1]^*L` |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.1, A2.2 | yes | yes | dual, biduality, products |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | the Mumford bundle with the sign of the Conventions |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.4 | yes | yes | `deg φ_L = χ(L)²` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | polarizations |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.10 | yes | yes | Néron–Severi group |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | (1) |
| 2.4 | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | complete reducibility |
| 2.4 | AbelianSchemesAndArithmeticModuli §A6.16 | yes | yes | torsion-freeness |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11) | unit of this package | yes | last unit on main is A2.10 |
| 2.4 | JacobianChallenge §§E.1, E.2, E.3, E.5 | yes | yes | cube; projectivity; dual; `φ_L` |
| 3.5 | AbelianSchemesAndArithmeticModuli §A0.3 | yes | yes | (1), for `A × ker F_d → ker F_d` |
| 3.5 | AbelianSchemesAndArithmeticModuli §A2.2 | yes | yes | duals of composites, base change of the dual |
| 3.5 | AbelianSchemesAndArithmeticModuli §A3.5 | yes | yes | dual isogeny, kernel, convention `β` |
| 3.5 | AbelianSchemesAndArithmeticModuli §A6.1 | yes | yes | `deg f^∨ = deg f` |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A3 (§A3.14) | unit of this package | yes | last unit on main is A3.13 |
| 3.5 | ShimuraCompactifications §6.18 | yes | yes | `F`, `V`, uniqueness for smooth `G` |
| 3.5 | ShimuraCompactifications Layer 6 (§6.19) | unit of this package | yes | 6.18 is the last unit on main |
| 3.5 | HodgeTateAndCanonicalSubgroups §0.27 | yes | yes | `V_A = (F_(A^∨))^∨`, agreement with §6.18; `deg V = p^g` stands in its Checks |
| 3.6 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A2.2, A2.3, A3.5 | yes | yes | as above |
| 3.6 | AbelianSchemesAndArithmeticModuli §A7.2 | yes | yes | weight-`χ` functions are the sections of `c(χ)`; second Check for `X = ℤ` |
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.12) | unit of this package | yes | |
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A7 (§A7.10) | unit of this package | yes | last unit on main is A7.9 |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | (c) (v) |
| 3.7 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11) | unit of this package | yes | see C01 for §A1.10 |
| §A1.10 | AbelianSchemesAndArithmeticModuli A1.1 | yes | yes | |
| §A1.10 | AbelianSchemesAndArithmeticModuli A1.8 | yes | yes | (2), Dedekind bases, uniqueness |
| §A1.10 | SchemeAndStackFoundations §0.9 | yes | yes | Noetherian approximation |
| §A2.11 | AbelianSchemesAndArithmeticModuli A0.3, A1.2, A2.2 | yes | yes | |
| §A2.11 | AbelianSchemesAndArithmeticModuli A1.10 | unit of this package | yes | |
| §A2.12 | AbelianSchemesAndArithmeticModuli A0.3, A1.1, A1.2, A2.2, A2.3 | yes | yes | |
| §A2.12 | SchemeAndStackFoundations §1.15 | yes | yes | torsors |
| §A3.14 | AbelianSchemesAndArithmeticModuli A0.3, A3.1, A3.5 | yes | yes | `A ×_B A ≅ A × ker f` is in A3.1 |
| §A3.14 | SchemeAndStackFoundations §§1.1 and 1.15 | yes | yes | `qcoh_fpqc_descent` |
| §A3.14 | AlgebraicModuliForArithmeticGeometry §3.1 | yes | yes | `finiteLocallyFreeDescent` |
| §A7.10 | AbelianSchemesAndArithmeticModuli A0.3, A3.5, A7.2 | yes | yes | |
| §A7.10 | SchemeAndStackFoundations §§2.9 and 2.9a | yes | yes | `𝔾_m` and abelian sheaves on the big fppf site |
| §6.19 | ShimuraCompactifications 6.18 | yes | yes | |
| §5.6 | SchemeAndStackFoundations §§3.8 and 4.1 | yes | yes | `invariant_differentials`, `smooth_lifting_torsor`, `etale_iff_formallyEtale` |
| §3.15 | SchemeAndStackFoundations §3.8 | yes | yes | `ω_G` |

Library declarations: the README and the units cite 67 distinct names; 45 were located at the pins by
file and declaration (Tau Ceti 34, Mathlib 11), and the 20 whose hypotheses a route relies on were read,
among them `TauCeti.GroupScheme.degree_eq_finrank`, `finrank_hom_hom_left`, `degree_comp`,
`factorisationDual` with its two composites, `pow_eq_one_of_finrank`,
`isIsogeny_of_surjective_of_dim_eq`, `isIsogeny_iff_isFinite_and_surjective`,
`finrank_relativeFrobenius_of_smoothOfRelativeDimension`, `frameTorsor` (action `φ ∘ g⁻¹`),
`ParallelogramLaw`, `flat_of_flat_pullback_fiberι`, `Scheme.Hom.isoLocus`.

## Dependency check

    depcheck: 154 roadmaps, 990 edges, 0 problem(s)

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (pull request 8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (pull request 8015 at a9f7fc6)
    sections: 0 finding(s) against 812d9d84ec71 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Ownership

Searched by object, on main and at the heads of the open roadmap pull requests listed with the brief: a
definition of biextensions by `𝔾_m`, the isomorphism locus of a homomorphism of abelian schemes, the
identification of `Hom(A[n], 𝔾_m)` with `A^∨[n]`, `h¹(A, O_A) = dim A`, étaleness of `[n]` on a smooth
group over a base, iterated Frobenius and Verschiebung, tangent modules of a group scheme over a base. No
other owner. ArithmeticGaloisDuality states `Ext¹(A, 𝔾_m) ≅ A^∨` over a separably closed field only, and
AbelianSchemesAndArithmeticModuli §A7.2 over a base; neither states the boundary isomorphism of §A7.10.
AbelianSchemesAndArithmeticModuli uses `Lie(A^∨) ≅ R¹π_*O_A` inside §A4.2 and states no dimension of
`H¹(A, O_A)`. The planned consumers that have designs on the board cite sections of this roadmap that
exist (§§1.1, 1.2, 2.3, 2.4, 3.5 and their clauses). No declaration of `Suggested.lean` carries a fully
qualified name declared in a roadmap that could be read. No overlap was listed for this roadmap.

## Verified sound

- Declarations read: 13 of 13 in `Suggested.lean`, and the one declaration of the unit for §A1.10. No
  `lemma`, `set_option`, `example`, `#eval`, sorry'd data, `True` placeholder or bare `import Mathlib`.
- Targets read: 7 sections (§§1.1–3.7), with the 14 clauses of §2.3, the 16 clauses of §2.4 and its two
  added clauses, and the 8 units under `additions/`, each with its record in `additions.json` and the next
  free id of its layer on main.
- Locators verified: EGA IV₄ Corollaire 17.9.5 (printed p. 80) and Corollaire 18.12.6 (printed p. 182);
  Stacks Tag 054F; OAI26TCD Proposition 13.2 (pp. 62–63), §13.2.2 (p. 64), Lemma 13.7 (p. 65), §13.3.1
  (p. 68), §13.4.1 (p. 70), with the printed page numbers; in OAI26lib the files DualSpec (16 fields),
  IsogenySpec (14 fields), HopSpec, FrobSpec, VerschSpec, ExtensionSpec, PairSpec, Frame and Bend, read,
  and 23 further files the Provenance names, found at the same commit.
- Checks tested: 71 (44 in the README, 27 in the units), all true.
- Sibling and supplier citations checked: the 72 rows above (several rows hold sections of one `*Needs:*` item), and the ids
  that three sibling designs on the board cite from this roadmap.
- Policy: the pull request changes only the package folder; no pull-request number, process word or
  machine path in the README, the Lean file or the units.

Filed text: 9 sections compared; departures: none

The nine are the preamble, §§1–7 (with Additions 1–8 in §1) and the manuscript paragraph of the filed
text of board issue 45396. The two corrected Checks (the zero-group Check of §1 and the Check "every group is
`0`" of §6) agree with the rows `corrected: F01` of the earlier reports; the general-base forms of §2.3,
§2.4 (multiplication), §3.5, §3.6 and §3.7 stand beside the filed forms, which are named as their cases;
statuses and citations are as filed, the Additions standing as units in their supplier layers.

## Not verifiable

- SGA 7 I, Exposé VII: behind a paywall and recorded as uncertified; the citation in §A2.12 was not
  compared with the text.
- The statuses "proved in the collection's Lean development given …" were checked against the class
  declarations and the instance files' existence, not by building the library.
- The bodies of the 23 further OAI26lib files named in the Provenance were not read line by line; their
  described routes are taken from the filed text.
- No Lean was run in this pass; the elaborated types supplied with the brief were used.

Source independence: 26 passages compared with 4 sources (OAI26lib, OAI26TCD, EGA4-4, Stacks), and a seven-word comparison of the README, the Lean file and the units against the 1053 cached files of the formal library and the two texts: none shared beyond formulas, titles and declaration names; largest share OAI26lib, 117 of 126 locators; contents compared with OAI26lib (its assembly file orders the classes Rig, upper bound, dual, isogenies, Frobenius, lower bound, extension, spreading; the README's order 1.1, 1.2, 2.3, 2.4, 3.5, 3.6, 3.7 is the one its `*Needs:*` lines force): independent. SGA7VII could not be read.

Research link: The sections are the duality inputs of the proof of the Birch–Swinnerton-Dyer formula over global function fields in OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026 preprint), Proposition 13.2, Lemma 13.7 and §§13.3–13.4, as formalised in the accompanying library; README Summary and OAI26TCD pp. 62–70.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test, the headlines being the classes DualTheory, FVAdjunction, VerschDegree, ExtensionCriteria and PairSpreadTheory of OAI26lib, read in its files. Field: algebraic geometry. Authors: OpenAI, no match with the pull request's author. Use: the function-field Birch–Swinnerton-Dyer route; lowest rung on pinned abelian schemes.

## Source issues

- none

## For the human reviewers

- Licence: `sources.toml` records OAI26lib and OAI26TCD as fetched from the publisher's repository at commit 25d68c0 under Apache-2.0; the filed text says the licence's copyright placeholder is not filled in.
- Reuse: `exists_dual` shares its name with a field of the class DualTheory in OAI26lib (AbelianVarieties/DualSpec.lean); the statement, binders and carriers differ. No other declaration matches.
- Not tested: SGA 7 I, Exposé VII (uncertified) was not read; it carries no headline target.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3cd0646f37b0628f79bc6a521c80833caa445f2c", "job": "RT-AbelianDualityAndLifting~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
