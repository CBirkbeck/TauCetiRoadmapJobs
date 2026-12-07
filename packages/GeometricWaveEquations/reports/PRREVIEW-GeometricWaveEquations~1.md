# Review of GeometricWaveEquations (pull request #4399 at b5ee447)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons, both repaired by a few sentences. The opening sentence says that the quadratic terms of all the equations treated are null forms, which is false for the Zakharov system; and §11.1 plans, as its own, the `L²` Neumann and div–curl estimates on the unit ball of `ℝ³`, which the supplier contracts of YangMillsConnectionsAndCaloricGauge on main already ask of PDE for every `1 < p < ∞` and `d ≥ 2`. Every theorem, identity, exponent and Check that could be recomputed or read in a source was found correct, and the Lean file elaborates with `sorry` as its only warning. There are four small corrections and one format note, none blocking, and three points for the human reviewers.

## R01 (P2) — The Zakharov system does not have null-form quadratic terms, so the opening sentence of the Summary is false for it

The Summary, lines 3–7, lists the wave maps, the three gauge-field equations and the Zakharov system and continues "Their quadratic terms are **null forms**, such as `Q₀(φ, ψ)` …, which vanish on pairs of parallel plane waves." A reader takes from this that Layer 12 rests on Layers 1–2, and it does not.

For the Zakharov system the quadratic terms are `nu` and `Δ|u|²`. Take the parallel plane waves `n = cos(2π(x·η − t|η|))` and `u = e^{2πi(x·ξ − 2πt|ξ|²)}` with `ξ` a positive multiple of `η`: the product `nu` is not zero, and neither is it for any other pair of directions, so nothing vanishes on parallel waves. The README agrees with this everywhere else: the route of §12.2 (lines 2236–2242) closes the estimates with the resonance identity between the paraboloid and the cone and Strichartz estimates for the Schrödinger group, and the Dependencies of Layer 12 (lines 2311–2312) name no section of Layers 1–11.

The smallest change is to restrict the sentence: "The quadratic terms of the first four are null forms …; the Zakharov system, whose coupling `nu`, `Δ|u|²` is not a null form, is solved in the restriction spaces of the paraboloid and the cone (Layer 12)." The description of the pull request has the same clause ("whose quadratic terms are null forms: … and the Zakharov system") and needs the same restriction.

## R02 (P2) — The `k = 0` elliptic estimates on the ball of §11.1 are the case `p = 2`, `d = 3` of two statements that YangMillsConnectionsAndCaloricGauge already contracts from PDE

§11.1 (lines 1985–1991) proves, as this roadmap's own, that the Neumann problem `Δu = f`, `x·∇u = x·V` on the unit ball has `‖∇u‖_{H^{k+1}} ≤ C(‖f‖_{H^k} + ‖V‖_{H^{k+1}})` and that fields with `x·a = 0` on `∂B` have `‖a‖_{H^{k+1}} ≤ C(‖curl a‖_{H^k} + ‖div a‖_{H^k})`, for `k = 0, 1`; the scope section says "PDE does not own regularity up to the boundary for the Neumann problem; §11.1 proves the `L²` estimates on balls that Layer 11 needs" (lines 2370–2371). An implementer then has two plans for one estimate, with two owners.

On main, `TauCetiRoadmap/YangMillsConnectionsAndCaloricGauge/README.md`, under its exact supplier contracts (lines 2495 and 2498, the two statements headed "What PDE must provide", consumed by its §4.1, line 727), already asks PDE for exactly these two estimates for all `1 < p < ∞` and `d ≥ 2`: `‖∇u‖_{W^{1,p}} ≤ C(d, p)(‖f‖_{L^p} + ‖V‖_{W^{1,p}})` for the Neumann problem with the same compatibility condition, and `‖a‖_{W^{1,p}(B₁)} ≤ C(d, p)(‖da‖_{L^p} + ‖∂^ℓa_ℓ‖_{L^p})` for `x^ℓa_ℓ = 0` on `∂B₁`. At `p = 2`, `d = 3` these are the `k = 0` items of §11.1 word for word, and §11.1 itself consumes that §4.1.

The smallest change: for `k = 0` cite those two contracts at `p = 2`, `d = 3` instead of stating and proving the estimates, keep in §11.1 what they do not give (the `k = 1` estimates and the uniformity on `B_r`, `½ ≤ r ≤ 1`), and say so in the scope sentence about PDE and in the description. If the author prefers this roadmap to be the owner of the `L²` case, the text must say in one clause how its statement differs from the contracted one; at `k = 0` I see no difference.

## C01 — The Summary states the local theory of wave maps for `s > d/2` without `d ≥ 2`

The headline "For `s > d/2`, data in `H^s × H^{s−1}` have unique local wave maps" (line 20) is made by §3.5 only under "Let `d ≥ 2`" (line 724), and the Lean statements carry `2 ≤ finrank ℝ E`. Add "for `d ≥ 2`" to the Summary, or state the one-dimensional case in a layer.

## C02 — §5.1 identifies its Lorentz gauge with a Tau Ceti declaration that the pinned revision does not contain

Line 915 says the gauge "is Tau Ceti's Lorentz gauge `TauCeti.eLorentzNorm`", and the `*Needs:*` line of §5.1 and the Dependencies of Layer 5 cite "Tau Ceti's decreasing rearrangement, Lorentz gauge, K-method and Hardy–Littlewood–Sobolev inequality" without qualification. At the pinned revision `2fd255d` the five files named in the supplier contract do not exist (`MeasureTheory/Function/Lorentz.lean`, `MeasureTheory/Function/DecreasingRearrangement.lean`, `Analysis/Normed/Interpolation/CompatibleCouple.lean`, `Analysis/Normed/Interpolation/RealMethod/Basic.lean`, `MeasureTheory/Integral/RieszPotential/Basic.lean`); I found all six declarations at the later revision `34bc930`, as the contract says. The contract is accurate; the layer text is not, for a reader at the pin. Say in §5.1 that the supplier at the pin is NoncommutativeIntegration §1.5–§1.6 and §2.5, and that the Tau Ceti declarations realise it from the later revision on.

## C03 — The module docstring of `Suggested.lean` does not say which headline theorems are left out and what each lacks

The docstring says the file states "headline theorems of the roadmap" and that everything else is in the README. The Summary's headlines that the file does not state are the Besov theory with scattering in `d = 2, 3` (§8.3), the Lorenz-gauge theorem (§10.3), the finite-energy Yang–Mills developments (§11.3), the local theory of the Zakharov system (§12.2) and every statement about rough data; the description of the pull request lists them, the docstring does not. One sentence each, naming the missing carrier (homogeneous Besov norms; distributional finite-energy solutions; local `H¹` developments; restriction-space solutions), is enough.

## C04 — A compact smooth retract of an open set need not be a submanifold of one dimension, so `IsSmoothRetract` is slightly wider than "the same class of sets"

Layer 3 (lines 549–550) and the docstring of `IsSmoothRetract` say that compact sets with a smooth retraction from an open neighbourhood are "the same class" as the compact smooth submanifolds without boundary. The disjoint union of a point and a circle in `ℝ²` satisfies `IsSmoothRetract` (retract a neighbourhood of each component separately) and is not a submanifold of a fixed dimension, which Layer 5 assumes when it writes `k = dim N`. No theorem is affected, since a continuous map from `ℝ × E` stays in one component. Say "whose components are compact smooth submanifolds, possibly of different dimensions".

## N01 — Line numbers after the names of library declarations

The supplier contracts give a file and a line for each Mathlib and Tau Ceti declaration (for example `Mathlib/Analysis/Distribution/Sobolev.lean:153`). The lines are right at the pins and will drift with the next commit; the declaration's name and file suffice.

## Questions for the author

- §2.5, last item: does KM95D, Theorem 2 (iii), state the failure of the logarithmic estimate for the forms `Q_{0j}` as well as for `Q_{ij}`? The README says "fails for every `Q = Q_{αβ}`" and cites a counterexample for `Q₁₂` only; rotations carry `Q₁₂` to every `Q_{ij}` but not to `Q_{0j}`. I could not read KM95D.
- §12.3 cites BHHT, p. 4 of arXiv version 1, for the threshold `‖u₀‖₂ ≤ ‖Q‖₂`; in version 2, the one the arXiv serves, that sentence is on p. 3. Is the page that of version 1?

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 identity `2Q₀ = P(φψ) − φPψ − ψPφ` (Lean) | Leibniz; plane waves `cos a`, `cos b` | `Q₀ = 2π²(\|η\|\|ζ\| − η·ζ)(cos(a−b) − cos(a+b))`; zero for `η ∥ ζ` | true | none |
| §1.1 symbol identities and wedge bounds | `η = ζ`; `η = −ζ + δe` | `8\|η\|³` against `2\|η\|³` up to constant; `\|ζ\|δ²` against `\|ζ\|²δ` | true; FK Lemma 13.2 read | none |
| §1.2 Foschi–Klainerman conditions | scaling; KS97 cases; KM93 case | `λ^{β−(d+1)/2}` against `λ^{α₁+α₂−d}`; `(0, d/2, β₋ = ½)` admissible; `(1, 0)` excluded at `d = 3` | agrees with FK Theorem 1.1, (4)–(10) | none |
| §1.3 Klainerman–Machedon estimate (Lean, `d ≥ 1`) | `d = 1, 2, 3`; scaling | `d = 1`: `Q₀ = −2(f′G′ + g′F′)`, integral `½‖f′‖²‖G′‖²`; `d = 2`: `1 ≤ 3/2`, `β₋ = 1 ≥ ¼`; both sides `λ^{3−d}` | true | none |
| §1.3 failure for `∂_t(φψ)` (Lean) | `d = 3` endpoint; scaling | `(α_i, β₋) = (1, 0)` excluded; both sides `λ^{−2}`; low–high case is the false `L²L^∞` endpoint | consistent; KM93 not read | none |
| §2.1 norms and Checks | cut-off free wave; `\|ξ\| ≤ 1`, `\|τ\| ≈ M` | `\|\|τ\| − \|ξ\|\| ≤ \|τ − \|ξ\|\|`; ratio `M` | true; KS02 Def. 3.10, Props 3.9, 3.12 read | none |
| §2.4 algebra and sharpness (Lean) | transverse sectors at `\|ξ\| ≈ N` | exponent `s + θ + (d−1) + (d+1)/2 − 2s − d = θ − s + (d−1)/2` | agrees with KS02 Thms 7.2, 7.3, 7.7, Prop. A.1 | none |
| §2.5 null forms in `H^{s,θ}` (Lean) | `\|ξ\| ≲ 1`, `\|τ\| ≈ M` | ratio `M^{1−θ}`, unbounded iff `θ < 1` | agrees with KS02 Thms 7.1, 7.5, Lemma 7.6 | none |
| §3.1 sphere equation (Lean) | geodesic `(cos t, sin t, 0)`; `m = 1`; `m = 0`; `d = 0` | `Pu = −u = (0 − 1)u`; `S⁰` has tangent cone `{0}`; empty sphere forces `I = ∅` | true | none |
| §3.2 constraint propagation | sphere; data `(p, p)` | `Pψ = −2Q₀(u,u)ψ`; `∂_tψ(0) = 2` | route sound; Tao Ex. 6.4 not read | none |
| §3.5 local theory (Lean) | hypotheses against source | KS02 Main Theorem (a): `n ≥ 2`, `s > n/2`, p. 3 | agrees | C01 |
| §3.5 ill-posedness (Lean) | self-similar map; rescaling | `\|u\|² = (4t²r² + (t² − r²)²)/(t² + r²)² = 1`; norms `λ^{s−3/2}`, `L²` part `λ^{−3/2}` | true for every `s < 3/2` | none |
| §4.1 small data, `d = 3` (Lean) | Christodoulou's order; `S²` | `k = (3+1)/2 + 2 = 4`; `Γ¹₁₂ = −tan u²`, `Γ²₁₁ = cos u² sin u²` | consistent; sources not read | none |
| §4.2 one dimension (Lean) | null coordinates | `P = 4∂_η∂_ξ`; `∫\|Du\|³\|D²u\| ≤ CE‖D²u‖₂²` | true | none |
| §5.2 gauged equation | expansion | `D^αD_α = −P + 2A^α∂_α + (∂^αA_α) + A^αA_α`; `−F^α{}_βq_α = F_{βγ}q^γ` | true | none |
| §5.3 exponents of SS02 (5.21) | `m = 5`, `k₁ = k₂ = 0` | printed sum `m/(m−2)`; repaired `2/3 + 1/3 = 1` | arithmetic right; SS02 not read | none |
| §5.4 groups and symmetric spaces | reconstruction; `U(1)` | `s⁻¹ds = 2g₋⁻¹bg₋`; `g₊⁻¹g₋ = e^{iθ}`, `g₊g₋⁻¹ = e^{−iθ}` | agrees with NSU 1.4–1.6, 4.3, 4.4, 4.7, 5.1–5.6 | none |
| §6.1–§6.2 envelopes and gauge | admissibility; antisymmetry; split | `(2, 4)` admissible iff `d ≥ 5`; `2φ̃∂φ̃†∂ψ = −2A∂ψ + 2∂φ̃(φ̃†∂ψ)` | agrees with WM I (31), (41), (44), (45), Prop. 6.1 | none |
| §6.3 `d ≥ 5` (Lean) | range of `s′` | WM I Theorem 1.1: `n ≥ 5`, bound for `\|s − n/2\| < ½` | agrees | none |
| §7.2 slips in WM II Theorem 3 | `d = 2` | (24) prints `2^{(n−1)k}`, (91) has `2^{(n/2−1)k}`; (26) prints `2^{nk}`, `2^{(n−1)k}` | slips confirmed | none |
| §7.4 `ℓ²` spaces and Moser estimate | statement against source | Tataru 2005 Thm 4.1 (i)–(vii), Thm 4.3 (4.11)–(4.12) | agrees | none |
| §8.1 spheres (Lean) | hypotheses | WM II Theorem 1: `n ≥ 2`, `s` close to `n/2` | agrees | none |
| §8.2 general targets (Lean, `d = 2`) | range of `s`; sign of `S` | Tataru 2005 Thm 1.2 (i): `s ≥ n/2`, (1.4); `⟨S, ν⟩ = −⟨II, ν⟩` | agrees | none |
| §8.3 Besov data | statement against source | Tataru 2001 Thm 1 (5)–(6), Thm 2 | agrees | none |
| §9.1, §9.4 Yang–Mills and MKG in temporal gauge (Lean) | `β = k`, `β = 0`; `U(1)`; linearisation | `∂_t²A_k = Σ_j D_jF_{jk}`; `ΔA_k − ∂_k div A`; `Σ_k ∂_k∂_ta_k = −Im(φ̄∂_tφ)` | signs consistent; EM not read | none |
| §10.1 Coulomb system | expansion; constant `a = c` | `Pφ = 2ic·∇φ − \|c\|²φ` solved by `e^{−ic·x}ψ`; `½ε_{ijk}Q_{ji}(w_k, φ) = a·∇φ` | true | none |
| §10.2 bound (i) and dependence (Lean) | growth; residual gauge | `d/dt‖φ‖₂ ≤ (2ℰ)^{1/2}`; `‖∂_tφ‖₂ ≤ ℰ^{1/2} + Cℰ^{3/4}‖φ‖₂^{1/2}`; `e^{iχ(t)}` excluded by decay | consistent; KM94 not read | none |
| §10.3 Lorenz gauge | ST's system as printed | `dℰ/dt = −∫E·J − ∫E·J = −2∫E·J` | README's correction right; Thm 2.5 agrees | none |
| §11.1 estimates on the ball | `u = (−y, x, 0)`; Hölder; pure gauge | `8π/3 = 16π/3 − 8π/3`; exponent `1/6`; `‖A‖_{H¹} ≈ k`, `‖∂O‖_{H¹} ≈ k²` | true; ownership: R02 | R02 |
| §12.1 conservation and first-order form | computation | `(i∂_t ∓ ω)n_± = ∓ω⁻¹(∂_t²n − Δn) = ±ω\|u\|²`; `dH/dt = 0` | true | none |
| §12.3 `d = 2` (Lean) | constant; junk value | SolitaryWavesAndBlowUp constant at `d = α = 2`: `2‖Q‖₂⁻²`; `d ≠ 2`: `λ^{−d}` against `λ^{2−2d}`, set empty | true | none |
| §12.3 `d = 3` (Lean) | critical point | `X* = 16/(9C²M)`, `f(X*) = X*/3`; any `c ≤ 16/(27C²)` works | true | none |
| Summary, opening sentence | Zakharov, parallel plane waves | `nu = cos(·)e^{i(·)} ≠ 0` | false for the Zakharov system | R01 |
| `IsSmoothRetract` | point ⊔ circle | retract exists; dimensions 0 and 1 | wider than stated | C04 |

Downstream use: small critical data for wave maps (§8.2, Lean `d = 2`), 6 clauses: target → `IsSmoothRetract`, SobolevMapsBetweenManifolds §9.2; data → `IsWaveMapData`, §3.4; smallness → `homSobolevSqVec`, Conventions; solution → `IsWaveMapOn`, §3.1; `Ḣ^s` bound → §8.2 with §7.4; continuation → §3.4–§3.5.

Downstream use: the null-form estimate for free waves (§1.3), 4 clauses: free waves → `IsFreeWave`, SemilinearWaveEquations Conventions; `Q₀` → §1.1; norms → `homSobolevSq`, Mathlib's `𝓕`; bound → §1.2 (`d ≥ 2`), null coordinates (`d = 1`).

Downstream use: finite-energy Maxwell–Klein–Gordon in the Coulomb gauge (§10.2), 5 clauses: Coulomb data and `𝓘` → §10.2; `a₀` → PDE §3.4 with the extension stated in the contract; solutions → `IsSmoothCoulombMKG`, §9.4, §10.1; estimates → §1.3–§1.4, PDE §8.3; uniqueness class → §10.2 (i)–(ii).

- Source locators checked against the text: about 75, in KS02, FK, WM I, WM II, NSU, ST, Tataru 2001 and Tataru 2005 (the last two in the author's preprints), Oh (two articles) and BHHT.
- Library declarations opened at the pins: 17 of Mathlib (all found in the files named), `MeasureTheory.Lp.fourierMultiplierCLM` in `TauCeti/Analysis/Fourier/L2Multiplier.lean`; six Tau Ceti declarations found only at the later revision the README names (C02).
- Cross-roadmap citations resolved on main: 42 section headings in 13 roadmaps, all present; contents read for SobolevMapsBetweenManifolds §9.2, SemilinearWaveEquations §6.4, YangMillsConnectionsAndCaloricGauge §4.1 and §4.3, NoncommutativeIntegration §1.5, §1.6 and §2.5, FourierRestrictionSpacesAndKdV §1.2, SolitaryWavesAndBlowUp §3.3.
- Dependency check: `depcheck: 48 roadmaps, 211 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration: `Suggested.lean` elaborates, 21 `sorry` warnings and nothing else; no `set_option`, no sorried data; the elaborated types of all 50 declarations were compared with the README, and the binders they drop are instance arguments the declarations do not use.
- One-tactic probe: none of the 21 theorems closes by `rfl`, `simp`, `infer_instance` or `intros; rfl`.
- The pull request changes nothing outside the folder; its title and description agree with the head apart from the clause named in R01.
- The worker's automatic checks all passed.

Overlap check: read SemilinearWaveEquations, YangMillsConnectionsAndCaloricGauge, CriticalDispersiveScattering, FourierRestrictionSpacesAndKdV, IntegrableDispersiveEquations, PDE; shared: the Neumann and div–curl estimates on the unit ball, owner PDE by the contract of YangMillsConnectionsAndCaloricGauge (R02); nothing else shared (the null condition is SemilinearWaveEquations §6.4's and is cited; the hyperbolic Yang–Mills equation is disclaimed by YangMillsConnectionsAndCaloricGauge and owned here).

Source independence: 15 passages compared with 8 sources, none shared beyond formulas and standard names; largest share KS02, about 28 of about 270 source mentions; contents compared with KS02: independent (only §2.1–§2.5 draw on it, in the order that the `*Needs:*` lines of §2.2–§2.5 force, and KS02's §§4, 8 and 9 have no counterpart).

Research link: The headline targets are the theorems of Klainerman–Machedon (1993–95), Klainerman–Selberg (2002), Tao (2001), Tataru (2001, 2005), Shatah–Struwe (2002), Eardley–Moncrief (1982) and Bourgain–Colliander (1996); the README's consumers name the threshold theorem for energy-critical wave maps and critical Yang–Mills theory. Rests on the README and the sources read.

## Not verifiable

- Tao, *Nonlinear Dispersive Equations* (§3.2 Exercise 6.4, §3.5 p. 294 and (6.17), and all other locators): the publisher's page refuses access; no legal copy found.
- Christodoulou (1986) and Sideris (1989), §4.1: paywalled.
- Eardley–Moncrief I and II, §9.1–§9.4: Project Euclid refused the request; text not read.
- KM94, §10.1–§10.2: Project Euclid offers no open file.
- KM95 (Annals), §11.1–§11.3: paywalled; only Oh's restatement of its main theorem was read.
- Bourgain–Colliander and Ginibre–Tsutsumi–Velo, Layer 12: paywalled.
- KM93 with its erratum, KM95D, KS97, SS98, SS02, Tataru's survey of 2004: paywalled or no legal copy.
- Printed page numbers of NSU and Tataru 2005: only the arXiv version and the author's preprint were read; the theorem and equation numbers agree, except that the arXiv version of NSU numbers two theorems (5.6).

## Source issues

- **Misprint** in KS02 at p. 2 (arXiv version 1), definition of `Q_{ij}`: the source says the second term is the first one repeated, so the form is zero; it should be `∂_iφ∂_jψ − ∂_jφ∂_iψ`; affects nothing.
- **Misprint** in WM II at Theorem 3, (24) and (26), p. 15 (arXiv version 3): the source says the powers are `2^{(n−1)k}` and `2^{nk}`; it should be `2^{(n/2−1)k}` and `2^{nk/2}`, as in (91); affects nothing.
- **Misprint** in WM II at Theorem 3, (27)–(28), p. 15: the source says `‖ψ‖_{N_{k₂}}` in (27) and assumes `φ ∈ S_{k₂}` in (28); it should be `‖F‖_{N_{k₂}}` and `φ ∈ S_{k₁}`; affects nothing.
- **Error** in NSU at Theorem (1.5) and Corollary (5.5) (arXiv version 1): the source says the map is recovered as `g₊·g₋`, respectively `g₊g₋⁻¹`; it should be `g₊⁻¹g₋`, since `(d + a ± b)g_± = 0` gives `s⁻¹ds = 2g₋⁻¹bg₋` only then; affects a stated result.
- **Misprint** in NSU at Corollary (1.6) (d) (arXiv version 1): the source says the sums run over `j` and gives no right side; it should be sums over `k`, equal to zero; affects nothing.
- **Error** in ST at (1.1) with (1.5), pp. 1–2 (arXiv version 1): the source says the Maxwell source is the current with a sign for which the energy changes at the rate `−2∫E·J`; it should be the opposite sign, which conserves the energy; affects a stated result.
- **Misprint** in Tataru2005 at Theorem 1.2 (author's preprint): the source says (1.5) has inhomogeneous `H^{n/2}`, (1.6) has `φ[0]` on the right, and (iv) concludes for `φ_n − φ₀`; it should be `Ḣ^{n/2}`, the difference of the data, and `φ_n − φ`; affects nothing.

## For the human reviewers

- Scope: Layer 12 (the Zakharov system) uses no section of Layers 1–11 (README lines 2311–2312) and its nonlinearity is not a null form (R01); whether it belongs in a roadmap of geometric wave equations is yours to decide.
- Licence: §1.4 rests on Klainerman and Machedon's erratum to KM93, described as "two unnumbered pages" with no journal, repository or address (README lines 277 and 2610–2612); I could not find or classify it.
- Licence: Tataru 2001 and Tataru 2005 were read as preprints on the author's own page at Berkeley; the README cites the 2001 article by the pages of that preprint.
