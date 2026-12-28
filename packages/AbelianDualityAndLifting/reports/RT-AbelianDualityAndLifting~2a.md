<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48261#issuecomment-8147541991 -->
Red team round 2 pass a (claude) of b8eddc1

Verdict: accepted

**Source independence:** 16 passages compared with 4 sources (OAI26lib eight: the two definitions, the module docstring and five fields of DualSpec.lean against §2.4 and the docstrings of `Suggested.lean`; OAI26TCD five; EGA4-4 two; Stacks one), none shared beyond formulas, titles and declaration names; largest share OAI26lib, 68 of 77 locators; contents compared with OAI26lib's folders as the README and the filed text list them: independent (its folder AbelianVarieties feeds all seven sections, and the order 1.1, 1.2, 2.3, 2.4, 3.5, 3.6, 3.7 is the one the `*Needs:*` lines force). SGA7VII could not be read; the assembly file of OAI26lib was not opened in this pass.

**Research link:** The sections are the duality inputs of the proof of the Birch–Swinnerton-Dyer formula over global function fields in OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026 preprint), Proposition 13.2, Lemma 13.7 and §§13.3–13.4, as formalised in the accompanying library; README Summary and OAI26TCD pp. 62–70.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test, the headlines being the classes DualTheory, FVAdjunction, VerschDegree, ExtensionCriteria and PairSpreadTheory of OAI26lib, read in its files. Field: algebraic geometry. Authors: OpenAI, no match with the pull request's author. Use: the function-field Birch–Swinnerton-Dyer route; lowest rung on pinned abelian schemes.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Every remark of round 1 is repaired at this head, and no repair
introduced an error. One small correction and two format notes, none blocking. The whole of `README.md`
(1265 lines), `Suggested.lean` (13 declarations), the eight units under `additions/` with the one Lean
declaration, and the filed text were read again; every statement was recomputed on the instances listed
in the tables below; every supplier section cited on a `*Needs:*` line was opened in the cited roadmap
(on main, or at the head of the open pull request that adds it).

## Round 1: the earlier remarks at this head

Round 1 had no finding; its small corrections and format notes are checked one by one.

| earlier remark | state | witness at this head |
|---|---|---|
| pass a C01 and pass b C02: §3.7 uses AbelianSchemesAndArithmeticModuli §A1.10 without listing it | repaired | `*Needs:*` of §3.7 (lines 844–846) now reads "AbelianSchemesAndArithmeticModuli Layer A1 (its section §A1.10, on the isomorphism locus of a homomorphism); AbelianSchemesAndArithmeticModuli Layer A2 (its section §A2.11, on the duality locus)"; the Layer 3 Dependencies (line 875) read "§§A1.10 and A2.11"; the contract (line 1171) reads "for §3.7, and through §A2.11 for §2.4 (comparison)". The needs of §2.4 rightly stay without §A1.10: its route (line 537) applies §A2.11 only. |
| pass a C02: the route of §3.5 (b′) uses `(F_X^n)^*c = pⁿ·c` with no owner | repaired | lines 669–673: "for every scheme `X` with `p = 0` and every class `c` on `X`, `(F_X^n)^*c = pⁿ·c` … This is (a) of the section of SchemeAndStackFoundations Layer 0 on Frobenius on line bundles, thickenings and fibres". Opened at the head of the open pull request that adds RankGapsOnThickCrosses (earlier in the merge order, line 174 against 552): the section is there, heading "0.35 Frobenius on line bundles, thickenings and fibres", and its clause (a) gives a canonical `F^*L ≅ L^{⊗p^e}` for `F = F_X^e` on a scheme of characteristic `p`, which is what the route uses. The Tau Ceti affine case `CommRing.Pic.mapRingHom_frobenius` exists in `TauCeti/RingTheory/PicardGroup/Frobenius.lean`. Recomputed: `ℙ¹` over `𝔽₂`, `F^*O(1) = O(2)`; `n = 0`, identity. |
| pass b C01: the field case of the new GroupSchemesOverABase §5.6 is already `etale_zsmul_id` of §4.10 | repaired | unit, lines 5–6: "For `S` the spectrum of a field this is `etale_zsmul_id` of 4.10."; route of §2.3 (lines 431–432) and the contract (lines 1219–1221) name it. Opened GroupSchemesOverABase §4.10 on main: "For `G` smooth over `k`, connected or not, prove `etale_zsmul_id`: `[n]` is étale", `n` invertible in `k`. The sentence is true. See N01 for the needs line. |
| pass b C03: the sentence assembling `exists_dual` omitted the clause giving biadditivity | repaired | line 525: "Combined with (existence), (pair) for the biadditivity of the class, (dim) and (universal)"; the module docstring (line 25) and the docstring of `exists_dual` (lines 115–117) name (pair). No statement changed. |
| pass a N01 and pass b N02: status T2 defined and never used | repaired | line 126: "Every section of this part has status T1; none has status T2." Checked against the seven Status paragraphs: all T1. |
| pass a N02: the letter `P` in the last Check of §2.4 | repaired | lines 602–605: "`P` the Poincaré class under the positive self-duality, the Poincaré class transported by `[2]`, `(1 × [2])^*P = 2P`, is biadditive but not universal". Recomputed: `(1 × g)^*(2P) = P` forces `[2] ∘ g = 1`, and `deg [2]·deg g = 4·deg g ≠ 1`. |
| pass b N01: two forms of citation of the new supplier sections | settled (disputed in the repair, with a control) | the reason holds: the plain form on a `*Needs:*` line is read against the supplier on main, where the unit is not yet; the layer form carries the exact id. Not raised again. |

New errors introduced by the repairs: none found. The three sentences the repairs added (the Frobenius
fact, the field case of §5.6, the sentence on statuses) are each true as checked above.

## Findings

None.

## Small corrections

## C01 — The new unit AbelianSchemesAndArithmeticModuli §A7.10 uses that `[n]` is an isogeny, which neither its needs line nor the sections it lists provide

An implementer of §A7.10 starts from "the push-out of `0 → A[n] → A → A → 0`, the second map `[n]`", takes
the long exact sequence of `Hom(−, 𝔾_m)` on it, and applies the isomorphism `β` of §A3.5 "for `f = [n]`"
(unit, lines 5–8 and 16–18). Exactness on the right, and the applicability of §A3.5, both need `[n]` to be
finite locally free and surjective, hence an epimorphism of fppf sheaves, for `n ≠ 0`. That is
AbelianSchemesAndArithmeticModuli §A3.2 (1) on main ("For `n ≠ 0`, `[n]` is finite locally free of rank
`|n|^{2g}`, hence an isogeny"). The unit's `*Needs:*` reads "A0.3, A3.5, A7.2; SchemeAndStackFoundations
§§2.9 and 2.9a; Mathlib `CategoryTheory.Abelian.Ext`", and the needs of §A3.5 on main are "A2.2, A3.3;
ModularCurves 0.2", so §A3.2 is reached through neither. The statement is true (recomputed for `n = ±1`,
where `A[n] = 0`, and for `E[2]` in characteristic `≠ 2`, four characters and four points); only the edge
is missing, and Layer A3 precedes Layer A7, so adding it creates no cycle. Add `A3.2` to the needs line
of the unit.

## Format notes

## N01 — The route of §2.3 (étale multiplication) names GroupSchemesOverABase §4.10, which the `*Needs:*` line of §2.3 and the Layer 2 Dependencies do not list

Line 432 cites `etale_zsmul_id` of §4.10 as the field case; the needs (lines 442–443) and the Dependencies
(lines 615–616) list §§4.9 and 5.6 only, while the contract (line 1220) lists §4.10. It is the remark of
round 1 on §A1.10 in another place: list §4.10 on the needs line, or leave the mention to the contract.

## N02 — Two Checks of §1.2 rest on coherent Künneth, which the section on scope says is named in the section on provenance only

The Checks on `E₁ × E₂` and on `E × α_p` (lines 334–337) compute by Künneth (recomputed:
`1·1 + 1·1 = 2`; `1·p + 1·0 = p`), and line 1038 says of EllipticSurfacesAndUniruledness §0.4 "named in
the section on provenance only". §0.4 on main covers both uses (quasi-compact schemes over a field with
affine diagonal, quasi-coherent coefficients). Citing it in the two Checks, as used by the Checks only,
and dropping "only" from the scope sentence would make the two agree.

## Questions for the author

None.

## Adversarial pass: the Lean declarations

All declarations stand in `namespace TauCetiRoadmap.AbelianDualityAndLifting`, in one
`noncomputable section`, with no `variable` or `include` line: every binder is in the declaration's own
signature. The elaborated types supplied with the review were compared with the file and with the README
statements; no binder is lost. No Lean was run in this pass.

| declaration (README) | context and binders | instances tried, values on each side | result |
|---|---|---|---|
| `IsBiadditive` (1.1 (b)) | `{S} {G H : Over S} [GrpObj G] [GrpObj H]`, `P` on `(G ⊗ H).left` | maps read off: `μ[G] ▷ H`, `fst G G ▷ H`, `snd G G ▷ H` are `m × 1`, `p₁₃`, `p₂₃` on `(G ⊗ G) ⊗ H`; `G ◁ μ[H]`, `G ◁ fst`, `G ◁ snd` are `1 × m`, `p₁₂`, `p₁₃`. `P = pr₁^*O(0)` on `E × E`: second identity reads `pr₁^*O(0) = 2·pr₁^*O(0)`, false. `P = 0`: `1 = 1·1`. Along `(0, 0, y)`: `P(0, y) = P(0, y)²`, so `P(0, y) = 1` | as the README; a class not trivial on an axis is excluded |
| `pairingBaseChange` (1.1 (b)) | `u : T ⟶ S`, value on `((Over.pullback u).obj G ⊗ (Over.pullback u).obj H).left` | `u = 𝟙`: counits are isomorphisms. `T = S`, `u = F_S^n`: both factors in `Over S`, as `exists_verschiebung_adjunction` needs | source and target as stated |
| `fibreAt` (Conventions) | `A : AbelianScheme S`, `{K : Type u} [Field K]`, `v : Spec K ⟶ S` | `S = Spec k`, `v = 𝟙`: `A` as an abelian variety; `AbelianScheme.baseChange` and `toAbelianVariety` exist at the pin | real body |
| `finrank_cohomology_one_eq_dim` (1.2) | `k`, `A : AbelianVariety k`; both sides in `WithBot ℕ∞` (`A.dim` is `topologicalKrullDim`) | `Spec k`: `0 = 0`. `E`: `1 = 1`. `E₁ × E₂`: `2 = 2`. Outside the carrier: `E × α_p`, `p ≠ 1`; `𝔾_a`, `0 ≠ 1` | true; not in the pinned library (no statement on `H¹` of the trivial sheaf of an abelian variety found) |
| `IsUniversalPairing` (2.4) | `{k} {A D : AbelianVariety k}`; over all `B : AbelianVariety k`, biadditive `Q`, `∃!` `g` with `IsMonHom g` | `A = 0`: only `Q = 0`, so `D = 0`. `A = D = E`, class `2P`: needs `[2] ∘ g = 1`, impossible. The wrong model "isogenous to the dual" is excluded by existence, "a quotient of the dual" by uniqueness | separates duality from isogeny |
| `exists_dual` | `k`, `A` | `Spec k`: `D = Spec k`, `P = 1`. `E`: `D = E`, `1 = 1`. Conjuncts: biadditive (pair), universal (universal), dimension (dim) | true |
| `isUniversalPairing_swap` | `P`, `hP`, `hu`; pullback along `lift snd fst : D ⊗ A ⟶ A ⊗ D` | `A = D = E`, `P` symmetric: `P^t = P`. `A = 0`: `D = 0` | true |
| `exists_polarisation` | `P`, `hP`, `hu`, `L` on `A.toScheme` | `E`, `L = O(0)`: `f(a) = O([−a] − [0])`; on `E × {a}` both sides are `t_a^*L − L`; on the diagonal `4 − 2 = 2 = deg(L + [−1]^*L)`. `a ↦ O([a] − [0])` gives the equation for `−L`. Existence from universality: the right side is biadditive by the cube | true; sign pinned |
| `isUniversalPairing_of_baseChange` | `P`, `hP`, `K : Type u`, `[Algebra k K]`, hypothesis on `fibreAt (ofAbelianVariety ·)` and `pairingBaseChange` | `K = k`: hypothesis is the conclusion transported. `2P` on `E × E`: not universal over `k` or over `K` | true; biadditivity is a hypothesis, as (characterisation) needs |
| `exists_verschiebung_adjunction` (3.5 (b′)) | `p`, `[Fact p.Prime]`, `hS`, `n`, `A D`, two `IsCommMonObj`, `P`, `hP`; `F ≫ V = pⁿ • 𝟙` | `n = 0`: `V = F⁻¹`. `S = ∅`: vacuous. `E`, Poincaré class, `n = 1`: after `1 × F` both sides are `p·P`. Both classes live on `(A ⊗ D′).left`; `iterateRelativeFrobeniusCommGrpHom` has the type `G ⟶ (Over.pullback F).mapCommGrp.obj G` at the pin | true over every base with `p = 0` |
| `exists_verschiebung_isogeny` (3.5 (c′)) | as above with `g`, `[SmoothOfRelativeDimension g A.toOver.hom]` | `g = 0`: `A = S`, `V = 1`, `1 = p⁰`. `g = 1`, `n = 1`: `p²/p = p`. General: `p^(2ng)/p^(ng)` | true |
| `IsDualPair` (1.1 (b)) | `A D : AbelianScheme S`, `P`; all `K : Type u` | `S = ∅`: every biadditive `P`. `(S, S, 0)`: fibres `Spec K`, universal | the README's fibrewise definition, in the universe of the Conventions |
| `isClopen_dualityLocus` (3.7 (b)) | `A D`, `P`, `hP` | `Spec k`: `S` or `∅`. `E` over `ℤ_(p)`, class transported by `[p]`: degree `p²` on both fibres, locus `∅`. Two copies of `Spec ℤ_(p)`: the first copy. Second clause: fibres of `A_T` are field extensions of fibres of `A`, and duality passes both ways | true |
| the unit's `AbelianScheme.isClopen_setOf_isIso_baseChange` (§A1.10) | `{S} {A B : AbelianScheme S} (f : A ⟶ B)` | `f = 𝟙`: `S`. `[n]`, `n ≠ ±1`, positive dimension: `∅`. Dimension `0`: `S`. `Spec k ⊔ Spec k`: second copy. Outside the carrier, `x ↦ px` on `𝔾_a` over `ℤ_(p)`: generic point only | true; `baseChangeFunctor` exists at the pin |

Padding: none; no declaration follows from one library lemma, restates a definition or mirrors a Check.
Headline theorems of the Summary: the dual with `h¹ = dim` (stated), openness of duality (stated),
Frobenius and Verschiebung (stated), the extension criteria (named in the module docstring as not
statable, with the missing carriers), §2.4 (comparison) (named likewise). The statements on the dual are
written through universality among abelian varieties, the form the README proves equivalent to duality
for a biadditive class (§2.4 (characterisation)); the representing predicate is declared only in the
open roadmap that owns it.

## Adversarial pass: the README targets and the units

| statement | instances tried and values | result |
|---|---|---|
| 1.1 (a1), (a3) | `Spec k`; `E`; `𝔾_m` (good, not proper, not projective, excluded on both sides); `α_p` (proper, not reduced, excluded on both sides) | true |
| 1.1 (c) | biadditive `P`: `P(0, y) = 2P(0, y)`, so `0`; `n = −1`: `P(x, y) + P(−x, y) = 0` | true |
| 1.1 (d), (e) | `P = 0` on `E × E`: rows `0`, not faithful. `([2], [2])`: `2P = 2P`. Kernel `j`: `(f × j)^*Q = (1 × g j)^*P = P(x, 0) = 0`. Last clause: two rigidified bundles on `A_T` with one class differ by a unit of `T` | true |
| 1.1 (f) | `B = α_p` (geometrically connected, not reduced): the route's argument for neutrality uses only primitivity on geometric fibres, so it covers it. `i = [2]`: `2P` classifies `[2]`, not a monomorphism | true |
| 1.1 (g) | `𝔾_m`: `(1 + bε)(1 + b′ε) = 1 + (b + b′)ε`, `a·(1 + bε) = 1 + abε`. `μ_p`: `(1 + bε)^p = 1`. `[2] + [3]`: `(1 + 2bε)(1 + 3bε) = 1 + 5bε` | true |
| 1.2 | as `finrank_cohomology_one_eq_dim`; `rdim_x` at the generic point of `E` is `1` | true |
| 2.3, counts | fourteen clauses: seven cited, one supplied by §5.6, six proved | agree with the list |
| 2.3, proved clauses | (finiteness criterion): `E → E × E`, `2 > 1`, not surjective. (surjectivity criterion): `E × E → E`, not finite. (image): target `𝔾_m`, image `0`. (finite): kernel `E[2]`, degree `4`. (fibrewise criterion): `[p]` over `ℤ_(p)`, `p²` on both fibres | true |
| 2.3, cited clauses | `degree`, `degree_eq_finrank`, `degree_pos`, `finrank_hom_hom_left`, `degree_comp` opened in `TauCeti/AlgebraicGeometry/GroupScheme/Degree.lean`: stated for finite flat homomorphisms of group schemes over any base, the last two for a surjective first map; `36 = 4·9`. `factorisationDual` takes an isogeny of constant degree `n`: Frobenius of `E`, `n = p` | the citations cover the clauses |
| 2.4, counts | sixteen clauses, two cited, fourteen proved | agree |
| 2.4 (diagonal), (cube) | `[2]^*L − 2L = 3L + [−1]^*L − 2L`. Cube for `(x, y, −y)`: `x^*L − (x+y)^*L − (x−y)^*L + x^*L + y^*L + (−y)^*L = 0`. `L = O([a])`: `3L + [−1]^*L = 4L` only if `2a = 0` | true |
| 2.4 (torsion), (injective rows after base change) | `E`, `t ∈ E[2]`: `2·O([t] − [0]) = 0`, point `t`, `2t = 0`. Injectivity over `S′` with `Pic S′ ≠ 0`: the representing bijection `D(T) ≅ Pic⁰_0(T)` is into `Pic(A × T)` | true |
| 2.4 (characterisation), (comparison) | two universal biadditive pairs: `h ∘ g = 1`, `g ∘ h = 1` by uniqueness, both classes being biadditive so that each universality applies. `2P`: neither universal nor a duality | true |
| 3.5 (a) | `𝔾_m`: `F = x^p`, `V = 1`. `𝔾_a`: `V = 0 = [p]`. `α_p`: `F = 0 = [p]`, every `V` works. `n = 0`: `F = c⁻¹`, `V = c`. A smooth separated group of finite type is flat and of finite presentation, the hypothesis of ShimuraCompactifications §6.18 | true |
| 3.5 (b′) | after `1 × F_d`: left `pⁿ·P`, right `F_(A×D)^*P = pⁿ·P`; the difference is a character of `ker(F_d)` over `A`, pulled back from `ker F_d` (units of `A × ker F_d` come from `ker F_d`, also for the non-reduced base) and trivial on `{0} × ker F_d` | true |
| 3.5 (c), (c′), (d) | `p^(2ng)/p^(ng) = p^(ng)`; `g = 0`: `1` | true |
| 3.6 (c), (d) | trivial biextension: rows `𝔾_m × Y`. `X = Y = S`: one structure for each unit at the origin | true |
| 3.6 (e) | sign: frames of `M` under scaling have weight-one functions the sections of `M⁻¹`, so the row extension at `y` is `E_(−y)`; with the pinned action `g • φ = φ ∘ g⁻¹` (`LineBundle/FrameTorsor.lean`) they are the sections of `M`. Push-out `(𝔾_m × A)/{(c(h), −h)}`: `t·F(a)` invariant iff `F(v + h) = c(h)F(v)`, class `β⁻¹(c)`; `s(h) = (1, h) ~ (c(h), 0)`. (divide): `−y = nz′`, so `y = n(−z′)`. `n = 1`: `y = 0`, `E` split. `A = D = S`: rows `𝔾_m`, `z = 0` | true |
| 3.7 (a), (b) | as `isClopen_dualityLocus`; a locally Noetherian `S` has open connected components | true |
| §A1.10 (unit) | fibre rank of `O ⊕ I` is `≥ 1`, and `{rank ≤ 1}` is open; over a discrete valuation ring the inverse on the generic fibre extends (§A1.8 (2)) and both composites are the identity on a dense open | true |
| §A2.11 (unit) | Poincaré bundle: `S`. Trivial bundle, positive dimension: `∅`. `1 × (λ ∘ [p])` on `E` over `ℤ_(p)`: `∅` | true |
| §A2.12 (unit) | `X = Y = ℤ`: `(m, n) ↦ u^(mn)`, bilinear and `1` at the origin. `Y = 𝔾_m`: splittings `y ↦ (y^a, y)` | true |
| §A3.14 (unit) | `[2]` on `E`: four characters, four bundles `O([t] − [0])`. `α_p` over `k[t]/(t²)`: `(1 + th)(1 + th′) = 1 + t(h + h′)`. A rigidified `M` with `f^*M` trivial is torsion on fibres, so in `Pic⁰` | true |
| §A7.10 (unit) | as 3.6 (e); `n = ±1`: both sides `0`, `z = ±y` | true (see C01) |
| ShimuraCompactifications §6.19 (unit) | `V_n F_n = V_1 [pⁿ⁻¹] F_1 = [pⁿ]`; `F_n V_n = F′ [p] V′ = [pⁿ]`; `𝔾_m`, `𝔾_a`, `α_p` | true |
| GroupSchemesOverABase §5.6 (unit) | `ℤ/2` over `ℤ[1/2]`: étale, not surjective. `𝔾_a` over `𝔽_p`: `[p] = 0`. `𝔾_m` over `ℤ[1/n]`: kernel `μ_n` étale | true |
| SchemeAndStackFoundations §3.15 (unit) | `GL₂`: `(I + εM)(I + εN) = I + ε(M + N)` in both orders; `𝔾_m`, `μ_p` as in 1.1 (g) | true |

Checks recomputed: 71 (44 in the README, 27 in the units); all true, none vacuous, none a restatement of
its definition.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1 and 1.2 | yes, open head | yes | good groups, `Lie`, line classes; neutral, based, primitive, `Represents`, (c) (i), (ii), (iv), (v), (d) |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§10.1 and 10.4 | yes, open head | yes | projective morphisms, worded as the Conventions say; the statement-file notions |
| 1.1 | AbelianSchemesAndArithmeticModuli §§A0.1, A0.3, A1.2, A2.2 and A2.10 | yes, main | yes | carrier; universal functions and rigidified Picard; rigidity and commutativity; dual, Poincaré bundle, dual maps; `Pic⁰` as the kernel of `L ↦ φ_L` |
| 1.1 | JacobianChallenge §§E.2 and E.4 | yes, main | yes | projectivity; `(f × 1)^*P_B ≅ (1 × f^∨)^*P_A` |
| 1.1 | FunctorOfPoints §§4.4 and 5.1 | yes, main | yes | tangent spaces through dual numbers |
| 1.1 | SchemeAndStackFoundations Layer 3 (§3.15) | Layer 3 on main (last unit 3.8); §3.15 is this package's unit | yes | tangent modules |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3 and 2.4 | yes, open head | yes | `exists_represents`; `Lie(D) ≅ H¹(X, O_X)` |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A2.1 and A2.2 | yes, main | yes | `Pic⁰` smooth proper of the relative dimension of `A` |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A6.1 and A6.3 | yes, main | yes | isogenies and `surjectiveHom_flat`; `[n]`; degree; images |
| 2.3 | GroupSchemesOverABase §4.9 | yes, main | yes | `exists_flat_closedImmersion_factorization` |
| 2.3 | GroupSchemesOverABase Layer 5 (§5.6) | Layer 5 on main (last unit 5.5); §5.6 is this package's unit | yes | see N01 for §4.10 |
| 2.3 | ModularCurves §§0.2 and 0.10 | yes, main | yes | killed by the rank; fppf quotients |
| 2.3 | JacobianChallenge §E.7 | yes, main | yes | `[n]` over a field |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3, 2.4 and 3.6 | yes, open head | yes | §3.6 (b): finite homomorphisms of proper geometrically connected commutative groups split up to `n` |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes, open head | yes | the duality predicate |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A1.1, A1.5, A2.1, A2.2, A2.3, A2.4, A2.5, A2.10, A3.2, A6.5 and A6.16 | yes, main | yes | `[2]^*L ≅ L³ ⊗ [−1]^*L` in §A1.5; `deg φ_L = χ(L)²` in §A2.4; `NS` torsion-free in §A6.16 |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11) | Layer A2 on main (last unit A2.10); §A2.11 is this package's unit | yes | duality locus |
| 2.4 | JacobianChallenge §§E.1, E.2, E.3 and E.5 | yes, main | yes | cube; projectivity; dual; `φ_L` |
| 3.5 | AbelianSchemesAndArithmeticModuli §§A0.3, A2.2, A3.5 and A6.1 | yes, main | yes | `deg f^∨ = deg f` in §A6.1 |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A3 (§A3.14) | Layer A3 on main (last unit A3.13); §A3.14 is this package's unit | yes | |
| 3.5 | ShimuraCompactifications §6.18 | yes, main | yes | flat finitely presented commutative groups; `V` unique for smooth `G` |
| 3.5 | ShimuraCompactifications Layer 6 (§6.19) | Layer 6 on main (last unit 6.18); §6.19 is this package's unit | yes | |
| 3.5 | HodgeTateAndCanonicalSubgroups §0.27 | yes, main | yes | `V = (F_(A^∨))^∨`, agreement with §6.18, `deg V = p^g` |
| 3.5 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | Layer 0 on main; the section at the head of the open pull request adding RankGapsOnThickCrosses | yes: (a) | cited by layer and title; that roadmap is earlier in the merge order |
| 3.6 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A2.2, A2.3, A3.5 and A7.2 | yes, main | yes | §A7.2: weight-`χ` functions are the sections of `c(χ)`, the sign the Conventions fix |
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.12) and Layer A7 (§A7.10) | layers on main (last units A2.10, A7.9); the sections are this package's units | yes | |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes, open head | yes | (c) (v) |
| 3.7 | AbelianSchemesAndArithmeticModuli Layer A1 (§A1.10) and Layer A2 (§A2.11) | layers on main (last unit A1.9); this package's units | yes | |
| §A1.10 (unit) | SchemeAndStackFoundations §0.9 | yes, main | yes | Noetherian approximation; own A1.1, A1.8 on main |
| §A2.12 (unit) | SchemeAndStackFoundations §1.15 | yes, main | yes | torsors |
| §A3.14 (unit) | SchemeAndStackFoundations §§1.1 and 1.15; AlgebraicModuliForArithmeticGeometry §3.1 | yes, main | yes | `qcoh_fpqc_descent`; `finiteLocallyFreeDescent` |
| §A7.10 (unit) | SchemeAndStackFoundations §§2.9 and 2.9a | yes, main | yes | big-site sheaves; fppf cohomology; see C01 |
| §5.6 (unit) | SchemeAndStackFoundations §§3.8 and 4.1 | yes, main | yes | `invariant_differentials`; lifting torsors |

Units whose needs are sections of their own roadmap only (§A2.11: A0.3, A1.2, A1.10, A2.2;
ShimuraCompactifications §6.19: 6.18; SchemeAndStackFoundations §3.15: §3.8): each cited section is on
main and states what the unit uses.

## Dependency check

    depcheck: 161 roadmaps, 1042 edges, 0 problem(s)

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
    sections: 0 finding(s) against 61b28a456ec6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Ownership

Searched by object in the roadmaps on main and at the heads of the open roadmap pull requests given with
the review. No other `Suggested.lean` declares any of the thirteen names, nor the unit's name. The
representing predicate, duality with a Poincaré class and the splitting of finite homomorphisms are owned
by DivisorClassesOnSurfacesOverFiniteFieldsPartII and cited; the dual abelian scheme, the Mumford map,
isogenies over a base and extensions by tori by AbelianSchemesAndArithmeticModuli and cited. The closest
open roadmap, NeronModelsAndHeights, cites this roadmap for dual pairs, base change of pairings and
tangent modules and states none of them; it is later in the merge order. The eight units add ids no other
open pull request or board package adds to the same suppliers.

## Verified sound

- Declarations read: 13 of `Suggested.lean` and 1 of the unit; README targets read: 7 sections (with 14
  clauses in §2.3 and 16 in §2.4, plus (characterisation) and (comparison)); units read: 8.
- Locators verified: 9 (OAI26TCD Proposition 13.2 and its proof, §13.2.2, Lemma 13.7, §13.3.1, §13.4.1,
  with printed pages 62–70 read from the running heads; EGA4-4 Corollaires 17.9.5 and 18.12.6; Stacks
  Lemma 28.5.10, Tag 054F), and the class `DualTheory` with `PolarEquation` and `IsProductFamily` in
  OAI26lib, AbelianVarieties/DualSpec.lean: sixteen fields, in agreement with the sixteen clauses of
  §2.4, the natural-number forms of (torsion), (split) and (multiplication) included.
- Checks tested: 71. Sibling and supplier citations checked: every row of the table above.
- Library declarations: every name the README cites exists at the pins; the statements of the degree
  API, the factorisation dual, the iterated relative Frobenius and the frame torsor were opened and say
  what the README says of them.
- Policy: no `set_option`, no `lemma`, no pull-request number, no machine path, no gap wording, in the
  README, the Lean file or the units; every section has a `*Needs:*` line and a status.
- Filed text: 7 sections compared (with the preamble, the eight Additions and the paragraph on the manuscript); departures: none. The general forms (§2.3 (étale multiplication) and (fibrewise criterion), §2.4 (multiplication), §3.5 (b′) and (c′), §3.6 over a base, §3.7 (b)) stand beside the filed forms, each named as their case; the two filed Checks that earlier reviews found false (board issue 45396, §1 Check on the zero group and §6 Check on `A = D = Spec k`) are carried as corrected, and both corrections were recomputed (`O(1)` on `ℙ¹` is a non-zero pairing of `S` with `S`; the row extension over `Spec 𝔽₃` is `𝔾_m` with two points); statuses and citations are as filed, the Additions standing as units at the ends of their layers.

## Not verifiable

- SGA 7 I, Exposé VII: recorded as uncertified; the citation in §A2.12 was not compared with the text.
- Of OAI26lib, one file (AbelianVarieties/DualSpec.lean) was opened in this pass; the other files named
  in the section on provenance, and the statuses "proved in the collection's Lean development given …",
  rest on the filed text and on the checks of round 1.
- No Lean was run; the elaborated types supplied with the review were used.

Source independence: 16 passages compared with 4 sources (OAI26lib eight: the two definitions, the module docstring and five fields of DualSpec.lean against §2.4 and the docstrings of `Suggested.lean`; OAI26TCD five; EGA4-4 two; Stacks one), none shared beyond formulas, titles and declaration names; largest share OAI26lib, 68 of 77 locators; contents compared with OAI26lib's folders as the README and the filed text list them: independent (its folder AbelianVarieties feeds all seven sections, and the order 1.1, 1.2, 2.3, 2.4, 3.5, 3.6, 3.7 is the one the `*Needs:*` lines force). SGA7VII could not be read; the assembly file of OAI26lib was not opened in this pass.

Research link: The sections are the duality inputs of the proof of the Birch–Swinnerton-Dyer formula over global function fields in OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026 preprint), Proposition 13.2, Lemma 13.7 and §§13.3–13.4, as formalised in the accompanying library; README Summary and OAI26TCD pp. 62–70.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test, the headlines being the classes DualTheory, FVAdjunction, VerschDegree, ExtensionCriteria and PairSpreadTheory of OAI26lib, read in its files. Field: algebraic geometry. Authors: OpenAI, no match with the pull request's author. Use: the function-field Birch–Swinnerton-Dyer route; lowest rung on pinned abelian schemes.

## Source issues

- none

## For the human reviewers

- Licence: `sources.toml` records OAI26lib and OAI26TCD as fetched from the publisher's repository under Apache-2.0; the filed text says the licence's copyright placeholder is not filled in.
- Reuse: the clauses of §2.4 are listed in the order of the fields of the class DualTheory (OAI26lib, AbelianVarieties/DualSpec.lean), in the README's own words and grouping; `exists_dual` shares its name with the first field, with a different statement.
- Not tested: SGA 7 I, Exposé VII (uncertified) was not read; it carries no headline target.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b8eddc1305925af0b47a990150dc8128473aa813", "job": "RT-AbelianDualityAndLifting~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
