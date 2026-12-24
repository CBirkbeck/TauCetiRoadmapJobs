<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44669#issuecomment-8038083719 -->
Red team round 2 pass a (claude) of 0213895

Verdict: accepted

**Source independence:** 11 passages compared with 6 sources, none shared (longest common run six words, in the hypotheses of Poonen's Theorem 1.2, which the mathematics forces); largest share OAI26lib, about 24 of about 40 locators (file names in the section on provenance); contents compared with OAI26lib: not possible, one of its files could be read and a folder of modules has no table of contents; against KLE05, the most cited text that could be read (its §§2–6: Picard functors, effective divisors, the Picard scheme, the identity component, the torsion component): independent, no layer maps onto a section.

**Research link:** §§2.3–2.4 are the representability and tangent-space theorems for `Pic⁰` as in Kleiman (2005); §3.6 is the step for proper groups in Brion (2017), Theorem 5.2.2; §§3.7–3.9 refine Milne (1986), Theorem 10.1, with Poonen (2004) over finite fields; they feed the finiteness of Ш in OpenAI (2026), Proposition 13.2. Rests on the README's sources, each opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the representing predicate and the point-level retracts, which are the OpenAI collection's (lean/OAI). Field: algebraic geometry. Other headlines: Kleiman, AMS Math. Surveys Monogr. 123 (2005); Brion, Proc. Sympos. Pure Math. 94 (2017); Poonen, Ann. of Math. 160 (2004), for §3.9. Venues from the manifest and running heads. No author matches.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and three format notes, none blocking. Every finding
and small correction of round 1 is repaired at this head, and no repair introduced an error. The full
pass was run again: all 22 Lean declarations and the declaration of the unit for
GroupSchemesOverABase were instantiated on degenerate cases and found true as typed and at the
README's generality; every supplier citation resolves on main, at the open head that adds the cited
roadmap, or in the four units the package adds; the filed text (board issue 41544) is carried without
a departure.

Source independence: 11 passages compared with 6 sources, none shared (longest common run six words, in the hypotheses of Poonen's Theorem 1.2, which the mathematics forces); largest share OAI26lib, about 24 of about 40 locators (file names in the section on provenance); contents compared with OAI26lib: not possible, one of its files could be read and a folder of modules has no table of contents; against KLE05, the most cited text that could be read (its §§2–6: Picard functors, effective divisors, the Picard scheme, the identity component, the torsion component): independent, no layer maps onto a section.

Research link: §§2.3–2.4 are the representability and tangent-space theorems for `Pic⁰` as in Kleiman (2005); §3.6 is the step for proper groups in Brion (2017), Theorem 5.2.2; §§3.7–3.9 refine Milne (1986), Theorem 10.1, with Poonen (2004) over finite fields; they feed the finiteness of Ш in OpenAI (2026), Proposition 13.2. Rests on the README's sources, each opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the representing predicate and the point-level retracts, which are the OpenAI collection's (lean/OAI). Field: algebraic geometry. Other headlines: Kleiman, AMS Math. Surveys Monogr. 123 (2005); Brion, Proc. Sympos. Pure Math. 94 (2017); Poonen, Ann. of Math. 160 (2004), for §3.9. Venues from the manifest and running heads. No author matches.

## The findings of round 1, at this head

| Round-1 remark | State | Witness at this head |
|---|---|---|
| pass a, F01: §1.1 rebuilt the dual-number tangent space that FunctorOfPoints §5.1 owns | repaired | §1.1: "The *Lie algebra* `Lie(G)` is the tangent space of FunctorOfPoints §5.1 of the functor of points of `G` … at the origin, Tau Ceti's `TauCeti.FunctorOfPoints.tangentSpace`"; the *Needs:* line, the Layer 1 Dependencies, Scope and the contracts name FunctorOfPoints §§4.4 and 5.1. On main, FunctorOfPoints §5.1 has the definition, the module structure for locally representable functors, the differential and `tangentSpaceEquivZariski`; the three declarations are at the pin (`Infinitesimal/TangentSpace.lean`, `Infinitesimal/InfinitesimallyLinear.lean`, `Comparison/PointsFunctor/Basic.lean`). What §1.1 keeps as its own, that the addition is the group law, was recomputed on `𝔾_m`: `(1 + aε₁)(1 + bε₂) ↦ 1 + (a + b)ε`. |
| pass a, F02: the route of §3.6 (b) replaced the filed ModularCurves §0.10 | repaired | The route stands ("By GroupSchemesOverABase §4.9 (`exists_flat_closedImmersion_factorization`), `h` is the faithfully flat quotient map `G → G/N` of GroupSchemesOverABase §4.1 followed by a closed immersion"), and the repair's report records the filed §6 (b) and Addition 3 (c) as corrected by that finding, with the filed wording beside the new one. The correction is right: ModularCurves §0.10 is headed "Quotients by finite locally free subgroups" and GroupSchemesOverABase §4.1 states the quotient for `G` of finite type over a field with the predicates of SchemeAndStackFoundations §1.17. |
| pass a, F03 and pass b, C02: finiteness descended by SchemeAndStackFoundations §0.11 | repaired | §3.7: "and `g` is finite, its base change along `E_k̄ → E`, which is surjective, flat and quasi-compact, being `g_k̄` (Tau Ceti `AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact`)"; the same sentence in the unit for NeronModelsAndSemistableAbelianVarieties; the instance is on both *Needs:* lines and is at the pin in `AlgebraicGeometry/Descent/MorphismProperty.lean`. `D ×_E (E ×_k k̄) = D ×_k k̄`, so the base change is `g_k̄`. |
| pass b, F01: the library credited with §3.9 and §2.5 (c′) | repaired | Conventions: "proves the statements corresponding to §§1.1–3.8, with §2.5 (c) in place of (c′) … §2.5 (c′) and §3.9 are not in it"; the provenance opening says the same; item (4) reads "and this roadmap alone also over every field in §3.9". OAI26lib lines 48 and 62 bind `[Infinite k]`; line 35 (`PicVar`) does not. |
| pass b, F02: the torsor form re-pointed in the unit for NeronModelsAndSemistableAbelianVarieties | repaired | Unit, route of (b′): "the torsor form is SchemeAndStackFoundations §4.6, and AlgebraicModuliForArithmeticGeometry §7.3 for proper `X`"; §4.6 is on its *Needs:* line. |
| pass a, C01 (the library's declaration for §3.7) | repaired | Provenance: "§3.7 as the lemma RepresentsZero.exists_curve of PicardSchemes/Bertini.lean, given the class Picard and an infinite field, through the fields pointed and connected of the class Bertini". |
| pass a, C02 (Lie.lean and Dual.lean) | repaired | Provenance: "…/Lie.lean, which defines the Lie algebra as the relative tangent space at the origin …, and MixedTate/AV/Dual.lean, which identifies it with the `k[ε]`-points reducing to the origin". |
| pass a, C03 (the step to "`A` represents `(B, 0)`") | repaired | Route of §3.8 (a): "By §2.3 for `(B, 0)`, `Pic⁰_(B/k)`, the dual of `B` (JacobianChallenge §E.3), with its universal class represents `(B, 0)`; biduality (JacobianChallenge §E.4) identifies it with `A`". Checked: JacobianChallenge §E.4 defines biduality by the switched Poincaré bundle, so the universal class pulls back to the swapped Poincaré class. |
| pass a, C04 (Part III written as existing) | repaired in the README | Summary: "the planned DivisorClassesOnSurfacesOverFiniteFieldsPartIII, which is to derive"; Downstream consumers: "a planned part, is to use §3.8 (a)". The module docstring of `Suggested.lean` still has the present tense: C01 below. |
| pass a, C05 (credit for the dual) | repaired | Item (5): "as it does the dual abelian variety, whose existence the formal library proves and this roadmap cites (JacobianChallenge §§E.3 and E.4)". |
| pass b, C01 (2.4 (a) is the value of 2.4 (b) at one pair) | repaired | Docstring of `exists_lieEquiv_cohomology_one`: "It is the value at one representing pair of the family of `exists_lieEquiv_cohomology_one_natural`." |
| pass b, C03 (order of the Segre composite) | repaired | Unit for SchemeAndStackFoundations, route of (p): "the morphism `V` defines to projective space, followed by the linear embedding dual to the surjection of `W₁ ⊗ W₂` onto `V`, is `z ↦` (…) followed by the Segre embedding". Recomputed on `ℙ²`, `n = 2`: `dim W₁ ⊗ W₂ = 6`, `dim V = 5`, `ℙ⁴ ↪ ℙ⁵`. |
| pass b, C04 (where the term for (R₀) comes from) | repaired | Provenance: "whose library term is obtained from (R) by the implication that ResolutionInPositiveCharacteristic §8.1 states"; at the open head of that roadmap §8.1 is "The statement (R₀)_k and (R)_k ⇒ (R₀)_k". |
| pass b, N01 and N02 | repaired | "DivisorClassesOnSurfacesOverFiniteFields §10.2 (a) carries the statement to every Picard package"; "Its §§5.2 and 10.7 are named in Scope only, and its §10.6 in Scope and in the section on provenance". |
| pass a, N01 and pass b, N03 (two adders of one id); pass a, N02 (*Needs:* lines name the units by layer) | settled as not actionable; the reasons hold | Both pairs of adders are still open (N02 below); the section check passes with the layer items and reports nothing. |

## C01 — The module docstring of `Suggested.lean` names DivisorClassesOnSurfacesOverFiniteFieldsPartIII as an existing consumer

The module docstring (line 41) says that 3.8 (a) is "the input of
DivisorClassesOnSurfacesOverFiniteFieldsPartIII". That roadmap is neither on main nor an open pull
request; on the board it is a filed target without a design, and the README, since round 1, says
"planned" in each of the four places that name it. A reader of the Lean file alone is told of a
consumer that is not there. Write "the input the planned
DivisorClassesOnSurfacesOverFiniteFieldsPartIII is to use".

## C02 — "No form of degree at most `d`" admits the constants, for which the sentence fails

In the Check of §3.9 (line 596–599) and in the last Check of the unit for SchemeAndStackFoundations,
Poonen's Theorem 3.1 is reported for forms "of degree at most `d`". The theorem is about
`f ∈ S₁ ∪ ⋯ ∪ S_d` (POO04 line 476), and the restriction matters under the source's own convention
that the empty scheme is smooth of every dimension (POO04 line 61, Remark 1 after Theorem 1.1): a
nonzero constant, a form of degree `0`, cuts `X` in the empty scheme, which is smooth of dimension
`N − 2`. Write "no form of degree between `1` and `d`" in both places. Nothing else depends on it.

## N01 — The *Needs:* line of §3.9 lists §3.8 and not §3.7, whose statement and route §3.9 refers to

§3.9 (a) is "the statement of §3.7 with `k` an arbitrary field" and its route is "the routes of §§3.7
and 3.8". Listing §3.7 creates no cycle (§3.7 needs §§1.2, 2.3 and 2.4 only), and the Layer 3
Dependencies paragraph would follow.

## N02 — Two adders of one id

GroupSchemesOverABase §4.10 and SchemeAndStackFoundations §4.26 are also added, with other statements,
by other open pull requests and board packages (at their heads §4.10 is "Multiplication by an
invertible integer on a connected commutative group scheme", and §4.26 is three different sections):
the second to merge renumbers its addition and its citations.

## N03 — Milne's Theorem 10.1 is cited for "a curve section", which is in its proof

Route of §3.8, last sentence: the theorem states a surjection from a Jacobian (MILJV line 1232); the
curve section is in the proof. "Theorem 10.1 and its proof, pp. 198–200", as §3.7 has it, covers the
sentence.

## Adversarial pass

22 declarations of `Suggested.lean` (12 definitions, 10 theorems; the file has no `variable` block,
so every binder is in the declaration's own signature) and the one declaration of the unit for
GroupSchemesOverABase. The elaborated types the worker supplied were compared with the README
statement by statement; none has lost a binder. No Lean was run in this pass.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `pointOver`, `transport`, `baseChangeEndo` (§1.1) | `a : Spec K → E` with `x ↦ x₀`; `σ` an endomorphism, not onto | `a ∘ Spec σ` has `x ↦ σ(x₀)`; `id ⊗ σ` sends `x − x₀` to `x − σ(x₀)`, flat pullback of the ideal | evaluation commutes with `σ`, same direction both sides | none |
| `dualNumberPoint`, `reduction`, `lieScalar` (§1.1) | `𝔾_m`, `1 + bε`; `a = 0`, `a = 2`; `μ_p`, characteristic `p` | `ε ↦ aε` gives `1 + abε`; `a = 0` gives the unit; `(1 + bε)^p = 1`, so the kernel is `k` while `μ_p(k̄) = 1` | scalar multiplies `b` by `a`; kernel of `reduction` is `Lie` | none |
| `IsAlgebraicallyTrivial` (§1.2 (a)) | `L = 1`, `T` the unit, `s = t`; `O(1)` on `ℙ¹`; `X` with a rational point and `L ∈ G⁰(k)` | passes; degree constant along a connected family, `1 ≠ 0`; `T = G⁰` with the universal class joins `L` to `0` by rational end points | separates; agrees with KLE05 Definition 5.9 where the roadmap uses it | none |
| `IsNeutral` | `T = Spec K`, `K` closed; `T = Spec k[ε]`; `T = ∅` | neutral iff algebraically trivial over `K` (base change of a connected `T` with a rational point is connected); every geometric point factors through `Spec k`; vacuous | as §1.2 (c) (vi) and the route of §2.4 use it | none |
| `IsBased` | `X = T = ℙ¹`: `pr₂^*O(1)`; `pr₁^*O(1)` | restriction to `{x} × T`: `O(1)`; `O` | not based; based | none |
| `IsPrimitive` | `E`, `P = O(Δ − O×E − E×O)`; law with origin `O′ ≠ O`; translate `(1 × t_d)^*P` | restricted to `X × {0} × {0}`: `P₀ = 2P₀`, so `P₀ = 0`; with `O′`: `[O′] − [O] = 0`, false; `P_d ≠ 0` | the moved law and the translate are excluded | none |
| `Represents` | `X = D = Spec k`, `P = 1`; `X = ℙ¹` without neutrality; nodal cubic `y² + xy = x³` | one map to the unit; functor `H⁰(T, ℤ)`, not connected; `D = 𝔾_m` (proper `X`, `H⁰ = k`, so the unit §2.13 (ii) applies) | holds; neutrality needed; a non-proper representing group exists | none |
| §1.2 (c) (ii)–(iv) | `g ∘ m` against `m ∘ (g × g)` on `B × B` | both pull `P` back to `(1 × pr₁)^*Q + (1 × pr₂)^*Q`; uniqueness for `T = B × B` | `g` a homomorphism | none |
| §1.2 (d) | `Dual(D, L)` of DivisorClassesOnSurfacesOverFiniteFields §10.4 | its three clauses: `0`-family, unique `f`, primitivity on `A × D × D`; its algebraic triviality asks `T` connected, separated, quasi-compact, locally of finite type | equals `Represents (A, 0)`, clause for clause | none |
| `exists_represents` (§2.3) | `Spec k`; `ℙ¹`; elliptic; Enriques, characteristic `2`, `Pic^τ = μ₂` | `D = Spec k`; `G = ∐_ℤ Spec k`, `D = Spec k`; `D ≅ X`; `D = μ₂ = Spec k[t]/((t − 1)²)` | projective and geometrically connected in each; smoothness rightly not claimed | none |
| `exists_lieEquiv_cohomology_one` (§2.4 (a)) | `Spec k`; elliptic; nodal cubic; `μ₂`-Enriques; any scheme `X` | `0 = 0`; `1 = 1`; `Lie(𝔾_m) = k`, `p_a = 1`; `Lie(μ₂) = k`, `h¹ = 1`; `ker(Pic X[ε] → Pic X) = H¹(X, O_X)` since units of `X[ε]` map onto units of `X`, and `P|_(X×0) = 0` by primitivity | holds with no hypothesis on `X` or `D` | none |
| `cohomologyOnePullback`, `exists_lieEquiv_cohomology_one_natural` (§2.4 (b)) | `v` with class `c`; `u = [−1]` on `E`; `φ ≡ 1` | `(1 × (v ≫ g))^*Q = (1 × v)^*(u × 1)^*P = (u × 1)^*c`, the class of `u^*c`; `g = [−1]`, both sides `−1`; fails injectivity when `H¹ ≠ 0` | the canonical family is natural; the clauses of (a) exclude the trivial one | none |
| `exists_zpow_eq_of_eulerDegree_eq_zero` (§2.5 (c′)) | `ℙ¹`; supersingular `E`, `n = p`; `n = −1`; `n = 0` | degree-zero part `0`; `[p]` onto on `k̄`-points though `E[p](k̄) = 0`; `M = L⁻¹`; excluded by `hn` | holds for every `n ≠ 0` | none |
| §2.5 (a), (b) | `ℙ¹`; elliptic, `K` not closed; `σ` not onto | image `{0}`, `g = 0`; `g(O([z])) = z`; degree and `[x′]` fixed by pullback along a base change of `Spec σ` | hold over every field | none |
| `exists_abelianQuotient` (§3.6 (a)) | `μ_p/𝔽_p`; `α_p × E`; characteristic `0` | `Q = 0`, structure map of degree `p`; `Q = E` by the projection (or `E^(p)` by the unit's route); `q = id` | holds; both `Q` are admissible for the existential statement | none |
| `exists_comp_eq_zpow_of_isFinite` (§3.6 (b)) | `μ_p → Spec 𝔽_p`; `pr₁ : E × E → E`; the route's arithmetic | `r = 1`, `f ≫ r = 1 = 𝟙^p`, `n = 1` impossible; `r ∘ f` kills `0 × E`; `r f = e s q_A f m = e s φ q_D = n′ e q_D = n′m` | finiteness needed; route closes | none |
| `exists_picVar` (§3.8 (b)) | `X = Spec k`; Enriques, characteristic `≠ 2`; `q(K)⁻¹` against transport | `A = 0`, `Pic = 0`; `Pic⁰ = 0`, `Pic^τ = ℤ/2`, `2K_Y = 0` in the image, `K_Y` not; `q` is a `k`-morphism, so `q(K)` commutes with `A(σ)` | `n = 2` needed and allowed (`n` after `K` in the Lean, weaker than the route gives) | none |
| `exists_pointedCurve_finite` (§3.9 (a), §3.7) | `dim X = 0, 1`; `E₁ × 0 ⊂ E₁ × E₂`; `k = 𝔽_q` | `C = ℙ¹`, `D = E = Spec k`; `C = X`, `g` an isomorphism; `u^* : k² → k`, `g` a projection, not finite; degrees `n_j ≥ max(2, m₀)` chosen one section at a time | injectivity on `H¹` gives `Lie(ker g) = 0`, so `g` unramified; holds over every field | none |
| `exists_jacobianRetract` (§3.9 (b), §3.8 (a)) | `A = 0`; `A = E₀`; `K` not closed | `C = ℙ¹`, `n = 1`, `f = g = 0`; `g₀` an isomorphism, `n = 1`; `g f = s ∘ ret ∘ ev ∘ g₀ = s g₀ = n` | holds; not vacuous (`A(K)` need not be torsion) | none |
| `exists_picProjector` (§3.9 (c), §3.8 (c)) | torsion `L`, `mL = ev_P(d)` | `u′^*(mL) = ev_Q(g₀ d)`, so `f(u′^*L) = m · ev_P(r(ret(u′^*L)))` with `m · ret(u′^*L) = g₀ d`: `= ev_P(r g₀ d) = n₁ m L` | holds with `n = n₁ m` | none |
| Unit AlgebraicModuliForArithmeticGeometryPartII §2.13 | nodal cubic; `E` with `O(Δ − O × E)`; a discrete valuation ring `V ⊇ k` | `G⁰ = 𝔾_m`, not proper; fibre at `t` is `O([t] − [O])`; `X_V` regular and integral, special fibre an integral Cartier divisor, `Pic X_V → Pic X_K` onto | smoothness needed in (i); one family in (ii) | none |
| Unit GroupSchemesOverABase §4.10 and its declaration | `μ_p`; `𝔾_a`; `α_p × E`; `{Y^p = tX^p}`, `t ∉ k^p` | `Q = 1`; `𝔾_a^(p)`; `E^(p)`; over `k` the group is reduced and `n = 0` would give a non-smooth `Q`, over `k^perf` the index is `p` and `n = 1` gives `Spec k[X^p]` | the bound on `n` is rightly read over `k^perf` | none |
| Unit NeronModelsAndSemistableAbelianVarieties §3.15 | `d = 0, 1, 2`; `E₁ × E₂` | `C = ℙ¹`; `C = X`; `H¹(X, L^(−n)) = 0` for `1 < d` gives `H⁰(Y, O_Y) = F` and `H¹(O_X) ↪ H¹(O_Y)`; `Hⁱ(Y, L^(−a))` between `Hⁱ(X, L^(−a))` and `H^(i+1)(X, L^(−a−n))`, zero for `i + 1 < d` | `N(m₀)` passes to `Y` with the same `m₀` | none |
| Unit SchemeAndStackFoundations §4.26 | `ℙ¹`, `n = 2`; `Z = ∅`; `Y = ℙ¹`, `Z` first order at `x`; `dim X = 0` | `dim V = 2`; density `ζ_U(m + 1)⁻¹`; `(q − 1)/q² · (1 − q⁻¹) = (q − 1)²/q³` with `ζ_(𝔸¹)(2) = (1 − q⁻¹)⁻¹`; `#T = q^N − q^(N − m)`, `0` for `m = 0` | agree with direct counts | C02 (wording of the last Check) |

## Supplier citations

Read on main, except DivisorClassesOnSurfacesOverFiniteFields, read at the head of the open pull
request that adds it. The four new sections are read in the package's `additions/`. "Named statement"
means the statement the route names was found inside the cited section this round.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | JacobianChallenge §§A.1, A.3, E.2 | yes | yes | A.3: `deg_K L_K = deg_k L` for every field extension |
| §1.1 | SchemeAndStackFoundations §2.6 | yes | yes | quasi-coherent cohomology |
| §1.1 | FunctorOfPoints §§4.4, 5.1 | yes | yes | `pointsFunctor` locally representable; tangent space, module structure, `tangentSpaceEquivZariski` |
| §1.2 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | named statement `sectionPicardSplit` |
| §1.2 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4 | yes (open head) | yes | projectivity over `Spec k` is a closed subscheme of a projective space, as Tau Ceti's `IsProjective` gives over a field; `0`-families and `Dual(D, L)` |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2 | yes | yes | separated, locally of finite type, open quasi-projective pieces, field extension; `Γ(X_A, O) = B ⊗ A` |
| §2.3 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | |
| §2.3 | ComplexComparisonPartII §C3.2f.1 | yes | yes | membership at every geometric point of every `T` |
| §2.3 | GroupSchemesOverABase §4.6 | yes | yes | open, quasi-compact, geometrically irreducible, commutes with field extension |
| §2.3 | SchemeAndStackFoundations §§0.11, 2.6 | yes | yes | `field_extension_descent`; flat base change |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII Layer 2 (unit §2.13) | unit | yes | (i) and (ii) |
| §2.4 | SchemeAndStackFoundations §§2.3, 2.11 | yes | yes | named statements `exact_sequence`, `equivSheafH`, `hilbert90` |
| §2.4 | JacobianChallenge §A.1 | yes | yes | |
| §2.5 | JacobianChallenge §§A.3, D.4, D.5, D.6, D.7, E.7 | yes | yes | D.6: the degree-zero subgroup is the identity component; E.7: `[n]` finite locally free and surjective for `n ≠ 0` |
| §2.5 | AlgebraicModuliForArithmeticGeometryPartII Layer 2 (unit §2.13) | unit | yes | (ii) |
| §3.6 | GroupSchemesOverABase §§4.1, 4.5, 4.6, 4.9 | yes | yes | quotient of finite type, faithfully flat, with the predicates of SchemeAndStackFoundations §1.17; `smooth_of_charZero`; `exists_flat_closedImmersion_factorization` |
| §3.6 | JacobianChallenge §§E.2, E.7 | yes | yes | |
| §3.6 | ModularCurves §0.2 | yes | yes | "a finite locally free commutative group scheme of rank `N` is killed by `N`" |
| §3.6 | SchemeAndStackFoundations §1.17 | yes | yes | `IsCategoricalQuotient` |
| §3.6 | AbelianSchemesAndArithmeticModuli §§A3.1, A6.3, A6.5 | yes | yes | A6.3 and A6.5 are stated over the original field, imperfect fields included |
| §3.6 | GroupSchemesOverABase Layer 4 (unit §4.10) | unit | yes | (ii) |
| §3.7 | SchemeAndStackFoundations §0.11 | yes | yes | `unramified_criteria`: unramified at `x` iff `Ω_(X/Y, x) = 0`; unramified implies locally quasi-finite |
| §3.7 | NeronModelsAndSemistableAbelianVarieties Layer 3 (unit §3.15) | unit | yes | (a) |
| §3.8 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | yes | yes | `Pic^τ` open, closed, of finite type; points the numerically trivial classes |
| §3.8 | GroupSchemesOverABase §4.8 | yes | yes | étale component group, kernel `G⁰` |
| §3.8 | JacobianChallenge §§E.3, E.4 | yes | yes | the dual as the identity component, on arbitrary test schemes; biduality by the switched Poincaré bundle |
| §3.8 | AlgebraicModuliForArithmeticGeometryPartII Layer 2 (unit §2.13) | unit | yes | (ii) |
| §3.9 | SchemeAndStackFoundations §0.11 | yes | yes | as for §3.7 |
| §3.9 | JacobianChallenge §§E.3, E.4 | yes | yes | |
| §3.9 | NeronModelsAndSemistableAbelianVarieties Layer 3 (unit §3.15) | unit | yes | (a′) |
| §3.9 | SchemeAndStackFoundations Layer 4 (unit §4.26) | unit | yes | (p′) |
| unit §2.13 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | |
| unit §2.13 | GroupSchemesOverABase §4.6 | yes | yes | |
| unit §2.13 | FunctorOfPoints §6.2 | yes | yes | `universallyClosed_iff_dvr`, finite type over a locally Noetherian target |
| unit §2.13 | PurityForFlatCohomology §7.4 | yes | yes | "Regular local rings are factorial" |
| unit §2.13 | SchemeAndStackFoundations §§0.11, 3.4, 4.13 | yes | yes | "proper" is in the list of `field_extension_descent`; `picard_excision_sequence`; `IsRegular.of_smooth` (at the pin in `Scheme/Regular/Scheme.lean`) |
| unit §4.10 | SchemeAndStackFoundations §§0.23, 0.29, 4.12 | yes | yes | integral universal homeomorphisms; `isUniversalHomeomorphism_relativeFrobenius`; `generic_flatness` |
| unit §4.10 | JacobianChallenge §E.2 | yes | yes | |
| unit §4.10 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | named statement `surjectiveHom_flat`, whose route the unit re-runs for a non-reduced source |
| unit §4.10 | AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | named statement `amplePowersAndFixedTwists` |
| unit §3.15 | SchemeAndStackFoundations §§0.11, 2.3, 2.6, 2.11, 2.20, 4.6 | yes | yes | `ample_serre_vanishing` (proper over a Noetherian ring, `L` ample), `cm_serre_duality` (proper, Cohen–Macaulay of pure dimension `d`) |
| unit §3.15 | SchemeAndStackFoundations §4.26 | unit | yes | (p), (p′) |
| unit §3.15 | AlgebraicModuliForArithmeticGeometry §§7.3, 7.6.1a | yes | yes | named statement `picard_infinitesimal_lifting` |
| unit §3.15 | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.13 | yes, unit | yes | |
| unit §3.15 | GroupSchemesOverABase §4.6 | yes | yes | |
| unit §4.26 | SchemeAndStackFoundations §4.13 (its own) | yes | yes | `bertini_smoothness` covers "a generating linear system whose associated morphism to projective space is an immersion" over an infinite field |

## Checks run

```
depcheck: 118 roadmaps, 533 edges, 0 problem(s)
```

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960)
sections: 0 finding(s) against 697374fb1c05 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD or `moved:` line.

## Verified sound

- Declarations read: 22 of `Suggested.lean` and 1 of the unit for GroupSchemesOverABase. Targets read:
  9 sections (§§1.1–3.9, 20 lettered statements) and the 4 added sections. Headline theorems of the
  Summary (representability, the tangent space and its naturality, the abelian quotient, splitting,
  Jacobian retracts, with the Picard variety, the finite curve section and the projector behind them):
  each is stated in `Suggested.lean`; no stand-in, no sorry'd data, no `set_option`, `theorem`
  throughout, imports by module. No declaration follows from the pinned libraries by one lemma.
- Locators verified against the texts: 21 (KLE05: Theorem 5.4, p. 37; Remark 5.6 and Exercise 5.7,
  p. 39; Definition 5.9, p. 41; Proposition 5.10, pp. 41–42; Theorem 5.11 with (5.11.1), p. 42, and
  (5.11.2), p. 43. BRI16: Lemma 2.9.1 and Proposition 2.9.2, p. 26; Theorem 5.2.2 and its proof,
  pp. 44–45. POO04: Theorems 1.1 and 1.2, p. 2; Lemma 2.2, p. 4; Lemmas 2.4 and 2.6, pp. 5–6;
  Theorem 3.1, p. 9; Remark 2 after Theorem 3.7, p. 11. MILJV: Theorem 10.1, p. 198. OAI26TCD:
  Lemma 13.1, p. 62; Proposition 13.2 and its proof, pp. 62–63. OAI26lib: the three classes of
  PicardSchemes/ProjectSpec.lean).
- Checks tested: 34 of the README and 15 of the units; none false as mathematics apart from the
  wording of C02, none vacuous.
- Sibling citations checked: every row of the table above (about 85 section ids). Pinned declarations
  checked: 28 of Tau Ceti and Mathlib named in the README and the units, all under the names and in
  the files given (among them `AlgebraicGeometry.smooth_of_grpObj`,
  `AlgebraicGeometry.UniversallyClosed.of_comp_surjective`,
  `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`,
  `TauCeti.derivationMulEquivTangentKer`, whose docstring is the affine case of the group-law
  statement of §1.1, and `TauCeti.AlgebraicGeometry.AbelianVariety`, a proper geometrically integral
  group object).
- Ownership, searched by object on main, at the open heads and in the board's packages: no other
  `Suggested.lean` declares a name of this file in its namespace; LefschetzPencilsAndVanishingCycles
  §3.10 quotes Poonen's theorem for a surface and one closed point and says it is not derived there,
  so it does not own the general form of the unit §4.26; ComplexComparisonPartII §C3.2f.2 proves
  properness of `P⁰` only given proper geometric identity components, so it does not own the unit
  §2.13 (i); GeometricSatakeAndFusion §4.9 has the Frobenius image over an algebraically closed field
  only, as the unit §4.10 says; JacobianChallenge's section on abelian varieties in Jacobians of
  curves, added by the pull request of DivisorClassesOnSurfacesOverFiniteFields, is the closed
  immersion that Scope says this roadmap does not use. No other board package adds any of the four
  statements. The four units stand after §2.12, §4.9, §3.14 and §4.25, the last units of their layers
  on main.
- Addition 3 (c) of the filed text is §3.8 (a) of this roadmap and not a clause of the unit for
  NeronModelsAndSemistableAbelianVarieties; the filed §8 identifies the two, and Scope says why the
  statement stands here. One statement with one owner is no departure. The filed §6 (b) route is
  carried as corrected in round 1.

Filed text: 9 sections compared (with the three Additions, the Conventions and Why it matters); departures: none

## Not verifiable

- The files of OAI26lib other than PicardSchemes/ProjectSpec.lean: the provenance bullets for
  §§1.1–3.7 (closed terms, class arguments, file and declaration names, the bound `n ≥ 3`) are carried
  from the filed text and from the round-1 repair, and could not be opened here.
- GAB01 (paywalled, recorded as uncertified): cited through POO04, Remark 2 after Theorem 3.7, read.
- That the declaration of the unit for GroupSchemesOverABase elaborates at the end of that roadmap's
  `Suggested.lean`: read only. The file declares `universe u` at file level and imports
  `TauCeti.AlgebraicGeometry.AbelianVariety.Basic`; the unit adds the import of
  `TauCeti.AlgebraicGeometry.Morphisms.Projective` and uses fully qualified names.
- The venues of the refereed sources were read from the manifest and the running heads of the texts,
  not from the publishers' pages.

## Questions for the author

- none

## Source issues

- **Gap** in BRI16 at Lemma 2.9.1 (2), printed page 26: the source says the Frobenius image is reduced once `pⁿ` exceeds the nilpotency index over `k`, then invokes compatibility with field extensions; it should be the index after extension to a perfect field (for `Y^(p²) = tX^(p²)`, `t ∉ k^p`, the ring is reduced and `n = 1` fails); affects the proof.

## For the human reviewers

- **Licence.** `exists_picVar`, `exists_jacobianRetract` and `exists_picProjector` follow, hypothesis by hypothesis, the classes PicVar, JacobianRetract and PicProjector of github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/PicardSchemes/ProjectSpec.lean (the manifest records Apache-2.0).
- **Not tested.** OAI26lib has the largest share of the locators; one of its files could be read, so wording and arrangement were not compared with the rest of it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0213895e10d3227e3db71e8f89d6f4230411187f", "job": "RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
