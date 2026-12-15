# Review of ModularCurvesPartII (pull request #6292 at 08ac3b5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 108 changed lines since `c50442c`. The folder's text is the same as at the head the previous review read; the new Layer 18 (§§18.1–18.3, its Examples and Dependencies) and the old lines it extends were checked again independently against BHKRY §§5.1 and 5.4 at every locator, against the ModularCurves, AbelianSchemesAndArithmeticModuli and EllipticCohomology sections they cite, and against the Tau Ceti and Mathlib declarations at the pins, with every identity, value and Check recomputed. There is no finding. One small correction to the changed text stands from the previous review (the layer guide), with one small correction and two format notes on untouched text and one misprint in BHKRY; nothing is left for a human to decide.

## C01 — The layer guide says that Jacobi's theta function itself becomes a section of a line bundle of Jacobi forms, but only its twelfth power does

A reader of the opening guide expects Θ to be a section over ℤ, and the layer states something else. The sentence added to the guide (line 15) reads "Layer 18 puts Jacobi's theta function on the universal elliptic curve over ℤ, as a section with integral coefficients of a line bundle of Jacobi forms". The second Check of §18.2 shows that this cannot hold for Θ: since `Θ(τ+1,z)=e^{πi/6}Θ(τ,z)`, `Θ^k` satisfies the law for `[[1,1],[0,1]]` only when `12∣k`. At `τ=0.31+1.17i`, `z=0.23−0.11i`, `γ=[[1,0],[3,1]]` the ratio of the two sides of the index-`k/2` law is `1.0000` for `Θ^{12}` and `−1.0000` for `Θ^6`. This point was raised in the previous review and the sentence is unchanged.

Writing "puts the twelfth power of Jacobi's theta function on the universal elliptic curve over ℤ, as a section …, and forms the products of the values of its 24th power at the points of cyclic subgroups" would make the guide say what §§18.2–18.3 prove.

## C02 — Untouched text: README line 1261 cites "AlgebraicModularFormsAndSerreWeights R15.2", which that roadmap on `main` does not have

The q-expansion principle there is "### 2.1 The q-expansion principle" and no heading or label of that README carries R15.2; the link's anchor `#target-q-expansion-principle-and-its-vanishing-theorem` resolves to no heading on `main`. Citing "AlgebraicModularFormsAndSerreWeights §2.1" would repair it. This belongs in a separate pull request.

## N01 — Untouched text: §17.11 writes four proposed interface names in code font (lines 4562–4565) that `Suggested.lean` does not declare

`heckeOnPoints_divisor`, `heckeOnPoints_abelJacobi`, `heckeOnPoints_newformQuotient` and `heckeOnPoints_trace`; written in prose they would read as proposals.

## N02 — Untouched text: the second Check of §17.11 uses §17.2 (`(T₂)_*=[−2]` on `J₀(11)`), which its *Needs:* line (line 4572) does not list

Adding "§17.2 (Check only)" would record it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 18.1(1)–(3): `𝒥_{0,1}≅𝒬_E^{⊗2}` | ModularCurves §2.4's `L` on the diagonal | `L₀|_Δ=π^*ω^∨(−2[0])`; `i₁^*L₀=i₂^*L₀=π^*ω`, `c^*L₀=ω`; total `𝒬^{−2}`, degree −2; `(id,[−1])^*` inverts to degree 2 | holds |
| 18.1(2): `λ_E^can=φ_{𝒬_E}` | `t_x^*𝒪([0])` | `𝒪([−x])`, so `φ(x)=𝒪([−x]−[0])=j_E(−x)`; ModularCurves §2.4 states `λ_E^can=j_E∘[−1]` | holds |
| 18.1(4): `𝒥(bx)≅𝒥(x)^{b²}`, `𝒥(x)^N≅𝒪` | bilinearity, `Nx=0` | `𝒫(bx,−bx)=𝒫(x,−x)^{b²}`; `𝒫(x,−Nx)=𝒫(x,0)` trivial | holds |
| 18.1(5): Appell–Humbert to Jacobi factor | `F=g·e^{−πz²/y}`, `ℓ=ατ+β` | `F(z+ℓ)/F(z)=e^{(π/y)(ℓ̄−ℓ)(2z+ℓ)}=e^{−2πi(α²τ+2αz)}·e^{−2πiαβ}`, last factor 1 | holds |
| 18.1(5): `Θ^{24}∉J_{0,12}` | `q²` coefficient `ζ^{−12}(ζ−1)^{24}` | contains `ζ^{12}`; `4·2·12=96<144` | true |
| 18.1 Check 2 | `thetaSections (2m) τ 0 0` at the pin | its law `e^{−πi(2m)τ−2πi(2m)z}` equals item 5 at `(1,0)` | true |
| 18.2: product formula for Θ | `τ=0.31+1.17i, −0.4+0.83i, 0.1+0.95i`; `z=0.23−0.11i` | series against product: relative error ≤7.9e−16 | equal |
| 18.2: `smoothedTheta`, Siegel function | `c=2,3,5`; `r=(0.4,0.2)` | ratios minus 1 ≤1.8e−14 with sign `(−1)^{c²−1+c(c−1)/2}`; Siegel ≤6.7e−16 | hold |
| 18.2(1): odd, lattice, T, S, derivative | `(α,β)=(1,0),(0,1),(2,−3),(−1,2)`; three τ | errors ≤6.7e−15; `∂_zΘ(0)/(2πiη²)−1` ≤1.9e−10 (central difference) | hold |
| 18.2(2): frame `dz^{12}` | Tau Ceti `weierstrassCurve_Δ_periodPair` | states `Δ(W)=(2π)^{12}·discriminant τ`; `(2πi)^{12}=(2π)^{12}` | holds |
| 18.2(4) and Check 1 | product; `∏(1−qⁿ)^{24}` to `q⁷` | `c₁=ζ^{−6}(ζ−1)^{12}`, `c₂/c₁=−12(ζ+ζ⁻¹)`; `1,−24,252,−1472`; square `1,−48,1080,−15040` | true |
| 18.2 Check 2 | `γ=[[1,0],[3,1]]` at the stated point | `Θ^{12}`: 1.0000; `Θ^6` against index 3: −1.0000 | true |
| 18.3(1): exponent | `(N,r)=(5,5),(12,6),(12,4),(6,2),(9,3)` | `12∑b̃²=360,2640,1512,108,540`, each equal to `2N(N/r)(r−1)(2r−1)` and divisible by N | holds |
| 18.3(2): divisor | `C_r=∑_{s∣r}C_sˣ` by order of b; zero section a generator | forces `C_s=s[0]`, s a power of the characteristic; `Φ_p(1)=p`, `Φ_6(1)=1` | holds |
| 18.3(3): values and invariance | `N=r=5`, `γ=[[1,0],[2,1]]`; `N=12,r=6`, four γ; `b̃→b̃±N`; `x̃→x̃+τ+1`; `Q→2Q` | all ratios minus 1 ≤1.5e−12 (one at 2e−7 from truncation at `c=7`) | holds |
| 18.3 Check 1 | `r=2..7`, three τ; `r=2` at `Im τ=3` | `∏Θ(t/r)=i^{r−1}rη(rτ)²/η(τ)²`, error ≤2.2e−15; `F₂/(2^{24}q²)=1+48q` to 4e−14 | true |
| 18.3 Check 2 | `C=μ_p`; C étale | `Φ_p(1)=p`; no generator at the origin | true |
| Examples | `r=2` | `Θ(τ,½)=i·2·η(2τ)²/η(τ)²` (the `r=2` row above) | true |
| Seeded sample | fifteen targets of Layers 1–15 | none lies in the changed or affected text; not reread | n/a |
| Headline theorems | `Suggested.lean` | unchanged; Layer 18 adds no headline | n/a |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §18.1 | ModularCurves §1.3 | yes, on main | yes | pole sheaves, positive-degree theorem, invariant differential |
| §18.1 | ModularCurves §1.5 | yes, on main | yes | unit `𝒪_T→(π_T)_*𝒪_{E_T}` an isomorphism for every T |
| §18.1 | ModularCurves §2.2 | yes, on main | yes | `ω_{G/S}≅π^*e^*ω_{G/S}` |
| §18.1 | ModularCurves §2.4 | yes, on main | yes | `L₀`, normalised `L`, rigidifications, biextension identities, `λ_E^can=j_E∘[−1]` |
| §18.1 | AbelianSchemesAndArithmeticModuli §A5.3 | yes, on main | yes | factor `α(λ)exp(πH(z,λ)+πH(λ,λ)/2)`; Mumford map through E |
| §18.2 | EllipticCohomology Layer 1 | yes, on main | yes | moduli comparison with ModularCurves; `Δ∈H⁰(ω¹²)`, weights, base change, `q−24q²` |
| §18.2 | ModularCurves §1.3 | yes, on main | yes | Weierstrass differential and variable changes |
| §18.3 | ModularCurves §4.1 | yes, on main | yes | exact order N |
| §18.3 | ModularCurves §4.2 | yes, on main | yes | `[Γ₁(N)]`, `[Γ₀(N)]` |
| §18.3 | ModularCurves §9.2 | yes, on main | yes | generator scheme `Gˣ` |
| §18.3 | ModularCurves §9.3 | yes, on main | yes | `Gˣ=∑_{(a,N)=1}[aP]` |
| §18.3 | ModularCurves §9.4 | yes, on main | yes | finite locally free surjective of rank `φ(N)`; regularity |
| §18.3 | ModularCurves §9.5 | yes, on main | yes | first seven identifications of §6.2 over ℤ; the seventh is `[Γ₀(N)]=[Γ₁(N)]/(ℤ/N)ˣ` |
| §18.1 (prose) | HalfIntegralWeightModularForms §6.1 | yes, on main | yes | comparison only |
| §18.2 (prose) | ModularForms §10D | yes, on main | yes | comparison only |

- Source locators checked: the six BHKRY locators of Layer 18 (Definition 5.1.1 p. 70; Proposition 5.1.2 pp. 70–71; ϑ₁, η, Θ p. 71; Proposition 5.1.4 pp. 71–72; Lemma 5.1.5 p. 73; proof of Proposition 5.4.1 p. 80), BHKRY lines 3105–3282 and 3629–3682. The running heads give the printed pages, which equal the PDF pages. Lemma 5.1.5 is for odd D; §18.3 states it for any N with the exponent computed above.
- Library declarations opened at the pins (24): Mathlib `ModularForm.eta` (`DedekindEta.lean`), `ModularForm.discriminant` (`Discriminant.lean`), `jacobiTheta₂` (`JacobiTheta/TwoVariable.lean`); Tau Ceti `TauCeti.jacobiThetaOne` (its body is `−I·e^{iz+iπτ/4}·jacobiTheta₂(z/π+½+τ/2, τ)`), `jacobiThetaOne_add_lattice`, `jacobiThetaOne_add_one`, `jacobiThetaOne_neg_inv`, `jacobiThetaOne_eq_qTheta_mul_tprod`, `jacobiThetaOne_eq_zero_iff`, `deriv_jacobiThetaOne_ne_zero_of_eq_zero`, `deriv_jacobiThetaOne_zero_ne_zero`, `deriv_jacobiThetaOne_zero_eq_eta`, `TauCeti.ModularForm.eta_add_one`, `eta_neg_one_div`, `TauCeti.qTheta`, `TauCeti.ModularForm.siegelFunction`, `siegelFunction_eq_qTheta`, `smoothedTheta`, `TauCeti.thetaSections`, `characteristicTheta`, `finrank_thetaSections`, `PeriodPair.weierstrassCurve`, `UpperHalfPlane.weierstrassCurve_Δ_periodPair`, `UpperHalfPlane.periodPair`. Each is in the file and namespace the README gives, with the formula the README gives.
- Cross-roadmap citations resolved: 13 *Needs:* citations and 2 prose comparisons on `main` (table above); the consumer sentence agrees with GrossZagierAndArithmeticHeightsPartII §§12.5 and 12.15 at this head (its §12.15 needs §18.1). The EllipticCohomology change is one true consumer sentence.
- Record: the README at `c50442c` against the head has no layer, heading or item removed or retitled; Layer 18 is added after Layer 17, and three old lines gain a sentence at their ends (the guide, the A5 contract, the consumers paragraph). `Suggested.lean` is unchanged. No change lies outside the pull request's own folders.
- Dependency check: `depcheck: 29 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line. EllipticCohomology, AbelianSchemesAndArithmeticModuli and ModularCurves name ModularCurvesPartII only as a consumer.
- Lean: `lake env lean` on `Suggested.lean` gives seven `sorry` warnings and nothing else. Automatic checks: all passed; the note on the bare `import Mathlib` is form and is not raised. No gap wording, process word or path in the added lines.
- Previous review: no finding to repair. Its C01 (the guide sentence) is not repaired and stands as C01; its C02, N01 and N02 lie in untouched text and stand as C02, N01, N02.
- Duplication by object: neither pin has `Θ=iθ₁/η` as a declaration, Jacobi line bundles or `F_r`. KatoEulerSystems owns Kato's algebraic theta unit; §18.2 states only the analytic identity with `smoothedTheta`. Another open pull request (a meta change marking core roadmaps) touches this folder and merges cleanly with this one.

Overlap check: read AlgebraicModularFormsAndSerreWeights, EisensteinIdealAndRationalTorsion, HilbertModularVarietiesAndShimuraCurves, ModularForms, EllipticCurveModularity; nothing shared.

Downstream use: not run (a review of a change). The clauses GrossZagierAndArithmeticHeightsPartII §12.5 takes from Layer 18 have providers: `𝒥_{k,m}` and its analytic description → §18.1(2),(5); `Θ^{24}` over ℤ with divisor `24[0]` → §18.2(3); `Δ_𝒴=(2πiη²)^{12}` in the frame `dz^{12}` → §18.2(2); `F_r` on `𝒴₀(D)`, its divisor and complex values → §18.3(1)–(3).

Source independence: changed passages only. 6 passages compared with BHKRY at their locators and 4 further passages (the layer introduction, the Checks of §§18.1 and 18.3, the scope paragraph) with BHKRY §5.1; 1 source; none shared beyond forced formulae and the standard phrase for the Jacobi bundle. Largest share: BHKRY, 6 of the change's 6 locators. Contents compared with BHKRY §5.1 and §5.4: §§18.1–18.3 run in BHKRY's order, which the *Needs:* lines force (§18.2 needs §18.1, §18.3 needs both); the scope is the roadmap's own (any N, `Θ^{12}`, a different proof of integrality through `Δ_𝒴`, the complex values): independent.

Research link: Layer 18 supplies the integral section `Θ^{24}`, the discriminant section and the functions `F_r` that Bruinier, Howard, Kudla, Rapoport and Yang (2020) use for the leading Fourier–Jacobi coefficients and vertical divisors of unitary Borcherds products (BHKRY §5.1, Proposition 5.4.1); rests on the README's Layer 18 introduction and Downstream consumers, and on BHKRY §5.

## Not verifiable

- none

## Source issues

- **Misprint** in BHKRY at proof of Proposition 5.1.2, p. 71: the source says the classical function is `g_τ(z)` times the exponential of `−π H_τ(z,z)`, with `H_τ` the Hermitian form; it should be the exponential of `−π z²/Im τ`, which is holomorphic and turns the Appell–Humbert law into (5.1.3); affects the proof.

## For the human reviewers

- none
