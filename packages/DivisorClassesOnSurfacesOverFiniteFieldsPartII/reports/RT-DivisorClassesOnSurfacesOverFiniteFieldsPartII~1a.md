<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44669#issuecomment-8034802986 -->
Red team round 1 pass a (claude) of d786a40

Verdict: needs_changes

**Source independence:** 8 passages compared with 6 sources (KLE05 proof of Theorem 5.11 and Definition 5.9, BRI16 Lemma 2.9.1 and proof of Theorem 5.2.2, POO04 Theorems 1.2 and 3.1, MILJV Theorem 10.1, OAI26TCD proof of Proposition 13.2), none shared beyond forced phrases of at most seven words; largest share OAI26lib, 23 of about 36 locators; contents compared with OAI26lib (a folder of modules, no table of contents; 13 of 23 named files read): independent, the order of §§1.2–3.8 being forced by their *Needs:* lines (2.3 and 2.4 need 1.2; 3.7 needs 2.3 and 2.4; 3.8 needs 2.5, 3.6 and 3.7).

**Research link:** The Jacobian retract of §3.8 (a) feeds the formal proof (OpenAI, 2026) that `Ш` is finite over global function fields, Proposition 13.2 of OAI26TCD; classical statements: Kleiman (2005) on `Pic⁰` and its tangent space, Milne (1986, Theorem 10.1), Poonen (2004). Rests on the README's provenance section and OAI26TCD §13.1, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", here the OpenAI collection): it meets the published-mathematics test for the representing predicate and the point-level retracts, which only its Lean library carries. Field: algebraic geometry. No cited author matches the pull request's author. Classical parts: Kleiman (AMS, 2005), Poonen (Ann. of Math. 160, 2004), venues from the manifest.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) §1.1 builds the dual-number tangent space of a group scheme, its vector-space structure and its comparison with the Zariski tangent space as its own targets, although FunctorOfPoints §5.1 on main owns all three and the pinned Tau Ceti already has the carrier and the module structure

   An implementer of §1.1 would build a second copy of an object the library has, and the two bullets of §1.1
   ("`Lie(G)` is a `k`-vector space, and a homomorphism induces a `k`-linear `Lie(f)`, functorially"; "`Lie(G)` is
   the Zariski tangent space of `G` at the origin", README lines 101–108) would have two owners.
   `TauCetiRoadmap/FunctorOfPoints/README.md` §5.1 ("Tangent spaces via dual numbers") defines
   `TauCeti.FunctorOfPoints.tangentSpace F x` as the fibre over `x` of `F(A[ε]) → F(A)`, gives it the module
   structure with scalars acting through `ε ↦ aε`, proves functoriality of the differential, and states the
   comparison with the Zariski tangent space at a `k`-rational point of a scheme over a field
   (`tangentSpaceEquivZariski`); its Checks include `T_1 μ_p = k` over `𝔽_p`, the Check §1.1 repeats. At the pin,
   `TauCeti.FunctorOfPoints.tangentSpace` is in `TauCeti/AlgebraicGeometry/FunctorOfPoints/Infinitesimal/TangentSpace.lean`,
   and the module structure on it for an infinitesimally linear functor (`instModule`) and the linear
   differential `tangentMapLinear` are in `Infinitesimal/InfinitesimallyLinear.lean`. `Lie(G)` of §1.1 is this tangent space
   for the functor of points of `G` at the origin. §1.1 cites none of it (its *Needs:* line, lines 126–133, and
   the contracts "From Tau Ceti" have no FunctorOfPoints entry) and sources the comparison to KLE05 instead.

   Smallest repair: in §1.1 say that `Lie(G)` is the tangent space of FunctorOfPoints §5.1 of the functor of
   points of `G` at the origin (Tau Ceti `TauCeti.FunctorOfPoints.tangentSpace`), cite §5.1 for the vector-space
   structure, the linearity of `Lie(f)` and the Zariski comparison, and keep as this roadmap's own statement only
   what §5.1 does not have: that for a group scheme the addition of §5.1 is the group law on the kernel of the
   reduction (the sentence on `G × {0}` and `{0} × G`, with its KLE05 locator). Add FunctorOfPoints §5.1 to the
   *Needs:* line of §1.1, to the Layer 1 Dependencies and to the supplier contracts. The three definitions
   `dualNumberPoint`, `reduction` and `lieScalar` of `Suggested.lean` are on `Over (Spec k)` and are needed to
   state 2.4; they can stay as they are.

2. **F02** (P2) The route of §3.6 (b) replaces the filed citation of ModularCurves §0.10 by GroupSchemesOverABase §§4.1 and 4.9 and SchemeAndStackFoundations §1.17, and the package's record calls the section "same"

   The filed text, §6 (board issue 41544), takes the quasi-inverse of an isogeny from "MC §0.10" (route and
   Needs: "MC §§0.2, 0.10"). README §3.6 (lines 429–448) cites ModularCurves §0.2 only and takes the quotient
   from GroupSchemesOverABase §4.9 (`exists_flat_closedImmersion_factorization`), §4.1 and
   SchemeAndStackFoundations §1.17. A filed citation re-pointed to another roadmap is a departure, and the
   package report's row for §6 reads "same … (review question)", with no finding behind it.

   The new route is sound; what is missing is the record. ModularCurves §0.10 constructs the fppf quotient and
   its exact sequence for "a group scheme `G` as in §0.2" (a section on finite locally free group schemes) and
   proves the quotient a scheme only "for `G` affine over `S`", sending the elliptic case to its §2.2. A proper
   geometrically connected `D` of positive dimension is not affine, so §0.10 does not give `D/N` as a scheme;
   whether its exactness clause was meant to cover such a `D` the section does not say. I checked the
   replacement: for `h = q_D : D → Q` with kernel `N` of rank `m`, GroupSchemesOverABase §4.9 gives
   `D → D/N → Q`, faithfully flat then a closed immersion onto the reduced `Q`; `m·1_D` kills `N`
   (ModularCurves §0.2) and factors through the categorical quotient; `h ∘ e ∘ h = m·1_Q ∘ h` and `h` is an
   epimorphism.

   Smallest repair: no change to the route. Either the repair's report records the row for the filed §6 as
   `corrected: R02`, with the filed wording ("MC §§0.2, 0.10") beside the new one and the reason above, or the
   route keeps the filed citation beside the new ones, for the statement that an fppf epimorphism with kernel
   `N` is the quotient by `N`.

3. **F03** (P2) "Finiteness descends along `k̄/k` (SchemeAndStackFoundations §0.11)" in the route of §3.7 cites a section that does not state it, and the same sentence stands in the unit added to NeronModelsAndSemistableAbelianVarieties

   The last step of the route of §3.7 (README lines 476–477, used again by §3.9 (a)) and the last step of route
   (b′) of `additions/pointed-curve-sections-finite-restriction.md` descend finiteness of the homomorphism
   `g : D → E` from `g_k̄`. SchemeAndStackFoundations §0.11 `field_extension_descent` is about a `k`-scheme `X`
   and its base change `X_{k'}`, and lists seven properties that descend: affine, quasi-affine, separated,
   finite type, proper, smooth, étale. "Finite" is not among them, and `g` is a morphism to `E`, not to
   `Spec k`; what is used is descent of a property of a morphism along the cover `E_k̄ → E`. The statement is
   in the library: `AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact`
   (`TauCeti/AlgebraicGeometry/Descent/MorphismProperty.lean`: a morphism whose base change along a surjective,
   flat, quasi-compact morphism is finite is finite). SchemeAndStackFoundations §1.1a has the neighbouring
   *LocallyQuasiFinite.descendsAlong*.

   Smallest repair: in both places cite the Tau Ceti instance for the descent of finiteness (and list it on the
   *Needs:* lines of §§3.7 and 3.9 and of the unit), keeping §0.11 for `unramified_criteria` and for the
   properness of `G⁰` in the other unit, where it does apply. The step can also be avoided: quasi-finiteness of
   `g` is read on fibres, so `g` itself is proper and locally quasi-finite once `g_k̄` is.

Three findings (all P2), five small corrections and two format notes. No stated theorem was found false: every
Lean statement and every README target survived the instances tried (table below). The findings are an owner
that is not cited, a re-pointed filed citation, and a route step cited to a section that does not state it.

## C01 — The provenance entry for §3.7 names the wrong declaration

"§3.7 as the field pointed of the class Bertini of PicardSchemes/BertiniSpec.lean" (README lines 639–642)
points a reader at a statement that is not §3.7. The field `pointed` of the class `Bertini` (BertiniSpec.lean)
is the pointed hypersurface section: for `n ≥ 3` one good cut of `L^n` through `x`. That is the library's
counterpart of SchemeAndStackFoundations §4.26 (p). §3.7 itself is the lemma `RepresentsZero.exists_curve`
of PicardSchemes/Bertini.lean, which takes the classes `Picard` and `Infinite k` and uses that field. Say
"§3.7 as the lemma `RepresentsZero.exists_curve` of PicardSchemes/Bertini.lean, given the class Picard and
the field `pointed` of the class Bertini of BertiniSpec.lean".

## C02 — The provenance entry for §1.1 attributes the dual-number identification to a file that does not contain it

README lines 607–609 say NumberTheory/Transcendence/MixedTate/AV/Lie.lean "identifies the derivations of the
local ring at the origin into `k` with the `k[ε]`-points reducing to the origin". At the commit the manifest
records, Lie.lean (about 150 lines) defines `Lie` as the tangent space with its module structure and has no
dual-number point; the passage between tangent vectors and `k[ε]`-points (`Lie.dualPt`, `redDual`) is in
MixedTate/AV/Dual.lean, as the filed text's Source line for §1 has it. Name both files.

## C03 — The route of §3.8 (a) passes from the dual of JacobianChallenge §E.3 to "`A` represents `(B, 0)`" without the step that makes it true in this roadmap's sense

JacobianChallenge §E.3 gives `A^∨` as the neutral component of `Pic_{A/k}` representing the classes
algebraically equivalent to zero on geometric fibres in its own sense, and §E.4 biduality. `Represents` of
§1.2 asks for one-family triviality and primitivity. The step is §2.3 for `(B, 0)` (which is on the *Needs:*
line) with §1.2 (c) (iv): `Pic⁰_{B/k}` with its universal class represents `(B, 0)`, and biduality identifies
it with `A` and the swapped Poincaré class. One clause in the route ("by §2.3 for `(B, 0)` and biduality")
closes it.

## C04 — DivisorClassesOnSurfacesOverFiniteFieldsPartIII is written as an existing roadmap

The Summary, "Downstream consumers" ("uses §3.8 (a)"), the provenance paragraph ("are …PartIII's") and Scope
give that roadmap a use and an ownership in the present tense. It is neither on main nor an open pull
request; on the board it is a filed target with no accepted design. Say that it is planned, and that the
finiteness of `Ш` and Lemma 13.1 are outside this roadmap.

## C05 — Item (5) of the comparison with the manuscript credits this roadmap with proving the existence of the dual

"this roadmap and the formal library … (5) prove the existence of `Pic⁰`, of the dual and of the tangent
space" (README lines 661–663). This roadmap proves §§2.3 and 2.4 and takes the dual abelian variety and
biduality from JacobianChallenge §§E.3–E.4 (route of §3.8 (a)). Split the sentence: the library proves all
three along its own routes; this roadmap proves the first and the third and cites the second.

## N01 — Two of the four new section ids are also taken by other open changes

GroupSchemesOverABase §4.10 is also added by an open pull request (there: multiplication by an invertible
integer), and SchemeAndStackFoundations §4.26 by three (monomial ideal sheaves; the embedding of a blow-up;
deformation with fixed determinant). The second to merge renumbers its addition and its citations.

## N02 — The *Needs:* lines name the four new units by layer and title while the routes, Scope and contracts use the ids

Readable as it stands; at the port the layer items of §§2.3, 2.5, 3.6, 3.7, 3.8 and 3.9 become the ids.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `IsAlgebraicallyTrivial`, `IsNeutral` | `X = ℙ¹`, `pr₁^*O(1)`; `pr₂^*O(1)`; trivial family | fibres of degree 1, not joined to 0 (degree constant in a connecting family); fibres trivial so neutral, restriction to `{x}×T` is `O(1) ≠ 0` | definitions separate the two controls of §1.2 | none |
| `IsPrimitive` | `E`, `P = O(Δ − {O}×E − E×{O})`, law `y⋆z = y+z−O′` | at `(O′,O′)`: `P_(O′) = 2P_(O′)` forces `[O′]−[O] = 0`; false for `O′ ≠ O` | wrong group law excluded | none |
| `Represents`, wrong model | `P` replaced by a translate `(1×t_d)^*P` | universal property still holds; restriction to `X×{0}` is `P_d ≠ 0`, primitivity at `(0,0)` fails | translate excluded by primitivity | none |
| 1.2 (c) (iii) | `u : Y → X`, `u(y) = x` | `(u×1)^*P`: fibre at `d` is `u^*P_d`, joined to 0 by `(u×1)^*F`; restriction to `{y}×D` is that of `P` to `{x}×D`, 0 | neutral, based, primitive | none |
| 1.2 (c) (v), (vi), (vii) | `K/k` arbitrary; `K = K̄`; sum of two connecting families | `X_K ×_K T′ = X ×_k T′`; `Pic(Spec K) = 0`; product `T×T′` connected since each factor is geometrically connected (rational point) | hold; algebraically trivial classes form a subgroup over every field, more than (vii) says | none |
| 1.2 (d) | Dual(D, L) of Part I §10.4 | its three clauses: 0-family, unique `f`, primitivity on `A×D×D` | equals `Represents (A, 0)` | none |
| `exists_represents` | `Spec k`; `ℙ¹`; elliptic curve; Enriques, char 2, `Pic^τ = μ₂` | `D = Spec k`; `G = ∐_ℤ Spec k`, `D = Spec k`; `D ≅ X`; `D = μ₂`, non-reduced | projective and geometrically connected in each; smoothness rightly not claimed | none |
| `exists_lieEquiv_cohomology_one` | `Spec k`; elliptic; `μ₂`-Enriques; nodal cubic `y²+xy = x³`; `X = Spec k ⊔ Spec k`; scalar `a = 2` on `𝔾_m` | `0 = 0`; `1 = 1`; `Lie(μ₂) = k`, `h¹ = 1`; `Lie(𝔾_m) = k`, `p_a = 1`; no representing group (functor is `Pic T`), vacuous; `1+bε ↦ 1+2bε` | holds; no finiteness of `X` or `D` is used by the route | none |
| `exists_lieEquiv_cohomology_one_natural` | `u = [−1]` on `E`; `u : E₁ → E₁×E₂`; trivial family `φ ≡ 1` | `g = [−1]`, both sides `−1`; both sides the projection `k² → k`; fails injectivity when `H¹ ≠ 0` | natural; clauses of (a) exclude the trivial family | none |
| `exists_zpow_eq_of_eulerDegree_eq_zero` | `ℙ¹`; supersingular `E`, `n = p`; `n = −1` | degree-0 part is 0; `[p]` surjective on `E(k̄)` though `E[p](k̄) = 0`; `M = L⁻¹` | holds for all `n ≠ 0` | none |
| 2.5 (a), (b) | `K` not algebraically closed; `ℙ¹`; elliptic | `D(K)` = neutral based classes on `X_K` = classes of degree 0 after `K̄`, degree invariant; image `{0}`, `g = 0`; `g(O([z])) = z` | hold over every field | none |
| `exists_abelianQuotient` | `μ_p`; `α_p × E`; char 0 | `q` the structure map, finite flat of degree `p`, a universal homeomorphism; projection to `E`; `q = id` | holds | none |
| `exists_comp_eq_zpow_of_isFinite` | `μ_p → Spec 𝔽_p`; `E×E → E` (not finite); general route | `m = p`, `n′ = 1`, `r = 0`, `r∘f = p·1 = 0`; `r∘f` kills `{0}×E`, no `n ≠ 0`; `r∘f = e∘s∘φ∘q_D = n′m·1_D` | holds; finiteness needed; `𝟙 D ^ n` with `n : ℤ` is the power in the group of points, not composition | none |
| `exists_picVar` | `Spec k`; Enriques, char ≠ 2; `σ` a non-surjective endomorphism of `K` | `A = 0`; `Pic⁰ = 0`, `Pic^τ = ℤ/2`, `n = 2` works and `n = 1` does not; evaluation and `q(K)⁻¹` commute with `Spec σ` | holds; `n` after `K`, as in the README | none |
| `exists_pointedCurve_finite` | `dim X = 0, 1`; `E₁×E₂ ⊃ E₁×{0}`; `k = 𝔽_q` | `C = ℙ¹`, `D = E = Spec k`; `C = X`; `u^*` of rank 1 on a 2-dimensional `H¹`, `g` the projection, not finite; Taylor condition at `x` has density `(q^N − q^(N−m))/q^(N+1) > 0` | holds; injectivity on `H¹` is what the unit supplies | R03 (citation of one step) |
| `exists_jacobianRetract` | `A = 0`; `A = E₀`; composite | `C = ℙ¹`, `n = 1`; `C = E₀^∨`, `n = 1`; `g∘f = s∘retraction∘evaluation∘g₀ = s∘g₀ = n` | holds | C03 (route step) |
| `exists_picProjector` | torsion `L`, `mL = ev_P(d)` | `retr(u′^*L) = e` with `m·e = g₀(d)` by injectivity of the evaluation; `f(u′^*L) = ev_P(r(g₀(d))) = n₁m·L` | holds with `n = n₁m` | none |
| Unit AMAG-II §2.13 (i), (ii) | nodal cubic; `X_V` over a DVR; `T = G⁰` | `G⁰ = 𝔾_m`, not proper (smoothness needed); `X_V` regular, `Pic(X_V) → Pic(X_K)` onto; universal class joins `L` to `O_X` | holds; (ii) needs no smoothness | none |
| Unit GSB §4.10 | `μ_p`; `𝔾_a`; `α_p×E`; `{Y^p = tX^p}`, `t ∉ k^p` | `Q = 1`; `Q = 𝔾_a^(p)`; `Q = E^(p)`; index `p` over `k^perf`, `n = 1`, image `Spec k[X^p]`; with the bound read over `k`, `n = 0` and `Q = G` not smooth | holds; the bound over `k^perf` is the right one | none |
| Unit NM §3.15 | induction step for `Y ⊂ X` of degree `n ≥ m₀` | `Hⁱ(Y, L^(−a))` between `Hⁱ(X, L^(−a))` and `H^(i+1)(X, L^(−a−n))`, zero for `i+1 < d`; `H⁰(O_Y) = F` | (a), (a′), (b′) hold | R03 (same step) |
| Unit SSF §4.26 (p), (q), (p′) | `ℙ¹`, `n = 2`; `Z = ∅`; `ℙ¹` with first-order `Z` | `dim V = 2`; density `ζ_U(m+1)⁻¹`; `(q−1)/q² · (1 − 1/q) = (q−1)²/q³ = (1/q)(1 − 1/q)(1 − 1/q)` | (q) as Poonen's Theorem 1.2; (p′) follows | none |

Elaborated types: I compared the elaborated type of each of the 22 declarations of `Suggested.lean`, as
elaborated at this head, with its README statement, binder by binder; the file has no `variable`, and no
declaration lacks a hypothesis its README statement has. Nothing changed. I ran no Lean myself.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | JacobianChallenge §A.1 | yes | yes | Picard group |
| 1.1 | JacobianChallenge §A.3 | yes | yes | `eulerDegree`, invariance under field extension |
| 1.1 | JacobianChallenge §E.2 | yes | yes | projectivity; carrier `AbelianVariety` |
| 1.1 | SchemeAndStackFoundations §2.6 | yes | yes | quasi-coherent cohomology |
| 1.2 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | `sectionPicardSplit`, universal functions assumed |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes (open head) | yes | packages, projective morphisms |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.2 | yes (open head) | yes | (a) uniqueness, (b) standard package |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes (open head) | yes | 0-families, `Dual(D, L)` with primitivity |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | yes | yes | |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.2 | yes | yes | `H⁰` finite, compatible with base change |
| 2.3 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | |
| 2.3 | ComplexComparisonPartII §C3.2f.1 | yes | yes | membership at geometric points |
| 2.3 | GroupSchemesOverABase §4.6 | yes | yes | `exists_identityComponent_of_field` |
| 2.3 | SchemeAndStackFoundations §0.11 | yes | yes | `Γ(X_{k'}) = Γ(X) ⊗ k'` |
| 2.3 | SchemeAndStackFoundations §2.6 | yes | yes | flat base change |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII Layer 2 (new §2.13) | unit of this package | yes | (i) and (ii) |
| 2.4 | SchemeAndStackFoundations §2.3 | yes | yes | exact sequence of `H¹` |
| 2.4 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90` (étale `𝔾_m`) |
| 2.4 | JacobianChallenge §A.1 | yes | yes | |
| 2.5 | JacobianChallenge §§A.3, D.4, D.5, D.6, D.7, E.7 | yes (six) | yes | D.5 degree-zero locus; D.6 identity component with a rational point; E.7 `[n]` finite surjective, no perfectness |
| 2.5 | AlgebraicModuliForArithmeticGeometryPartII Layer 2 (new §2.13) | unit of this package | yes | (ii) |
| 3.6 | GroupSchemesOverABase §§4.1, 4.5, 4.6, 4.9 | yes (four) | yes | 4.9 for every quasi-compact homomorphism |
| 3.6 | JacobianChallenge §§E.2, E.7 | yes | yes | |
| 3.6 | ModularCurves §0.2 | yes | yes | killed by the rank (commutative) |
| 3.6 | SchemeAndStackFoundations §1.17 | yes | yes | categorical quotients |
| 3.6 | AbelianSchemesAndArithmeticModuli §§A3.1, A6.3, A6.5 | yes (three) | yes | over the original field, imperfect included |
| 3.6 | GroupSchemesOverABase Layer 4 (new §4.10) | unit of this package | yes | (ii) |
| 3.7 | SchemeAndStackFoundations §0.11 | yes | partly | `unramified_criteria` yes; descent of finiteness of `g` no: R03 |
| 3.7 | NeronModelsAndSemistableAbelianVarieties Layer 3 (new §3.15) | unit of this package | yes | (a) |
| 3.8 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | yes | yes | points of `Pic^τ` are the numerically trivial classes |
| 3.8 | GroupSchemesOverABase §4.8 | yes | yes | `G/G⁰` finite étale for finite type |
| 3.8 | JacobianChallenge §§E.3, E.4 | yes | yes | see C03 for the step to `Represents` |
| 3.8 | AlgebraicModuliForArithmeticGeometryPartII Layer 2 (new §2.13) | unit of this package | yes | (ii) |
| 3.9 | SchemeAndStackFoundations §0.11 | yes | partly | as §3.7: R03 |
| 3.9 | JacobianChallenge §§E.3, E.4 | yes | yes | |
| 3.9 | NeronModelsAndSemistableAbelianVarieties Layer 3 (new §3.15) | unit of this package | yes | (a′) |
| 3.9 | SchemeAndStackFoundations Layer 4 (new §4.26) | unit of this package | yes | (p′), through §3.15 (a′) |
| unit AMAG-II §2.13 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | |
| unit AMAG-II §2.13 | GroupSchemesOverABase §4.6 | yes | yes | |
| unit AMAG-II §2.13 | FunctorOfPoints §6.2 | yes | yes | `universallyClosed_iff_dvr`, finite type over locally Noetherian |
| unit AMAG-II §2.13 | PurityForFlatCohomology §7.4 | yes | yes | regular local rings factorial |
| unit AMAG-II §2.13 | SchemeAndStackFoundations §§0.11, 3.4, 4.13 | yes (three) | yes | properness descends for a `k`-scheme; `Pic(X) → Pic(U)` onto for locally factorial |
| unit GSB §4.10 | SchemeAndStackFoundations §§0.23, 0.29, 4.12 | yes (three) | yes | `generic_flatness` |
| unit GSB §4.10 | JacobianChallenge §E.2 | yes | yes | |
| unit GSB §4.10 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | `surjectiveHom_flat` |
| unit GSB §4.10 | AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | `amplePowersAndFixedTwists` |
| unit NM §3.15 | SchemeAndStackFoundations §§0.11, 2.3, 2.6, 2.11, 2.20 | yes (five) | partly | §0.11: R03; `ample_serre_vanishing`, `cm_serre_duality` yes |
| unit NM §3.15 | SchemeAndStackFoundations §4.26 | unit of this package | yes | (p), (p′) |
| unit NM §3.15 | AlgebraicModuliForArithmeticGeometry §§7.3, 7.6.1a | yes | yes | |
| unit NM §3.15 | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.13 | yes; unit of this package | yes | |
| unit NM §3.15 | GroupSchemesOverABase §4.6 | yes | yes | |

Dependency check:

```
depcheck: 113 roadmaps, 511 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960)
sections: 0 finding(s) against 6c5cf4c4e2d9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Declarations read: 22 in `Suggested.lean` (12 definitions with real bodies, 10 theorems) and 1 in
  `additions/frobenius-image-abelian-quotient.lean`. No `set_option`, no `lemma`, no sorry'd data, no `True`
  placeholder, no hypothesis containing its conclusion. Imports are single modules.
- Headline theorems (README Summary and §§2.3, 2.4, 2.5 (c′), 3.6, 3.8 (b), 3.9): all ten are stated; 3.7,
  3.8 (a) and 3.8 (c) are the infinite-field cases of 3.9 and the docstring says so. Nothing is padding: no
  declaration follows by one tactic, mirrors a Check or computes a value.
- Targets read: 9 sections (27 statements) and 4 units (11 statements).
- Checks tested: 34 in the README and 15 in the units; none false, none vacuous. The ones recomputed are in
  the table above.
- Locators verified: KLE05 six (Theorem 5.4 p. 37, Remark 5.6 and Exercise 5.7 p. 39, Definition 5.9 p. 41,
  Proposition 5.10 pp. 41–42, Theorem 5.11 with (5.11.1) p. 42 and (5.11.2) p. 43); BRI16 three (Lemma 2.9.1
  and Proposition 2.9.2 p. 26, Theorem 5.2.2 and proof pp. 44–45); POO04 seven (Theorems 1.1, 1.2 p. 2,
  Lemmas 2.2 p. 4, 2.4 p. 5, 2.6 p. 5, Theorem 3.1 p. 9, Remark 2 after Theorem 3.7 p. 11); MILJV one
  (Theorem 10.1, printed p. 198); OAI26TCD two (Lemma 13.1 and Proposition 13.2, printed pp. 62–63, with the
  five differences of the provenance paragraph against the proof); OAI26lib thirteen files (ProjectSpec,
  RepSpec, TanSpec, DegreeSpec, BertiniSpec, Bertini, Rep, Project, Projective, Degree, Tangent in
  PicardSchemes; MixedTate/AV/Lie and Dual). The three instance arguments of `picard`, the class arguments
  of `jacobianRetract`, `picVar`, `picProjector` and `split_proper`, and the closed `Tangent` instance are
  as the provenance section says; two entries point at the wrong place (C01, C02).
- Library names: the 15 Tau Ceti and 6 Mathlib declarations I looked up from the README and the units
  (every one named on a *Needs:* line or in a route) exist at the pins in the files given.
- Sibling citations checked: 74 (table above), on main except DivisorClassesOnSurfacesOverFiniteFields and
  ResolutionInPositiveCharacteristic §9.4 (c), read at their open heads.
- The four units: ids are the next free ones on main (2.13 after 2.12, 4.10 after 4.9, 3.15 after 3.14, 4.26
  after 4.25); each is in the supplier's form with its needs line; none carries a record line or a gap;
  every source locator in them is in this README's References or the supplier's (Milne, Proposition 1.26 (a),
  is GroupSchemesOverABase's own). No roadmap on main or open states Bertini through a rational point,
  Poonen's theorem with Taylor conditions in general, properness of `Pic⁰`, or the Frobenius image over a
  non-closed field; LefschetzPencilsAndVanishingCycles §3.10 states one special case of Poonen's theorem as
  taken from the source, and GeometricSatakeAndFusion §4.9 the algebraically closed case, which the unit names.
- Policy: the pull request changes only this package's folder; no pull-request number, process narrative,
  machine path or extraction line number in the README, the Lean files or the units.
- Filed text: 9 sections compared, with the scope paragraph, the statuses, the conventions, Additions 1–3
  and the end goal; departures: R02. Addition 3 (c) is carried as §3.8 (a) of this roadmap and not added
  to NeronModelsAndSemistableAbelianVarieties, as the accepted design decided; the statement itself is as
  filed. §3.9, 2.5 (c′) and 2.4 (b) in Lean are beyond the filed text and are true (table above).

Source independence: 8 passages compared with 6 sources (KLE05 proof of Theorem 5.11 and Definition 5.9, BRI16 Lemma 2.9.1 and proof of Theorem 5.2.2, POO04 Theorems 1.2 and 3.1, MILJV Theorem 10.1, OAI26TCD proof of Proposition 13.2), none shared beyond forced phrases of at most seven words; largest share OAI26lib, 23 of about 36 locators; contents compared with OAI26lib (a folder of modules, no table of contents; 13 of 23 named files read): independent, the order of §§1.2–3.8 being forced by their *Needs:* lines (2.3 and 2.4 need 1.2; 3.7 needs 2.3 and 2.4; 3.8 needs 2.5, 3.6 and 3.7).

Research link: The Jacobian retract of §3.8 (a) feeds the formal proof (OpenAI, 2026) that `Ш` is finite over global function fields, Proposition 13.2 of OAI26TCD; classical statements: Kleiman (2005) on `Pic⁰` and its tangent space, Milne (1986, Theorem 10.1), Poonen (2004). Rests on the README's provenance section and OAI26TCD §13.1, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", here the OpenAI collection): it meets the published-mathematics test for the representing predicate and the point-level retracts, which only its Lean library carries. Field: algebraic geometry. No cited author matches the pull request's author. Classical parts: Kleiman (AMS, 2005), Poonen (Ann. of Math. 160, 2004), venues from the manifest.

## Not verifiable

- OAI26lib: ten of the 23 files the provenance section names were not opened (Spec, Neutral, Eval, Morph,
  ReducedImage, the StatementComparison files, ToposInterop/SheafCohomology, Assembly/BirchSwinnertonDyer for
  the closed terms). The statements about them are records of the library, not targets.
- GAB01: not readable (paywalled, recorded as uncertified); the README cites it only as reported by POO04,
  Remark 2 after Theorem 3.7, which I read.
- Printed pages of the published versions of KLE05, BRI16 and POO04: the README cites the arXiv versions'
  numbering and says so; I read those versions only. Venues were not checked on the publishers' pages.
- No Lean was run in this pass; elaboration rests on the elaborated signatures supplied for this head.

## Source issues

- none

## For the human reviewers

- **Licence.** The statements of `exists_picVar`, `exists_jacobianRetract`, `exists_picProjector` and `exists_represents` follow, clause for clause, the classes `PicVar`, `JacobianRetract`, `PicProjector`, `Picard` of github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/PicardSchemes (ProjectSpec.lean, RepSpec.lean); the manifest records Apache 2.0 with an unfilled copyright line.
- **Not tested.** The source with the largest share, OAI26lib, has no table of contents and ten of its 23 named files were not read; the arrangement was compared with its module structure only.
- **Scope.** The `Scope:` line rests on decision 1; the classical sources' venues are taken from the manifest, not verified at the publishers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d786a40ecc0c2209361e30ba82cc5399b6c6f183", "job": "RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
