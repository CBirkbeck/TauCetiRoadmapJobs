<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44669#issuecomment-8034771235 -->
Red team round 1 pass b (claude) of d786a40

Verdict: needs_changes

**Source independence:** 9 passages compared with 6 sources, none shared (longest common run under ten words, in the hypotheses of Poonen's Theorem 1.2); largest share OAI26lib, about 24 of about 40 locators (file names in the section on provenance); contents compared with OAI26lib: not possible, only one of its files could be read; against KLE05, the most cited text that could be read: independent.

**Research link:** §§2.3–2.4 are Grothendieck's representability and tangent-space theorems as in Kleiman (2005); §3.6 is the step for proper groups in Brion (2017), Theorem 5.2.2; §§3.7–3.9 refine Milne (1986), Theorem 10.1, and use Poonen (2004) over finite fields; they feed the finiteness of Ш in OpenAI (2026), Proposition 13.2. Rests on the README's sources, each opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the representing predicate and the point-level retracts, which are the OpenAI collection's (lean/OAI). Field: algebraic geometry. Other headlines: Kleiman, AMS Math. Surveys Monogr. 123 (2005); Brion, Proc. Sympos. Pure Math. 94 (2017); Poonen, Ann. of Math. 160 (2004), for §3.9. Venues from the manifest and running heads. No author matches.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The README says the formal library proves the statements of this roadmap, but the library's Jacobian-retract and projector classes assume an infinite field, so §3.9 (and §2.5 (c′)) are not in it

   A reader takes from the Conventions ("The formal library OAI26lib proves the corresponding statements",
   after "Every route of §§1.1–3.9", line 78–81), from the opening of the section on provenance ("proves
   the statements of this roadmap for its own line classes, cohomology and degree", line 604–605) and from
   item (4) of the comparison with the manuscript ("this roadmap and the formal library … work over every
   infinite field (and over every field in §3.9)", lines 654–661) that the finite-field forms have a formal
   proof that could be ported. They do not. In the library file the README cites for §3.8,
   PicardSchemes/ProjectSpec.lean, the class `JacobianRetract` binds `[Infinite k]` (OAI26lib line 48) and
   so does `PicProjector` (OAI26lib line 62); only `PicVar` has no such hypothesis (line 36). The bullets
   of the provenance section themselves stop at §3.8 and name (c), not (c′), for §2.5, which agrees with
   the library and contradicts the three sentences. The filed text (board issue 41544, §§7 and 8) also
   states these results for infinite `k` only. Smallest repair: in the provenance opening write "proves
   the statements of §§1.1–3.8, with §2.5 (c) in place of (c′), for its own line classes, cohomology and
   degree; §2.5 (c′) and §3.9 are not in it (its classes JacobianRetract and PicProjector assume an
   infinite field)"; in the Conventions write "the statements of §§1.1–3.8"; in item (4) attribute "over
   every field in §3.9" to this roadmap alone. Tested on the refuting instance: for `k = 𝔽_q` the
   library's `JacobianRetract.retract` cannot be applied, and the repaired sentences no longer say it can.

2. **F02** (P2) The unit added to NeronModelsAndSemistableAbelianVarieties re-points a filed citation: the torsor form of the tangent space is cited to AlgebraicModuliForArithmeticGeometry §7.3 where the filed text cites SchemeAndStackFoundations §4.6

   The filed text (board issue 41544, §7, Addition 3 (b)) says of the tangent space of the Picard scheme
   that "SSF §4.6 states the torsor form". The unit `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/additions/pointed-curve-sections-finite-restriction.md`
   (route of (b′)) writes instead "the torsor form is AlgebraicModuliForArithmeticGeometry §7.3" and lists
   that section on its needs line; SchemeAndStackFoundations §4.6 is absent from the unit. Both sections
   exist and both state a torsor under `H¹(X, O_X) ⊗ I` (the second for `X₀` proper over `k`, the first for
   smooth schemes, which is the case of the unit: `X` is smooth and projective), so no statement is wrong;
   it is a departure from the filed citation and is raised as one. Smallest repair: in the unit write "the
   torsor form is SchemeAndStackFoundations §4.6", keeping AlgebraicModuliForArithmeticGeometry §7.3 beside
   it if wanted, as README §2.4 does ("for `X` smooth and proper, SchemeAndStackFoundations §4.6").

**Summary.** Two findings, both in prose and neither touching a stated theorem: the README says the
formal library proves the statements of the roadmap, while the library's retract and projector classes
assume an infinite field (R01); and one filed citation is re-pointed to another roadmap in the unit for
NeronModelsAndSemistableAbelianVarieties (R02). Four small corrections and three format notes, none
blocking. Every Lean statement was checked on degenerate instances and found true as typed; every
cited section and pinned declaration exists and states what is used, with one imprecision (C02).

## C01 — `exists_lieEquiv_cohomology_one` is the value at one pair of the family asserted by `exists_lieEquiv_cohomology_one_natural`

The second conjunct of the natural form gives, for every `(X, x, D, P, hP)`, exactly the three clauses of
the first theorem, so the first follows from the second by one `obtain` and asks an implementer for
nothing more. It is the filed form of §4 and may stay for that reason; its docstring would then say that
it is the instance of 2.4 (b) at one representing pair. Otherwise it leaves `Suggested.lean` and the
README keeps 2.4 (a).

## C02 — "Finiteness descends along `k̄/k` (SchemeAndStackFoundations §0.11)" names a property that section does not list, and applies it to a morphism of `k`-schemes

In the route of §3.7 (line 476–477), and in the route of (b′) of the unit for
NeronModelsAndSemistableAbelianVarieties, finiteness of `g` is descended from `k̄` by
SchemeAndStackFoundations §0.11. That section's `field_extension_descent` lists affine, quasi-affine,
separated, finite type, proper, smooth and étale, for a `k`-scheme. The step is sound (`g` is proper
already over `k`, since `D` is proper and `E` separated; a finite morphism is an affine proper one, and
the Stacks lemmas behind the list are local on the base for the fpqc topology, so they apply to
`g : D → E` over `E_k̄ → E`), but as written the reader finds neither "finite" nor a morphism in the
cited section. Write: "`g_k̄` is finite, hence affine; affineness descends (§0.11, applied to `D` over
`E`), and `g`, proper and affine, is finite". The same sentence serves the unit.

## C03 — In the unit for SchemeAndStackFoundations, the map defined by `V` is not "followed by" the Segre and a linear embedding; it is followed by a linear embedding to give the Segre composite

Route of (p) in `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/additions/pointed-bertini-finite-fields.md`: with `W₁` the sections of `L` vanishing at
`x` and `W₂ = H⁰(L^(n−1))`, `V` is the image of `W₁ ⊗ W₂`, so the morphism `φ_V` it defines on
`X ∖ {x}` satisfies `ι ∘ φ_V = Segre ∘ (φ_(W₁), φ_(W₂))`, with `ι : ℙ(V^∨) → ℙ((W₁ ⊗ W₂)^∨)` the linear
embedding dual to `W₁ ⊗ W₂ → V`. The unit states the composition the other way round, which would need
a linear map out of the Segre target. The conclusion is unaffected: the right-hand side is an immersion
(the graph of `φ_(W₁)` followed by a base change of an immersion, then the Segre embedding), hence so is
`φ_V`. Write "…and the morphism it defines, followed by the linear embedding dual to `W₁ ⊗ W₂ → V`, is
`z ↦ (…)` followed by the Segre embedding; so it is an immersion".

## C04 — The provenance bullet of §2.3 no longer says where the library's term for (R₀) comes from

The filed text (board issue 41544, §3) records that the library's term for the resolution statement
(R₀) is obtained from (R) by ResolutionInPositiveCharacteristic (its §3 in the filed numbering). The
bullet (lines 616–627) names (R₀) and the compactification of ResolutionInPositiveCharacteristic §9.4 (c)
but drops that clause. It is a recorded detail of the library's route, not an input of this roadmap;
one clause restores it, with the section that at the current head of that roadmap states
(R) ⇒ (R₀).

## N01 — A shorthand for another roadmap in a route

Line 222, "§10.2 (a) of that roadmap": write `DivisorClassesOnSurfacesOverFiniteFields §10.2 (a)`.

## N02 — "Named in the overview"

Line 769: §§10.6 and 10.7 (b) of DivisorClassesOnSurfacesOverFiniteFields are named in Scope and in the
section on provenance, not in the Summary; say "in Scope".

## N03 — Two adders of one id

GroupSchemesOverABase §4.10 and SchemeAndStackFoundations §4.26 are also added by other open work on
the same suppliers; the second to merge renumbers its addition and its citations.

## Adversarial pass: declarations and targets

22 declarations of `Suggested.lean` (12 definitions, 10 theorems; no `variable` block, every binder is
in the declaration's own signature) and the one declaration of the unit for GroupSchemesOverABase.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `pointOver`, `transport`, `baseChangeEndo` (§1.1) | elliptic `E`, `P = (x₀, y₀)`, `σ` an endomorphism of `K` | `P ∘ Spec σ` has ring map `x ↦ σx₀`; `id ⊗ σ` sends `x − x₀` to `x − σx₀`; so `ev(P∘Spec σ) = (1 × Spec σ)^* ev(P)` | same direction on both sides | none |
| `reduction`, `lieScalar` (§1.1) | `𝔾_m`, `t ↦ 1 + bε`; `a = 0`; `μ_p` in characteristic `p` | `ε ↦ aε` gives `1 + abε`; `a = 0` gives the unit; `(1 + bε)^p = 1` so `Lie(μ_p) = k` while `μ_p(k̄) = 1` | scalar multiplies `b` by `a`; kernel is `{1 + bε}` | none |
| `IsAlgebraicallyTrivial` (§1.2 (a)) | `L = 1`, `T` the unit; `O(1)` on `ℙ¹` | `s = t = id`; a connecting family has fibres of constant degree, `1 ≠ 0` | passes; fails | none |
| `IsNeutral` | `T = Spec K`, `K` closed; `T = ∅`; `T = Spec k[ε]` | neutral ⇔ algebraically trivial over `K` (take `Ω = K`; base change of `T` connected with a point stays connected); vacuous; a geometric point factors through `Spec k` | as README (c) (vi), §2.4 route | none |
| `IsBased` | `X = T = ℙ¹`: `pr₂^*O(1)`, `pr₁^*O(1)` | pulled back along `τ ↦ (x, τ)`: `O(1)`, `O` | not based; based | none |
| `IsPrimitive` | `E`, `P = O(Δ − O×E − E×O)`, law with origin `O′ ≠ O` | at `(O′, O′)`: `P|_(O′) = 2P|_(O′)`, so `[O′] − [O] = 0`, false | the moved law is excluded | none |
| `Represents` | `X = Spec k`, `D = Spec k`, `P = 1`; `X = ℙ¹` without neutrality | based ⇒ `L = 1`, one map to the unit; functor would be `H⁰(T, ℤ)` | holds; neutrality needed | none |
| §1.2 (c) (ii), (iii) | `g∘m` against `m∘(g×g)` | both pull `P` back to `(1×pr₁)^*Q + (1×pr₂)^*Q`; uniqueness for `T = B × B` | `g` a homomorphism | none |
| §1.2 (c) (vii), second clause | `T` geometrically connected, `F|_(t₀) = 0`, geometric point `t` | `T_K` connected with `K`-points `t`, `t₀`; `F_K` joins `F_t` to `0` | neutral | none |
| `exists_represents` (§2.3) | `Spec k`; `ℙ¹`; elliptic; Enriques, characteristic 2, `Pic^τ = μ₂` | `D = Spec k`; `G = ∐_ℤ Spec k`, `D = Spec k`; `D ≅ X`; `D = μ₂`, projective, connected, not reduced | holds; smoothness rightly not claimed | none |
| §2.3 route, `H⁰(X, O) = k` | `B ⊗ k̄` reduced, connected spectrum | `= k̄`, so `dim_k B = 1` | holds | none |
| `exists_lieEquiv_cohomology_one` (§2.4 (a)) | `Spec k`; elliptic; nodal cubic `y² + xy = x³`; `X` affine | `0 = 0`; `1 = 1`; `Lie(𝔾_m) = k`, `h¹ = 1`; kernel of `Pic X[ε] → Pic X` is `H¹(X, O_X)` for every scheme (units of `X[ε]` map onto units of `X`) | holds for every variety | C01 |
| `cohomologyOnePullback`, `exists_lieEquiv_cohomology_one_natural` (§2.4 (b)) | `u = [−1]` on `E`; `u : E₁ → E₁ × E₂`; `φ ≡ 1` | `g = [−1]`, `Lie(g) = −1 = u^*` on `H¹(O)`; both projections `k² → k`; trivial family fails injectivity when `H¹ ≠ 0` | sign and direction agree; clauses of (a) exclude the trivial family | none |
| `exists_zpow_eq_of_eulerDegree_eq_zero` (§2.5 (c′)) | `n = 0`; `ℙ¹`; supersingular `E`, `n = p` | excluded; `L = 1 = M`; `[p]` onto on `k̄`-points though `E[p](k̄) = 0` | holds for every `n ≠ 0` | none |
| §2.5 (a), (b) | `ℙ¹`; elliptic, `K` not closed | image `{0}`; `g(O([z])) = z`, `g∘ev = id` | holds (rational point gives `Pic X′ = Pic_(X/k)(K)`) | none |
| `exists_abelianQuotient` (§3.6 (a)) | `μ_p/𝔽_p`; `α_p × E`; characteristic 0 | `Q = 0`; `Q = E`, projection finite flat surjective radicial; `q = id` | holds | none |
| `exists_comp_eq_zpow_of_isFinite` (§3.6 (b)) | `μ_p → Spec 𝔽_p`; `pr₁ : E×E → E`; arithmetic of the route | `r = 1`, `f ≫ r = 1 = 𝟙^p`; `r∘f` kills `0 × E`, `n·1` does not; `r∘f = e s q_A f m = e s φ q_D = n′ e q_D = n′m` | `n = 1` impossible in general; finiteness needed; route closes | none |
| §3.6 (b), `s` | `ψ : Q → B`, `a : B × B′ → R` | `s = ψ′ pr₁ a′`, `sφ = ψ′ pr₁ (N(ψ, 0)) = NM` | `n′ = NM ≠ 0` | none |
| `exists_picVar` (§3.8 (b)) | `X = Spec k`; Enriques, characteristic ≠ 2 | `A = 0`, `Pic = 0`; `Pic⁰ = 0`, `Pic^τ = ℤ/2`, `2K = 0` in the image, `K` not | `n = 2` needed, `n` after `K` in the Lean | none |
| `exists_pointedCurve_finite` (§3.9 (a), §3.7) | `dim X = 0, 1`; `E₁ × 0 ⊂ E₁ × E₂` | `C = ℙ¹`, `D = E = Spec k`; `C = X`, `g` an isomorphism; `u^* : k² → k`, `g` a projection, not finite | injectivity on `H¹` is what gives finiteness | C02 |
| `exists_jacobianRetract` (§3.9 (b), §3.8 (a)) | `A = 0`; `A = E₀`; `k` finite | `C = ℙ¹`, `n = 1`; `g₀` an isomorphism, `n = 1`; curve from the finite-field Bertini with a Taylor condition, `H¹(L^(−n)) = 0` gives connectedness and injectivity | holds over every field | R01 (prose only) |
| `exists_picProjector` (§3.9 (c), §3.8 (c)) | torsion `L`, `mL = ev_P(d)`, `e = ret(u′^*L)` | `m e = g₀ d`; `f(u′^*L) = m·ev_P(r e) = ev_P(r g₀ d) = n₁ m L` | holds with `n = n₁m` | none |
| AlgebraicModuliForArithmeticGeometryPartII §2.13 | nodal cubic; `E` with `O(Δ − O × E)`; DVR step | `G⁰ = 𝔾_m`, not proper; fibre at `t` is `O([t] − [O])`; `X_V` regular, `Pic X_V → Pic X_K` onto | smoothness needed in (i); one family in (ii) | none |
| GroupSchemesOverABase §4.10 and its declaration | `μ_p`; `𝔾_a`; `α_p × E`; `{Y^p = tX^p}`; `{Y^(p²) = tX^(p²)}` | `Q = 1`; `𝔾_a^(p)`; `E^(p)`; `n = 1` gives `Spec k[X^p]`; for the last, `n = 1` gives `k[X^p, Y^p]/((Y^p)^p − t(X^p)^p)`, not geometrically reduced, `n = 2` is | the bound on `n` must be read over `k^perf`, as the unit does | none |
| NeronModelsAndSemistableAbelianVarieties §3.15 | `d = 0, 1, 2`; `ℙ²`; induction | `C = ℙ¹`; `C = X`; `Hⁱ(Y, L^(−a))` between `Hⁱ(X, L^(−a))` and `H^(i+1)(X, L^(−a−n))`, zero for `i + 1 < d` | `N(m₀)` passes to `Y` | R02, C02 |
| SchemeAndStackFoundations §4.26 | `ℙ¹`, `n = 2`; `Z = ∅`; `Y = ℙ¹` with first-order point; `dim X = 0` | `dim V = 2`, general member `x + y`; density `ζ_U(m+1)⁻¹`; `(q−1)/q² · (1 − 1/q) = (q−1)²/q³`; `#T = q^N − q^(N−m)`, `0` for `m = 0` | agree with direct counts | C03 |

## Supplier citations

Read on main, except DivisorClassesOnSurfacesOverFiniteFields, read at the head of the open pull
request that adds it. The four new sections are read in `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/additions/`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | JacobianChallenge §A.1 | yes | yes | `LineBundleClass` and pullback |
| §1.1 | JacobianChallenge §A.3 | yes | yes | `eulerDegree`, invariance under field extension |
| §1.1 | JacobianChallenge §E.2 | yes | yes | projectivity of abelian varieties |
| §1.1 | SchemeAndStackFoundations §2.6 | yes | yes | quasi-coherent cohomology |
| §1.2 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | `sectionPicardSplit` |
| §1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes | yes | Picard packages; projectivity over `Spec k` |
| §1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.2 | yes | yes | (a) uniqueness, (b) standard package |
| §1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | algebraic triviality, `0`-families and `Dual(D, L)` match `IsAlgebraicallyTrivial`, neutral based classes and "dual" |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | yes | yes | separated, locally of finite type, open quasi-projective pieces, field extension |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.2 | yes | yes | `Γ(X_A, O) = B ⊗ A` |
| §2.3 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | |
| §2.3 | ComplexComparisonPartII §C3.2f.1 | yes | yes | membership at every geometric point |
| §2.3 | GroupSchemesOverABase §4.6 | yes | yes | identity component, geometric irreducibility, field extension |
| §2.3 | SchemeAndStackFoundations §0.11 | yes | yes | `Γ(X_(k′), O) = Γ(X, O) ⊗ k′` |
| §2.3 | SchemeAndStackFoundations §2.6 | yes | yes | flat base change |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII Layer 2 (§2.13, added) | unit | yes | (i) and (ii) |
| §2.4 | SchemeAndStackFoundations §2.3 | yes | yes | `exact_sequence`, `equivSheafH` |
| §2.4 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90` includes the Zariski form |
| §2.4 | JacobianChallenge §A.1 | yes | yes | |
| §2.5 | JacobianChallenge §§A.3, D.4, D.5, D.6, D.7 | yes | yes | degree-zero locus is the identity component (D.6), proper and projective (D.7) |
| §2.5 | JacobianChallenge §E.7 | yes | yes | `[n]` finite locally free and surjective for `n ≠ 0` |
| §2.5 | AlgebraicModuliForArithmeticGeometryPartII Layer 2 (§2.13, added) | unit | yes | (ii) |
| §3.6 | GroupSchemesOverABase §4.1 | yes | yes | quotient of finite type, faithfully flat, categorical |
| §3.6 | GroupSchemesOverABase §4.5 | yes | yes | `smooth_of_charZero` |
| §3.6 | GroupSchemesOverABase §4.6 | yes | yes | |
| §3.6 | GroupSchemesOverABase §4.9 | yes | yes | `exists_flat_closedImmersion_factorization` |
| §3.6 | JacobianChallenge §§E.2, E.7 | yes | yes | |
| §3.6 | ModularCurves §0.2 | yes | yes | rank `N` kills |
| §3.6 | SchemeAndStackFoundations §1.17 | yes | yes | categorical quotient |
| §3.6 | AbelianSchemesAndArithmeticModuli §§A3.1, A6.3, A6.5 | yes | yes | over the original field, imperfect included |
| §3.6 | GroupSchemesOverABase Layer 4 (§4.10, added) | unit | yes | (ii) |
| §3.7 | SchemeAndStackFoundations §0.11 | yes | in part | `unramified_criteria` yes; "finite" is not in the descent list (C02) |
| §3.7 | NeronModelsAndSemistableAbelianVarieties Layer 3 (§3.15, added) | unit | yes | (a) |
| §3.8 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | yes | yes | `Pic^τ` of finite type, numerically trivial classes |
| §3.8 | GroupSchemesOverABase §4.8 | yes | yes | étale component group |
| §3.8 | JacobianChallenge §§E.3, E.4 | yes | yes | dual, Poincaré bundle, biduality |
| §3.8 | AlgebraicModuliForArithmeticGeometryPartII Layer 2 (§2.13, added) | unit | yes | (ii) |
| §3.9 | SchemeAndStackFoundations §0.11 | yes | in part | as for §3.7 |
| §3.9 | JacobianChallenge §§E.3, E.4 | yes | yes | |
| §3.9 | NeronModelsAndSemistableAbelianVarieties Layer 3 (§3.15, added) | unit | yes | (a′) |
| §3.9 | SchemeAndStackFoundations Layer 4 (§4.26, added) | unit | yes | (p′) |
| unit §2.13 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | |
| unit §2.13 | GroupSchemesOverABase §4.6 | yes | yes | |
| unit §2.13 | FunctorOfPoints §6.2 | yes | yes | discrete valuation rings suffice, finite type over a locally Noetherian target |
| unit §2.13 | PurityForFlatCohomology §7.4 | yes | yes | |
| unit §2.13 | SchemeAndStackFoundations §§0.11, 3.4, 4.13 | yes | yes | properness descends; `picard_excision_sequence`; `IsRegular.of_smooth` |
| unit §4.10 | SchemeAndStackFoundations §§0.23, 0.29, 4.12 | yes | yes | |
| unit §4.10 | JacobianChallenge §E.2 | yes | yes | |
| unit §4.10 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | route of `surjectiveHom_flat`, re-run for a non-reduced source |
| unit §4.10 | AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | `amplePowersAndFixedTwists` |
| unit §3.15 | SchemeAndStackFoundations §§0.11, 2.3, 2.6, 2.11, 2.20 | yes | yes, §0.11 in part | `ample_serre_vanishing`, `cm_serre_duality`; C02 |
| unit §3.15 | SchemeAndStackFoundations §4.26 | unit | yes | (p), (p′) |
| unit §3.15 | AlgebraicModuliForArithmeticGeometry §§7.3, 7.6.1a | yes | yes | R02 on §7.3 |
| unit §3.15 | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.13 | yes, unit | yes | |
| unit §3.15 | GroupSchemesOverABase §4.6 | yes | yes | |
| unit §4.26 | SchemeAndStackFoundations §4.13 (its own) | yes | yes | `bertini_smoothness` covers a generating system whose morphism is an immersion |

## Checks run

```
depcheck: 113 roadmaps, 511 edges, 0 problem(s)
```

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960)
sections: 0 finding(s) against 6c5cf4c4e2d9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. No Lean was run in this pass; the elaborated types the
worker supplied were compared with the README statement by statement (22 declarations; none has lost a
binder, the file has no `variable` block).

## Verified sound

- Declarations read: 22 of `Suggested.lean` and 1 of the unit for GroupSchemesOverABase. Targets read:
  9 sections (§§1.1–3.9, 20 lettered statements) and 4 added sections. Headline theorems of the Summary
  (representability, tangent space and its naturality, abelian quotient, splitting, Picard variety and
  torsion, finite curve sections, Jacobian retracts, projectors): all stated in `Suggested.lean`; no
  stand-in, no sorry'd data, no `set_option`, `theorem` throughout.
- Locators verified against the texts: 20 (KLE05: Theorem 5.4, Remark 5.6, Exercise 5.7, Definition 5.9,
  Proposition 5.10, Theorem 5.11 with (5.11.1), (5.11.2); BRI16: Lemma 2.9.1, Proposition 2.9.2,
  Theorem 5.2.2 and its proof; POO04: Theorems 1.1, 1.2, 3.1, Lemmas 2.2, 2.4, 2.6, Remark 2 after
  Theorem 3.7; MILJV: Theorem 10.1 and proof, pp. 198–200; OAI26TCD: Lemma 13.1, Proposition 13.2;
  OAI26lib: the three classes of PicardSchemes/ProjectSpec.lean). Printed pages agree in each.
- Checks tested: 34 of the README and 15 of the units; none false, none vacuous.
- Sibling citations checked: every row of the table above (about 80 section ids); pinned declarations
  checked: 26 of Tau Ceti and Mathlib named in the README and the units, all present under the names and
  files given.
- Ownership: no other `Suggested.lean` on main or at an open head declares any of the 12 definitions;
  JacobianChallenge §E.3 owns the dual of an abelian variety and is cited; LefschetzPencilsAndVanishingCycles
  §3.10 quotes a special case of Poonen's theorem and does not own the general form added as
  SchemeAndStackFoundations §4.26; JacobianChallengePartII §4.1 has the chain form of algebraic
  equivalence, named in the unit §2.13. The placements and ids of the four units (after §2.12, §4.9,
  §3.14, §4.25) are the next free ones on main.
- Two differences from the filed text are not departures: the route of §3.6 (b) takes its quotient from
  GroupSchemesOverABase §§4.1 and 4.9 and SchemeAndStackFoundations §1.17 where the filed route cites
  ModularCurves §0.10, which constructs quotients for the finite locally free groups of its §0.2 and
  proves representability for affine `G` only, so it would not state what a proper `D` needs; and the
  unit §3.15 proves geometric connectedness of a section from `H¹(X, L^(−n)) = 0` where the filed route
  cites a section that exists only at an open head. Addition 3 (c) is §3.8 (a), as the filed §8 says.
  C04 records one recorded detail of the library's route that is not carried.

Filed text: 9 sections compared (with the three Additions, the Conventions and Why it matters); departures: R02

Source independence: 9 passages compared with 6 sources, none shared (longest common run under ten words, in the hypotheses of Poonen's Theorem 1.2); largest share OAI26lib, about 24 of about 40 locators (file names in the section on provenance); contents compared with OAI26lib: not possible, only one of its files could be read; against KLE05, the most cited text that could be read: independent.

Research link: §§2.3–2.4 are Grothendieck's representability and tangent-space theorems as in Kleiman (2005); §3.6 is the step for proper groups in Brion (2017), Theorem 5.2.2; §§3.7–3.9 refine Milne (1986), Theorem 10.1, and use Poonen (2004) over finite fields; they feed the finiteness of Ш in OpenAI (2026), Proposition 13.2. Rests on the README's sources, each opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the representing predicate and the point-level retracts, which are the OpenAI collection's (lean/OAI). Field: algebraic geometry. Other headlines: Kleiman, AMS Math. Surveys Monogr. 123 (2005); Brion, Proc. Sympos. Pure Math. 94 (2017); Poonen, Ann. of Math. 160 (2004), for §3.9. Venues from the manifest and running heads. No author matches.

## Not verifiable

- The files of OAI26lib other than PicardSchemes/ProjectSpec.lean: the statuses of the provenance
  bullets for §§1.1–3.7 (closed terms, class arguments, file names) are carried from the filed text and
  could not be opened.
- GAB01 (paywalled): cited through POO04, Remark 2 after Theorem 3.7, which was read.
- That the declaration of the unit for GroupSchemesOverABase elaborates at the end of that roadmap's
  `Suggested.lean`: read only (the file declares `universe u` and imports
  `TauCeti.AlgebraicGeometry.AbelianVariety.Basic`; the unit adds the import of `Morphisms.Projective`).
- The venues of the refereed sources were not opened at the publishers' pages.

## Questions for the author

- none

## Source issues

- **Gap** in BRI16 at Lemma 2.9.1 (2), printed page 26: the source says the Frobenius image is reduced once `pⁿ` exceeds the nilpotency index of the nilradical over `k`, then invokes compatibility with field extensions; it should be the index after extension to a perfect field (for `Y^(p²) = tX^(p²)`, `t ∉ k^p`, the ring is reduced and `n = 1` fails); affects the proof.

## For the human reviewers

- **Licence.** `exists_picVar`, `exists_jacobianRetract` and `exists_picProjector` follow, hypothesis by hypothesis and in quantifier order, the classes PicVar, JacobianRetract and PicProjector of github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/PicardSchemes/ProjectSpec.lean (the manifest records Apache-2.0).
- **Not tested.** OAI26lib has the largest share of the locators; only one of its files could be read, so wording and arrangement were not compared with the rest of it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d786a40ecc0c2209361e30ba82cc5399b6c6f183", "job": "RT-DivisorClassesOnSurfacesOverFiniteFieldsPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
