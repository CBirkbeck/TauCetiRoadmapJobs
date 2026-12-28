<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48261#issuecomment-8144154929 -->
Review (claude) of 3cd0646

Verdict: accepted

**Source independence:** 20 passages compared with 4 sources (the seven section statements and six further passages against thirteen files of OAI26lib; two against EGA4-4; one against Stacks; four against OAI26TCD), none shared; largest share OAI26lib, 69 of 78 locators; contents compared with OAI26lib's folder tree: independent (three layers by what the final targets need, the order forced by the needs 1.1 → 1.2, 2.3 → 2.4 → 3.5, 3.6, 3.7). SGA7VII could not be read.

**Research link:** §§2.4, 3.5 and 3.6 are the duality, Frobenius–Verschiebung and biextension statements that the formal proof of the Birch–Swinnerton-Dyer formula over function fields in OpenAI (2026), OAI26lib, takes as classes; OAI26TCD, Proposition 13.2 and §13.2.2, uses polarisations and the Poincaré biextension. Rests on the README's Summary and the source files read.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the unrefereed OAI26lib source. The field is algebraic geometry. Its classes carry the filed headlines; its assembly and OAI26TCD connect them to function-field BSD. Native abelian schemes, line classes and cohomology provide the lowest rung at the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the two findings and the small correction of the previous review are repaired, and a fresh pass over all seven sections, the eight supplier units and the Lean file found no false statement, no missing hypothesis and no unowned prerequisite. `Suggested.lean` elaborates with `sorry` as its only warning, and none of its eight theorems closes in one tactic. There are two small corrections and one format note, none blocking.

## C01 — The Check of §3.5 for `n = 0` says `F = V = 1`, while the route says `F_c = c⁻¹` and `V_c = c`.

In the Checks of §3.5 of `packages/AbelianDualityAndLifting/README.md` (line 692) the first bullet reads "`n = 0`: `F = V = 1` and `[p⁰] = 1`". The route of the same section (lines 654–656) treats this case exactly: `c : H → G` is a Cartesian arrow along the identity of `S`, hence an isomorphism, `F_c = c⁻¹` and `V_c = c`. The two agree only when `H = G` and `c` is the identity; for any other `c` (say `H` a second copy of `G` and `c` a nontrivial automorphism) `F_c ≠ 1`. A reader who compares the Check with the route sees two different values for the same maps.

No result changes: `V_c ∘ F_c = c ∘ c⁻¹ = 1 = [p⁰]` either way. Writing the Check as "`n = 0`: `F_c = c⁻¹`, `V_c = c`, and `V_c ∘ F_c = 1 = [p⁰]`; for `c` the identity, `F = V = 1`" makes it agree with the route.

## C02 — The first paragraph of §3.5 gives properties of the relative Frobenius of every group, and cites for them a section that treats smooth groups only.

The opening of §3.5 (lines 622–627) says that the scheme morphism of `F_c` is finite, surjective and universally injective for every commutative group `G` over `S`, and of rank `p^(ng)` for `G` smooth; the parenthesis that follows cites ShimuraCompactifications §6.19 (the unit `packages/AbelianDualityAndLifting/additions/iterated-frobenius-verschiebung.md`) and a Tau Ceti rank lemma. Both speak of smooth `G` only (the unit: "for `G` smooth of relative dimension `g`, `F_n` is finite locally free of degree `p^(ng)`"). The first clause, for a group that is only separated and of finite type, is true but is supported by neither.

It is stated on main in `TauCetiRoadmap/SchemeAndStackFoundations/README.md` §0.29, which records Tau Ceti's Frobenius API: the Frobenius is a universal homeomorphism, integral and universally injective, and finite under a finite-type hypothesis. Clauses (a)–(d) use the smooth case only, so nothing depends on the general sentence. Either name SchemeAndStackFoundations §0.29 after "universally injective", or restrict the sentence to smooth `G`.

## N01 — The entry for FunctionFieldLeadingTerms under Downstream consumers lists a section and then its own clauses.

Line 880 reads "§§1.1, 1.1 (a) and (g), 2.4, 3.6 and 3.6 (c)": §1.1 contains its clauses (a) and (g), and §3.6 its clause (c). Listing the section once ("§§1.1, 2.4 and 3.6") or the clauses alone would say the same.

## Verified sound

### The previous review, remark by remark

| Earlier remark | State | The repaired passage, and what was recomputed |
|---|---|---|
| F01: the row extension of the zero abelian scheme was called `0` | repaired | README, Checks of §3.6, lines 796–799: "`A[n]`, `D[n]` and the characters of `A[n]` are `0`, and so are the points `y` and `z`, but every row extension is `𝔾_m`, not `0` (over `S = Spec 𝔽₃` it has the two rational points `1` and `2`)". An extension of `A = S` by `𝔾_m` has middle term `𝔾_m`; `#𝔾_m(𝔽₃) = 2`, `#0(𝔽₃) = 1`. (divide): `y = 0 = n·0`. (realize): `c = 1`, `y = 0`, `s` the unit section, which restricts to `c`. |
| F02: étaleness "iff" without `g > 0` | repaired | README, From TauCetiRoadmap.JacobianChallenge, lines 1182–1183: "and, for `g > 0`, étale iff `n` is nonzero in the field". JacobianChallenge §E.7 on main: "For positive-dimensional `A`, `[n]` is étale exactly when `(n : k) ≠ 0`". On `A = Spec 𝔽_p`, `[p] = id` is étale of degree `p⁰ = 1` with `p = 0` in the field: now excluded. |
| C01: `F ∘ V` written for `F ≫ V` | repaired | README line 651: "the homomorphism `V` with `V ∘ F`, in Lean `F ≫ V`". The two §3.5 theorems of `Suggested.lean` have `iterateRelativeFrobeniusCommGrpHom … ≫ V = (p ^ n : ℕ) • 𝟙`, an endomorphism of the source: `V ∘ F`. |

The repaired patterns were looked for in the rest of the package. Dimension zero: §1.1 *Zero group* (`P = P(0, id_H) = 0`), §3.7 and A1.10 (`U = S` on the zero abelian scheme, also for `n = p`), A2.11 (the empty locus is claimed for positive relative dimension only), A7.10 (`n = ±1`), A2.12 (rows `𝔾_m × Y`): each is true as written. Étaleness of multiplication: §2.3, its route and Checks, the scope section and the unit 5.6 state only "`n` invertible ⇒ étale", which holds in every dimension. Order of composites: every `V ∘ F` and `F ∘ V` in §§2.3 and 3.5, in the unit 6.19 and in the two Frobenius contracts names the right endomorphism. The one residue is C01 above (the `n = 0` Check against the repaired route). No maintainer's note was supplied.

### Source sample

OAI26lib was read at the manifest's commit, file by file (the texts were fetched from the manifest's repository; no entry of `sources.toml` was added or changed). AV is `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/AbelianVarieties/`.

| Target | Source opened | What the source has, against the README |
|---|---|---|
| 1.1 | AV `IsDual.lean`, `Bi.lean`, `Slice.lean`, `PairAdj.lean` | `IsBi` is the two additivity identities on sections over every `X → S`; `DualPair` is abelian + biadditive + `IsDual` on every Cartesian field fibre; `SameRow` quantifies over every `t : X → T`; `Faithful.base` and `Faithful.pull_right` (for a monomorphism); `PairAdj.iff_pull`, `comp`, `killed` (needs `IsBi` of `P`), `adj_n` (natural `n`), `base`, `unique` (needs faithful `P`). The README's (b)–(e) state these; its integer `n` in (e) is clause (c) (`P(nx, y) = n·P(x, y) = P(x, ny)`) read as an adjunction. |
| 1.2 | `InfinitesimalLifting/HopSpec.lean` | `AVUpper.bound`: `h¹ ≤ rdim x`; `AVLower.bound`: `rdim x ≤ h¹`; both for every field, abelian variety and point. As (a), (b). |
| 2.3 | AV `IsogenySpec.lean` | Fourteen fields: `image` (target any group), `flat`, `finite`, `of_finite` (`B.dim ≤ A.dim`), `of_surjective` (`A.dim ≤ B.dim`), `dim`, `killed`, `quasiInv` (both composites), `degree_pos`, `finrank`, `residueDegree` (generic point), `degree_comp`, `etale_mul` (locally Noetherian, `n` natural, a unit), `of_fibers` (locally Noetherian). All fourteen carried with these hypotheses; the last two beside their general forms. |
| 2.4 | AV `DualSpec.lean` (OAI26lib lines 46–113) | Sixteen fields: `exists_dual`, `pair`, `swap`, `dim`, `isogenous`, `polar`, `diagonal` (`L + [−1]^*L`), `row_injective`, `base_row_injective` (any `S → Sp k`), `torsion` (`n ≠ 0`), `universal` (`B` an abelian variety, `Q` biadditive, `∃!`), `product`, `descent` (`P` biadditive), `split` (closed immersion), `cube`, `mul` (locally Noetherian). All sixteen carried. |
| 3.5 | AV `FrobSpec.lean`, `VerschSpec.lean` | `FVAdjunction.fr`: `P.pull 1 d.versch = (P.base a d).pull a.fr 1`; `.versch`: `(P.base a d).pull 1 d.fr = P.pull a.versch 1`; locally Noetherian, abelian, `P` biadditive, any `n`. `VerschDegree.degree`: isogeny of degree `(p ^ n) ^ A.dim` over a field. As (b), (c). |
| 3.6 | `…/PadicHeights/Frame.lean`, `IntegralFrame.lean`; `Biextensions/Bend.lean`; AV `ExtensionSpec.lean` | `tr_local` (the shift vanishes for a local homomorphism), `tr_mul`, `tr_pull`; `Axial`; `Biext` with `l_one`, `l_three`, `r_one`, `r_two`, `comm_l/r`, `assoc_l/r` and `quad`, the formulas of (a) term for term; `Gauge` and `SBend` with the `move`, `left`, `right` laws of (b); `Skein` with `i`, `p` and its frame realisation. `ExtensionCriteria.divide` and `.realize`: commutative ring `k` with `Sp k` locally Noetherian, `DualPair A D B.pic`, `n ≠ 0`, the row of `B.flip` at `y`, `y = 0 → c = 0`, `ι ≫ s = c ≫ E.i`. As (e). |
| 3.7 | AV `PairSpec.lean` | `PairSpreadTheory.spread`: locally Noetherian, `p` prime with `p = 0`, abelian, biadditive, a dual field fibre; an open `U` and every base change into it a dual pair. As (a). |

Also read: AV `RigidSpec.lean` (bijectivity of `Γ(S, O_S) → Γ(A, O_A)` over a locally Noetherian base: (Rig) as the Conventions state it). EGA4-4: Corollaire 17.9.5 (EGA4-4 line 3056, printed p. 80: both locally of finite presentation over `S`, the source flat, an isomorphism iff one on every fibre) and Corollaire 18.12.6 (EGA4-4 line 7398, printed p. 182: closed immersion ⇔ proper monomorphism). Stacks, Lemma 28.5.10, Tag 054F (Stacks line 269: locally Noetherian, a specialisation is realised by a discrete valuation ring). OAI26TCD: Proposition 13.2 on printed p. 62, its proof to p. 63; §13.2.2 on p. 64; Lemma 13.7 on p. 65; §13.3.1 on p. 68; §13.4.1 on p. 70. All five cited works have manifest entries.

### Adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.6 Check, `A = D = S` (repaired) | `S = Spec 𝔽₃`, `n = 2` and `n = 3` | `A[n] = S`; `Hom(S, 𝔾_m) = {1}`; row `E ≅ 𝔾_m`, 2 points against 1 for `0`; `nz = 0 = y`; `s|_(A[n]) = 1 = c` | true | none |
| JacobianChallenge §E.7 contract (repaired) | `Spec 𝔽_p`, `n = p`; `E/𝔽_p`, `n = p`; `E/ℚ`, `n = 2` | `g = 0`: degree `p⁰ = 1`, étale, `p = 0`: outside the iff. `g = 1`: `d[p] = 0`, degree `p²`, not étale; `d[2] = 2 ≠ 0`, étale of degree `4` | true | none |
| §3.5, `F ≫ V` (repaired) | `𝔾_m/𝔽_p`, `n = 1` | `F = (z ↦ z^p)`, `V = 1`, `F ≫ V = (z ↦ z^p) = [p]` on the source | true | none |
| §3.5 Check `n = 0` against the route | `c` an isomorphism `H → G` | route: `F_c = c⁻¹`, `V_c = c`, composite `1`; Check: `F = V = 1`, equal only for `c = id` | loose | C01 |
| 1.1 (b)–(c), biadditivity | `P = pr₁^*O(0)` on `E × E`; `G = S` | `P(id, 0) = O(0)`, degree `1 ≠ 0`; on `S × H`, `P = P(0, id_H) = 0` | wrong model excluded | none |
| 1.1 (d)–(e), faithfulness, kernels | `P = 0` on `E × E`; Poincaré class, `j : E[2] → E` | rows of `y ≠ 0` and `0` both `0`: not faithful. `([2] × j)^*P = P(x, 2jy) = P(x, 0) = 0`. Poincaré: the universal point of `A_T` gives the class of `L_y` in `Pic(A_T)`, which fixes the rigidified bundle up to a unit of `T` | true | none |
| 1.1 (f), isomorphism criterion | `i = [2]` on `E` | `(1 × [2])^*P = 2P`, classifier `[2]` of degree `4 ≠ 1` | true | none |
| 1.1 (g), tangent modules | `𝔾_m`; `μ_p` over an `𝔽_p`-algebra; `[2] + [3]` | `(1 + bε)(1 + b′ε) = 1 + (b + b′)ε`; `a·(1 + bε) = 1 + abε`; `(1 + bε)^p = 1 + pbε = 1`, so `Tan = R`; `2b + 3b = 5b` | true | none |
| 1.2, `finrank_cohomology_one_eq_dim` | `Spec k`; `E`; `E₁ × E₂`; `E × α_p`; `𝔾_a` | `0 = 0`; `1 = 1`; `2 = 2`; `1·p + 1·0 = p > 1 = rdim`; `0 < 1` | true; smoothness and properness are needed | none |
| 2.3, criteria and degrees | `E → E²`; `E² → E`; `[2]`; `[2] ∘ [3]`; Frobenius `F` of `E` | finite with `dim B = 2 > 1`; surjective with `dim A = 2 > 1`; degree `4` in every characteristic; `36 = 4·9`; `g ∘ F = 1` would need `p · deg g = 1` | true | none |
| 2.3 (étale multiplication), unit 5.6 | `[2]` on `𝔾_a/𝔽₂`; `[n]` on `𝔾_m/ℤ[1/n]`; constant `ℤ/2` over `ℤ[1/2]` | differential `0`, the map is `0`; differential `n`, a unit; two copies of the base onto the zero section: étale, not surjective | true | none |
| 2.4 (polar), sign | `E`, `L = O(0)` | `t_a^*O(0) = O([−a])`, so `φ(a) = O([−a] − [0])`; with `[a]` it solves the equation for `−L`, of degree `−1` | true | none |
| 2.4 (diagonal), (cube) | `E`, `L = O(0)`; `L = O([a])`, `2a ≠ 0` | `[2]^*L = 3L + [−1]^*L` (exponents `n(n+1)/2 = 3`, `n(n−1)/2 = 1`), so `[2]^*L − 2L = L + [−1]^*L`, degrees `4 − 2 = 1 + 1`. Cube for `(x, y, −y)`: `(x+y)^*L + (x−y)^*L = 2x^*L + y^*L + (−y)^*L`; at `x = y = id` it is `[2]^*L = 3L + [−1]^*L`, and `4L` would need `[−a] ∼ [a]`, that is `2a = 0` | true; differs from the pinned parallelogram law, as the Check says | none |
| 2.4 (torsion) | `t ∈ E[2]`, characteristic `≠ 2` | `2([t] − [0])` principal; the point of `O([t] − [0])` is `t`, `2t = 0` | true | none |
| 2.4 (characterisation), `IsUniversalPairing`, `exists_dual` | `2P` on `E × E`; `Q = pr₂^*M`; `P + pr₁^*M`, `M ≠ 0` | `P = (1 × g)^*(2P)` needs `[2]g = 1`, `4·deg g = 1`; `Q(0, y) = y^*M ≠ 0`, so not biadditive; for `Q = 0` no `g` has `(1 × g)^*(P + pr₁^*M) = 0`, the restriction to `A × 0` being `M` | the predicate excludes isogenous and non-biadditive models | none |
| 2.4 (descent), `isUniversalPairing_of_baseChange` | `K = k`; `2P` over an extension | identity base change returns `P`; the classifier `[2]_K` keeps degree `4` | true | none |
| 3.5 (b′), `exists_verschiebung_adjunction` | `n = 0`; general `n` | `n = 0`: both sides `P`. Along `1 × F_d`: left `(1 × [pⁿ])^*P = pⁿP`, right the Frobenius pullback `pⁿP`; the difference is a character of `ker(F_d)_A`, trivial on `0 × ker F_d`, hence `1` since units of `A ×_S T` come from `T` | true over every base | none |
| 3.5 (c′), (d), `exists_verschiebung_isogeny`; unit 6.19 | `g = 0`; `E`; `𝔾_a`; `α_p` | rank `1`; `deg F_n = deg V_n = pⁿ`, product `p^(2n) = deg [pⁿ]`; `V = 0` on `𝔾_a`, not an isogeny; `F = 0 = [p]` on `α_p`, so `V` not unique. Induction: `V_n F_n = V₁[pⁿ⁻¹]F₁ = [pⁿ]`, `F_n V_n = F′[p]V′ = [pⁿ]` | true | none |
| 3.6 (e), signs; unit A7.10 | frames of the line of `y`; push-out along `c` | functions of weight one on the frames of `L` under scaling are sections of `L⁻¹`, so the row is `E_(−y)`. On `(𝔾_m × A)/{(c(h), −h)}`: `F(a − h) = c(h)⁻¹F(a)`, so `F(a + h) = c(h)F(a)` and `β(∂c) = c`; `s(h) = (1, h) = (c(h), 0)`. So (realize) takes `y = −∂c`, and at `y = ∂c` the restriction is `c⁻¹` | consistent with A3.5 and A7.2 on main | none |
| 3.6 (e), (divide) | `n = ±1`; general `n` | `A[±1] = 0`, `z = ±y`. In general `0 → Hom(A[n], 𝔾_m) → A^∨(S) → A^∨(S) → Ext¹(A[n], 𝔾_m)` with middle map `[n]` | true | none |
| Unit A2.12 | constant `X = Y = ℤ`, unit `u`; `Y = 𝔾_m` | `u^(mn)` is `1` at `(0, 0)` and `u` at `(1, 1)`: abelian schemes are needed for uniqueness; splittings `(y^a, y)`, `a ∈ ℤ` | true | none |
| Unit A3.14 | `id`; `[2]` on `E`; Frobenius of a supersingular `E` over `k[t]/(t²)` | one bundle; four characters and four bundles; `(1 + th)(1 + th′) = 1 + t(h + h′)`, a nontrivial character of `α_p` | true | none |
| 3.7 (b), `isClopen_dualityLocus`; units A1.10, A2.11 | `id`; `[p]` on `E/ℤ_(p)`; two copies of `Spec ℤ_(p)`; `[p]` on `𝔾_a/ℤ_(p)`; `S = ∅` | `S`; degree `p²` on both fibres, `∅`; the first copy; the generic point only (not proper); `∅` | open and closed for abelian schemes | none |
| Unit 3.15 | `𝔾_m`; `GL₂`; `μ_p` | as in 1.1 (g); `(I + εM)(I + εN) = I + ε(M + N)` in both orders | true | none |

For A1.10 the argument was followed: the rank-one locus of the finite, finitely presented kernel is open and the kernel is trivial there (the complement of the unit summand is of finite type with zero fibres); closedness uses A1.8 (2) on main, which gives the bijection `Hom_S(X, A) → Hom_η(X_η, A_η)` over a connected Dedekind base and says the extension of a homomorphism is one.

### Supplier citations

Main is the content repository at commit 077d7d351524; the two DivisorClasses roadmaps were read at their open heads, as the section check reports. "Unit" means a unit of this package under `packages/AbelianDualityAndLifting/additions/`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1 and 1.2 | open head | yes | Lie algebra through dual numbers; `Represents` (neutral, based, primitive, unique classifier), (c) (i)–(vii), (d), the `Spec k` Check |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§10.1 and 10.4 | open head | yes | projective through a finite index set; the statement file's notions |
| 1.1 | AbelianSchemesAndArithmeticModuli §§A0.1, A0.3, A1.2, A2.2 and A2.10 | main | yes | points API and field equivalence; units from the base after base change; rigidity and commutativity; dual, Poincaré bundle, dual map; `Pic⁰` as the kernel of `L ↦ φ_L` |
| 1.1 | JacobianChallenge §§E.2 and E.4 | main | yes | projectivity; `(f × 1)^*P_B ≅ (1 × f^∨)^*P_A` |
| 1.1 | FunctorOfPoints §§4.4 and 5.1 | main | yes | local representability; `tangentSpace` through dual numbers |
| 1.1 | SchemeAndStackFoundations Layer 3 (§3.15) | unit | yes | kernel of reduction, `Hom_R(s^*ω_G, R)`, naturality, base change |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3 and 2.4 | open head | yes | `exists_represents`; `Lie(D) ≅ H¹(X, O_X)` |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A2.1 and A2.2 | main | yes | `Pic⁰` smooth, proper, of the relative dimension of `A` |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A6.1 and A6.3 | main | yes | `surjectiveHom_flat`; `[n]` of rank `|n|^(2g)`; degree as the function-field degree, multiplicative in equal dimension; images |
| 2.3 | GroupSchemesOverABase §4.9 | main | yes | `exists_flat_closedImmersion_factorization` for quasi-compact homomorphisms |
| 2.3 | GroupSchemesOverABase Layer 5 (§5.6) | unit | yes | after §5.5, the layer's last unit; it sets aside the layer's connected-fibre hypothesis in its first sentence |
| 2.3 | ModularCurves §§0.2 and 0.10 | main | yes | finite locally free groups; fppf quotients, exact |
| 2.3 | JacobianChallenge §E.7 | main | yes | degree `|n|^(2 dim A)`; étale iff, for positive dimension |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3, 2.4 and 3.6 | open head | yes | §3.6 (b): `r ∘ f = n·1` for a finite homomorphism of proper geometrically connected commutative groups |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | open head | yes | the duality predicate of the statement file |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A1.1, A1.5, A2.1, A2.2, A2.3, A2.4, A2.5, A2.10, A3.2, A6.5 and A6.16 | main | yes | locally constant dimension; cube and `[n]^*L`; Mumford bundle `= (id × φ_L)^*P`; `deg φ_L = χ(L)²`; `NS` torsion-free; reducibility |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11) | unit | yes | classifying homomorphism, isomorphism over a clopen locus |
| 2.4 | JacobianChallenge §§E.1, E.2, E.3 and E.5 | main | yes | cube over a field; projectivity; dual; `φ_L(a) = t_a^*L ⊗ L⁻¹` |
| 3.5 | AbelianSchemesAndArithmeticModuli §§A0.3, A2.2, A3.5 and A6.1 | main | yes | units; base change of the dual; `β` with `F(v + x) = β([M])(x)F(v)`; `deg f^∨ = deg f` |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A3 (§A3.14) | unit | yes | characters of the kernel, nilpotents included |
| 3.5 | ShimuraCompactifications §6.18 | main | yes | `F`, `V`, both composites `[p]`; degree `p^g` and uniqueness for smooth `G` |
| 3.5 | ShimuraCompactifications Layer 6 (§6.19) | unit | yes, `n ≥ 1`, smooth `G` | the README treats `n = 0` itself; see C02 for the general first clause |
| 3.5 | HodgeTateAndCanonicalSubgroups §0.27 | main | yes | `V = (F_(A^∨))^∨`, both composites, agreement with §6.18, base change, `deg V = p^g` |
| 3.6 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A2.2, A2.3, A3.5 and A7.2 | main | yes | A7.2: functions of weight `χ` are the sections of `c(χ)`, the sign of Convention (iii) |
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.12) | unit | yes | laws, uniqueness on abelian schemes, row operations, lifting |
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A7 (§A7.10) | unit | yes | `∂`, divisibility, the splitting over `[n]` |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | (c) (v): representing survives field extension |
| 3.7 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11) | unit | yes | as above |
| unit A1.10 | AbelianSchemesAndArithmeticModuli A1.1, A1.8; SchemeAndStackFoundations §0.9 | main | yes | A1.8 (2); limits and Noetherian approximation |
| unit A2.11 | AbelianSchemesAndArithmeticModuli A0.3, A1.2, A2.2 (and the unit A1.10) | main | yes | rigidified Picard sheaf; zero-preserving maps are homomorphisms |
| unit A2.12 | AbelianSchemesAndArithmeticModuli A0.3, A1.1, A1.2, A2.2, A2.3; SchemeAndStackFoundations §1.15 | main | yes | torsors |
| unit A3.14 | AbelianSchemesAndArithmeticModuli A0.3, A3.1, A3.5; SchemeAndStackFoundations §§1.1 and 1.15; AlgebraicModuliForArithmeticGeometry §3.1 | main | yes | `qcoh_fpqc_descent`; `finiteLocallyFreeDescent` |
| unit A7.10 | AbelianSchemesAndArithmeticModuli A0.3, A3.5, A7.2; SchemeAndStackFoundations §§2.9 and 2.9a | main | yes | `𝔾_m` on the big site; fppf cohomology |
| unit 6.19 | ShimuraCompactifications 6.18 | main | yes | as above |
| unit 5.6 | SchemeAndStackFoundations §§3.8 and 4.1 | main | yes | `invariant_differentials`; `smooth_lifting_torsor`, `etale_iff_formallyEtale` |
| unit 3.15 | SchemeAndStackFoundations §3.8 | main | yes | `ω_G = e^*Ω¹_(G/S)` |

The sections named in the provenance and scope sections only also resolve: AlgebraicModuliForArithmeticGeometry §7.2 (`universal_functions`), EllipticSurfacesAndUniruledness §0.4, AbelianSchemesAndArithmeticModuli §§A4.4 and A4.5a on main; DivisorClassesOnSurfacesOverFiniteFields §§10.6 and 10.7 and ResolutionInPositiveCharacteristic §8.1 at their open heads.

The eight units take the ids after the last unit of their layers on main (A1.9, A2.10, A3.13, A7.9, 6.18, 5.5) or the id assigned to the layer (3.15 in Layer 3 of SchemeAndStackFoundations, whose last heading is 3.8). Each is stated in its supplier's generality (any base, nilpotents kept, no hypothesis special to this roadmap), carries a needs line and no record line, and cites sources only by locators this README gives. No other open pull request or board package adds one of these ids.

The dependency check and the check of the needs of sections returned:

```text
depcheck: 170 roadmaps, 1053 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 077d7d351524 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. Every supplier is on main or earlier in the merge order; none is on the list of roadmaps never to cite. The planned consumers are named as planned, and none is cited as a supplier.

### Pins, duplication and the Lean file

All 67 library names in code font in the README and the units were resolved at the pinned Mathlib and Tau Ceti. Those whose statement matters were opened (paths relative to the pinned libraries):

- `TauCeti.GroupScheme.degree`, `degree_eq_finrank`, `degree_pos`, `finrank_hom_hom_left`, `degree_comp` in `TauCeti/AlgebraicGeometry/GroupScheme/Degree.lean`: the degree at `s` is the rank of the kernel, equal to the rank at the unit, positive; `degree_comp` asks `f` finite, flat and surjective and `g` finite and flat. As the contract says.
- `TauCeti.GroupScheme.factorisationDual`, `comp_factorisationDual`, `factorisationDual_comp` in `…/GroupScheme/Isogeny/FactorisationDual.lean`: both composites are `[n]` for an isogeny of constant degree `n`.
- `TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank` in `…/GroupScheme/KilledByRank.lean`: constant rank `n` gives `x ^ n = 1` on every point.
- `TauCeti.AlgebraicGeometry.AbelianVariety.flat_of_surjective`, `image`, `toImage`, `imageι`, `toImage_imageι`, `dim` (valued in `WithBot ℕ∞`), `smooth`, `isCommMonObj`, `ofGeometricallyIntegral`; `AbelianScheme.IsIsogeny` and `isIsogeny_iff_isFinite_and_surjective`.
- `TauCeti.AlgebraicGeometry.LineBundleClass.pairing` and `ParallelogramLaw` in `…/LineBundle/GroupPairing.lean`: the pairing is `(x + y)^*c − x^*c − y^*c + 0^*c`; the law is `(x + y)^*c + (x − y)^*c + 2·0^*c = 2(x^*c + y^*c)`, which at `x = y = id` over a field reads `[2]^*c = 4c`. The Check of §2.4 is right that this is not the cube clause.
- `AlgebraicGeometry.Scheme.Modules.frameTorsor` in `…/LineBundle/FrameTorsor.lean`: a unit `g` acts by `φ ↦ φ ∘ g⁻¹`, as the Check of §3.6 says. It is a sheaf torsor, not a group extension.
- `AlgebraicGeometry.Scheme.Hom.isoLocus` in `…/Morphisms/IsoLocus.lean`: the union of the opens of the target over which `f` is an isomorphism.
- `TauCeti.AlgebraicGeometry.EllipticCurveGeom.verschiebung` and `etale_mulBy_left_of_forall_intCast_ne_zero`: the elliptic cases only. `CategoryTheory.CommGrp.instPreadditive` in `TauCeti/CategoryTheory/Monoidal/Cartesian/CommGrp.lean`.

By object: the pinned Tau Ceti has no dual abelian variety or Poincaré class, no Verschiebung beyond elliptic curves, no theorem equating `h¹(A, O_A)` with the dimension, and no openness statement for isomorphism loci of homomorphisms of abelian schemes; none of the eight theorems restates a pinned declaration.

`packages/AbelianDualityAndLifting/Suggested.lean` was elaborated with `lake env lean` from the content checkout: eight warnings `declaration uses sorry` (lines 98, 117, 124, 135, 147, 164, 183, 206), no error, no other warning. It has no `set_option`, no sorried data, and imports six modules of the pinned libraries only. The unit `additions/isomorphism-locus-open-closed.lean`, appended to a copy of `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/Suggested.lean`, elaborates as well, with `sorry` warnings only.

One-tactic probe, on a copy, for all eight theorems: `rfl`, `simp`, `infer_instance`, `simp_all` and `trivial` each fail to close every one of them. None restates a definition, mirrors a Check or treats a boundary case; the five definitions are each used by a theorem. The elaborated types of the thirteen declarations were compared with the README: the field instances, `[Algebra k K]`, `[Fact p.Prime]`, the hypothesis `(p : Γ(S, ⊤)) = 0`, the two `IsCommMonObj` instances of the adjunction and `SmoothOfRelativeDimension g` are all present; nothing was lost to a section variable. The thirteen names in code font that the README gives as this roadmap's own are the thirteen declarations of the file, and the one name the unit A1.10 gives is declared by its Lean unit.

Headline theorems of the Summary against the file: the dual (`exists_dual`, `isUniversalPairing_swap`, `exists_polarisation`, `isUniversalPairing_of_baseChange`) with `finrank_cohomology_one_eq_dim`; openness (`isClopen_dualityLocus`); Frobenius and Verschiebung (`exists_verschiebung_adjunction`, `exists_verschiebung_isogeny`); the extension criteria are named in the module docstring as not statable, for want of biextensions and row extensions, which the pins lack (they have line classes and the frame torsor only). The docstring also names §2.4 (comparison) and the last clause of §1.1 (e), which need the dual abelian scheme, absent at the pins. Both reasons hold at the pins as read above.

Ownership: the open roadmap pull requests and the board's packages were searched for the objects this roadmap owns. The relative dual, Poincaré bundle, Mumford map and extensions by tori stay with AbelianSchemesAndArithmeticModuli, which this roadmap cites and extends by five units; the representing predicate, Picard representability and the tangent comparison stay with DivisorClassesOnSurfacesOverFiniteFieldsPartII. This roadmap owns pairings as line classes over a base, dual pairs, the universal-pairing characterisation, the field statements in the formal library's shape, the Frobenius adjunction and the extension criteria. No object has two owners.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartII (open), AbelianSchemesAndArithmeticModuli (main; its open revisions drop no id cited here), TateShafarevichFiniteness and ModularCurves (main); the list by results and headings is empty. Shared objects and owners: the representing predicate, Picard varieties and their tangent spaces → DivisorClassesOnSurfacesOverFiniteFieldsPartII; the dual abelian scheme, Poincaré bundle, isogenies, Weil pairings and torus extensions → AbelianSchemesAndArithmeticModuli; elliptic duality → ModularCurves; nothing shared with TateShafarevichFiniteness.

### Downstream use

The statements are the dual of the Summary and of the filed §4, and the two interfaces the planned consumers name (extension criteria, duality locus).

Downstream use: duality of an abelian variety over a field, 7 clauses: abelian variety → pinned `AbelianVariety`, §1.1 (a); class on the product → pinned `LineBundleClass`; biadditive → `IsBiadditive`, §1.1 (b); universal → `IsUniversalPairing`, §2.4 (characterisation); existence with equal dimension → §2.4 (existence), (dim), AbelianSchemesAndArithmeticModuli §§A2.1, A2.2; exchange and polarisation → §2.4 (swap), (polar), §A2.3; descent along a field extension → §2.4 (descent), `pairingBaseChange`, `fibreAt`.

Downstream use: division and realisation through row extensions, 6 clauses: abelian schemes in a dual pair → §1.1 (b), §2.4 (comparison); biextension → §3.6 (a), unit A2.12; row extension of the transposed biextension at `y` → §3.6 (d), A2.12; `n ≠ 0` and `A[n]` → AbelianSchemesAndArithmeticModuli §§A3.2, A3.5; a lift of `A[n]` gives `y = nz` → §3.6 (e), unit A7.10 (2); every character is a restriction over `[n]` → §3.6 (e), A7.10 (1), (3), with `y = −∂c`. Not statable at the pins, as the docstring says.

Downstream use: the duality locus, 5 clauses: abelian schemes over any `S` → pinned `AbelianScheme`; biadditive class → `IsBiadditive`; residue fibres → `fibreAt`, `Scheme.fromSpecResidueField`, `pairingBaseChange`; open and closed → §3.7 (b), units A1.10, A2.11; every base change into the locus is a dual pair → `IsDualPair`, §2.4 (descent), DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (c) (v). Written in `isClopen_dualityLocus`, which elaborates with no hypothesis beyond the README's.

### Filed text

Compared with the filed text of board issue 45396, section by section.

| Filed section | In the package | Result |
|---|---|---|
| §1 (a)–(g), Check | §1.1, Conventions | carried; (a) coverage cited to Tau Ceti and JacobianChallenge §E.2; (g) module structure cited to the unit 3.15; the adjoint pair `([n], [n])` for integer `n` is the filed (c) for integers; the zero-group Check as corrected in the design round |
| §1, Additions 1–8 | units A1.10, A2.11, A3.14 (with HodgeTateAndCanonicalSubgroups §0.27), 6.19, A7.10, 5.6, A2.12, 3.15 | carried, each at the end of the layer of its home; A1.10 and A2.11 add closedness |
| §2 | §1.2 | same; both inequalities, both statuses |
| §3 | §2.3 | fourteen clauses carried; seven cited to pinned declarations or sections; the two locally Noetherian clauses kept as the special cases of the general ones |
| §4 | §2.4 | sixteen clauses carried; (split) cited to DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 (b), (multiplication) to AbelianSchemesAndArithmeticModuli §A3.2 (1); the filed Comparison is (comparison); statuses as filed |
| §5 | §3.5 | (a), (b), (c) carried, with (b′), (c′), (d) beside them |
| §6 | §3.6 | (a)–(e) carried over `S`, the filed `Spec k` as the special case; Check `corrected: F01` (filed: "every group is `0`"; now: the kernels, characters and points are `0`, every row extension is `𝔾_m`) |
| §7 | §3.7 | (a) is the filed statement; (b) added beside it |

The filed citations follow their texts under the names they have now: DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1–4 and 6 are its §§1.1, 1.2, 2.3, 2.4 and 3.6; the top's §§1(a), 3(b), 5(b) and 12(a) are its §§10.1, 10.4, 10.6 and 10.7; ResolutionInPositiveCharacteristic §3 is its §8.1. The end goal of the filed "Why it matters" opens the Summary.

Filed text: 7 sections compared, with the 8 additions and the paragraphs on scope, statuses, instance arguments and the manuscript; departures: none.

### Beyond the filed text

The closedness of the two loci; (b′), (c′) and (d) of §3.5 over every base; (characterisation) in §2.4 and the Lean predicates built on it; the arbitrary-base forms of (étale multiplication), (fibrewise criterion), (multiplication) and §3.6; the Checks that separate wrong models; the sources EGA4-4, Stacks and SGA7VII, cited in the units A1.10 and A2.12.

Source independence: 20 passages compared with 4 sources (the seven section statements and six further passages against thirteen files of OAI26lib; two against EGA4-4; one against Stacks; four against OAI26TCD), none shared; largest share OAI26lib, 69 of 78 locators; contents compared with OAI26lib's folder tree: independent (three layers by what the final targets need, the order forced by the needs 1.1 → 1.2, 2.3 → 2.4 → 3.5, 3.6, 3.7). SGA7VII could not be read.

Research link: §§2.4, 3.5 and 3.6 are the duality, Frobenius–Verschiebung and biextension statements that the formal proof of the Birch–Swinnerton-Dyer formula over function fields in OpenAI (2026), OAI26lib, takes as classes; OAI26TCD, Proposition 13.2 and §13.2.2, uses polarisations and the Poincaré biextension. Rests on the README's Summary and the source files read.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the unrefereed OAI26lib source. The field is algebraic geometry. Its classes carry the filed headlines; its assembly and OAI26TCD connect them to function-field BSD. Native abelian schemes, line classes and cohomology provide the lowest rung at the pins.

## Not verifiable

- SGA7VII (SGA 7 I, Exposé VII, Lecture Notes in Mathematics 288) is recorded as uncertified and was not read. The unit A2.12 attributes the notion of biextension to it by its exposé alone; its definition and its assertions on abelian schemes are derived in the unit from the sections its needs line cites.
- OAI26lib was read as text; nothing in it was built. Its implementing files beyond the specification classes and definitions listed above (the proofs, the assembly file) were not reopened in this round; the statuses "proved in the collection's Lean development" rest on the earlier round's reading of them.
- The supplier sections are roadmap targets, read as statements with their hypotheses; they are not proved declarations.

Automatic checks set aside as false positives: the six citations reported as found nowhere (AbelianSchemesAndArithmeticModuli §§A1.10, A2.11, A2.12, A3.14 and A7.10, SchemeAndStackFoundations §3.15) are the units this package delivers.

## Source issues

- none

## For the human reviewers

- Licence: `packages/AbelianDualityAndLifting/sources.toml` records OAI26lib and OAI26TCD as author-hosted under Apache-2.0; the filed text says the copyright line of the licence's appendix is not filled in.
- Reuse: §§2.3 and 2.4 keep the selection of fourteen and sixteen statements of two specification classes of OAI26lib (AV `IsogenySpec.lean`, `DualSpec.lean`), in prose, as filed. The Lean declarations here share no name or signature with them.
- Not tested: SGA7VII could not be read; it is not the source with the largest share of locators.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3cd0646f37b0628f79bc6a521c80833caa445f2c", "job": "REV-PKG-AbelianDualityAndLifting~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
