# Review of SemilinearWaveEquations (pull request #3309 at 4206b35)

**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: the persistence-of-regularity target of §2.4 is stated for every power, while the roadmap's own sources and routes give it only for `p ≤ p*`. The four findings and six small corrections of the earlier review are all repaired, and every computation, Check and Lean statement I recomputed agrees. There is one format note and there are two questions; most of the cited books and journals still cannot be read legally, which the humans are told about.

## R01 (P2) — The persistence-of-regularity target of §2.4 has no restriction on the power, and for `p > p*` nothing in the roadmap or its sources proves it

In §2.4, the bullet "Classical and energy solutions" (lines 381–384) asks to prove that "a solution of §1.1 with smooth data and a smooth power is smooth on its interval". Layer 2 assumes only `d ≥ 2`, `m ≥ 0`, `μ ∈ ℝ`, and the definition of §1.1 allows every `p > 1`, so the target includes the supercritical odd powers: `d = 3`, `p = 7`; `d = 4`, `p = 5`; `d ≥ 5`, `p = 3`. An implementer is asked for a statement that is not known there.

The citation given for it, a few lines below, is "Remark 6.1 (ii), p. 69, for persistence of regularity when `p ≤ p*` and `d ≤ 9`". The route needs the solution of §1.1 to coincide with the classical one, and the uniqueness of §2.1–§2.2 is for `p ≤ p*` only: in `d = 3`, `p = 7` the space-time clause gives `u ∈ L⁸_{t,x}`, while the difference argument of §3.2 needs `|u|^{p−1} = u⁶ ∈ L²_{t,x}` on cones, that is `u ∈ L¹²_{t,x}`. The two consumers, §3.3 and §5.2, use the target only for `p ≤ p*`.

The smallest change: add the range to the bullet, "for `p ≤ p*` (any `p` when `d = 2`), a solution of §1.1 with smooth data and a smooth power is smooth on its interval". The first half of the bullet (a compactly supported `C²` solution is a solution of §1.1) holds for every `p` and needs no change.

## N01 — The Tau Ceti contract gives line numbers at a revision that is not the pin

"From Tau Ceti" (lines 1250–1276) lists declarations with file lines at revision `34bc930`, which the pinned Tau Ceti does not contain; the names exist there (I opened `TauCeti/Analysis/PDE/Wave/Propagator.lean` at that revision), but the line numbers go stale with the next change to those files. The names and files alone would stay true longer.

## Questions for the author

- §3.3, Check on the focusing equation (lines 525–526): "Tao, Exercise 3.9, p. 128, titled for the focusing equation; its text says "defocusing"". In the author's preprint of chapters 1–3, the only legal copy I could read, both the title and the text of Exercise 3.9 say "focusing". Does the printed book differ? If not, the parenthesis should go.
- §7.2 (line 1002) gives Kato's second alternative as `∫ ∂_t u(0) = 0` and `∫ u(0) ≠ 0`. John, p. 241, describes Kato's hypothesis as both integrals nonnegative and not both zero, which excludes `∫ u(0) < 0`. The statement is true as written (with `w = ∫u`, `w″ ≥ ∫|u|^q > 0` near `t = 0` as soon as `u(0) ≢ 0`, so `w′ > 0` afterwards), so the question is only whether it is Kato's: his paper could not be read.

## Earlier findings

- R01 (scattering limit an arbitrary function): repaired. Both statements now read `∃ φ : Lp ℂ 2 (volume : Measure E), Tendsto (fun t ↦ ∫⁻ ξ, ‖waveProfile s t (u t) (v t) ξ - (φ : E → ℂ) ξ‖ₑ ^ 2) …`.
- R02 (non-concentration at `t₀ ≤ 0`): repaired, `(ht₀ : 0 < t₀)` is in the signature.
- R03 (Lorentz invariance for solutions on `t ≥ 0`): repaired. §1.3 now takes `u` "`C²` on an open set `Ω ⊆ ℝ × E`" solving the equation there, with the counterexample `min(t, 0)⁴` as a Check; I recomputed `Pu_v = 12s²`.
- R04 (Moser estimate owned twice): repaired. §2.4 cites "the product and composition estimates of CompressibleEulerEquations §4.3", and the scope and the contracts name that section.
- C01–C06, N01–N03: all applied. The cut-off contract sentences are restored; Morawetz is no longer "he"; the Morawetz constant is `2E` with a Check that it is attained by the boundary terms (I recomputed `E = 4π∫|f′|²` and `2π∫|u(t,0)|² = 8π∫|f′|²`); §8.1 states the kernel bound as a target; the scope names RelativisticQuantumFieldTheory §1.2; the description names LorentzianGeometry as on main and lists PDE §1.6.
- The three earlier questions are answered in the text: §3.2 is now for every `μ ∈ ℝ`; §8.1 explains the integer orders for even `d` (`ν` the smallest integer `≥ d/2`); §2.4 assumes `k ≥ 2`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 `IsNLWSolution`, `gradientNormSq` | Gaussian; `d = 3` pair `(8, 8)`; `T ≤ 0`; pairing sign | both sides `∫4π²\|x\|²e^{−2π\|x\|²}`; `s = 1`, `1/4 ≤ 1/2`; clauses vacuous; `⟨φ, Δu⟩ = ⟨Δφ, u⟩` | sound; GV 1985 Lemma 2.1 (3), GV 1989 Cor. 2.1 read | none |
| §1.2 local energy, finite speed | mantle flux; `d = 1` transport | `e − Re(ū_t u_r) = ½\|∇u − ωu_t\|²` plus angular part; reaches `x = 0` at `t = 1` | sound; Tao Prop. 3.3 read, either sign | none |
| §1.3 scaling, Lorentz, profiles | `u_λ`; `u = tx₁`; `min(t,0)⁴`; free wave | exponent `2(1 − s_c)`; boost has `P = 0`, Galilean `−2v`; `12s² + m²s⁴ + \|s\|^{4p}`; `e^{−iθ}(2π\|ξ\|f̂ + iĝ)` | sound; Tao (3.12)–(3.14), Ex. 2.6 read | none |
| §2.1 subcritical | `d = 3, p = 4`; `d = 7, p = 1.79`; `d ≤ 6` | `1/q = 1/8`, `T^{1/2}`; `1/q = 0.545`; `(d−3)p ≤ d` for all `p < p*` iff `d ≤ 6` | sound; GV 1985 Prop. 3.1, GV 1989 Props 2.2–2.3, Tao Ex. 3.22 read | none |
| §2.2 critical | `(p*, 2p*)`; `d = 3` `L⁴L¹²`; dual exponent | `s = 1`, `(d+3)(d−2) ≤ (d−1)(d+2)`; `1/3 ≤ 1/2`; `(d+1)/(2q) = d/4 > (d−1)/4` | sound; sources not read | none |
| §2.3 Lindblad–Sogge | `d = 3`; conformal power; `s_l` at `κ₀` | `κ₀ = 2`; `s_c = s_l = 1/2`; `s_l(κ₀) = (d−3)/(2(d−1))`, negative at `d = 2` | consistent; source not read | none |
| §2.4 persistence of regularity | `d = 3, p = 7` | needs `u ∈ L¹²_{t,x}`, class gives `L⁸` | unsupported above `p*` | R01 |
| §3.1 energy conservation | `d = 2` any `p`; `μ < 0` | no space-time clause, GV 1985 uniqueness applies; local theory of §2.1 | sound; GV 1985 (3.53), GV 1989 (3.10) read | none |
| §3.2 finite speed, energy class | Hölder exponents; `R < 0` | `1/q′ − 1/q = 2/(d+1)`; `(p*−1)(d+1)/2 = 2(d+1)/(d−2)`; empty ball | sound; source not read | none |
| §3.3 global, subcritical | ODE; Jörgens translation | `c^{p−1} = 2(p+1)/(p−1)²`; `(q−1)/(q+1) < 2/3` iff `q < 5`; `C³` iff `q ∈ {1, 3}` or `q ≥ 5` | sound; GV 1985 Prop. 3.2, Jörgens Satz 2 read | none |
| §3.4 small critical data | range; Lean limit | `d² + d − 2 ≥ d² + d − 6`; `φ ∈ L²`, profile in `L²` since `∇u ∈ L²` | sound; sources not read | none |
| §4.1 Morawetz | identity in `d = 3`; radial free wave; scaling | boundary terms each `≤ E`; `2π∫u(t,0)² = 2E`; both sides `λ^{(5−p)/(p−1)}` | sound, constant `2E` right | none |
| §5.1 non-concentration | focusing ODE; mass term; rescaling | `c^{4/(d−2)} = d(d−2)/4`, integral `c^{2*}ω_d`; bulk `−m²u²`, `O((t₀−s)²)` after division | sound; Struwe Lemma 2.2 read | none |
| §5.2 global regularity | `d = 3, 4, 5`; Sogge (1.5) | `p* = 5, 3`; `\|u\|^{4/3}u` is `C²`, not `C³`; `u⁶/3 − m²u²` | sound; Struwe Thm 1.1 read | none |
| §5.3 energy-space GWP | Kapitanski (16); pair `(r, r)` | `(2/d)\|z\|^{2*}`; `s = 1`, `(d−2)/4 ≤ (d−1)/4` | sound; source not read | none |
| §5.4 scattering | pair `(4, 4)` | `s = 1/2`, `1/4 + 1/4 = 1/2` | sound; Bahouri–Shatah Lemma 2.1, Thm 3.1 read | none |
| §6.1 vector fields | `t²`, `\|x\|²`, `tx₁`; count | `4 = 2·2`; `−4d = 2(−2d)`; `P(t² + x₁²) = 0`; `(d+1)(d+2)/2 + 1 = 11` | sound; sources not read | none |
| §6.2 Klainerman–Sobolev | `d = 3` | `⌊5/2⌋ = 2` fields | consistent; Tao Ex. 3.48 read (weaker weight, no `S`) | none |
| §6.3–§6.4 small data, null forms | threshold; one unknown; Nirenberg | `∫(1+τ)^{−(d−1)/2}` finite iff `d ≥ 4`; `b = 0`, `C = −aI`; `Pv = e^{−u}(−Pu + u_t² − \|∇u\|²)` | sound; sources not read | none |
| §7.1 John | Strauss root; Hölder order | `p² − 2p − 1 = 0`; `min(p−2, 1) > √2 − 1` iff `p > 1 + √2` | sound; John Thm I, Cor. II, Thm II, Cor. III read | none |
| §7.2 Kato | exponent; endpoint; second alternative | `d(q−1) ≤ 1 + q` iff `q ≤ (d+1)/(d−1)`; Strauss polynomial `−2`; `w′ > 0` after `t = 0` | sound; Kato not read | question |
| §8.1 Klein–Gordon decay | kernel bound at `N ≤ −(d+2)/2`; even `d`; `d = 1` | `(\|t\|+\|x\|)^{N+1+κ} = (\|t\|+\|x\|)^{−d/2}`; orders `(d+2)/2`, `d/2`; orders `2`, `1` | consistent with stationary phase `t^{N+1}ρ^κ`; source not read | none |
| §8.2 quadratic Klein–Gordon | resonance; integrability | `1 + 2(⟨ξ⟩⟨η⟩ − ξ·η) ≥ 1`; `∫(1+t)^{−3/2} = 2` | sound; sources not read | none |

- Source locators checked against the text: 38 (Tao's preprint, chapters 1–3: 12, pages offset by 14; Ginibre–Velo 1989: 6; Ginibre–Velo 1985: 6; John 1979: 6; Jörgens 1961: 3; Bahouri–Shatah: 3; Struwe 1988: 2), all at the stated pages.
- Library declarations opened at the pinned Mathlib: 13, each at the file and line the README gives.
- Cross-roadmap citations resolved: PDE §1.3, §1.4, §1.6, §7.2, §8.3 (it covers `q = 2` and dual-admissible forcing); SymmetricHyperbolicSystems §2.2; IncompressibleFluids §3.1; CompressibleEulerEquations §4.3; RelativisticQuantumFieldTheory §1.1–§1.2 (main); DispersiveHarmonicAnalysis §1.1, §1.2, §4.1, §4.3, Layer 5 (open head).
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Elaboration of `Suggested.lean`: `sorry` warnings only; 18 theorems, 15 definitions with real bodies, no `set_option`. All automatic checks passed.
- Elaborated signatures compared with the README for all 33 declarations: the seven dropped section binders are on definitions that do not use them; no statement differs from its README form.
- Padding: decided by reading; no theorem restates a definition or follows from one library lemma. The 18 headline theorems of the README are all stated; §2.3 is named in the docstring as README-only.
- Overlap check: read NonlinearSchrodingerEquations, DispersiveHarmonicAnalysis, PDE, CompressibleEulerEquations, SymmetricHyperbolicSystems, IncompressibleFluids; nothing shared (the composition estimate is now cited from CompressibleEulerEquations §4.3; vector fields, the null condition, Kirchhoff's formula for waves and Klein–Gordon decay occur in no other roadmap).

Source independence: 13 passages compared with 7 sources (Tao2006, GinibreVelo1985, GinibreVelo1989, John1979, Jorgens1961, BahouriShatah1998, Struwe1988), none shared; largest share Sogge's *Lectures*, 26 of 136 locators of the reference list, then Tao2006 with 21; contents compared with Sogge by the chapters the README cites (I basics, II vector fields, III Strauss, IV low regularity, V critical): the layers take them in the order I, IV, V, II, III with other material between: independent. Sogge's text and table of contents could not be read.

Research link: Layers 2–5 state the energy-space and energy-critical theory of Ginibre–Velo (1985, 1989), Kapitanski (1994), Shatah–Struwe (1993, 1994), Grillakis (1990) and Bahouri–Shatah (1998); Layers 6–8 the small-data theory of Klainerman (1985), Christodoulou (1986), John (1979), Kato (1980). "Downstream consumers" names Kenig–Merle and wave maps. Rests on the README and seven sources read.

## Not verifiable

- Tao, chapter 5 (Proposition 5.1, Theorem 5.2, Propositions 5.3–5.9, Exercises 5.2, 5.7, footnote 6): the author's preprint holds chapters 1–3 only.
- Sogge, *Lectures on Non-Linear Wave Equations*; Shatah–Struwe, *Geometric Wave Equations*; Hörmander, *Lectures on Nonlinear Hyperbolic Differential Equations*: no legal copy found.
- Ginibre–Soffer–Velo 1992, Lindblad–Sogge 1995, Ginibre–Velo 1995 (Elsevier), Kapitanski 1994 (publisher page refused), Kato 1980, Klainerman 1985 (both) and 1987, Christodoulou 1986, Shatah 1985 (Wiley), Shatah–Struwe 1993 and 1994, Grillakis 1990 and 1992, Morawetz 1968: paywalled or not found.
- So, of the sample, §2.2, §2.3, §3.2, §3.4, §5.3, §6.1, §8.1 and §8.2 were checked by computation only, §6.2 against Tao's Exercise 3.48 only, and §7.2 against John's description of Kato's theorem only.
- Ginibre–Velo 1985, John 1979 and Jörgens 1961 were read as open scans of the Göttingen digitisation centre (OCR); the roadmap's manifest can certify them from there.
- The Tau Ceti declarations at revision `34bc930`: one file was opened at that revision and has the two propagators; the others and all line numbers were not checked.
- Ownership against the open pull requests was checked through the search over all open heads, not by reading each folder.

## Source issues

- none

## For the human reviewers

- Not tested: Sogge's *Lectures* has the largest share of locators (26 of 136 in the reference list) and could not be read; wording and arrangement were not compared with it, nor with Hörmander's book (16) or Tao's chapter 5.
- Licence: the contract "From Tau Ceti" (`README.md` lines 1250–1276) lists declarations at a Tau Ceti revision newer than the pin; only the existence of two of them was confirmed.
