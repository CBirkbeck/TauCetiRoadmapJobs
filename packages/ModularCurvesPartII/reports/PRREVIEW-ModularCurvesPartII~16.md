# Review of ModularCurvesPartII (pull request #6292 at c7f9a4f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 108 changed lines since `c50442c`. The new Layer 18 (§§18.1–18.3, its Examples and Dependencies) and the four old lines it extends were checked against BHKRY §§5.1 and 5.4 at every locator, against the ModularCurves, AbelianSchemesAndArithmeticModuli and EllipticCohomology sections it cites, and against the Tau Ceti and Mathlib declarations at the pins; every identity, value and Check was recomputed, numerically where it is analytic. There is no finding: the theta laws, the frame normalisation of the discriminant section, the integral sections `Θ^{12}` and `Θ^{24}`, the trivialisation and divisor of `F_r` and its complex values all hold. There is one small correction to the changed text, one small correction and two format notes on untouched text, and one misprint in BHKRY; nothing is left for a human to decide.

## C01 — The layer guide says that Jacobi's theta function itself becomes a section of a line bundle of Jacobi forms, but only its twelfth power does

A reader of the opening guide would expect Θ to be a section over ℤ, and the layer then states something else. The sentence added to the guide (line 15) reads "Layer 18 puts Jacobi's theta function on the universal elliptic curve over ℤ, as a section with integral coefficients of a line bundle of Jacobi forms". §18.2's own second Check shows that this cannot hold for Θ: since `Θ(τ+1,z)=e^{πi/6}Θ(τ,z)`, the power `Θ^k` satisfies the law for `[[1,1],[0,1]]` only when `12∣k`. At `τ=0.31+1.17i`, `z=0.23−0.11i` and `γ=[[1,0],[3,1]]`, `Θ^6` gives ratio −1 against the index-3 law, while `Θ^{12}` gives 1.

Writing "puts the twelfth power of Jacobi's theta function on the universal elliptic curve over ℤ, as a section …, and forms the products of the values of its 24th power at the points of cyclic subgroups" would make the guide say what §§18.2–18.3 prove.

## C02 — Untouched text: README line 1261 cites "AlgebraicModularFormsAndSerreWeights R15.2", which that roadmap on `main` does not have

The q-expansion principle there is "### 2.1 The q-expansion principle". The link's anchor `#target-q-expansion-principle-and-its-vanishing-theorem` resolves to no heading on `main`. Citing "AlgebraicModularFormsAndSerreWeights §2.1" with the anchor `#21-the-q-expansion-principle` would repair it. This belongs in a separate pull request.

## N01 — Untouched text: §17.11 writes four proposed interface names in code font (lines 4562–4565) that `Suggested.lean` does not declare

These are `heckeOnPoints_divisor`, `heckeOnPoints_abelJacobi`, `heckeOnPoints_newformQuotient` and `heckeOnPoints_trace`. Carried over from the earlier review; writing them in prose would mark them as proposals.

## N02 — Untouched text: the second Check of §17.11 uses §17.2 (`(T₂)_*=[−2]` on `J₀(11)`), which its *Needs:* line (line 4572) does not list

Carried over from the earlier review; adding "§17.2 (Check only)" would record it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 18.1(1): `e^*𝒬_E` trivial, `[−1]^*𝒬_E=𝒬_E` | conormal of `[0]` | `e^*𝒪([0])=Lie`, so `e^*𝒬=Lie⊗ω`, trivial by pairing; `[−1]` fixes `[0]` and `π^*ω` | holds |
| 18.1(2)–(3): `𝒥_{0,1}≅𝒬_E^{⊗2}` | ModularCurves §2.4's `L` on the diagonal | `L₀|_Δ=π^*ω^∨(−2[0])`; `i₁^*L₀=i₂^*L₀=π^*ω`, `c^*L₀=ω`, total `𝒬^{−2}`; additivity inverts it to `𝒬²` (BHKRY Def. 5.1.1) | holds |
| 18.1(2): `λ_E^can=φ_{𝒬_E}` | `t_x^*𝒪([0])` | `=𝒪([−x])`, so `φ(x)=𝒪([−x]−[0])=j_E(−x)`, i.e. `j_E∘[−1]`, as ModularCurves §2.4 states | holds |
| 18.1(4): `𝒥(bx)≅𝒥(x)^{b²}`, `𝒥(x)^N≅𝒪` | bilinearity | `𝒫(bx,−bx)=𝒫(x,−x)^{b·b}`; `Nx=0` gives `𝒫(x,−Nx)=𝒫(x,0)` | holds |
| 18.1(5): Appell–Humbert to Jacobi factor | `g(z+ℓ)=e^{2πH(z,ℓ)+πH(ℓ,ℓ)}g`, `F=g·e^{−πz²/y}` | `F(z+ℓ)/F(z)=e^{(π/y)(ℓ̄−ℓ)(2z+ℓ)}=e^{−2πi(α²τ+2αz)}` (with `αβ∈ℤ`) | holds |
| 18.1(5): existence via `f₀` | `f₀=Θ²/(2πiη²)²` | ℤ²-factor `e^{−2πi(α²τ+2αz)}`; begins `z²`; weight −2, index 1, trivial multiplier | holds |
| 18.1(5): `Θ^{24}∉J_{0,12}` | `q²` term | `q²ζ^{−12}(ζ−1)^{24}` contains `q²ζ^{12}`; `4·2·12=96<144` | true |
| 18.1 Checks | `thetaSections (2m) τ 0 0`; `γ=−1` | Tau Ceti law `e^{−πi(2m)τ−2πi(2m)z}` equals item 5 at `(1,0)`; dimension `2m`; `F(τ,−z)=(−1)^kF` | true |
| 18.2: `θ₁` via `jacobiTheta₂`; BHKRY `ϑ₁=θ₁(πz|τ)` | term-by-term | both equal `−i∑(−1)ⁿe^{iπτ(n+½)²+i(2n+1)w}` | equal |
| 18.2: product, `characteristicTheta`, `smoothedTheta`, Siegel | `τ=0.31+1.17i, −0.4+0.83i`, `z=0.23−0.11i`, `c=2,3,5` | relative errors ≤1.1e−14; sign `(−1)^{c²−1+c(c−1)/2}` confirmed | hold |
| 18.2(1): odd, lattice, T, S, `∂_zΘ(0)` | `(α,β)=(1,0),(0,1),(2,−3),(−1,2)`, three τ | errors ≤6e−15; `∂_zΘ(0)−2πiη²` ≤6e−11 (finite difference) | hold |
| 18.2(1): `Θ^{12}` index 6 for S | `(−i)^{12}e^{12πiz²/τ}` | equals `e^{2πi·6·z²/τ}` | holds |
| 18.2(2): `Δ_𝒴` in frame `dz^{12}` | `W_L`: `−16(4a₄³+27a₆²)` | `=g₂³−27g₃²`; ratio to `(2π)^{12}η^{24}` minus 1 ≤7e−15; `(2πi)^{12}=(2π)^{12}` | holds |
| 18.2(3): function of `1_{12[0]}⊗π^*Δ_𝒴` | leading term at `z=0` | `(2πiη²z)^{12}=(2π)^{12}Δ(τ)z^{12}=G_dz·z^{12}` | holds |
| 18.2(4): expansion | product formula | `c₁=ζ^{−6}(ζ−1)^{12}`; q-coefficient of product `−12(ζ+ζ⁻¹)`; symmetric, in `ℤ[ζ^{±1}]` | holds |
| 18.2 Check 1 | `τ(n)`, `Δ²` | `1,−24,252,−1472`; `(1−24q+252q²−1472q³)²` gives `−48, 1080, −15040` | true |
| 18.2 Check 2 | `γ=[[1,0],[3,1]]` at stated point | `Θ^{12}`: ratio 1.0000; `Θ^6` vs index 3: −1.0000 | true |
| 18.2 Check 3: σ relation | truncated σ product, `M=200`; `η_Λ(1)=(π²/3)E₂` | `0.1600224+0.7971152i` against `Θ=0.1600224+0.7971152i` | true |
| 18.3(1): exponent | `b̃=(N/r)t` | `12∑b̃²=2N(N/r)(r−1)(2r−1)`; `N=r=5`: `K=72` | divisible by N |
| 18.3(3): complex values and invariance | `N=r=5`, `γ=[[1,0],[2,1]]`; `N=12,r=6`, three γ; `b̃→b̃±N`, `x̃→x̃+τ+1`, `Q→2Q` | all agreements ≤1.5e−12; equals product of `g^{24}` | holds |
| 18.3 Check 1 | `r=2..7`, three τ; `r=2` at `Im τ=3` | `∏Θ(t/r)=i^{r−1}rη(rτ)²/η(τ)²`, error ≤5.4e−14; `F₂/(2^{24}q²)=1+48.00q` | true |
| 18.3(2): divisor | `N=r=4` at μ-type cusp; `s=6` | `4^{24}=2^{48}=24·(Φ₂(1)=2)+24·(Φ₄(1)=2)`; `Φ₆(1)=1` so `e^*(C₆ˣ)=0` | consistent |
| 18.3 Check 2: multiplicity one | `C=μ_p`; C étale | `Φ_p(1)=p`; zero section not a generator, empty | true |
| Examples | `r=2` | `Θ(τ,½)=i·2·η(2τ)²/η(τ)²` | true |
| Seeded sample 18.3 locators | BHKRY Lemma 5.1.5 (BHKRY line 3252, p.73); proof of Prop. 5.4.1 (lines 3666–3682, p.80) | D odd, hence squarefree; `F^{24}_r`; `(1/24)div=∑_{s∣r,s≠1}C[s]ˣ` pulled back by e | supports, generalised to any N |
| Headline theorems | `Suggested.lean` | not changed; Layer 18 adds no headline | n/a |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §18.1 | ModularCurves §1.3 | yes, on main | yes | `𝒪_E(n[0])`, positive-degree theorem, invariant differential |
| §18.1 | ModularCurves §1.5 | yes, on main | yes | `𝒪_T≅π_*𝒪_{E_T}` for every T |
| §18.1 | ModularCurves §2.2 | yes, on main | yes | item 7: `ω_{G/S}≅π^*e^*ω_{G/S}` |
| §18.1 | ModularCurves §2.4 | yes, on main | yes | normalised `L` (same formula), rigidifications, biextension identities, `λ_E^can=j_E∘[−1]=φ_{𝒪([0])}` |
| §18.1 | AbelianSchemesAndArithmeticModuli §A5.3 | yes, on main | yes | factor `α(λ)exp(πH(z,λ)+πH(λ,λ)/2)`, Mumford map via E |
| §18.2 | EllipticCohomology Layer 1 | yes, on main | yes | comparison with ModularCurves' moduli; `Δ∈H⁰(ω¹²)`, weights, base change; Δ begins `q−24q²` |
| §18.2 | ModularCurves §1.3 | yes, on main | yes | `ω=dx/(2y+a₁x+a₃)` and its variable-change law |
| §18.3 | ModularCurves §4.1 | yes, on main | yes | exact order N, multiples divisor |
| §18.3 | ModularCurves §4.2 | yes, on main | yes | `[Γ₁(N)]`, `[Γ₀(N)]`, `(E,P)↦(E,⟨P⟩)` |
| §18.3 | ModularCurves §9.2 | yes, on main | yes | generator scheme `Gˣ`, base change |
| §18.3 | ModularCurves §9.3 | yes, on main | yes | `Gˣ=∑_{(a,N)=1}[aP]` |
| §18.3 | ModularCurves §9.4 | yes, on main | yes | items 5–7: finite locally free of rank `φ(N)`, regular, finite flat over Ell |
| §18.3 | ModularCurves §9.5 | yes, on main | yes | integral form of §6.2 item 7, `[Γ₀(N)]=[Γ₁(N)]/(ℤ/N)ˣ` |
| §18.1 (prose) | HalfIntegralWeightModularForms §6.1 | yes, on main | yes | comparison only: `J_{k,m}`, `k∈ℕ`, `m≥1`, Fourier condition `4nm≥r²` |
| §18.2 (prose) | ModularForms §10D | yes, on main | yes | comparison only: `θ(t)` and `g₂³−27g₃²=(2π)^{12}Δ` |

- Source locators checked: the six BHKRY locators of Layer 18 (Def. 5.1.1 p.70; Prop. 5.1.2 pp.70–71; §5.1 p.71; Prop. 5.1.4 pp.71–72; Lemma 5.1.5 p.73; proof of Prop. 5.4.1 p.80), BHKRY lines 3105–3282 and 3612–3682; printed pages equal PDF pages (running head "… 69" on page 69); v3 is dated 21 February 2020.
- Library declarations opened at the pins (24): Mathlib `ModularForm.eta` (`Mathlib/NumberTheory/ModularForms/DedekindEta.lean`), `ModularForm.discriminant` (`…/Discriminant.lean`), `jacobiTheta₂` (`…/JacobiTheta/TwoVariable.lean`); Tau Ceti `jacobiThetaOne` (`TauCeti/Analysis/SpecialFunctions/JacobiTheta/Basic.lean`), `jacobiThetaOne_add_lattice` and `jacobiThetaOne_add_one` (`…/Periodicity.lean`), `jacobiThetaOne_neg_inv` (`…/Inversion.lean`), `jacobiThetaOne_eq_qTheta_mul_tprod`, `jacobiThetaOne_eq_zero_iff`, `deriv_jacobiThetaOne_ne_zero_of_eq_zero`, `deriv_jacobiThetaOne_zero_ne_zero` (`…/Product.lean`), `deriv_jacobiThetaOne_zero_eq_eta` (`…/DerivativeFormula.lean`), `ModularForm.eta_add_one`, `ModularForm.eta_neg_one_div` (`TauCeti/NumberTheory/ModularForms/DedekindEta/Transformation.lean`), `qTheta`, `ModularForm.siegelFunction`, `siegelFunction_eq_qTheta`, `ModularForm.smoothedTheta`, `thetaSections`, `characteristicTheta`, `finrank_thetaSections`, `PeriodPair.weierstrassCurve`, `UpperHalfPlane.weierstrassCurve_Δ_periodPair`, `UpperHalfPlane.periodPair`. Each exists under the cited name and namespace, and each definition matches the README's formula. These modules have no built object files in this checkout, so they were read rather than `#check`ed.
- Cross-roadmap citations resolved: 13 *Needs:* citations and 2 prose comparisons on `main` (table above); the consumer sentence matches GrossZagierAndArithmeticHeightsPartII §§12.5 and 12.15 and its ModularCurvesPartII contract at this head. The EllipticCohomology change is one true consumer sentence.
- Record: the README at `c50442c` against the head shows no layer, heading or item removed or retitled. Layer 18 and its headings are added after Layer 17. Three old lines are extended at their ends: the guide (line 15), the A5 contract and the consumers paragraph. No file outside the pull request's folders changes.
- Dependency check: `depcheck: 27 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line. None of EllipticCohomology, AbelianSchemesAndArithmeticModuli or ModularCurves cites ModularCurvesPartII as a supplier.
- Lean: `Suggested.lean` is not changed; `lake env lean` elaborates it with seven `sorry` warnings and nothing else. Automatic checks: all passed; the note on the bare `import Mathlib` is about form and is not raised. No `gap:`, "must provide", process word or path in the added lines.
- Earlier review (on the merge of an earlier pull request): it had no finding. Its C01 is repaired on `main` (§5.22(3) now assumes `p∤n`, line 1977). Its N01 and N02 stand in untouched text (N01 and N02 above).
- Duplication by object: neither Mathlib nor Tau Ceti has Θ=iθ₁/η, Jacobi line bundles or `F_r`. KatoEulerSystems §0.0 owns Kato's algebraic theta unit `c-θ_E` and the smoothed Siegel units; Layer 18 cites only the analytic `smoothedTheta` for an identity. EisensteinIdealAndRationalTorsion §4.2's Siegel-function unit lives on `X₀#(P)` and is a different object.

Overlap check: read AlgebraicModularFormsAndSerreWeights, EisensteinIdealAndRationalTorsion, HilbertModularVarietiesAndShimuraCurves, ModularForms, EllipticCurveModularity, KatoEulerSystems; nothing shared. The theta unit `c-θ_E` is KatoEulerSystems'; Layer 18 states only the analytic identity with Tau Ceti's `smoothedTheta`.

Downstream use: not run (a review of a change). The clauses GrossZagierAndArithmeticHeightsPartII §12.5 takes from Layer 18 have these providers: `𝒥_{k,m}` with its analytic description → §18.1(2),(5); `Θ^{24}` over ℤ with divisor `24e` → §18.2(3); `Δ_𝒴=(2πiη²)^{12}` → §18.2(2); trivialisation and `F_r` on `𝒴₀(D)`, divisor for squarefree r, complex values → §18.3(1)–(3).

Source independence: changed passages only. 6 passages were compared with BHKRY at their locators (Def. 5.1.1, Prop. 5.1.2 and proof, the definitions on p.71, Prop. 5.1.4 and proof, Lemma 5.1.5, proof of Prop. 5.4.1). 4 further passages (the layer introduction, the Checks of §§18.1 and 18.3, the scope paragraph) were compared with BHKRY §5.1. None is shared beyond forced formulae; the longest common run is the dozen-word statement that the line bundle is canonically trivial. Largest share: BHKRY, 6 of the change's 6 locators. Contents compared with BHKRY §5.1 (Def. 5.1.1 to Lemma 5.1.5) and §5.4: §§18.1–18.3 follow BHKRY's order, which the *Needs:* lines force (§18.2 needs §18.1; §18.3 needs §§18.1–18.2). Their scope is the roadmap's own: any level N, `Θ^{12}` over ℤ, the complex values of `F_r`. Result: independent.

Research link: Layer 18 supplies the integral theta section `Θ^{24}`, the discriminant section and the functions `F_r` that Bruinier, Howard, Kudla, Rapoport and Yang (2020) use for the leading Fourier–Jacobi coefficients and the vertical divisor of unitary Borcherds products (BHKRY §5.1, Prop. 5.4.1). GrossZagierAndArithmeticHeightsPartII §12.5 consumes them; this rests on the README (Layer 18 introduction, Downstream consumers) and BHKRY §5.

## Not verifiable

- none

## Source issues

- **Misprint** in BHKRY at proof of Proposition 5.1.2, p. 71: the source says the classical section is `g_τ(z)` times `exp(−π H_τ(z,z))`, with `H_τ` the Hermitian form; it should be `exp(−π z²/Im τ)` (the bilinear form), the only factor that is holomorphic and turns the Appell–Humbert law into (5.1.3); affects the proof.

## For the human reviewers

- none
