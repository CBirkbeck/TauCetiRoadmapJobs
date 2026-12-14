# Review of MellinTransformOnWeightedSpaces (pull request #5745 at 12e2b92)

**Verdict:** accepted

**Summary.** Accepted: every statement survived recomputation, including the four that this head strengthens (the derivative rules without boundary hypotheses, the multiplier off the line, the norm bound of 4.3, the one-sided Hilbert transform now stated in Lean), all numerical Checks agree to the digits shown, the suppliers state what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. The six small corrections and two format notes of the previous review are all repaired. There are two small corrections and one format note, none blocking. Five of the six cited books could not be read legally, so their locators remain unverified; the human reviewers have that and a licence question on the prior formalizations.

## C01 — The Lean statement of the inverse on `X²_c` does not tie `g` to `G`

In 4.2 the sentence after the bold statement (line 410) says that `g` is the preimage of `G` under the transform on `X²_c`, "stated here and not separately", and the open KontorovichLebedevTransform roadmap rests on exactly that pairing. `exists_tendsto_eLpNorm_mellinInv_truncate` asserts only that the truncated inverse integrals converge in `X²_c`; nothing in the file says that the two limits in mean are inverse to each other. The link is writable in the file's own pattern: adding the conjunct

```lean
      Tendsto (fun ρ : ℝ => eLpNorm
        (fun τ : ℝ => mellin ((Icc ρ⁻¹ ρ).indicator g) (c + τ * I) - G τ) 2 volume)
        atTop (𝓝 0)
```

to the conclusion elaborates with no further hypothesis. It would make the acceptance test cover what the consumer uses; if it is left in prose, the route could say in one clause that the adjoint of the supplier's map on `L¹ ∩ L²` is the inverse integral (Fubini against compactly supported continuous functions), since `g_T` need not lie in `X_c` (the third Check) and the first theorem of 4.2 does not identify its transform.

## C02 — The Bertrand–Bertrand–Ovarlez passage cited in 6.1 is a summation formula, not the harmonic-sum rule

The source line of 6.1 (line 590) now reads "(12.161)–(12.165), p. 12-16 (the harmonic-sum rule only)". In the authors' open text of the chapter (HAL hal-03152634, §2.2.1, equations (2.110)–(2.114), the only five-equation passage on series) what is derived is `Σ f(n) = (2πi)⁻¹ ∫ F(s) ζ(s) ds`, formally, with a warning that the interchange needs justification; the rule `mellin (Σ λ_k f(μ_k x)) s = (Σ λ_k μ_k^{−s}) mellin f s` that the next paragraph of 6.1 calls the harmonic-sum rule is not stated there. A reader who opens the locator for that rule will not find it. Would "(the formal summation formula `Σ f(n) = (2πi)⁻¹ ∫ F ζ`)" describe the passage? I could read only the HAL numbering, not the 3rd edition's.

## N01 — One `*Needs:*` line in 5.1 covers two theorems with different needs

The product-kernel theorem uses 1.1 and AsymptoticExpansions §8.1 only; 4.2–4.3, 5.2 and AnalyticNumberTheoryPartIII §7.2 are needed by the one-sided Hilbert transform alone. Splitting the line by theorem would keep an implementer of the first from waiting on Layer 4.

## Verified sound

Previous review (head b1e548b), remark by remark: C01 (multiplier off the line) repaired, third conjunct of `mellin_iterate_mellinDeriv` and the statement at lines 251–254; C02 (norm bound of 4.3) repaired, in the statement (line 440) and as the middle conjunct of `mellinConv_memLp_and_tendsto`; C03 (boundary limits of 2.1) repaired, hypotheses removed and the argument given at lines 194–199; C04 (`A_0`/`A_1` in 8.1) repaired, lines 707–708 and 727–730; C05 (docstring reason) repaired by stating `exists_tendsto_eLpNorm_mellinConv_pvKernel`; C06 (holomorphy owned on main) repaired in 1.2, in the Scope and in the supplier contracts; N01, N02 repaired; question on the Poularikas numbering partly answered (the hypothesis of the inversion theorem is now quoted; see C02); question on AsymptoticExpansions §8.6 answered (the citation is removed).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 weighted norm, bound | `e^{−x}` at `c = 1/2`, `0`; `1_(0,1]` at `1/4`; strip bound | `Γ(1/2) = 1.7724539`; `∞`; `4`; `|Γ(1+5i)| = 0.0021759 ≤ 2.7724539` | holds | none |
| 1.2 logarithm rule; holomorphy via the supplier | `e^{−x}`, `r = 1, 2`; adapter direction; non-complete `E` | `Γ'(1) = −0.5772157`; `Γ''(1) = 1.9781120`; `∫e^{−st}f(eᵗ)dt = mellin f (−s)`, sup ≤ `e^{−ct}+e^{−dt}`; both sides `0` | holds | none |
| 1.2 uniform and sectorial decay | `e^{−z}`, `α = β = π/2`; `1/(1+z)`; `1_(0,1]` | `|Γ(2+τi)|`: `0.0110948, 1.20052e−5, 5.09816e−12` vs rate `0.0108794, 1.19456e−5, 5.09180e−12`; `π/cosh 5π = 9.46887e−7`; `0.19901` | holds | none |
| 2.1 derivative rules without boundary hypotheses | `e^{−x}` `n = 1, 2`; `min(1,1/x)`; `1_(0,1]`; `n = 0`; step `k` | `Γ(3+i) = 0.96287+1.33910i`; `−Γ(2.5+0.7i) = −1.03376−0.57187i`; `−1.33333−0.66667i`; `0 ≠ −1`; `g' ∈ L¹` and `∫|g|dx/x < ∞` force both limits `0` | holds | none |
| 2.1 integral rule | `e^{−x}` at `−0.5+0.4i`; Tonelli | `−Γ(s+1)/s = 2.00814+0.04650i`; `∫_t^∞ x^{σ−1}dx = t^σ/(−σ)` | holds | none |
| 2.2 on and off the line | `e^{−x}`, `r = 1, 2`; `c′ = 1, c = 2, τ = 1`; `r = 0`; `deriv` junk values | `(−2i)Γ(1+2i) = 0.03961−0.30381i`; `−0.60762−0.07922i`; `(−1−i)Γ(2+i) = −0.30990−0.99603i` vs `−iΓ(2+i) = 0.34307−0.65297i`; binomial identity holds everywhere for `k < r`, a.e. at `k = r` | holds | none |
| 3.1 inversion a.e., uniqueness | `π/sin πs` at `x = 2`; `e^{−x}` vs `2e^{−2x}` | `1/3`; `2^{1−s} = 1` exactly at `1 + 2πik/log 2`, no accumulation | holds | none |
| 3.2 transform-side inversion | `Γ` on `c > 0`, `c = −1/2`; bound | `e^{−x}`; `e^{−2} − 1 = −0.8646647`; `|mellinInv σ F x| ≤ x^{−σ}‖F‖₁/2π` for each `σ` | holds | none |
| 4.1 Plancherel | `e^{−x}`, `c = 1/2, 1`; wrong weight | `1/2`; `1/4`; `1/4 ≠ 1/2` | holds | none |
| 4.2 limits in mean | `x^{−1/2}/(1+|log x|)`; `G = 1_[−1,1]`, `c = 0` | `‖f‖² = 2`, `‖f‖_{X_{1/2}} = ∞`; `∫|g|²dx/x = 1/π`, `2 = 2π·(1/π)`; norm of truncated inverse `(2π)^{−1/2}‖G‖₂` | holds | C01 |
| 4.3 convolution and bound | `e^{−x} ⋆ 1_(0,1]` at `c = 1/2, 1`; `(1+u)^{−3/4}` twice | `E₁(1) = 0.2193839`; `∫E₁² = 2 log 2`, `1.17741 ≤ 1.41421`; `∫xE₁² = log 2 − 1/2`, `0.43949 ≤ 0.5`; `Γ(s)/s = 0.481414−1.005094i` vs `1.421442+0.826208i`; `φ*φ ∼ u^{−1/2}` | holds | none |
| 5.1 product kernels | cosine with `1/(1+t²)`; sine with `e^{−t}`, `t/(1+t²)` | `(π/2)Γ(s)` both sides; `π/(2cos(πs/2)) = 1.583124+0.505171i`; double integral `∞` | holds | N01 |
| 5.1 one-sided Hilbert transform | `1/(1+t)`; kernel sign; bound in `τ, ε` | `p.v. = −log x/(1+x)`, `−0.2746531` at `3`; transform `π²cos/sin² = π cot · π/sin`; `(f⋆k_ε)(x) = ∫f(t)/(t−x)dt`; multiplier bounded by `4I(π)` plus an integrable remainder plus `O(ε)` | holds | none |
| 5.2 three pairs | `0.3+0.2i`; `−0.4+0.3i`; `s = 1/2` | `π cot πs = 1.353115−2.297011i`; `2.775387+3.345986i`; `−2.195734+4.400915i`; p.v. at `1/2` is `0 = π cot(π/2)` | holds | none |
| 6.1 Müntz | `e^{−x}` at `1/2`, `1/2+2i`; `1_(0,1]`; `s = 1` | `−2.5884110`; `0.0207326−0.0546533i`; `2ζ(1/2) = −2.9207090`; cellwise error `≤ x·Var f` | holds | C02 (locator wording) |
| 6.2 continued pairs | `s = −1/2`, `2`, `1` | `0.7369375`; `π²/12 = 0.8224670`; `log 2 ≠ 0`; `−1/(s−1)`, `−1/(2s)` absorb the subtracted terms | holds | none |
| 7.1 master theorem | `1/Γ(z+1)`; `1/(z+1)`; `sin πz` | `|1/Γ(1+z)| ≍ |Im z|^{x−1/2}e^{π|Im z|/2}` on `Re z = −x`, bounded for `x < 1/2`; `Γ(s)`; `2π`; `−π ≠ 0`; residue at `−k` is `φ(k)(−x)^k`; remainder `(xe^P)^{N+1/2}` | holds | none |
| 8.1 continuation with logarithms | `e^{−x}log x`; `(1+log x)e^{−x}`; mirror `m = 1`; order of equal-`Re` terms | `Γ'(−1/2) = −0.1293536`, wrong sign `7.8706464`; `−1/s² + 1/s`; `1/(2−s)²`, `100` at `1.9`; `|x^{a}log x| ≫ |x^{a′}|` when `Re a = Re a′` | holds | none |
| 8.2 asymptotics from poles, residue structure | `π/sin πs`, `c = 1/2`, `β = 5/2`; `Γ²` at `0` | `x^{5/2}/(x²(1+x))`: `0.28748, 0.09901, 0.03159`; `−log 3 − 2γ = −2.2530436` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ProbabilisticAndMetricNumberTheoryPartII §2.5 | yes | yes | holomorphy bullet under the sup-integrability hypothesis; Mellin bullet with `g(u) = f(log u)` at `−s` |
| 1.2 | ZerosOfLFunctions §1.3 | yes | yes | Check only |
| 2.1 | SpecialFunctionsAffineHeisenbergGroups §1.1 | yes | yes | `mellin_mul_deriv`, `C¹` with compact support off `0` |
| 3.1 | AnalyticNumberTheoryPartIII §7.3 | yes | yes | bounded variation and Dini forms |
| 3.2 | SpecialFunctionsGamma §3.1 | yes | yes | Check only |
| 4.2 | SpecialFunctionsAffineHeisenbergGroups §1.1 | yes | yes | unitary extension onto `L²(ℝ)` |
| 4.2 | EllipticProblemsOnNonsmoothDomains §5.2 | yes | yes | weighted identity on `C_c^∞` and its closure |
| 4.3 | AnalyticNumberTheoryPartIII §9.1 | yes | yes | `mellinConv` and its transform |
| 4.3 | AsymptoticExpansions §8.1 | yes | yes | Check only |
| 5.1 | AsymptoticExpansions §8.1 | yes | yes | absolutely convergent form |
| 5.1 | SpecialFunctionsGamma §3.2 | yes | yes | both limits and strips as quoted |
| 5.1 | SpecialFunctionsBessel §11.2 | yes | yes | Mellin transform of `J_ν` |
| 5.1 | AnalyticNumberTheoryPartIII §7.2 | yes | yes | `|∫_a^b sin(Tv)/v dv| ≤ 2I(π)` |
| 5.1 | HilbertTransformAndLittlewoodPaleyTheory §1.2 | yes | yes | remark only; a.e. convergence of the truncations for UMD targets |
| 5.2 | SpecialFunctionsGamma §§3.1–3.2 | yes | yes | |
| 5.2 | SpecialFunctionsBessel §§11.2, 11.4 | yes | yes | |
| 5.2 | SpecialFunctionsHypergeometric §6.3 | yes | yes | |
| 6.2 | SpecialFunctionsTheta §3.3 | yes | yes | `mellin_jacobiThetaThree_sub_one`, `Re s > 1` |
| 7.1 | AsymptoticExpansions §8.2 | yes | yes | simple-pole iteration; integrable lines |
| 7.1 | ZerosOfLFunctions §1.3 | yes | yes | Check only |
| 8.1 | AsymptoticExpansions §8.3 | yes | yes | no logarithms, strictly increasing exponents |
| 8.2 | AsymptoticExpansions §8.2 | yes | yes | both lines integrable there; here the far line is improper |

Dependency check output: `depcheck: 28 roadmaps, 119 edges, 0 problem(s)`.

Overlap check: read MellinBarnesIntegralsMeijerGAndFoxH, KontorovichLebedevTransform, FractionalIntegralsAndAbelIntegralEquations, FourierCosineSineAndHankelTransforms, StieltjesTransform, LaplaceTransformConditionalConvergenceAndAbscissae (where each cites this roadmap), AsymptoticExpansions §§8.1–8.3, SpecialFunctionsGamma §§3.1–3.2, AnalyticNumberTheoryPartIII §§7.2–7.3, 9.1; holomorphy on a bare strip: owner ProbabilisticAndMetricNumberTheoryPartII §2.5, cited; the unitary map on `L²(dx/x)`: owner SpecialFunctionsAffineHeisenbergGroups §1.1, cited; nothing else shared (the open companions cite §§1.1, 2.1, 3.2, 4.1–4.3, 5.1–5.2, 6.1, 8.2 and restate none; no other roadmap states Müntz's formula, the master theorem, the Mellin–Sobolev spaces or the half-line Hilbert multiplier).

Downstream use: transform-side inversion as MellinBarnesIntegralsMeijerGAndFoxH consumes it, 5 clauses: `F` holomorphic on the strip → hypothesis of 3.2; integrable on lines → Mathlib `Complex.VerticalIntegrable`; uniform decay on closed substrips → hypothesis of 3.2; independence of `c` → first conclusion; transform `F` with absolute convergence → second conclusion (`HasMellin`, `mellinInv`).

Downstream use: norm bound for `X²_c ⋆ X_c` as FractionalIntegralsAndAbelIntegralEquations consumes it, 4 clauses: `f ∈ X²_c` → `mellinL2Measure` (4.1); `g ∈ X_c` → Mathlib `MellinConvergent`; `f ⋆ g` → `TauCeti.mellinConv`; bound → 4.3, with the `F` of its hypothesis supplied by 4.2. Probe statement, which elaborated and was proved from the two stated theorems:

```lean
theorem probe_bound {f g : ℝ → ℂ} {c : ℝ} (hf₂ : MemLp f 2 (mellinL2Measure c))
    (hg : MellinConvergent g c) :
    eLpNorm (TauCeti.mellinConv f g) 2 (mellinL2Measure c) ≤
      eLpNorm f 2 (mellinL2Measure c) * mellinWeightedENorm c g := by
  obtain ⟨F, -, hF, -⟩ := exists_tendsto_eLpNorm_mellin_truncate hf₂
  exact (mellinConv_memLp_and_tendsto hf₂ hg hF).2.1
```

Downstream use: the transform on `X²_c` with its inverse as KontorovichLebedevTransform consumes it, 4 clauses: `f ∈ X²_c` → `mellinL2Measure`; transform as a limit in mean → first theorem of 4.2; agreement with `mellin` on `X_c ∩ X²_c` → its third conjunct; the inverse integral inverts it → prose of 4.2 only (C01).

Source independence: 5 passages compared with 1 source (the open HAL text of Bertrand–Bertrand–Ovarlez: Theorem 2.1.1, (2.23), the paragraph before Theorem 2.1.1, the remark after it, (2.110)–(2.114)), none shared; largest share BBMS, about 25 of about 58 locators; its text could not be read, contents compared by chapter titles only (Layers 1–3 draw on parts of Chapters 3 and 6, Layer 4 on the `p = 2` part of Chapter 7, Layers 5–8 on none): independent at that level. Paris–Kaminski, Sneddon, Oberhettinger and Brychkov–Marichev–Savischenko were not read.

Research link: Layers 1–4 are the `X_c`, `X²_c` theory of Bardaro–Butzer–Mantellini–Schmeisser (2025); Layers 6–8 the Mellin asymptotics of Paris–Kaminski (2001); open roadmaps on Mellin–Barnes integrals, fractional integrals, the Stieltjes, Hankel and Kontorovich–Lebedev transforms consume §§3.2, 4.1–4.3, 5.1–5.2. Rests on the README's sources and those roadmaps' texts.

- Source locators checked against a text: 3 (Bertrand–Bertrand–Ovarlez, HAL text: BBO line 285 Theorem 2.1.1 with the bound `K|s|⁻²`, lines 271–275 (2.23), lines 850–885 (2.110)–(2.114)); the edition numbering differs from the one cited.
- Library declarations opened at the pin: `TauCeti.mellinConv`, `TauCeti.hasMellin_mellinConv`, `TauCeti.mellinConv_comm_of_pos` (`TauCeti/Analysis/MellinTransform/Convolution.lean`); `Asymptotics.HasAsymptoticExpansion` (`TauCeti/Analysis/Asymptotics/Expansion/Basic.lean`: remainder after `N` terms is `O(φ_N)`, no scale property required); no declaration at the pin bounds `eLpNorm` of a Mellin convolution or states a cotangent multiplier.
- Cross-roadmap citations resolved on main: 22 (table above), all found and all state what is used.
- Elaboration: a copy of `Suggested.lean` elaborated with 29 `sorry` warnings and no error; of the 33 elaborated types the one flagged for a lost binder is the definition `mellinWeightedENorm`, which does not need `NormedSpace ℂ E`.
- One-tactic probe: `simp` with the definitions closes neither lemma of 1.1, nor does `exact` with the integral–lower-integral bound; no other declaration is a candidate.
- Numerical Checks recomputed: all values quoted in the table, with a Lanczos `Γ` and Euler–Maclaurin `ζ`; they agree with the README to the digits it shows.
- Automatic checks: all pass (build, dependency check, text scanners); no change outside the folder.

## Not verifiable

- Bardaro–Butzer–Mantellini–Schmeisser (all locators of 1.1–4.3, the remarks on Theorems 6.14–6.15 in 2.2 and Remark 6.7 in 1.1): the publisher's pages are paywalled; only chapter titles were read.
- Paris–Kaminski (locators of 1.1–8.2, the remarks on its hypotheses in 6.1 and 7.1): no open text.
- Sneddon §4-3, (4-7-6), (4-7-12); Oberhettinger, Introduction; Brychkov–Marichev–Savischenko, Appendix I, including the misprint the README reports in relation 8, p. 558: no legal copy found. (The identity `Γ(s)Γ(1−s)/(Γ(s+½)Γ(½−s)) = cot πs` used against it is correct.)
- Bertrand–Bertrand–Ovarlez, 3rd-edition numbering `(12.18)`, Theorem 12.1, `(12.161)–(12.165)`, pp. 12-3 and 12-16: only the authors' HAL text, with section-wise numbering, was read.
- The description's statements about a Tau Ceti declaration added after the pin and about the three prior formalizations: not at the pins, not read.

## Source issues

- none

## For the human reviewers

- Not tested: BBMS has the largest share of the locators (about 25 of 58) and its text was not readable; wording and section-level arrangement were not compared with it, only its chapter titles.
- Licence: the README's "Prior formalization" names lean-SFIT `33d8c89`, lean-DLMF `0347ccb2` and lean-codes `d8d7311` as proving many of these statements; whether `Suggested.lean` is adapted from them, and under which licence, was not checked.
- Licence: no `sources.toml` accompanies the folder; five of the six references are cited by locator without a readable text.
