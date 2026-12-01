# Review of SolitaryWavesAndBlowUp (pull request #3384 at 13186cd)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every identity, constant, exponent and worked example of the README was recomputed and agrees with the statements, the sixteen `sorry` theorems of `Suggested.lean` say what the README says, and every supplier citation resolves (NonlinearSchrodingerEquations at its open head, the others on main, the libraries at the pins). There are no small corrections and no format notes; there is one question for the author. The humans who approve should know that the source cited most (Cazenave's book) and five others could not be read legally, so their locators and the errata the README attributes to them were not checked.

## Questions for the author

- In the first Check of §7.4 (line 1510) the README says that Theorem 2 of Grillakis–Shatah–Strauss, p. 167, asserts stability whenever `d(ω)` is convex, and that their Theorem 5.4, p. 181, fails at `α = 4/d`. The mathematics of the Check is right (`𝔞` is affine there and `λQ` blows up). What I could not check is the attribution: does either theorem carry, in its statement or in the standing assumptions of its section, a non-degeneracy condition `d″(ω) ≠ 0`? If so, "says so" and "fails here too" should become "does not cover this case". The paper is behind a paywall, so I could not read it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.3 localized inequality | scaling `f(λ·)`, `r/λ` | left `λ^{−d}`; right `(λ^{−d})^{2/d}·λ^{2−d} = λ^{−d}` | agree | none |
| §1.3 vanishing | `p = 2`, `n^{−d/2}h(x/n)` | `sup_y∫_B → 0`, `L²` norm constant; Lions part 2, Lemma I.1, p. 231 read | endpoint excluded, as stated | none |
| §1.4 concentration-compactness | two bumps `h(·∓ne)`; normalization `‖f‖₂ = a` | `a = 2‖h‖₂²`, `μ = ‖h‖₂²`; wrong normalization gives `μ = a² ≠ a` | agree; route gives `γ ≤ μ ≤ γ` | none |
| §1.5 `N″` | `α = 2`; `0 < α < 1` at `0` | formula `4∫(|f|²|h|² + 2(Re f̄h)²)`; expansion coefficient `2(2|f|²|h|² + 4Re²)` equal | agree; `|s|^{α+2}` not `C³` | none |
| §1.6 equation in `H⁻¹`, variance law | `e^{iωt}φ`; Galilean boost; `h + te^{i⟨ξ,x⟩/t}h` | `−ω⟨u, ih⟩ = ⟨iωu, h⟩`; `Im(ū∇u) = ½|u|²v`; `D → D(h) + |ξ|²M(h)` | agree | none |
| §2.2 Pohozaev | `d = 1`, `α = 2`, `Q = √2 sech x`; `d = 1` general `g`; `U` at `ω = 0` | `M = 4`, `D = 4/3`, `N = 16/3`: `D + M = N`, `−4/3 + 4 = 8/3`; `‖u′‖² = −2∫G` | agree; `S = D/d`, `E = (dα−4)D/(2dα)` rederived | none |
| §2.3 masses | `α = 1, 2, 4`, `ω = 1` | formula gives `6`, `4`, `√3π/2`; direct `√3∫sech 2x = √3π/2` | agree | none |
| §3.2 strict inequality | exponents; `α = 0` | `dα/4 + k/4 = 1 + α/2`; `m = (dαb + ka)/(dα + k)`; equality for all `a` at `α = 0` | agree | none |
| §3.3 best constant (headline) | `d = 1, α = 2`; Gaussian; `d = 1, α = 4`; Killip–Visan Theorem 4.1 | `(4/3)·√3·(1/4) = 1/√3 = W(Q)`; Gaussian `1/√π ≈ 0.564 < 0.577`; `3m^{−2} = 4/π²`; same constant as the source | agree | none |
| §3.3 Euler–Lagrange | derivative of `log W` | `−Δf + (kD/(dαM))f = (2(α+2)D/(dαN))|f|^α f`; coefficient `1` iff `K = 0` | agree | none |
| §3.4 ground states | `d = 1, α = 2`; `α = 4/d` | `S₁(Q) = 4/3 = (1/4)(16/3)`; at `4/d` minimizers of (d), (e) are all `λ^{d/2}Q(λ·)` | agree; (d), (e) restricted correctly | none |
| §4.2 moving planes | sign of `c_t` at a negative minimum; Tau Ceti lemmas at the pin | `c_t = ω − (α+1)ξ^α ≥ ω − (α+1)φ(x)^α`, `c_t ≤ 0`; comparison needs no sign of `c`, Hopf needs `0 ≤ c ≤ γ` | route's hypotheses met | none |
| §4.3 radial problem | right side `1`; `ν = 1`; energy | `∫_0^r b = r²/(2ν)`, `1/ν + (ν−1)/ν = 1`; `b = r − s`; `e′ = −((ν−1)/r)u′²` | agree | none |
| §4.4 uniqueness route | `L(ru′)`, `Lu`, `w′`; `ν = 1, α = 2` numerically | `2(u − u^{α+1})`, `αu^{α+1}`, `−r^{ν−1}(2c + (α−2c)u^α)uv`; `v″ − (1−6sech²)v ≈ 10⁻⁸`; `∂_y u(3, √2) = −5.3296 = v(3)` | agree | none |
| §4.5 ground state (headlines) | scaling; `d = 1`; `dist(cQ, 𝒪)` | `ω^{1/α+1}` on both sides; `Q_ω(0) = (ω(α+2)/2)^{1/α}`; `(c² + 1 − 2c)‖Q‖²` | agree; Lean iff and uniqueness match | none |
| §5.2 substitution | Hardy weight `|x|^{−(d−2)/2}`; `sech x` | `q = −((d−2)²/4)|x|^{−2}`; `q = 1 − 2sech²x` | agree | none |
| §5.3–§5.6 | `d = 1` eigenvalue; pairings; `c_j` | `1 − (α+2)²/4 = −α(α+4)/4`; `∫Q̇Q = ½(2/α − d/2)M`; `∫ρQ = ½‖xQ‖²`; `c₁ = 0`, `c₂ = d + 1` | agree with Chang et al. (2.1)–(2.10) | none |
| §5.5 algebraic lemma | `−a² + b²` on `ℝ²`, three `h`; proof for `f ∈ ℝh` | `B(h,h) = −1, 0, 1` give positive, zero, negative on `ker ℓ` | agree, all three cases | none |
| §6.1 Cazenave–Lions (headline) | `e^{iω′t}Q_{ω′}` at `t = π/|ω′−ω|`; boosted soliton | value `−e^{iωt}Q_{ω′}`; limit distance² `2‖Q‖²_{H¹} + |v|²M/4` | agree; Lean `δ`–`ε` in squared distance | none |
| §6.2 abstract stability | Ohta §2 and (B1)–(B3) read; radial NLS; `X = H = ℂ` | `𝔞′ = −𝓠`, `𝔞″ = −(φ, φ′)_H`; `𝔞″(−ω) = ½ dM/dω`; `𝔞″ = −1/G″ > 0` | agree with Ohta (7.2), Remark 3 | none |
| §6.3 Lyapunov estimate | `sQ_ω`; `λ^{d/2}Q(λ·)` at `4/d` | `S″ = −αN < 0`; `S₁(f_λ) = S₁(Q)`, `f_λ ∉ 𝒪₁` | both controls hold | none |
| §7.1 regions | `λs′(λ)`; identity for `S_ω`; `V″` | `K(f_λ)`; `(dα−4+4)/(2dα) = ½`; `8D − (4dα/(α+2))N = 8K` | agree | none |
| §7.2 rate (Lean theorem) | exponents; `d = 1, α > 4` | `k/(4α) = 1/α − (d−2)/4`; `2/r + d/ρ = d/2`; `α/2 > 4α/(4+α)` iff `α > 4`; squared form in Lean | agree | none |
| §7.3 instability (headlines) | `d = 1, α = 4`; `T ≤ 0` in Lean | `M = √3π/2`, `D = √3π/4`, `N = 3√3π/4`, `E(λQ) = (λ²−λ⁶)√3π/8`; empty interval harmless | agree | none |
| §8.1 threshold (headline) | `cQ`, `c > 1`; `α = 4/d` | `k = 8/d`, `C_α = (α+2)/2·‖Q‖^{−α}`; `E(cQ) = ½(c² − c^{α+2})D < 0` | agree | none |
| §8.2 profile (Lean definition) | pseudo-conformal image with `b = −1/T`; variance; kinetic limit | phase `γ + r²/(T−t) − r²/T`; `(T−t)²(‖xQ‖²/r² + |x₀|²M)`; `(T−t)²D → r²D(Q)` | formula solves; `θ = γ − r²/T` | none |
| §8.3 concentration (headline) | constant `δ` of the route; `r/λ_n` | `μ^{2/d} ≥ (α+2)/(2c_d)`; `λ_n ≤ √(T−t_n)/δ` | agree | none |
| §8.4 Banica, Merle (headline) | `e^{iψ}Q`; `ce^{i⟨v,x⟩}Q`; step 3 parameters | both sides `∫|∇ψ|²Q²`; `E = 0` yet left side `c²|v|²M`; `r = λT`, `x₀ = y/T`, `θ = γ − r²/T` | agree; Raphaël's (4.2) and `1/8` are wrong as the README says | none |
| `Suggested.lean` | one-tactic probe on all 16; restated definitions | 16 of 16 survive `rfl`, `simp`, `infer_instance`, `simp_all`; 8 definitions identical to NonlinearSchrodingerEquations' | no padding; headlines all stated | none |

- Source locators checked against the text: 41, in Ohta, De Bièvre–Genoud–Rota Nodari, Chang–Gustafson–Nakanishi–Tsai, Lions (parts 1 and 2), Killip–Visan and Raphaël; all agree. Raphaël's print page is the volume's PDF page minus 8.
- Library declarations opened at the pins: 37 (16 Mathlib at `1b1ccf4`, 21 Tau Ceti at `2fd255d`); every cited file and line is right, and the hypotheses of the decay lemma, the strong minimum and comparison principles and Hopf's lemma are as the README describes them.
- Cross-roadmap citations resolved: NonlinearSchrodingerEquations (Conventions, §1.1–§1.2, §2.1–§2.3, §3.1–§3.2, §3.4, §4.1, §5.1–§5.2, §8.1, §9.1–§9.2) at its open head; PDE, SobolevMapsBetweenManifolds, VariationalMethods, SchrodingerOperatorsAndSpectralTypes, OperatorTheory/UnboundedOperators, RiemannianGeometry, Isoperimetry, IncompressibleFluids, Yamabe, LorentzianGeometry and RiemannianGeometry/MinimalSurfaces on main. All say what the README takes from them.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: the targeted build succeeds with 16 `sorry` warnings and nothing else. The elaborated types were compared with the README: the binders reported as dropped are `[MeasurableSpace E]`, `[BorelSpace E]` (omitted on purpose) and `[FiniteDimensional ℝ E]` on three definitions that use only `finrank`; every theorem keeps it.
- The one name the citation resolver could not find, `IsPositiveRadialSolution.contDiff_and_decay`, is declared in `Suggested.lean` at line 172.
- The automatic checks all passed on this head; nothing was set aside.
- Overlap check: read NonlinearSchrodingerEquations, SemilinearWaveEquations, DispersiveHarmonicAnalysis, PDE, FirstDirichletEigenvalueAndFaberKrahn, IncompressibleFluids, YangMillsConnectionsAndCaloricGauge; nothing shared. The rearrangement inequality on `H¹` (§2.4) is owned here: Yamabe §2.2 names its analogue on `D^{1,2}`, `n ≥ 3`, only as one of two alternative routes, and the scope section says so. No other roadmap states Brezis–Lieb, concentration-compactness, Pohozaev, moving planes or ground states.

Source independence: 9 passages compared with 6 sources (Ohta, De Bièvre–Genoud–Rota Nodari, Chang–Gustafson–Nakanishi–Tsai, Lions, Killip–Visan, Raphaël), none shared; largest share Cazenave, 47 of 175 locators; its text and table of contents could not be read, and by the README's own locators its sections fall in the layers out of order (Layer 1: §1.7, §3.1, §6.5; Layers 2–5: §8.1; Layer 6: §8.3; Layer 7: §8.2, §6.5; Layer 8: §6.6–§6.7): independent on that evidence.

Research link: The headline targets are Weinstein 1983 (sharp inequality, mass threshold), Kwong 1989 (uniqueness), Cazenave–Lions 1982 and Grillakis–Shatah–Strauss 1987 (stability), Merle 1993 (minimal-mass blow-up). The README's consumers section and Raphaël's notes (Theorem 4.3) name log-log blow-up and scattering below the ground state as the theories built on them.

## Not verifiable

- Cazenave, *Semilinear Schrödinger Equations* (47 locators; sampled in §1.3–§1.6, §2.2, §3.4, §6.1, §7.3): the publisher's page refuses access; no open copy. The errata the README attributes to it (Remarks 6.6.2 and 6.6.3, Lemmas 1.7.4–1.7.5, Remark 8.3.3, Proposition 6.6.11) were not checked.
- Frank, *Ground states of semi-linear PDEs* (sampled in §1.3, §4.2, §4.3, §4.5): not found on the author's pages at two addresses tried.
- Tao, *Nonlinear Dispersive Equations*, Appendix B (sampled in §3.3, §4.2, §4.3, §6.3): the author's posted chapters stop before Appendix B. The remarks on pp. 354 and 359 were not checked.
- Berestycki–Lions 1983 (§2.2), Weinstein 1983, 1985 and 1986 (§3.3, §5.2, §6.3, §7.3), Grillakis–Shatah–Strauss 1987 (§6.2, §7.4), Cazenave–Lions 1982 (§6.1), Hmidi–Keraani 2005 (§1.6, §8.2): paywalled or refused.
- Outside the sample and also unread: Strauss 1977, Kwong 1989, McLeod 1993, Merle 1993, Banica 2004, Linares–Ponce, Shatah–Strauss 1985.

## Source issues

- **Error** in Raphaël 2013 at (4.2), p. 291: the source says the square of the modulus of the current integral is bounded by a multiple of `√E(w)` times the weighted `L²` norm; it should be the modulus itself, unsquared, as homogeneity in `ψ` shows; affects nothing.
- **Misprint** in Raphaël 2013 at step 5 of the proof of Theorem 4.1, p. 293: the source says the energy of the pseudo-conformal transform is one eighth of the limiting variance; it should be the limiting variance divided by `8T²`; affects nothing.

## For the human reviewers

- Not tested: Cazenave's book has the largest share of the locators (47 of 175) and could not be read, so the wording and the arrangement were not compared with it; the layer order was compared only through the README's own section numbers.
- Licence: Frank's *Ground states of semi-linear PDEs* (19 locators, README References) is unpublished lecture notes; no copy was found on the author's pages, so its status and the locators into it are unchecked.
