# Review of SemimartingaleIntegration (pull request #6410 at be55eb2)

**Verdict:** accepted

**Summary.** Accepted: no finding. The head repairs the three small corrections of the previous review (one of them partly, see N02), and the mathematics of the fifteen sampled sections, of the five headline theorems and of the rest of the README survived recomputation on degenerate cases; `Suggested.lean` elaborates with `sorry` as its only warning, and none of its 183 sorried theorems closes with one tactic. There are three small corrections and four format notes, none blocking. Three points are left to the human reviewers: the move of the general integration theory out of StochasticCalculus, the reuse of the brownian-motion project, and Métivier's book, which carries the largest share of the locators and could not be read.

## C01 — The first counterexample after the route of §7.3 does not say where the jump times `t_k` are, and it is a counterexample only if they accumulate at a finite time

The paragraph (line 3351) reads "let `X_t = ∑_k a_k 1_{t ≥ t_k} e_k` in `ℓ²` with `∑_k |a_k| < ∞`" and concludes that `∫ V dX = ∑_k c_k a_k e_k 1_{t ≥ t_k}` "is deterministic with infinite variation, not a semimartingale". Section 7.3 never introduces `t_k`. If `t_k → ∞`, only finitely many jumps fall in each `[0, T]`, the integral has finite variation on every compact and is a semimartingale, so nothing is refuted. With the times of §7.2 (`t_k ↑ 1`) the variation on `[0, 1]` is `∑_k |c_k a_k| = ∞`, the path is still càdlàg at `1` because `∑_k c_k² a_k² < ∞`, and the example works.

The smallest change: "with the times `t_k ↑ 1` of §7.2".

## C02 — Target 3 of §3.3 bounds `X^{τ−}` by any `c` with `‖X_s‖ ≤ c` for `s < τ`; the Lean form assumes `0 ≤ c`, and the README needs it too

Line 1186: "if `X` is càdlàg, `X_⊥ = 0` and `‖X_s‖ ≤ c` for `s < τ`, then `‖X^{τ−}_t‖ ≤ c` for all `t`". On `{τ = ⊥}` there is no `s < τ`, the hypothesis is empty for every real `c`, and `X^{τ−} = X_⊥ = 0`, so the conclusion `0 ≤ c` fails for `c < 0`. The declaration `norm_stoppedProcessBefore_le` carries the hypothesis (its elaborated type has `0 ≤ c`), so the two statements differ by it. Add "`c ≥ 0`" to the sentence.

## C03 — The route of §4.7, target 2, compares a squared seminorm with an unsquared norm

Line 1907: "`controlNormSq` of `Wₙ − V` is at most `4k‖B‖²` times its `L²(ν)` norm". For `A = 1 + 4‖B‖²(⟨M⟩ + J)` one has `A_{τ_k−} ≤ k` and `dA = 4‖B‖² d(⟨M⟩ + J)` on `(⊥, τ_k)`, hence `controlNormSq P A τ_k W ≤ 4k‖B‖² ∫ ‖W‖² dν`: the bound is by the squared norm (the unsquared one fails under `W ↦ cW`, `c` large). Write "times its squared `L²(ν)` norm".

## N01 — `Suggested.lean` still imports the `Suggested` module of GeneralTheoryOfProcesses

Unchanged, and stated in the module docstring: the statements are checked against the other roadmap's prototypes, not against the pinned libraries alone. The import becomes `TauCeti.*` modules when GeneralTheoryOfProcesses is realised.

## N02 — Citations and the reference list do not match in a few places

"Rao 1969" (§6.3, target 2) has no entry under References. Dellacherie–Meyer, Bichteler (1981), Kunita–Watanabe (1967) and Stricker (1977) are listed and never cited with their year in the text; Métivier–Pellaumail is cited twice (§2.6) without a locator. Mémin (§§5.5, 7.2, 7.6) and Cherny–Shiryaev (§7.4) are still cited by author alone, which is what remains of the previous review's third correction.

## N03 — The attribution example of the provenance section no longer renders as a block

The example (lines 4601–4606) is now wrapped in double backticks that span a blank line. A code span cannot cross a paragraph break, so the backticks print literally and the inner single-backtick commit hash and file name become separate spans. An indented code block, or the fenced block it was before, shows the text to copy.

## N04 — "`N`-integrable" in the last sentence of §5.2, target 6

"For `M ∈ ℳ²` and `N`-integrable `V ∈ L²(μ_M)`, `∫ B(V, dM)` is the isometric integral" (line 2124): `N` is the `ℳ²_loc` martingale of the preceding sentences and plays no role here; "`M`-integrable" seems meant.

## Questions for the author

- §6.5 cites "Protter, Chapter III" for Stricker's theorem and adds that "the textbook statements of target 2 assume `Q` equivalent to `P`". As I remember the second edition, both results are in Chapter II (Theorems 2 and 4 of its section on stability), and Theorem II.2 is already stated for `Q ≪ P`; Jacod–Shiryaev III.3.13 also assumes only local absolute continuity. Is Chapter III meant (where semimartingales in the classical sense are identified with good integrators), and which textbook statement requires equivalence? I could not read Protter's book or He–Wang–Yan to decide.

## Verified sound

### Earlier remarks (the previous review had no finding)

- C01 (§6.7 target 1, Lean narrower than the README): repaired. `IsElementaryIntegralExtension.isGoodIntegrator` now elaborates with `[ConditionallyCompleteLinearOrderBot ι']` and no instance on `P'` or `𝓕'`; its docstring says "No topology on `ι` and no hypothesis on `P` or `𝓕`".
- C02 (§5.6 Check, locator of Émery's example): repaired: "a variant of the opening example of Émery 1980, pp. 152–153, with an independent sign in place of the second exponential time" (Emery80 lines 38–59 confirm the two-exponential example on pp. 152–153).
- C03 (citations by author alone; Lenglart): partly repaired. §4.5 target 4 now reads "(Jacod–Shiryaev I.3.30; for predictable `A`, Lenglart 1977, Théorème I)"; Layer 5 gives "Définition, p. 130 … Théorème 1, p. 131" for Chou–Meyer–Stricker; §5.1 gives "the Définition before Lemme 2" and §7.2 "Lemme 7" for Émery 1979. Mémin and Cherny–Shiryaev remain without numbers (N02).
- N01 (phrase in "From Tau Ceti"): repaired ("the orthogonality of martingale increments in the form of quadratic sums"). N02 (import): unchanged, N01 above. N03 (`P(Ω) > 0`): repaired ("On a probability space" in the Checks of §§3.1, 6.1, 6.4).
- Question on Métivier's control: answered in the text ("is not a control process in the sense of §4.1, whose inner integral runs over the open interval `(⊥, τ)`"; "with the constants of the convention of §4.1").

### Adversarial table

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.3 t2, t5, Checks | `B(v,x) = v₁x` on `ℝ²×ℝ`, `V = (0,1)1_{(0,1]}`; `τ = ⊥` | integral `0`, `‖V‖² = E(⟨M⟩_1 − ⟨M⟩_0) > 0`; `M^⊥` constant, `⟨M^⊥⟩ = 0`, `L2M = 0` | inequality only; `(V·M)^⊥ = 0` | none |
| §2.5 t1, t3, Check 3 | arbitrary stopping time `S`; `S = ⊥`; `ξ = η ∈ 𝓕_0` | `A ∩ {s < S ≤ t} ∈ 𝓕_{S−}`; `ξ = 0` on `{S = ⊥} ∈ 𝓕_⊥`; `E[M_1 ∣ 𝓕_0] = η ≠ 0` | t1 true for every stopping time | none |
| §2.6 t3, t5, t6, Checks | `u = ⊥`; first jump `τ` of `N_t − t`; `ℕ` | empty sup `0 = g_⊥`; `E sup_{t<τ} M² = Eτ² = 2 ≤ 4Eτ = 4`; `E Σ‖ΔM_k‖² = E‖M_n − M_0‖²` | hold | none |
| §3.2 t5, Check | `ℕ`, `𝓕_0` trivial, `E∣ξ∣ = ∞` | `{τ_n = 0}` null or full, so `τ_n ≥ 1` a.s. eventually; `E sup_{s ≤ τ_n} ∣X_s∣ ≥ E∣ξ∣ = ∞` | not special | none |
| §3.3 t3 | `τ = ⊥`, `c = −1`; `ℕ` | hypothesis empty, `‖X^{τ−}‖ = 0 > −1`; Lean has `0 ≤ c`; `X^{τ−} = X^{τ−1}` | README lacks `c ≥ 0` | C02 |
| §4.2 t2, t5, Check | `X_t = t`, `V = 1_{(0,1]}`, `τ = 1`; `τ = ⊥` | LHS `P(Ω)`; `C = 4`: `dC((0,1)) = 0`; `1 + t`: `2P(Ω)`; at `τ = ⊥` both sides `0` | Check true | none |
| §4.5 t2, t4, t5, Check | `η = 0, ∞`; exponential `τ`, `T = ε < log 2` | LHS `e^{−ε}`; without jump term `→ 1 − e^{−ε} < e^{−ε}`; with it `(1 − e^{−ε})(1 + 1/ε) ≥ e^{−ε}` | Check true; Lenglart Théorème I is the predictable form | none |
| §4.6 definition, t2 | `B = 0`; `E = 0`; dominating `Φ e`, `‖e‖ = 1` | zero map is an extension; limits of control-integrable processes stay predictable; ucp limits unique | consistent | none |
| §4.7 t1, route t2 | `M ∈ ℳ²`; scaling `W ↦ cW` | `E Σ‖ΔM‖² ≤ E‖M_t − M_⊥‖² ≤ 4 sup E‖M_s‖²`; `controlNormSq ≤ 4k‖B‖² ‖W‖²` scales as `c²` | t1 holds; route says "norm" | C03 |
| §5.3 definition, t7, Checks | `X = (t, −t)`, `c = (1−t)⁻¹`; `ℓ²` example | inner product `0`; coordinatewise `log(n/√2) → ∞`; `‖∫K d(Yₙ−Y_m)‖² ≤ Σ_{k>m} k⁻²`, variation `Σ k⁻¹ = ∞` | Checks true; t7 follows on bounded integrands first | none |
| §5.6 definition, t5, Check | exponential `τ`, sign `η`, `V = 1/t`, stopping time `σ` | `σ ∧ τ = s₀ ∧ τ`, `s₀ > 0`; `E∣X_{σ∧t}∣ ≥ ∫_0^{s₀∧t} u⁻¹e^{−u} du = ∞` | not a local martingale; Émery Proposition 2 (i)⇔(v) | none |
| §6.5 t1, t2 | `Q ≪ P` finite, `𝓕` complete for both | uniform absolute continuity: `P(Aₙ) → 0 ⇒ Q(Aₙ) → 0`; adapted and càdlàg for every `ω` unchanged; §6.4 t3 applies | hold; Lean = README | question (Protter) |
| §6.7 t1–t3 | `Vₙ/(n+1)`; `H = 0`; `Φ = 1` | sup norm `1/(n+1) ≤ 1 ≤ ‖Φ‖`; `I(0) = 0·I(Φ) = 0`; value at `t` has norm `≥ 1` with probability `> ε` | contradiction as claimed; Lean now general | none |
| §7.3 t2, remark | `X = Σ a_k 1_{t ≥ t_k} e_k`; `σ_k² = f/N` on `N(t)` indices | `Σ c_k² a_k² < ∞ = Σ∣c_k a_k∣`: infinite variation only if `t_k` accumulate; dual `⟨φ●X⟩ ≤ ∫ f/N`, real `∫ V² f` | true for `t_k ↑ 1` | C01 |
| §8.2 definitions, Checks | `ℕ`; `X` for `X₋`; right endpoints | `Σ(‖X_k‖² − ‖X_{k−1}‖² − 2⟪X_{k−1}, ΔX_k⟫) = Σ‖ΔX_k‖²`; with `X`: `−Σ‖ΔX_k‖²`; jump `‖δ‖²` | hold | none |
| §9.4 t1 | `f = ‖·‖²`; `ℕ`; compact path closure | `‖X‖² = ‖X_⊥‖² + 2∫⟪X₋, dX⟫ + [X]`; `∣r_f(a,b)∣ ≤ (ε/2)‖b−a‖²` near a compact set | holds | none |
| Headline: the integral (§5.3, §5.4) | `V'ₙ = c1_{c ≤ n}(1, −1)`; `ℕ` | `∫⟪V'ₙ, dX⟫_1 = 2∫_0^1 c1_{c ≤ n} dt → ∞` although `‖V'ₙ‖ ≤ ‖V‖`; on `ℕ` `Σ B(V_k, ΔX_k)` | as stated (no domination by the norm) | none |
| Headline: maximality (§7.5, §7.2) | `X = (W, −W)`, `c = t^{−1/2}`; `ℕ` | `c(1,1)`: integrand `0`; `(√2c, 0)`: `∫_0^1 2c² dt = ∞`; Émery convergence on `ℕ` = convergence in probability at each `k` | Checks true | none |
| Headline: Bichteler–Dellacherie (§6.4, §6.6 t5) | `X_t = Σ_{1/(n+1) ≤ t}(n+1)⁻¹e_n` | real integrands: `‖V●X‖² = ∫V² dA`, `A = Σ(n+1)⁻²`; dual: harmonic sums `Σ_{n<N}(n+1)⁻¹`; `φ∘X` variation `≤ ‖φ‖(Σ(n+1)⁻²)^{1/2}` | counterexample true | none |
| Headline: brackets (§8.3 t9, §8.5) | compensated Poisson; `X = (Z, 0)`, constant `v` | `[X] = N_t`, `⟨X⟩ = λt`, `[X] − ⟨X⟩ = X`; `[∫⟪v, dX⟫] = v₁²[Z] ≠ ‖v‖²[Z]`; `[Y] ≤ Var²` | hold | none |
| Headline: Itô (§§9.1–9.3) | `ℕ`; `f = x²`; `f` affine; term at `⊥` | telescoping sum gives `f(X_n)`; `r_f = 0`; `b(X_t − X_⊥)`; `ΔX_⊥ = 0` | README = Lean | none |
| §6.2 t11–t12 | constants | Markov `4ε`; `4ε + ε/2 + Σ_j ε2^{−j−1} = 5.5ε ≤ 6ε`; `2/3 − 1/12 = 7/12 > 1/2`; source Lemma 4.2 has `3ε` | hold | none |
| §6.3 t2, Check 2 | submartingale `X`, `a ∈ [−1,1]` | `U + aX^T = E[X_T∣𝓕_t] − (1−a)X_t`; at `T`: `X_T + X_T⁻ = X_T⁺ ≥ 0` | hold | none |
| §8.5 t1 | finite `D`, `ρ` first time `A∫‖V‖²dA ≥ η` | `Σ_d E sup_{t<ρ}‖ΔI‖² ≤ E[A_{ρ−}∫_{(⊥,ρ)}‖V‖²dA] ≤ ηP(Ω)`; Markov with `ε` | holds | none |

Downstream use: Itô's formula in a Hilbert space (overview; §9.3 target 1), 7 clauses: time set → GeneralTheoryOfProcesses §0.1; semimartingale → §3.1; `C²` → Mathlib `ContDiff`; `X₋` → GeneralTheoryOfProcesses §0.2; `∫ Df(X₋) dX` → §5.3 with §9.1 target 2; `∫⟨D²f(X₋), d[[X]]⟩` → §8.4 and GeneralTheoryOfProcesses §4.1; jump series → §8.1 target 4. In Lean: `IsSemimartingale.ae_itoFormula_hilbert_forall`; `#check` shows a Polish index, finite `P`, the usual conditions and `[CompleteSpace F]`, as the standing assumptions of Layer 8 say.

Downstream use: Bichteler–Dellacherie in a separable Hilbert space (overview; §6.4 target 3), 5 clauses: adapted càdlàg → Mathlib `StronglyAdapted`, `IsCadlag`; semimartingale → §3.1; dual simple integrands and elementary integral → GeneralTheoryOfProcesses §1.12; bounded in probability → §6.1; finite `P`, usual conditions, separability → instance arguments. In Lean: `isSemimartingale_iff_isGoodIntegrator_eval`.

Downstream use: the integral that StochasticCalculus cites at this head (§5.3, with §§5.4, 8.2, 9.1–9.3), 4 clauses: predictable `V` → Mathlib `IsStronglyPredictable`; integrals of truncations → §4.3, §4.7; Émery convergence → §5.1; semimartingale limit → §3.1. In Lean: `IsSemimartIntegrable`, `semimartIntegral`; `#check` shows no instance on `𝓕` or `P` in either, as the Conventions say.

- Source locators checked against the text: 14 (Lenglart77 lines 48–72: definition and Théorème I, predictable `A` only; Emery80 lines 38–59 and 91–106: example pp. 152–153, Proposition 2; CMS80 lines 115–118 and 170–177: Définition p. 130, Théorème 1 p. 131; Emery79 lines 151–155 and 391: Définition before Lemme 2, Lemme 7; Jacod80 lines 46, 177–181, 259–261: Jeulin's counterexample, Proposition 2, Théorème 7; BS lines 98, 184, 215, 252: Theorem 2.1, Lemmas 3.2, 4.1, 4.2).
- Library declarations opened at the pins: 23 Mathlib declarations of the `*Needs:*` paragraphs, all found where the README says (among them `MeasureTheory.exists_measure_symmDiff_lt_of_generateFrom_isSetSemiring` in `Mathlib/MeasureTheory/Measure/MeasuredSets.lean`, `MeasureTheory.VectorMeasure.variation_withDensity`, `LinearMap.extendOfNorm`, `MeasureTheory.Submartingale.sum_mul_sub`, `MeasureTheory.MemLp.induction_dense`, `Convexity.StdSimplex`, `ProbabilityTheory.Locally`, `IsCadlag`); 10 Tau Ceti declarations and modules, all found (`TauCeti.ElementaryIntegrand`, `TauCeti.Finance.simpleHolding`, `TauCeti.Finance.simpleGains`, `MeasureTheory.Martingale.integral_sum_sq_sub`, `MeasureTheory.Martingale.integral_sq_sum_mul_sub`, `MeasureTheory.Filtration.predictableMeasure`, the elementary-set density, the dominated local martingales, `TauCeti.HasRNP`). Neither library has a semimartingale, a predictable quadratic variation of a general martingale, the Émery topology or a good integrator; Tau Ceti's `quadraticSum` (real processes on grids in `ℝ≥0`) is a special case of `sumSqIncrement` and no duplicate.
- Cross-roadmap citations resolved: 200 items in the `*Needs:*` paragraphs of the 46 sections, all to GeneralTheoryOfProcesses at this head, all found (table below); every section of that roadmap cited in a section's body is on its `*Needs:*` line; 30 named objects of the supplier (`singleJump`, `jumpAt`, `leftStep`, `regularityTimes`, `rightContModifReal`, `doleansMeasureOfMono`, the predictable sign, the large jumps, …) found in the sections cited for them; no `*Needs:*` line refers to a later section of this roadmap; the 24 sections of this roadmap that StochasticCalculus and GeneralTheoryOfProcesses cite by number at this head all exist.
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no change outside the pull request's four folders.
- Elaboration of `Suggested.lean`: exit 0, 198 `sorry` warnings, no other message. `#check @name` on 36 declarations (the headline theorems and definitions, the sampled sections) compared with the README: one difference, C02.
- One-tactic probe (`rfl`, `trivial`, `simp`, `infer_instance`, with and without `intros`) on a copy of the file: 185 theorems, 2 proved helpers, none of the 183 sorried ones closes.
- Pull-request text read against the head: the list of contents, the supplier and the statement on the build agree with the folder; nothing to correct for this roadmap.
- Overlap check: read StochasticCalculus (main and this head), LevyItoDecomposition, BanachValuedMartingales, LevyProcesses; StochasticCalculus on main states the integral against càdlàg martingales, the brackets and the semimartingale Itô rules, and at this head cites this roadmap for them as their time-`ℝ≥0` case, so this roadmap is their single owner once the pull request merges (see the human reviewers' section); nothing shared with the others.

Source independence: 14 passages compared with 6 sources (Beiglböck–Siorpaes, Lenglart 1977, Émery 1979, Émery 1980, Chou–Meyer–Stricker, Jacod 1980), none shared; largest share Métivier 1982, 83 of about 190 citations; its text and table of contents could not be read, so the contents were compared only through the README's own locators (Layers 1, 2, 3, 4, 8, 9 cite §§8–20, 15–23, 23, 23–24, 18–27, 27; Layers 5, 6, 7 rest on other sources): not one to one, order forced by the `*Needs:*` lines of §4.2, §8.2 and §9.1.

Research link: from the README's sources: the integral on `L(X)` and its maximality are Jacod (1980), Chou–Meyer–Stricker (1980) and Mémin (1980); the Émery topology is Émery (1979); σ-martingales are Émery (1980); the Bichteler–Dellacherie proof follows Beiglböck–Siorpaes (2014); the vector criteria are Cherny–Shiryaev (2002), written for asset pricing.

### Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §1.1 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §1.1 | GeneralTheoryOfProcesses §2.1 | yes | yes | Optional sampling and maximal inequalities |
| §1.1 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §1.1 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §1.2 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §1.2 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §2.1 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §2.1 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §2.1 | GeneralTheoryOfProcesses §2.1 | yes | yes | Optional sampling and maximal inequalities |
| §2.1 | GeneralTheoryOfProcesses §2.2 | yes | yes | Martingales in spaces with the Radon–Nikodym property |
| §2.1 | GeneralTheoryOfProcesses §2.3 | yes | yes | Uniform integrability |
| §2.1 | GeneralTheoryOfProcesses §2.4 | yes | yes | Quasimartingales and càdlàg modifications |
| §2.1 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §2.2 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §2.2 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §2.2 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §2.2 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §2.2 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §2.2 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §2.2 | GeneralTheoryOfProcesses §2.7 | yes | yes | Class D and class DL |
| §2.2 | GeneralTheoryOfProcesses §3.2 | yes | yes | Doob–Meyer for class D |
| §2.2 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §2.2 | GeneralTheoryOfProcesses §3.4 | yes | yes | Class DL and local submartingales |
| §2.2 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §2.2 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §2.3 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §2.3 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §2.3 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §2.3 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §2.4 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §2.4 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §2.4 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §2.4 | GeneralTheoryOfProcesses §2.1 | yes | yes | Optional sampling and maximal inequalities |
| §2.4 | GeneralTheoryOfProcesses §2.2 | yes | yes | Martingales in spaces with the Radon–Nikodym property |
| §2.4 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §2.4 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §2.5 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §2.5 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §2.5 | GeneralTheoryOfProcesses §1.3 | yes | yes | The strict past of a random time and predictable times |
| §2.5 | GeneralTheoryOfProcesses §1.4 | yes | yes | The optional σ-algebra |
| §2.5 | GeneralTheoryOfProcesses §1.10 | yes | yes | Accessible and totally inaccessible times |
| §2.5 | GeneralTheoryOfProcesses §1.11 | yes | yes | Exhausting the jumps of a càdlàg process |
| §2.5 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §2.5 | GeneralTheoryOfProcesses §4.5 | yes | yes | Martingales at predictable times |
| §2.6 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §2.6 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §2.6 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §2.6 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §2.6 | GeneralTheoryOfProcesses §1.11 | yes | yes | Exhausting the jumps of a càdlàg process |
| §2.6 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §2.6 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §2.6 | GeneralTheoryOfProcesses §4.8 | yes | yes | Jumps of compensators |
| §3.1 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §3.1 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §3.1 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §3.1 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §3.1 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §3.1 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §3.1 | GeneralTheoryOfProcesses §4.9 | yes | yes | Decomposition of local martingales |
| §3.2 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §3.2 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §3.2 | GeneralTheoryOfProcesses §2.7 | yes | yes | Class D and class DL |
| §3.2 | GeneralTheoryOfProcesses §3.4 | yes | yes | Class DL and local submartingales |
| §3.2 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §3.2 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §3.2 | GeneralTheoryOfProcesses §4.7 | yes | yes | Compensators in Banach spaces and predictable densities |
| §3.3 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §3.3 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §3.3 | GeneralTheoryOfProcesses §4.5 | yes | yes | Martingales at predictable times |
| §4.1 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §4.1 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §4.1 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §4.1 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §4.1 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §4.1 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §4.1 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §4.1 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §4.2 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §4.2 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §4.2 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §4.2 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §4.2 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §4.2 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §4.2 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §4.3 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §4.3 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §4.3 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §4.3 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §4.4 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §4.4 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §4.4 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §4.4 | GeneralTheoryOfProcesses §1.4 | yes | yes | The optional σ-algebra |
| §4.4 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §4.4 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §4.4 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §4.4 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §4.5 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §4.5 | GeneralTheoryOfProcesses §1.3 | yes | yes | The strict past of a random time and predictable times |
| §4.5 | GeneralTheoryOfProcesses §1.5 | yes | yes | Announcing sequences |
| §4.5 | GeneralTheoryOfProcesses §1.9 | yes | yes | Foretellability of predictable times |
| §4.5 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §4.5 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §4.5 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §4.7 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §4.7 | GeneralTheoryOfProcesses §2.1 | yes | yes | Optional sampling and maximal inequalities |
| §4.7 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §4.7 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §4.7 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §5.1 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §5.1 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §5.1 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §5.2 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §5.2 | GeneralTheoryOfProcesses §2.7 | yes | yes | Class D and class DL |
| §5.2 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §5.2 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §5.2 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §5.4 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §5.4 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §5.5 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §5.5 | GeneralTheoryOfProcesses §4.8 | yes | yes | Jumps of compensators |
| §5.5 | GeneralTheoryOfProcesses §4.9 | yes | yes | Decomposition of local martingales |
| §5.6 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §5.6 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §5.6 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §5.6 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §5.6 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §5.6 | GeneralTheoryOfProcesses §4.9 | yes | yes | Decomposition of local martingales |
| §6.1 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §6.2 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §6.2 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §6.2 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §6.2 | GeneralTheoryOfProcesses §2.4 | yes | yes | Quasimartingales and càdlàg modifications |
| §6.2 | GeneralTheoryOfProcesses §3.1 | yes | yes | Komlós lemmas |
| §6.3 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §6.3 | GeneralTheoryOfProcesses §2.1 | yes | yes | Optional sampling and maximal inequalities |
| §6.3 | GeneralTheoryOfProcesses §2.4 | yes | yes | Quasimartingales and càdlàg modifications |
| §6.3 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §6.3 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §6.3 | GeneralTheoryOfProcesses §2.7 | yes | yes | Class D and class DL |
| §6.3 | GeneralTheoryOfProcesses §3.4 | yes | yes | Class DL and local submartingales |
| §6.3 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §6.3 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §6.4 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §6.6 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §7.2 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §7.2 | GeneralTheoryOfProcesses §0.4 | yes | yes | Restating Tau Ceti's processes at the general index |
| §7.2 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §7.4 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §7.4 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §7.4 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §7.4 | GeneralTheoryOfProcesses §4.7 | yes | yes | Compensators in Banach spaces and predictable densities |
| §7.6 | GeneralTheoryOfProcesses §1.7 | yes | yes | The début theorem and measurable sections |
| §7.6 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §7.6 | GeneralTheoryOfProcesses §4.7 | yes | yes | Compensators in Banach spaces and predictable densities |
| §7.6 | GeneralTheoryOfProcesses §4.9 | yes | yes | Decomposition of local martingales |
| §8.1 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §8.1 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §8.1 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §8.1 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §8.1 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §8.1 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §8.1 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §8.1 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §8.2 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §8.2 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §8.2 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §8.2 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §8.2 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §8.2 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §8.3 | GeneralTheoryOfProcesses §1.1 | yes | yes | Stopped processes and stochastic intervals |
| §8.3 | GeneralTheoryOfProcesses §1.3 | yes | yes | The strict past of a random time and predictable times |
| §8.3 | GeneralTheoryOfProcesses §1.10 | yes | yes | Accessible and totally inaccessible times |
| §8.3 | GeneralTheoryOfProcesses §1.11 | yes | yes | Exhausting the jumps of a càdlàg process |
| §8.3 | GeneralTheoryOfProcesses §2.1 | yes | yes | Optional sampling and maximal inequalities |
| §8.3 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §8.3 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §8.3 | GeneralTheoryOfProcesses §2.7 | yes | yes | Class D and class DL |
| §8.3 | GeneralTheoryOfProcesses §3.3 | yes | yes | Uniqueness and the Doléans measure of an increasing process |
| §8.3 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §8.3 | GeneralTheoryOfProcesses §4.5 | yes | yes | Martingales at predictable times |
| §8.3 | GeneralTheoryOfProcesses §4.6 | yes | yes | Compensators |
| §8.3 | GeneralTheoryOfProcesses §4.8 | yes | yes | Jumps of compensators |
| §8.4 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §8.4 | GeneralTheoryOfProcesses §0.2 | yes | yes | Left limits and jumps of paths |
| §8.4 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §8.4 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §8.4 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §8.5 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §8.5 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §8.5 | GeneralTheoryOfProcesses §1.12 | yes | yes | Simple processes and the elementary integral |
| §8.5 | GeneralTheoryOfProcesses §2.5 | yes | yes | Localization |
| §8.5 | GeneralTheoryOfProcesses §2.6 | yes | yes | Local martingales |
| §8.5 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |
| §8.5 | GeneralTheoryOfProcesses §4.2 | yes | yes | Processes of finite variation |
| §8.5 | GeneralTheoryOfProcesses §4.3 | yes | yes | The Stieltjes integral process |
| §9.1 | GeneralTheoryOfProcesses §0.1 | yes | yes | Time sets |
| §9.1 | GeneralTheoryOfProcesses §0.3 | yes | yes | Stieltjes measures without density |
| §9.1 | GeneralTheoryOfProcesses §1.2 | yes | yes | The predictable σ-algebra |
| §9.1 | GeneralTheoryOfProcesses §4.1 | yes | yes | The pathwise Stieltjes integral |

## Not verifiable

- M. Métivier, *Semimartingales* (1982): no legal open copy; its locators (§8 to 27.2), which are the only ones of the sampled §§2.3, 2.5, 2.6, 4.2, 4.7 and 8.2, were not checked.
- He–Wang–Yan (§§3.2, 4.6, 6.5 of the sample), Jacod–Shiryaev (I.3.30, III.6e), Protter (§6.5, §8.5), Métivier–Pellaumail: books with no legal open copy; their locators were not checked.
- Mémin (1980), Stricker (1977), Cherny–Shiryaev (2002): behind a paywall or not found in a legal place.

Automatic checks set aside as false positives: the report of `sorry` inside definitions and instances (in all fifteen places the data are written out and `sorry` stands only in proof fields or subtype proofs, or the instance is of a proposition such as completeness or closedness); the report of definitions that pick their datum by choice (the README states each choice, "chosen once and for all", with the uniqueness up to indistinguishability that makes it harmless); the report of names in code font that `Suggested.lean` does not declare (the Conventions say that the names of the target lists are proposed names).

## Source issues

- none

## For the human reviewers

- **Scope.** The pull request moves the general integration theory (integral against càdlàg martingales, brackets, semimartingale Itô rules) from StochasticCalculus, a roadmap on main, into this new roadmap, and makes StochasticCalculus cite it (`TauCetiRoadmap/StochasticCalculus/README.md`, 107 mentions).
- **Licence.** `Suggested.lean` takes its definitions, by its own comments, from the brownian-motion repository (github.com/RemyDegenne/brownian-motion, commit `3d15729`, Apache 2.0), including files by Etienne Marion and Yongxi Lin; the README's provenance section tells implementers which files to copy.
- **Not tested.** Métivier's *Semimartingales* (1982) has the largest share of the locators (83) and could not be read: neither the wording nor the arrangement was compared with it.
