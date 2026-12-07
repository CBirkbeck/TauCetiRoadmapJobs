# Review of IntegrableDispersiveEquations (pull request #4346 at 2980059)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: `Suggested.lean` leaves out three of the README's headline statements that can be written against the pinned Mathlib with a few simple definitions (the conservation laws and trace formulas of every order, the evolution of the Zakharov–Shabat data along NLS, and the Marchenko reconstruction of the KdV solution), and states single instances in their place. No mathematical error was found: every formula of the fifteen sampled sections and of every Lean statement was recomputed, symbolically or numerically, and agrees. There are two small corrections and no format notes. Of the thirteen sources only Zakharov and Faddeev (1971) could be read legally, so the README's many corrections to the other sources are unverified, which is noted for the human reviewers.

## R01 (P2) — Three headline statements are statable at the pins but `Suggested.lean` states an instance, or nothing, in their place

The acceptance test does not test Layers 8–9 or the general form of Layer 7. The two NLS theorems in the file (`isSchwartzNLSSolution_sechSoliton`, `isSchwartzNLSSolution_nSoliton`) can be proved by differentiating closed formulas, with no scattering theory. "Infinitely many conserved quantities" is represented by `H₃` alone. The reconstruction that the summary's first paragraph announces is absent. The module docstring (lines 27–37) gives as reasons that these "need the polynomials `σ_n`", "need the Jost solutions of the Zakharov–Shabat system" and "need the `L²` Fourier transform of `R₊` and the conditions (D1)–(D4)". None of the three is an obstruction at the pins.

I wrote each statement on a copy of the file and elaborated it (`sorry` the only warning).

- **§7.2 and §7.3 for every `n`.** The `σ_n` are a recursion on functions, with `σ₀ = 0` absorbing the ends of the sum:

  ```lean
  def sigma (q : ℝ → ℝ) : ℕ → ℝ → ℝ
    | 0 => 0
    | 1 => q
    | n + 2 => fun x ↦ -deriv (sigma q (n + 1)) x -
        ∑ m : Fin (n + 2), sigma q m.1 x * sigma q (n + 1 - m.1) x
  decreasing_by all_goals omega
  theorem integral_sigma_eq_of_isSchwartzKdVSolution {u : ℝ → 𝓢(ℝ, ℝ)}
      (hu : IsSchwartzKdVSolution u) (n : ℕ) (t : ℝ) :
      ∫ x, sigma (u t) (2 * n + 1) x = ∫ x, sigma (u 0) (2 * n + 1) x := by sorry
  ```

  The trace formula of §7.2 for every `n` is written the same way against `boundStates` and `reflectionPlus`.
- **§9.1.** The Volterra equations of `M` and `N` in §8.1, the choice of their bounded solutions by `Classical.epsilon` as in `jostPlus`, `a = M₁N₂ − M₂N₁` at `x = 0` and `b = conj(N₂)M₂ − σ conj(N₁)M₁` at `x = 0` are six definitions of the kind the file already has for Layer 2. With them, "`a(ξ, t) = a(ξ, 0)` and `b(ξ, t) = b(ξ, 0)e^{4iξ²t}` along a Schwartz solution, with `q = u/√2` and `r = σq̄`" elaborates.
- **§6.2.** For Schwartz data `R₊ ∈ 𝓢(ℝ)` by §3.4, so `F(x; t)` is an absolutely convergent integral and no `L²` transform is needed. The statement `u(t, x) = −2 d/dx K(x, x; t)` mentions none of (D1)–(D4). One definition (`F` from `boundStates`, `jostPlus` and `reflectionPlus`) and the Marchenko equation for `K` elaborate.

The smallest change: add these statements with their definitions. Keep the cases `n = 0, 1` and `H₃` if wanted, marked as instances. Reduce the docstring's "README only" list to what does need a long encoding: the characterization of Layer 5, whose (D2) and (D4) concern a representative of an `L²` transform, and §7.4.

## C01 — The summary states the focusing NLS theorem for "generic" data, while the layers prove it under condition (A)

In the summary (line 27) the hypothesis is "generic Schwartz data of the focusing equation". §8.2 defines condition (A) (no zeros of `a` on `ℝ`, simple zeros in `ℂ₊`) and says only that Faddeev and Takhtajan call it generic; §9.2 assumes (A). Nothing in the roadmap proves that (A) holds on an open dense set. A reader of the summary alone would take that as a result of the roadmap. Writing "for Schwartz data of the focusing equation whose coefficient `a` has no real zeros and only simple zeros" gives the hypothesis of §9.2.

## C02 — `isJostVolterra_poschlTeller` verifies a README Check, not a headline

The statement (Lean line 134) is the second Check of §2.2: an explicit function satisfies the two Volterra equations. It is a useful test of the kernel `volterraKernel` and of the two equations (a wrong sign in `D_k` fails it), but as a target it asks for a computation. Its docstring already says "§2.2, Checks". The description and the module docstring list it among the headline theorems; saying there that it is a sanity check of the definitions would be enough.

## Questions for the author

- (D1) asks that `R` be continuous on `ℝ \ {0}`. As I remember Marchenko's Theorem 3.5.1, its first condition asks for continuity on the whole line, and §3.2 says the sources leave continuity at `0` open for `q ∈ L¹₁`. Does Marchenko's necessity proof (pp. 293–294) give continuity at `0` in the exceptional case, and does the sufficiency proof (pp. 295–300) use it? If the theorem assumes it, §5.2 restates a stronger sufficiency than the cited source proves, and needs its own argument at `k = 0`. I could not read the book.
- §6.1 says that Zakharov and Faddeev's (5) gives the right-data law for their left data. Their `r` is indeed the coefficient of `e^{−ikx}` as `x → −∞` (ZF71 lines 33–37), which is `R₋` here. The sign of the exponent in (5) is not legible in the text layer I read (ZF71 line 52). Is it `e^{8ik³t}` on the page?

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 Lax commutator (`laxB_laxL_sub_laxL_laxB`) | generic jets of `u`, `φ`, symbolically | `(6uu′ − u‴)φ`; without `3u′`: `(6uu′ − 4u‴)φ − 6u″φ′`; skewness: Euler derivatives `0` | holds | none |
| §1.2 zero curvature | random 10-jets of `q`, `r`, `q_t`, `r_t`, random `ζ` | NLS and mKdV entries agree to `1e-9`; opposite sign adds `4q(rq_x − qr_x)`; `r = −1` gives KdV for `u = −q` | holds | none |
| §1.3 isospectrality | dilation flow; endpoint argument | `−∂² + e^{2t}u₀(e^t x)` is `e^{2t}` times a unitary conjugate; a component endpoint would have `μ_n < 0` | holds | none |
| §2.2–2.3 (`isJostVolterra_poschlTeller`, `normSq_…`) | `−2 sech²x`, `k = 0`, `k = i` | `m₊(x,0) = tanh x` solves `m″ = qm`; `1/T = (k−i)/(k+i)` from the integral formula; `R₊` integral `0` | holds | C02 |
| §3.1 | `−2 sech²(x − x₀)` | `f± = ½ sech x`, `γ = 1`, `c₊² = 2`, `Res T = 2i = ic₊²/γ`; translate: `γ = e^{2x₀}`, `c₊² = 2e^{2x₀}` | holds | none |
| §3.2 | `q = 0`; `−2 sech²x`; barrier | `γ₀ = 1`: `T = 1`; `γ₀ = −1`: `T(0) = −1`, `R = 0`; generic: `2ikR₊/T → −W(0)`, `R₊ → −1` | holds | none |
| §3.3 (`integral_eq_trace_formula`) | `εδ`; `U₀ sech²x`, five `U₀` | `εδ`: right side `ε`; `U₀`: `2U₀` against right side, difference below `1e-13` | holds | none |
| §4.1 | `−2 sech²x` | `K₊ = −e^{−y}sech x` gives `(k + i tanh x)/(k + i)`; `K₊(x,x) = −(1 − tanh x)`; bound is equality on the diagonal | holds | none |
| §4.2–4.3 (`ae_eq_of_scatteringData_eq`) | `−2 sech²x`; `F = −c²e^{−κx}` | `F = 2e^{−x}` solves; `4F′(2x) − q = −16e^{−4x} + 24e^{−6x}`; null vector `e^{−κs}` when `c²e^{−2κx} = 2κ` | holds | none |
| §5.1 | `−2 sech²(x − x₀)`; data `t = T³` | `−(2i)²/c₊² = 2e^{−2x₀} = c₋²`; `|r₊|² = 1 − |T|⁶` | holds | question 1 |
| §5.3 | Born term; sech translate | factor `e^{−2ikx₀}`; `c₊² = 2e^{2x₀}`, `c₋² = 2e^{−2x₀}` | holds | none |
| §6.1 (`scatteringCoeff_…`, `normingConstant_…`) | derivation; one-soliton; linear limit | `∂ₜT f₋ = (∂ₜR₊ − 8ik³R₊)f₊`; `d/dt ∫f₊² = −8κ³∫f₊²`; Airy factor at `2k` is `e^{8ik³t}` | holds | none |
| §6.3 (`isSchwartzKdVSolution_nSoliton`) | `N = 1`; `N = 2`, `κ = (2,1)`, `c² = (12, 6)` | `N = 1`: `−2κ²sech²(κ(x − 4κ²t − x₀))`; `N = 2` against the closed form at four points: agreement to `1e-6` | holds | none |
| §6.4 (`tendstoUniformly_nSoliton_atTop`, `_atBot`) | `N = 3`, `κ = (1.5, 1, 0.6)`, `t = ±4` | sup error `1.7e-4` with the stated positions, `4.37` with `±` exchanged; `N = 2` shifts `½log 3`, `−log 3` | holds | none |
| §7.1 | symbolic; one-soliton | `σ₂…σ₅` as stated; Euler derivative of `σ₂, σ₄, σ₆, σ₈` is `0`; `log T = 2iκ/k − (2i/3)κ³/k³` both ways | holds | none |
| §7.2 (`integral_sq_eq_trace_formula`) | `U₀ ∈ {0.2, −0.5, −1, −2, −3.7}`, `n = 0, 1, 2` | e.g. `U₀ = −3.7`: `−7.4`, `18.2533…`, `−93.45706…` on both sides; all fifteen agree to `1e-12` | holds | R01 |
| §7.3 (`integral_kdvH3_…`) | symbolic | `−σ₇` and the stated density have equal Euler derivatives; flow derivative `0`; with `−5q⁴`: `−720qq′q″ − 240q′³` | holds | R01 |
| §7.4 | symbolic; `−2 sech²x` | `G₀…G₃` as stated; `∂G_{n+1} − 𝒦G_n = 0` for `n = 0, 1, 2`; expansion gives `G₁ = −4 sech²`, `G₂ = 16 sech²` | holds | none |
| §8.1–8.2 | constant `c` on `[0,1]`; dictionary | `e^U = cos ω + U sin ω/ω`; `|a|² − σ|b|² = 1`; at `ξ = 0`: `cosh|c|`, `c̄ sinh|c|/|c|`; mass term `4Ση_j` | holds | C01 |
| §8.3–8.4 | one zero; first order | `(1 + |C|²e^{−4ηx}/4η²)w = iC̄e^{−iζ̄x}`; `K₁(x,x) = −q/2` | holds | none |
| §9.1 | linear limit; one zero | conjugate of `e^{−ik²t}` at `k = 2ξ` is `e^{4iξ²t}`; `|C(t)| = |C|e^{−8ξηt}`, velocity `−4ξ` | holds | R01 |
| §9.3 (`isSchwartzNLSSolution_sechSoliton`) | `ξ = 0.3`, `η = 0.45`, `C = 0.8 − 0.3i` | matrix formula minus closed form `≤ 1.2e-16`; `Q_ω = √(2ω) sech(√ω x)`, `ω = 4η²`, mass `8η` | holds | none |
| §9.4 (`isSchwartzNLSSolution_nSoliton`) | `ζ = (0.5+0.6i, −0.3+0.4i)`, `C = (1, 0.7+0.2i)`; breather; `ξ₁ = ξ₂ = 0` | residual `≤ 2.9e-6`; mass `4.000000`; centres at `t = ±5` to `6e-7`; breather `1.19856`, `−1.23680` | holds | none |
| R01 probes | three probe statements | `sigma` recursion with two theorems; six Zakharov–Shabat definitions with §9.1; one definition with §6.2: all elaborate | statable | R01 |

- Source locators checked against the text: 9, all in Zakharov and Faddeev (1971): (5), (6), (7) and (8) on p. 19; (25) on p. 25; (27), the recursion, `σ₂…σ₅` and the trace relations on p. 26; the conserved densities on p. 18. All support the README as cited.
- Library declarations opened at the pins: 8 in Mathlib (the Fredholm alternative, the `L²` Fourier transform, `SchwartzMap.integral_norm_sq_fourier`, `Matrix.det_fin_two`, the Riemann–Lebesgue lemma, Cauchy's theorem for rectangles, `SchwartzMap`, `iteratedDeriv`) and 2 in Tau Ceti (`TauCeti.wronskian_eq_of_hasDerivAt`, `Matrix.hasFDerivAt_det`), each at the file the README names. Neither library has Jost solutions, a Marchenko equation, KdV or solitons.
- Cross-roadmap citations resolved on main: 12 (DiracScatteringAndNonlinearFourierTransform §1.2, §1.3, §1.4, §1.6, §2.8 and its Conventions; SchrodingerOperatorsAndSpectralTypes §1.6, §4.4; FourierRestrictionSpacesAndKdV §5.1, §5.2; NonlinearSchrodingerEquations §2.2; SolitaryWavesAndBlowUp §2.1, §2.3), and FormalConnectionsOpers §7.3 for `𝒦 = 2P_q`. Each says what the README takes from it.
- Dependency check: `depcheck: 51 roadmaps, 249 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 17 `sorry` warnings and nothing else.
- One-tactic probe: none of the 17 theorems closes with `rfl` or `simp`. The elaborated signatures of the 36 declarations were compared with the README statements; no hypothesis is lost and the generality agrees.
- Pull-request text: title and description agree with the head (17 theorems, the suppliers and sections named, a new roadmap, no change outside the folder).
- Downstream use: KdV by inverse scattering (§6.2), 5 clauses: Schwartz solution → FourierRestrictionSpacesAndKdV §5.2; data of `u₀` → §2.3, §3.1; `F(·; t)` → §6.1, §3.4; unique `K` → §4.3; `u = −2 d/dx K(x, x)` → §4.3.
- Downstream use: characterization (§5.2), 4 clauses: `T_S` → §3.3 with DiracScatteringAndNonlinearFourierTransform §2.8; (D1)–(D4) → Layer 5; existence → §4.3, §5.2; uniqueness → §4.3.
- Downstream use: NLS by inverse scattering (§9.2), 6 clauses: Schwartz solution → FourierRestrictionSpacesAndKdV §5.2; Jost solutions, `a`, `b` → §8.1; `ρ`, (A), `C_j` → §8.2; evolved `F` → §9.1; reduced equation → §8.3; unique `K₁`, `q = −2K₁(x, x)` → §8.4.

Overlap check: read FourierRestrictionSpacesAndKdV (main and its open revision), SolitaryWavesAndBlowUp, CriticalDispersiveScattering (main and open), GeometricWaveEquations, TurningPointsAndUniformAiryExpansions, DiracScatteringAndNonlinearFourierTransform; nothing shared. FourierRestrictionSpacesAndKdV and DiracScatteringAndNonlinearFourierTransform both list inverse scattering as outside their scope, so this roadmap is the owner.

Source independence: 7 passages compared with 1 source (Zakharov and Faddeev 1971, in Russian), none shared; largest share Marchenko (1986), 34 of about 134 citations in the layers; contents of Marchenko (1986) not read. By the README's own page locators, Layers 1–7 cite its pp. 308, 179–181, 286–304, 174–292, 294–300, 325–330, 330 in that order, and Layers 8–9 do not cite it: no monotone run.

Research link: the headline targets are the theorems of Gardner, Greene, Kruskal and Miura (1974), Zakharov and Shabat (1972), Faddeev (1964), Marchenko (1986), Deift and Trubowitz (1979) and Zakharov and Faddeev (1971). The README names as consumers Riemann–Hilbert steepest-descent asymptotics, soliton resolution and low-regularity conservation laws. Rests on the README's references and consumers section.

## Not verifiable

- Lax (1968), Gardner, Greene, Kruskal and Miura (1974), Deift and Trubowitz (1979), Ablowitz, Kaup, Newell and Segur (1974): the publisher's pages refuse access; no other legal copy found.
- Gardner (1971), Miura, Gardner and Kruskal (1968): the publisher's pages refuse access.
- Marchenko (1986), Ablowitz and Segur (1981), Faddeev and Takhtajan (1987), Tao (2006): books with no open copy.
- Faddeev (1964): the Russian original is on Math-Net.Ru, but the sources service did not reach the paper from the volume and page.
- Zakharov and Shabat (1972): offered on the journal's archive host, which the sources service does not classify; not read.
- Hence unverified: the locators of the sampled sections 1.1, 1.2, 3.1, 4.1, 5.1, 6.3, 6.4, 9.1, 9.3 and 9.4 into these texts, and every correction to them that the README records (among them Lax's (1.16), Faddeev's Theorem 1.1, (2.4) and (3.11), Deift and Trubowitz's Lemma 2.1(iii)–(iv) and Remark 9, Marchenko's Lemma 3.5.3, Problem 3 and Theorem 3.5.1, Ablowitz and Segur's (1.4.41)–(1.4.44) and (1.3.30d), Tao's (4.7), Zakharov and Shabat's p. 63, (6), (19) and (23)). In each case the README's own formula was recomputed and is right.
- The sign of the exponent in Zakharov and Faddeev's (5): not legible in the text layer.

## Source issues

- **Misprint** in ZF71 at the recursion after (27), printed page 26: the source says, as the text layer reads, that the sum runs over `k = 1, …, n − 1` of `σ_{n−k−1}σ_k`, which includes the undefined `σ₀`; it should be a sum over `k = 1, …, n − 2`, or `σ₀ = 0`; affects nothing.

## For the human reviewers

- **Not tested.** Marchenko (1986) has the largest share of the locators (34 of about 134) and could not be read: wording and arrangement were not compared with it. Only the order of the README's own page locators was examined.
- **Not tested.** The README records about twenty errors or misprints in published sources (README §§1.1, 2.2, 3.1, 3.2, 4.1, 4.2, 4.3, 5.2, 6.1, 6.4, 7.1, 7.3, 8.2, 8.3, 8.4, 9.3, 9.4). Only the one concerning Zakharov and Faddeev (1971) could be set beside its source, and that only in part.
- **Licence.** Zakharov and Shabat (1972) is on the journal's own archive host, which the sources service does not classify; whether that host is a legal place to read from is not settled here.
