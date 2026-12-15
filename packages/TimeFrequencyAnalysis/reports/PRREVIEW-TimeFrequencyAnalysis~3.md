# Review of TimeFrequencyAnalysis (pull request #6428 at 0d27b7e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 998 changed lines since `fd1d552`. Accepted: every statement the change adds (Layers 2–5, the rewritten Lean file) was recomputed, with its signs and normalisations, and agrees between the README, `Suggested.lean` and the sources at their locators; Layer 1 keeps its four sections and statements; the file elaborates with `sorry` as the only warning, and no theorem closes in one tactic. There are three small corrections and two format notes, none blocking. For the human reviewers: Gröchenig's book stays unread (paywalled), and the outside formalisations the README names were not compared with the Lean file.

## C01 — The description does not say that `Suggested.lean` loses its Layer 1 declarations

The file on `main` proves the adapter results `coeFn_shift` and `norm_shift` and states `stftValue`, `stftValue_shift`, `memLp_stftValue` and `integral_stftValue_mul`; this head removes the two proved results and renames the rest (`stft`, `stft_shift`, `memLp_stft`, `integral_inner_stft`), so that nothing in the Lean file now fixes the representative formula `π(x, ω) f(t) = e(t·ω) f(t − x)` except through `stft_shift`. The description says only that the file "uses the pinned polarized Schrödinger representation to state the coefficient identities". A sentence such as "`Suggested.lean` is rewritten: the proved adapter results `coeFn_shift` and `norm_shift` are dropped (Tau Ceti's STFT module now has them), and the Layer 1 statements are renamed from `stftValue…` to `stft…`" would tell a reader what changed. The title of the README also changes, from the short-time Fourier transform to time-frequency analysis; the pull request's title covers that.

## C02 — `metadata.toml` conflicts with another open pull request and no order is stated

This change adds the line `facades = ["TauCeti.Analysis.Fourier.STFT.Moyal"]` to `TauCetiRoadmap/TimeFrequencyAnalysis/metadata.toml`; the open pull request "meta: mark the core roadmaps" (#5417) changes the same file and the two heads conflict there. The description would say which of the two is rebased on the other.

## C03 — `window_bounds` assumes a nonzero window that its three conclusions do not use

In `Suggested.lean`, `window_bounds` carries `hg : g ≠ 0`. For `g = 0` the shift of zero is zero, so `stft 0 f` and `stft γ 0` vanish identically and the conclusions read: the zero function is integrable, `0 ≤ 0 · N γ f`, and `0 · N γ f ≤ 0 · 0`. All three hold. The hypothesis matters only for the consequence the README draws in §5.2 (dividing by `‖g‖₂²` to get the equivalence of norms). Either drop `hg`, or keep it and say in the docstring that it is there for the equivalence the bounds are used for.

## N01 — The "Implementation." lines of Layer 1 name declarations that the pinned Tau Ceti does not have

`TauCeti.TimeFrequencyAnalysis.coeFn_shift`, `shift_shift`, `analysis`, `inner_analysis` and the others exist on Tau Ceti's main branch (files `TauCeti/Analysis/Fourier/STFT/Basic.lean` and `Moyal.lean`, read there) but not at the pin of this repository, as the layer's opening paragraph says. "The roadmap pin predates the STFT module" is a sentence about a date: when the pin moves it becomes false, and the lines then take the usual form `*In Tau Ceti:* …` after each statement.

## N02 — The module docstring of `Suggested.lean` still says the file "illustrates" the headline theorems

The usual wording is that the file states the roadmap's headline theorems against the pinned libraries. The docstring names the bundled synthesis and product maps of §§5.3–5.4 as not statable for want of a normed carrier for `S₀`; the amalgam bound of §5.5 rests on the continuous representative of §5.4 and could be named with them. In the README, the Check of §1.1 names a Lean expression (`(shift z).norm_map`); a Check is prose.

## Previous findings

The previous review of this folder read another pull request (the one that added Layer 1, at `185c0ff`) and accepted it with one small correction and one format note.

- C01 (the product rule of §1.1 has no statement in `Suggested.lean`): not repaired in the Lean file, which now states nothing about the shift itself; the README instead names Tau Ceti's `shift_shift`, whose statement on Tau Ceti's main branch is `shift z (shift w f) = 𝐞(−⟪z.1, w.2⟫) • shift (z + w) f`, the rule of §1.1. See C01 and N01 above.
- N01 (docstring "suggested interfaces … illustrate"): partly repaired. The title is now "target signatures"; "illustrates" remains (N02 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 product rule, Check | `(1,0)`, `(0,¼)`; reversed | `e(−x·η) = e(−¼) = −i`; reversed `e(0) = 1`; equals AGR17 (2.2) | true | none |
| `stft_shift` vs §1.2 | substitute `s = t − a` | `e(−a·(ω−b)) V_g f(x−a, ω−b)`; Lean phase `−⟪z.1,(w−z).2⟫` | Lean = README | none |
| `integral_inner_stft` (§1.3) | `h = ig`; `d = 0` | `⟨g, ig⟩ = i‖g‖²`; on a point `conj(conj h·k)·conj g·f = ⟨k,f⟩⟨g,h⟩` | true | none |
| §2.1 centred shift | library formula at `(0, −x, ω)` | `ψ(B(u,ω) + ½B(−x,ω)) φ(u−x) = e(−x·ω/2) π(z)φ`; `D(z)D(w)` phase `e((ω·y − x·η)/2)`; `D(z)⁻¹ = D(−z)` | true | none |
| `midpoint_stft`, first half | `t = s + x/2`; indicators at `(1,¼)` | `e(x·ω/2)V_g f`; `V = 2(1−i)/π`, `A = e(⅛)V = 2√2/π` | Lean = README = Fau22 Def 3.2 | none |
| `midpoint_stft`, second half | `s = q + t/2`; even/odd `g` at 0 | `2^d e(2q·p) V_{Pg} f(2q,2p)`; `W(g,g)(0,0) = ±2^d‖g‖²` | Lean = README = Fau22 Lemma 3.6 | none |
| Wigner covariance, symmetry (§2.2) | `z = (x,ω)` | `W(π(z)f,π(z)g)(q,p) = W(f,g)(q−x,p−ω)`; `W(g,f) = conj W(f,g)` by `t ↦ −t` | true | none |
| `symplecticFourier`, `coeFn_symplecticFourier` | direction of the pullback at the pin; translation by `(1,0)` at `(0,¼)` | forward map is precomposition by `(x,ω) ↦ (ω,−x)`, giving `â(ω,−x) = ∫a(w)e(−σ(z,w))dw`; multiplier `e(−¼) = −i` | Lean = README; wrong quarter turn would give `+i` | none |
| `symplecticFourier_wigner`, `inner_wignerL2` | inverse Fourier in `p` at `t = x` | `∫W(q,p)e(x·p)dp = f(q+x/2)conj g(q−x/2)`, then `∫…e(−ω·q)dq = A(f,g)(x,ω)`; `⟨W(k,h),W(f,g)⟩ = ⟨k,f⟩⟨g,h⟩` | true | none |
| `IsWeyl`, `exists_weyl` (§3.1) | bound; adjoint; kernel by `t = q + r/2`, `s = q − r/2` | `|⟨W(k,f),a⟩| ≤ ‖k‖‖f‖‖a‖`; `Op(a)* = Op(conj a)`; phase `e((s−t)·p)` | true; equals AGR17 §2.6 pairing | none |
| `weyl_wignerL2` (§3.2) | unit `u`, windows `(u, iu)` and swapped | `⟨k,u⟩⟨v,f⟩ = ⟨k,R(u,v)f⟩`; `R(u,iu)u = −iu`, `R(iu,u)u = +iu`; `rankOne 𝕜 x y z = ⟪y,z⟫ • x` | true | none |
| `Op(T_z a) = π(z)Op(a)π(z)*` (§3.2) | covariance at `−z` | phase of `π(−z)` vs `π(z)*` cancels in `W(·,·)` | true | none |
| `weyl_plancherel` (§3.3) | Jacobian; kernel of `W(u,v)` | `|det[[½,½],[1,−1]]| = 1`; `F₂⁻¹W(u,v)((s+t)/2, s−t) = u(s)conj v(t)`; `kernelUnitary` has the output variable first | Lean = README | none |
| `localization` (§4.1) | `m = 1`; adjoint | `A_h*A_g = ⟨g,h⟩I`; `L* = L_{conj m}^{h,g}`; `‖L‖ ≤ ‖m‖∞‖g‖‖h‖` | true | none |
| `localization_weyl` (§4.2) | rank-one integral + translation rule; `h = ig` | `∫m(z)T_zW(h,g)dz = m∗W(h,g)`; `W(ig,g) = iW(g,g)`; LS17 Cor. 6.4.1 gives `Fσ(m)·A(h,g)` | true | none |
| `localization_trace` (§4.3) | `∫m = 1`, `h = ig`; zero window | `tr R(u,v) = ⟨v,u⟩`, so `tr = ⟨g,h⟩∫m = i‖g‖²`; 0 | true | none |
| `berezin_localization` (§4.4) | `u = g = h`; `h = ig` | phases cancel; `∫m(w)V_g u(w−z)conj V_h u(w−z)dw = (m∗κ)(z)`; `∫κ = ⟨g,h⟩`; `i|V_g u(−·)|²` | Lean = README | none |
| `concentration_defect` (§§4.5–4.6) | null `Ω`; `δ = ½`; projection | `tr T = |Ω|`; `tr T² = ∫_Ω∫_Ω|V_g g(w−z)|²`; `D = ∫_Ω∫_{Ωᶜ}…`; count `≤ D/(δ(1−δ))`, `4D` at `½`; 0 | true | none |
| `unitGaussian`, §5.1 Check | library norm at `b = π`; completing the square | `2^{d/2}·(π/2π)^{d/2} = 1`; `|V_γγ(x,ω)| = e^{−π(‖x‖²+‖ω‖²)/2}`, `‖γ‖₀ = 2^d`; `‖f‖₂ ≤ ‖f‖₀` | true | none |
| `closed_stft_range` | L² limit + a.e. subsequence | limit `F = V_γ f` a.e. with `f` the `H`-limit | true | none |
| `window_bounds` (§5.2) | `(g′,u,h) = (γ,γ,g)` and `(g,g,γ)` in the convolution inequality; `g = 0` | `‖V_g f‖₁ ≤ ‖g‖₀‖f‖₀`; `‖g‖²‖f‖₀ ≤ ‖g‖₀‖V_g f‖₁` (Jak16 Prop. 4.10 constants); all hold at `g = 0` | true; `hg` unused | C03 |
| `integrable_stft_iff` | `f = 0` (excluded); `u = π(w)γ` | with `f = 0`, `V_g 0 = 0` for every `g ∈ H`, so the nonzero hypotheses are needed | true as stated | none |
| §5.3 Fourier invariance | `F⁻¹π(x,ω)γ` | `T_{−ω}M_xγ`, a phase times `π(−ω,x)γ` | true | none |
| §5.4 bounds and products | `f = γ`; Jak16 constants | `‖f∗h‖₀ ≤ ‖f‖₁‖h‖₀ ≤ ‖γ‖₁‖f‖₀‖h‖₀`; Jak16 Cor. 4.14 gives the sharper `‖γ‖∞⁻¹`; `2^{d/4} ≤ 2^{d/4}·2^d` | true (not sharp) | none |
| §5.5 amalgam | reduce `x` mod `ℤ^d` | `N(f₀) ≤ ∫|V_γ f(z)| N(π(z)γ) dz ≤ C_d‖f‖₀` | true | none |
| `weyl_trace`, §5.6 formula | `t = s + (x−y)` | `W(π(x,b)γ,π(y,c)γ)(q,p) = e(q·(b−c) − (x−y)·(p−n)) Φ(q−m,p−n)` = README's right side; `‖Φ‖₂ = 1`; `∫W(u,v) = ⟨v,u⟩ = tr R(u,v)` | true, constant 1 | none |
| Worked example, `h = ig` | mask `1_Ω` | `A_h = −iA_g`, `A_h* = iA_g*`, operator `iT`, trace `i|Ω|` | true | none |
| One-tactic probe | `rfl`, `simp`, `simp` with the definitions unfolded, on all 22 `sorry`'d theorems | none closes | not padding | none |

Headline theorems (from the Summary): mixed-window Moyal (`integral_inner_stft`), the unitary `K ≃ S²` (`weyl_plancherel`), trace and transition count of the localization operator (`localization_trace`, `concentration_defect`), window independence of `S₀` (`window_bounds`, `integrable_stft_iff`), trace-class Weyl operators (`weyl_trace`): all stated.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary, Scope | MetaplecticAutomorphicForms §§0.15, 0.17 | yes, on main | yes | unchanged text; the layers need the Tau Ceti declarations |
| Summary, Scope | SchattenClassesAndSchurMultipliers §2.1 | yes, on main ("The kernel of a Hilbert–Schmidt operator") | yes; §3.3 needs its realisation `TauCeti.kernelUnitary` | boundary sentence, no `*Needs:*` edge |
| Scope | PseudodifferentialOperators | yes, on main | boundary only: left Kohn–Nirenberg quantization in angular frequency, as the sentence says | not consumed |
| Scope | HeisenbergImprimitivity §§2.2–2.4; OperatorAlgebraDynamics D1.CentralTwists | yes, on main | boundary only | unchanged text |

- Source locators checked against the text: 36. AGR17 (2.2) line 557, (2.1) line 543, (2.3)–(2.4) lines 560–563, §2.3 line 599, (2.14)–(2.15) lines 687–698, (2.16) line 705, (2.18) line 740, §2.5 line 637, (3.1)–(3.2) lines 746–760, (5.1) line 960, Prop. 5.1 line 967; AGR14 Lemma 2.1, (21)–(22) lines 420–433; Fau22 Def. 3.2 line 1134, Def. 3.5 line 1353, Lemma 3.6 line 1390, Def. 7.11 line 3986, Prop. 7.12 line 3994, (8.4) line 5674, Thm 8.17 line 5716, Def. 8.18 line 5771, Lemma 8.19 line 5779, Def. 8.20 line 5796, Thm 8.22 line 5830, Def. 8.23 line 5854, Prop. 8.25 line 5958; LS17 §2.6.1 line 326, §2.6.2 line 342, §2.7 line 383, Lemma 3.2 line 432, Thm 5.1 line 801, Prop. 5.2 line 845, Cor. 6.4.1 line 1026; Jak16 Prop. 4.5 line 896, Prop. 4.10 line 991, Cor. 4.14 line 1075, Lemma 4.17 line 1135. Printed pages agree with the README in each case.
- Library declarations opened at the pin: `Lp.compMeasurePreservingₗᵢEquiv` (forward map is precomposition by its first argument), `LinearMap.schroedinger_apply`, `LinearMap.schroedingerLp_eq_polarizedSchroedingerLp`, `TauCeti.kernelUnitary`, `SchwartzMap.gaussian`, `TauCeti.norm_toLp_gaussian_sq`, `SchwartzMap.fourier_gaussian_pi`, `Lp.coeFn_fourier_translateLp`, `ContinuousLinearMap.nuclearENorm_rankOne`, `ZLattice.exists_summable_forall_norm_poisson_left_le`, `Lp.multiplicationOperator_linftyIndicator`, Mathlib `InnerProductSpace.rankOne_apply`, `InnerProductSpace.comp_rankOne`.
- Cross-roadmap citations resolved: 5 (table above); no `*Needs:*` line of a changed section cites a roadmap.
- Record: the README at the merge base has one layer, §§1.1–1.4; the head keeps the layer, its four sections, every statement and every Check; it adds Layers 2–5. No file outside the folder changes.
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 22 `sorry` warnings and nothing else. The elaborated types of all 35 declarations were compared with the README; the only definitions without the measure-theoretic instances are those whose types do not mention them (`sigma`).
- Automatic checks: all passed at this head.
- Pull request text: the description's sentences agree with the head except for the omission of C01; "Only §4.2 uses Weyl quantization" holds within Layer 4 (its `*Needs:*` is the only one there citing Layer 3).

Overlap check: read FractionalFourierTransform, SegalBargmannSpaceAndCoherentStates, QuantumHarmonicOscillator (open), HeisenbergImprimitivity, DufloMoore (main). FractionalFourierTransform defines the auto-Wigner distribution on `L²(ℝ)` in the same convention as a helper for its rotation theorem; the cross-Wigner distribution on `L²(E)` and its theory are owned here (this roadmap is on main), and that open roadmap would cite §2.2 once this merges. SegalBargmannSpaceAndCoherentStates excludes Toeplitz operators and Berezin quantization. Nothing else shared.

Source independence: changed passages only; 36 passages compared with 5 sources (AGR17, AGR14, Fau22, LS17, Jak16), none shared beyond formulas; largest share Fau22, 13 of the 36 locators checked; contents compared with Fau22 (its Chapters 3, 7, 8 against Layers 2 and 5): independent, since Layer 2 merges its §§3.3–3.4 with the symplectic transform of its Chapter 7, Layers 3–4 are not in it, and Layer 5 is ordered by the dependencies §5.1 → §5.2 → §5.3 → §5.4; Gröchenig 2001 could not be read.

Research link: Layers 4–5 state the localization-operator trace identities and the `M¹` trace-class estimate that Abreu, Gröchenig and Romero (arXiv 2017, §§2.5–2.6, Prop. 5.1; 2014/2016, Lemma 2.1) use for Weyl–Heisenberg ensembles and accumulated spectrograms; Layer 3–4 conventions match Luef–Skrettingland (2017). Rests on the README's references and the texts read.

## Not verifiable

- Gröchenig, *Foundations of Time-Frequency Analysis*, Theorem 3.2.1 and pp. 37–58: paywalled; untouched text, confirmed only through its citation at (2.3) of Abreu–Gröchenig–Romero and by computation.
- The "Implementation." names of Layer 1 are not at the pin; they were read on Tau Ceti's main branch through a web fetch of the two files, not elaborated.
- The description's statements that the roadmap topic check and `git diff --check` passed were not rerun.
- Ownership against open pull requests was checked through the search of their READMEs and Lean files at their heads.

## Source issues

- **Misprint** in AGR17 at equation (2.3), p. 14 of arXiv v3: the source says the inner product of two transforms is the signal pairing times the window pairing, both in the same order; it should be the signal pairing times the complex conjugate of the window pairing; affects nothing.
- **Error** in Fau22 at Lemma 8.19, p. 114: the source says that for any two square-integrable functions, integrability of the transform puts both in Feichtinger's algebra; it should assume both functions nonzero (with the zero signal the transform vanishes for every window); affects a stated result.

## For the human reviewers

- Not tested: Gröchenig 2001 (Chapter 3, Theorem 3.2.1) is paywalled; wording and arrangement were not compared with it. It is cited only in the untouched Layer 1.
- Licence: the README's "Scope and ownership" names three outside formalisations (ATLAS blueprint, Ambiguity-Zeros, Schwartz_Gabor_Frames); `Suggested.lean` was not compared with them. Faulhuber's text is unpublished lecture notes on arXiv (2204.01596).
- Scope: the description states that OpenAI Codex helped survey the libraries and draft the roadmap and Lean signatures; the Layer 1 "Implementation." lines point at Tau Ceti's main branch, ahead of this repository's pin.
