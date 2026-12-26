<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46391#issuecomment-8094661985 -->
Red team round 2 pass a (claude) of 04f3586

Verdict: needs_changes

**Source independence:** 19 passages compared with 2 sources (OAI26BSD at its 9 locators and the four clauses of its Theorem 3.7; OAI26lib at the 10 definitions of EC/Atlas.lean), none shared beyond a run of five technical words; largest share OAI26lib, 14 of 15 locator paragraphs; contents compared with OAI26lib (its file EC/Atlas.lean, read, against sections 3.10–4.14): independent, one file being split over five sections; the order 1.3 → 2.5 → 2.6 → 2.7 → 3.8 → 3.10 → 4.11 → 4.12 → 4.13 → 4.14 is forced by the needs lines. The other 21 files of OAI26lib that the README cites were not read by this pass.

**Research link:** the sections state the elliptic input of the OpenAI Math Release preprint on the Birch and Swinnerton-Dyer conjecture (OpenAI, 2026) and of its formal library, whose proof of rank equals order of vanishing takes the existence statement 4.14(d) as a hypothesis; rests on the README's Summary and on OAI26BSD §§3.2–3.3 and OAI26lib EC/Atlas.lean, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for OAI26BSD and OAI26lib, both in the repository openai/math, unrefereed (the manuscript builds on that collection's arithmetic tensor geometry, its references [66], [67]). Field: number theory. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: the lowest rung cites pinned θ₁, ℘, ζ and point groups.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The comparison 1.3(d) of χ_n with the Weil pairing of ℂ/Λ_τ is a headline that is statable at the pins, and the reason `Suggested.lean` gives for leaving it out does not hold

   The Summary's first headline bullet (README line 7) ends "and it is the analytic Weil pairing of ℂ/(ℤ + ℤτ)", which is clause 1.3(d). The module docstring of `Suggested.lean` (lines 46–48) lists it under "Not stated here", because "the pinned libraries have no analytic Weil pairing of a complex torus (it is ModularCurvesPartII §1.5)". An implementer reading this concludes that the sign convention of χ_n, the one convention of Layer 1 that the other parts of the family rely on, cannot be tested against the library until ModularCurvesPartII is formalised. That is not so.

   ModularCurvesPartII §1.5 on main defines its e_N as "the Tau Ceti pairing e_N(S, T) = τ_S^*g_T/g_T" evaluated on the torsion points of the lattice curve, and proves the value exp(−2πi(ad − bc)/N) for it; it is not a second, analytic object. That pairing is at the pin: `TauCeti.Isogeny.weilPairing W N hN`, in `TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/MulByInt/WeilPairing/Basic.lean`, of type `Submodule.torsionBy ℤ W.toAffine.Point (N : ℤ) →+ Submodule.torsionBy ℤ W.toAffine.Point (N : ℤ) →+ Additive (rootsOfUnity N F)`, for an elliptic `W` over a separably closed field `F` with `[NeZero N]` and `hN : (N : F) ≠ 0`. The carriers on the complex side are at the pin as well: `PeriodPair.weierstrassCurve` with its instance `L.weierstrassCurve.IsElliptic` and `PeriodPair.weierstrassPoint`, both in `TauCeti/Analysis/SpecialFunctions/Elliptic/Uniformization.lean`, and `PeriodPair.nsmul_weierstrassPoint_eq_zero_iff` in `…/Elliptic/Torsion.lean`. So 1.3(d) can be written for every τ ∈ ℍ with no theta data: the earlier answer to this point, that the statement would need theta data fitting a curve through the isomorphism of 3.10(a), overlooks that `τ.periodPair.weierstrassCurve` is the curve of Λ_τ for every τ.

   The smallest repair is to state it and to drop the entry from "Not stated here". A form that uses only the declarations above (I ran no Lean, so the coercions are to be checked when it is elaborated): for `β`, `τ : ℍ`, `n` with `[NeZero n]`, points `P Q : RealTorus`, and `S T` in `Submodule.torsionBy ℤ τ.periodPair.weierstrassCurve.toAffine.Point (n : ℤ)` with `(S : _) = τ.periodPair.weierstrassPoint (periodCoord τ (torusLift P))` and the same for `T` and `Q`, the conclusion `gridPairing β n P Q = ((TauCeti.Isogeny.weilPairing τ.periodPair.weierstrassCurve n _ S T).toMul : ℂˣ)`. Tested on the instance of the README's own Check: n = 3, P = [(1/3, 0)], Q = [(0, 1/3)] gives c(P̃) = 1/3, c(Q̃) = τ/3; χ₃(P, Q) = e((0·0 − 1·1)/3) = e(−1/3), and ModularCurvesPartII §1.5 gives e₃(1/3, τ/3) = ζ₃⁻¹ in its first Check: the two sides agree, in this order of arguments. If elaboration shows an obstruction, the docstring names that obstruction instead of the present sentence.

**Summary.** One finding (P2): the comparison of the Weil pairing of the grids with the Weil pairing of ℂ/Λ_τ, which the Summary lists among the headline theorems, is statable at the pins and is absent from `Suggested.lean`, whose docstring gives a reason that does not hold. The round-1 finding (the dependency on a section of DeligneWeightsAndPurity that main does not have) is repaired, and the repair introduced no error. One format note. The mathematics of the fourteen sections, the seven Lean theorems and the supplier addition was recomputed and no stated result was found false.

Source independence: 19 passages compared with 2 sources (OAI26BSD at its 9 locators and the four clauses of its Theorem 3.7; OAI26lib at the 10 definitions of EC/Atlas.lean), none shared beyond a run of five technical words; largest share OAI26lib, 14 of 15 locator paragraphs; contents compared with OAI26lib (its file EC/Atlas.lean, read, against sections 3.10–4.14): independent, one file being split over five sections; the order 1.3 → 2.5 → 2.6 → 2.7 → 3.8 → 3.10 → 4.11 → 4.12 → 4.13 → 4.14 is forced by the needs lines. The other 21 files of OAI26lib that the README cites were not read by this pass.

Research link: the sections state the elliptic input of the OpenAI Math Release preprint on the Birch and Swinnerton-Dyer conjecture (OpenAI, 2026) and of its formal library, whose proof of rank equals order of vanishing takes the existence statement 4.14(d) as a hypothesis; rests on the README's Summary and on OAI26BSD §§3.2–3.3 and OAI26lib EC/Atlas.lean, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the test of published mathematics for OAI26BSD and OAI26lib, both in the repository openai/math, unrefereed (the manuscript builds on that collection's arithmetic tensor geometry, its references [66], [67]). Field: number theory. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: the lowest rung cites pinned θ₁, ℘, ζ and point groups.

## N01 — In "Relation to the manuscript" (line 446), Theorem 3.7 is cited as "(p. 25)", but its clause on the eigenvalue formula in four values of σ, which the same sentence describes, is printed on p. 26 (OAI26BSD line 1213, after the page break at line 1202); "pp. 25–26" would let a reader find it.

## Earlier findings, verified at this head

| earlier remark | state | witness at this head |
| --- | --- | --- |
| Round 1, passes a and b, F01: 4.11 and 4.13 need a §0.20 of DeligneWeightsAndPurity that main lacks | repaired | No "0.20" and no mention of the later roadmap remains in the README, the Lean file or the addition. Route of 4.11(a), line 337: "ℂ_p is separable … (Tau Ceti `PadicComplex.separableSpace`), hence second countable (Mathlib `UniformSpace.secondCountable_of_separable`), so #ℂ_p ≤ 𝔠 (Tau Ceti `TauCeti.mk_le_continuum_of_secondCountableTopology`); as a complete nontrivially normed field it has #ℂ_p ≥ 𝔠 (Mathlib `continuum_le_cardinal_of_nontriviallyNormedField`)". All four opened at the pin with these hypotheses (the instance in `TauCeti/NumberTheory/Padics/Complex/Basic.lean`; `[SecondCountableTopology X] [T0Space X] : #X ≤ 𝔠`; `[NontriviallyNormedField 𝕜] [CompleteSpace 𝕜] : 𝔠 ≤ #𝕜`). The needs lines of 4.11 and 4.13 and the Layer 4 Dependencies list them; DeligneWeightsAndPurity §0.5 stays and main has it with clause (ii) as used. Route of 4.12(a): "ℚ being perfect", and `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` is stated over a perfect field. |
| Pass a, C02: poles of ζ_Λ credited to EllipticFunctionsLiouvilleTheory §3.1 | repaired | Route of 2.4(c): "ζ_Λ(w) − 1/w is the locally uniform sum of the terms of the lattice points l ≠ 0 … (Tau Ceti `PeriodPair.hasSumLocallyUniformly_weierstrassZeta`), which `PeriodPair.weierstrassZeta_add_coe` carries to every lattice point"; the term at l = 0 is 1/(z − 0) + 1/0 + z/0² = 1/z, read in the declaration. |
| Pass b, C01: the addition's alternative route used two declarations its needs line lacked | repaired | The unit's needs line ends "for the alternative route Tau Ceti `PeriodPair.weierstrassSigma_two_mul`, `PeriodPair.logDeriv_weierstrassSigma`"; both exist at the pin. |
| Pass b, C02: the first route of 2.4(d) | repaired | "Tau Ceti `PeriodPair.exists_lattice_eq_smul_periodPair` gives c ∈ ℂˣ and τ ∈ ℍ with Λ = cΛ_τ"; the declaration reads `∃ (c : ℂˣ) (τ : ℍ), L.lattice = (c • τ.periodPair).lattice`. |
| Pass b, C03: the witness for flipped primes | repaired | Conventions, line 37: "for y² = x³ + 1 and ρ = −1 the prime 7 is flipped and 2√7·cos(θ_7 + π) = 4". |
| Passes a and b, N01: docstring of `latticeMultiplier` | repaired | "2.5: the multiplier μ(l, x) = ε(l)·φ(l, x)". |
| Pass a, C01 and pass b, N02: the needs line of 2.4 cites the added section by layer and in words | not changed; settled | The reason given holds: main's EllipticFunctionsLiouvilleTheory ends Layer 4 at §4.4, so a signed citation of §4.5 cannot resolve before the unit is applied. |
| Pass a, N02 and N03 | not changed; settled | Reasons read and accepted (an old Checks block of the supplier may not be edited; SpecialFunctionsTheta §1.1 defines θ₁, and §§1.1 and 4.1 are the filed citations). |
| Pass a, question on stating 1.3(d) | not settled | S01 above. |

No repair introduced an error: each declaration the repair added to a route was opened at the pin, and the contract lines added for them state what the declarations state.

## Verified sound

**Counts.** Declarations read: 38 of `Suggested.lean` (7 theorems, 31 definitions and structures) and the 1 declaration of the addition. Targets read: 14 sections with every clause, the Conventions with their 7 witnesses, the comparison with the manuscript and the added unit. Locators verified: all 9 of OAI26BSD against the text and its page breaks; the 30 names the README cites from OAI26lib EC/Atlas.lean. Checks tested: 44 of the README, 7 witnesses, 3 of the addition; none false, none vacuous. Supplier citations checked: 12 on needs lines, 9 in prose. Pinned declarations opened: 68 names resolved, 24 read with their hypotheses.

**Declarations of `Suggested.lean`.** Context: `namespace TauCetiRoadmap.EllipticCurveEnvironments`; one `variable (β : HamelProjection) (T : ThetaData)` inside `namespace ThetaData`, no instance variables. The elaborated types supplied for the 38 declarations were compared with the README: `xCoord`, `yCoord`, `periodicZeta`, `FitsCurve` take `T` only (they do not use β); the rest carry β explicitly; none has lost a hypothesis.

| declaration | README | instances and values computed | result |
| --- | --- | --- | --- |
| `RealTorus`, `torusProj`, `torusLift`, `planeArea` | Conventions, 1.1 | `AddCircle.equivIco 1 (−1/2)` has values in [−1/2, 1/2); area((1, 0), (0, 1)) = 1·1 − 0·0 = 1 | agree |
| `HamelProjection` | 1.3(a) | nz ∈ ℤ² gives nβ(z) = β(nz) = nz, so β(z) = z; nβ(z) ∈ ℤ² then gives β(β(z)) = β(z) | agrees |
| `hamelPhase`, `gridPairing` | 1.3(b), (c) | φ((1, 0), (0, 1/2)) = exp(πi/2) = i; l = (0, 1) and (−1, 0) give area(βx, l) = u(βx) and v(βx) | agree |
| `gridPairing_perfect` | 1.3(c) | lifts (i′/n, j′/n), (k′/n, l′/n): exponent 2n·(k′j′ − l′i′)/n², so χ_n = e((jk − il)/n) for any representatives; χ_n^n = e(k′j′ − l′i′) = 1; lift of P + Q differs from P̃ + Q̃ by l ∈ ℤ² and φ(R̃, l)^(2n) = e(n·area(R̃, l)) = 1; n = 3, (1, 0, 0, 1): e(−1/3); n = 1: 1 | true as typed for every β |
| `normalizedTheta`, `thetaLogDeriv` | 2.4(a) | e(−w/2)(1 − e(w))/(−2πi) = sin(πw)/π; `jacobiThetaOne (z τ : ℂ)` has the argument order used; multiplier at τ from `jacobiThetaOne_add_lattice` at (m, n) = (0, 1): −e(−τ/2)e(−w); L(w + τ) − L(w) = −2πi; value 0 at zeros by division by zero | agree |
| `TorusBichar`, `ThetaData`, `periodCoord`, `periodCoordInv` | 1.2, 2.5 | c(c⁻¹w) = (Im w/Im τ)τ + Re w − (Im w/Im τ)Re τ = w; `UpperHalfPlane.periodPair` has ω₁ = τ, ω₂ = 1 | agree |
| `latticeMultiplier` | 2.5 | ε(1, 0) = ε(0, 1) = ε(1, 1) = exp(πi), exp(πi), exp(3πi) = −1; ε(2, 0) = exp(4πi) = 1 | agrees |
| `ThetaData.gaugedFrame`, `symFrame`, `thetaSigma`, `thetaTranslate`, `frameChange` | 2.5 | Φ(l, y): exponent area(l, y) − area(l, y) − area(βy, l) = area(βl, βy); Φ(z, l)φ(z, l): 2·area(z, l), so e(−area(l, z)); local expression of σ at x: s·θ(τ, c(x) + t/s)·q(x, x)·e(v(x)t/s), derivative 1 at x = 0 and θ′(τ)·e(τ/2) = −1 = ε(0, 1) at (0, 1) | agree |
| `ThetaData.thetaSectionSpace` | 2.5 | carrier: the multiplier law for all (a, b) ∈ ℤ² and analyticity at 0 of t ↦ f(x + c⁻¹(t/s))/C(x, c⁻¹(t/s)); real body | agrees |
| `ThetaData.exists_factorization` | 2.7(b) | d < 0: g = f·ψ_(−z)·σ^(−d−1) ∈ S(0, 0), g(z) = 0; d = 0: f = f(0)φ(z, ·)², l = z, empty product over `Fin 0`; d = 1: c·ψ_z, l = 0; d = n: Σa_i = z exactly | true as typed |
| `ThetaData.linearEquiv_thetaSections` | 2.7(d) | C(0, x + y)/C(x, y) = (q(x, x)λ(x, y))^d·Φ(z, x)φ(z, x); l = (1, 0): (−1)^d·e(v(z)) = e(d/2 + v(z)); l = (0, 1): (−e(−τ/2))^d·e(−u(z) − dw) = e(d/2 − u(z) − dτ/2 − dw); `TauCeti.thetaSections (k : ℕ) (τ : ℂ) (α β : ℝ)` has the law exp(2πiβ − πikτ − 2πikz) | α = d/2 + v(z), β = d/2 − u(z) |
| `ThetaData.xCoord`, `yCoord`, `periodicZeta` | 2.5, 3.8 | lift moved by (0, 1): L drops by 2πi, 2πi·v rises by 2πi; ζ(0) = (0 + 0)/s = 0 | agree |
| `ThetaData.FitsCurve`, `shortWeierstrass`, `exists_thetaData_fitsCurve`, `ThetaData.FitsCurve.exists_addEquiv_point` | 3.10(a), (b) | g₂(sΛ) = s⁻⁴g₂(Λ), so fit ⟺ g₂(τ) = −4a·s⁴; (−4a)³ − 27(−4b)² = −16(4a³ + 27b²); Mathlib's `Point.some (x y) (h)` takes the coordinates explicitly | true as typed |
| `ThetaModel`, `ThetaModel.periodicZeta_act` | 3.10(c), (d) | D(Q) = ζ(g·Q) − g(ζ(Q)): D(P + Q) − D(P) − D(Q) = m(g·P, g·Q) − g(m(P, Q)) = 0, also when P, Q or P + Q is 0 (both slopes 0); at a 2-torsion point both sides are 0 | true as typed |
| `ComplexPlace`, `ComplexPlace.absVal`, `ThetaModel.IsGoodPrime`, `MetrizedThetaModel` | 4.11 | 12 fields against the laws of (c) and against the collection's `World`, `Model.Good`, `Geo` (read): same laws; quadratic law at (0, 0), (0, Q), (P, P): N(0) = 0, N(−Q) = N(Q), N(2P) = 4N(P) | agree |
| `ThetaBase` | 4.12 | 28 fields against the five bullets and against the collection's `Base` (read); P = 0 in the law at ℓ: δ(0) = 0 < 1 | agrees |
| `ThetaBase.rank_bound` | 4.12(a) | g(x(P)) = x(g·P) = x(P) for all g; a subgroup within distance C of every vector spans ℝ^r ((C + 1)e for a unit e orthogonal to the span is at distance C + 1); r = 2 with Γ cyclic is excluded | true as typed |

**README targets, further rows of the adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 | G₀, G₁, G₂; z = (0.7, 0.2); z/0 | T², {0}, three points of norm 1/2; 0.3 < 0.7; 0·(z/0) = 0 | hold | none |
| 1.2 | A = 0; (ℤ/2)² with (−1)^(ad − bc); ℤ/3 with ω^(xy); trivial on ℤ/2; I = ∅ | 1; Σ(−1)^d = 0; Σω^(2t) = 0 ≠ 3; 2 ≠ 0; A^∅ = 0 | hold; both hypotheses needed | none |
| 1.3(d) | (i, j, k, l) = (1, 0, 0, 1), n = 3 | supplier: e(−(1·1 − 0·0)/3); here e((0 − 1)/3) | agree | S01 |
| 2.4(b), (d) | (p, q) = (3, 1); (0, −4) | 27 − 27 = 0 and (X − 1)(X + 1/2)² = X³ − (3/4)X − 1/4; −432 ≠ 0 | hold | none |
| 2.4(c), and the added unit | third collinear point; derivative of the first identity; w′ = w | (℘(z + w), −℘′(z + w)) on the line of slope m gives the third identity; m′ = 2(℘(z) − ℘(z + w)) gives the fourth; m = ℘″/℘′ = (6X² − g₂/2)/Y | hold | none |
| added unit, route | expansions at 0; pole at −w; z ≡ w | F and G both −1/z − ℘(w)z + O(z²) (G has next term −℘′(w)z²/2); G regular at w when 2w ∉ Λ; both sides of the first identity 0 at z ≡ w | route closes | none |
| 2.6 | translate; pull-back by n, n = 0; ψ relations | φ(l, u)^d·φ(du, l) = 1; C_(n²d,nz)(x, y) = C_(d,z)(nx, ny), constant f(0) ∈ S(0, 0); ψ_(l+z)(x) = μ(l, z)ψ_z(x)φ(l, x)², ψ_z(l + x) = μ(l, x)ψ_z(x) | hold | none |
| 2.7 Checks of (d) | d = 0; d = 1, z = 0; d = 1, z = (0, 1/4) | α = β = 0, constants; α = β = 1/2; α = 1/2 + 1/4 = 3/4, the variant d/2 − v(z) gives 1/4 | hold | none |
| 3.8 | scaling by s | m_τ = 2s·m; 2s³(y(P) − y(Q)) = 2s·m·s²(x(P) − x(Q)); s²x(P + Q) = s²m² − s²x(P) − s²x(Q); s⁴(6x² + 2A) = 4s⁴·m·y | holds | none |
| 3.9 | (2, 3) on y² = x³ + 1; the datum with x(P) = x(Q), y(P) = −y(Q), P + Q ≠ 0 | identity of (a): −27648 + 27216 = −432 = −16·27; slope 2, 2P = (0, 1), 3P = (−1, 0); pair sum 4 = 4, product 0 = 0; the chord condition forces y = 0 = 3x² + a, excluded by smoothness | holds | none |
| 3.10 | (a, b) = (0, 1) | g₂ = 0, g₃ = −4, discriminant −432 | holds | none |
| 4.11(b), 4.14 | y² = x³ + 1 at 3, 5, 7; y² = x³ − 1 at 7 | nonsingular counts 3, 6, 12; traces 1, 0, −4; all projective points at 3: 4, trace 0 (`pointCount` is the number of affine solutions plus 1); twist: (1, 0), (2, 0), (4, 0), ∞, trace 4 = (−1/7)(−4); the pinned twist law is for `quadraticTwistOf 0 (−d/4)`, which has a₄ = d²a₄, a₆ = d³a₆ | hold | none |
| 4.11(c) with 4.12 | multiples nP of a seed at the identity place | δ(nP)/(abs(s)·‖θ‖(nP)) = (δ(P)/(abs(s)·‖θ‖(P)))^(n²) is bounded in n, so δ = abs(s)·‖θ‖ on Γ and abs(γ(P, P)) = exp(‖ν(P)‖²): no contradiction, and the gauge is not continuous | consistent; not shown inhabited here | none |
| 4.13 | ℚ(i) at 2 and 5; ℚ(∛2) at 3; n·b_J | h(x) − x = −2bi with b ∈ ℤ_(2), norm ≤ 1/2; norm 1 at x = i over 5; Aut = 1 and disc −108; d⁸ divides 32d⁴n only if d⁴ divides n, while n ≤ d³ | hold | none |
| 4.14(c), (e) | a₁ = a₂ = a₃ = 0; p = 5, 7, ρ = −1 | Δ = −8(2a₄)³ − 27(4a₆)² = −16(4a₄³ + 27a₆²); θ₅ = π/2; 2√7·cos(θ₇ + π) = 4 | hold | none |
| 4.14(d) | r = 0; the collection's `Existence` | matching imposes no untwistedness; same quantifiers as the collection's proposition, with β a parameter | as filed | none |

**Supplier citations of the sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | ModularCurvesPartII §1.5 | main | yes | e_N((aω₁ + bω₂)/N, (cω₁ + dω₂)/N) = exp(−2πi(ad − bc)/N) for Im(ω₂/ω₁) > 0, defined through the Tau Ceti pairing (S01) |
| 2.4 | SpecialFunctionsTheta §§1.1, 1.2, 1.3, 4.1 and 4.2 | main | yes | §4.2 has the product with prefactor 2q^(1/4) sin z, the zeros, their simplicity and the product for θ₁′(0) |
| 2.4 | EllipticFunctionsLiouvilleTheory §§2.1, 3.1 and 4.3 | main | yes | §2.1 entire and periodic is constant; §3.1 ζ′ = −℘ and the quasi-periods; §4.3 the addition theorems where ℘(z) ≠ ℘(w) |
| 2.4 | EllipticFunctionsLiouvilleTheory Layer 4 (its section on the chord law with ζ-slope) | the unit this package adds, id 4.5 | yes | main's Layer 4 ends at §4.4; "V.4.5" in that README is part of a longer id |
| 2.4 | ModularForms §10D | main | yes | uniformisation |
| 2.4 | ModularCurvesPartII §§1.1 and 1.3 | main | yes | the lattice model; homotheties |
| 2.7 | EllipticFunctionsLiouvilleTheory §2.1 | main | yes | |
| 4.11 | DeligneWeightsAndPurity §0.5 | main | yes | clause (ii): E algebraically closed of characteristic 0 with #E = 𝔠 |
| 4.13 | DeligneWeightsAndPurity §0.5 | main | yes | clause (ii), at E = ℂ and E = ℂ_p |
| 4.14 | EllipticCurves Layer 3 | main | yes | the Hasse bound |

Named in prose only, and found: ModularCurvesPartII §1.4a, SpecialFunctionsLame §5.1, SpecialFunctionsTheta §1.5, EllipticFunctionsLiouvilleTheory §3.2 (the product formula is its target in prose), HeightsRationalPointsAndObstructions §§0.19, 0.23 and 0.24 (main), RankAndOrderOfVanishing §5.3 (its open head, earlier in the merge order). The two further parts and the seven consumers named are packages on the board; the three end goals named in the Summary exist (one on main, two open).

**The supplier addition.** One unit, EllipticFunctionsLiouvilleTheory §4.5, after the last unit of Layer 4 and in its form (a `###` heading, a named bullet, a proof route, a needs line). It is stated for every lattice; no roadmap on main or open states the chord law at all pairs, the tangent case of ζ or a duplication formula for ζ (searched by object), and the pinned `PeriodPair.weierstrassZeta_add`, `weierstrassP_add` and `derivWeierstrassP_add` all assume ℘(z) ≠ ℘(w). It has no source line and its derivation from §§2.1, 3.1 and 4.3 is written and was checked (table above); no record line, no gap. Its declaration takes `(L : PeriodPair)` explicitly, as the supplier's `weierstrassP_add` does, and the supplier's file already imports the module of `PeriodPair.weierstrassZeta`.

**Headline theorems and padding.** Headlines of the Summary: the Weil pairing of the grids (stated) with its comparison 1.3(d) (absent, S01); factorisation and the comparison with classical theta functions (stated); theta data for a curve, the isomorphism with the complex points and the equivariance of ζ (stated); the rank bound (stated); the existence statement (named in the docstring as not stated, the roadmap giving it no route). No declaration is padding: none follows from one library lemma, and every definition is used by a stated theorem or by a structure one of them quantifies over.

**Ownership and policy.** No other roadmap, on main or open, declares or states Hamel projections, theta data on ℝ², the grids' pairing or places of ℂ in this sense (searched by object and by name). No `set_option`, no `lemma`, no sorry'd data, no pull-request number, process word or machine path in the README, the Lean file or the unit; the pull request changes only the package folder.

Direction check:

```
depcheck: 154 roadmaps, 803 edges, 0 problem(s)
```

Section check:

```
sections: 0 finding(s) against 388f2c8305a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Filed text: 19 sections compared (the scope paragraph, the statuses, owned elsewhere, notation, §§1–15 of board issue 41709); departures: none. The citations of the items (v)–(vii) in the filed "Owned elsewhere" and §§11–13 are carried as corrected after round 1's F01, and that correction was checked against the finding: the pinned declarations state those items. The Hamel projection as a parameter and the auxiliary torsion point as a datum of a job state the filed statements for every admissible choice. The filed addition "to EllipticFunctionsLiouvilleTheory §4.3" is carried as the new section §4.5 of the same layer, with the filed statement and route.

## Not verifiable

- OAI26lib beyond EC/Atlas.lean: the other 21 files the README cites were not read by this pass, so their declaration names and the wording of the README against them were not compared. The statements they are cited for were checked as mathematics.
- Elaboration: no Lean was run. The comparison of signatures rests on the elaborated types supplied for the 38 declarations; the statement proposed in S01 was not elaborated.
- The existence statement 4.14(d): no route is given; only its agreement with the collection's proposition was checked.
- That the structures of 4.11(c) and 4.12 are inhabited: this is the work of the next part and of the existence statement; only the absence of an evident contradiction was checked.

## Source issues

- none

## For the human reviewers

- **Licence.** `ThetaModel`, `MetrizedThetaModel`, `ThetaBase` and `ComplexPlace` of `Suggested.lean` restate, field for field under other names, `Model`, `Geo`, `Base` and `World` of openai/math, lean/OAI/NumberTheory/RankCircuits/EC/Atlas.lean; repository licence Apache-2.0, the file has no copyright line.
- **Headline.** The filed headline of this part, the existence statement 4.14(d), is in the README and not in `Suggested.lean`; the roadmap gives it no route (status T3 as filed), and the docstring says so.
- **Not tested.** 21 of the 22 files of OAI26lib that the README cites were not read by this pass; wording and arrangement were compared with EC/Atlas.lean and the manuscript only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "04f3586f8114dab6b5addba9a8bd04e2eeb35255", "job": "RT-EllipticCurveEnvironments~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
