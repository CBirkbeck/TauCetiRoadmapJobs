<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44669#issuecomment-8033544983 -->
Review (claude) of d786a40

Verdict: accepted

**Source independence:** 12 passages compared with 6 sources, none shared (the longest common runs are formulas and the hypotheses of Poonen's Theorem 1.2); largest share KLE05, 9 of 26 locators in the README and its units; contents compared with KLE05 §5: independent (its order 5.4, 5.9, 5.10, 5.11 against §§1.1, 1.2, 2.3, 2.4, which use 5.11, 5.9, 5.4, 5.11, and Layer 3 has no counterpart there).

**Research link:** the Jacobian retract and the Picard functor of a pointed variety are inputs of the finiteness of `Ш` for abelian varieties over global function fields (OpenAI 2026, Proposition 13.2, and its formal library); they rest on Kleiman 2005, Brion 2017, Milne 1986 and Poonen 2004. From the README's provenance section and the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI collection) meets the published-mathematics test for the representing predicate and the point-level retracts, which only that library states. Field: algebraic geometry. Refereed background read: Kleiman, AMS 2005; Milne, Springer 1986; Poonen, Ann. of Math. 160 (2004); Brion, arXiv copy. Venues from the texts and the manifest. No author matches the pull request's.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the one finding of the first round is repaired (the naturality of
the tangent-space isomorphism, §2.4 (b), is now stated in `Suggested.lean` and elaborates), and the
recomputation of the nine sections, of the new statement and of the four supplier units found nothing
false. `Suggested.lean` elaborates at the pins with `sorry` as its only warning, every sampled locator
holds, and every supplier citation resolves. There are two small corrections and two format notes, none
blocking.

## The findings of the first round

- **F01 (P2), §2.4 (b) statable but declared not statable: repaired.** `Suggested.lean` now has the
  definition `cohomologyOnePullback` with a real body (the composite of
  `AlgebraicGeometry.Scheme.Hom.cohomologyPullback` with the map induced by
  `InvertibleSheaf.pullbackTrivialIso`) and the theorem `exists_lieEquiv_cohomology_one_natural`, "one
  family of maps each with the three clauses of 2.4 (a), so that they are natural in pointed maps"; the
  module docstring ends "Every headline theorem of the README is statable at the pins and is stated
  here", and the paragraph "Not statable at the pins" is gone. README §2.4 (b) names both and says "The
  clauses of (a) are part of the statement: the family of trivial maps alone satisfies the naturality."
- **C01, whole layers on six *Needs:* lines: partly repaired**, for a reason that holds. The lines now read,
  for example, "AlgebraicModuliForArithmeticGeometryPartII Layer 2 (properness of the Picard variety and
  algebraic triviality by one family)", and the items the routes do not use are gone from §§3.7 and 3.8.
  The exact ids cannot stand there before the four units are in their suppliers. See C01 below.
- **C02, clause (b) of the curve-section unit in the route of §3.9: repaired.** "with
  NeronModelsAndSemistableAbelianVarieties §3.15 (a′) in place of (a)", and the contract says "§3.7
  repeats their argument for an arbitrary representing pair".
- **C03, the nodal cubic: repaired.** "the nodal cubic `y² + xy = x³`, whose node at the origin has the two
  rational tangent directions `y = 0` and `y = −x` in every characteristic", in the Check of §2.4, in the
  Examples of Layer 2 and in the Check of the unit for AlgebraicModuliForArithmeticGeometryPartII. I
  recomputed it (table below).
- **N01** ("which proves", three times), **N02** (docstring "Brion, Theorem 5.2.2 and its proof, and
  Proposition 2.9.2"), **N04** ("Proc. Sympos. Pure Math. 94 (2017)"): repaired. **N03** (two adders of one
  id) was answered "not actionable in this package", rightly; it is N01 below, as one remark.

## C01 — Six *Needs:* lines still name a layer of a supplier where one new section is used

The *Needs:* lines of §§2.3, 2.5, 3.6, 3.7, 3.8 and 3.9 name `AlgebraicModuliForArithmeticGeometryPartII
Layer 2`, `GroupSchemesOverABase Layer 4`, `NeronModelsAndSemistableAbelianVarieties Layer 3` and
`SchemeAndStackFoundations Layer 4`, each with the title of the unit in parentheses, while the routes,
the Dependencies paragraphs and the contracts cite §2.13, §4.10, §3.15 and §4.26. Work is scheduled from
the *Needs:* lines, so §2.3 would wait for the whole of Layer 2 of the supplier. The repair could not
write the ids while the units are not in the suppliers; once they are (at the port), write on these
lines the ids the units have taken there, and drop the parentheses.

## C02 — Two sentences say the formal library proves the statements of the roadmap, and it does not prove §3.9

Conventions (Routes) says of §§1.1–3.9 that "The formal library OAI26lib proves the corresponding
statements for its own line classes, cohomology and degree", and the section on provenance opens "proves
the statements of this roadmap for its own line classes, cohomology and degree". The bullets that follow
stop at §3.8, and rightly: in PicardSchemes/ProjectSpec.lean the classes JacobianRetract and PicProjector
carry `[Infinite k]` (OAI26lib lines 48 and 62), so the library has §3.8 (a) and (c) and not §3.9 (b) and
(c), which are this roadmap's own extension to finite fields; by the README's own bullets the library's
class for §2.5 is (c), not (c′), and its class for §2.4 records the equality of dimensions. A reader of
either sentence takes §3.9 as formally proved. Say "the statements of §§1.1–3.8" in both, and that §3.9
and §2.5 (c′) are not in the library.

## N01 — Two of the new ids are also taken by other open work

`GroupSchemesOverABase §4.10` is also added by the open pull request and the package of
TwistedBundlesAndHermitianPencils, and `SchemeAndStackFoundations §4.26` by three open pull requests and
three packages (ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencilsPartII and PartV),
each on another subject: the second to merge renumbers its addition and its citations.

## N02 — At the port, two suppliers' reference lists lack a source their new unit cites

The unit for GroupSchemesOverABase cites Brion and the unit for SchemeAndStackFoundations cites Poonen's
*Bertini theorems over finite fields*; neither supplier's References has the work. An entry in each
list, and a line for this roadmap under each supplier's Downstream consumers, go in with the units.

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 `Lie`, `lieScalar` | `𝔾_m`; `μ_p`, char. `p`; `Spec k` | `(1+bε)(1+b′ε) = 1+(b+b′)ε`; `ε ↦ aε` gives `1+abε`; `(1+bε)^p = 1` for all `b`, so `Lie(μ_p) = k`, `μ_p(k̄) = 1`; `0` | Checks true; the scalar acts by `a`, not `1/a` | none |
| §1.1 `transport`, `baseChangeEndo` | elliptic `E`, `P = (x₀, y₀)`, `σ` | `a ∘ Spec σ` is `x ↦ σx₀`; `(id × Spec σ)^*` sends `(x − x₀, y − y₀)` to `(x − σx₀, y − σy₀)` | both give `σP`; evaluation equivariant | none |
| §1.2 (a) neutral, based | `pr₂^*O(1)`, `pr₁^*O(1)` on `ℙ¹ × ℙ¹`; `T = ∅` | fibres `O`, restriction to `{x} × T` is `O(1)`; restriction `O`, fibre degree `1` against `0` for a connecting family; `Pic(∅) = 0`, one map `∅ → D` | neutral not based; based not neutral; empty `T` consistent | none |
| §1.2 (b) primitivity | `E`, `P = O(Δ − {O}×E − E×{O})`, law with origin `O′ ≠ O`; unit `e` of `D` | at `(O′, O′)`: `P_(O′) = 2P_(O′)`, so `O([O′] − [O]) = 0`, false; at `(e, e)`: `P_e = 2P_e`, so `P_e = 0` | shifted law excluded; `P` vanishes on `X × {e}` | none |
| §1.2 (c) (ii) route | `g` with `(1×g)^*P = Q` | `(1×gm)^*P = (1×m)^*Q = pr₁^*Q + pr₂^*Q`; `(1×m(g×g))^*P = (1×(g×g))^*(pr₁^*P + pr₂^*P) = pr₁^*Q + pr₂^*Q`; both neutral and based on `X × B × B` | `gm = m(g×g)` by uniqueness | none |
| §1.2 Check, without neutrality | `X = ℙ¹`, any `T` | `Pic(ℙ¹_T) = Pic T ⊕ H⁰(T, ℤ)`; based classes are `H⁰(T, ℤ) = Hom(T, ∐_ℤ Spec k)` | the Check is true | none |
| §2.3 `exists_represents` | `Spec k`; `ℙ¹`; elliptic; Enriques, char. 2, `Pic^τ = μ₂` | `D = Spec k`; `G = ∐_ℤ Spec k`, `D = Spec k`; `D ≅ X`; `D = μ₂`, not reduced, `h¹(O) = 1 = dim Lie(μ₂)` | holds; smoothness rightly not claimed | none |
| §2.3 route | `H⁰(X, O_X)`; a class over alg. closed `Ω` | `H⁰(X_k̄, O)` finite, reduced, connected spectrum, so `k̄`; in `G⁰(Ω)` iff joined to `0` by one family (`T = G⁰_Ω` one way, connected image through `0` the other) | subfunctor is `Pic⁰_x` | none |
| §2.4 (a) | `Spec k`; elliptic; `E₁×E₂`; `y² + xy = x³`; a class on `X[ε]` zero on `X` | `0 = 0`; `1 = 1`; `2 = 2`; `Lie(𝔾_m) = k`, `p_a = 1`; based as `Pic Spec k[ε] = 0`, neutral as a geometric point of `Spec k[ε]` factors through `Spec k` (family over the point itself) | kernel of reduction is `ker(Pic X[ε] → Pic X) = H¹(X, O_X)` | none |
| §2.4 Check, the cubic `F = y² + xy − x³` | char. `0`, `2`, `3` | `F_x = y − 3x²`, `F_y = 2y + x`; other candidate `(−1/6, 1/12)` has `F = (3 − 6 + 2)/432 = −1/432`; char. 2: `x = 0`, `y = 0`; char. 3: `y = 0`, `x = 0`; cone `y(y + x)`; `b₂ = 1`, `b₄ = b₆ = b₈ = 0`: `Δ = 0`, `c₄ = 1`; at `(0:1:0)`, `∂/∂z = 1` | one split node in every characteristic, smooth at infinity | none |
| §2.4 (b) `exists_lieEquiv_cohomology_one_natural` | canonical `φ`; `φ ≡ 1`; `X = Y = Spec k`; `u = [−1]` on `E` | `(1×(φ_X(c) ≫ g))^*Q = (1×w)^*(u×1)^*P = (u×1)^*ι_X(c) = ι_Y(u^*c)`, so `φ_Y(u^*c) = φ_X(c) ≫ g` by uniqueness over `Spec k[ε]`; `1 ≫ g = 1` but injectivity fails when `H¹ ≠ 0`; `1 = 1`; `g = [−1]`, `Lie(g) = −1 = [−1]^*` on `H¹(O_E)` | true; the trivial family is excluded by the clauses of (a); sign agrees | none |
| `cohomologyOnePullback` | `u = id` | `pullbackTrivialIso` is the unit comparison of the monoidal pullback (`pullbackTrivialIso_id`), `cohomologyPullback` is inverse image on abelian sheaves then `g⁻¹M → g^*M` | the standard `u^*`; no unit ambiguity | none |
| §2.5 (a), (b) | `ℙ¹`; elliptic, origin `x`; `σ` not surjective | image `{0}`, `g = 0`; `g(O([z])) = z`; degree and `[x′]` unchanged by pullback along `id × Spec σ` | retraction additive, equivariant | none |
| §2.5 (c′) | `n = p` on supersingular `E`; `n = 0` | `[p]` finite surjective, onto on `k̄`-points though `E[p](k̄) = 0`; `M⁰ = 1`, excluded | holds for every `n ≠ 0` | none |
| §3.6 (a) | `μ_p/𝔽_p`; `α_p × E`; char. 0 | `Q = 0`; `Q = E`, `D(k̄) = E(k̄)`; `D` smooth, `q = id` | holds | none |
| §3.6 (b) | `μ_p → Spec 𝔽_p`; `pr₁ : E×E → E`; the composite | `r = 0`, `rf = 0 = p·1`, not `1`; `r ∘ pr₁` kills `{0}×E`; `q_A f (m·1_D) = q_A f e q_D = φ q_D`, `rf = e s φ q_D = n′ e q_D = n′m·1_D` | `n = n′m ≠ 0`; finiteness needed | none |
| §3.7 / §3.9 (a) | `dim X = 0`; `dim X = 1`; `E₁×{0} ⊂ E₁×E₂` | `D ≅ Spec k` (its points are `Pic⁰_x(T) = 0`), `C = ℙ¹`, `g = id`; `g` an isomorphism; `u^* : k² → k`, `g` a projection, not finite | holds; injectivity on `H¹` is what gives finiteness | C01 |
| §3.8 (a) / §3.9 (b) | `A = 0`; `A = E₀` | `C = ℙ¹`, `n = 1`; `g₀` an isomorphism, `n = 1`; `g f = s ∘ ret ∘ ev ∘ g₀ = s g₀ = n` | holds | none |
| §3.8 (b) | `Spec k`; Enriques, char. ≠ 2 | `A = 0`; `Pic⁰ = 0`, `Pic^τ = ℤ/2`, `2K_Y = 0` in the image, `K_Y` not | `n = 2` needed | none |
| §3.8 (c) / §3.9 (c) | torsion `L`, `mL = ev_P(d)` | `ret(u′^*L) = e` with `m·e = g₀(d)` (evaluation injective); `f(u′^*L) = ev_P(r(m e)) = ev_P(n₁d) = n₁mL` | `n = n₁m` | none |
| §3.9, finite field | jets at `x` in `ℙ^N`, `dim X = m` | `#H⁰(Z, O_Z) = q^(N+1)`; vanishing at `x`: `q^N`; differential zero on `T_xX`: `q^(N−m)`; `#T = q^N − q^(N−m) > 0` for `m ≥ 1`; positive density gives a form in every large degree | sections exist; degree depends on `X` (Poonen, Theorem 3.1) | none |
| Unit §2.13 (i), (ii) | split and non-split nodal cubic; `V ⊇ k` a DVR | `G⁰` a torus of dimension 1, not proper; `X_V` regular, `Pic X_V → Pic X_K` onto, the `V`-point lies in the open and closed `G⁰` | smoothness needed; criterion holds | none |
| Unit §4.10 (i) | `{Y^p = tX^p}`, `t ∉ k^p` | reduced over `k`; over `k^perf` it is `(Y − t^(1/p)X)^p = 0`, index `p`; `n = 1` gives `Spec k[X^p]` | `n` read over `k^perf` | none |
| Unit §3.15 (a) | `d = 0`; step `X ⊃ Y`, `d ≥ 2` | `H¹(Spec F, O) = 0`; `H¹(X, L^(−n)) = 0` gives `H⁰(O_Y) = F` and `H¹(O_X) ↪ H¹(O_Y)`; `Hⁱ(Y, L^(−a))` between `Hⁱ(X, L^(−a))` and `H^(i+1)(X, L^(−a−n))`, zero for `i + 1 < d` | induction closes | none |
| Unit §4.26 (p), (q) | `ℙ¹`, `n = 2`; `ℙ¹` with first-order point | `dim V = 2`, member `x + y`, smooth for `y ≠ x`; `(q−1)/q² · (1 − 1/q) = (q−1)²/q³` | agrees with Poonen, Theorems 1.1 and 1.2 | none |

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | JacobianChallenge §§A.1, A.3, E.2 | yes | yes | Picard group; degree and its invariance under extension; projectivity |
| §1.1 | SchemeAndStackFoundations §2.6 | yes | yes | quasi-coherent cohomology |
| §1.2 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | `sectionPicardSplit` |
| §1.2 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4 | yes, at its open head | yes | packages and projective morphisms; uniqueness (a) and existence (b); `0`-families and `Dual(D, L)` |
| §2.3 | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2 | yes | yes | disjoint union of open quasi-projective subschemes, commutes with field extension; constants |
| §2.3 | AlgebraicModuliForArithmeticGeometry §7.6.1a | yes | yes | |
| §2.3 | ComplexComparisonPartII §C3.2f.1 | yes | yes | membership at geometric points |
| §2.3 | GroupSchemesOverABase §4.6 | yes | yes | `G⁰` open, quasi-compact, geometrically irreducible, commutes with field extension |
| §2.3 | SchemeAndStackFoundations §§0.11, 2.6 | yes | yes | `field_extension_descent`; flat base change |
| §§2.3, 2.5, 3.8 | AlgebraicModuliForArithmeticGeometryPartII Layer 2 (§2.13) | the unit; 2.12 is the last section there and 2.13 is free | yes | C01 |
| §2.4 | SchemeAndStackFoundations §§2.3, 2.11 | yes | yes | `exact_sequence` and `equivSheafH` (torsor classes against `Sheaf.H`); `hilbert90` with its Zariski clause |
| §2.4 | JacobianChallenge §A.1 | yes | yes | |
| §2.5 | JacobianChallenge §§A.3, D.4, D.5, D.6, D.7, E.7 | yes | yes | D.6 asks a rational point, which is given |
| §3.6 | GroupSchemesOverABase §§4.1, 4.5, 4.6, 4.9 | yes | yes | quotient of finite type satisfying the quotient predicates; `smooth_of_charZero`; `exists_flat_closedImmersion_factorization` for every quasi-compact homomorphism |
| §3.6 | JacobianChallenge §§E.2, E.7 | yes | yes | |
| §3.6 | ModularCurves §0.2 | yes | yes | finite locally free commutative of rank `N` is killed by `N` |
| §3.6 | SchemeAndStackFoundations §1.17 | yes | yes | categorical quotients |
| §3.6 | AbelianSchemesAndArithmeticModuli §§A3.1, A6.3, A6.5 | yes | yes | image an abelian subvariety, faithfully flat onto it; complement up to isogeny |
| §3.6 | GroupSchemesOverABase Layer 4 (§4.10) | the unit; 4.9 is the last section and 4.10 is free | yes | C01, N01 |
| §§3.7, 3.9 | SchemeAndStackFoundations §0.11 | yes | yes | `unramified_criteria`; descent of finiteness |
| §§3.7, 3.9 | NeronModelsAndSemistableAbelianVarieties Layer 3 (§3.15) | the unit; 3.14 is the last section and 3.15 is free | yes | C01 |
| §3.8 | AlgebraicModuliForArithmeticGeometryPartII §2.5 | yes | yes | `Pic^τ` of finite type, numerically trivial classes; the `μ₂` Enriques example is there |
| §3.8 | GroupSchemesOverABase §4.8 | yes | yes | étale component group, kernel `G⁰` |
| §§3.8, 3.9 | JacobianChallenge §§E.3, E.4 | yes | yes | dual with Poincaré bundle; biduality |
| §3.9 | SchemeAndStackFoundations Layer 4 (§4.26) | the unit; 4.25 is the last section and 4.26 is free | yes | C01, N01 |
| unit §2.13 | AlgebraicModuliForArithmeticGeometry §7.6.1a; GroupSchemesOverABase §4.6; FunctorOfPoints §6.2; PurityForFlatCohomology §7.4; SchemeAndStackFoundations §§0.11, 3.4, 4.13 | yes | yes | discrete valuation rings suffice; regular local rings factorial; `picard_excision_sequence` |
| unit §4.10 | SchemeAndStackFoundations §§0.23, 0.29, 4.12; JacobianChallenge §E.2; AbelianSchemesAndArithmeticModuli §A3.1; AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | `isUniversalHomeomorphism_relativeFrobenius` is in §0.29; `surjectiveHom_flat`; `amplePowersAndFixedTwists` |
| unit §3.15 | SchemeAndStackFoundations §§0.11, 2.3, 2.6, 2.11, 2.20, 4.26; AlgebraicModuliForArithmeticGeometry §§7.3, 7.6.1a; AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.13; GroupSchemesOverABase §4.6 | yes (4.26 and 2.13: the units) | yes | `ample_serre_vanishing`, `cm_serre_duality`, `picard_infinitesimal_lifting` |
| unit §4.26 | SchemeAndStackFoundations §4.13 | yes | yes | `bertini_smoothness` |

The dependency check: `depcheck: 116 roadmaps, 524 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:`
line. The section check: `sections: 0 finding(s)`, DivisorClassesOnSurfacesOverFiniteFields read at the
head of the open pull request that adds it; no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

## Verified sound

- **Principles.** Every statement is over an arbitrary field (§3.9 for finite fields too); nothing is
  re-planned; suppliers are on main or earlier in the merge order; no algorithm, no sorry'd data, no
  `set_option`, no machine path, no gap wording, no record line on a unit. `metadata.toml` has
  `topic = "math.AG"` and `core = true`.
- **Elaboration.** `Suggested.lean` elaborates from the content checkout with ten `declaration uses
  'sorry'` warnings and no other message. The twelve definitions have real bodies; the file has no
  `variable` block, and the elaborated types of the 22 declarations agree with the README statements.
  The group on `D ⟶ D` in `𝟙 D ^ n` is Mathlib's `Hom.group` of the group object, so the power is
  `n·1_D`.
- **Padding.** All ten theorems were tried with `rfl`, `infer_instance`, `simp` and `trivial` on a copy:
  forty failures. None restates a definition, mirrors a Check or treats a boundary case.
- **Headlines.** Representability (`exists_represents`); tangent space with naturality
  (`exists_lieEquiv_cohomology_one`, `exists_lieEquiv_cohomology_one_natural`); abelian quotient and
  splitting (`exists_abelianQuotient`, `exists_comp_eq_zpow_of_isFinite`); Jacobian retracts
  (`exists_jacobianRetract`): all stated, with `exists_picVar`, `exists_pointedCurve_finite`,
  `exists_picProjector` and `exists_zpow_eq_of_eulerDegree_eq_zero`.
- **Names.** The 22 backticked names the README gives as its own are declared. Opened at the pins: Tau
  Ceti `AlgebraicGeometry.Scheme.Hom.cohomologyPullback` (AlgebraicGeometry/Cohomology/Pullback.lean),
  `Scheme.Modules.cohomologyMap` (Cohomology/LongExactSequence.lean), `InvertibleSheaf.pullbackTrivialIso`
  (LineBundle/Functoriality.lean), `IsProjective` (Morphisms/Projective.lean),
  `LineBundleClass.eulerDegree` (LineBundle/Degree.lean), `AbelianVariety` and `toOver`,
  `AbelianVariety.TangentSpace`, `finrank_tangentSpace_eq_dim`, `geometricallyConnected_of_section`
  (Geometrically/Connected.lean), `Smooth.geometricallyIntegral_of_section`, `rigidifiedPicardFunctor`,
  `picardScheme`, `IsRegular.of_smooth`; Mathlib `isCommMonObj_of_isProper_of_geometricallyIntegral`,
  `IsFinite.of_isProper_of_locallyQuasiFinite`, `GeometricallyConnected.connectedSpace`,
  `smooth_of_grpObj`, `UniversallyClosed.of_comp_surjective`.
- **Supplier units.** Each stands at the end of its layer under the next free id, which no sentence of
  its supplier mentions, in the form of the layer's last unit. The declaration of §4.10 (ii), appended to
  the supplier's `Suggested.lean` with its import, elaborates: 26 `sorry` warnings against 25, no other
  message.
- **Sources at their locators (all nine sections).** KLE05: Theorem 5.4 (p. 37, line 1788: projective for
  `X` projective, geometrically integral and geometrically normal), Remark 5.6 and Exercise 5.7 (p. 39),
  Definition 5.9 (p. 41, chains with geometric end points; the README says its form is the one-step
  one), Proposition 5.10 (pp. 41–42), Theorem 5.11 with (5.11.1), (5.11.2) (pp. 42–43). BRI16: Lemma
  2.9.1 and Proposition 2.9.2 (p. 26), Theorem 5.2.2 (p. 44; the proper case is lines 2076–2086 of its
  proof). POO04: Theorems 1.1, 1.2 (p. 2), Lemmas 2.2, 2.4, 2.6 (pp. 4–6), Theorem 3.1 (p. 9), Remark 2
  after Theorem 3.7 (p. 11). MILJV: Theorem 10.1 (p. 198, infinite field). OAI26TCD: Lemma 13.1 (p. 62),
  Proposition 13.2 (pp. 62–63), and the differences the README lists against its proof. OAI26lib,
  PicardSchemes/ProjectSpec.lean: PicVar, JacobianRetract and PicProjector have the hypotheses and
  quantifier order of §3.8 (b), (a), (c).
- **Duplication.** JacobianChallengePartII §1.1 proves properness of `Pic⁰` for curve families only, and
  its §4.1 compares chains of families with the identity component, not one family;
  GeometricSatakeAndFusion §4.9 has the Frobenius image over an algebraically closed field;
  NeronModelsAndSemistableAbelianVarieties §3.10 is the unpointed isogeny factor; no roadmap states a
  Bertini theorem through a rational point or Poonen's theorem with Taylor conditions; the section E.8
  that DivisorClassesOnSurfacesOverFiniteFields adds to JacobianChallenge is a closed immersion over an
  infinite field, which the Scope distinguishes from the retract here. Ownership was checked against the
  open pull requests by object.
- Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencils (open), JacobianChallenge, JacobianChallengePartII, AbelianSchemesAndArithmeticModuli (main); nothing shared: the dual and the Jacobian are JacobianChallenge's and cited, `Dual(D, L)` is DivisorClassesOnSurfacesOverFiniteFields §10.4's and compared in §1.2 (d).
- Downstream use: the Jacobian retract (§3.8 (a), which the filed text of DivisorClassesOnSurfacesOverFiniteFieldsPartIII uses, and §3.9 (b)), 7 clauses: abelian variety → Tau Ceti `AbelianVariety`; pointed curve → `IsProjective`, `Smooth`, `GeometricallyConnected`, `topologicalKrullDim`; `n ≠ 0` → `ℤ`; `A(i)` → `pointOver` (§1.1); `Pic C′` → `LineBundleClass` of the pullback; equivariance → `transport`, `baseChangeEndo` (§1.1); `g ∘ f = n` → the group of points. Stated as `exists_jacobianRetract`; it elaborates with no hypothesis beyond the README's.
- Downstream use: representability (§2.3), 5 clauses: `X` → `IsProjective`, `Smooth`, `GeometricallyConnected`; `x` → a morphism from the unit; `D` → `GrpObj`, `IsCommMonObj`; `P` → `LineBundleClass (X ⊗ D).left`; represents → `Represents` (§1.2). Stated as `exists_represents`.
- Filed text: 9 sections compared, with the scope, status, convention and end-goal paragraphs and Additions 1–3; departures: none. The route of §3.6 (b) takes its quotient from GroupSchemesOverABase §§4.1 and 4.9 where the filed route named ModularCurves §0.10, which proves representability for affine `G` only and so does not cover the proper `D`; no statement changes. Addition 3 (c) of the filed text (board issue 41544) is §3.8 (a), stated here with the reason in Scope.

Source independence: 12 passages compared with 6 sources, none shared (the longest common runs are formulas and the hypotheses of Poonen's Theorem 1.2); largest share KLE05, 9 of 26 locators in the README and its units; contents compared with KLE05 §5: independent (its order 5.4, 5.9, 5.10, 5.11 against §§1.1, 1.2, 2.3, 2.4, which use 5.11, 5.9, 5.4, 5.11, and Layer 3 has no counterpart there).

Research link: the Jacobian retract and the Picard functor of a pointed variety are inputs of the finiteness of `Ш` for abelian varieties over global function fields (OpenAI 2026, Proposition 13.2, and its formal library); they rest on Kleiman 2005, Brion 2017, Milne 1986 and Poonen 2004. From the README's provenance section and the sources read.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI collection) meets the published-mathematics test for the representing predicate and the point-level retracts, which only that library states. Field: algebraic geometry. Refereed background read: Kleiman, AMS 2005; Milne, Springer 1986; Poonen, Ann. of Math. 160 (2004); Brion, arXiv copy. Venues from the texts and the manifest. No author matches the pull request's.

## Not verifiable

- GAB01: paywalled, recorded as uncertified; cited only through Poonen's report of it, which I read.
- OAI26lib: only PicardSchemes/ProjectSpec.lean is at hand. The statuses of the provenance section for
  the other files ("no class argument", closed terms, instance arguments) are carried from the filed
  text and were not checked against the files.
- The volume and year of BRI16 (94, 2017): the copy read names the series only; the venues of KLE05,
  POO04 and MILJV were read from the texts and the manifest, not from the publishers' pages.

## Source issues

- **Gap** in BRI16 at Lemma 2.9.1 (2), p. 26: the source says the integer is chosen from the nilpotent functions over `k`, and compatibility with field extension then gives geometric reducedness; it should be chosen from the nilpotents over the perfect closure (`Y^(p²) = tX^(p²)`, `t ∉ k^p`, is reduced and its first Frobenius image is not geometrically reduced); affects the proof.

## For the human reviewers

- Licence: the manifest records the two OpenAI sources (a public code repository under Apache 2.0, not refereed) with licence class `author-page`, and MILJV, read from its author's own page, with `open-repository`.
- Reuse: §3.8 (a)–(c) and the theorems `exists_jacobianRetract`, `exists_picVar`, `exists_picProjector` have the hypotheses and quantifier order of the classes JacobianRetract, PicVar, PicProjector of github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/PicardSchemes/ProjectSpec.lean; names and carriers differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d786a40ecc0c2209361e30ba82cc5399b6c6f183", "job": "REV-PKG-DivisorClassesOnSurfacesOverFiniteFieldsPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
