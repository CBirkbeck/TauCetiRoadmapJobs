# Review of CriticalDispersiveScattering (pull request #3517 at b3f7674)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the summary's headline on the cubic equation has a blow-up half (and the summary has a sharpness headline) that can be stated at the pins with the definitions already in `Suggested.lean`, but the file states neither and its docstring names neither as left out. No false mathematics was found: every exponent, scaling, constant and worked Check that was recomputed (Layers 1–10) holds, and the sampled source locators agree with the texts that could be read. There are three small corrections and three format notes, none blocking; one question of source access is left to the human reviewers.

## R01 (P2) — The blow-up half of the cubic headline is statable at the pins and is not in `Suggested.lean`, and the docstring does not say that it, or the sharpness headline, is left out

The summary lists as a headline that, for `M(u₀)E(u₀) < M(Q)E(Q)` and `‖u₀‖₂‖∇u₀‖₂ > ‖Q‖₂‖∇Q‖₂`, radial or finite-variance data blow up in both directions (README summary, line 29; §9.3, line 2993), and as another headline that `e^{it}Q`, `W` and `(W, 0)` are global non-scattering solutions on the thresholds (line 33; §9.4). The Lean file states only the scattering half for the cubic equation, and its docstring says the file "states the headline theorems of the README's summary" with the single exception of data in `Ḣ¹ ∖ L²`. A reader who takes the file as the acceptance test would conclude that the roadmap is finished without the radial blow-up theorem of §9.3, which is this roadmap's own (SolitaryWavesAndBlowUp §7.1 supplies only the finite-variance case).

The radial statement needs no new definition. The following was elaborated on a copy of the file, with `sorry` as the only warning:

```lean
theorem probe_cubic_blowup (hd : finrank ℝ E = 3)
    {Q : E → ℝ} (hQ : IsCubicGroundState Q) {u₀ : Lp ℂ 2 (volume : Measure E)}
    (hk : kineticEnergy u₀ ≠ ⊤) (hrad : IsRadialL2 u₀)
    (hE : mass u₀ * energy (-1) 2 u₀ < massQ Q * energyQ Q)
    (hK : massQ Q * kineticEnergyQ Q < mass u₀ * (kineticEnergy u₀).toReal) :
    ∃ T₀ > 0, ∀ (T : ℝ) (u : ℝ → Lp ℂ 2 (volume : Measure E)), u 0 = u₀ →
      (IsH1SolutionOn (-1) 2 (Ico 0 T) u ∨ IsH1SolutionOn (-1) 2 (Ioc (-T) 0) u) → T ≤ T₀ := by
  sorry
```

It has the shape of `exists_le_of_energy_lt_of_lt_kineticEnergy`, which the file already states for the energy-critical equation. The smallest change is to add this statement under the name the README then gives it in §9.3, and to make the docstring list each summary headline that is not stated, with the carrier it lacks: for the sharpness headline, either state the part that lives in `L²` (`e^{it}Q`, and `W` for `d = 5`) or say in the docstring that `W ∉ L²` for `d = 3, 4` and what stops the rest.

## C01 — The Lean threshold theorems assert a finite scattering norm, while the README bullets that carry their names also assert the bound `M(δ₀)`

In §9.1 (line 2828) and §9.2 (line 2910) the bullets tagged with `exists_isH1SolutionOn_scattersInH1_of_energy_lt` and `exists_isWaveSolutionOn_scattersInEnergySpace_of_waveEnergy_lt` include "`‖u‖_{S(ℝ)} ≤ M(δ₀)`, a bound that depends only on `d` and `δ₀`", and the summary states the same ("bounded in terms of `d` and `E(u₀)/E(W)`"). The Lean statements say only `spaceTimeIntegral … univ u < ⊤`, so a prose statement cannot be matched to its formal one. The uniform form is statable: on a copy of the file, `∃ B ≠ ⊤, ∀ u₀` (radial, `E(u₀) ≤ (1 − δ₀)E(W)`, `D(u₀) < D(W)`) `∀ u` solving on `univ`, `spaceTimeIntegral … univ u ≤ B` elaborated with the existing definitions. Either add it, or say in the two bullets and in the docstring that the Lean statement is the qualitative part.

## C02 — The remark on Kenig–Merle 2006, Lemma 3.4, reports an error that the source does not make

§6.2, Sources (line 1747): "Their (3.6) takes the coercivity constant equal to the `δ̄` of (3.5). That fails for `N = 5`". The lemma asserts the existence of one `δ̄ = δ̄(δ₀, N) > 0` for which (3.5) and (3.6) both hold (KenigMerle2006 lines 513–523), and its proof obtains (3.6) from `g₁(y) ≥ C min{y, y_C − y}` (line 539), that is with a constant `Cδ̄`; taking the smaller of the two constants gives the statement, for `N = 5` as well. The inequality `1 − (1 − δ̄)^{2/3} < δ̄` is true but refutes nothing in the source. A sentence that would be right: "Their (3.5) and (3.6) share one `δ̄`; the proof gives (3.6) with a constant `C·δ̄`, and the route above makes it explicit as `min(1, 2/(N − 2))δ₁`."

## C03 — The description says that `Suggested.lean` covers every headline theorem for data in `L²`

"`Suggested.lean` states 10 theorems with `sorry`, against the pinned Mathlib alone, covering every headline theorem for data in `L²`." The head states ten theorems, but of the summary's headlines it omits the cubic blow-up half, the sharpness statement and the uniform bounds (R01, C01). After R01 is repaired the sentence may become true; until then it should read "covering the scattering halves, the energy-critical blow-up halves and the defocusing theorems for data in `L²`".

## N01 — Line numbers after library declarations in the supplier contracts

The contracts from Mathlib and Tau Ceti (lines 3655–3720) give `file.lean:NNN` after each name. The numbers move with the next commit of either library; the name and the file are enough. (The five Tau Ceti names cited at the later revision `34bc930` do exist there, as the README says.)

## N02 — A letter from the source in the Check of §7.1

Line 1987: "the `ε₁` of §4.3 depends on `E` and `L`". §4.3 calls these `K`, `K′` and `L`; `E` is Killip–Visan's letter.

## N03 — Two wording slips

Line 1698 begins a sentence with a lower-case "the computation after Kenig–Merle 2008"; line 2744 ("checked symbolically for `d = 3, 4, 5`") describes how the identity was checked and not the identity, which holds for every `d ≥ 3` by the conformal covariance of the Laplacian under stereographic projection.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| §1.2 radial bound at `W`, `d = 3` | `r = √3` | left `(√3/2)^{1/2} = 0.931`; right `(3√3π/16)^{1/2} = 1.010` | holds |
| §1.2 Hardy constant 4; log example | `f = ρ^β`; `β ∈ (1/2*, 1/2]` | ratio `β⁻² → 4`; `∫(log r)^{−2*β}dr/r < ∞`, `∫(log r)^{−2β}dr/r = ∞` | holds |
| §1.3 symmetries (sampled) | scaling weights, cubic scaling | `−(d−2)/2 + (d+2)/p = 0`; wave `−(d−2)/2 + (d−2)/(d+2) + d(d−2)/(2(d+2)) = 0`; `M→λM`, `D→λ⁻¹D`, `‖·‖₄⁴→λ⁻¹` | holds; NonlinearSchrodingerEquations §§2.1–2.2 exist |
| §1.4 frames (sampled) | equal scales; gradient weight; `L^qL^r` decoupling, `q ≠ r` | `G′⁻¹G = e^{−it′Δ}T_{(x−x′)/λ}e^{itΔ}`; `d/2 = 2/q + d/r` at `q = r = 2(d+2)/d`; `m = min(q, r)` checked in both orders | holds; Killip–Visan (4.65), Bulut (1.4), DHR (2.1) match |
| §2.1 refined Sobolev | exponents; optimality family | `(d−2)/d + 2/d = 1`; Lemme 4 with `θ = d/(d−2)` gives power `4/(d−2)`; `n^{−1/2+1/2*} = n^{−1/d}` | holds |
| §2.2 inverse Sobolev (sampled) | solve §2.1 for `‖f‖_Ḃ` | `‖f‖_Ḃ ≥ C^{−d/2}A(ε/A)^{d/2}`; Killip–Visan (4.19) has `(ε/A)^{d²/2}` | holds, and stronger as claimed |
| §3.1 (sampled) | `d = 3, 4, 5` | `(q, r̃) = (5, 30/11), (3, 3), (7/3, 70/23)`, each `2/q + d/r̃ = d/2`; `E(G_nW) → (d/2)E(W)` | holds |
| §3.2, §3.3 | Hölder and admissibility | `(5/2, 30/7)`, `(10, 30/13)`: sums `3/2`; wave triples `(1/5,4,12)`, `(1/4,9/4,36/5)`, `(1/14,13/6,130/27)`: `s = 1`, time and space exponents match | holds |
| §4.2 exotic spaces | `d = 3, 4, 5` | duality `2d²(d+2)`; `γ = 7/15`; item 2 pairs `(120/17,180/73)`, `(6,12/5)`, `(280/39,700/311)` admissible; `c₃ = 3/4, 1, 2/3` | holds; matches Killip–Visan (3.46)–(3.49) |
| §4.3 long-time perturbation (sampled) | `ũ = 0`; exponent | `c = c₃(d−2)/(d+2) = 3/20, 1/3, 2/7`; Killip–Visan Thm 3.8 hypotheses (3.41)–(3.42), conclusions (3.43)–(3.45) | agrees; Kenig–Merle Thm 2.14 proof bounds the Duhamel term by `‖w‖_S^{4/(N−2)}‖∇w‖` only, as the README says |
| §5.1, §5.2 | Kato pairs; `L⁵` alone | decay `9/10`, `3/5`; HLS `1/5 = 3/10 − 1/10`, `1/20 = 9/20 − 2/5`; adjoint decay `(5/2)(3/10) = 3/4 < 1` | holds; Holmer–Roudenko Props 2.1–2.2 do use `L^{5/2}L^{10/9}` |
| §5.3 (sampled) | `θ`; converse comparison | `θ = 5/8, 3/5, 7/12`; `(a,b,q₂,r₂) = (2,3,4,12), (5/3,4/3,2,8), (2/3,5/3,2,5)`, all `s = 1`; PDE §8.3 has `q = 2`, `d ≥ 4` | holds |
| §5.6, Layer 5 examples | `Λ_l`; `l = 1/4`; travelling wave | `c_l² = √(5/3)`; `γ(1−l) > √15/5`; `E(W_l) = γE(W)`, `P = −lγE(W)ω`, `D(W_l) = D(W)(γ²+d−1)/(dγ)` | holds |
| §6.1 `W` | `d = 3` | `∫W⁶ = ‖∇W‖₂² = (3√3/4)π² = 12.82`; `C₃² = 0.1826`; Gaussian ratio `0.1225` | holds |
| §6.2, §6.3 trapping | `d = 3, 4, 5`; `λW` | `(1−y)² ≥ 4δ₀/(d·max(1,β)) ≥ 2δ₀/3`; `(y−1)² ≥ 4δ₀/(d c_β) ≥ 4δ₀/9`; identity `4‖g‖² + 2‖∇f‖² − 6E` | holds |
| §6.4 cubic threshold | `Q`, `λQ` | `D(Q) = 3M`, `∫Q⁴ = 4M`, `C_GN = 4/(3√3M)` (supplier's constant agrees); `3y² − 2y³ = 1 − s²(3 ∓ 2s)` | holds |
| §7.3 (sampled) | Galilean boost, `M = 1`, `v = −2P` | energy `−|P|²/2`, kinetic `−|P|²`, momentum `0` | holds; Holmer–Roudenko Def 5.1, Props 5.4–5.5, DHR Props 3.1–3.2, 4.1 located |
| §8.1 virial | critical and cubic powers | `4dμα/(α+2) = −8`, `−6`; wave coefficients `−d/2`, `(d−2)/2`; `z_R′` coefficients `−κ`, `−(1−κ)` | holds |
| §8.2 (sampled) | step 2 | `V′ ≥ (32δ₁/(3d))D(u₀) −` tails; `N²(T₊ − t)` scale invariant | holds; Kenig–Merle Thm 5.1, Prop 5.3, Killip–Visan Thm 6.7 located |
| §8.3 (sampled) | step 1 arithmetic | `5√3/16 = 0.541 < 11/16`; corrected (5.7) recomputed as `R̃(M − 3ε) − 2R₀M` | holds; DHR (5.4) prints `5`, (5.7) prints `−R₀M`, as the README says |
| §8.5 (sampled) | coefficients; ODE blow-up | `2k+1 = d−1`, `2k+2 = d`, `k(k+1) = c_d`; `dẼ/ds = ∫(∂_sw)²(1−|y|²)^{−3/2}`; `(log 1/δ)^{1/2−5/8}` | holds; Kenig–Merle 2008 §6 items located |
| §8.6 | `d = 3`; `|x|^{−a}` | `q = 6 → L^{18}`, `f ∈ L^{18/5}`; `V = a(d−2−a)|x|⁻²` | holds |
| §8.7 (sampled) | hypotheses against the source | Le Rousseau–Lebeau Thm 4.2: connected `Ω`, `u ∈ H²(Ω)`, `|g(y)| ≤ C|y|`; Thm 3.5 weights `h`, `h³`, `h⁴` | supports the statement |
| §8.8 | Poincaré map | `1 − |Φ|² = (1−r²)²/(1+r²)²`; `ρ dy = 2^d(1+r²)^{−d}dx`; identity is conformal covariance, factor `(1+r²)^{(d+2)/2}/4` | holds for all `d ≥ 3` |
| §9.1 (sampled) | steps 3–4 | `V ≤ V(0) + 4|t||·| − 4c₁t²`; tail power `2/(d−2) ≤ 2`; `d = 3` tail `CR⁻⁴M²‖∇u‖²` | holds; Kenig–Merle Thm 1.1 (radial, `N = 3,4,5`), Remarks 3.14, 5.15 located |
| §9.2 | Levine concavity | `(y^{−a})″` sign with `a + 1 = (d−1)/(d−2)`; tangent zero at `t₁ + (d−2)y/y′` | holds |
| §9.3 (sampled) | Strauss, `d = 3` | `∫_{|x|≥R}|u|⁴ ≤ (2πR²)⁻¹M^{3/2}‖∇u‖`; Holmer–Roudenko (3.5) agrees; Thm 1.1 is radial, Thm 4.2 not | holds |
| §10.1 | weight; Gaussian | `−Δ²a_ε = 15ε⁴a_ε^{−7}`, `∫k_ε = 8π`; Gaussian `1/(16π)` against `(3π)^{1/2}/(16π)` and `3√3/(2^{5/2}π)` | holds |
| §10.2 (sampled) | `θ(α)` | `2(4−α)/(3α)`, `2(3α−4)/α`, both `1` at `α = 8/5`; `α = 2`: `θ = 2/3` | holds; Tao–Visan–Zhang §5.3, §5.8, Lemma 2.7 located |
| §10.3 (sampled) | symbol bounds | `ϑ(r)r^β ≤ 2^{1−s}ϑ(ρ)ρ^β` in the three ranges of `r, ρ`; `2π|ξ|m_N ≥ 2^sπ|ξ|^s` | holds; CKSTT Lemma 3.1, (3.11), Thm 3.1, Lemma 3.2 located |
| §10.4 | threshold; pairs | `(3/2)(1−s)/(s−½) < 1 ⇔ s > 4/5`; four pairs sum to `3/2`; CKSTT (4.15) prints `‖∇Iφ^λ‖₂ ≤ E(Iφ₀) + …` | holds, source slip as described |
| Lean: `kineticEnergyW_eq` | `d = 3` | both sides `12.82`; `energyW = K/3` | true; not closed by `simp` or `rfl` |
| Lean: threshold and defocusing theorems | empty interval `T ≤ 0`; junk Bochner integral | `Ico 0 T = ∅` gives `T ≤ 0 < T₀`; nonlinear term integrable in time because the kinetic energy (or `H^s` norm) is continuous | no vacuity; weak form has sign `u_t = iΔu − iF` |
| Lean definitions against suppliers | eight shared definitions | bodies of `powerNonlinearity`, `strichartzExponent`, `kineticEnergy`, `potentialEnergy`, `energy`, `sobolevNormSq`, `fourierProfile`, `waveProfile` identical to the suppliers' | conventions agree |
| R01 | probe statement | elaborates; `sorry` only | statable and absent |

- Downstream use: Kenig–Merle for radial energy-critical NLS (summary, §9.1), 6 clauses: `Ḣ¹` solution → §4.1; radial persistence → §4.1; `E(W)`, `D(W)` → §6.1 with Tau Ceti's bubbles; trapping → §6.2; critical element → §7.2; rigidity → §8.2; scattering → §4.4.
- Downstream use: Kenig–Merle for NLW (summary, §9.2), 6 clauses: solution → §5.3 with SemilinearWaveEquations §1.1, §2.2; real data → §5.3; trapping → §6.3; critical element and zero momentum → §7.4; rigidity → §8.4, §8.5, §8.8; scattering profiles → §5.4 with SemilinearWaveEquations §1.3.
- Downstream use: Holmer–Roudenko and Duyckaerts–Holmer–Roudenko (summary, §9.3), 5 clauses: `H¹` solution → §5.1 with NonlinearSchrodingerEquations §§5.1–5.3; `Q` → SolitaryWavesAndBlowUp §4.5; threshold → §6.4; critical element → §7.3; rigidity → §8.3; the blow-up clause has no Lean statement (R01).
- Source locators checked against the text: about 145, in 11 sources (KenigMerle2006, KenigMerle2008, KillipVisan2013, HolmerRoudenko2008, DuyckaertsHolmerRoudenko2008, CKSTT2004, TaoVisanZhang2007, LeRousseauLebeau2012, Bulut2010, DodsonMurphy2017/2018, TaoVisan2005).
- Library declarations opened: 14 Tau Ceti declarations at the pin (`Analysis/Sobolev/D1p0/Basic.lean`, `Analysis/Sobolev/W1p/ChainRule.lean`, `Analysis/Sobolev/W1p/LocalCompactness.lean`, `Analysis/PDE/Yamabe/Bubble/*.lean`, `Geometry/Euclidean/Volume/Sphere.lean`, `Analysis/PDE/Regularity/Interior.lean`), 5 at revision `34bc930`, 2 Mathlib declarations.
- Cross-roadmap citations resolved on main: 46 sections (NonlinearSchrodingerEquations 15, PDE 12, DispersiveHarmonicAnalysis 6, SemilinearWaveEquations 5, SolitaryWavesAndBlowUp 5, Yamabe, YangMillsConnectionsAndCaloricGauge, FourierRestrictionSpacesAndKdV) and 3 supplier declaration names.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no upward or cyclic line. No change outside the roadmap folder.
- Elaboration: the targeted build passes; a copy with `#check`-level comparison of the 40 signatures shows six definitions without `[MeasurableSpace E] [BorelSpace E]` or `[FiniteDimensional ℝ E]`, none of which their bodies use; every theorem carries the instances.
- One-tactic probe: `kineticEnergyW_eq` does not close by `simp` or `rfl`; the other nine theorems are existence, non-existence or a priori statements about solutions and were decided by reading.
- Overlap check: read NonlinearSchrodingerEquations, SemilinearWaveEquations, SolitaryWavesAndBlowUp, FourierRestrictionSpacesAndKdV, PDE; nothing shared: the first two list profile decompositions and the Kenig–Merle method as outside their scope, SolitaryWavesAndBlowUp owns `Q` and the finite-variance dichotomy (cited in §6.4), and YangMillsConnectionsAndCaloricGauge §8.1 owns `Ḣ¹(ℝ⁴; V)` for real `V`, which the scope section distinguishes.

Source independence: 14 passages compared with 8 sources, none shared beyond formulas; largest share KenigMerle2008, 62 of 238 locators; contents compared with KenigMerle2008 (§§2–7): independent — its §5 and §6 both fall in Layer 8, Layers 1–3 and 10 have no counterpart, and Layers 5–9 merge three equations in the order the *Needs* lines force.

Research link: Layers 7–9 are the threshold theorems of Kenig–Merle 2006 and 2008, Holmer–Roudenko 2008 and Duyckaerts–Holmer–Roudenko 2008; Layer 10 is Colliander–Keel–Staffilani–Takaoka–Tao 2004. The README's downstream consumers name threshold dynamics, soliton resolution and the mass-critical theory. Rests on the README's references and the texts read.

## Not verifiable

- Gérard 1998 (§2.2, sampled), Gérard–Meyer–Oru (§2.1) and Trudinger 1968 (§8.6): the open archive did not answer; the Killip–Visan side of §2.2 was verified.
- Keraani 2001 (§1.4, §3.1, sampled) and Bahouri–Gérard 1999 (§1.4): the publisher pages are behind a paywall; cited by locator only.
- Kenig's CBMS lectures (§5.3, sampled, and elsewhere) and Tao's book (§10.2, sampled): no legal copy; the statements they are cited for were checked against Kenig–Merle 2008 and Tao–Visan–Zhang.
- Le Rousseau–Lebeau (§8.7): numbering and statements verified in the HAL version; the printed journal pages 718–723 could not be read.
- Levine 1974 (§9.2): the publisher page refused the request.

Automatic checks set aside as false positives: the scan for TeX-only syntax reported the display of Killip–Visan's (3.51) in §4.2, which stands in an indented code block inside a list item; the scan for library names reported the five Tau Ceti names that the README itself cites at a named later revision, where they exist.

## Source issues

- **Gap** in KenigMerle2006 at Theorem 2.14, proof, pp. 6–7: the source bounds the Duhamel term at the end of a subinterval by a power of the difference times its gradient norm only; it should also carry the term with the approximate solution's power times the gradient of the difference; affects the proof.
- **Error** in HolmerRoudenko2008 at Propositions 2.1 and 2.2, pp. 7–8: the source places the cubic term in the dual of the pair with time exponent 5/3, which is not admissible; it should use an admissible dual pair such as the diagonal one with exponent 10/7; affects the proof.
- **Misprint** in DuyckaertsHolmerRoudenko2008 at (5.4) and (5.7), pp. 12–13: the source prints the constant 5 and one multiple of the radius times the mass; it should be 5√3 and two multiples; affects nothing.
- **Error** in DuyckaertsHolmerRoudenko2008 at (A.5), p. 18: the source asks a lower bound on the unit ball for every element of the preimage of the compact set; it should ask it for the chosen representatives; affects the proof.
- **Misprint** in CKSTT2004 at (4.15), p. 19: the source has the gradient norm of the smoothed solution on the left; it should be the modified energy; affects nothing.
- **Misprint** in CKSTT2004 at p. 8: the source refers to a Proposition 2.23; it should be Proposition 2.2; affects nothing.
- **Misprint** in KillipVisan2013 at the Exercise after Proposition 7.8, p. 97: the source refers to Lemma 7.8; it should be Proposition 7.8; affects nothing.

## For the human reviewers

- **Not tested.** Kenig's CBMS lectures carry 21 of the README's 238 locators and Keraani, Bahouri–Gérard, Gérard, Gérard–Meyer–Oru, Trudinger, Levine and Tao's book could not be read; wording and locators were not compared with them.
- **Licence.** Killip–Visan's notes were read from the copy on one author's university page, which the README also cites ("the authors' copy, numbered 1–113"); its page numbers differ from the published volume.
