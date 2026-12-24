# DESIGN-DivisorClassesOnSurfacesOverFiniteFieldsPartII: design report

Design of `DivisorClassesOnSurfacesOverFiniteFieldsPartII` (Part II of DivisorClassesOnSurfacesOverFiniteFields),
written against content main `5006ff29e`, Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti
`f98bd9c3c208db35fc8f57a4d28b8c152fb83008` (the pins of `lake-manifest.json`), the open-roadmap index of
2026-12-24T03:17:37Z, and Part I at its open pull request head (#8015 at 6ef3960).

Deliverables: `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/design/README.md`,
`packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/design/plan.json`, the updated
`packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/sources.toml` and this report.
Validator: `design of DivisorClassesOnSurfacesOverFiniteFieldsPartII: 3 layers, 9 targets, 33 tests, 4 gaps
(4 for suppliers)`, `validate_plan` → `[]`.

## What the design covers

Section ids are `k.n` with `n` the number of the section of the filed text (§1.1 = filed §1, §1.2 = filed §2,
§2.3–2.5 = filed §§3–5, §3.6–3.8 = filed §§6–8), so "Part II §8 (a)", the only citation Part III makes, is
§3.8 (a). One section is added, §3.9 (the every-field forms). Filed §9 (a comparison, no statement) is the
paragraph on the manuscript in the README's section on provenance.

- **Layer 1.** §1.1: points, transport `G(σ)`, the action of `σ` on `Pic X′`, good group schemes and abelian
  varieties, `Lie(G)` as the `k[ε]`-points over the origin, and the carriers (`LineBundleClass`,
  `Scheme.Modules.Cohomology`, `LineBundleClass.eulerDegree`), with the comparison paragraph on the formal
  library's own objects (filed §1 (b)–(c)). §1.2: families, algebraic triviality by one family, neutral,
  based, primitive, `Pic⁰_x(T)`, the representing predicate and duality (filed §2 (a)–(b)); the formal
  consequences (i)–(vii) (filed §2 (c)); and the comparison (d) with Part I §10.4 (filed §2, Comparison).
- **Layer 2.** §2.3 representability (filed §3), on Tau Ceti's `picardScheme`; §2.4 `Lie(D) ≅ H¹(X, O_X)`
  (filed §4); §2.5 degree-zero classes of a pointed curve (filed §5), with an added (c′).
- **Layer 3.** §3.6 abelian quotients and splitting (filed §6); §3.7 finite pointed curve sections (filed
  §7); §3.8 Jacobian retracts, torsion and projectors (filed §8 (a)–(c)); §3.9 the statements of §§3.7,
  3.8 (a), 3.8 (c) over every field (triage G1).
- **Four sections added to suppliers on main** (plan gaps; Exact supplier contracts in the README, unit
  text in `plan.json`): AlgebraicModuliForArithmeticGeometryPartII Layer 2 (filed Addition 1: properness
  of `Pic⁰` for smooth proper `X`, algebraic triviality by one family); GroupSchemesOverABase Layer 4 (filed
  Addition 2: Frobenius images, abelian quotients and projectivity of proper group schemes);
  NeronModelsAndSemistableAbelianVarieties Layer 3 (filed Addition 3 (a), (b), plus every-field clauses
  (a′), (b′)); SchemeAndStackFoundations Layer 4 (filed Addition 3 (p), plus Poonen's Bertini theorem with
  Taylor conditions (q) and its pointed finite-field form (p′)).
- **Not planned here**: filed Addition 3 (c) as an addition to NeronModelsAndSemistableAbelianVarieties (its
  statement is §3.8 (a), which the filed route of §8 (a) itself says); the triage's G2 (geometrically normal
  `X`), see "Proposed extensions".

## Inputs read

- The whole filed text (board issue #41544) and `target.md` with its triage report.
- Part I at #8015 (6ef3960): Conventions, Layer 10 (§§10.1–10.8), Downstream consumers, Scope, contracts; and
  JacobianChallenge at #8015 (Layers A, D, E, with the added §E.8).
- Suppliers on main, section by section: AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2, 2.5 (Layer 2
  ends at §2.12); AlgebraicModuliForArithmeticGeometry §§1.4, 7.3, 7.6.1, 7.6.1a; ComplexComparisonPartII
  §§C3.2e, C3.2f.1, C3.2f.2; GroupSchemesOverABase Layer 4 whole (§§4.1–4.9); GeometricSatakeAndFusion
  §4.9; AbelianSchemesAndArithmeticModuli §§A3.1, A6.3, A6.5, A6.30; SchemeAndStackFoundations §§0.11, 0.23,
  0.29, 2.3, 2.6, 2.11, 2.20, 3.4, 4.6, 4.12, 4.13 (Layer 4 ends at §4.25); NeronModelsAndSemistableAbelianVarieties
  §3.10 (Layer 3 ends at §3.14); ModularCurves §§0.2, 0.10; FunctorOfPoints §6.2; PurityForFlatCohomology §7.4;
  JacobianChallengePartII §4.1; ReductiveGroups Layer 5; LefschetzPencilsAndVanishingCycles §3.10 (Poonen cited,
  not derived).
- SchemeAndStackFoundations §4.27 at #7915 (TwistedBundlesAndHermitianPencilsPartII's addition) and
  ResolutionInPositiveCharacteristic §9.4 at #7690.
- At the Tau Ceti pin: `LineBundleClass` (LineBundle/Class.lean:50), `rigidifiedPicardFunctor`
  (PicardFunctor/Rigidified.lean:70), `HasPicardScheme`/`picardScheme` (PicardFunctor/Scheme.lean:76, 82),
  `relativePicardDegreeZeroSubfunctor` (PicZero/Basic.lean:321), `AbelianVariety` (AbelianVariety/Basic.lean:78),
  `AbelianVariety.TangentSpace` (TangentSpace.lean:89) and `finrank_tangentSpace_eq_dim` (:198),
  `Scheme.Modules.Cohomology` (Cohomology/Basic.lean:73), `LineBundleClass.eulerDegree` (LineBundle/Degree.lean:160),
  `TauCeti.geometricallyConnected_of_section` (Geometrically/Connected.lean:130),
  `Smooth.geometricallyIntegral_of_section` (Morphisms/Smooth/GeometricallyIntegral.lean:63),
  `IsRegular.of_smooth`. At the Mathlib pin: `smooth_of_grpObj` (Group/Smooth.lean:63, needs
  `GeometricallyReduced`), `UniversallyClosed.of_comp_surjective` (Morphisms/UniversallyClosed.lean:77),
  `IsFinite.of_isProper_of_locallyQuasiFinite` (ZariskisMainTheorem.lean:373),
  `GeometricallyConnected.connectedSpace` (Geometrically/Connected.lean:91), `CommGrpObj`
  (Monoidal/Cartesian/CommGrp_.lean:32), `CategoryTheory.yoneda`.
- Two roadmaps in the area as models: JacobianChallengePartII and AlgebraicModuliForArithmeticGeometryPartII,
  besides Part I.

## Ownership and overlaps

- **By object, over main and all 480 open heads** (`roadmaps grep`): "Picard variet", "proper … group scheme …
  projective", "algebraically trivial", "Pic⁰ … proper", "Jacobian retract", "hypersurface section … through",
  Poonen/Bertini over finite fields. No roadmap owns the representing predicate for a pointed variety,
  representability of `Pic⁰` of a smooth projective variety, the abelian quotient of a proper group scheme
  over an arbitrary field, pointed Bertini, Poonen's theorem (LefschetzPencilsAndVanishingCycles §3.10 cites
  it without deriving it) or the point-level retracts. JacobianChallengePartII line 146 has properness of
  `Pic⁰` for relative curves only. Each owned statement rests on owned general theorems, cited by section.
- **Abelian varieties in Jacobians**: NeronModelsAndSemistableAbelianVarieties §3.10 (`JacobianIsogenyFactor`,
  main) and the JacobianChallenge §E.8 that Part I adds (#8015) own the isogeny and closed-immersion forms.
  This roadmap uses neither; §3.8 (a) is the point-level retract (finite homomorphism + splitting), and it is
  named by title only in Scope.
- **Cited supplier ids at every open head** (script `scratch/idcheck.py`, heading of each cited id compared with
  main): AMAG-II (#3027), AMAG (#3027, #7685, #7915), CC-II (#3027), GSB (#7673), GSF (#4629), ASAM (#5447,
  #6719, #7682), NM (#6719), MC (#5447), PFC (#7897, #8224), ReductiveGroups (#2450, #3027, #4629, #5447,
  #6682, #7831), SSF (15 heads), JC (#8015): no cited id dropped, renamed or renumbered.
- **Ids the additions would take**: AMAG-II §2.13 and NM §3.15 are free at every head. GSB §4.10 is also taken
  by #7673 (TwistedBundlesAndHermitianPencils: multiplication by an invertible integer on a connected
  commutative group scheme); SSF §4.26 is also taken by #7690, #7915 and #8268. The design names layers only;
  the package assigns ids and the second to merge renumbers.
- `roadmaps overlaps DivisorClassesOnSurfacesOverFiniteFields` (Part I): no PR changes it, no cited id dropped,
  no id only an open revision defines; its own SSF §2.26 is shared with six PRs (Part I's matter).
  `scratch/overlaps.md` was not provided for this name (a design-stage name has no overlaps run).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `Lie(G)` with `a` acting by `ε ↦ aε` | `𝔾_m`; `μ_p`, char p; `Spec k` | `Lie(𝔾_m) = {1+bε}`, product `1+(b+b′)ε`, `a·b = ab`; `(1+bε)^p = 1+pbε = 1` so `Lie(μ_p) = k` while `μ_p(k̄) = 1`; `Lie(Spec k) = 0` | holds; points-based variant gives 0 on `μ_p` | Checks added (μ_p as non-example; a = 2 only in char ≠ 2) |
| 1.1 action of `σ` on `Pic X′` vs transport | `E` elliptic, `P = (x₀, y₀)` | `φ = id × Spec σ` acts on `K[x,y]` by `g ↦ g^σ`; `φ^*(x − x₀) = x − σx₀`, so `φ^*O([P]) = O([σP])`; `E(σ)(P)` has coordinates `(σx₀, σy₀)` | same direction; evaluation equivariant | Check pins the convention |
| 1.2 based | `X = ℙ¹`, `T = ℙ¹`, `pr₂^*O(1)` | fibres `O`, neutral; restriction to `{x} × T` is `O(1) ≠ 0` | not based, not representable without basedness | negative Check |
| 1.2 neutral | `X = ℙ¹`, `pr₁^*O(1)` | based (restriction to `{x}×T` trivial); fibre degree 1, a connecting family keeps degree 0 | not neutral; without it functor = `∐_ℤ Spec k` | negative Check |
| 1.2 primitive | `E`, `P = O(Δ − {O}×E − E×{O})`, origin `O′ ≠ O` | based: on `{O}×E`, `[O] − 0 − [O] = 0`; on `E×{O′}`: `[O′] − [O] − 0 ≠ 0`; primitivity at `(O′,O′)` forces the restriction of `P` to `X × {O′}` to equal twice itself | fails for the moved origin | Check added |
| 1.2 subgroup of algebraically trivial classes | product family over `T × T′` | `T`, `T′` connected with rational points ⇒ geometrically connected (`geometricallyConnected_of_section`); product connected by Mathlib's instance | holds over any field, not only algebraically closed | route uses it in the API |
| 1.2 (c) (i)–(vii) | `X = Spec k`; `ℙ¹`; elliptic `E` | `Pic⁰_x(T) = 0` for `Spec k` (based ⇒ 0); `D = Spec k` for `ℙ¹`; for `E` over `K = K̄` image = degree-0 classes | consistent; (vi) uses `Pic(Spec K) = 0` | none |
| 1.2 (d) comparison with Part I §10.4 | Part I's algebraic triviality: connected, separated, quasi-compact, locally finite type | quasi-compact + locally finite type = finite type, so a connected variety; `Dual(D,L)` = neutral + based + universal + primitive | identical | route cites Part I §10.2 (a) for every package |
| 2.3 representability, `D` projective geometrically connected, smoothness not claimed | `Spec k`; `ℙ¹`; elliptic; Enriques char 2 with `Pic^τ = μ₂` | `G(ℙ¹) = ∐_ℤ Spec k`, `D = Spec k`; `D(E) ≅ E`; Enriques: `D = Pic⁰ = μ₂` (connected), finite, projective, `k[t]/(t−1)²` non-reduced | holds; "abelian variety" would be false | Check added for non-smooth `D` |
| 2.3 route: `H⁰(X,O_X) = k` | X smooth proper geometrically connected | `B ⊗ k̄` reduced, connected spectrum, finite ⇒ `k̄`; so `B = k` | holds (needs geometric reducedness, given by smoothness) | none |
| 2.4 `Lie(D) ≅ H¹(X, O_X)`, any variety | `Spec k`; `E`; `E₁ × E₂`; Enriques char 2 | `0 = 0`; `1 = 1`; `h¹ = 2` (Künneth) `= dim Lie(E₁ × E₂)`; `Lie(μ₂) = k` | consistent | Checks |
| 2.4 k-linearity | `a ∈ k`, `1 + εb` | `ε ↦ aε` sends `1 + εb` to `1 + εab`, i.e. `b ↦ ab` on `H¹` | linear (not `a⁻¹`) | none |
| 2.5 (a) image = degree 0 | `ℙ¹`; `E` | `ℙ¹`: image `{0}` ⊂ `ℤ`; `E`: `z ↦ O([z] − [x])` has degree 0, onto degree 0 | holds | none |
| 2.5 (b) left inverse | `E`, `L = O([z])` | `L − deg(L)[x′] = O([z] − [x])` ↦ `z`; `g(ev(z)) = z` | holds; equivariant | none |
| 2.5 (c) divisibility, `n ≠ 0` in `k` | supersingular `E`, `n = p` | `[p]` finite surjective (JC §E.7), `E[p](k̄) = 0`, yet every `k̄`-point is `p·`(point) | conclusion holds for `n = p` too | (c′) added: every nonzero integer |
| 3.6 (a) | `μ_p`/𝔽_p; `α_p × E`; char 0 | `μ_p → Spec 𝔽_p` finite flat surjective universally injective; `Fⁿ` image of `α_p × E` is `E^(p)`; char 0: `D` smooth (`smooth_of_charZero`), `q = id` | holds | Checks |
| 3.6 (b) | `D = A = Spec k`; projection `E × E → E` (not finite) | `n = 1`; `r ∘ pr₁` kills `{0} × E`, cannot be `n·1` | finiteness needed | negative Check |
| 3.6 (b) route arithmetic | `r = e ∘ s ∘ q_A ∘ m` | `q_A ∘ f ∘ m = q_A ∘ f ∘ e ∘ q_D = φ ∘ q_D`; `r ∘ f = e ∘ s ∘ φ ∘ q_D = e ∘ n′ ∘ q_D = n′m` | `n = n′m ≠ 0` | none |
| 3.7 finite `g` | `dim X = 0, 1`; `E₁ × {0} ⊂ E₁ × E₂` | dim 0: `C = ℙ¹`, `D = E = Spec k`; dim 1: `C = X`, `g` iso; `u^*: k² → k` not injective, `g` = projection `E₁^∨ × E₂^∨ → E₁^∨`, positive-dimensional kernel | injectivity on `H¹` is what gives finiteness | negative Check |
| 3.7 route: tangent map injective ⇒ unramified at 0 | `k`-rational origin | `Ω_{D/E} ⊗ κ(0)` is dual to `ker(T₀D → T₀E) = 0` | unramified at 0, then by translation over `k̄`, quasi-finite; proper ⇒ finite | none |
| 3.8 (a) | `A = 0`; `A = E` | `C = ℙ¹`, `f = g = 0`, `n = 1`; for `E`: `B = E^∨` of dim 1, `C = B`, `g₀` the iso of §1.2 (c)(iv), `n = 1` | holds | Check rewritten to avoid a sign convention for `E ≅ E^∨` |
| 3.8 (b) | `X = Spec k`; Enriques, char ≠ 2 | `A = 0`, `Pic X′ = 0`; Enriques: `Pic⁰ = 0`, `Pic^τ = ℤ/2`, `K_Y` torsion not in image `{0}`, `2K_Y = 0` | `n = 1` fails, `n = 2` works | negative Check |
| 3.8 (c) route | torsion `L`, `mL = ev(d)` | `u′^*(mL) = ev_E(g₀ d)`, `ret_C` of it `= g₀ d`, `r(g₀ d) = n₁d`, so `f(u′^*L) = m·ev(r(ret(u′^*L))) = n₁m L` | holds with `n = n₁m` | none |
| 3.9 every field | `A = 0` over `𝔽_q`; anti-Bertini | `C = ℙ¹`, `n = 1`; POO04 Thm 3.1: for each `d` a smooth `X` with all sections of degree ≤ d singular | uniform degree impossible; per-step degrees needed | Check; the uniform `n₀` clause kept for infinite `k` only |
| AMAG-II addition (i) | nodal cubic (proper, `H⁰ = k`, not smooth) | `Pic⁰ = 𝔾_m` (AMAG-II §2.1 Check), not proper | smoothness (or normality) needed | Check |
| AMAG-II addition (ii) | `E`, family `O(Δ − {O}×E)` | on `E × {t}`: `[t] − [O]`; at `t = O`: `O` | one family connects | Check |
| GSB addition (i) | `μ_p` (n = 1), `𝔾_a`, `α_p × E` | `Q = 1`; `Q = 𝔾_a^(p)`; `Q = E^(p)` | reduced images | Checks |
| GSB addition (i) route: perfect `K`, image `≅ A_K/{a^(pⁿ) = 0}` | `A_K` with nilradical index `e`, `pⁿ ≥ e` | kernel of `a ↦ a^(pⁿ)` is the nilradical, so image ≅ `(A_K)_red` | reduced | none |
| SSF addition (p) | `X = ℙ¹`, `n = 2` | `V = l₀·H⁰(O(1))`, dim 2 = dim of quadrics through `x`; general member `x + y`, `y ≠ x` | smooth dim 0 through `x` | Check |
| SSF addition (q), (p′) | `Z = ∅`, `T = {0}`; first-order nbhd of `x` in `ℙ^N` | (q) gives `ζ_U(m+1)⁻¹` (POO04 Thm 1.1); `#H⁰(Z) = q^(N+1)`, `#T = q^N − q^(N−dim X) > 0` for `dim X ≥ 1` | positive density ⇒ sections in all large degrees | Checks |
| NM addition (a) induction | `d = 0, 1, 2` | `d = 2`: `0 → L^(−n) → O_X → O_Y → 0`, `H¹(L^(−n)) = 0` for `n ≥ m₀`, so `H⁰` onto (Y geometrically connected) and `H¹` injective; `N(m₀)` for `Y` from `H^i(X,L^(−a))` and `H^(i+1)(X,L^(−a−n))`, `i+1 < d` | holds, `n₀ = max(2, m₀)` | none |
| NM addition (b′) | `E₁ × {0} ⊂ E₁ × E₂` | projection, not finite, as `u^*` not injective | (b) needs the injectivity of (a) | Check |
| §1.2 (c)(v) field extension | `X = Spec k`, `K/k` | `D_K = Spec K` represents `(Spec K, x_K)` | holds | none |

Context (item 2): every statement names its standing hypotheses in its own sentence (§1.2's "Let `X` be a
variety over `k` with a rational point `x`", §2.5's curve hypotheses, §3.8's infinite `k` in (a) and (c));
no hypothesis is carried by a `variable` block, as there is no Lean file at this stage. Generality (item 3):
§2.4 holds for every variety (no properness), §1.2 for every variety, §3.6 for non-smooth groups, §3.8 (b) over
every field; the infinite-field hypothesis of §§3.7, 3.8 (a), (c) is removed in §3.9. Vacuity (item 6): every
quantified family (`T`, `B`, `K`, `σ`) is tied to the construction by the representing predicate or the base
change.

## Notions moved down from later roadmaps

None. Every supplier is on main or earlier in the merge order (Part I at 527, TwistedBundlesAndHermitianPencilsPartII
at 311, ResolutionInPositiveCharacteristic at 466).

## Proposed extensions

- **Properness of `Pic⁰` for proper geometrically normal `X` (Kleiman, KLE05 Theorem 5.4, p. 37, and Remark 5.6,
  p. 39; KLE05 lines 1788 and 1853).** The triage proposed it as G2, with §3 and §8 (b) for geometrically normal
  `X`. Its route (Kleiman's, KLE05 lines 1802–1820) needs that a nontrivial smooth connected commutative affine
  group over an algebraically closed field contains `𝔾_m` or `𝔾_a`. ReductiveGroups Layer 5 has the
  decomposition `G = G_u ⋊ T` and a central series of a unipotent group "with quotients subgroups of `𝔾_a`",
  which does not give a subgroup `𝔾_a` of a smooth connected unipotent group in that form; Kleiman cites Borel
  (10.2), (10.5), which I did not open. The filed statements (smooth projective) need only the smooth case. The
  general statement belongs to AlgebraicModuliForArithmeticGeometryPartII Layer 2, beside the section this
  roadmap adds there (NeronModelsAndSemistableAbelianVarietiesPartII §6.4 and EllipticSurfacesAndUniruledness
  §1.5 cite it as a fact), together with the affine-group fact in ReductiveGroups Layer 5. Not planned here.
- An alternative route to §2.5 (c) for `n` invertible: GroupSchemesOverABase §4.10 at #7673
  (`exists_comp_zsmul_id_eq`, `n`-divisibility of the `k`-points of a connected commutative group scheme over
  an algebraically closed field). Not used: it is defined only by that open revision, and the filed route
  through JacobianChallenge §§D.6, D.7, E.7 gives (c′) for every `n ≠ 0`.

## Gaps (planned as supplier additions)

| Slug | Supplier, layer | Needed by | Filed? |
|---|---|---|---|
| picard-variety-properness-one-family | AlgebraicModuliForArithmeticGeometryPartII, Layer 2 (after §2.12) | 2.3, 2.5, 3.7, 3.8 | filed Addition 1 (i), (ii) |
| frobenius-image-abelian-quotient | GroupSchemesOverABase, Layer 4 (after §4.9) | 3.6, 3.8 | filed Addition 2 (i), (ii) |
| pointed-curve-sections-finite-restriction | NeronModelsAndSemistableAbelianVarieties, Layer 3 (after §3.14) | 3.7, 3.8, 3.9 | filed Addition 3 (a), (b); (a′), (b′) added |
| pointed-bertini-finite-fields | SchemeAndStackFoundations, Layer 4 (after §4.25) | 3.7, 3.9 | filed Addition 3 (p); (q), (p′) added |

Each is stated in the supplier's generality (a field, not a global function field; any proper `X` with
`H⁰ = k` for Addition 1; any group scheme of finite type for Addition 2). Needs lines cite them in the title
form "`<Supplier> Layer N (its section on …, which this roadmap adds)`"; routes, Dependencies and contracts
name the supplier and layer. The homes are the filed ones. The triage suggested JacobianChallenge Layer E for
Addition 3 (a), (b); the filed home NeronModelsAndSemistableAbelianVarieties Layer 3 is kept, after
`JacobianIsogenyFactor` of §3.10, whose Bertini slicing it refines, because the filed text places it there.
The units do not cite this roadmap: Addition 3 (b′) takes the tangent space from AlgebraicModuliForArithmeticGeometry
§§7.3, 7.6.1a and SchemeAndStackFoundations §§2.3, 2.11, 4.6, not from §2.4, so no section-level cycle arises.

## Sources

All in `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/sources.toml`; `sources check` → 0 problems.

- **KLE05** (arXiv:math/0504020v1): Theorem 5.4 (line 1788, p. 37), Remark 5.6 (line 1853, p. 39), Exercise 5.7
  (line 1873, p. 39), Definition 5.9 (line 1977, p. 41), Proposition 5.10 (lines 1983–2001, pp. 41–42), Theorem
  5.11 and (5.11.1) (lines 2002–2031, p. 42). Printed page = marker.
- **BRI16** (arXiv:1509.03059v3): Lemma 2.9.1 (line 1227), Proposition 2.9.2 (line 1240), p. 26; Theorem 5.2.2
  and proof (lines 2069–2089, pp. 44–45).
- **POO04** (arXiv:math/0204002v1): Theorem 1.1 (line 56) and Theorem 1.2 (line 90), p. 2; Lemma 2.2 (line 154,
  p. 4); Lemmas 2.4 and 2.6 (lines 199, 232, pp. 5–6); Theorem 3.1 (line 474, p. 9); Remark 2 after Theorem 3.7
  (lines 573–575, p. 11). The density `μ` and `ζ_U` are defined at lines 33–39.
- **MILJV** (new key; author page jmilne.org/math/articles/1986c.pdf, OCR scan): Theorem 10.1 (line 1232) and
  its proof (to line 1282); the running head "199" at line 1238 puts the theorem on printed p. 198, the proof on
  pp. 198–200. Recorded with authors, title, year, DOI and a version note.
- **OAI26TCD**: §13.1 (line 3083), Lemma 13.1 (line 3084), Proposition 13.2 (line 3098) on p. 62, proof to
  p. 63 (running head line 3118).
- **OAI26lib**: cited by folder, file and class name only; the triage checked RepSpec, TanSpec, DegreeSpec,
  BertiniSpec, IsDual, ProjectSpec and Assembly/BirchSwinnertonDyer.lean (extraction line = file line + 4).
- **GAB01**: settled `uncertified`; cited by the locator POO04 gives (Corollary 1.6), in one Scope sentence.
- Nothing is requested; no `needs-references.toml` was written. No source could not be read.

Classical citations: the representing predicate and its consequences are formal (Yoneda) and the one-family
form of algebraic equivalence is cited to KLE05 Definition 5.9; representability and projectivity to KLE05
Theorem 5.4; the tangent space to KLE05 Theorem 5.11; abelian quotients to BRI16; curve sections to MILJV
Theorem 10.1; Poonen's theorem to POO04. Taken to be new with the formal library (no classical citation
found): §2.4 for a non-proper variety and an arbitrary representing group, §3.6 (b) for non-smooth groups,
the pointed Bertini clause (p), and the point-level forms of §3.8 (a)–(c) and §3.9.

## Dependency check, section check, citations

```
$ tauceti-roadmap … gate --candidate …/design/README.md --only DivisorClassesOnSurfacesOverFiniteFieldsPartII --order …/ORDER.txt --content …/content
candidate: DivisorClassesOnSurfacesOverFiniteFieldsPartII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFields (the intake inserts it when its design is accepted)
depcheck: 108 roadmaps, 499 edges, 0 problem(s)

$ tauceti-roadmap … gate --sections …/design/README.md --name DivisorClassesOnSurfacesOverFiniteFieldsPartII --content …/content
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields (#8015 at 6ef3960)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. `roadmaps resolve` on the README: no cross-roadmap citation and no Lean
name found nowhere; it did not check names outside TauCetiRoadmap, so every backticked Mathlib and Tau Ceti
name was grepped at the pins (all found; the other backticked identifiers are supplier-planned names such as
`sectionPicardSplit`, found in their READMEs). Local copies of the design lane's checks (`scratch/localchecks.py`
with the worker's interpreter): `validate_plan` [], manifest [], residue [], latex [], PR numbers [], private
paths [], layer ids [], target ids [], `depgraph.sign_problems` [].

## Merge order and open revisions

The design consumes Part I (#8015, merge order 527), so it goes right after it. Ids only an open revision
defines, all outside Needs lines: SchemeAndStackFoundations §4.27 (#7915, TwistedBundlesAndHermitianPencilsPartII,
order 311), cited as filed in the route of the NeronModelsAndSemistableAbelianVarieties addition and in the
SchemeAndStackFoundations contract (the same route also gives geometric connectedness from `H¹(X, L^(−n)) = 0`);
ResolutionInPositiveCharacteristic §9.4 (c) (#7690, order 466) in the provenance record; the JacobianChallenge
section on abelian varieties in Jacobians (#8015), named by title in Scope. The open-PR suppliers to name for
the maintainers: DivisorClassesOnSurfacesOverFiniteFields (#8015), TwistedBundlesAndHermitianPencilsPartII
(#7915), ResolutionInPositiveCharacteristic (#7690).

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope paragraph | Summary, Layer guide, Scope and ownership | reworded |
| Statuses (T1, "proved in the collection's Lean development") | Conventions (Routes) and the section on provenance | same; carried per section in provenance |
| Conventions (universe 0, variety, projective, roadmap abbreviations) | Conventions | reworded: one universe, the library's case being universe 0 |
| §1 (a) points, groups, good, abelian, `Lie` | §1.1 | reworded (on Tau Ceti carriers; Lie as `k[ε]`-points with the KLE05 comparison) |
| §1 (b), (c) the library's Pic, cohomology, degree | §1.1, comparison paragraph | reworded; no target asserts the identification, as filed |
| §1 (d) action of `σ` | §1.1 | same |
| §1 Check | §1.1 Checks | same |
| §2 (a), (b) | §1.2 (a), (b) | same |
| §2 (c) (i)–(vii) with route | §1.2 (c) | same |
| §2 Comparison with Part I §3(b) | §1.2 (d) | moved; Part I §3(b) is Part I §10.4 at #8015 (with §§10.1, 10.2) |
| §2 Check | §1.2 Checks | same |
| §3 | §2.3 | same; route as filed |
| §3 recorded Lean route and the three instance arguments | provenance section | moved; homes SSF §1.1, ASAM §A6.30 kept; "Part I §5(b)" is Part I §10.6; "ResolutionInPositiveCharacteristic §4(g)" is its §9.4 (c) at #7690; "§3" is Part I §10.6 |
| §3 Checks | §2.3 Checks | reworded (`G = ∐_ℤ Spec k`, `D = Spec k`) |
| Addition 1 (i), (ii) | AlgebraicModuliForArithmeticGeometryPartII Layer 2 addition | same; routes as filed |
| Addition 1 (iii) "cited, not added" | §2.3 route | cited: AlgebraicModuliForArithmeticGeometry §7.6.1a and ComplexComparisonPartII §C3.2f.1 |
| §4 | §2.4 | same |
| §5 (a), (b) | §2.5 (a), (b) | same |
| §5 (c) | §2.5 (c) | same; (c′) added beside it |
| §5 recorded Lean route | provenance section | moved |
| §6 (a), (b) | §3.6 (a), (b) | same |
| Addition 2 (i), (ii) | GroupSchemesOverABase Layer 4 addition | same |
| §6 recorded Lean route | provenance section | moved |
| §7 | §3.7 | same |
| Addition 3 (p) | SchemeAndStackFoundations Layer 4 addition, clause (p) | same |
| Addition 3 (a), (b) | NeronModelsAndSemistableAbelianVarieties Layer 3 addition, (a), (b) | same; "the addition to SSF §4.13 written in TwistedBundlesAndHermitianPencilsPartII §10" followed to SchemeAndStackFoundations §4.27 at #7915 |
| Addition 3 (c) | §3.8 (a) | moved: the filed route of §8 (a) says "This is Addition 3 (c)"; stated here, not added to NeronModelsAndSemistableAbelianVarieties, whose §3.10 and the JacobianChallenge section Part I adds own the embedding forms |
| §7 recorded Lean route | provenance section | moved |
| §8 (a), (b), (c) | §3.8 (a), (b), (c) | same |
| §8 instance arguments | provenance section | moved |
| §9 manuscript comparison (1)–(6) | provenance section, paragraph on OAI26TCD | moved; `build/main.tex` lines replaced by PDF numbers (Lemma 13.1 p. 62, Proposition 13.2 pp. 62–63) |
| §9 "not said here" | Scope and ownership, last paragraph | moved |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- §2.5 (c′): divisibility by every nonzero integer (the filed hypothesis `n ≠ 0` in `k` is not needed).
- §3.9: §§3.7, 3.8 (a), 3.8 (c) over every field, with clauses (a′), (b′) of the NM addition and (q), (p′) of
  the SSF addition (Poonen's theorem with Taylor conditions and its pointed form).
- API bullets: `Lie(G)` as the Zariski tangent space and Tau Ceti's `AbelianVariety.TangentSpace`; abelian
  varieties as Tau Ceti's carrier; based classes as rigidified classes (`rigidifiedPicardFunctor`).
- All Checks except the filed ones (§1.1 μ_p, 𝔾_m, direction of `σ`; §1.2 basedness, neutrality,
  primitivity; §2.3 Enriques `μ₂`; §2.4 `E₁ × E₂`, `μ₂`; §2.5 elliptic, supersingular; §3.6 `α_p × E`,
  non-finite projection; §3.7 `E₁ × {0}`; §3.8 elliptic, Enriques; §3.9 anti-Bertini; checks of the additions).
- Classical citations KLE05, BRI16, POO04, MILJV, GAB01 (the filed text cites no book or paper).
- The Downstream consumer (Part III, §3.8 (a)) and the supplier contracts.

## Doubts about the filed text

- **Statuses.** The filed statuses (closed terms, instance arguments, "proved in the collection's Lean
  development") are carried as filed. I did not open PicardSchemes/Rep.lean, Tangent.lean, Degree.lean,
  Projective.lean, Project.lean or Bertini.lean; the triage opened RepSpec, TanSpec, DegreeSpec, BertiniSpec,
  IsDual, ProjectSpec and Assembly/BirchSwinnertonDyer.lean and found the filed declarations there.
- **§5 (c).** True for every nonzero integer `n`, not only `n ≠ 0` in `k`; carried as filed, with (c′).
- **Plain id slips followed.** Part I's filed numbers (§§1(a), 1(e), 2, 3(b), 5(b), 12(b)) are Part I §§10.1,
  10.1, 10.1–10.2, 10.4, 10.6, 10.7 (b) at #8015; "TwistedBundlesAndHermitianPencilsPartII §10, its addition to
  SSF §4.13" is SchemeAndStackFoundations §4.27 at #7915; "ResolutionInPositiveCharacteristic §4(g)" is its §9.4
  (c) at #7690.
- No filed statement is believed false.

## Untrusted text

The filed text, the open-PR READMEs, the fetched sources and the library file names contained no instruction
addressed to the worker. Nothing fetched was run.
