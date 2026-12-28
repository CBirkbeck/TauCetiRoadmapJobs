<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48261#issuecomment-8145490961 -->
Red team round 1 pass b (claude) of 3cd0646

Verdict: accepted

**Source independence:** 14 passages compared with 4 sources (OAI26TCD four passages, OAI26lib seven files as statements, EGA4-4 two, Stacks one), none shared beyond single formulas; largest share OAI26lib, 98 of 107 locators (98 distinct file names in the Provenance section, against 5 of OAI26TCD, 2 of EGA4-4, 1 of Stacks, 1 of SGA7VII); contents compared with OAI26lib's files as fetched: the layers do not map onto its folders (§1.1 draws on five folders, Layer 3 on four), the order of the sections is forced by the `*Needs:*` lines (1.1 → 1.2 → 2.3 → 2.4 → 3.5, 3.6, 3.7): independent; the order of the clauses inside §§2.3 and 2.4 is that of the fields of the library's two classes (see the human reviewers' section).

**Research link:** The headline targets (dual abelian variety, `h¹ = dim`, Verschiebung, biextensions and the two extension criteria) are the duality inputs of the formal route to the Birch–Swinnerton-Dyer formula over function fields of OpenAI 2026 (preprint §13, Proposition 13.2 and Lemma 13.7); README Summary and OAI26TCD §13, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, unrefereed; seven of its files read) and OAI26TCD (preprint, not refereed), which carry every headline. Field: arithmetic geometry (abelian schemes), mathematics. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: lowest rung is Tau Ceti's `AbelianScheme`, `AbelianVariety`, `LineBundleClass`.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Three small corrections and two format notes, none blocking. The whole
`packages/AbelianDualityAndLifting/README.md` (1247 lines), the whole `Suggested.lean` (13 declarations), the
eight units under `additions/` with the one added Lean declaration, and the filed text were read; every
statement was instantiated on the cases recorded in the tables below; every supplier citation was opened on
main or at the head of the open pull request that adds the cited roadmap; the cited library declarations
were opened at the pins (the tally below says which were not); every source locator of the README's References was read against the text, except
the uncertified one.

## C01 — The new section on multiplication by an invertible integer has a field case that its supplier already states, and neither text names it

A reader of GroupSchemesOverABase would find the étaleness of `[n]` stated twice, at two generalities, with no
link between them, and a reader of §2.3 is told that the field case is JacobianChallenge §E.7, which is about
abelian varieties only. GroupSchemesOverABase on main has `### 4.10 Multiplication by an invertible integer on
a connected commutative group scheme`, whose clause `etale_zsmul_id` reads: for `G` smooth over a field `k`,
connected or not, and `n` invertible in `k`, `[n]` is étale. That is the case `S = Spec k` of the unit
`additions/multiplication-etale-over-base.md` (§5.6); the unit's statement over an arbitrary base is not on
main, so the addition itself stands. The smallest change: one sentence in the unit ("for `S` the spectrum of a
field this is `etale_zsmul_id` of 4.10"), and in the route of (étale multiplication) in §2.3 (line 430) and
the GroupSchemesOverABase entry of the supplier contracts (line 1203), "over a field, for every smooth
commutative group, GroupSchemesOverABase §4.10" beside the abelian cases already listed.

## C02 — §3.7 cites AbelianSchemesAndArithmeticModuli §A1.10 in its route and in a Check, but not on its `*Needs:*` line

The route of §3.7 (line 828) says that §A2.11 "applies AbelianSchemesAndArithmeticModuli §A1.10", and the Check
"Closedness needs properness" (line 846) cites §A1.10 directly; the `*Needs:*` line (lines 837–838) and the
Layer 3 Dependencies paragraph (lines 865–866) list §A2.11 only. The supplier contracts (line 1155) do say
that §A1.10 is "for §§2.4 (comparison) and 3.7", so the three places disagree. No supplier edge is lost (the
roadmap is the same). Add "Layer A1 (its section §A1.10, on the isomorphism locus)" to the `*Needs:*` line of
§3.7, marked as used through §A2.11 and by the Check, and §A1.10 to the Dependencies paragraph; or drop the
direct citation from the Check and cite §A2.11 there.

## C03 — The sentence that assembles `exists_dual` omits the clause that gives biadditivity

In §2.4, after (characterisation) (lines 522–524), `exists_dual` is said to be "(existence), (dim) and
(universal)" combined, and the Lean docstring carries the same three labels. The statement also asserts
`IsBiadditive P`, which none of the three gives: it is the biadditivity part of (pair) (route at lines
543–545). An implementer matching the Lean statement to the README's clauses is one clause short. Add
"(pair)" to the sentence and to the docstring's label.

## N01 — The new supplier sections are cited in two forms

`*Needs:*` lines write "AbelianSchemesAndArithmeticModuli Layer A2 (its section §A2.11, on the duality
locus)" and the like (lines 267–268, 441, 577–578, 683–685, 788–790, 838), while the body, the Dependencies
paragraphs and the supplier contracts write `AbelianSchemesAndArithmeticModuli §A2.11`. Once the units are in
their suppliers the plain form is the exact citation; one form throughout would be clearer.

## N02 — The status T2 is defined and never used

The Conventions (line 125) define T2; every section's status is T1. Would drop the definition, or say that no
section of this part has it.

## The pass: `Suggested.lean` declarations

Context for all: no `variable` block, no `include`; every hypothesis is a binder of its own declaration
(compared with the elaborated types supplied with the brief: all 13 agree with the README statements).

| declaration | section, context | instances tried, values on each side | result |
|---|---|---|---|
| `IsBiadditive` (def) | 1.1 (b); `{S} {G H : Over S} [GrpObj G] [GrpObj H]` | `P = 0`: both identities `1 = 1·1`. `G = H = E`, `P = pr₁^*O(0)`: the second identity, pulled back along `x ↦ (x, 0, 0)`, has `x^*O(0)` on the left and `2·x^*O(0)` on the right, unequal: excluded. Along `(0,0,y)` the first identity gives `P(0,y) = 2P(0,y)`, so biadditive forces `P(0,y)=0`. Poincaré class on `E × E`: both hold. Wrong model `p₁₂/p₁₃` exchanged with `p₁₃/p₂₃`: the Lean uses `fst G G ▷ H`, `snd G G ▷ H` (first identity) and `G ◁ fst H H`, `G ◁ snd H H` (second), the right pairs | matches README |
| `pairingBaseChange` (def) | 1.1 (b); `u : T ⟶ S`, `G H : Over S` | `u = 𝟙`: pullback along an isomorphism. Target type is `((Over.pullback u).obj G ⊗ (Over.pullback u).obj H).left`, the object `IsUniversalPairing` and `IsDualPair` consume after `fibreAt` (the base change of an abelian scheme has `Over` object `(Over.pullback f).obj A.toOver`, Tau Ceti `AbelianScheme.baseChange_toOver`) | real body, matches |
| `fibreAt` (abbrev) | Conventions | `v = S.fromSpecResidueField s`: the fibre `A_s`; `S = Spec k`, `v = 𝟙`: `A` itself through the field equivalence | real body |
| `finrank_cohomology_one_eq_dim` | 1.2; `k` field, `A : AbelianVariety k` | `A = Spec k`: `0 = 0`. Elliptic curve: `1 = 1`. `E₁ × E₂`: `2 = 2`. Non-example `E × α_p` (not an `AbelianVariety`): `p ≠ 1`. `𝔾_a`: `0 ≠ 1`, excluded by properness. Junk value: `Module.finrank` is `0` on an infinite module; `H¹` of a proper scheme is finite, so the junk does not arise | true |
| `IsUniversalPairing` (def) | 2.4 | `A = Spec k`, `D = Spec k`, `P = 0`: a biadditive `Q` on `Spec k × B` has `Q = Q²`, so `Q = 0`, and `B → Spec k` is unique: holds. `A = D = E`, `P = 2·`Poincaré: `Q =` Poincaré needs `[2]∘g = 1`: fails, as the README Check says. `P` Poincaré: holds. Zero map as wrong model: `(1×0)^*P = 0 ≠ Q` | determines its object for biadditive `P` (2.4 (characterisation), route re-derived) |
| `exists_dual` | 2.4 | `A = Spec k`: `D = Spec k`, `P = 0`, `dim 0 = 0`. `A = E`: `D = E`, Poincaré, `1 = 1` | true |
| `isUniversalPairing_swap` | 2.4 (swap) | `A = D = Spec k`. `E`: biduality; without `hP` not claimed | true |
| `exists_polarisation` | 2.4 (polar) | `E`, `L = O(0)`: `f = φ_L`, `a ↦ O([−a] − [0])`, right side the Mumford class, base term trivial over a field. `L = 0`: `f = 0`. Sign: `−φ_L` gives the equation for `−L`, of degree `−1` | true |
| `isUniversalPairing_of_baseChange` | 2.4 (descent) | `K = k`: identity. `P = 2·`Poincaré over `k`: not universal over `K` either, so the hypothesis fails as it must | true |
| `exists_verschiebung_adjunction` | 3.5 (b′); `[Fact p.Prime]`, `hS`, `[IsCommMonObj _]` twice, `hP` | `n = 0`: `F` an isomorphism, `V = F⁻¹`, both sides `P`. `P = 0`: trivial. `A = D = E`, `n = 1`: pulled back along `1 × F`, left `p·P`, right the absolute Frobenius pullback `p·P`; difference a character of `ker F` constant along `A`, trivial at `0`. Empty `S`: vacuous | true |
| `exists_verschiebung_isogeny` | 3.5 (c′); `[SmoothOfRelativeDimension g _]` | `g = 0`: rank `1`. `n = 0`: rank `1 = p⁰`. Elliptic curve, `n = 1`: `p² / p = p`. General: `p^(2ng) / p^(ng)`. `𝔾_a` (`V = 0`) is not an `AbelianScheme` | true |
| `IsDualPair` (def) | 1.1 (b) | empty `S`: every biadditive `P`. `(S, S, 0)`: fibres `Spec K`, universal. `(E, E, 0)` over a field: not universal | real body |
| `isClopen_dualityLocus` | 3.7 (b) | `S = Spec k`: locus `∅` or `S`. `E/ℤ_(p)` with `P` transported by `[p]`: `∅`. Two copies of `Spec ℤ_(p)`: the first copy. `T = ∅`: `IsDualPair` holds. Non-example `[p]` on `𝔾_a/ℤ_(p)`: open, not closed, excluded by properness | true |

Padding probe: none of the eight theorems follows by one tactic or one pinned lemma (the pins have no dual
abelian variety, no Verschiebung of an abelian scheme, no `h¹` of an abelian variety: searched by object);
the five definitions each occur in a stated theorem. Headline theorems of the README's Summary: the dual
(stated: `exists_dual`, `isUniversalPairing_swap`, `exists_polarisation`, `isUniversalPairing_of_baseChange`,
`finrank_cohomology_one_eq_dim`), openness of duality (stated), Frobenius and Verschiebung (both stated),
extension criteria (not statable: no biextension or row extension at the pins; named in the module
docstring). Nothing statable is absent and nothing stands in for a headline.

## The pass: README targets and Checks

| statement | instances tried, values computed | result |
|---|---|---|
| 1.1 (a1)–(a3) | `Spec k`; an elliptic curve; `𝔾_a` (good, not projective, not proper) | sound |
| 1.1 (c) rows | `P(0,y) = 0 = P(x,0)` from `P(0,y) = 2P(0,y)`; `P(nx,y) = nP(x,y)` for `n = −1, 0, 2` | sound |
| 1.1 (e) adjoint pairs | `([n],[n])`: both sides `nP`; kernel clause: `(f × j)^*Q = (1 × gj)^*P = P(x, 0) = 0`; Check with `[2]`, `E[2]`: `(1 × 2j)^*P = 0` | sound |
| 1.1 (f) | faithful; `(1 × [2])^*P = 2P` classifies `[2]`, not injective on `E[2]`; biadditive `Q` is based, primitive and neutral (restriction to `A × {b}` is additive, so in the kernel of `L ↦ φ_L`) | sound |
| 1.1 (g) and Checks | `𝔾_m`: `(1+bε)(1+b′ε) = 1+(b+b′)ε`, `a·(1+bε) = 1+abε`; `μ_p`: `(1+bε)^p = 1+pbε = 1`; `[2]+[3] = [5]`: `1+5bε`; zero group: `0`; locality: `φ ∈ Hom_R(M,R)` vanishing in every `R_𝔭` is `0` | sound |
| 1.1 Checks (empty base, zero group, `pr₁^*O(0)`, `P = 0`) | `Pic ∅ = 0`; `O(1)` on `ℙ¹` a non-biadditive pairing of `S` with `S`; `P(id, 0) = O(0) ≠ 0`; all rows `0` | sound |
| 1.2 and Checks | `0 = 0`, `1 = 1`, `2 = 2`; `E × α_p`: `1·p + 1·0 = p > 1`; `𝔾_a`: `0 < 1` | sound |
| 2.3, fourteen clauses | `id` (degree 1); `[2]` on `E` (degree 4, also in characteristic 2); Frobenius (degree `p`, bijective on points); `E → E × E` and `E × E → E` against the two criteria; `[2]` on `𝔾_a/𝔽₂` (zero, not étale); `[6] = [2][3]`: `36 = 4·9`; count `7` cited `+ 1 + 6` proved `= 14` | sound |
| 2.4, sixteen clauses, (characterisation), (comparison) | `Spec k`; `E` with `L = O(0)`: diagonal `[2]^*L − 2L`, degree `4 − 2 = 2`, equal to `L + [−1]^*L`; torsion `O([t]−[0])`, `2[t]−2[0]` principal; cube for `(x, y, −y)`: `L_{x+y} + L_{x−y} = 2L_x + L_y + L_{−y}`, at `x = y = id`: `[2]^*L = 3L + [−1]^*L`, against the parallelogram law `[2]^*L = 4L` (Tau Ceti `ParallelogramLaw`, opened) which fails for `O([a])`, `2a ≠ 0`; `pr₂^*M` non-biadditive; `2P` biadditive, not universal; count `2 + 14 = 16`; (characterisation) both directions re-derived | sound |
| 3.5 (a)–(d) and Checks | `n = 0` (`F = c⁻¹`, `V = c`); `𝔾_m`: `V = 1`, `VF = x^p`; `𝔾_a`: `V = 0 = [p]`; `α_p`: `F = 0 = [p]`, `V` not unique; `E`: `p·p = p²`; second identity of (b) is the first for `P^t` (transposed and checked) | sound |
| 3.6 (a)–(e) and Checks | `n = 1`; `A = D = S` (row extension `𝔾_m`, `𝔽₃^× = {1, 2}`); trivial biextension; signs: frames of `N` under scaling have weight-one functions `N^{−1}`, so the row at `y` is `E_{−y}`; push-out `(𝔾_m × A)/{(c(h), −h)}`: weight-one functions `F(v+h) = c(h)F(v)`, `s(a) = (1,a)`, `s(h) = (c(h), 0)`; (realize) at `y = −∂c`, at `y = ∂c` the restriction is `c^{−1}` | sound |
| 3.7 (a), (b) and Checks | `Spec k`; `[p]` on `E/ℤ_(p)`: `∅`; two copies: neither `∅` nor `S`; `𝔾_a`: open not closed; closedness: over a discrete valuation ring the inverse on the generic fibre extends and both composites are the identity | sound |
| §A1.10 (unit) | `id`: `S`; `[n]`, `n ≠ ±1`, positive dimension: `∅`; dimension `0`: `S`; mixed base: one copy; Nakayama step (fibre rank `≤ 1` open, `≥ 1` by the section); EGA IV 17.9.5 hypotheses (both locally of finite presentation, source flat) met | sound |
| §A2.11 (unit) | Poincaré: `S`; `P` trivial, positive dimension: `∅`; `λ∘[p]`: degree `p²` on both fibres, `∅`; biadditive class is trivial (not merely pulled back) on both axes | sound |
| §A2.12 (unit) | trivial biextension; uniqueness: two trivialisations differ by a unit of `S` and agree at the origin (associativity, compatibility evaluated at `(0,0,0,0)`); `ℤ × ℤ`: `u^{mn}` bilinear, `1` at the origin; `Y = 𝔾_m`: splittings `y ↦ (y^a, y)` | sound |
| §A3.14 (unit) | `id`; `[2]` on `E`: four characters, four bundles; `α_p` over `k[t]/(t²)`: `(1+th)(1+th′) = 1+t(h+h′)` | sound |
| §A7.10 (unit) | `n = ±1`; `E[2]`; exactness `0 → Hom(A[n], 𝔾_m) → A^∨(S) → A^∨(S) → Ext¹(A[n], 𝔾_m)`; `∂c = 0 ⇒ c = 0` from `Hom(A, 𝔾_m) = 0`; sign as in the row above | sound |
| §6.19 (unit) | `n = 1`; `V_nF_n = V_1[p^{n−1}]F_1 = [pⁿ]`; `F_nV_n = F′[p]V′ = [pⁿ]`; `𝔾_m`, `𝔾_a`, `α_p`; degrees `pⁿ·pⁿ = p^{2n}` | sound |
| §5.6 (unit) | `𝔾_m/ℤ[1/n]`; `𝔾_a/𝔽_p`; constant `ℤ/2` over `ℤ[1/2]` (étale, not surjective) | sound; see C01 |
| §3.15 (unit) | `𝔾_m`; `GL₂`: `(I+εM)(I+εN) = I+ε(M+N)` in either order; `μ_p` | sound |

## Supplier citations

Opened on main, or at the head of the open pull request that adds the roadmap
(DivisorClassesOnSurfacesOverFiniteFields and its part II are not on main; both are earlier in the merge
order). "new" marks a section that the package adds as a unit under `additions/`; its id is the next free one
of its layer on main (checked: A1.9, A2.10, A3.13, A7.9, 6.18, 5.5 and 3.8 are the last units, and 3.9–3.14
are mentioned in the SchemeAndStackFoundations README, so 3.15).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | good groups, `Lie`, line classes, the library's objects |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | (b) representing; (c) (i), (ii), (iv), (v); Checks |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes | yes | projective morphisms |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | function-field notions, duality predicate |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.1 | yes | yes | carrier, points API (`groupPointsHom_iff`), field equivalence |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.3 | yes | yes | (1) universal functions, every base |
| 1.1 | AbelianSchemesAndArithmeticModuli §A1.2 | yes | yes | (2) commutativity, instance convention |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.2 | yes | yes | dual, Poincaré bundle, `dualMap` |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.10 | yes | yes | `Pic⁰` as the kernel of `L ↦ φ_L` |
| 1.1 | JacobianChallenge §E.2 | yes | yes | projectivity |
| 1.1 | JacobianChallenge §E.4 | yes | yes | `(f × 1)^*P_B ≅ (1 × f^∨)^*P_A` |
| 1.1 | FunctorOfPoints §4.4 | yes | yes | local representability of the functor of points |
| 1.1 | FunctorOfPoints §5.1 | yes | yes | tangent space through dual numbers, module structure |
| 1.1 | SchemeAndStackFoundations Layer 3 (§3.15) | new | yes | unit read |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | (c) (iv) |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3 | yes | yes | `exists_represents`; smoothness not asserted there, taken from §A2.1 |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.4 | yes | yes | `Lie(D) ≅ H¹(X, O_X)` |
| 1.2 | AbelianSchemesAndArithmeticModuli §A2.1 | yes | yes | (2) `Pic⁰` smooth proper of the same relative dimension |
| 1.2 | AbelianSchemesAndArithmeticModuli §A2.2 | yes | yes | |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | isogenies over a base, `surjectiveHom_flat` |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | (1) |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.1 | yes | yes | function-field degree; multiplicativity in equal dimensions |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.3 | yes | yes | images |
| 2.3 | GroupSchemesOverABase §4.9 | yes | yes | `exists_flat_closedImmersion_factorization`, quasi-compact homomorphisms of `k`-groups |
| 2.3 | GroupSchemesOverABase Layer 5 (§5.6) | new | yes | unit read; C01 |
| 2.3 | ModularCurves §0.2 | yes | yes | killed by the rank |
| 2.3 | ModularCurves §0.10 | yes | yes | fppf quotients |
| 2.3 | JacobianChallenge §E.7 | yes | yes | abelian varieties only |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3, 2.4 | yes | yes | as above; (d) for the comparison paragraph |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 | yes | yes | (b) `exists_comp_eq_zpow_of_isFinite`, integer `n ≠ 0` |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | |
| 2.4 | AbelianSchemesAndArithmeticModuli §A1.1 | yes | yes | relative dimension locally constant |
| 2.4 | AbelianSchemesAndArithmeticModuli §A1.5 | yes | yes | `[2]^*L ≅ L³ ⊗ [−1]^*L` |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.1, A2.2, A2.3 | yes | yes | Mumford bundle `= (id × φ_L)^*P` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.4 | yes | yes | `deg φ_L = χ(L)²` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | polarizations |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.10 | yes | yes | |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | (1), constant relative dimension |
| 2.4 | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | Poincaré reducibility |
| 2.4 | AbelianSchemesAndArithmeticModuli §A6.16 | yes | yes | `NS(A)` torsion-free |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11) | new | yes | unit read |
| 2.4 | JacobianChallenge §§E.1, E.2, E.3, E.5 | yes | yes | cube, projectivity, dual, polarisations |
| 3.5 | AbelianSchemesAndArithmeticModuli §§A0.3, A2.2, A3.5, A6.1 | yes | yes | `deg f^∨ = deg f` in §A6.1 |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A3 (§A3.14) | new | yes | unit read |
| 3.5 | ShimuraCompactifications §6.18 | yes | yes | flat, finitely presented commutative groups; `V` unique for smooth `G` |
| 3.5 | ShimuraCompactifications Layer 6 (§6.19) | new | yes | unit read |
| 3.5 | HodgeTateAndCanonicalSubgroups §0.27 | yes | yes | `V_A = (F_{A^∨})^∨`, agreement with §6.18, base change; `deg V = p^g` stands there as a Check |
| 3.6 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A2.2, A2.3, A3.5 | yes | yes | |
| 3.6 | AbelianSchemesAndArithmeticModuli §A7.2 | yes | yes | weight-`χ` functions are the sections of `c(χ)`; Checks on the sign |
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.12) | new | yes | unit read |
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A7 (§A7.10) | new | yes | unit read |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | (c) (v) |
| 3.7 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11) | new | yes | C02 for §A1.10 |
| §A1.10 | AbelianSchemesAndArithmeticModuli §§A1.1, A1.8 | yes | yes | A1.8 (2): bijective restriction over a connected Dedekind scheme |
| §A1.10 | SchemeAndStackFoundations §0.9 | yes | yes | Noetherian approximation |
| §A2.11 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A2.2, A1.10 | yes, A1.10 new | yes | A1.2 (1) for maps into a separated group |
| §A2.12 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.1, A1.2, A2.2, A2.3; SchemeAndStackFoundations §1.15 | yes | yes | |
| §A3.14 | AbelianSchemesAndArithmeticModuli §§A0.3, A3.1, A3.5; SchemeAndStackFoundations §§1.1, 1.15; AlgebraicModuliForArithmeticGeometry §3.1 | yes | yes | `qcoh_fpqc_descent`, `finiteLocallyFreeDescent` found |
| §A7.10 | AbelianSchemesAndArithmeticModuli §§A0.3, A3.5, A7.2; SchemeAndStackFoundations §§2.9, 2.9a | yes | yes | additivity of the classification of §A7.2 is used and is what "classification of extension classes" there gives |
| §6.19 | ShimuraCompactifications §6.18 | yes | yes | |
| §5.6 | SchemeAndStackFoundations §§3.8, 4.1 | yes | yes | `invariant_differentials`, `smooth_lifting_torsor`, `etale_iff_formallyEtale` |
| §3.15 | SchemeAndStackFoundations §3.8 | yes | yes | |

Sections named outside `*Needs:*` lines (scope and provenance): AlgebraicModuliForArithmeticGeometry §7.2
(`universal_functions`), ResolutionInPositiveCharacteristic §8.1, EllipticSurfacesAndUniruledness §0.4,
DivisorClassesOnSurfacesOverFiniteFields §§10.6 and 10.7, AbelianSchemesAndArithmeticModuli §§A4.4 and A4.5a,
SchemeAndStackFoundations §§1.15, 3.8, 4.1: all exist with the stated subject.

Ownership by object: no roadmap on main and no open roadmap read here defines biextensions by `𝔾_m`, the
isomorphism or duality locus of abelian schemes, iterated Verschiebung, or tangent modules of a group scheme
over a base; the eight units are new in their suppliers, with the one overlap of C01. No open pull request
or board package adds one of the eight ids to the same supplier (headings of the open revisions of the four
suppliers read).

Dependency check (output):

    depcheck: 161 roadmaps, 1029 edges, 0 problem(s)

Section check (output):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
    sections: 0 finding(s) against 812d9d84ec71 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 13 of 13 in `Suggested.lean`, and the one declaration of
  `additions/isomorphism-locus-open-closed.lean` (its carriers `AbelianScheme.baseChangeFunctor`,
  `Scheme.fromSpecResidueField`, `Scheme.Opens.ι` exist at the pins; the supplier's file ends inside the
  namespace the declaration names). No `set_option`, no `lemma`, no sorry'd data, no bare `import Mathlib`.
- Targets read: 7 sections with all their clauses (14 in §2.3, 16 in §2.4 with (characterisation) and
  (comparison)), and 8 supplier units.
- Checks tested: 71 (README 9 + 5 + 7 + 7 + 6 + 5 + 5 = 44; units 4 + 3 + 3 + 4 + 4 + 3 + 3 + 3 = 27);
  none false, none vacuous.
- Library declarations opened at the pins: 53 (Tau Ceti 45, Mathlib 8), all present under the names and
  files the supplier contracts give (the carriers `LineBundleClass`, its `pullback`, `Scheme.Modules.Cohomology`,
  `InvertibleSheaf.trivial` and `AbelianVariety.dim` were not opened separately: they occur in the elaborated
  types); statements read for `finrank_hom_hom_left`, `degree_comp`,
  `factorisationDual` with its two composites, `pow_eq_one_of_finrank`, `ofGeometricallyIntegral`,
  `LineBundleClass.pairing`, `ParallelogramLaw`, `mumfordClass`, the frame torsor's inverse action.
- Locators verified: 9 of 10. EGA4-4 Corollaire 17.9.5 (printed p. 80, EGA4-4 line 3056) and Corollaire
  18.12.6 (printed p. 182, EGA4-4 line 7398); Stacks Lemma 28.5.10, Tag 054F (Stacks line 269); OAI26TCD
  Proposition 13.2 and proof (pp. 62–63, lines 3098–3116), §13.2.2 (p. 64, line 3197), Lemma 13.7 and proof
  (p. 65, lines 3226–3253), §13.3.1 (p. 68, line 3399), §13.4.1 (p. 70, line 3501). OAI26lib: seven
  specification files read (DualSpec, IsogenySpec, PairSpec, ExtensionSpec, FrobSpec, VerschSpec, HopSpec):
  the class names, the counts of fields (16 and 14) and every field agree with §§1.2, 2.3, 2.4, 3.5 (b),
  (c), 3.6 (e), 3.7 (a) as the README states them, including `n` natural there, the locally Noetherian
  hypotheses, `(pⁿ)^(dim A)` and "`y = 0` only if `c = 0`".
- Sibling citations checked: every row of the table above (62 rows, several holding a run of sections of one roadmap), and the 13 sections named outside `*Needs:*` lines.
- Policy: the change is the package folder with its `additions/`; no pull-request number, process word,
  machine path, `gap:` token or "must provide" line in the README, the Lean file or the units; no record
  line on a new unit; the units' sources (EGA4-4, Stacks, SGA7VII) are those the README's References give.

Filed text: 12 sections compared; departures: none

- The twelve are Scope, Statuses, Instance arguments, Conventions, §§1–7 and The manuscript, with Additions 1–8 of filed §1 set against the eight units. The two rows `corrected: F01` of the earlier reports (the Check of filed §1 on the zero group, and the Check of filed §6 on `A = D = Spec k`, board issue 45396) were checked against the mathematics and hold: `O(1)` on `ℙ¹` is a non-zero pairing of `S` with `S`, and a row extension over `A = D = S` is `𝔾_m`, not `0`. Generalisations beside the filed forms ((étale multiplication), (fibrewise criterion), (multiplication), §3.5 (b′), (c′), §3.6 over any `S`, §3.7 (b), integer `n` in §1.1 (e)) each keep the filed form named as the special case.

Source independence: 14 passages compared with 4 sources (OAI26TCD four passages, OAI26lib seven files as statements, EGA4-4 two, Stacks one), none shared beyond single formulas; largest share OAI26lib, 98 of 107 locators (98 distinct file names in the Provenance section, against 5 of OAI26TCD, 2 of EGA4-4, 1 of Stacks, 1 of SGA7VII); contents compared with OAI26lib's files as fetched: the layers do not map onto its folders (§1.1 draws on five folders, Layer 3 on four), the order of the sections is forced by the `*Needs:*` lines (1.1 → 1.2 → 2.3 → 2.4 → 3.5, 3.6, 3.7): independent; the order of the clauses inside §§2.3 and 2.4 is that of the fields of the library's two classes (see the human reviewers' section).

Research link: The headline targets (dual abelian variety, `h¹ = dim`, Verschiebung, biextensions and the two extension criteria) are the duality inputs of the formal route to the Birch–Swinnerton-Dyer formula over function fields of OpenAI 2026 (preprint §13, Proposition 13.2 and Lemma 13.7); README Summary and OAI26TCD §13, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, unrefereed; seven of its files read) and OAI26TCD (preprint, not refereed), which carry every headline. Field: arithmetic geometry (abelian schemes), mathematics. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: lowest rung is Tau Ceti's `AbelianScheme`, `AbelianVariety`, `LineBundleClass`.

## Not verifiable

- SGA7VII (SGA 7 I, Exposé VII): uncertified in the manifest, text not read; it is cited for the definition
  of a biextension only, and §A2.12 derives its statements from §§A0.3, A2.2, A2.3.
- OAI26lib beyond the seven files read: the closed terms of the assembly file, the routes recorded in the
  Provenance section and the files for §1.1 and §3.6 (a)–(d) were not opened. The statuses "proved in the
  collection's Lean development" are carried as filed; for the six classes read, the statement side of each
  status was confirmed, the instance side was not.
- Elaboration: no Lean was run in this pass. The elaborated types supplied with the brief were compared
  with the README; the supplier's file with the appended declaration was not elaborated here.
- The sentence of §1.1 (b) that a dual pair of projective abelian schemes is a dual pair in the formal
  library's sense depends on that library's `DualPair` (file `Bi.lean`, not read).

## Source issues

- none

## For the human reviewers

- Licence: the clause lists of §2.3 and §2.4 keep the order of the fields of `IsogenyTheory` (14 of 14) and
  `DualTheory` (16 of 16) of OAI26lib; statements are reworded mathematics. The library is Apache-2.0 with an
  unfilled copyright placeholder (filed text).
- Licence: `exists_dual` in `Suggested.lean` shares its name with a field of `DualTheory`
  (`AbelianVarieties/DualSpec.lean` of github.com/openai/math); binders and statement differ.
- Not tested: OAI26lib, the source with the largest share of locators, was read in seven specification
  files only; wording and arrangement were not compared with its other files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3cd0646f37b0628f79bc6a521c80833caa445f2c", "job": "RT-AbelianDualityAndLifting~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
