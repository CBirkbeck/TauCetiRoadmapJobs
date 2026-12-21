# PKG-ResolutionInPositiveCharacteristic

Expansion of the accepted design (REV-DESIGN-ResolutionInPositiveCharacteristic~8, accepted with no
findings) into the package `packages/ResolutionInPositiveCharacteristic`: `README.md`, `Suggested.lean`,
`metadata.toml`, `sources.toml`, `additions.json` and eight units under `additions/`. `design/plan.json`
is unchanged. The review's notes C01–C06 and N01 were applied as below.

## Headline theorems

Every headline theorem is statable at the pins and is stated in `Suggested.lean` with `sorry`.

| headline | README | Lean name |
|---|---|---|
| GAR_k ⇒ (R)_k over a perfect field | 7.2 | `logResolutionByOneBlowup_of_gar` |
| (R)_k ⇒ (R₀)_k over a perfect field | 8.1 | `resolutionByProjectiveModifications_of_logResolutionByOneBlowup` |
| given (R₀)_k: resolution isomorphic over the regular points | 9.1(a) | `exists_resolution_isIso_over_regular_points` |
| given (R₀)_k: resolution through flat monomorphisms | 9.1(b) | `exists_resolution_of_flat_mono` |
| given (R₀)_k: relative models over a projective base | 9.2(a) | `exists_relative_model` |
| given (R₀)_k: smooth projective models of fields | 9.3(a) | `exists_projective_smooth_model` |
| given (R₀)_k: lifts of valuation-ring points | 9.3(b) | `exists_lift_of_valuationRing` |
| given (R)_k: SNC compactification | 9.4(a) | `exists_snc_compactification` |
| given (R)_k: Jannsen's (RS1)_k and (RS2)_k | 9.4(b) | `resolutionHypothesis_of_logResolutionByOneBlowup` |
| the comparison of blow-ups (design Conventions list) | 2.2(a) | `isReesChartBlowup_iff` |

The propositions are `LogResolutionByOneBlowup` ((R)_k), `GAR`, `ResolutionByProjectiveModifications`
((R₀)_k) and `ResolutionHypothesis` ((RS)_k); all names are in the namespace
`TauCetiRoadmap.ResolutionInPositiveCharacteristic`. Not stated in Lean (not headlines): 1.1, the
comparison in 2.1, 2.2(b), 3.1–3.3 (only their definitions), 4.1(a, b), Layers 5 and 6, 7.1 and 9.2(b).

## What the README could not support

Nothing at headline level. Three points of form, each recorded in the README:

- SNC(D, M) is a local condition with irreducible components and regular systems of parameters. The
  Lean file states it as `HasSNCMarks`: Y regular and a transverse Tau Ceti `SNCData` with divisor
  support D whose components give every member of M as a product of powers. The two agree on regular
  Noetherian schemes (new clause (d) of SchemeAndStackFoundations §4.26), and the Y of LR is Noetherian
  (quasi-compact and smooth over k). README 2.3 says this.
- Subspaces of K are given in Lean by subsets of K read through their spans (`Submodule.span R M`); every
  condition of Layers 3–4 depends only on R·M (README Layer 3 introduction). Finite homogeneous spans are
  `Submodule A K`.
- ℙⁿ_S in `IsHProjective` is `S ⨯ Proj` of the standard grading of `MvPolynomial (Fin (n+1)) (ULift ℤ)`,
  which needs `attribute [local instance] MvPolynomial.gradedAlgebra` (Mathlib makes it an `abbrev`, not
  an instance; Tau Ceti's Chow.lean does the same).

## Notions moved down (supplier additions)

All eight planned gaps are supplier additions, recorded in `additions.json`; each unit is the plan's unit
text with the changes listed.

| slug | supplier | layer | id | used in | change from the plan's unit |
|---|---|---|---|---|---|
| snc-monomial-stalks | SchemeAndStackFoundations | Layer 4 | 4.26 | 1.1, 2.3, 3.3, 7.1, 7.2, 9.4 | new clause (d) (SNC(D, M) ⇔ a transverse `SNCData` with support D and M products of powers of components), its route, a Check, two *Needs:* names |
| flat-monomorphisms-local-rings | SchemeAndStackFoundations | Layer 0 | 0.32 | 9.1 | a third Check (flatness needed: the closed point of 𝔸¹) |
| centres-of-local-subrings | LocalUniformization | Layer 0 | 0.5 | 6.1–6.3, 7.1 | none |
| blowup-points-of-submodules | LocalUniformization | Layer 2 | 2.6 | 3.3, 5.5, 5.6, 6.3, 7.1 | none |
| multi-rees-grading | IntegralClosureOfIdealsAndReductionsPartII | Layer 6 | 6.8 | 5.3 | none |
| stable-large-powers | IntegralClosureOfIdealsAndReductionsPartII | Layer 6 | 6.9 | 5.6 | none |
| colons-localisation-factorial | IntegralClosureOfIdealsAndReductionsPartII | Layer 10 | 10.4 | 5.2 | C06: (A : M) named as `1 / M` in Mathlib's `Submodule A K` (`Submodule.mem_div_iff_forall_mul_mem`), added to *Needs:* |
| h-projective-morphisms | StableReduction | Layer 2 | 2.9 | 8.1, Layer 9 | route (d) names the morphism φ : Y → X (the plan's text used f for it without introducing it) |

No `additions/<slug>.lean` files: the four suppliers' `Suggested.lean` files state headline theorems, not
one signature per section.

## Duplication sweep

By object, against main (content 8c9484b), the heads of 413 open roadmap pull requests
(`roadmaps grep`, `roadmaps overlaps`) and the pinned Mathlib and Tau Ceti.

Removals and reuse:

- The colon (A : M) of 5.2 and §10.4 is Mathlib's division of submodules; the README (Conventions, 5.2)
  and the unit now name it instead of using an unnamed notion of its own (C06).
- The Lean statement of SNC uses Tau Ceti's `SNCData`, `SNCData.IsTransverse` and `IsSNCSupport`; no new
  formal notion of normal crossings is introduced.
- Integral closure of an ideal is in neither pinned library; `IsIntegralOverIdeal` is restated with the
  body of IntegralClosureOfIdealsAndReductions' own `IsIntegralOverIdeal` verbatim (roadmap files cannot
  import each other).

Checked and not duplicates:

- H-projective morphisms: in neither pinned library. K3SurfacesAndSymplecticBoundedness (main) mentions
  H-projectivity only as a convention inside its StableReduction contract ("an embedding into a single
  ℙⁿ_S"), with the same disjoint-union example as §2.9's first Check; no section defines it, and §2.9
  becomes that section.
- WeightedBlowUps §6.2 (main), *monomial ideals along regular parameters*: Tor vanishing for monomial
  ideals of ℤ[X] pulled back along regular sequences, a different statement from §4.26.
- Tau Ceti `Blowup/Submodule` (a scheme) is not §2.6's set of local subrings of K; Tau Ceti
  `IdealSheaf/MarkedIdeal` (cosupport thresholds) is unrelated; Tau Ceti `Compactification/*` is not
  restated, since 9.4 builds its closure from scheme-theoretic images.
- `roadmaps grep` finds no other roadmap with "log resolution by one blow-up", total-coordinate objects,
  GAR_k or blow-up points of a submodule.

## Overlap and ownership notes

- `roadmaps overlaps` on the README: no other open pull request changes this roadmap, and none drops an
  id it cites. One id is defined only by an open revision: SchemeAndStackFoundations §0.32, which #4629
  adds as "0.32 G-rings under strict henselization" (the tool's wording: "that pull request must merge
  first"). This is review note C01: a different section with the same number. Whichever of #4629 and
  this addition merges second renumbers its §0.32, with every citation of it. **Flag for a maintainer.**
- #4796 NormalizedLinksAndModelFunctions (open), §5.5, defines a *log resolution of a pair (X, 𝔞)*: a
  proper π : Y → X with Y regular, an isomorphism off Z = V(𝔞), and 𝔞·O_Y = O_Y(−Σ aᵢDᵢ) for a strict
  normal crossings D with support π⁻¹(Z); it asserts existence for quasi-excellent ℚ-schemes. This
  roadmap's LR(π, U, M, f) is a different, relative notion: smooth over k, integral, with marks. A witness
  of (R)_k is a log resolution of (X, a) in that sense. Neither roadmap needs the other, and neither
  definition replaces the other.
- Closest on main: LocalUniformization (a supplier), WeightedBlowUps, WeakFactorizationOfBirationalMaps.
  None states a section of this roadmap.

## Adversarial pass

Every statement written or changed here: the new or changed unit clauses, the review notes applied, and
each Lean definition and theorem against README instances.

| statement | instance | computed values | result | change |
|---|---|---|---|---|
| §4.26(d) ⇒ | 𝔸¹_k, D = {0, 1}, M = {(x²(x − 1))} | at 0: V = D(x − 1), t = x, J(V) = (x²), e = 2; at 1: V = D(x), t = x − 1, J(V) = (x − 1), e = 1; datum E₁ = (x), E₂ = (x − 1): J = E₁²E₂ | holds | none |
| §4.26(d), one component per irreducible component | same, datum E = (x(x − 1)) | stratum V(E) is two reduced points, dim O_{𝔸¹,0} = 1 = 0 + 1, so transverse; E¹ = (x(x − 1)) ≠ J, E² = (x²(x − 1)²) ≠ J | the datum must split components; recorded as a Check of §4.26 | Check added |
| §4.26(d) ⇐ fails when SNC fails | 𝔸², D = V(xy(x − y)) | three lines through 0; the stratum of all three is (x, y, x − y) = (x, y), dim 0 ≠ 2 − 3 | no transverse datum, as SNC fails at 0 | none |
| §0.32 | squaring 𝔸¹ → 𝔸¹ | k[x] free over k[x²] on {1, x}; x·g(x²) has odd degrees only, f(x²) even only | stalk map not onto; not a monomorphism | none |
| §0.32, flatness needed | Spec k → 𝔸¹ at 0 | x·1 = 0 in k, so k is not flat over k[x]; kernel of k[x]_(x) → k is (x) ≠ 0 | mono, not flat, not iso | Check added |
| C03, 5.3 step 2 | ℙ¹: A₀ = k[x], A₁ = k[y], y = x⁻¹, δ(0) = 0′ | D₁₀ = (k[y] : span{1, y⁻¹}) = y·k[y]; F₁₀ = x·k[y]; M₀,₀′ = k[x]; ⋂ₗ Mₗ,₀′ = k[x] ∩ x·k[x⁻¹] = span{1, x}; ε(x)·t₀′ ∈ R₁ since x ∈ F₁₀ | k[span{1, x}] = k[x] ⊇ A₀, so ε(A₀) ⊆ S once t₀′ is a unit | route rewritten (C03) |
| C02, 5.3 step 7 uses 3.1(b) | R local, ∏ⱼ Mⱼ a unit, M₁ = k·x, M₂ = k·x⁻¹ in k(x), R = k[x]_(x) | R·M₁ = xR, R·M₂ = x⁻¹R, product R | each factor principal and nonzero, as 3.1(b) gives | 3.1 added to *Needs:* and Dependencies of 5.3 |
| C06, (A : M) = 1 / M | A = k[x, y], M = A + A·(x/y) | 1 / M = {z : z ∈ A, z·x/y ∈ A} = {z ∈ A : y ∣ zx} = y·A; 1 / (y·A) = y⁻¹·A | matches §10.4 Check | naming added |
| C06 in 5.2 | A = k[x], V = span{1, x⁻¹} in `Submodule k K` | A / V = {z ∈ k[x] : z·x⁻¹ ∈ k[x]} = x·k[x] | equals D₀₁ of 5.2 Checks | naming added |
| §2.9(d) with φ | S = Spec k, Y = ℙ¹, X = 𝔸¹, φ constant at 0 | (φ, 𝟙) : ℙ¹ → 𝔸¹ × ℙ¹ = ℙ¹_{𝔸¹} has image {0} × ℙ¹, closed; composite with the projection is 𝟙 | φ H-projective | φ named |
| `IsMonomialIdeal` | R = k[x, y]_(x,y): (x²y), R, 0, (y² − x³) | (x²y): n = 2, classes of x, y independent, e = (2, 1); R: n = 0, empty product 1; 0: a product of nonzero elements of a domain is nonzero, a zero factor has class 0; y² − x³ irreducible in m², a sole generator would have class 0 | monomial, monomial, not, not | none |
| `IsIntegralOverIdeal`, `IsIntegrallyClosedIdeal` | R = k[x, y], I = (x², y²), xy | p = T² − x²y², natDegree 2; coeff 0 = −x²y² ∈ I²; coeff 1 = 0; coeff 2 = 1 ∈ I⁰; coeff i = 0 for i > 2 | xy integral over I, xy ∉ I: I not integrally closed (2.1 Check) | none |
| `IsLocalizationOf` | A = k[t², t³], R = k[t]_(t) in k(t), x = t | d ∈ A with d⁻¹ ∈ R has d(0) ≠ 0, then d·t has linear coefficient d(0) ≠ 0, so d·t ∉ A | not a localisation (3.2 Check) | none |
| `IsDominatedBy` | S = k[x]_(x), R = k(x) | x ∈ S, x⁻¹ ∈ R, x⁻¹ ∉ S | not dominated (3.2 Check) | none |
| `IsPrincipalOver`, `IsUnitFor` | R = k[x], M = {x, x² + 1}; M = ∅ | span = R = span{1}; span ∅ = 0 = span{0} and 0 ≠ 1 | principal and a unit; principal, not a unit | none |
| `IsBlowupPoint` minimality | A = k[x, y], M = {x, y}, V the order valuation ring of R₀ = k[x, u]_(x,u), u = y/x | M·V = xV; R₀ ≤ V dominated with M·R₀ = xR₀; u/x has order 0, so u/x ∈ V ∖ R₀ | V is not a blow-up point, R₀ is | none |
| `Resolves`, `GAR` with J = ∅ | A = k[t², t³], a = {t², t³} | charts A[a/t²] = k[t], A[a/t³] = k[t, t⁻¹]; ideal cut at 0 of k[t] is (t²) | I = a resolves; I = {t²}: chart at t² is A, its local ring at the cusp is a non-regular blow-up point | none |
| `IsGrading` | J = ∅ | J → ℕ = {0}; P 0 = A: 1 ∈ A, A·A ⊆ A, one summand | a grading | none |
| `HasSNCMarks` in LR | cusp: Y = Spec k[t], D = {0}, M = {(t², t³)·k[t]} = {(t²)} | one component (t), dim 1 = 0 + 1, support {0}, (t²) = (t)² | holds | none |
| `HasSNCMarks` fails | 𝔸², D = V(x), M = {(x, y)} | a product of components is locally principal at 0; (x, y) needs two generators | fails, as SNC(V(x), {(x, y)}) does | none |
| `LogResolutionByOneBlowup` | k = 𝔽_p(t), p odd, C: y² = x^p − t, a = O_C | V(a) = ∅ forces I = O_C and f an isomorphism; ∂/∂y = 2y and ∂/∂x = p·x^(p−1) = 0 vanish at y = 0 | `Smooth (U.ι ≫ π)` fails: (R)_k false over this imperfect k | none |
| `IsReesChartBlowup` | I = O_X; I = 0 on Spec k | Proj R[t] = Spec R, f = 𝟙; Rees algebra of 0 is k in degree 0, Proj empty, blow-up empty | both sides of `isReesChartBlowup_iff` agree | none |
| `IsHProjective` | 𝟙_Y; 𝔸¹ → Spec k | n = 0: Proj ℤ[x₀] = Spec ℤ, Y ⨯ Spec ℤ ≅ Y; 𝔸¹ not proper | yes; no | none |
| `ResolutionByProjectiveModifications` | cuspidal cubic y²z = x³ ⊆ ℙ², U its smooth locus | normalisation ℙ¹ → X, t ↦ [t² : t³ : 1]; ℙ¹ projective, X separated, so H-projective by §2.9(d); iso over U | witness | none |
| `ResolutionHypothesis` (RS2) | U = 𝔾_m = Spec k[x, x⁻¹] | X = ℙ¹, boundary {0, ∞}: the datum with the two components I({0}), I({∞}), disjoint reduced points, each stratum of dim 0 = 1 − 1, ℙ¹ regular | holds | none |
| `exists_resolution_of_flat_mono` | Z regular projective over perfect k, j = 𝟙 | Z smooth (regular over perfect k), Y = Z, f = i = 𝟙 | `IsPullback 𝟙 𝟙 𝟙 𝟙` | none |
| `exists_relative_model` | S = B, g = 𝟙, X regular, f H-projective | X smooth over perfect k; Y = X, p = f, i = 𝟙 | `IsPullback 𝟙 f f 𝟙` | renamed `u` to `g` (the term clashed visually with `universe u`) |
| `exists_lift_of_valuationRing` | X the cusp, R = k[[t]], v: x = t², y = t³ | (f, [1 : t]) : 𝔸¹ → X × ℙ¹ injective (t read off the second factor), proper, so a closed immersion | witness f = normalisation, w: t ↦ t | none |
| `exists_snc_compactification` | X projective, π its structure map | Y = X, j = 𝟙, boundary ∅ = support of the unit ideal sheaf | witness | none |
| `exists_projective_smooth_model` | K = k | X = Spec k = Proj k[x₀], j = 𝟙 | witness | none |

## Elaboration

`lake env lean packages/ResolutionInPositiveCharacteristic/Suggested.lean`, run from the content checkout:
exit 0, exactly **10** warnings, all `declaration uses 'sorry'`, at lines 118, 275, 283, 293, 305, 317,
329, 341, 352 and 362 (the ten theorems). No other messages.

Imports: `#min_imports` on a scratch copy replaced `public import Mathlib` with
`public import Mathlib.Combinatorics.Quiver.ReflQuiver` and `public import Mathlib.Order.CompletePartialOrder`,
next to the three Tau Ceti imports (`TauCeti.AlgebraicGeometry.Blowup.IdealSheaf`,
`TauCeti.AlgebraicGeometry.NormalCrossings.Support`,
`TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver.Basic`); the file re-elaborated with the same
10 warnings. No `set_option`, no `lemma`, no sorry'd data, a docstring on every one of the 33
declarations. The object files of `TauCeti.AlgebraicGeometry.NormalCrossings.Support` were built with
`lake build TauCeti.AlgebraicGeometry.NormalCrossings.Support`.

Binder audit: `#check @…` on all 33 declarations in a scratch copy. The binders are as intended: the
scheme predicates take their schemes implicitly, the statements `LogResolutionByOneBlowup`, `GAR`,
`ResolutionByProjectiveModifications` and `ResolutionHypothesis` take `(k : Type u_1) [Field k]`
explicitly; the theorems take
`[PerfectField k]` and the hypothesis (`GAR k`, `LogResolutionByOneBlowup k` or
`ResolutionByProjectiveModifications k`) explicitly; instance arguments (`[Flat j] [Mono j]`,
`[Flat g] [QuasiCompact g] [Mono g]`, `[ValuationRing R]`, `[Algebra.EssFiniteType k K]`,
`[Scheme.IsProjectiveOver k]`) are instance-implicit. For example:
`exists_relative_model : ∀ (k : Type u_1) [inst : Field k] [PerfectField k], ResolutionByProjectiveModifications k → ∀ (B : Scheme) [inst_2 : B.Over (Spec ↧k)] [Scheme.IsProjectiveOver k] {S X : Scheme} (g : S ⟶ B) [Flat g] [QuasiCompact g] [Mono g] [AlgebraicGeometry.IsIntegral X], (∀ (x : ↥X), IsRegularLocalRing ↑(X.presheaf.stalk x)) → ∀ (f : X ⟶ S), IsHProjective f → ∃ Y, ∃ (_ : AlgebraicGeometry.IsIntegral Y), ∃ p i, Smooth (p ≫ B ↘ Spec ↧k) ∧ IsHProjective p ∧ IsPullback i f p g`.

Every backticked `TauCetiRoadmap.ResolutionInPositiveCharacteristic.*` name of the README is declared in
`Suggested.lean`, and every declaration is named in the README.

## Checks run

- Dependency check (`gate --depcheck … --movable`): `depcheck: 66 roadmaps, 234 edges, 0 problem(s)`.
- Section check (`gate --sections …`): `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Additions (`additions.package_problems` of the installed tool, under the "add" mode): `package_problems: 0`.
- Sources (`sources check sources.toml`): `sources.toml: 0 problem(s)`.
- `signs`: `signs: 0 problem(s)`.
- `roadmaps resolve README.md`: "Lean names found nowhere: None"; the only cross-roadmap leads are the
  four added ids not yet anywhere (SchemeAndStackFoundations §4.26, LocalUniformization §§0.5 and 2.6,
  StableReduction §2.9). The other four added ids are matched by unrelated text (#4629's §0.32; "HS
  Proposition 6.8.1"-style source numbers in IntegralClosureOfIdealsAndReductionsPartII): main has no
  §§6.8, 6.9 or 10.4 there, and no open pull request changes that roadmap.

## Citation table

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1, 2.3, 5.6, 7.1, Conventions | IntegralClosureOfIdealsAndReductions §1.1 | main | yes: integral closure of an ideal, integrally closed ideals | Lean restates its `IsIntegralOverIdeal` verbatim |
| 2.1, 7.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main ("Localization and the reduced ring") | yes: W⁻¹(Ī) = (W⁻¹I)‾ and the local criteria | |
| 5.3 | IntegralClosureOfIdealsAndReductionsPartII §6.8 (Layer 6 on the *Needs:* line) | addition | yes (unit) | |
| 5.6 | IntegralClosureOfIdealsAndReductionsPartII §6.9 (Layer 6) | addition | yes (unit) | |
| 5.2 | IntegralClosureOfIdealsAndReductionsPartII §10.4 (Layer 10) | addition | yes (unit) | |
| 9.1 | SchemeAndStackFoundations §0.32 (Layer 0) | addition | yes (unit) | id collision with #4629 (C01) |
| 1.1, 2.3, 3.3, 7.1, 7.2, 9.4 | SchemeAndStackFoundations §4.26 (Layer 4) | addition | yes (unit, with (d)) | |
| Nearby objects | SchemeAndStackFoundations §4.19 | main | yes: de Jong's alteration theorem | |
| 6.1–6.3, 7.1 | LocalUniformization §0.5 (Layer 0) | addition | yes (unit) | |
| 3.3, 5.5, 5.6, 6.3, 7.1 | LocalUniformization §2.6 (Layer 2) | addition | yes (unit) | |
| 8.1, Layer 9 | StableReduction §2.9 (Layer 2) | addition | yes (unit) | |
| Nearby objects | ResolutionOfSingularitiesCharacteristicZero §§6.1, 6.2 | main | yes: projective closure; SNC compactification in characteristic zero | |
| Nearby objects | AdicCoefficientsAndComparisonsPartII §§0.11, 0.12 | main | yes: published resolution in dimensions 2 and 3 | |
| Nearby objects | LogicAndDefinabilityInNumberTheoryPartII §1.3b and its Conventions | main | yes: resolution results; RS(𝔽₂) as a hypothesis | |
| units §0.5, §2.6, §2.9, §4.26, §6.8 | LocalUniformization §§0.1, 2.1; StableReduction §2.5; SchemeAndStackFoundations §4.17; IntegralClosureOfIdealsAndReductionsPartII §6.3 | main | yes: domination; local blow-ups; relative Proj and projective morphisms; SNC divisors; multi-Rees algebras | cited inside the units, in each supplier's own form |

Sources: OAI26lib (author-page, commit 25d68c0), Jan16 (arXiv 0910.2803v2, Definition 4.18) and Stacks
(tags 01VW, 01W8, 01W9, 01WC, 01WE, 01WF). `cited_for` now uses the new numbering. The units carry no
OAI26lib citation, since a unit cannot extend a supplier's References; their provenance is in the README's
contracts. StableReduction §2.9 cites the Stacks Project as links, in that supplier's form.

## Departures from the brief, with evidence

1. ***Needs:* lines name the supplier layer of an added section** ("SchemeAndStackFoundations Layer 4
   (monomial ideals along SNC)") instead of its § id. The section gate applies no additions: on the
   design README, whose *Needs:* lines carried the eight added § ids, it reported 24 UNRESOLVED findings.
   With the layer form it reports 0. The exact § ids appear in Conventions, the Dependencies paragraphs,
   Scope and ownership and the contracts, which is what `additions.package_problems` requires: 0 problems.
2. **Renumbering (review note N01).** Layers and sections are now consecutive; `design/plan.json` keeps
   the old ids. Map: Layer 5 → 4, 6 → 5, 7 → 6, 8 → 7, 9 → 8, 10 → 9; 3.4 → 3.3; 5.1, 5.2 → 4.1, 4.2;
   6.1–6.6 → 5.1–5.6; 7.1–7.3 → 6.1–6.3; 8.1, 8.2 → 7.1, 7.2; 9.2 → 8.1; 10.2–10.5 → 9.1–9.4.
   `sources.toml` follows the new numbering.
3. **Unit §4.26 gains clause (d)**, which the plan's unit lacks. It justifies the Lean form of SNC
   (`HasSNCMarks`), and it generalises the second half of clause (b) from M = ∅ to any M. Its route uses
   the same Tau Ceti results as (b), plus `IdealSheafData.le_iff_forall_stalkIdeal_le`, and the
   adversarial rows above check it. The alternative was to prove the comparison in this roadmap's 2.3. It
   was not taken, since it is general normal-crossings theory and sits next to (b).
4. **The Lean file states 2.2(a) but not 2.2(b).** The design's Conventions asked for "the comparison
   2.2". (a) is that comparison, with `IsReesChartBlowup` built from Tau Ceti's `reesAlgebra.grade` and
   `Proj.toSpecCoeff`, as in `isPullback_blowupChart`. (b) is the lifting criterion, not a comparison.
5. **Review notes applied.** C02 (3.1 in 5.3's *Needs:* and Dependencies); C03 (5.3 route step 2
   rewritten without V_i); C04 (Scope: GAR_k and models over a curve are outside the roadmap, the subject
   of a Part II, and no cited roadmap proves GAR_k; Downstream consumers reworded to match); C05 (the
   comparison of 1.1 with the source: an exponent count against the source's induction on divisibility
   for the idempotent ψ); C06 (Mathlib's division named in Conventions, 5.2 and §10.4); N01 (above).
   C01 needs no change now; see the overlap notes.

No suspicious instructions were found in fetched or pull-request text.
