# Review of PlanarDeformingSwimmers (pull request #3397 at ca8dd18)

**Verdict:** needs changes

**Summary.** Changes are needed: the formulas I recomputed (the boundary trace, the three-mode balance, `ξ = 1/2`, the local-drag angular law, `σ` and the body-free limit) are all correct, but the roadmap rests on a supplier, ExteriorStokesResistance, that exists neither on main nor in any open pull request, so sixteen cited sections of it resolve to nothing; and `Suggested.lean` states none of the roadmap's headline theorems, although the local-drag law of PS5.2 is statable at the pins. There are five small corrections and three format notes, none blocking. The Supplemental Material (PS4.1, PS5.3) could not be read, and the scope question (a physics letter whose asymptotics the roadmap turns into theorems of its own) is left to the human reviewers.

## R01 (P1) — Every hydrodynamic target cites sections ES1–ES7.2 of ExteriorStokesResistance, a roadmap that exists nowhere

An implementer of PS1.1–PS2.4, PS3.1, PS3.4, PS4.2 or PS5.1 cannot find the statement they are told to consume, and a reviewer cannot check that the hypotheses used here (the boundary-data space, positivity of the response, reflection covariance, continuity and uniform inverse bounds along a shape family, the operator perturbation estimate, the sphere and spheroid coefficients) are the ones the supplier will state. I searched the roadmaps on main and the heads of all open roadmap pull requests for the name: it occurs only in this README (lines 11, 31, 310–318, and as "ES" throughout) and in PlanarOrientationDynamics, which also only consumes it. The one roadmap on main in the area, StokesReciprocity, says in its scope that existence theory, exterior-domain limits and strict resistance positivity are outside it, and that a rigid-body resistance matrix is "outside this scope" (its README, lines 207 and 289–292), so nothing on main can stand in. The pinned Tau Ceti has no exterior Stokes solution or traction operator either. The same holds for the unnamed supplier of the Summary ("Surface and moving-frame calculus supplies the passage from a reference boundary to the instantaneous body") and for "the trace and area-formula APIs identified by ES1/ES6": no roadmap or declaration is named.

The smallest repair is one of two. Either the ExteriorStokesResistance roadmap is opened as a pull request of its own, so that each citation here (ES1, ES5.1, ES5.2–ES5.3, ES6.1–ES6.4, ES7.1, ES7.2) resolves to a section at its head and can be checked; or, until then, the statements consumed are written here as targets with their hypotheses (for instance: for a compact `C³` obstacle in `ℝ³`, the exterior Stokes problem with boundary data in the stated trace space and decay at infinity has a unique solution, and the 6×6 work matrix of the rigid modes is symmetric positive definite). The surface-transport supplier needs a name and section in the same way, or PS1.1 owns it outright and says so.

## R02 (P2) — `Suggested.lean` states no headline theorem of the roadmap, and its docstring does not say which are not statable

The file is the roadmap's acceptance test, and at present a finished roadmap would be tested against nothing: of its five theorems, three are already proved algebra on free real variables, one (`eliminate_transverse`) is linear elimination between two scalar hypotheses, and the one `sorry` is positivity of a rational expression. None mentions a gait, a periodic coefficient or a trajectory. The docstring says the identities "do not construct the exterior PDE or prove the averaging application" but names no headline and no missing carrier.

At least one headline is statable with Mathlib alone. The exact angular law of PS5.2 concerns a model defined by explicit integrals: for `L > 0`, `βdrag > 0`, `a, b, q ≥ 0`, a continuous `h_T(·,T)` on `[0,L]`, and `(v, Ω)` solving the transverse force and torque balances written with `∫ s in 0..L, …`, conclude the displayed law `Ω = γ/2*(1 − D/(D+q)*cos(2θ)) + ωδ*βdrag/(D+q) * ∫₀ᴸ ((a+s) − βdrag*m1/(βdrag*L+b))*h_T ds`, with uniqueness. In `eliminate_transverse` the integrals are replaced by free scalars `H₀, H₁`, the shear by a free `S`, and the cosine form of the conclusion is absent, so it is a stand-in for that statement. The averaged statements for this model (PS5.4: the mean of the gait term is zero, and the averaged amplitude is at most `D/(D+q)` with equality only for constant yaw primitive) are statable in the same way. The smallest repair: state PS5.2 on the actual integrals, and say in the module docstring that PS2.3 (`ξ = 1/2` for the actual resistance), PS3.2 and PS3.3 for hydrodynamic coefficients are not statable because the pins have no exterior Stokes traction operator.

## C01 — Three of the four proved theorems of `Suggested.lean` ask an implementer for nothing

`moment_variance` closes by `ring`, `quadraticResponse_eq` by two rewrites and a linear combination, and `constant_coefficient` has the hypothesis `q − r = 1` and the conclusion `(q − r)/2 = 1/2`, so its hypothesis is its conclusion. As targets they test nothing about the roadmap. If they are kept as sanity checks of signs and denominators, mark them as such in their docstrings (the first two have none); `constant_coefficient` would be better as a README Check of PS2.3, since the content of that item is producing `q − r = 1` from the third resistance column, which the Lean statement assumes. For the record, `effectiveDrag_pos` does not close with `simp`, `positivity`, `rfl` or `exact?`, and it is true as stated for every real `a` (with `b = 0` it is `β L³/12`).

## C02 — PS2.1 uses, without stating it, that the undisturbed shear exerts no net force or torque on the body

The balance of PS2.1 (lines 101–106) contains only loads of the disturbance flow with boundary data `w`, while force- and torque-freedom is a condition on the total stress, disturbance plus background. The step is true: the stress of `u∞ = −γ Y eX` is the constant symmetric tensor `−μγ(eX⊗eY + eY⊗eX)`, so its surface force over a closed boundary vanishes by the divergence theorem and its surface torque vanishes because the tensor is symmetric and divergence-free. But no target owns it, and the source passes over it too (Gaffney2022 lines 138–153). One sentence in PS2.1, or in the Conventions paragraph on traction, naming this as part of the target, would close it.

## C03 — PS5.3 and PS3.4 use `rho`, "the SI's zeta coefficients", `B` and `LipTime` without defining them

"Prove positivity of sigma,rho and match the SI's zeta coefficients" (line 264) defines `sigma` on the line before but never `rho` or zeta, so the target cannot be read without the Supplemental Material; "the normalized coefficient |B|<1" (line 186) appears before any `B` is introduced (from the averaged law it should be `2·sqrt(ā² + b̄²)/|γ|` in PO4.1's notation, for `γ ≠ 0`); `LipTime(θbar)` (line 178) is presumably the Lipschitz constant of `θbar` in `t`. Define each where it first appears.

## C04 — PS2.4 and the supplier contracts describe two different routes for the position equation

PS2.4 asks to "prove existence and uniqueness on each finite interval … prove no finite-time escape and extend to all real time" (lines 140–142), while the supplier contracts say the Tau Ceti theorem "supplies global existence directly; a new general affine-ODE existence theorem is unnecessary" (lines 332–333). The second is right: `ContinuousLinearMap.existsUnique_hasDerivAt_add` (`TauCeti/Analysis/ODE/Inhomogeneous.lean`, line 34) gives a unique solution on all of `ℝ` for a bounded operator and continuous forcing, and `Ẋ = −γY + F₁`, `Ẏ = F₂` has that form (I rederived it from the `Y₀` column of the balance). Reword PS2.4 to say so, leaving the interval-and-extension argument out.

## C05 — Two of the three references are cited at no claim, and the main result has no locator

Walker et al., Appendix C, is listed in the References but not at PS3.1, whose half-period reflection criterion is what that appendix argues (Walker2022 lines 979–1019; the README's requirement that the reflection plane contain `ez` is a correct sharpening of the appendix's "fixed plane"). Gray–Hancock is not cited at PS5.1. PS3.2 does not cite the source's Proposition (Gaffney2022 line 94), nor PS4.2 and PS4.3 the paragraphs they make precise (lines 367–384 and 385–395). Add these locators at the claims, and say at PS3.2–PS3.3 and PS4.2–PS4.3 that the quantitative bounds are this roadmap's own statements, since the source gives formal orders only.

## N01 — The header and namespace of `Suggested.lean` are not the project's

The file opens with `module`, `public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic` and `import Mathlib.Tactic`; the convention is the single line `import Mathlib`. The namespace is `PlanarDeformingSwimmers` rather than `TauCetiRoadmap.PlanarDeformingSwimmers`, four declarations have no docstring, and none of the nine Lean names appears in the README.

## N02 — Five letters each name two objects

`q` is the coefficient `αℓ_T(s_x ey)` in PS2.3 and the sphere's rotational drag in PS5; `h` is the deformation load and the filament gait; `s` the boundary embedding and the arclength; `T` the fast time and the traction (acknowledged at line 47); `r, z` are coefficients in PS2.3 and `z` elsewhere a coordinate. Distinct letters in PS5 would help.

## N03 — The second worked example could give its value

For `h = s(L−s) sin T` the weighted moment is `L³·b·(a + L/2)/(6(βdrag·L + b))`, so it vanishes exactly when `b = 0`, whatever `a` and `q`; stating this makes the example a Check that can fail. (For `h = s²(L−s) sin T` and `a = b = 0` I get `L⁵/120`, as the text says, nonzero.)

## Questions for the author

- Do `rho` and the zeta coefficients of PS5.3, and the identification of PS4.1 with SI (21) (drift scaled as `d/ω`), agree with the Supplemental Material? I could not read it: the publisher's supplemental link refuses automated access and the open-archive copy of the letter does not include it.
- In PS3.2 the bound is stated "for ω≥1" with `γ` fixed; is the constant meant to be uniform in `γ` on bounded sets, as PO4.1's `O(|γ|/ω)` form suggests? The text does not say.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| PS1.1 boundary trace | differentiate `X₀eX+Y₀eY+Q_θ s`; subtract `u∞` | `Y = Y₀+s_x sinθ+s_y cosθ`; `eX = cosθ ex − sinθ ey`; matches Gaffney2022 l.133–134 | true | none |
| PS1.2 three traces, independence | `⟨f, ez×s⟩ = ez·(s×f)`; dependence `ez×s = a ex+b ey` | forces `s_x=b, s_y=−a` on the boundary: a line, impossible | true; positivity rests on ES5.1 | R01 |
| PS1.3 reflection producer | reflection `Z→−Z`: `u∞` invariant; axial `Ω_x,Ω_y` flip, `Ω_z` kept | uniqueness gives `U_Z=0, Ω_x=Ω_y=0` | true given ES6.1 | R01 |
| PS2.1 balance | `Y₀` term; `s_x sinθ` term | `Y₀(cosθ Re₁ − sinθ Re₂)`; `sinθ·Dx·(cosθ,−sinθ)`; matches eq. (1)–(2) l.191–233 | true; background stress step unstated | C02 |
| PS2.2 eliminate translation | `α = e₃ᵀR⁻¹` on columns 1,2 of `R` | `(0,0)`; matches eq. (3) l.243–278 | true | none |
| PS2.3 coefficients, `ξ=1/2` | θ=0, π/2, π/4 in quadratic form | `−r`; `q`; `(q−r)/2−(p−z)/2` both sides; `q−r = α(Re₃) = 1` | true; vorticity of `u∞` is `+γ eZ`, sphere rate `γ/2` | none |
| PS2.4 trajectories | position ODE from `Y₀` column | `(u,v)` part `= −γY₀ eX`: `Ẋ=−γY+F₁, Ẏ=F₂`; Tau Ceti theorem is global | true; two routes described | C04 |
| PS3.1 drift-free criterion | `γ=0`: `∫₀^{P/ω} ω g(ωt)dt`; reflection in plane ∋ `ez` | `= P·mean g`; `Ω_z ↦ −Ω_z`, so `g(T+P/2)=−g(T)`, mean 0 | true; agrees with Walker2022 App. C | C05 |
| PS3.2 averaged trajectory | `φ=θ−G(ωt)`; `γ=0` | `φ' = γ f(φ+G,ωt)`, ε=`|γ|/ω`, horizon `H/|γ|`; `γ=0`: `φ'=0`, exact | true via PO4.1 / PA4.3 | none |
| PS3.3 moving average | split `θ = θbar + G + err` over one cycle | mean of `G` is 0; `|θbar(t+s/ω)−θbar(t)| ≤ Lip·P/ω`; lift `+2π` shifts both | true | C03 (`LipTime`) |
| PS3.4 orbit description | `B(r)=(r²−1)/(r²+1)`, r→0, 1, ∞ | −1, 0, 1 not attained: only `|B|<1` gives a spheroid | true; `B` undefined in README | C03 |
| PS4.1 small drift | `g_ω = k + d/ω` | `ω g_ω = ωk + d`; constant `γ/2+d`; matches PA4.3, PO4.1 | true; SI (21) unread | question |
| PS4.2 perturbed response | residual size | `ω·o(1/ω)=o(1)`; `ω·O(1/ω²)=O(1/ω)`; PA4.1 gives `O(ε)+o(1)` | true given ES6.4 | R01 |
| PS4.3 rigid and slow limits | `s_T=0`; coefficient Lipschitz in `T` | `g=0`, `θ' = γ(1/2−η cos2θ−χ sin2θ)`; residual `≤ |γ|·Lip·ωH + ω‖g‖` | true | none |
| PS5.1 model | sphere in shear | torque `−q(θ'−γ/2)` vanishes at half vorticity `γ/2` | consistent | R01 (ES7.1) |
| PS5.2 angular law | rederived balances; `a=0,L=1,β=1,b=q=0` | `(βL+b)v−βm₁Ω=−βm₁S−βWH₀`; test: `Ω=S`; `S=γ sin²θ` gives `γ/2(1−D/(D+q)cos2θ)`; θ=0, B=1: rate 0 | true | R02 |
| PS5.2 `L·m2−m1² = L⁴/12`, `D>0` | `a=0,L=1,β=1,b=0`; `a=−1/2` | `D=1/12` in both; `b>0` only increases `D` | true for all real `a` | C01 |
| PS5.3 specialization | `L=2π, β=2` | numerator `16π⁴/3+16π³b/3+8π²ab+4πa²b = 4σ`; body-free `D=4π³/3`, factor `3/(2π³)`, weight `s−π` | true; matches Gaffney2022 l.351 | C03 |
| PS5.4 averaging semantics | primitive of weighted `h_T`; speed of perturbed centreline | periodic primitive, mean 0; `sqrt(1+δ²h_s²)`; `δ(|γ|+ωδ)` | true; matches l.352 orders | none |
| Worked examples | `h=s(L−s)sinT`; `h=s²(L−s)sinT`, `a=b=0` | `L³b(a+L/2)/(6(βL+b))`; `L⁵/120` | true | N03 |
| `eliminate_transverse` (Lean) | as PS5.2 test instance | `Ω=S` on both sides | true but a stand-in | R02 |

- Source locators checked against the text: 5 of 7 (main-paper equations (1)–(2), (3), (4), (5), and the body-free formula of SI (20) against its copy in the letter, Gaffney2022 l.351); Walker2022 Appendix C also read.
- Library declarations opened at the pin: 1 (`ContinuousLinearMap.existsUnique_hasDerivAt_add`, `TauCeti/Analysis/ODE/Inhomogeneous.lean` line 34).
- Cross-roadmap citations resolved: PA1.2, PA1.3, PA2.2, PA3, PA4.1, PA4 at the head of PeriodicAveragingForODEs; PO1–PO5, PO4.1, PO5.2 at the head of PlanarOrientationDynamics; 16 ES citations unresolved (R01).
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; it cannot see ExteriorStokesResistance, which has no folder anywhere.
- Elaboration of `Suggested.lean`: succeeds, one warning (`sorry` in `effectiveDrag_pos`); no `set_option`, no sorried data. Elaborated signatures compared with the README: no binder lost.
- One-tactic probe on `effectiveDrag_pos` (`simp`, `positivity`, `rfl`, `exact?`): not closed.
- Changes outside the folder: none.
- Overlap check: read PlanarOrientationDynamics, PeriodicAveragingForODEs, StokesReciprocity (and the scope of IncompressibleFlows by search only); averaged coefficients and amplitude bound are owned by PlanarOrientationDynamics PO4, centred primitives and the `g + d/ω` family by PeriodicAveragingForODEs PA1 and PA4.3, stress and boundary-work response by StokesReciprocity; this roadmap cites each and owns none of them; exterior solvability and resistance have no owner (R01).

Source independence: 9 passages compared with 2 sources (Gaffney2022, Walker2022), none shared beyond formulas; largest share Gaffney2022, 7 of 7 locators; contents compared with Gaffney2022 (an unsectioned letter): independent, the example is moved to its own last layer and Layer 1 has no counterpart; the Supplemental Material could not be read.

Research link: The headline is a rigorous form of the Proposition of Gaffney, Dalwadi, Moreau, Ishimoto and Walker (2022), that fast-deforming planar swimmers in shear follow Jeffery orbits on average, with the antiperiodic-gait criterion of Walker et al. (2022, Appendix C); rests on the two texts read.

## Not verifiable

- Supplemental Material of Gaffney2022 (SI (7)–(19), (21); `rho`, zeta): publisher link refuses access, not in the open-archive copy; PS4.1 and PS5.3 were checked by recomputation only.
- Gray and Hancock (1955): publisher page refuses access; cited only for the origin of the local-drag approximation.
- Every statement attributed to ES1–ES7.2: no text exists to check (R01).

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: the main source is an eight-page physics letter proving its Proposition by formal multiple scales (Gaffney2022 lines 94–98, 285–334); the uniform `C/ω` bounds of PS3.2–PS3.3 and PS4.2–PS4.3 are stated in no refereed source I read.
- Scope: `ξ = 1/2` (PS2.3) is a strengthening of the source, which keeps a general `ξ(T)` and an effective shear rate `2γ·mean ξ` (Gaffney2022 lines 283, 326); my recomputation agrees with the README.
- Licence: the copy read is the open-archive deposit marked CC BY 4.0 (Gaffney2022 line 20); the Supplemental Material's licence and text were not seen.
- Not tested: wording and arrangement of PS5.1–PS5.3 against the Supplemental Material, which they follow most closely.
- The description says ExteriorStokesResistance is withheld pending an outside coordination and that this pull request "should not merge before its supplier specifications are available"; whether to hold it open meanwhile is yours to decide.
