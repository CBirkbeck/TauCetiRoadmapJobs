# Review of NonlinearSchrodingerEquations (pull request #3289 at d8a19a9)

**Verdict:** needs changes

**Summary.** One finding: the Check of §8.2 argues that the lower bound `α ≥ 4/d` cannot be dropped by an inference ("in every Strichartz space, hence scatters by §1.3") that §1.3 does not give for the powers `α < 4/d` the Check is about; a two-line replacement is given. No stated theorem and no `Suggested.lean` statement was found false: the fifteen headline statements, the formulas and the worked values were recomputed and agree. There are three small corrections and three format notes, none blocking. Cazenave's book, which carries the largest share of the locators, could not be read legally, so its locators and the comparison of wording against it are left to the human reviewers.

## R01 (P2) — The Check of §8.2 derives scattering from global Strichartz bounds at powers where §1.3 does not give it

The Check (lines 801–803) says that a solution in `L^q(0, ∞; W^{1,r})` for every admissible pair scatters in `H¹` "by §1.3", and uses this for `α ≤ 2/d` to contradict Cazenave's Theorem 7.5.2. A reader who tries to carry out the step is stuck: §1.3 needs `g(u)` in a dual Strichartz space `L^{q̃′}(0, ∞; L^{r̃′})`, and for `α < 4/d` the hypotheses do not put it there.

The count: `|u|^{α+1} ∈ L^{q̃′}L^{r̃′}` asks for `u ∈ L^a L^b` with `2/a + d/b = (d/2 + 2)/(α + 1)`. Everything the hypotheses give (the admissible pairs, their Sobolev improvements `L^q L^ρ` with `r ≤ ρ ≤ r*`, and `L^∞(L² ∩ L^{2*})`) has `2/a + d/b ≤ d/2`, and `(d/2 + 2)/(α + 1) ≤ d/2` exactly when `α ≥ 4/d`. With the gradient the count is `α·x + d/2 = d/2 + 2` with `x ≤ d/2`, again `α ≥ 4/d`. So the inference holds for the range of §8.2 and §10.1 (where the README uses it correctly) and is unsupported exactly on the range the Check applies it to. The README itself shows the bound is not sharp for `μ = 1`: §10.2 puts `Σ` solutions in every `L^q(0, ∞; W^{1,r})` for `α > α₀(d)`, and `α₀(d) < 4/d`.

Smallest change: replace the argument by a witness that needs no scattering theory. For `μ = −1` and `α < 4/d`, the standing waves `e^{iωt}φ_ω` with `φ_ω(x) = ω^{1/α}φ₁(√ω x)`, `−Δφ₁ + φ₁ = |φ₁|^α φ₁`, are global solutions with `‖φ_ω‖₂² = ω^{2/α − d/2}‖φ₁‖₂²` and `‖∇φ_ω‖₂² = ω^{2/α − d/2 + 1}‖∇φ₁‖₂²`, both tending to `0` as `ω → 0` because `2/α > d/2`; their `L^r` norm is constant in time, so they lie in no `L^q(0, ∞; L^r)` with `q < ∞`. Alternatively keep the present sentences but say that the first holds for `α ≥ 4/d`, and state the non-scattering for `α ≤ 2/d` as a separate remark rather than as a contradiction.

## C01 — The route of §10.3 uses the pseudo-conformal transformation at powers where §2.3 does not state it

§10.3 (lines 958–961) transforms a solution with `α₀(d) < α < 4/d` into a solution of `i∂ₜv + Δv = |t|^{dα/2 − 2}|v|^α v` "by the pseudo-conformal transformation of §2.3", and its `*Needs:*` line lists §2.3. But §2.3 proves the transformation only "at the mass-critical power `α = 4/d`" (line 258), so the input the route names is not a target anywhere. The first Check of §2.3 already contains the computation: `(i∂ₜ + Δ)u_b = (1 + bt)^{dα/2 − 2} μ|u_b|^α u_b`. Stating that identity in §2.3 as a second item for general `α` (a solution of the equation with the time-dependent coefficient `(1 + bt)^{dα/2 − 2}`) would close the gap.

## C02 — §3.3 opens by asking to prove an estimate that DispersiveHarmonicAnalysis §4.3 owns

The first sentence of §3.3 (lines 367–369) reads "Prove: for `0 < s ≤ 1` … `‖D^s g(u)‖_p ≤ C(1 + α)|μ| ‖u‖^α_{αp₁} ‖D^s u‖_{p₂}`", with the same exponents as DispersiveHarmonicAnalysis §4.3, which already has "Prove it" for `|u|^α u`. The only difference is the factor `|μ|`. Since the scope section says the chain rules and their power corollary belong to that roadmap, "By DispersiveHarmonicAnalysis §4.3, …" instead of "Prove:" would keep one owner; the Besov form that follows is this roadmap's own.

## C03 — The line numbers given for the Tau Ceti declarations are not those of revision `34bc930`

The supplier contract says the layers cite Tau Ceti "at `34bc930`" and gives file and line for each declaration. All 21 declarations exist at that revision, but most lines are a few off: `schrodingerRetardedL` is at `Analysis/PDE/Schrodinger/DualForcing.lean:252` (README: 242), its weak-formulation theorem at `:664` (README: 653), `eqOn_schrodingerDuhamel_iff` at `WeakSolution.lean:170` (README: 160), `eqOn_zero_of_forall_apply_eq_I_smul_setIntegral_apply_laplacian` at `Uniqueness.lean:136` (README: 127), the Hardy–Littlewood–Sobolev inequality at `RieszPotential/Basic.lean:829` (README: 818), the two mixed-norm Strichartz estimates at `MixedNorm.lean:78` and `:166` (README: 69, 155). Either update the numbers to `34bc930` or drop them and keep file and name.

## N01 — The Besov estimate of §3.3 allows `p = r`, where `σ = αpr/(r − p)` has a zero denominator

Line 370 states `1 ≤ p ≤ r ≤ ∞` with `σ = αpr/(r − p)`. Say `σ = ∞` at `p = r` (the estimate is then `‖u‖_∞^α ‖u‖_{Ḃ^s_{p,q}}`), or write `α/σ = 1/p − 1/r`, or restrict to `p < r` as Cazenave–Fang–Han's Lemma 2.1 does.

## N02 — The reference list gives Cazenave's (6.3.3), p. 167, for Layer 10, and no passage cites it

Line 1182. Cite it where it is used or drop the entry.

## N03 — Tao's Proposition 3.19 is for `d = 3` and `2 ≤ p < 5` only

§5.1 (line 531) cites it "for `d = 3`"; in the convention here it covers `1 ≤ α < 4`, not `0 < α < 1`. Adding "and `α ≥ 1`" would make the pointer exact.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 Gaussian values | `f = e^{−π‖x‖²}` | `M = 2^{−d/2}`; `‖∇f‖² = 4π²·d·(1/4π)·2^{−d/2} = πd2^{−d/2}`; `V = d2^{−d/2}/(4π)` | agree | none |
| §1.1 momentum, both forms | modulation by `v` | `∫f̄∇f = 2πi∫ξ‖f̂‖²`; shift `2πvM` both sides | agree | none |
| §1.1 scaling | `f_λ = λ^{2/α}f(λ·)` | mass `λ^{4/α−d}`, kinetic `λ^{4/α+2−d}`; invariant at `4/d`, `4/(d−2)` | agree | none |
| §1.2 weak formulation sign | smooth `u` | derivative gives `∂ₜu = iΔu − ig`; with `−i`: `i∂ₜu − Δu = −g` | agrees with the equation and with the Tau Ceti theorem's form | none |
| §1.2 exponent Checks | `q = 4(α+2)/(dα)` | `q ≥ 2 ⇔ (d−2)α ≤ 4`; `q > α+2 ⇔ dα < 4`; `d=1, α=2`: `q = 8` | agree | none |
| `IsNLSSolution` (Lean) | `T ≤ 0`; `μ = 0`; `dα > 4` | empty interval: vacuous; time integral of the forcing pairing finite for `H¹`-bounded and `H^s` curves (`γ ≥ α+1`) | sound for every theorem that uses it | none |
| §1.3 profile | `μ = 0` | profile `u(0)`; symbol `e^{+4π²it‖ξ‖²}` for `e^{−itΔ}` | agrees with `fourierProfile` | none |
| §2.1 scaling | Sobolev and Strichartz norms | `λ^{2/α+s−d/2}`; `λ^{2/α−2/q−d/r} = λ^{−s_c}` | agree | none |
| §2.2 Galilean | phase, momentum, energy | `i∂ₜ` and `Δ` cross terms cancel; `P + (v/2)M`; `E + ⟨v,P⟩/2 + ‖v‖²M/8` | agree; Killip–Visan (2.6) is `v = 2ξ₀` | none |
| §2.3 pseudo-conformal | group law; time domains; power | `(u_{b′})_b`: amplitude `D^{−d/2}`, phase `(b+b′)‖x‖²/(4D)`; `S/(1−bS)`; `d/2+2 = (α+1)d/2 ⇔ α = 4/d` | agree; Killip–Visan (2.12) with rows `(1,b)`, `(0,1)` | C01 |
| §3.1 derivatives and Hölder | `α = 2` | `∂_z g = μ(α+2)‖z‖^α/2`; sum of norms `(α+1)‖μ‖‖z‖^α`; time power `1 − (α+2)/q = 1 − dα/4` | agree | none |
| §3.2 inequalities | `d = 1`; scaling; subordination | `‖f‖_p ≤ ‖f‖₂^{1/2+1/p}‖f′‖₂^{1/2−1/p}`; `θ(α+2) = dα/2`; `∫t^{s/2−1}e^{−at}dt = Γ(s/2)a^{−s/2}` | agree | none |
| §3.3 Hölder relation, smoothness | `d=5, s=3/2`; `α = 1` | both sides `(α+1−αs/d)/(α+2)`; range `1 < α < 2`; `‖z‖z` is `C¹` not `C²` | agree | C02, N01 |
| §3.4 mass, energy | forcing in any dual pair | `u ∈ L^{q̃}L^{r̃}` by Strichartz, then `Im(ūg) = 0`; `t ↦ 2t` gives `g = 2f` | agrees with Machihara–Miyazaki–Ozawa Props 3.3, 3.4 and their Definition 2.1 | none |
| §4.1 Tsutsumi (Lean and README) | `d=1, α=2`; scaling | `(8,4)` admissible; `β = 4α/(4−dα)` both ways; `g(u) ∈ L^{q′}_loc` since `q ≥ α+2` | sound | none |
| §4.2 critical `L²` (two Lean theorems) | `d=1, α=4`; coercion | `(6,6)` admissible; exponent elaborates as real `4/↑d` | sound; Killip–Visan Thm 3.4, Cor 3.5; Tao Prop 3.17 | none |
| §5.1–§5.3 `H¹` (three Lean theorems) | `d=3, α=2`; `T₁ ≤ 0` | `(8/3,4)`: `3/4+3/4 = 3/2`; blow-up in `‖∇u‖` since mass conserved | sound; Kato Thms 0, I, I′ p. 114; Ginibre–Velo Props 3.1, 3.2 | N03 |
| §5.4 energy-critical | pair `(γ,ρ)` | `2/γ + d/ρ = (2d−4+d²−2d+4)/(2d) = d/2` | admissible; Tao Prop 3.21 (`d = 3`) | none |
| §6.1 `H^s` (Lean) | `s<1`, `s≥1`, integer `s`; `d=3, s=1.4, α=10` | class: `s ≥ 1` by `H^s ⊂ L^{α+2}` (`α ≤ 4s/(d−2s)`); `s<1` by interpolation, time exponent `q·(dα+4s)/(dα−2sα) > q`; `(γ,ρ)` admissible | solution lies in the class; hypothesis `⌈s⌉−1<α` matches the README | none |
| §6.3 | critical power | condition (1.7) is `A = 0`, true for the pure power | agrees with Cazenave–Fang–Han Thm 1.2, Cor 1.3 | none |
| §7.1 momentum (Lean) | real data; Galilean shift | integrand `≤ (1+‖ξ‖²)‖f̂‖²` integrable on `H¹`; shift `(v/2)M` constant | sound; Machihara–Miyazaki–Ozawa Prop 3.5 | none |
| §8.1 global (two Lean theorems) | `μ=1`; `μ=−1, α=4/d` | `K ≤ 2E`; exponent `M^{(α+2)/2−dα/4}`, at `4/d`: `M^{2/d}` | sound | none |
| §8.2 Check | `α < 4/d` | needed scaling number `(d/2+2)/(α+1) > d/2`; available `≤ d/2` | inference fails below `4/d` | R01 |
| §9.1 virial (Lean) | free Gaussian, `d = 1` | `V″ = 8K + 4dαμP/(α+2) = 16E + 4(dα−4)μP/(α+2)`; `V(t) = (1+16π²t²)/(4√2π)` | agree | none |
| §9.2 Glassey (Lean) | `E<0`, any `V′(0)` | root `(V′(0)+√(V′(0)²+32‖E‖V(0)))/(16‖E‖)`; `4 ≤ dα` gives `α > 0` | sound | none |
| §10.1 small data (Lean) | `α ≥ 4/d` | Hölder closes: `a = αq/(q−2) ≥ q ⇔ α ≥ 4/d` | sound | none |
| §10.2 pseudo-conformal law | from §9.1 | left side `V − tV′ + 8t²E`; derivative `t(16E − V″) = 4(4−dα)μtP/(α+2)` | agree | none |
| §10.3 `Σ` scattering (Lean) | `d = 1, 2, 3` | `α₀ = (1+√17)/2, √2, 1`; root of `dα²+(d−2)α−4`; `α₀ > 0` | sound; Tsutsumi Thms 1.1, 1.2, Cor 1.3 p. 323 | C01 |

- Source locators checked against the text: 31 (Tao 13, Kato 1987 3, Ginibre–Velo 1985 2, Tsutsumi 1985 3, Cazenave–Fang–Han 4, Machihara–Miyazaki–Ozawa 5 and Ikeda et al. 1, Killip–Visan 4); all agree, with Tao's Chapter 3 pages equal to the print pages.
- Library declarations opened at the pin: Mathlib `Analysis/Distribution/Sobolev.lean:153`, `:222`, `:245`, `Analysis/Fourier/LpSpace.lean:51`, `Analysis/Distribution/SchwartzSpace/Basic.lean:1312`; all as cited. The 21 Tau Ceti declarations are absent at the pin, as the README says, and present at `34bc930`.
- Cross-roadmap citations resolved: PDE §1.1, §1.3, §1.4, §7.2, §8.1, §8.2 (main); IncompressibleFluids §3.1, §3.3 (main); OneParameterSemigroups Part A (main, completed); DispersiveHarmonicAnalysis §1.1, §3.1, §4.1, §4.3 (its open head).
- Dependency check: `depcheck: 44 roadmaps, 362 edges, 0 problem(s)`; no UPWARD or CYCLE line. DispersiveHarmonicAnalysis is an open new roadmap, named in the description.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 15 theorems closes. Elaborated types compared with the README statements: `strichartzExponent` does not carry `[FiniteDimensional ℝ E]`, which is harmless (every use has it); nothing else differs.
- Automatic checks: all passed on this head. No change outside the roadmap folder.
- Headline theorems (local well-posedness in `L²`, `H¹`, `H^s`, the mass-critical theory, conservation, global existence, Glassey, small-data and `Σ` scattering): all stated; the Besov uniqueness class of §6.1 is named as not statable in its docstring.
- Overlap check: read DispersiveHarmonicAnalysis, PDE, IncompressibleFluids; the power-nonlinearity chain rule is owned by DispersiveHarmonicAnalysis §4.3 (C02), the Gagliardo–Nirenberg inequality for `d ≥ 2` by IncompressibleFluids §3.1, Strichartz estimates and Duhamel's formula by PDE §8.2; nothing else shared. The other open roadmaps were searched by object (homogeneous Sobolev embedding, virial, Glassey, nonlinear Schrödinger): no second owner.

Source independence: 9 passages compared with 7 sources, none shared beyond four consecutive words; largest share Cazenave 2003, 26 of 95 citing passages; its text and contents page could not be read, and by the section numbers of its locators the layers do not follow it (Layer 4 cites §4.6–§4.7, Layer 5 §4.2–§4.5, Layer 2 §6.4 and §6.7, Layer 3 §1.3, §3.2, §4.9).

Research link: the README's downstream section and Killip–Visan 2013 (read) place Layers 4–6 as the local theory under critical large-data scattering; §3.4, §7.1 and §9.1 state the integral-equation conservation laws of Ozawa 2006 and Machihara–Miyazaki–Ozawa 2026 (read); §6.3 is Cazenave–Fang–Han 2011 (read).

## Not verifiable

- Cazenave, *Semilinear Schrödinger Equations* (2003): the publisher's page refuses the fetch and no legal copy was found; none of its locators was checked, among them those of the sampled §1.1, §3.1, §5.4, §6.2, §6.4 and §10.3. Cazenave–Fang–Han's Theorem 1.1 restates its Theorems 4.9.1 and 4.9.7 with the pair `(γ, ρ)` of §6.1, which agrees.
- Linares–Ponce (2015), Cazenave–Weissler 1990 and 1992, Kato 1995, Ginibre–Velo 1979 I and II, Strauss 1981, Ozawa 2006: paywalled; Ozawa's Hokkaido preprint was not found.
- Glassey 1977 and Kavian 1987: the publishers' pages refuse the fetch.
- Tsutsumi 1987 (Funkcial. Ekvac.): the journal's host is not one the sources service accepts.
- Tao's Appendix A page (p. 335): the author's preprint has (A.10)–(A.12) and Proposition A.3 under those numbers, with other page numbers.
- A comparison of `Suggested.lean` with public formalisations other than the pinned libraries was not made.

## Source issues

- none

## For the human reviewers

- **Not tested.** Cazenave 2003 has the largest share of the locators (26 of 95 citing passages) and could not be read: the wording and arrangement checks were not made against its text, only against its section numbers.
- **Licence.** Two sources are unpublished preprints: Machihara–Miyazaki–Ozawa, arXiv:2605.16691v2 (2026), and Ikeda–Machihara–Miyazaki–Ozawa, arXiv:2510.18168 (2025); §3.4, §7.1 and §9.1 also cite published sources.
- **Pin.** The README cites 21 Tau Ceti declarations at revision `34bc930`, newer than the pinned `2fd255d` (README, "From Tau Ceti"); `Suggested.lean` imports none of them.
