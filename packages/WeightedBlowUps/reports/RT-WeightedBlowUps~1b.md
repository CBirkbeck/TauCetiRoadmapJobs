<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27554#issuecomment-7510519070 -->
Red team round 1 pass b (claude) of b813be1

Verdict: needs_changes

**Source independence:** 16 passages compared with 6 sources (0.1 route, 0.5 definitions, 1.1 functor of points, 1.2 diagonal, 2.1 bundle stacks, 2.3 cyclotomic stacks, 3.1 Rees algebras, 4.6 charts, 5.1 valuative ideals, 5.3 closure, 6.1 chart, 6.5 centres, 7.1 definition, 7.3 transforms, and the docstrings of the first and last theorems), none shared beyond what a definition forces (longest run about 9 words, the definition of a centre against `abramovich-temkin-wlodarczyk2024` line 433); largest share abramovich-temkin-wlodarczyk2024, 33 of about 123 locators; contents compared with abramovich-temkin-wlodarczyk2024 (its §2 valuative ideals and centres, then §3 Proj, Rees algebras, local equations, toric picture): independent, the README puts graded rings, Proj and Rees algebras first and centres last. Layer 7 alone draws on one source (Abramovich–Quek §§2.1, 2.3, 2.2, 3.1 for 7.1–7.5), in a different order and with 7.1 → 7.2 → 7.3 forced by the `*Needs:*` lines.

**Research link:** Layers 3–6 are the Rees algebras, valuative `ℚ`-ideals, centres and weighted blow-ups on which Abramovich–Temkin–Włodarczyk (2024) and Quek (2022) build weighted resolution of singularities; Layer 7 is the multi-weighted blow-up of Abramovich–Quek (2024); Layer 2 the weighted projective stacks of Abramovich–Hassett (2011). Rests on the README summary and those four texts.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The docstring of `exists_iso_weightedProj_smul` says that `𝒫(d w)` and `𝒫(w)` are not isomorphic for `d ≥ 2`, which is false at the generality the theorem is stated in

   A reader of `Suggested.lean` takes the last sentence of that docstring (lines 87–88) as holding for
   the binders of the theorem: any commutative ring `R` and any `w : Fin (n + 1) → ℕ`. It fails there in
   two ways. For `R = 0` both stacks are empty. For `w = 0` (allowed: README 2.2 says positivity of the
   weights is not used for the scheme statement) every variable has degree `0` for `w` and for `d w`, the
   irrelevant locus is everything, and both stacks are empty again; so they are isomorphic for every `d`.
   README 2.2, last item, has the correct statement ("over a nonempty `S`", weights positive by 2.1,
   generic stabilisers `μ_{d·gcd(w)}` against `μ_{gcd(w)}`). Smallest repair: in the docstring write "For
   `R ≠ 0` and positive weights the weighted projective stacks `𝒫(d w)` and `𝒫(w)` are not isomorphic
   for `d ≥ 2`; …". Tested on the two instances: both are now excluded, and for `R ≠ 0`, `w > 0` the
   generic stabilisers have orders `d·gcd(w) ≠ gcd(w)`.

One finding (P2, a false sentence in a docstring), three small corrections, two format notes. Every
stated result of `Suggested.lean` and every README target I could test is true as stated.

## C01 — The route of 0.1 for the submonoid proves Noetherianity of `A_N` only for a saturated `N`

The last sentence of the route (README line 132–134) applies Gordan's lemma to the preimage of the
*saturation* of `N`, as the source does ("may assume saturated", `brenner-schroer2003` line 334); that
gives finite generation of `A_{N^sat}`, not of `A_N`, and the theorem (and
`isNoetherianRing_subring_of_fg`) is stated for every finitely generated `N`. Instance: `A = k[x]`,
`M = ℤ`, `N = ⟨2, 3⟩`: the saturation is `ℕ` and the route yields `k[x]`, while `A_N = k[x², x³]`. The
statement is true for every finitely generated `N`, by a route that needs no saturation: with
`φ : ℕ^I → M` the degree map of a finite homogeneous generating family and `ψ : ℕ^J → N` a surjection,
`{(n, m) ∈ ℕ^I × ℕ^J : φ(n) = ψ(m)}` is the set of nonnegative points of a subgroup, hence finitely
generated (Gordan), and its projection to `ℕ^I` is `φ⁻¹(N)`; on the instance this gives the
generators `2, 3` of `φ⁻¹(N) = {0, 2, 3, …}`. Replace "the preimage of the saturation of `N`" by this
sentence. (The other way, `A_{N^sat}` finite over `A_N` and Eakin–Nagata, would need a theorem I do
not find in the pinned Mathlib.)

## C02 — In 6.3 the two Quek locators stand on the wrong item

The first item of 6.3 (the coarse space is the classical weighted blow-up; README lines 1125–1127)
cites "Quek, text after Lemma 4.2, Lemma 4.3". Those places say that the principal ideal `(u)`
descends to the exceptional ideal and that the pulled-back exponent is the exponent of that ideal
(`quek2022` lines 940–941 and 955–957); they say nothing about coarse spaces. They support the last
item of 6.3 (the preimage of `γ` is `v(u)`), which cites only Abramovich–Temkin–Włodarczyk §3.4. Move
the two Quek locators to the last item; the first keeps Abramovich–Temkin–Włodarczyk §3.4, which does
state the coarse-space claim (`abramovich-temkin-wlodarczyk2024` lines 533–534).

## C03 — `isNoetherianRing_subring_of_fg` does not need `M` finitely generated

The instance `[AddGroup.FG M]` is the source's standing hypothesis, but the statement holds without
it: `N` lies in the finitely generated subgroup `M′ = ⟨N⟩`, and `A_{M′}` is Noetherian whenever `A` is
(for an ideal `J` of `A_{M′}`, `JA ∩ A_{M′} = J` by the projection, so chains of ideals of `A_{M′}`
inject into chains of ideals of `A`); then apply the theorem to `A_{M′}`. Would the author keep the
hypothesis for agreement with the source, or drop it from the second theorem (README 0.1 and Lean)?
Either is true; the first equivalence does need it (N02).

## N01 — Two "Dependencies" paragraphs disagree with the `*Needs:*` lines of their layer

Layer 0 says "0.5 needs all of them" while 0.5 lists 0.1–0.3 and not 0.4; Layer 5 lists
IntegralClosureOfIdealsAndReductionsPartII §§6.2, 6.7, 7.2–7.4, 11.4, 12.10 while 5.3 also uses §6.1.

## N02 — A negative control for the hypothesis of 0.1 would be cheap

For `M = ℚ` and `A = k[ℚ]` every nonzero homogeneous element is a unit, so the homogeneous ideals are
`0` and `A` (chain condition holds) while `A` is not Noetherian: finite generation of `M` is needed in
the equivalence. A suggested Check, nothing more.

## The pass: `Suggested.lean`

Five theorems, no definitions, no section variables (all binders are in each signature). I compared
the elaborated type of each with its README statement; nothing lost, nothing to change. I ran no Lean.

| Declaration (layer) | Instances tried and values | Result |
|---|---|---|
| `isNoetherianRing_tfae` (0) | `M = 0`: `A = A₀`, three clauses coincide. Zero ring: all true. `k[x, y]`, degrees `1, −1`: `A₀ = k[xy]`, generators `x, y`. `M = ℚ`, `A = k[ℚ]` (outside the hypothesis): chain condition true, Noetherian false. Not in Mathlib: only `GradedRing.GradeZero.isNoetherianRing`, for canonically ordered index monoids | true; headline |
| `isNoetherianRing_subring_of_fg` (0) | `Subring.closure (⋃_{m∈N} A_m) = ⊕_{m∈N} A_m` since `0 ∈ N` and `N + N ⊆ N`. `N = ℕ ⊆ ℤ` on `k[x, y]`: `k[xy, x]`. `N = ⟨2, 3⟩`, `k[x]`: `k[x², x³]`. Non-f.g. `N = {0} ∪ {a ≥ 1}` in `ℤ²`: `k + x·k[x, y]`, `𝔪/𝔪² ≅ x·k[y]` infinite-dimensional | true (C01, C03) |
| `exists_iso_weightedProj_smul` (2) | `w = 0`: both `Proj` empty. `w = (0, 1)`: both `Spec R[x₀]`. `w = (1, 2)`, `d = 2`: `P(2, 4) ≅ P(1, 2) ≅ ℙ¹`. `d = 0` excluded by `hd`: left side empty, right side not. Elaborated equation: `e.hom ≫ toSpecCoeff (… w) = toSpecCoeff (… (d • w))`. No Veronese isomorphism of `Proj` at the pins, so not one library lemma | true; docstring R01 |
| `exists_proj_coeffSubalgebra_iso_proj_reesAlgebra` (4) | `I_n = 0` (`n ≥ 1`): both empty. `I_n = A` for even `n`, `0` for odd (not decreasing): `e = 2`, `Proj A[t²] = Spec A = Proj A[t]`. `I_n = (x^{⌈n/2⌉})`: `e = 2`, `I_{2r} = (x)^r`, `d = 1` fails (`I₂ ≠ I₁²`). Multiples: `I_{r·ke} = I_e^{rk} = (I_{ke})^r`. Weights `(1, 2)`: `I₂ = (x², y)`, `I_{2r} = (x², y)^r` | true; headline |
| `isIntegral_coeffSubalgebra_iff` (5) | `R = A`: right side forces `f_n = 0`, closure of `A` in `A[t]` is `A`. `A` a field: only `V = K`, condition "some `I_m ≠ 0`", and `A[t]` is integral over `A[t^m]`. `A[It]`, `I = (x, y)`, `v(x) = 1`, `v(y) = 2`: `g = x` works, `g = y` does not (existential). Both directions through `e` with `I_{me} = I_e^m`: `g ∈ I_m ⇒ g^e ∈ I_e^m ⇒ e·v(g) ≥ m·v(I_e)`; `I_e` finitely generated so the minimum is attained. Multiplicative: `v(f)^m ≤ v(g)^n` | true; headline |

Headlines of the README: the Noetherian criterion (stated, two theorems); coarse spaces (`Proj` half
of the weighted projective case and the affine form of 4.5 stated; the stack statements and the global
form named as not statable, with the missing carriers); the model over any base (not statable,
named); Rees algebras and valuations (ring form stated; the correspondence named as not statable).
No statable headline is absent and nothing is padding.

## The pass: README targets

| Section | Instances and values | Result |
|---|---|---|
| Conventions | `t·(x, y) = (tx, t²y)` at `(0, 1)`: `t² = 1`, `μ₂`. `𝒫(d)`: `x` trivialises `𝒪(d)`. Chart `x′₁ = 1`: `u` of weight `−1`, `ζ·u = ζ⁻¹u` | sound |
| 0.1 | see table above | sound (C01) |
| 0.2 | `A = A₀`: trivial action. `R[x^{±1}]`: invariants `R`. `ℤ → ℤ/d` on `R[x]`: invariants `R[x^d]` | sound |
| 0.3 | `(I + J)₀ = I₀ + J₀` for homogeneous ideals. `ℤ[i]` mod 2: `i ≡ −i`, invariants `𝔽₂[ε]/(ε²) ≠ 𝔽₂`. `μ₂` on `ℤ[x]`: `ℤ[x²] ⊗ 𝔽₂ = 𝔽₂[x²]` | sound |
| 0.4 | inverse `[y]v^α ↦ y r^{−k}` well defined when `a` has infinite order. `ℤ[x^{±1}]`, `deg x = d`: `Bμ_d`. `M = ℤ/2`: `Spec k → 𝔾_m`, not an isomorphism | sound |
| 0.5 | `(A_{fg})₀ = (A_f)₀[(gⁿv⁻¹)⁻¹]`: `a/(f^i g^j) = (a g^{nk−j}/(f^i v^k))/(gⁿ/v)^k`. `ℕ`-grading: degree `0` relevant iff nilpotent. `k[X, Y]`, degrees `±1`: doubled origin. `n = 0` in the gluing: `k[y/x] ≠ k[(y/x)^{±1}]` | sound |
| 1.1–1.5 | `𝒪_X[T]`, `deg T = 2`: `Bμ₂`, relative `Proj` is `X`. Degrees `2, 3`, both coordinates nonzero: `gcd = 1`. Diagonal: `s^d`, `s^{−e}` in the image, `1/g = s^e·(\text{image})`. Functoriality: `S/R₊S` finite over `S₀`, graded Nakayama gives `S` finite over `R`. `k[u, z]`: `𝔸¹`, not proper. `B𝔾_m`, `Sym ℒ`: isomorphism | sound |
| 2.1–2.3 | `𝒫(d) = Bμ_d`, `P(d) = Spec ℤ`. `𝒫(2, 4) → 𝒫(1, 2)`: `(L, s) ↦ (L², s)`. `d = 0`: empty. `B(ℤ/2)` over `𝔽₂` not cyclotomic. `𝒫(4, 6)` and `4a³ + 27b²` | sound |
| 3.1–3.5 | `⌈√m⌉ + ⌈√n⌉ ≥ ⌈√(m+n)⌉`, and `⌈√(rd)⌉ ≠ r⌈√d⌉` for large `r`. `t⁻¹ = g t^{n−1}/f`. `u·I_{n+1}t^{n+1} = I_{n+1}tⁿ`, quotient `I_n/I_{n+1}`. Dividing an equation of `f t^{n+1}` by powers of `t`. `(xy t)² = x²t·y²t`. `(εtⁿ)² = 0` | sound |
| 4.1–4.7 | `I_n = (x^{⌈n/2⌉})`: `I^ext = k[u, x′]`, `[𝔸¹_u/μ₂]`, `2E = V(x)`. Line `y = 0`: total against strict transform. Monomial closure: `(x^b t^m)^{Nℓ}` is a multiple of a product of the `x^v t^ℓ`. `(x², y³)^{1/6}`: `𝔞₆ = (x², xy², y³)` | sound |
| 5.1–5.4 | `γ = (x^{1/2}, y^{1/3})`: `I_{6γ} = (x³, x²y, y²)`, `xy` out since `5 < 6`. `x ↦ x²`: `f⁻¹(x^{1/2}) = (x)`. `(x², y²)`, `c = 1/2`: `(x, y)`. `k[X², Y²] ⊆ k[X, Y]`. Normal `Y`, `(f)`: `I_{m·v(f)} = (f^m)` | sound |
| 6.1 | `x^b t^m = x′^b u^{w·b−m}`. `I_{cw,m} = I_{w,⌈m/c⌉}`. `k = 0`: zero Rees algebra, empty. `k = 1`: `[𝔸¹_u/μ_w]` | sound |
| 6.2 | Filtration of `ℤ[X]/J` by `ℤ[X]/(X_T)` (monomial annihilators). `a^p − s − u^p x′`: all partials vanish on `u = 0`. `x = a + a^p + a^{p+1}`: `dx = (1+a)^p da`, `x(−1) = −1`, slice singular at `(−1, −1)`. `(2, 3)`: `y² − x³ ∈ (x³, x²y, y²)`. Smoothness over a perfect field: where some `x_j` is a unit the algebra is the unit one, where all vanish `x` is smooth | sound |
| 6.3–6.5 | `min_j v(x_j)/w_j = v(u)` on `W_i`. `k = 1`: strict transform of `V(x₁)` empty. Indices `det((1,2),(0,1)) = 1`, `det((1,2),(1,0)) = −2`. `(x², y³)`: `ℓ = 6`, `w = (3, 2)`. `(x^{1/2}, y^{1/2})`: `ℓ = 1/2` | sound (C02) |
| 7.1–7.5 | `(x², y²z, z³)`: facets through `(2,0,0), (0,2,1), (0,0,3)` give `(3, 2, 2)`, `N = 6`; `(2,0,0), (0,2,1)` and `e_y` give `(1, 0, 2)`, `N = 2`; the other two candidates fail at the third vertex. Vertex `(2,0,0)`: rays `e_y, e_z, u₁, u₂`; stabiliser `s³t = 1`. `x² + z = u₁²u₂²(x′²u₁⁴ + z′)`. `𝔞 = (y, z)`, `I = (x)`: weak = proper = `(x′)`. `k[a, c]/(ac)`: `c(a + cx′u) = c²x′u`, and `a·h(0) = c²x′` impossible modulo `a`. `w = (2, 4)`: `b·(1, 2) = w`. `n = 1`: `b̃ = d/gcd(d, 1) = d`. `b̃` unchanged under `ℓ ↦ rℓ` | sound |

## Dependency check

`depcheck: 47 roadmaps, 208 edges, 0 problem(s)` — no UPWARD, CYCLE or `moved:` line. The merge order
places WeightedBlowUps directly after ConeComplexesAndSubdivisions, its last supplier.

## Verified sound

- Declarations read: 5 of 5, each against its README statement and the elaborated signature.
- Targets read: all 39 numbered sections, the conventions, scope and supplier contracts; every line.
- Checks tested: all 90 Check bullets read against the theorem of their section, and every one
  that carries a computation recomputed (the values are in the tables above); none false, none
  vacuous.
- Locators verified against the texts (about 70): Brenner–Schröer §2 opening, Lemma 2.1, Definition 2.2 and
  the text around it, Lemma 2.4, Proposition 2.5, Lemma 2.7, Example 2.8, §3 opening, Propositions
  3.1, 3.2; Quek Definition 2.5 and after, Definition 2.7, Lemma 2.8, Proposition 2.9, Corollary 2.11,
  Notation 2.12, §4.1 (a)–(e), §§4.2–4.4, Lemmas 4.1, 4.3, 4.6 (i); Abramovich–Temkin–Włodarczyk
  openings of §§2, 3, §2.1, Definition 2.2.1, §2.3, Definitions 2.4.1, 2.4.3, Remark 2.4.2, Lemma
  2.4.4, §§3.1, 3.2, Definition 3.3.1 and the note after it, §§3.4–3.6, Lemma 3.4.1; Abramovich–Quek
  Definitions 2.1, 2.5, Remarks 2.2–2.4, 2.6, 2.9, 2.12, 2.19, Examples 2.10, 2.11, 2.20, Definitions
  2.13, 2.17, 2.18, 3.1, 3.4, Lemma 3.2, Remarks 3.3, 3.5, 3.9–3.11, §3.1.1, Lemma A.1;
  Abramovich–Hassett §1.5, the text after Definition 2.1.1, Definition 2.1.2, Lemma 2.1.3, Definition
  2.3.1, Lemma 2.3.6; Alper Theorem 4.16 (i)–(iii); Quek–Rydh Propositions 1.5.1, 1.6.1 (i), (iii),
  (vi), Remark 3.2.4. The published numberings named in the References are the ones used.
- Library declarations looked up at the pins (about 35): all those of "From Mathlib" and "From Tau Ceti" that
  carry a name, among them `TauCeti.coeffSubalgebra`, `TauCeti.coeffSubalgebra.grade`,
  `reesAlgebra.grade`, `reesAlgebra_eq_coeffSubalgebra`, `AlgebraicGeometry.Proj.toSpecCoeff`,
  `AlgebraicGeometry.Proj.isPullback_baseChange`, `TauCeti.GradedAlgebra.exists_grade_mul_eq_pow` (it
  does give every multiple of `e`), `TauCeti.Comodule.isInternal_weightSpace`,
  `CategoryTheory.CommMon.relativeSpec`, `relativeProj`, `isProper_relativeProjToBase`,
  `TauCeti.Toric.Fan.starSubdivisionAlong`, `IsLocalization.integralClosure`,
  `TensorProduct.toIntegralClosure_bijective_of_smooth`, `GradedRing.GradeZero.isNoetherianRing`,
  `SetLike.GradeZero.instAlgebraSubtypeMemOfNat`. All exist with the stated content. The three
  `TauCeti.*` imports exist and are each used.
- Sibling citations checked (17 roadmaps, 52 sections; headings all resolve, on main or at the open
  head for IntegralClosureOfIdealsAndReductionsPartII, LocalUniformization,
  ConeComplexesAndSubdivisions): content read for SchemeAndStackFoundations §§0.3, 1.23 (with the
  Checks cited from §§0.3, 1.21, 1.23), EquivariantIntersectionTheory Conventions 2–3, §§0.1, 1.4, 3.2,
  IntegralClosureOfIdealsAndReductionsPartII §§5.2, 6.1, 6.2, 6.4, 6.7, 7.2–7.4, 11.4, 12.10 (with the
  Checks cited), LocalUniformization §1.2 (truncation clause), ConeComplexesAndSubdivisions §§3.3, 7.2
  (the multiplicity-2 cone), WeilConjectures §6.2 (support criterion), GroebnerGeometry §4.2,
  DerivedDeRhamCohomology §1.16 (grading reversed, as the README says), GroupSchemesOverABase §§1.4,
  1.6, AlgebraicVectorBundles §4.1, AlgebraicModuliForArithmeticGeometry §4.1, HyperellipticCurves
  §0.2, NeronModelsAndSemistableAbelianVarieties §4.8. No supplier is later in the merge order and
  none is on the forbidden list.
- Gaps: the three slugs agree between the plan and the README; each `needs` is a single precise
  statement; §1.23 on main has `finite_quotient_coarse` for finite groups only and §0.1 of
  EquivariantIntersectionTheory has `homogeneousUnitDegrees` for `ℤ` only, so neither asks for what
  exists.
- Policy: the pull request changes only the package folder; no pull-request numbers, process words,
  `lemma`, `set_option`, extraction line numbers or machine paths in the README, the Lean file or the
  manifest.
- Ownership: searched the roadmaps on main and the open heads for cyclotomic stacks, idealistic
  exponents, valuative `ℚ`-ideals, weighted projective stacks, multihomogeneous spectra and good
  moduli spaces; no second owner. The open roadmaps that mention weighted blow-ups
  (IntegralClosureOfIdealsAndReductionsPartII, LocalUniformization) name them as consumers' objects.

## Not verifiable

- Olsson §10.2.7, Mumford–Fogarty–Kirwan (Definition 0.6, Theorem 1.1, Amplification 1.3) and
  Włodarczyk 2023: recorded as uncertified, no text; cited by locator only.
- Alper, Definition 4.1: the theorem 4.16 was read, the definition's number was not located in the
  extraction.
- Elaboration: I ran no Lean; the comparison used elaborated signatures produced beforehand, not by me.
- AdicCoefficientsAndComparisonsPartII §§PA.1.4, PA.1.5 and StableReduction §2.5: headings and the
  sentences naming compactness, restriction maps, base change and Veronese invariance were found; the
  full sections were not read.
- Ownership against the open pull requests that each carry many roadmap folders: searched by phrase
  through the index only; their files were not opened one by one.

## Source issues

- **Gap** in brenner-schroer2003 at Lemma 2.4, proof of the last assertion, printed page 8: the source says the submonoid may be assumed saturated, with no reason; it should apply Gordan's lemma to the fibre product of the two degree maps, or add finiteness over the unsaturated ring; affects the proof.
- **Error** in abramovich-quek2024 at Example 2.10, printed page 10: the source says every weighted blow-up of affine `n`-space is the multi-weighted blow-up with `b = gcd(w)`; it should require `n ≥ 2`, since for `n = 1` there is no exceptional ray; affects a stated result.

Source independence: 16 passages compared with 6 sources (0.1 route, 0.5 definitions, 1.1 functor of points, 1.2 diagonal, 2.1 bundle stacks, 2.3 cyclotomic stacks, 3.1 Rees algebras, 4.6 charts, 5.1 valuative ideals, 5.3 closure, 6.1 chart, 6.5 centres, 7.1 definition, 7.3 transforms, and the docstrings of the first and last theorems), none shared beyond what a definition forces (longest run about 9 words, the definition of a centre against `abramovich-temkin-wlodarczyk2024` line 433); largest share abramovich-temkin-wlodarczyk2024, 33 of about 123 locators; contents compared with abramovich-temkin-wlodarczyk2024 (its §2 valuative ideals and centres, then §3 Proj, Rees algebras, local equations, toric picture): independent, the README puts graded rings, Proj and Rees algebras first and centres last. Layer 7 alone draws on one source (Abramovich–Quek §§2.1, 2.3, 2.2, 3.1 for 7.1–7.5), in a different order and with 7.1 → 7.2 → 7.3 forced by the `*Needs:*` lines.

Research link: Layers 3–6 are the Rees algebras, valuative `ℚ`-ideals, centres and weighted blow-ups on which Abramovich–Temkin–Włodarczyk (2024) and Quek (2022) build weighted resolution of singularities; Layer 7 is the multi-weighted blow-up of Abramovich–Quek (2024); Layer 2 the weighted projective stacks of Abramovich–Hassett (2011). Rests on the README summary and those four texts.

## For the human reviewers

- Licence: Quek–Rydh, "Weighted blow-ups" (2022), is an unpublished manuscript held locally (`quek-rydh-weighted-blowups`); the README cites it for proof routes in 1.1–1.4, 3.3 and 4.2, each also written out.
- Licence: all ten certified sources have licence class `operator-local` in `sources.toml`; three (`olsson2016`, `wlodarczyk2023`, `mumford-fogarty-kirwan1994`) are uncertified and were not read.
- Scope: the main sources are refereed articles (Algebra Number Theory 2024, Algebraic Geometry 2022, Épijournal 2024, Pacific J. Math. 2003); nothing to flag.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b813be14dffaccd6a3485a0b941342854440a9f6", "job": "RT-WeightedBlowUps~1b", "model": "fable", "worker": "chris-x29"} -->
