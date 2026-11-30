# Review of SemilinearWaveEquations (pull request #3309 at 1ac0544)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. Two are in `Suggested.lean`: the scattering statements let the limit profile be an arbitrary function, so every pair of curves satisfies them, and the non-concentration theorem is false for `t₀ ≤ 0`. Two are in the README: the Lorentz-invariance target is false for solutions that solve the equation only for `t ≥ 0`, and the Moser estimate of §2.4 restates, at integer order, the composition estimate that CompressibleEulerEquations §4.3 owns on main. There are six small corrections and three format notes, none blocking; most of the cited books and journals could not be read legally, and the humans are asked to look at the parallel between Layers 1–5 and the source cited most.

## R01 (P1) — The scattering statements quantify over an arbitrary function `φ : E → ℂ`, so they hold for every pair of curves and assert nothing

`exists_tendsto_waveProfile_of_critical` (`Suggested.lean`, lines 252–256) and the last clause of `exists_tendsto_waveProfile_of_small` (lines 199–200) conclude `∃ φ : E → ℂ, Tendsto (fun t ↦ ∫⁻ ξ, ‖waveProfile s t (u t) (v t) ξ - φ ξ‖ₑ ^ 2) atTop (𝓝 0)`. Nothing makes `φ` measurable, and Mathlib's `lintegral` of a non-measurable function is the lower integral (the supremum over simple functions below it). So an implementer can discharge the §5.4 headline with no wave equation at all.

The construction: write `w_t` for the profile at time `t`. There are continuum many pairs `(t, K)` with `t ∈ ℝ` and `K ⊆ E` compact of positive measure, and each such `K` has continuum many points. By transfinite recursion pick for each pair a point `ξ ∈ K` not picked before and set `φ(ξ) = w_t(ξ)`; put `φ = 0` elsewhere. For every `t` the set `{φ = w_t}` meets every compact set of positive measure, so `{w_t ≠ φ}` contains no measurable set of positive measure, no nonzero simple function lies below `‖w_t − φ‖²`, and the integral is `0` for every `t`. The limit holds with `u`, `v` arbitrary.

The smallest change: take the limit in `L²`, `∃ φ : Lp ℂ 2 (volume : Measure E), …` with `(φ : E → ℂ) ξ` in the integrand (or require `MemLp φ 2`), in both theorems.

## R02 (P2) — The non-concentration theorem is false for `t₀ ≤ 0`

`tendsto_lintegral_ball_of_isNLWSolution` (`Suggested.lean`, lines 218–222) has no hypothesis `0 < t₀`. For `t₀ ≤ 0` the interval `Ico 0 t₀` is empty, every clause of `IsNLWSolution 1 m (criticalPower E) t₀ u v` holds vacuously (the space-time clause integrates over `Ico 0 T′ = ∅`), and `u` is an arbitrary curve. Take `t₀ = 0` and, for `t < 0`, `u(t) = c_t·1_{B(x₀, −t)}` with `c_t` chosen so that `∫|u(t)|^{2*} = 1`; each `u(t)` is in `L²`, and `∫_{B(x₀, t₀ − t)} |u(t)|^{2*} = 1` for all `t < 0`, which does not tend to `0`. The README statement of §5.1 is correct, since its cone `0 ≤ t < t₀` presupposes `t₀ > 0`.

The smallest change: add `(ht₀ : 0 < t₀)`.

## R03 (P2) — The Lorentz-invariance target of §1.3 is false for the roadmap's classical solutions

In §1.3 (line 180) the target reads "the boost of a classical solution, `u` composed with the Lorentz transformation of velocity `v`, is again a classical solution". A classical solution in this roadmap (§2.4, `IsClassicalSolution`) satisfies the equation only at points with `t ≥ 0`. The boost evaluates `u` at time `(t − v·x)/√(1 − |v|²)`, which is negative on part of `{t ≥ 0}` when `v ≠ 0`. Instance: `u(t, x) = h(t)` with `h = 0` on `[0, ∞)` and `h(t) = t⁴` for `t < 0` is `C²` and solves `(NLW)` for `t ≥ 0`; its boost along `x₁` equals `h((t − vx₁)/√(1 − v²))`, which at `t ≥ 0`, `vx₁ > t` has `∂_t²` and `Δ` terms that do not cancel against `|u|^{p−1}u` (`Pu_v = h″(s)` at the boosted time `s < 0`, and `h″ + h^p ≠ 0`). The commentary already says that Tao states (3.13) for global solutions only; the target needs the same hypothesis.

The smallest change: state it for functions that solve the equation on all of `ℝ × E` (or on an open set, with the boost solving it on the preimage).

## R04 (P2) — The Moser estimate of §2.4 is, at integer order, the composition estimate that CompressibleEulerEquations §4.3 states on main

§2.4 (lines 369–370) asks to prove `‖G(u)‖_{H^s} ≤ C(s, G, ‖u‖_∞)‖u‖_{H^s}` for smooth `G` with `G(0) = 0`. CompressibleEulerEquations on main, `TauCetiRoadmap/CompressibleEulerEquations/README.md` line 920 (§4.3, Composition), states `‖Φ(u) − Φ(Ū)‖_{Hᵏ_Λ} ≤ C(Φ, K, k)‖u − Ū‖_{Hᵏ_Λ}` for smooth `Φ`, `u` with values in a compact `K`, and `Λ = 0` (the space `ℝⁿ`). With `Ū = 0` and `K` the ball of radius `‖u‖_∞` this is the §2.4 estimate for integer `s`, and the route of §2.4 uses only the derivatives `∂^α u`, `|α| ≤ s`. Neither §2.4, the scope section nor the supplier contracts mention that roadmap, so the object has two owners. The stated derivation "from the tame product estimate" also covers polynomial `G` only.

The smallest change: cite CompressibleEulerEquations §4.3 in the *Needs* line of §2.4 and in the supplier contracts, and drop the Moser sentence; if real `s` is wanted, keep it with one clause saying it is the non-integer case.

## C01 — Five sentences of the Tau Ceti contracts are cut off

In "From Tau Ceti" the bullets end "`sin(2πt‖ξ‖)/(2π‖ξ‖)`.3 and Layers 2–3." (line 1196), "(`Uniqueness.lean:190`).1." (line 1202), "(`:339`).1 and §3.1." (line 1206), "(`SobolevStrichartz.lean:220`).1–§2.2, §3.4 and Layer 5." (line 1213) and "conjugated by dilations.3." (line 1215). The words "Used in §1" (or similar) are missing, so the reader cannot tell which sections consume each declaration. Restore them, as the Mathlib bullets have them.

## C02 — Morawetz is referred to as "he"

§4.1 (lines 563–564) writes "his `P(u)`", "his `u` is real" and "He assumes `m > 0`". The author of the 1968 paper is Cathleen S. Morawetz. Write "Morawetz's" and "she", or avoid the pronoun.

## C03 — The route of §4.1 proves the Morawetz estimate with `2E`, not `4E`

With the multiplier `2|x|⁻¹(x·∇u + u)` the bulk terms are twice the displayed left side, and the two time-boundary terms are each at most `2‖∂_r u‖₂‖∂_t u‖₂ ≤ 2E`, so the route gives `2·(left side) ≤ 4E`. The display (line 552), the corollary `(4(p + 1)/(p − 1))E` and the Lean constant are therefore true but twice what the route yields. Either halve the constants, or say that `4E` is not the constant of the route.

## C04 — The scope says §8.1 owns stationary phase in `d` variables, but §8.1 states no such target

The scope section (lines 1132–1133) says the Klein–Gordon decay "needs stationary phase in `d` variables, which no roadmap supplies, so §8.1 owns it". §8.1 states only the decay estimates; the oscillatory-integral bound appears in its route as Hörmander's Theorem 7.2.1. An implementer of a later roadmap who needs that bound finds no statement to cite. Either add the kernel bound for `e^{it⟨D⟩}⟨D⟩^{−a}` as a bullet of §8.1 with its hypotheses, or reword the scope to "§8.1 proves what it needs inside its route".

## C05 — The scope does not mention the linear Klein–Gordon energy identity and finite propagation of RelativisticQuantumFieldTheory §1.2

The scope (line 1136) names only that roadmap's causal Green operators (§1.1). Its §1.2 (`TauCetiRoadmap/RelativisticQuantumFieldTheory/README.md` line 232) proves the local energy identity on truncated cones and finite propagation at speed one for the forced linear Klein–Gordon equation, which is the linear case of §1.2 here and the statement its route applies to `w`. Add one clause saying that §1.2 here is the nonlinear statement, and whether it consumes the linear one.

## C06 — The description calls LorentzianGeometry an open roadmap and omits one supplier section

"The open LorentzianGeometry roadmap (TauCetiProject/TauCetiRoadmap#2232) leaves wave equations on Lorentzian manifolds outside its scope": LorentzianGeometry is on main. The right text is "LorentzianGeometry leaves …". The supplier list gives "PDE §1.3, §1.4, §7.2 and §8.3", while §6.2 and the PDE contract also consume §1.6 (the extension operator); add it.

## N01 — List markers and one indentation

Several bullets begin with two spaces after the dash (Conventions, §1.1, §2.2 and others), "**Sobolev spaces.** the square" starts in lower case, and the Strauss-problem bullet of the scope (line 1149) is indented as a continuation of the previous one.

## N02 — The bracket sentence of the Check in §8.2 reads backwards

"the scale-free bracket `⟨ξ⟩ = (1 + |ξ|²)^{1/2}`, which is the bracket of §8.1 at `2πξ`" (lines 1071–1072): the bracket of §8.1 at `ξ` is the scale-free one at `2πξ`. Suggested: "of which the bracket of §8.1 is the value at `2πξ`".

## N03 — Two entries of the reference list do not match the layers

The Shatah–Struwe entry lists "Theorem 6.5 (p. 72)", which no layer cites, and gives "§5.2" for §1.3 where the layer cites "§5.2–§5.3".

## Questions for the author

- §3.2 and `ae_eq_of_isNLWSolution_of_ae_eq` restrict finite speed of propagation for energy solutions to `μ = 1`, while §1.2 and Tao's Proposition 3.3 hold for either sign and the route below `p*` (approximation and continuous dependence) does not use the sign. Is the restriction intended? Kapitanski's Theorem 3 could not be read to see what it assumes.
- `norm_kleinGordonSolution_le` uses natural-number division, so for even `d` it asks for `(d + 2)/2` derivatives of `f` in `L¹`, the endpoint order for the rate `|t|^{−d/2}`. Does Hörmander's Corollary 7.2.4 state the integer part for even `d`? Hörmander's book could not be read.
- §2.4 states local existence in `d = 3` for `F ∈ C^k`, `k ≥ 1`, with a `C^k` solution; for `k = 1` a `C¹` function is not a classical solution in the sense of the same section. Does Sogge's Theorem I.5.1 assume `k ≥ 2`? Sogge's book could not be read.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 energy-class solutions, `IsNLWSolution` | Gaussian; `d = 3` pair `(8, 8)`; `T ≤ 0` | `∇f = −2πxf`, both sides `∫4π²\|x\|²e^{−2π\|x\|²}`; `s = 1`, `1/4 ≤ 1/2`; all clauses vacuous | sound; vacuity at `T ≤ 0` harmless except R02 | none |
| §1.2 local energy, finite speed | flux on mantle; `d = 1` transport | `e + ω·p = ½\|∇u − ωu_t\|²`; `φ(x − t)` reaches `0` at `t = 1` | sound; Tao Prop. 3.3 read, either sign | C05 |
| §1.3 scaling | `u_λ` | exponent `4/(p−1) + 2 − d = 2(1 − s_c)`; zero iff `p = (d+2)/(d−2)` | sound | none |
| §1.3 Lorentz | `u = tx₁`; `u = h(t)` with `h = 0` on `t ≥ 0` | boost of `tx₁` has `P = −2v + 2v = 0`; boost of `h` fails where `vx₁ > t ≥ 0` | false without global hypothesis | R03 |
| §1.3 profiles, `waveProfile` | free wave; non-measurable `φ` | `2π\|ξ\|û + iv̂ = e^{−2πit\|ξ\|}(2π\|ξ\|f̂ + iĝ)`; norms add to `2(‖∇f‖² + ‖g‖²)` | definition sound; Lean limit vacuous | R01 |
| §2.1 subcritical | `d = 3, p = 4`; `d = 7, p = 1.79`; `d = 6` | `1/q = 1/8`, `T^{1/2}`; `1/q = 0.545 > 1/2`; `(d−3)p ≤ d` iff `d ≤ 6` | sound; GV 1989 Props 2.2, 2.3 read | none |
| §2.2 critical | `(p*, 2p*)`; `d = 3` `L⁴L¹²`; scaling | `s = 1`; `(d+3)(d−2) ≤ (d−1)(d+2)`; `1/4 + 1/12 = 1/3`; norm exponent `0` | sound; sources not read | none |
| §2.3 Lindblad–Sogge | `d = 3`; conformal power | `κ₀ = 16/8 = 2`; `s_l = s_c/2 + 1/4`, equal at `s_c = 1/2` | consistent; source not read | none |
| §2.4 Moser estimate | CompressibleEulerEquations §4.3 with `Ū = 0`, `Λ = 0` | same inequality for integer `s` | duplicate | R04 |
| §3.1 energy conservation | `d = 2` any `p`; `p = p*` | `H¹ ⊆ L^{p+1}` in both; Bochner term finite | sound; GV 1989 Prop. 3.1, §4 read | none |
| §3.3 global, ODE check | `u = c(T − t)^{−a}` | `a(p − 1) = 2`, `c^{p−1} = a(a + 1) = 2(p+1)/(p−1)²` | sound; matches Tao (3.6) | none |
| §3.4 small data | range | `(d+2)(d−1) − (d+3)(d−2) = 4 ≥ 0` | sound; scattering clause vacuous | R01 |
| §4.1 Morawetz | `uQ′ − 2Q`; boundary terms; scaling | `((p−1)/(p+1))\|u\|^{p+1}`; each `≤ 2E`; both sides `λ^{(5−p)/(p−1)}` | true; route gives `2E` | C02, C03 |
| §5.1 non-concentration | `t₀ = 0` in Lean; focusing ODE; bulk coefficient | `∫ = 1` for all `t < 0`; `c^{2*}ω_d` constant; `(d−1)/2 − (d+1)/2* = 1/d` | Lean false at `t₀ ≤ 0` | R02 |
| §5.2 global regularity | `d = 3, 4, 5`; Sogge (1.5) | `p* = 5, 3`; `\|u\|^{4/3}u` is `C²` not `C³`; `uφ − 4Φ = u⁶/3 − m²u²` | sound; Struwe Thm 1.1 read | none |
| §5.3 energy-space GWP | Kapitanski (16); `h = (1 − m²)u` | `Re(z̄f) − F = (2/d)\|z\|^{2*}`; equation becomes `m²u` | sound; source not read | none |
| §5.4 scattering | pair `(4, 4)` in `d = 3` | `s = 1/2`, `1/4 + 1/4 = 1/2` | sound; Bahouri–Shatah read; Lean vacuous | R01 |
| §6.1 vector fields | `u = t²`, `\|x\|²`, `tx₁`; count | `[P,S]u = 4 = 2Pu`; `−4d = 2Pu`; `P(t² + x₁²) = 0`; `11` fields | sound; sources not read | none |
| §6.2 Klainerman–Sobolev | `d = 3` order | `(d + 2)/2 = 5/2`, two fields | consistent; only Tao Ex. 3.48 read | none |
| §6.4 null condition | one unknown; Nirenberg | `b = 0`, `C = −aI`; `Pv = e^{−u}(−Pu + u_t² − \|∇u\|²)` | sound; sources not read | none |
| §7.1 John | Strauss root; Hölder order | `p² − 2p − 1 = 0` at `1 + √2`; `min(p − 2, 1) > √2 − 1` iff `p > 1 + √2` | sound; source not read | none |
| §7.2 Kato | endpoint | `(d−1)q² − (d+1)q − 2 = −2`; `\|s\|^q ≥ \|s\|^{p₀}` on `\|s\| ≤ 1` | sound | none |
| §8.1–§8.2 Klein–Gordon | mass scaling; resonance | `(P + m²)u_m = 0`; `(⟨ξ⟩ + ⟨η⟩)² − ⟨ξ + η⟩² ≥ 1` | sound | C04, N02 |

- Source locators checked against the text: 31 (Tao's preprint, chapters 2–3: 19; Ginibre–Velo 1989: 6; Bahouri–Shatah: 3; Struwe 1988: 3), all at the stated pages.
- Library declarations opened at the pinned Mathlib: 13, each at the file and line the README gives.
- Cross-roadmap citations resolved: PDE §1.3, §1.4, §1.6, §7.2, §8.3; SymmetricHyperbolicSystems §2.2; IncompressibleFluids §3.1, §3.3 (main); DispersiveHarmonicAnalysis §1.1, §1.2, §4.1, §4.3, Layer 5 (open head).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: `sorry` warnings only, 18 theorems, no sorried data, no `set_option`; the worker's automatic checks all passed.
- Elaborated signatures compared with the README for all 33 declarations: the dropped section binders are on definitions that do not need them; the differences found are R01 and R02.
- Padding: decided by reading; no theorem closes in one tactic, and none restates a definition.
- Overlap check: read NonlinearSchrodingerEquations, DispersiveHarmonicAnalysis, PDE, CompressibleEulerEquations, SymmetricHyperbolicSystems, YangMillsConnectionsAndCaloricGauge; shared: the composition (Moser) estimate, owner CompressibleEulerEquations §4.3 (R04); linear Klein–Gordon finite propagation, owner RelativisticQuantumFieldTheory §1.2 (C05).

Source independence: 17 passages compared with 4 sources (Tao2006, GinibreVelo1989, BahouriShatah1998, Struwe1988), none shared; largest share Tao2006, about 41 of 204 page locators; contents compared with Tao2006: Layers 1–5 come in the order of its §3.1–§3.5 and §5.1 but each with a different scope, and the order is forced by the *Needs* lines of §2.1, §3.1, §4.1 and §5.1; Layers 6–8 are not in it: independent. The contents of Sogge, Hörmander and Shatah–Struwe's books could not be read.

Research link: Layers 2–5 state the energy-space and energy-critical theory of Ginibre–Velo (1985, 1989), Kapitanski (1994), Shatah–Struwe (1993, 1994), Grillakis (1990) and Bahouri–Shatah (1998); Layers 6–8 the small-data theory of Klainerman (1985), Christodoulou (1986) and John (1979). The README's "Downstream consumers" names the Kenig–Merle theory and wave maps. Rests on the README and the four sources read.

## Not verifiable

- Tao, chapter 5 and Appendix (Proposition 5.1, Theorem 5.2, Propositions 5.3–5.9, Exercises 5.2, 5.7): the author's preprint holds chapters 1–3 only.
- Sogge, *Lectures on Non-Linear Wave Equations*; Shatah–Struwe, *Geometric Wave Equations*; Hörmander, *Lectures on Nonlinear Hyperbolic Differential Equations*: no legal copy found.
- Ginibre–Velo 1985, Jörgens 1961, John 1979 (Springer), Ginibre–Soffer–Velo 1992, Lindblad–Sogge 1995, Ginibre–Velo 1995 (Elsevier), Kapitanski 1994 (publisher page refused), Shatah–Struwe 1993 and 1994, Grillakis 1990 and 1992, Morawetz 1968, Klainerman 1985 (both) and 1987, Christodoulou 1986, Kato 1980, Shatah 1985: paywalled or not found.
- So, of the sample, §2.2, §2.3, §5.3, §6.1, §6.4 and §7.1 were checked by computation only, and §6.2 against Tao's Exercise 3.48 only.
- The Tau Ceti declarations cited at revision `34bc930`: that revision is newer than the pin, and the pinned Tau Ceti has no wave equation, as the README says.
- Ownership against the open pull requests was checked through the search over all open heads, not by reading each folder.

## Source issues

- **Misprint** in Tao2006 at (3.23), printed p. 124: the source says the sine inside the Duhamel integral has argument `(t − t₀)√−Δ`; it should be `(t − t′)√−Δ`, as in (2.14); affects nothing.
- **Error** in Tao2006 at Exercise 3.46, printed p. 161: the source says the coefficients are `p/(p + 1)` in the identity and `pδ_jk/(2(p + 1))` in `T_jk`; it should be `(p − 1)/(p + 1)` and `(p − 1)δ_jk/(2(p + 1))`, from (3.32); affects nothing.
- **Misprint** in Tao2006 at §3 introduction, printed p. 109: the source says the signs `−1, 0, +1` of `μ` are defocusing, absent, focusing in that order; it should be focusing, absent, defocusing, as on p. 113 and after; affects nothing.

## For the human reviewers

- Not tested: Tao2006 has the largest share of locators (about 41 of 204); it was read only in the author's preprint, chapters 1–3; chapter 5 and the published text were not compared.
- Arrangement: Layers 1–5 come in the order of Tao's §3.1–§3.2, §3.3, §3.4, §3.5, §5.1; I judged the scopes different and the order forced by dependencies. Sogge's and Hörmander's contents were not read against Layers 6–8.
- Licence: the supplier contract "From Tau Ceti" lists declarations at a revision newer than the pin (`README.md` lines 1189–1215); they could not be checked.
