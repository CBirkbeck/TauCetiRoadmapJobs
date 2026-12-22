# PORT-ResolutionInPositiveCharacteristicPartV

- Branch: `roadmap/resolution-in-positive-characteristic-part-v`, created from `a49138b` (main with the two supplier additions applied: PurityForFlatCohomology §5.11 and DerivedDeRhamCohomology §0.27).
- Head commit: `4c4c733d` "ResolutionInPositiveCharacteristicPartV: roadmap (README, Suggested.lean, metadata)". The commit touches only `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartV/{README.md,Suggested.lean,metadata.toml}`.
- Build: `lake build TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV.Suggested` ends with `Build completed successfully (4904 jobs).` There are 8 warnings, all `declaration uses 'sorry'`, at lines 252, 403, 431, 534, 634, 645, 665 and 680: the eight headline theorems. There are no other warnings or errors.
- Gate: `gate ResolutionInPositiveCharacteristicPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`.

## Draft pull request body

ResolutionInPositiveCharacteristicPartV serves two end goals that DivisorClassesOnSurfacesOverFiniteFields states given named inputs:
- for smooth projective schemes of dimension at most two over a finite field, line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1);
- for an abelian variety over a global function field, the Tate–Shafarevich group is finite, with the rank and leading-coefficient formula.

The chain to them runs through ResolutionInPositiveCharacteristicPartII and ResolutionInPositiveCharacteristic. Part II derives the graded affine statement of ResolutionInPositiveCharacteristic from two named inputs, and ResolutionInPositiveCharacteristic turns that statement into the log resolution statement the second goal takes as an input. This roadmap proves the second of Part II's inputs: over a perfect field k of prime characteristic p, with K essentially of finite type over k, a marked algebra over which some valuation family has a finite cover has a resolving centre. That is, a nonzero span A·S of finitely many homogeneous elements is a unit for the same local algebras as the boundary, and every blow-up point of A·S is formally smooth over k with monomial boundary ideal.

It builds the route to that statement:
- the shared vocabulary of weights, marked algebras, centred valuations with infinitesimal hyperreal values, tilts, Cartier frames, valuation families and finite covers, together with the theorem that common-maximum formulas give ideal values;
- monomial expansions of bounded value along a Cartier frame, uniform over every valuation for which the frame is orthogonal;
- the combinatorics of frames of integer characters (subdivision along rays, ampleness, the index of the active lattices), ending in the ample refinement of an anchored frame, over any linearly ordered ℚ-vector space;
- an anchored presentation built from the family's ideal values, made ample with vector bounds;
- the centre spanned by the monomials of an ample degree, whose blow-up points are saturated, and then regular through Frobenius generators, with monomial boundary.

Two general statements it needs are sections of their natural owners: semilinear systems over a field with finite fixed field (PurityForFlatCohomology §5.11) and p-bases of local rings with regularity over a perfect field (DerivedDeRhamCohomology §0.27).

## Dependencies still in pull requests

- **ResolutionInPositiveCharacteristic.** It supplies §§3.1–3.3. The same pull request adds LocalUniformization §2.6 (points of the blow-up of a submodule of a field) and SchemeAndStackFoundations §4.26 (ideal sheaves monomial along a strict normal crossings support), and this roadmap uses both. Those two ids are defined only by that open revision, so it must merge first. Because the ids are absent from main, the *Needs:* lines of 6.2 and 7.3 cite them as "LocalUniformization Layer 2 (its section on points of the blow-up of a submodule of a field)" and "SchemeAndStackFoundations Layer 4 (its section on ideal sheaves …)". I tried citing them by id, and the section check returned `UNRESOLVED: … LocalUniformization §2.6: not in the README` and the same for SchemeAndStackFoundations §4.26, so the layer citations stay. The prose (Conventions, Scope, contracts) names the ids.

No other dependency is open. LocalFieldsRamificationPartII, ConeComplexesAndSubdivisions, DerivedDeRhamCohomology and PurityForFlatCohomology are on main; the last two carry the additions on this branch's base commit.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` already satisfied the Lean form: it states eight headline theorems and only the definitions they need, with no sorry'd data, no padding, no `set_option` and no examples. Its changes are the two supplier repairs below. Each headline that is statable at the pins is stated; none is missing.

## Supplier replacements and duplication removals

1. **p-bases of fields: Tau Ceti `TauCeti.IsPBasis`.**
   - **Before.** The package's `CartierFrame` carried its own p-basis condition, `bijective : Function.Bijective (pSum p x)`, with `cartierCoeff` defined as the inverse of that bijection. The README itself said this is Tau Ceti `TauCeti.IsPBasis`.
   - **Now.** The field is `isPBasis : TauCeti.IsPBasis p x`. `cartierCoeff` is the p-th root (through Mathlib `RingHom.rangeRestrictFieldEquiv` for `frobenius K p`) of the coordinate in `TauCeti.IsPBasis.fintypeBasis`.
   - **Consequences in the Lean.** `CartierFrame`, `cartierCoeff`, `CartierFrame.IsOrthogonal`/`IsAdapted` and `ValuationFamily.HasFiniteCover` now take `[Fact p.Prime] [ExpChar K p]`. The four headline theorems with a characteristic hypothesis state it as `[CharP K p]` instead of `[CharP k p]`; for a field extension the two are equivalent. `pSum` stays, because orthogonality is stated with it.
   - **README.** The Conventions bullet on the characteristic, the definition in 2.1 and its *Needs:* line, the Mathlib and Tau Ceti contracts and the Scope entry were updated to match.
   - **Import.** `public import TauCeti.FieldTheory.Frobenius.PBasis` was added.
2. **Infinitesimal hyperreals: Mathlib's measure.**
   - The package defined `IsInfinitesimal a := ∀ r : ℝ, 0 < r → |a| < r`. Mathlib's hyperreal file measures infinitesimals as `0 < ArchimedeanClass.mk a` (its module docstring says so, and `Hyperreal.archimedeanClassMk_epsilon_pos` uses it). The two are equivalent: the class of 1 is 0, so positivity of the class says n·|a| < 1 for every n, that is |a| < r for every real r > 0.
   - The definition was deleted. `MarkedAlgebra.IsCentred` and `exists_dominating_valuation` now use `0 < ArchimedeanClass.mk (WithZero.log (x f))`.
   - The README Conventions bullet defines infinitesimality as Mathlib's measure, and the removal is recorded in Scope and ownership.
3. **The restated supplier predicates were kept.** `IsMonomialIdeal`, `IsLocalizationOf`, `IsDominatedBy`, `IsPrincipalOver`, `IsUnitFor`, `IsSmoothOff`, `IsBlowupPoint`, `cutIdeal` and `Resolves` are needed to state the headlines, because a roadmap file cannot import another roadmap. I compared them with `TauCetiRoadmap/ResolutionInPositiveCharacteristic/Suggested.lean` at the head of its open pull request (lines 76–80 and 168–212): their bodies agree token for token. Their fully qualified names differ, since they sit in this roadmap's namespace.
4. **Duplication sweep by object.** I searched main and every open roadmap pull request (`roadmaps grep -i --readme-only`) for each of these objects:
   - hyperreal, Hahn embedding, `exists_le_valuationSubring`, infinitesimal;
   - Cartier coefficient, Cartier frame;
   - common-maximum, tropical bound, valuation family, ideal values;
   - marked algebra, resolving centre;
   - ample degree, active lattice, along a ray, Cox frame;
   - p-spanning, p-bases of local rings, finite fixed field, saturated subspace;
   - Frobenius generators, monomial expansion, blow-up point.

   No hit is a second owner:
   - EulerSystemsAndKolyvaginSystems uses "Cartier coefficient" for a Cartier dual, and GaussManinAndKatzPCurvature uses "Cartier frame" for C⁻¹ of a form. Neither is a p-basis frame.
   - The "ample degree" hits on main (AlgebraicTopologyPartII, AnalyticToricGeometryPartII) are degrees of ample divisors.
   - MetricUltraproductsOfNormedRings (open) uses `Hyperreal` and `ArchimedeanClass.FiniteElement` for ultraproducts, not valuations.
   - NormalizedLinksAndModelFunctions (open) uses `LocalSubring.exists_le_valuationSubring` for a different domination.
   - The blow-up point hits are LocalUniformization §2.6 itself, in the ResolutionInPositiveCharacteristic pull request.

   The overlaps tool reports no open pull request that changes this roadmap, no cited id that an open pull request drops, and no competing addition of §5.11 or §0.27. No removal beyond items 1–2 was needed, and those are recorded under Scope and ownership.

## Other changes to the README

- **Opening overview.**
  - "the planned roadmap DivisorClassesOnSurfacesOverFiniteFields" now reads "DivisorClassesOnSurfacesOverFiniteFields", which is timeless.
  - "Throughout, k is a perfect field of prime characteristic p" was false of Layers 1, 2 and 4–6, which have no characteristic hypothesis. It now reads "The setting is a field K over a field k; Cartier frames and regularity need k perfect of prime characteristic p", and the three headline bullets that need it state that hypothesis.
  - The "Regular centres" headline said "with an ample frame", but "ample" is a different notion (4.5) from "has an ample degree", and 7.3 needs the latter. It now reads "a presentation of a marked algebra with a compatible frame that has an ample degree θ and vector bounds … the span of the monomials of character θ resolves the boundary", which is 7.3's hypothesis.
  - The neighbours sentence no longer says the suppliers "gain" sections.
  - The layer guide now stands under `## How to read the build` directly after the overview, as the shape allows. This brings the overview from 566 to 481 words.
- **Supplier citations by id.** The *Needs:* lines of 3.2 and 7.3 cite PurityForFlatCohomology §5.11 and DerivedDeRhamCohomology §0.27 by id instead of "Layer 5 (its section on …)" and "Layer 0 (its section on …)". Both sections exist on this branch's base, and the section check resolves them. The Conventions bullet that explained the layer form was rewritten ("Sections of suppliers written for this part"), and "which this roadmap adds" became "a section written for this roadmap" in Scope and the contracts.
- **Formal statements bullet.** It now says "the definitions of Layers 1–6" instead of "Layers 1, 2, 4 and 5": `IsGeneratingSpace` (Layer 3) and `Presentation.centre` (Layer 6) are declared too. It also mentions `TauCeti.IsPBasis`.
- **Kept as it was.** The package README was already in the upstream order (overview, Conventions, Layers 1–7, Downstream consumers, Scope and ownership, Exact supplier contracts, References), so no section was reordered. The accepted review (`review.json`, REV-PKG~2) had no findings, small corrections or format notes. The red-team corrections (FIX-RT~1, FIX-RT~2) were already in the package text.

## Elaborated signatures

I appended `#check @TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV.<name>` lines for all 61 declarations, plus the fields `CartierFrame.isPBasis` and `CartierFrame.d_mul_mem`, to the module. I built it once with the permitted `lake build` command (63 `info` lines, build successful) and then restored the file, which is byte-identical to the committed one.

I compared each elaborated type with its README statement:
- **Binders that survive:** finite transcendence degree (1.3(c)); `[Fact p.Prime] [CharP K p] [PerfectField k] [IsFractionRing A K]` (3.3); the ordered ℚ-module structure `[LinearOrder Γ] [IsOrderedAddMonoid Γ] [Module ℚ Γ]` (4.7); `[Fact p.Prime] [CharP K p] [PerfectField k]` (5.4, 7.3); and these with `[Algebra.EssFiniteType k K]` (7.4).
- **What changed:** the instance binders `[Fact p.Prime] [ExpChar K p]` on `CartierFrame` and `HasFiniteCover`, and `CharP K p` for `CharP k p`. Both come from replacement 1.
- **No binder lost.** 5.5 takes `p : ℕ` with no primality, as its README says ("No hypothesis on k or on p is used").

## Mechanical checks

Dependency check (`gate --depcheck … --movable`):

```text
depcheck: 78 roadmaps, 282 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line for this roadmap.

Section check (`gate --sections … --base origin/main`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristic (#7690 at afffa68)
sections: 0 finding(s) against 53d7dd4294cb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citations: `roadmaps resolve` on the ported README lists only PurityForFlatCohomology §5.11 and DerivedDeRhamCohomology §0.27 as "found nowhere (checked main)". Both are the supplier additions on this branch's base, at README lines 2090 and 409 of those roadmaps. The tool lists no Lean name as missing. It could not check names outside TauCetiRoadmap on this host, so I checked every backticked library name of the README against the pinned sources (Mathlib `9a422c5`, Tau Ceti `f98bd9c`), and all exist. `ArchimedeanClass.mk` is generated by `to_additive` from `MulArchimedeanClass.mk` and is used by the building file. Every Lean declaration is named in the README, and every backticked own name of the README is declared.

Supplier citations of the sections, checked at main or at the open head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, 6.2 | ResolutionInPositiveCharacteristic §3.1 | open head, "Spans and principal spans" | yes | clause (a): a principal nonzero span over a local ring is generated by a member |
| 1.2, 6.2, 7.3, 7.4 | ResolutionInPositiveCharacteristic §3.3 | open head, "Smoothness off a subspace, resolving, and regularity" | yes | "smooth off", "resolves" |
| 6.2 | ResolutionInPositiveCharacteristic §3.2 | open head, "Localisations and domination" | yes | domination |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main | yes | rr(Γ_L/Γ_K) + trdeg(κ_L/κ_K) ≤ trdeg(L/K) |
| 2.1 | DerivedDeRhamCohomology §0.23 | main | yes | p-bases of fields |
| 3.2 | PurityForFlatCohomology §5.11 | branch base | yes | clause (c), one finite set of subspaces for all chains |
| 6.2, 7.3 | LocalUniformization Layer 2 (§2.6) | open head of ResolutionInPositiveCharacteristic | yes | minimality and clause (d), essential finite type |
| 7.3 | SchemeAndStackFoundations Layer 4 (§4.26) | same open head | yes | part of a regular system of parameters, monomial ideals |
| 7.3 | DerivedDeRhamCohomology §0.27 | branch base | yes | (a) formal smoothness, (b) parameters, (c) small p-spanning family is a p-basis and R is regular |
| 4.6 (comparison) | ConeComplexesAndSubdivisions §§3.1–3.2 | main | yes | compared, not used |

## Adversarial pass

The table checks every section, convention and changed definition. "Line" is A = k[t] ⊆ k(t) with marks {t}; k is perfect; δ = depth(x) > 0 is infinitesimal.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: infinitesimal = `0 < ArchimedeanClass.mk a` | ε, 1/2, 0, ω | mk ε > 0 (`archimedeanClassMk_epsilon_pos`) and ε < r for real r > 0 (`epsilon_lt_of_pos`); mk(1/2) = 0 (`archimedeanClassMk_coe`) and 1/2 < 1/4 fails; mk 0 = ⊤ > 0 and 0 < r holds; mk ω < 0 (`archimedeanClassMk_omega_neg`) and ω < 1 fails | old and new definitions agree on all four | definition replaced by Mathlib's measure |
| Conventions: CharP K p | 𝔽_p ⊆ 𝔽_p(t); ℚ ⊆ ℚ(t) | both fields have characteristic p in the first case; in the second, CharP K p fails for every prime p, as CharP k p does (algebraMap is injective) | equivalent | Lean binder moved to K |
| 1.1 Weight | degree weight, f = 1 + t; trivial weight | lead f = t, f₁ = t, f₀ = 1, W(f − lead f) = 0 < 1; (t·(1+t))₂ = t² = t·(1+t)₁ | holds. Wrong model "lead = id with W = deg" breaks f_(W f) = lead f: f₁ = t ≠ 1 + t | none |
| 1.2 MarkedAlgebra, boundary criterion | marks {t, 1 − t} on k[t] | t + (1 − t) = 1, so the boundary is A; neither mark is a unit of k[t]; at (t), 1 − t is a unit; at (t − 1), t is a unit | the local criterion holds and the global one fails, as the Check says | none |
| 1.3(b), (c) domination | line; lexicographic k(s, t); algebraic K | x = −ε·ord_t gives x(t) = −ε; x(s) = −ε, x(t) = −ε², x(s/tᵐ) = −ε + mε² < 0 for m ≥ 0, since mε < 1; trdeg 0 gives x = 0 and R a field | holds; zero valuation has depth 0 | none |
| 1.4 tilt | degree weight, x(t) = −δ; f = 1/t | tilt = (1 − δ)·deg; tilt(1/t) = −1 + δ > −1 = W(1/t) | (b) holds on A and fails off A, as the Check says | none |
| 2.1 `cartierCoeff` (new body) | p = 2, x = (t), f = 1 + t + t³; f = t³ | coordinates over K² in the basis {1, t}: (1, 1 + t²) = (1², (1+t)²), so C = (1, 1 + t), and 1 + (1+t)²·t = 1 + t + t³. For t³ the coordinate is t², the p-th root t = t^⌊3/2⌋ | agrees with the old inverse of `pSum` and with the 2.1 Check. Wrong variant "coordinate without root" gives t² | body changed, values same |
| 2.1 denominator, orthogonality | cusp k[t², t³], p = 3; −ord_(t−1) | C₀(t³) = t ∉ A; exponents of A give j = (m − 2e)/3 ≥ 0 (m = 2, 3, 4, 5, 6, 7 → j = 0, 1, 0, 1, 2, 1); g(1 − t) = −1 < 0 = max(g(1), g(t)) | as the Checks say | none |
| 2.2 tropical bounds (a), (b) | parameters {depth}; −m·depth | negate (depth, depth), multiply by m: (−m·depth, −m·depth); every closure rule preserves f ≤ f′ | holds | none |
| 2.3 valuation family | line, f = t²(1 + t); depth-0 control | x(f) = −2δ + x(1 + t) ≤ −2δ = g(x)(f) ≤ 0; mark gap −δ ≤ −δ; at a valuation centred at t = 1, x(t − 1) < 0 = W(t − 1) | holds; the control excludes g = x | none |
| 2.4(b) ideal values | line, f = t³ | N = 1, b = {t³}, b′ = {1}: N·r_x(f) = −3δ = b(x) − b′(x) | holds | none |
| 3.1(c) Cartier filtration | the bound C ≤ B(1 − 1/p) with B = 2C + D + E; cusp, s = {t} | p = 2: B/2 ≥ C; d²t = t⁵ ∈ A, so t ∈ S₀ although t ∉ A; d³t = t⁷ ∈ A | holds | none |
| 3.2 uniform spanning, both forms | U = span{1, t}; h_c = −ord_(t−c); U = 0 | h(a + bt) = max(h(a), h(bt)) gives t = {1, t}; the sublevel −1 of h_c is k·(t − c), so infinitely many c need infinitely many lines; U = 0 gives t = ∅ | holds; orthogonality is needed | none |
| 3.3 bounded expansions, both forms | p = 2, 3; N = 0, 1, 2 | q = 2, 2, 4 ≤ 2, 4, 6 and q = 3, 3, 3 ≤ 3, 6, 9; q > N in each case | holds; the bound is attained at N = 0 | none |
| 4.1 frames | one-axis anchored frame | weights (0, −δ), I_x = {j₀, m}, m = 1 | holds | none |
| 4.2 refinement | deg (−1, −1), radii halved; axis example | weight −2 → −1, so not a refinement; active sets {j, 2} → {j, 1} | (b) holds on J only, as stated | none |
| 4.3(a) subdivision | r = (1, 1), q = 2 on a = (−1, −1), b = (1, −1); J = ∅ control | remainders 0, 0 and axes 1, 1; s = 1; radii (0, 0, 2); weights −2, 0 unchanged; control: s = 0, radii (0, 0) | holds | none |
| 4.3(b) comparisons | d = e_(j₁) − e_m on the line | ⟨d, w⟩ = 0 − (−δ) = δ ≥ 0; character 0 − (−1) = 1 ≥ 0 | holds | none |
| 4.4 conflict count | δ = (−1, 2), ρ = (1, 1), r = (2, 1) | ⟨δ, ρ⟩ = 1; s = 1/2; radii (0, 1/2, 1/2); new character (−1, 2, 0); count 1 → 0 | holds | none |
| 4.5 ample frames | monoid of (−1, −1), (1, −1); E = {0, e₁} | θ = (−2, −4) = 3a + b; θ − 2e₁ = (−4, −4) = 4a; L_x has index 2 and e₁ ∉ L_x; anchored θ = (−1), π = e_m, λ = −e_m gives shifts e_m + e_(j₀), e_m, 2e_m + e_τ | ample without an ample degree, as the Check says | none |
| 4.6 index pair | the frame above; X = ∅ | old index 2; new generators (1, 0, 0), (0, 1, 0), (−1, −1, −1) have \|det\| = 1, so the pair goes (2, 1) → (1, 1); X = ∅ gives (0, 0) | holds | none |
| 4.7 ample refinement | T = ∅; one-axis anchored frame with D = ∅ | θ = (), π = 0, shifts e_i ≥ 0; θ = (−1) | holds; no hidden nonempty-axis hypothesis | none |
| 5.1 compatible frames | z = (1, t, t), deg (0, 0, −e_τ), ρ = δ | weights (0, 0, −δ); mark value −δ = weight; ρ = 0 exactly when δ = 0 | holds | none |
| 5.2 scalar and vector bounds | D = {0, e_m}, Y = {m}; Y = {j₁} control | ⟨e_m, w⟩ = −δ ≤ 0 and ≤ −δ; vector bounds −1 ≤ 0 and −1 ≤ −1. With Y = {j₁}, z_m = t needs a_m ≥ 1 with p ∣ a_m and a_(j₁) ≥ 0 with a_(j₁) + a_m = 1: impossible | holds; the control fails, as the Check says | none |
| 5.3 scalar bounds | line, Z = {1, t} | denominator 1: x(lead 1) = 0 = r_x(1) = weight, so active | holds | none |
| 5.4 anchored presentation | line | axes 1 + 2·2 = 5; radii δ on M and b_t, 0 on the three {1} axes; character of t is e_(b′_t) − e_(b_t), weight −δ = r_x(t) | holds | none |
| 5.5 ample presentation | line | comparison e_(j₁) − e_m as in 4.3(b); θ = −1, π = e_m, λ = −e_m | holds on the same presentation | none |
| 6.1 values of monomials | line | x(z^π) = x(t) = −δ = ⟨θ, ρ⟩; t² = z^(e_(j₁)+e_m) has −2δ < −δ | holds | none |
| 6.2 centre and saturation | line, R = k[t]_(t) and k[t]_(t−1) | character equation a_m = a_τ + 1 gives C = (t); at (t), u = (t, 1, t); at (t − 1), t is a unit and depth = 0 for the dominating valuation | support and saturation agree | none |
| 7.1 expansions with characters | line at the origin | P = {m, τ}, \|P\| = 2 = 1 + 1; z_(j₁) = z^(e_m+e_τ), character −1 + 1 = 0 | holds | none |
| 7.2 Frobenius generators | line at the origin; p = 2, 3 | B = {m}, Q = {τ}, \|Q\| + \|T\| = 2 ≤ \|P\| = 2, P ∖ I_x = {τ} ⊆ Q; (y⁻¹)^p·y^(p−1) = y⁻¹ | holds | none |
| 7.3 resolving centre | line; k = 𝔽_p(s) control | cotangent dimension 1 = trdeg = \|Q\|; boundary (u′_τ^(−β_τ)) = (t); R^p[t] ⊆ 𝔽_p(s^p)(t), which misses s | holds; perfectness is needed | none |
| 7.4 finite-cover resolution | A = K = k, G = M = {1} | n = 0, depth 0, no axes, C = A, P = Q = ∅, boundary the unit ideal | holds | none |
| Lean context | all 63 `#check` outputs | binders listed under "Elaborated signatures" | present | instance binders from replacement 1 only |

## Unresolved

- **Licence (for the human reviewers).** The accepted review's question carries over: the semilinear supplier signatures in PurityForFlatCohomology §5.11 adapt OAI26lib `LinearAlgebra/Semilinear.lean`, and the source repository is Apache-2.0. A person should decide what attribution is needed. No source code is copied in this roadmap's files.
- **Merge order.** ResolutionInPositiveCharacteristic must merge first (see Dependencies).
- **Main has moved.** `roadmaps resolve` read main at `1fa9a99`, while this branch is based on `53d7dd4` plus the additions. Nothing in this folder depends on the newer commits.
- **The p-basis notion in §0.27.** The DerivedDeRhamCohomology §0.27 addition defines its own ring-level p-families (`DerivedDeRham.pMonomialSum` and the rest), because Tau Ceti has p-bases of fields only. It is outside this folder and was accepted with the package.
- **Suspicious text.** None found in the files read.
- **Ownership against open pull requests** was checked with the tools, against all open heads.

## Filed text

"Part II" is ResolutionInPositiveCharacteristicPartII and "Part I" is ResolutionInPositiveCharacteristic. The board placed Part I's text under ResolutionInPositiveCharacteristic, whose §§3.1–3.3 hold what the filing calls Part I §5, with its sections added to LocalUniformization (§2.6) and SchemeAndStackFoundations (§4.26). Part II comes later in the merge order, so its vocabulary (§§1(a), 2, 3, 8) is stated here in Layers 1–2, as the accepted design's records `graded-marked-vocabulary` and `valuation-family-vocabulary` say.

| Filed section | Where in the roadmap | Disposition |
|---|---|---|
| §1(a) presentations | 5.1 | same |
| §1(b) Cox frames, bounds, anchored | 4.1 | same, over any set of points and any linearly ordered ℚ-vector space |
| §1(c) compatible, with its claim | 5.1 | same |
| §1(d) Cartier expansions, scalar and vector bounds, anchored frames | 5.2 | same |
| §1(e) refinement, comparisons | 4.2 | same |
| §1(f) ample monomials and degrees, active lattice | 4.5 | same |
| §1(g) covering, scalar bounds of a family | 5.2 | same |
| §1 Needs: Part II §§1(a), 2, 3, 8 | Layers 1–2 (1.1–1.4, 2.1–2.4) | moved: stated here, Part II being a consumer |
| §2(a′) | 3.2 (form with Γ fixed, and the form with t chosen before Γ) | reworded; the filed form stays a target beside the more general one, with T2 status |
| §2(a) | 3.3 (both forms), filtration in 3.1(c) | reworded; the filed form stays a target, with T2 status |
| §2(b) | 5.3 | same (T1 given 3.3) |
| §2(c) | 5.4 | same (T1 given 2.4 and 5.3) |
| §2 Needs: A-PFC "to PurityForFlatCohomology §5.6" | PurityForFlatCohomology §5.11 | moved to a new section of the same roadmap and layer: §5.6 is Katz's fixed-basis theorem, a different statement |
| §2 Needs: A-DDR (Part II's addition to DerivedDeRhamCohomology §0.23) | DerivedDeRhamCohomology §0.27 | moved: its clauses (e), (g) are §0.27(a)–(c) |
| §3(a) rays, subdivisions | 4.3 | corrected: F03 (filed "when ∗ is active, every active index was active before"; now "every old index active for F′ was active for F") |
| §3(b), (g) | 4.3(a), (b) | same |
| §3(c) | 4.4 | same |
| §3(d), (f) | 4.5(a)–(d) | same |
| §3(e) | 4.6 | same |
| §3 Needs: CCS §§3.1–3.2 | 4.6, comparison and Check | cited: ConeComplexesAndSubdivisions §§3.1–3.2 (comparison only, as filed) |
| §4(a) | 4.7 | same |
| §4(b), (c) | 5.5 | corrected: F05 (filed route "a ≥ 0 off the new active set (within the old inactive set)"; now the indices of J inactive for the new frame lie among those inactive for F₀) |
| §5 preamble, (a), (b) | Layer 6 preamble, 6.1, 6.2 | same; "K essentially of finite type" in §5(b) is derived (1.2(b)) |
| §5 Needs: Part II §2; Part I §5(b) | 1.3(c); ResolutionInPositiveCharacteristic §§3.1–3.3 and LocalUniformization §2.6 | moved down; Part I's text followed to the name it has now |
| §6(a), (b), (c) | 7.1, 7.2, 7.3 | same |
| §6 Needs: A-DDR; Part I §5 | DerivedDeRhamCohomology §0.27; ResolutionInPositiveCharacteristic §3.3, SchemeAndStackFoundations §4.26 | moved and followed, as above |
| §7 | 7.4 | same: k perfect of prime characteristic p, K essentially of finite type, finite cover, resolving centre; status T1 given 5.4, 5.5, 7.3 (filed §§2(c), 4(c), 6(c)) |
| §7 Needs: Part II §§2, 3; Part I §5(c) | 1.2, 2.3; ResolutionInPositiveCharacteristic §3.3 | moved down and followed |
| Why it matters (end goals) | Summary, first two sentences | reworded |
| Statuses | each section's *Status* line | same |

The port changed none of these dispositions. Its Lean changes (Tau Ceti p-bases, Mathlib's infinitesimals, `CharP K p`) restate the same hypotheses on library carriers.

## Beyond the filed text

- The added sections of suppliers, which the filing wrote into its Needs: PurityForFlatCohomology §5.11 (stated in general form) and DerivedDeRhamCohomology §0.27.
- Layers 1–2 as statements of this roadmap. These are Part II's vocabulary moved down, with their Checks.
- The route of 1.3(c) through Mathlib's Hahn embedding into ℝ*. OAI26lib uses its own value field instead.
- Completed routes for the statements filed as T2: 1.4, 2.4, 3.1–3.3, 4.4 and 4.5.
- The more general forms of §2(a′) and §2(a), which choose the finite data before the value group.
- Eight headline signatures in `Suggested.lean`, with the restated supplier predicates.
- In this port: Cartier frames are built on Tau Ceti `TauCeti.IsPBasis` (with `TauCeti.IsPBasis.fintypeBasis` and Mathlib `RingHom.rangeRestrictFieldEquiv`), and infinitesimality uses Mathlib's `ArchimedeanClass.mk`.

## Doubts about the filed text

- **A redundant hypothesis.** "K essentially of finite type over k" in the filed §7 follows from the marked algebra (1.2(b)). It is kept in 7.4 and in its Lean statement as filed.
- I opened no new locator of the named development in this port, and the statuses stay as filed. The accepted review opened every locator of the sampled sections at OAI26lib commit `25d68c0` and found the statuses borne out.


Pull request: #7897 (roadmap/resolution-in-positive-characteristic-part-v at 4c4c733)
