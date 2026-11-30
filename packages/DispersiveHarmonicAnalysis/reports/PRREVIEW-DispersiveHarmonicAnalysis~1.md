# Review of DispersiveHarmonicAnalysis (pull request #3288 at 608a80c)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the fractional chain rule of §4.1, and its Lean statement `exists_isRieszDerivOf_comp_and_eLpNorm_le`, are false for a general `C¹` function `F`; a smoothed indicator and a function `F` that is flat near `0` and near `1` give a counterexample, and the statement needs a hypothesis on `F′` along segments. Every other statement I computed or read at its source held. There is one small correction and one format note, neither blocking; a human should note that the most-cited source (Kenig–Ponce–Vega 1991) could not be read.

## R01 (P1) — The chain rule of §4.1 fails for a general `C¹` function: `‖D^s F(u)‖_p ≤ C‖F′(u)‖_{p₁}‖D^s u‖_{p₂}` needs a hypothesis on `F′` along segments

An implementer cannot prove §4.1 (README line 442) or `exists_isRieszDerivOf_comp_and_eLpNorm_le` (`Suggested.lean` line 138) as written, and NonlinearSchrodingerEquations (open, its supplier contract "§4.1 and §4.3 … for `C¹` functions `F` with `F(0) = 0`", README line 1143 there) imports the false form.

Counterexample, in `d = 1` with `s = 1/8`, `p = 2`, `p₁ = p₂ = 4`. Let `F(z) = h(Re z)` with `h` smooth, `h = 0` on `(−∞, 1/3]`, `h = 1` on `[2/3, ∞)`; `F` is `C¹` with `F(0) = 0`. Let `u_ε = 1_{[−ε/2, 1+ε/2]} ∗ ρ_{ε/2}` with `ρ` a nonnegative bump of integral `1` supported in `[−1, 1]`: a real Schwartz function, `1` on `[0, 1]`, `0` outside `[−ε, 1+ε]`. Then:

- `F′(u_ε)` vanishes except where `1/3 < u_ε < 2/3`, a set of measure at most `2ε`, so `‖F′(u_ε)‖₄ ≤ ‖h′‖_∞ (2ε)^{1/4} → 0`;
- `‖D^{1/8} u_ε‖₄ ≤ ‖D^{1/8} 1_{[−ε/2, 1+ε/2]}‖₄ = (1+ε)^{1/8}‖D^{1/8} 1_{[0,1]}‖₄`, finite because `s p₂ = 1/2 < 1`, so it is bounded as `ε → 0`;
- `F(u_ε) → 1_{[0,1]}` in `L²`, so by Fatou `liminf ‖D^{1/8}F(u_ε)‖₂² ≥ ∫ (2π|ξ|)^{1/4} |𝓕1_{[0,1]}|² dξ > 0`.

The left side stays above a positive constant and the right side tends to `0`. The same family works whenever `s < 1/p₂`. The route's step "bound the differences by the mean value theorem" is where it breaks: the mean value theorem gives `F′` at points of the segment between `u(x − y)` and `u(x)`, and here `F′` vanishes at both ends and not between. Killip–Visan, Lemma A.11 (KillipVisan line 7020) does state the estimate for every `G ∈ C¹(ℂ)`, so the locator is right and the source is not (see Source issues).

Smallest change: add to §4.1 and to the Lean statement a hypothesis that controls `F′` on segments by its values at the ends, for instance a constant `L` with `|F′(τv + (1 − τ)w)| ≤ L(|F′(v)| + |F′(w)|)` for all `v, w ∈ ℂ` and `τ ∈ [0, 1]`, with the conclusion `≤ C L ‖F′(u)‖_{p₁}‖D^s u‖_{p₂}` (or the form with an auxiliary `G` and `μ ∈ L¹([0, 1])`, `|F′(τv + (1 − τ)w)| ≤ μ(τ)(G(v) + G(w))`, concluding with `‖G(u)‖_{p₁}`, which I recall from M. Taylor, *Tools for PDE*, Chapter 2, §5, but did not open). The counterexample fails this (`F′(0) = F′(1) = 0`, `F′(1/2) ≠ 0`). §4.3 survives unchanged: for `F(z) = |z|^α z`, `|F′(τv + (1−τ)w)| = (1+α)|τv + (1−τ)w|^α ≤ |F′(v)| + |F′(w)|`, so `L = 1`; so does the Check `F(z) = z²`. Add the smoothed indicator as a negative-control Check, and say at the Killip–Visan citation that the hypothesis is added.

## C01 — Coifman–Meyer's Théorème 1 (Ann. Inst. Fourier 28) is cited in §2.2 for a symbol class it does not treat

In §2.2 (line 283) the theorem is cited as a source "(for `r ≥ 1`)" of the bound for symbols with `|D^k m(ζ)| ≤ A|ζ|^{−k}` away from the origin. At its locator (CoifmanMeyerAIF lines 86–101, printed p. 179 as cited) the theorem is about symbols `σ(x, ξ)` depending on `x`, smooth everywhere, with `|∂_x^β ∂_ξ^α σ| ≤ C(α, β)(1 + |ξ|)^{−|α|}`, and exponents `p_j ∈ (1, ∞)`. A reader who opens it does not find the homogeneous class. One clause would fix it: "for `x`-dependent symbols with `(1 + |ξ|)^{−|α|}` bounds, from which the homogeneous class follows by dilation".

## N01 — The second block of "From Tau Ceti" is tied to a moment in time

Lines 1121–1143 name nine declarations "at revision `34bc930`", say that the pinned revision "precedes them", and explain what `Suggested.lean` therefore does not import. None of the nine is in the pinned Tau Ceti (the text says so), so a reader cannot check them at the pin, and the paragraph goes stale when the pin moves. The layers already cite PDE §8.1–§8.2 for these results; the block would read timelessly as a note that PDE Layer 8 supplies them, without the revision narrative.

## Questions for the author

- §2.2, line 283: is the range of Coifman–Meyer's Théorème 1 `r ≥ 1` or `r > 1`? The extraction I read shows a strict inequality `1/p₁ + … + 1/p_n < 1` (CoifmanMeyerAIF line 98), but it is a scan and `≤` may have been lost; I could not render the page.
- §8.2, line 838: the `L⁸(ℝ²)` Airy estimate follows from the `θ = 1/2` Strichartz bound and Sobolev's inequality in `x` alone (`1/4 − 1/8 = 1/8`). Is "in `x` and `t`" what Theorem 2.4 of Kenig–Ponce–Vega does? I could not read that paper.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 normalisation Check | Gaussian `e^{−πx²}` | `∫(2πξ)²e^{−2πξ²} = π/√2 = ‖f′‖₂²`; without `2π`: `1/(4√2π)` | holds | none |
| §1.1 tail of `D¹` | Gaussian, `d = s = 1` | `H(f′) ~ −1/(πx²)` from `∫f′ = 0`, `∫yf′ = −1`; `L^r` iff `r > 1/2` | holds | none |
| §1.2 `L²` Check | `s = 0`, `p = 2` | symbols `a, b ≥ 0`, `a + b = 1`, at most two nonzero: `a² + b² ∈ [1/2, 1]` | holds | none |
| §1.3 Bernstein (sampled) | annulus `p = 2`; ball `s = −1/2`, `d = 1` | ratio `N^{2s}` exactly; `∫(2π|ξ|)^{−1}χ² = ∞`; CA-B04 radius `2^{j+1} = 2N` matches | holds | none |
| §2.1 bilinear Calderón–Zygmund (sampled) | `T = fg`; `(Hf)g` | kernel `0` off diagonal, Hölder; kernel `δ(x−z)/(π(x−y))` not a function | holds; source unread | none |
| §2.2 Coifman–Meyer + Lean | `m = 1`; `m = χ(ξ)`; transposes; `p = q = ∞` | `T₁ = fg`; `|∇χ(ξ₀)|` fixed vs `A/(|ξ₀|+|η|) → 0`; symbol `m(−ξ−η, η)`; `r = ∞` excluded by `r ≠ ⊤` | holds; MPTT line 71 gives the range | C01 |
| §3.1 Kato–Ponce + two Lean statements | `s = 2`; `d = 1, s = 1/2, r = 3/5` | cross term `−2(2π)^{−2}∇f·∇g`; `d/r − d = 2/3`, `(3/2)(3/5) = 9/10 < 1` | matches GrafakosOh lines 67–80 | none |
| §3.2 commutator + Lean | `s = 2`; `g = φ(x/R)` | `(J²f)g − fg − 2(2π)^{−2}∇f·∇g`; `‖f‖_p‖D^s g‖_∞ ~ R^{−s} → 0`, commutator `→ D^s f` | matches Li lines 36–39, 94 | none |
| §3.3 Kenig–Ponce–Vega rule + Lean | `(ξ, η) = (1, 1)`; `s₁ = 0`; dilation | `(2π)^s(2^s − 2) < 0`; Li (1.4) at `s₁ = 0` has the same left side; `λ^{s−d/p}` both sides | matches Li lines 51–94 | none |
| §4.1 chain rule + Lean | smoothed indicator, `F = h(Re z)`, `s = 1/8`, `p = 2`, `p₁ = p₂ = 4` | left `≥ c > 0`; right `≤ C(2ε)^{1/4}·O(1) → 0` | false | R01 |
| §4.2 Hölder chain rule + Lean | scaling; `λu`; `α = 1/2, s = 3/4, σ = 1/4`; smoothed indicator | `μ^{σ−d/p}` both sides; `λ^α` both; `1 − σ/(αs) = 1/3`, `(σ/s)p₂ = 4/5`; `ε^{1/p−σ} ≤ ε^{1/p₂−σ}` | matches Visan lines 5587–5594 | none |
| §4.3 power nonlinearity | `α = 2` | `∂_zF = 2|z|²`, `∂_z̄F = z²`, norm `3|z|²`; segment bound with `L = 1` | holds once §4.1 is repaired | R01 |
| §5.1 van der Corput Checks | `x²`, `x³` | `√π ≈ 1.772`; `Γ(1/3)/√3 ≈ 1.547` | holds | none |
| §5.2 sphere (sampled) | `d = 2, 3`; cap | `c₃ = 1/2`, `σ̂₁ = sin(2πr)/(2πr)`; `c₂ = 1/π`, `√(2/π)(2πr)^{−1/2}cos(2πr − π/4)`; `h = 2ρ²`, cap `≤ Cρ^{d−1}` | holds | none |
| §6.1 trace lemma (sampled) | `d = 3, g = 1`; general `h` | `8πR − 2 sin(4πR)` vs `4π`; test function with compactly supported transform gives `C R^d h(C/R)` | holds | none |
| §6.2 measures + Lean (sampled) | sphere; `a = d`; finite vs probability | `(2d+2)/(d+3)`; `p = 2`; BakSeeger `p∘` with `b = β/2` equals `p_{a,β}`, mass cancels since exponents sum to `1` | matches BakSeeger lines 61–66 | none |
| §6.3 Stein–Tomas + Lean (sampled) | Knapp; `d = 2, 3` | exponent `(d−1)/2 − (d+1)/q`; `q = 6, 4`; `p = 6/5, 4/3`; casts of `finrank` are real | holds | none |
| §6.4 paraboloid | scaling, Knapp | `λ^{d−(d+2)/q}` vs `λ^{d/2}`: `q = 2(d+2)/d`; dual `2(d+2)/(d+4)` | holds | none |
| §7.1 local smoothing + Lean (sampled) | `d = 1` half-line; scaling; `d = 0` | `2π·(4π)^{−1}‖f̂‖² = ‖f‖²/2`; factor `λ^{2a+b−2}`; `d = 0` gives `0 ≤ …` | holds | none |
| §8.1 Airy group (sampled) | symbol; kernel | `(2πiξ)³ = −i(2πξ)³`, so `e^{it(2πξ)³}`; `K_t = (3t)^{−1/3}Ai(x(3t)^{−1/3})` | holds | none |
| §8.3 Kato identity + Lean | Airy | Jacobian `2π|φ′|` cancels; `4π²ξ²/(3·4π²ξ²) = 1/3` | holds | none |
| §8.4 maximal estimate + Lean (sampled) | scaling; interpolation | `λ^{−1/4}` both sides; `φ′/φ″ = ζ/2`; `θ = 2/3`, `(1/3)(−1/2) + (2/3)(1/4) = 0` | holds | none |
| §9.1 bilinear refinement + Lean | `d = 1`; `d ≥ 2`, `N < 4M`; scaling | `(4π)^{−1}∫∫|f̂|²|ĝ|²/|ξ₁−ξ₂|`, `≤ (3πN)^{−1}`; `M^{(d−2)/2} ≲ (M^{d−1}/N)^{1/2}`; `λ^{−d−2}` both sides | matches KillipVisan lines 2864–2866 | none |
| §9.2 forcing | locators | Corollary 4.19 with `P_{≥N}`, `P_{≤M}`; proof by Visan Lemma 2.5 (`n ≥ 2`) | matches KillipVisan lines 2904–2918, Visan line 625 | none |

- Source locators checked against the text: 21 in 8 sources (GrafakosOh, Li, Visan, KillipVisan, CKSTT, MPTT, BakSeeger, CoifmanMeyerAIF).
- Library declarations opened at the pins: 13 in Mathlib (`Analysis/Distribution/Sobolev.lean:73,153,205`, `FourierMultiplier.lean:50,143`, `SchwartzSpace/Basic.lean:729,825`, `Fourier/FourierTransform.lean:428,431,434`, `Fourier/LpSpace.lean:51,90`, `Constructions/HaarToSphere.lean:52,88`) and 8 in Tau Ceti (`MihlinHormander.lean:300,358`, `L2Multiplier.lean:88`, `Distribution/Sobolev.lean:82,220`, `RieszThorin.lean:537`, `MaximalFunction.lean:125,475`); all as cited. No van der Corput lemma, Lorentz space, Riesz derivative or bilinear multiplier at either pin.
- Cross-roadmap citations resolved on main: PDE §2.1–§2.4, §7.1, §7.3, §8.1–§8.3; ClassicalApproximationSpaces CA-B01, B03–B05; AsymptoticExpansions §6.1–§6.2; SpecialFunctionsHigherSpheres §1.2, §4.3, §4.6; PseudodifferentialOperators §5.3; IncompressibleFluids §3.3 (N10); YangMillsConnectionsAndCaloricGauge §8.1; SpecialFunctionsBessel scope. The block convention `P_N ↔ ψ(2ξ/N)` agrees with PDE §7.1's Check that frequency `2^j` sits in the block of index `j − 1`.
- Dependency check: `depcheck: 44 roadmaps, 363 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: 13 `sorry` warnings, nothing else.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on a copy of the file: none of the 13 theorems closes. Elaborated types compared with the README for all 19 declarations: no binder lost, generality equal.
- Headline theorems of the overview (Kato–Ponce with Coifman–Meyer, Stein–Tomas with the measure theorem, local smoothing, Kato's identity, the Airy maximal estimate, the bilinear refinement): all stated in `Suggested.lean`; the docstring names none as unstatable.
- No change outside the roadmap folder.

Overlap check: read NonlinearSchrodingerEquations, PDE, IncompressibleFluids, YangMillsConnectionsAndCaloricGauge, CompressibleEulerEquations; NonlinearSchrodingerEquations consumes §1.1, §3.1, §4.1, §4.3 from here (owner: this roadmap); PDE owns the dyadic blocks, Calderón–Zygmund theory and Strichartz estimates, cited here; IncompressibleFluids §3.3 keeps the `p = 2` product and commutator estimates, which the scope section here names as the `r = p = 2` instances of §3.1–§3.2; nothing else shared.

Source independence: 17 passages compared with 8 sources, none shared beyond formulas; largest share Kenig–Ponce–Vega 1991, about 12 of 80 locators, text and contents not readable; layers compared with the contents of GrafakosOh and KillipVisan: independent.

Research link: Layers 3, 4 and 9 are the fractional calculus and bilinear Strichartz estimates that Killip–Visan (2013) and Colliander–Keel–Staffilani–Takaoka–Tao (2008) use for critical nonlinear Schrödinger equations; Layer 8 is Kenig–Ponce–Vega (1991) for Korteweg–de Vries; README "Downstream consumers" and KillipVisan Appendix A, §4.

## Not verifiable

- Kenig–Ponce–Vega 1991 (§5.1, §5.3, §7.1, §8.2–§8.4): the journal's host is in no licence class of the sources service.
- Stein, *Harmonic Analysis*, and Muscalu–Schlag Vols. I–II (§5.1, §5.2, §6.1, §6.3, §6.4, §2.2): books, no legal copy found.
- Grafakos–Torres (§2.1–§2.2): publisher page paywalled; the author's page did not resolve.
- Mitsis (§6.1–§6.2), Constantin–Saut (§7.1), Kenig–Stein (§2.1), Tomas (§6.3): the publishers' hosts refused or are unclassified.
- Kato–Ponce 1988 (§3.1–§3.2), Kenig–Ponce–Vega 1993 (§3.3), Christ–Weinstein (§4.1), Agmon–Hörmander (§6.1), Strichartz 1967 and 1977, Grafakos *Modern Fourier Analysis*, Tao's book, Bourgain 1998, Kato 1983, Coifman–Meyer Astérisque 57: paywalled or not found.
- The nine Tau Ceti declarations cited at revision `34bc930`: absent at the pin, as the README says; not checked.
- The printed page numbers of Bak–Seeger and Grafakos–Oh: only the arXiv versions were read.

## Source issues

- **Error** in KillipVisan at Lemma A.11, p. 107 of the authors' copy: the source says the fractional chain rule holds for every continuously differentiable function with no further condition; it should be restricted by a bound on the derivative along segments in terms of its values at the endpoints; affects a stated result.

## For the human reviewers

- Not tested: the source with the largest share of locators, Kenig–Ponce–Vega, *Indiana Univ. Math. J.* 40 (1991), about 12 of 80, could not be read; wording and arrangement were not compared with it.
- Licence: Killip–Visan was read from a file on one author's university page (the sources service accepted it as an author page).
