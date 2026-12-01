# Review of FourierRestrictionSpacesAndKdV (pull request #3412 at 56fb7f7)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every formula, Check and worked example that could be recomputed was recomputed (resonance identities, the symmetrised multipliers `σ₃` and `S`, the travelling-wave expansions, the NLS approximation of mKdV, all scaling exponents and the counterexamples of §3.6 and §8.6), and all agree with the statements; the sampled locators that could be read match their sources. There is one small correction (the line case of the cubic Schrödinger statements is owned by NonlinearSchrodingerEquations and should be cited there) and one format note, neither blocking. One matter is left to the human reviewers: several statements, one of them in `Suggested.lean`, go beyond what the cited refereed sources state and rest on the README's own routes.

## C01 — For `λ = ∞` the Schrödinger bullets of §5.1 and §5.2 restate what NonlinearSchrodingerEquations §4.1 already proves

§5.2 (line 1336) states, for `1 ≤ λ ≤ ∞`, that the solutions of §4.5 in `H^s(𝕋_λ)` are global with `‖u(t)‖₂ = ‖u(0)‖₂`, and §5.1 (line 1297) states mass conservation for (NLS) on the same range. On the line and for `s = 0` this is Tsutsumi's theorem as NonlinearSchrodingerEquations §4.1 states it (global solution for every datum in `L²`, with conservation of mass), and §4.5 of this README already proves that the two notions of solution agree there. A reader of §5.1–§5.2 cannot tell that the line case is imported, and an implementer would prove it twice.

The smallest change: in the NLS bullet of §5.2 add a clause such as "for `λ = ∞` and `s = 0` this is NonlinearSchrodingerEquations §4.1, by the agreement of §4.5", and add that section to the `*Needs:*` line of §5.2. The circle cases, the persistence to `s > 0` through §4.2, and the Schwartz statement are this roadmap's own and need no change.

## N01 — One title in the References has TeX outside a code span

The title of Kappeler–Topalov (line 2546) contains `H^{−1}(𝕋, ℝ)` in running text. Put the formula in a code span, or write `H⁻¹(𝕋, ℝ)`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions: resonance identities | `(1,1,−1,−1)`, `(1,2,3,−6)` | cubes sum `0` and `−180`; `3(ξ₁+ξ₂)(ξ₁+ξ₃)(ξ₁+ξ₄)` gives `0` and `−180` | agree |
| Conventions: dispersion relations, changes of variables | Airy, Schrödinger; mean removal; renormalization | `h = 4π²ξ³`, `h = −2πξ²` from the symbols; `6(w+c)w_x`, `6μ(w²−A)w_x` recovered | agree |
| §1.1 bound for the maximum | constant `f = c` on `𝕋_λ` | left `|c|²`; right `0 + λ^{−1}·λ|c|²` | equality, term needed |
| §1.5 Duhamel (sample) | `h = 0`, one point, transform `1/log τ` on `(2,n)` | `H^{−1/2}` norm² `≤ ∫dτ/(τ log²τ)` bounded; constant `log log n − log log 2` | fails at `b = 1/2` as stated; Tao Prop. 2.12 read (preprint p. 117 = print p. 103) |
| §1.7 Time intervals (sample) | `u = |t|χ(t)` | in `H^b(ℝ)` only for `b < 3/2` | Check true; quotient norm at CKSTT p. 7 (its text, line 324) |
| §2.1 Counting bounds (sample) | Airy sum, Schrödinger sum; `𝕋`, `k → ∞` | `4π²(ξ³/4 + 3ξ(ξ₁−ξ/2)²)`; `−2π(ξ²/2 + 2(ξ₁−ξ/2)²)`; Jacobian `12π²|ξ₁²−ξ₂²|` | agree; Tao Lemma 4.1 p. 22, Prop. 6.1 p. 25 located |
| §2.2 `L⁴`, `exists_eLpNorm_four_sq_le` | `u = φ(K³t,Kx)`, `φ(K²t,Kx)`; block sums | `K^{−1}` vs `K^{3b−2}`; `K^{−3/4}` vs `K^{2b−3/2}`; `(L₁/L₂)^{1/6}` Schur kernel | `b ≥ 1/3`, `3/8`; endpoint reached |
| §2.3 bilinear `L²` | all five frequency cases; indicator example | quotients `N₂^{θ/2−1/4}`, `N₂^{−3/4+3θ/2}`, `M^{−1/4}κ^{±}`; example ratio `δ^{1/2}` | sums converge; `b₁ ≥ 1/4` necessary |
| §2.4 `L⁶` (sample) | `f_K = f(K·)` | `K^{−2/3}` vs `K^{s−1/2}` | `s ≥ −1/6`; DispersiveHarmonicAnalysis §8.2 at `θ = 2/3` gives `D^{1/6}`, `L⁶_tL⁶_x` |
| §3.1, `exists_restrictionNormSq_spaceDeriv_mul_le` (sample) | all blocks `~N` | `N^{1+p−1/4−3/2+6ε} = N^{p−3/4+6ε}` | needs `s > −3/4`; Ginibre p. 182 located; KPV 1996 unreadable |
| §3.3 mKdV trilinear (sample) | all frequencies `~N` | `N·N^{−1/4}·N^{−1/4}·N^{−2s} = N^{1/2−2s}` | bounded iff `s ≥ 1/4`; Tao Cor. 6.3 p. 30 has `X^{1/4,−1/2+ε}` |
| §3.4 renormalized mKdV (sample) | `w = a·cos(2πNx)` | `(πNa³/2)(sin 2πNx − sin 6πNx)` | agree; CKSTT multilinear Thm 1, Prop. 1 p. 3 read |
| §3.5 cubic NLS (sample) | `η(t)e^{2πi(Nx−2πN²t)}` | `N^s ≲ N^{3s}` | `s ≥ 0`; Ginibre (5.1), Thm 5.1 p. 178 located |
| §3.6, `exists_lt_restrictionNormSq_spaceDeriv_mul` | block and low-frequency `v`; `u = v` block | `N^{2−4b}P ≥ ∫₂^{N^{3/2}/4} y^{−2b}dy`; `s ≥ 3b′ + 3/4` | `b > 1/2` and `b′ = b−1` force `s > −3/4` |
| §4.1 fixed point | `x = f + Bx²`, `A = 1`, `k = 2` | `B(2Ar)^k ≤ Ar/k`; `r ≤ 1/(8B)`; root `(1−√(1−4Bf))/(2B)` | agree |
| §4.4, §4.5 Checks | linearization at `c`; plane wave | `−12πc·sin` on both sides; `(4π²k²+μ|a|²) − 4π²k² = μ|a|²` | agree |
| §5.1 conservation laws (sample) | KdV, mKdV, NLS energies; wrong sign | `2∫V∂ₓV = 0`; wrong sign gives `12∫u_x³` | agree; sources unreadable |
| §5.3 Miura | `μ = ±1`; real `w = v_x − v²` | `(∂ₓ+2v)`, `(i∂ₓ−2v)` factorizations; defect `−12v_xv_xx` | agree |
| §6.1 rescaling (sample) | `û_λ` in `|η| ≤ 1/λ` | `λ^{−3}∫m(ξ/λ)²|û|²`; `‖u‖_{H^{−p}} ~ λ^{3/2}‖u_λ‖₂` | `λ^{3/2}` needed; CKSTT (4.7) p. 11, (6.18) p. 21 read |
| §6.2 local bounds (sample) | — | `m(ξ)/(m(ξ₁)m(ξ₂)) ≲ ⟨ξ₁⟩^p⟨ξ₂⟩^p⟨ξ⟩^{−p}` from monotone `m⟨·⟩^p` | agree; CKSTT Prop. 2 p. 17, Prop. 4 p. 33 located |
| §6.3–§6.4 multipliers | `m = |ξ|`; `(K,K,K,−3K)` | `Γ = −3(x+y)`, `σ₃ = 1/(2π²)`, `S = 0`; `S = (5−8·4^{−p}+3·9^{−p})f(K)/K` | agree; symmetrization gives `(i/2π)S` |
| §6.6 almost conservation (sample) | all `~N`; case `N₃ ≤ N` | `N^{−1}·N^{−3/2}·N^{−1/2} = N^{−3}`; `N₃N^{−2−2p}N₁^{2p−2}` sums to `N^{−3}log N` | agree; CKSTT Lemma 5.2 has `β = 3 + 3/4−` |
| §6.7, `exists_sobolevNormSq_sub_le_kdv` | `p → 3/4` | `λ³ ~ N^{6p/(3−2p)}`, `< N³` iff `p < 3/4` | closes for `s > −3/4` |
| §7.2, §7.4 circle theorems | `p = 1/2`, `λ = C₁N^{1/2}(1+log N)^{1/2}` | `λ³T ~ N^{3/2}log^{3/2}N < cN²`; mean `≤ √R` | closes; uniform in mean and in `L²` norm |
| §7.3 focusing case | `u = −v² + iv_x`; constant `v` | `Re E² = ‖I(v²)‖² − ‖Iv_x‖²`; `E²(w) = E²(u_λ) − λc²` | agree |
| §8.1 travelling waves (sample) | KdV; mKdV with mean `m` | `ψ₁ = −C₂/(8π²)`, `γ = 3ε²/(8π²)`; `γ = −(3/2)με²`, speed `−4π² − 6μm²` | agree; CCT (11.4) should have `2N` |
| §8.2 circle failures | KdV, mKdV, NLS | phases `~N^{−1−2s}(κ²−κ′²)T`; `3πN³(ε²−ε′²)T`; `(a²−a′²)T = π` | ranges `s < −1/2`, `s < 1/2`, `s < 0` |
| §8.3 NLS line | scaling `ν = N^{−σ}`, Galilean `v = 4πN` | error `N^σ·2Cν² = 2CN^{−σ}`; distance `≥ √2(a+a′)` | agree |
| §8.4, `exists_le_sobolevNormSq_sub_mkdv` (sample) | ansatz; scaling; low frequencies | `i w_t + w_zz = μ|w|²w`; `24iN³Z₃ = −6iμNZ³`; `ρ^{1+2s} ~ N^{1/2−2s}`; error `bN^{−3/2}` | closes for `−1/2 < s < 1/4`; CCT Thm 4 has `−1/4 < s` only |
| §8.6 failure of smoothness (sample) | two cosines; single cosine; mKdV | `8π³·3N(N+1)t = π`; `N^{−2s−2}`; `tN^{1−2s}`, `tN^{1/2−2s}` | `s < −1`, `s < 1/2`, `s < 1/4`; sources unreadable |
| C01: NLS on the line | `λ = ∞`, `s = 0` | NonlinearSchrodingerEquations §4.1 at its open head: global, mass conserved | same theorem; cite |

- Source locators checked against the text: about 50, in CKSTT (arXiv:math/0110045v2), CKSTT multilinear (math/0110049v3), Tao (math/0005001v6), Christ–Colliander–Tao (math/0203044v3, math/0311048v1), Ginibre (Numdam) and Tao's book (author's preprint, Chs. 1–3); all on the stated pages.
- Library declarations opened at the pins: 27 in Mathlib and 10 in Tau Ceti, each at the file and line the supplier contracts give; all present. The Lebesgue measure of `WithLp 2 (ℝ × ℝ)` was confirmed equal to the image of the product measure by a one-line proof from `WithLp.volume_preserving_toLp`.
- Cross-roadmap citations resolved: DispersiveHarmonicAnalysis §8.1–§8.2, BochnerSpaces §4.2, ComplexKahlerGeometry §5.4, IncompressibleFluids §3.3 and §5.1, PDE §8.2, ComplexCurveModuli §3.1, FormalConnectionsOpers §7.3 and §7.5 on main; NonlinearSchrodingerEquations §1.2, §2.2, §3.2, §4.1 at its open head. All make the statements cited.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 18 `sorry` warnings and nothing else; one `import Mathlib`, no `set_option`, no sorry'd data. `#check @name` on the theorems: elaborated types agree with the README statements, no binder lost. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`): none of the 18 theorems closes.
- Headline theorems of the summary: the bilinear estimate and its failure, five Lipschitz bounds, six failures of uniform continuity; all 13 are stated, with the `L⁴` estimate and four existence-and-uniqueness theorems.

Overlap check: read DispersiveHarmonicAnalysis, NonlinearSchrodingerEquations, SemilinearWaveEquations, SolitaryWavesAndBlowUp, PDE, IncompressibleFluids, CompressibleEulerEquations (scope and the cited sections); shared object: the cubic Schrödinger equation on the line, owner NonlinearSchrodingerEquations (C01); restriction norm spaces are excluded by each of them and owned here. Declaration names were searched across all open heads and main: no fully qualified name is shared.

Source independence: 17 passages compared with 6 sources, none shared; largest share CKSTT (arXiv:math/0110045v2), about 40 of about 170 locators; contents compared with it: independent (its §§2–9 are spread over §6.1–§7.4 in another order, and its periodic local theory is in Layers 1, 3 and 4; the order inside Layer 6 is forced by the `*Needs:*` lines of §6.3–§6.7). Erdoğan–Tzirakis, Linares–Ponce, Bourgain and Kenig–Ponce–Vega could not be read.

Research link: The headline targets are the theorems of Kenig–Ponce–Vega (1996), Colliander–Keel–Staffilani–Takaoka–Tao (2003) and Christ–Colliander–Tao (2003) on KdV and mKdV at low regularity, in Bourgain's (1993) spaces; rests on the README's sources and on the arXiv texts read.

## Not verifiable

- Erdoğan–Tzirakis (Cambridge University Press): no legal copy; locators of §1.3–§1.7, §2.2, §3.2, §3.5, §4.4–§4.6, §5.2, §8.2 not checked.
- Linares–Ponce (Springer): no legal copy; the remark on Corollary 7.4 was checked only against §3.6 of the README.
- Kenig–Ponce–Vega 1996 (the journal's host refused the request) and 1993 (paywalled): locators of §1.2, §2.3, §3.1–§3.3, §3.6, §4.2–§4.3 not checked, nor the remark on p. 590.
- Bourgain, Geom. Funct. Anal. 1993 I and II, and Selecta 1997: paywalled.
- Tao, *Nonlinear Dispersive Equations*, Chapter 4 (pp. 199–216): the author's preprint has Chapters 1–3 only.
- Kato 1983; Miura 1968; Miura–Gardner–Kruskal 1968; Tzvetkov 1999; Nakanishi–Takaoka–Tsutsumi 2001; Burq–Gérard–Tzvetkov 2002; Kappeler–Topalov 2006: paywalled or on hosts that could not be read.

## Source issues

- **Error** in Colliander–Keel–Staffilani–Takaoka–Tao, *Sharp global well-posedness* (arXiv:math/0110045v2) at (6.18), p. 21: the source says the `H^s` norm of `u` is comparable to `λ^{3/2+s}` times that of the rescaled solution; it should be bounded by `λ^{3/2}` times it for `s < 0`, since frequencies below `1/λ` scale without the factor `λ^s`; affects nothing.
- **Error** in Colliander–Keel–Staffilani–Takaoka–Tao, *Sharp global well-posedness* (arXiv:math/0110045v2) at Lemma 8.1, p. 34: the source says the quintilinear bound holds for five functions of mean zero; it should project the product of the first three to nonzero frequencies, as Corollary 1 of the authors' multilinear paper does; affects a stated result.
- **Misprint** in Christ–Colliander–Tao, *Asymptotics, frequency modulation* (arXiv:math/0203044v3) at (11.4), p. 42: the source says both coefficient equations carry the factor `6N`; it should be `2N` for the equation `u_t + u_xxx = 6u²u_x` of its (1.2); affects nothing.
- **Misprint** in Tao, *Nonlinear Dispersive Equations* (author's preprint) at Exercise 1.51, p. 48: the source says the radius is `1/(2kC₀C₁)`; it should be `(2kC₀C₁)^{−1/(k−1)}`; affects nothing.
- **Gap** in Tao, *Nonlinear Dispersive Equations* (author's preprint) at Lemma 2.11, proof, p. 102: the source says the case `b′ = b` of the short cut-off bound is trivial; it should give an argument uniform in `T`, since the proof of the first bound gives a constant growing as `T → 0`; affects the proof.

## For the human reviewers

- **Scope.** `exists_le_sobolevNormSq_sub_mkdv` covers `μ = 1`, `−1/2 < s ≤ −1/4`; Christ–Colliander–Tao's Theorem 4 (its text, line 220) has `−1/4 < s < 1/4` only. The statement rests on the README's route in §8.4, whose computations were rechecked here.
- **Scope.** §6.6–§6.7 and §7.1–§7.2 prove the theorems of Colliander–Keel–Staffilani–Takaoka–Tao with one correction term, where the paper uses two; the statements are the paper's, the route (rate `N^{−3}` from the modulations) is in no refereed source.
- **Scope.** §8.2 adds the endpoints `s = −2`, `s = −1` and equal means or `L²` norms to Christ–Colliander–Tao's Theorem 8; §2.2 states the `L⁴` estimate on the line at `b = 1/3`, where Ginibre has `b > 1/3`.
- **Not tested.** Parts 1 and 2 of the copyright check were made against the arXiv texts and Ginibre; Erdoğan–Tzirakis, Linares–Ponce, Bourgain and Kenig–Ponce–Vega could not be read, so wording and arrangement were not compared with them.
