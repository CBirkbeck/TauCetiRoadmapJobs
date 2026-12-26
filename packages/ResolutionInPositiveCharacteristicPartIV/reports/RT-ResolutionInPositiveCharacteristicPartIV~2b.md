<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45688#issuecomment-8083541897 -->
Red team round 2 pass b (claude) of c6d22a0

Verdict: accepted

**Source independence:** 11 passages compared with 1 source (the module texts and docstrings of OAI26lib in FR/NormedLift.lean, NA/ContractiveRadius.lean, NA/BoundedSeries/Perturbation.lean, NA/Saturation/Diagonal.lean, NA/NormedSpace/Basis.lean, AR/DefectField.lean, AR/CartierFrame.lean, AR/FrameAction.lean and AR/MonomialGrid.lean, beside 3.5, 3.6, 5.1, 6.3, 7.1, 8.2, 8.3, the contract entry and the unit for PadicFunctionalAnalysis §1.5, and the docstrings of `FrameAction`, `DiagonalDatum` and `DefectField`), none shared beyond a run of five words that the mathematics forces (the docstring of `FrameAction`); largest share OAI26lib, the only source, 33 of 33 locator blocks; contents compared with the folders of OAI26lib: independent (Layers 3 and 4 each draw on two folders, and the folder of arcs is divided among Layers 5, 7, 8 and 9).

**Research link:** 9.2 is the potent-arc statement from which the Lean development of the OpenAI Math Release (OpenAI, 2026) derives the Abhyankar property of log valuations behind its log resolution in positive characteristic; 7.2 ties its hypothesis to inseparable defect (DefectOfValuedFields §2.5, after Kuhlmann 2010 and Delon 1981). Rests on the README and the OAI26lib files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: every headline and central notion is a declaration of github.com/openai/math (unrefereed; 9 files opened this round). Field: mathematics, valued fields of characteristic `p`. Fit: the carriers are Tau Ceti's unitriangular group, bounded series and p-bases.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and four format notes, none blocking. Every finding
and remark of round 1 that the repair applied is repaired at this head, and no repair introduced an
error. The README (2004 lines), `Suggested.lean` (456 lines), the supplier addition and the filed
text were read whole; every statement was recomputed on instances (tables below); every supplier
section cited on a `*Needs:*` line was opened on main or at the head of its open pull request; the
declarations of OAI26lib behind 3.5, 3.6, 6.3, 7.1, 8.3 and the supplier addition were opened in
the texts the operator holds.

## Round 1, finding by finding

| round 1 item | state at this head | witness |
|---|---|---|
| pass b F01, pass a C01: 3.5(c), (e) lack `r ≥ 0` | repaired | 3.5(c): "where `r ≥ 0` and `a²r < 1`" (line 573); 3.5(e): "`r ≥ 0`, `a²r < 1`" (lines 584–585); new last Check of 3.5, "`r ≥ 0` is needed in (c) and (e)" (line 623). Recomputed: `E` perfect, empty p-basis, `a = 1`, `r = −1` is now outside the statement; `r = 0` gives `g = f`, `dist = 0 ≤ 0`. The source has `hr₀ : 0 ≤ r` (OAI26lib, FR/NormedLift.lean, `IsPBasis.exists_contractive_perturbation`) and `hd₀ : 0 ≤ d` (NA/BoundedSeries/Perturbation.lean, `exists_tate_perturbation`). |
| pass a C02, pass b C01: Gauss norm pointed at §0.1 | repaired | 2.1: "the Gauss norm of RestrictedPowerSeries §1.1" (line 285); §1.1 on main: a normed ring "whose norm is the Gauss norm". |
| pass a C03: contract for DefectOfValuedFields §1.1 | repaired | "the fundamental inequality `Σ e·f ≤ [L : K]` over the prolongations; 7.2 uses its term for the one prolongation given by the norm" (lines 1923–1924); §1.1 on main states exactly the sum over the prolongations. |
| pass a C04: 7.3 vacuous under 9.1 | repaired | Summary (lines 41–43), 7.3 (lines 1447–1448) and the docstring of `DefectField.exists_strict_bound_of_frobenius_twist` each say the bound is vacuous once 9.1 holds and is proved without it. The binders of the theorem are those `EmptinessOfDefectFields` quantifies over, so the sentence is true as typed. |
| pass a N01: "the collection" | repaired | no occurrence of "collection" in the README, the Lean file or the unit. |
| pass a N02, pass b N01: other adders of PadicFunctionalAnalysis §1.5 | settled as not actionable; the reason holds | Layer 1 on main still ends with `### 1.4 Finite Banach modules`; see N01 below. |
| pass a N03: `*Needs:*` of 8.2 cites the addition by its layer | disputed in the repair; the reason holds | the section check at this head reports 0 findings with the layer form; the Conventions say why. |
| pass b C02: comparison sections missing from three `*Needs:*` lines | repaired | 3.2 (line 466), 5.5 (line 1068), 8.1 (line 1550) list them, marked "(comparison)"; 5.3 gains AdditivePolynomialsAndWoundUnipotentGroups §3.6 (line 991); 4.3 no longer lists 4.2 (line 802). The Dependencies paragraphs of Layers 3, 4, 5 and 8 agree with the lines. |
| pass b C03: contract for ProfiniteCohomologyPartII | repaired | "the factorisation of `U_(n+1)(R)` into elementary matrices and the adjacent quotient" (lines 1941–1943), which is what §§1.1 and 1.3 on main state. |
| pass b C04: 6.4 statable | repaired | `exists_isMetricUltrapower_diagonalStable` in the Lean file; 6.4 (line 1294), the Conventions (lines 149–151) and the module docstring name it. As typed: `F : Type u` complete, nontrivially normed, ultrametric; `Z : Type u`; `φ : F ≃+* E` with `Isometry φ`; the README's 6.4. |
| pass b N02: "defect field" beside DefectOfValuedFields §7.1 | repaired | 7.1, lines 1344–1346. §7.1 on main is "Independent defect fields". |
| pass b N03: calendar date in the References | repaired | References: "commit 25d68c0" (line 1992); the date is in the manifest's version note. |

## C01 — The Examples of Layer 9 call the two named statements "open in this roadmap", three paragraphs after saying they are proved

A reader of the layer's last lines takes 9.1 and 9.2 for open problems. In the Examples of Layer 9
(line 1759): "for `n ≥ 1` they are open in this roadmap". The statuses of 9.1 and 9.2 (lines 1723
and 1753) say each is "a named statement, proved in OAI26lib", and the layer's opening says what is
meant: the roadmap states them and never asserts them. Write "for `n ≥ 1` this roadmap states them
without asserting them".

## C02 — `IsAdditivePolynomial` is here the predicate that the roadmap on main calls `IsPPolynomial`, and that roadmap gives `IsAdditivePolynomial` to another predicate

An implementer who formalises both roadmaps gets two predicates of one name with different
definitions. `TauCetiRoadmap/AdditivePolynomialsAndWoundUnipotentGroups/Suggested.lean` declares
`IsAdditivePolynomial f` as the identity `f(x + y) = f(x) + f(y)` and `IsPPolynomial p f` as the
condition on exponents, with a theorem that the two agree when `p = 0` in the ring. Here
`IsAdditivePolynomial p P` (4.1) is the condition on exponents, as its docstring says. The namespaces
differ and over the fields of characteristic `p` of Layer 4 the two notions agree, so no statement
is affected. The author would consider the name `IsPPolynomial` for the predicate, the README
already saying "a p-polynomial" in 4.1; the word "additive" in the prose can stay.

## N01 — PadicFunctionalAnalysis §1.5 has other adders

Two open pull requests (of ArithmeticTensorProductFormulaPartIII and
ActivationOfProjectedProductsPartIII) and their board packages each add a section with the id 1.5 to
Layer 1 of PadicFunctionalAnalysis: the second to merge renumbers its addition and its citations.

## N02 — In *Scope and ownership*, "MetricUltraproductsOfNormedRings Layer 3 and §§5.3, 5.4, 6.4 and 6.5" (line 1819) leaves the section list without the roadmap's name

This roadmap has sections 5.3, 5.4 and 6.4 of its own. The line is not a `*Needs:*` line and the
edges are carried by the `*Needs:*` lines of 6.2 and 6.3, so nothing is lost; writing
"MetricUltraproductsOfNormedRings Layer 3 and MetricUltraproductsOfNormedRings §§5.3, 5.4, 6.4 and
6.5" keeps a reader, and a tool, from reading the numbers as this roadmap's.

## N03 — 6.2(c) speaks of the distortion of a family of `E` with no characteristic on `E`

3.1 defines distortion under the standing hypothesis of Layer 3 (characteristic `p`); 6.2 takes any
normed fields and adds "of characteristic `p`" only in (d). The inequality makes sense for the
fixed prime in any normed field, as `HasDistortionLE` shows; one clause in 6.2(c) saying so, or the
hypothesis, would close the gap.

## N04 — The unit added to PadicFunctionalAnalysis carries its Checks inside the unit

§§1.3 and 1.4 of that layer have none; the layer's Checks stand under its `### Examples`. The two
Checks are true (recomputed below); where they go is the port's choice.

## Verified sound

Counts: 30 declarations of `Suggested.lean` read (8 theorems, 1 instance, 15 definitions, 6
structures), each beside its elaborated type as the worker recorded it; 33 numbered sections of the
README read, with the Conventions, the Scope and the contracts; 33 locator blocks into OAI26lib,
of which the declarations of 9 files were opened in the operator's texts (FR/NormedLift.lean,
NA/ContractiveRadius.lean, NA/BoundedSeries/Perturbation.lean, NA/Saturation/Diagonal.lean,
NA/NormedSpace/Basis.lean, AR/DefectField.lean, AR/CartierFrame.lean, AR/FrameAction.lean,
AR/MonomialGrid.lean), every name looked up being present with the hypotheses the README gives; 72
Checks of the README and the 2 of the addition read, 68 recomputed (the 6 others are listed under
*Not verifiable*); 37 distinct supplier sections opened; 27 pinned declarations opened at the pins.

**The adversarial pass, README targets.**

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, `‖1‖ ≤ 1` | nonzero normed ring; zero ring | `‖1‖ ≤ ‖1‖²` and `‖1‖ > 0` give `‖1‖ ≥ 1`; in `0`, `‖1‖ = 0` | as stated | none |
| 1.1 | `U_3`: `e₀₁(a)e₁₂(b)`, `e₁₂(b)e₀₁(a)`; `U_0`, `U_1`, `U_2` | corners `ab` and `0`; trivial, trivial, `(R, +)` | Checks true | none |
| 1.2 frame norm, `frameNorm` | `ℚ_p`, `g₀₁ = p⁻¹`, `g₁₂ = 1`, `g₀₂ = p⁻³`; `e₀₁(p⁻¹)e₁₂(p⁻¹)`; `ℝ`, `e₀₁(1)²`; `n ≤ 1`; ratio clause | `max(1, p, 1, p^(3/2)) = p^(3/2)`; corner `p⁻²`, norm `max(p, p, p) = p`; `‖e₀₁(2)‖ = 2 > 1`; empty supremum `0`, `max 1 0 = 1`; `x/z = (x/y)(y/z)` and `y/z = (y/x)(x/z)` give both inequalities | (a)–(d) and Checks true; the exponent `1/(j − i)` has `j − i ≥ 1` on the subtype `i < j` | none |
| 1.3 | `ℚ_p`: `e₀₁(p⁻¹)`, `e₀₁(1 − p⁻¹)`; `e₀₁(p)`, `e₀₁(1)` | reductions `1`, `1`, product reduces to `e₀₁(1)`; `1` and `e₀₁(1)` | Checks true | none |
| 2.1 | `Σ T^m`; `‖a_m‖ = 1 − 1/(m + 2)`; `C(p⁻¹)C(p)` | norm `1`, coefficients do not tend to `0`; `sup = 1`, every residue `0`; product `1`, zero-extended reductions multiply to `0` | Checks true | round 1 repair holds |
| 2.2 | `f ↦ f(t + tT)` on `𝔽_p((t))`; `f ↦ f(s + T, t)` on `𝔽_p(s)((t))` | coefficient of `T^m` at `t^i` is `binom(i, m)t^i`, norm `≤ ‖t‖^i`; `‖σ(t) − t‖ = ‖t‖`, distance `1`, reduction trivial; `1/s ↦ Σ (−1)^m s^(−m−1) T^m`, coefficients of norm `1`, `red σ(s) = s + T` | Checks true | none |
| 3.1 `HasDistortionLE` | empty family; `(0)`; `(t)`, `(1 + t)` in `𝔽_p((t))`, `p = 2` included; trivial norm; `b < 1` | `‖c^p‖ ≤ a‖c^p‖`, least `a = 1`; p-sums `c_0^p`, distortion `1`, not p-independent; cosets `2^(−e)·2^(pℤ)` distinct; `1 − (1 + t) = −t`, `1 ≤ a/2`; nonzero p-sums of norm `1`; no family has distortion `< 1` | (a)–(d) and Checks true | none |
| 3.2 | `𝔽_p((t))`; Hahn field `𝔽_p(s)((t^ℝ))`; step 3; infinite residue p-rank | ranks `1` and `0`; `1` and `1`; `y − Σ (c_e/t)^p u^e` has norm `< ‖t‖^(−p) = ‖y‖`; (a) gives families of every length | true | none |
| 3.3, `exists_isPBasis_hasDistortionLE_append` | `m = n`; `m > n`; `F = 𝔽_p(s)` trivially normed, `S = F`; `𝔽_p(t, s)`; `(t + t²)` | `Fin 0` extension, `b < a`; `hx` impossible; every p-basis has distortion `1`; bound passes to `𝔽_p((t))`, p-rank `1`, contradiction; `‖t + t²‖ = 1/2`, same cosets | true; agrees with the source's statement | none |
| 3.4 | step 1 with `‖a‖ = ‖b‖`; orthonormal `b` with a residue relation; `n = 0` | `ca`, `cb` of norm `1`; `‖Σ c_e^p b^e‖ < 1` against a term of norm `1`; empty basis | true | none |
| 3.5(a), (b) | `δ ≤ a·max(δ^p, r)`, `aδ < 1`, `δ ≤ 1`; telescoping of `g(x^e) − f(x^e)` | `aδ^p = δ·(aδ^(p−1)) < δ` unless `δ = 0`; each term `≤ r‖x^e‖` | true | none |
| 3.5(c), (e) | `E` perfect, `r = −1`; `r = 0`; `E = A = 𝔽_p((t))`, `Y = 0`, `r = 1`; `Y = t + t²`, `r = 1/2` | excluded by `r ≥ 0`; `g = f`; `a²r = 1`, no ring map kills `t`; `g : t ↦ t + t²`, `dist = 1/2 = a·r` | true as repaired; source hypotheses equal | none |
| 3.5(d) | `Y = t + tT`; `Y = t + T`; uniqueness | the motion of 2.2, contractive; `t⁻¹ ↦ Σ (−1)^m t^(−1−m) T^m`, norms `2^(m+1)`; coefficient `k` of `g(c)^p` is that of degree `k/p` | true | none |
| 3.6 | `σ(y) = y + T`; constant map; `r = 0`; `F` perfect | `r ≤ ‖y‖`; contractive at every radius; `0⁰ = 1` gives `‖y‖ ≤ ‖y‖`; `σ` is constant, (b) vacuous | true; the source gives `IsGreatest` at `‖c‖ < r` and the same last clause | none |
| 4.1 | `(X^p, −X^p)`, `x = (X, X)`; `(X^p, aX^p)` over `k(a^(1/p))`, `p` odd and `p = 2`; empty family; route step 3 | zero `(1, 1)`, sum `0`; `a + a(−1)^p = 0`, `2a = 0`; only tuple `0`; `y_i = ℓ_(r − d_i)(x_i)`, `y_t = ℓ(x_t) ≠ 0` | (a), (b) and Checks true | none |
| 4.2 | `𝔽_p`, `x^p y − xy^p` on lines and on `(T, T²)`; `P = (X^p − X)`, `F = 1`; path `x_s ↦ T^((D+1)^s)` | `T^(p+1)(a^p b − ab^p) = 0`; `T^(p+2) − T^(2p+1) ≠ 0`; `1 − 1 = 0`; exponents `Σ m_s(D+1)^s` distinct for `m_s ≤ D` | (a) true over every field | none |
| 4.3, `Presents` | `f = 0`; `f = x`; `f = x²`, `p` odd and `p = 2`; `f = xy`; `f = x^p + b^p y^p` | empty family; `(X)`; `(a + 1)² − a² − 1 = 2a`, and `(X²)` for `p = 2`; values all of `A`; `(x + by)^p`, `(X^p)` | true | none |
| 4.4 | kernel of `c`; `χ = g₀₁`, `g₀₁^p` on `U_2`; `χ(1)` | `c(h·s(c(h))⁻¹) = c(h) − c(h) = 0`, `s(0) = 1`; `c = g₀₁`, `s = e₀₁`; `χ(1) = 2χ(1) = 0` | (a) true; Checks true | none |
| 5.1 | standard action, ranks `n − 1 − i` and `i`; trivial action | `Σ_(j>i) g_ij x_j`, weights `(j − i) + 1 ≤ n`; `g₀₁x_1` of larger rank; degree `1` | true | none |
| 5.2 | trivial action, `n = 2`; `U_2` standard on a field; `(0, p)`, `(0, 1)` over `ℚ_p`; translation by `a^p − a` | `e₀₁(X)` fixes all; `a(X)x_1 = 0` iff `a = 0`; residues `(0, 0)`, `(0, 1)`; `a^p = a`, `a(0) = 0` forces `a = 0` over a field | true | none |
| 5.3, `IsDescentDiagram` | (b) from (a), `C = k`, `λ = ρ′ = id`; `R = 0`; `R = k[X]`, `B = k`, `w = (0, 1)` | test becomes `x ∈ B^τ`, `λ(g)ρ′(g)⁻¹ = 1`; `C = k` forced, conclusion trivial; `e₀₁(r)·w = (r, 1) ∈ B` iff `r ∈ k` | true | none |
| 5.4 | contractive `f` between fields; (c) spanning | `‖f(x⁻¹)‖ ≤ ‖x‖⁻¹`, isometric; `‖c_e^p‖ ≤ 1` by distortion `1` | true | none |
| 5.5, `exists_norm_gap` | step 1 with ties; `U_2` standard, `x = (0, 1)`; translation by `a^p − a`; trivial action; `K = 𝔽_p(s)((t)) ⊂ 𝔽_p(u)((t))`, `v = (u/t, 1/t)`; `n ≤ 1` | `d_i ≤ d_t` on the indices attaining the maximum, residue tuple with `t`-th entry `1`; `(c, 1)` integral iff `c` is; `‖c^p − c‖ = ‖c‖^p > 1`; `e₀₁(c)`, `1 < ‖c‖ ≤ Δ`, fixes `x`; `v_1^p − sv_2^p = 0`, norms `2`; `g = 1` | true | none |
| 5.6, `ClosedUnderAdditiveRoots` | `K = M`; `U_2` standard; translation by `a^p − a` | `a = g`; `c ∈ −x_0/x_1 + O_M`; closure applied to `z^p − z` gives `c` within `1` of `K` | true | none |
| 6.1, `IsPotentArc` | constant map; `f ↦ f(t + tT)`; (a) | displacement `0`; `t⁻¹ ↦ Σ (−1)^m t⁻¹T^m`, norms `2`; `dist = sup ‖a_m(f)‖/‖f‖` over `m ≥ 1` | true | none |
| 6.2, `IsMetricUltrapower` | `E → E^U`; `ℚ → ℝ`; `ℚ_p → ℂ_p`; the surjection form | identity; `‖q_m² − 2‖ → 0`; ultrapowers spherically complete; kernel of `g` is `{lim_U ‖a_m‖ = 0}`, a bounded-for-`U`-most family agrees `U`-mostly with a bounded one | equivalent form correct | N03 |
| 6.3, `DiagonalDatum` | route (b) in a metric space; `ℚ`; cofinite filter on `ℕ → ℕ` | `‖c_m‖ ≤ ‖c_0‖ + r_0`; diagonal of `(c_k − c_m)_k` is `y − c_m`, limit `≤ r_m`; decreasing balls shrinking to `√2`; not countably complete | true; the structure has the source's fields | none |
| 6.4, `exists_isMetricUltrapower_diagonalStable` | `F = 𝔽_p((t))`; `F = ℚ_p`; trivial norm; `ℝ` | diagonal onto, `E = Ω ≅ F`, `Ω` spherically complete as 6.3(b) requires; `Z` the ultrapower of `ℚ̄_p`; excluded by the two classes | consistent | none |
| 7.1, `DefectField` | `n = 0`; `F` against 3.2(b); `(t; Ω)`; (a), (c) | empty family p-independent, (defect) fails; ranks `n` and `< n`; `a = 0`, 6.2(d); spherically complete gives complete, hence closed; `X_i ∈ D̂^p(t)` | true; fields as the source's structure | none |
| 7.2 | Hahn field; `𝔽_p((t))`; `𝔽_p(t, s)`; `n = 0` | `m = n = 1`, defectless; `p = p·1` with value group `2^ℤ`; `p² > p`; perfect, (defect) fails, defectless | true; DefectOfValuedFields §2.5 states the criterion used | none |
| 7.3 | `σ = C(x^(p^e))`; `y = w^(p^m)`; the Lean hypotheses | every hypothesis holds, any `c`; no coefficients in degrees `1, …, p^m − 1`; `hmarker` is "coefficients of positive degree of norm `< 1`", the constant term being `μ_j^(p^e)` | as filed; vacuous under 9.1, as now said | none |
| 8.1 | `n = d = r = 1`; `n = 2`, marks | `w = (−Y_1, 1)`, `w_∗ + w_1Y_1 = 0`, `ℓ_∗ = −ℓ_1Y_1 = ℓ_1w_∗`; `w_1(Y_1 + cY_2) + (w_2 − cw_1)Y_2 = w_1Y_1 + w_2Y_2` | Checks true | none |
| 8.2 | `𝔽_p(t^p) ⊂ 𝔽_p(t)`; `𝔽_p(s) ⊂ 𝔽_p(s, t)`; (v) | `(t^p)` p-spans `D`, basis `1, …, t^(p−1)`; `(s, 1)` p-spans, `C_(0,e)(t^(pf+e)) = t^f`; `Y_i = c_i(x_i − z_i)`, `z_i` in the span of the earlier `y_j` | true | none |
| 8.3 | `Y_1 = (1, 1)`, `Y_2 = (1, 1 + t)`; step 2 | `(0, 1) = t⁻¹(Y_2 − Y_1)`, coordinates of norm `2`; `C_e(j^p x) = j·C_e(x)` | true | none |
| 9.1, 9.2 | `n = 0`; spherically complete `F` with all radii | 9.1 holds, hypothesis of 9.2 fails; residue p-rank `n` | definitions; nothing asserts them | C01 |
| PadicFunctionalAnalysis §1.5 (addition) | `((1,1), (1,1+p))` in `ℚ_p²`; dependent family `(x_1, x_1)`; trivially normed `K`; induction step; `C`-orthogonal against the pin | `‖x_2 − x_1‖ = 1/p < 1`, shear `((1,1), (0,p))`, `max(‖a_1‖, ‖a_1 + a_2p‖) ≥ max(‖a_1‖, ‖a_2p‖)`; shear `(x_1, 0)`; norm balls are subspaces, finitely many values, distances attained; `‖a_iy_i + s‖ ≥ λ⁻¹‖a_iy_i‖`, `‖s‖ ≤ λ‖a_iy_i + s‖`, constant `λD`; `TauCeti.IsTOrthogonalFamily K t e` is `t·sup ‖a_ie_i‖ ≤ ‖Σ a_ie_i‖`, so `t = 1/C` | (a)–(c) true; the same statement as the source's `exists_shear_nearOrthogonal` (`C ≤ D`, and `C < D` or spherically complete) | N04 |

**`Suggested.lean`, declaration by declaration.**

| declaration | context in scope | compared with | result |
|---|---|---|---|
| `charP_residueField`, `residue` | ultrametric normed field; `CharP K p`, `Fact p.Prime` for the instance | Tau Ceti `isLocalRing_unitClosedBall`, `maximalIdeal_unitClosedBall` | real bodies; needed by every residue statement |
| `frameNorm` | `NormedCommRing` | 1.2 | same; `1` for `n ≤ 1` |
| `HasDistortionLE` | `NormedField`, no characteristic | 3.1 | same inequality |
| `exists_isPBasis_hasDistortionLE_append` | `CharP F p`, `CompleteSpace F`, a p-basis of length `n` | 3.3 | same; `Fin (n − m)` harmless |
| `IsAdditivePolynomial`, `IsAnisotropicPresentation`, `Presents` | field `k`; algebras in the universe of `k` | 4.1, 4.3 | same (C02 on the name) |
| `exists_isAnisotropicPresentation_presents` | `CharP k p`, `Infinite k`, `Finite σ`, zero constant term | 4.3 | same |
| `RetractSubgroup`, `.Character`, `.Character.Splitting` | algebras in the universe of `k` | 4.4 | every axiom of 4.4, none added |
| `RetractSubgroup.Character.exists_splitting` | `CharP k p`, `Infinite k` | 4.4(b) | same |
| `FrameAction`, `.WoundStabilizer`, `.WoundReduction` | rings in one universe | 5.1, 5.2 | same |
| `IsDescentDiagram`, `exists_frameOver_mul_inv_of_woundStabilizer` | `C` a field, `k`-algebras, `Infinite k`, `Finite ι` | 5.3 | same; the conclusion of the test as `x_j = y + c(b)` |
| `exists_norm_gap` | `CharP K p`, infinite residue field, `L : Type u`, `CharP L p` | 5.5(a) | same; `CharP L p` is automatic |
| `ClosedUnderAdditiveRoots`, `exists_integral_ratio` | `CharP M p`, infinite residue field of `K` | 5.6 | same |
| `IsPotentArc`, `IsMetricUltrapower`, `DiagonalDatum`, `.DiagonalStable` | normed fields | 6.1–6.3 | same |
| `exists_isMetricUltrapower_diagonalStable` | `NontriviallyNormedField F`, `IsUltrametricDist F`, `CompleteSpace F` | 6.4 | same |
| `DefectField` | `CharP Z p` among the parameters | 7.1 | same clauses; the characteristic is the README's stated reading |
| `DefectField.exists_strict_bound_of_frobenius_twist` | `CompleteSpace Z`, `IsAlgClosed Z`, `CompleteSpace L` | 7.3 | same, coefficientwise as the docstring says |
| `EmptinessOfDefectFields`, `PotentArcTheorem` | propositions with real bodies | 9.1, 9.2 | same hypotheses |

No declaration follows from the definitions or from one library lemma; no `set_option`, no `sorry`
in a definition, `theorem` throughout. Headlines of the Summary: 3.3, 4.4(b) with 4.3, 5.3(a),
5.5(a) and 7.3 are stated; 7.2 and 8.3(i) are named in the docstring with the missing carrier of
each (neither pin has inseparably defectless valued fields or the frame action on Plücker data).

**Supplier citations of the `*Needs:*` lines.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProfiniteCohomologyPartII §§1.1 and 1.3 | yes, on main | yes | both work with Tau Ceti's group; 1.1 rests on the Tau Ceti declarations |
| 2.1 | RestrictedPowerSeries §§0.1, 1.1, 3.3 and 7.1 | yes, on main | yes | comparison; §3.3 is over a complete nontrivially normed field |
| 2.2 | JetSchemesAndArcSpaces §0.2 | yes, on main | yes | the infinite-order version is stated there |
| 3.1 | DerivedDeRhamCohomology §0.23 | yes, on main | yes | p-bases of fields |
| 3.1 | MetricUltraproductsOfNormedRings §6.5 | yes, open head | yes | distortion of a finite p-basis, (a), (b) and the Check on `𝔽_p(t, s)` |
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, on main | yes | valuation p-bases |
| 3.2 | MetricUltraproductsOfNormedRings §5.4 | yes, open head | yes | the three conditions agree in ultrametric spaces |
| 3.2 | DefectOfValuedFields §§2.3 and 2.5 | yes, on main | yes | comparison |
| 4.1 | AdditivePolynomialsAndWoundUnipotentGroups §§1.1 and 3.6 | yes, on main | yes | additive iff p-polynomial when `p = 0`; Tits' lemma and the descent of zeros |
| 4.1 | DerivedDeRhamCohomology §0.23 | yes, on main | yes | |
| 4.3 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes, on main | yes | the automorphism of (2) ⇒ (3) |
| 5.2 | AdditivePolynomialsAndWoundUnipotentGroups §5.1 | yes, on main | yes | (W) by pointed morphisms |
| 5.3 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes, on main | yes | |
| 5.5 | MetricUltraproductsOfNormedRings §§1.2 and 2.1 | yes, open head | yes | norm `limsup`, ring structure |
| 5.5 | AdditivePolynomialsAndWoundUnipotentGroups §§6.5 and 9.1 | yes, on main | yes | comparison |
| 6.1 | JetSchemesAndArcSpaces §0.2 | yes, on main | yes | |
| 6.1 | MetricUltraproductsOfNormedRings §6.4 | yes, open head | yes | the same definition of specialisation |
| 6.2 | MetricUltraproductsOfNormedRings §§2.4, 3.1, 3.6, 6.4 and 6.5 | yes, open head | yes | §6.5(d) asks completeness, as 6.2(d) does |
| 6.3 | MetricUltraproductsOfNormedRings §§5.3 and 5.4 | yes, open head | yes | |
| 6.4 | MetricUltraproductsOfNormedRings §§2.4, 5.1, 5.5 and 6.1 | yes, open head | yes | §6.1 for every ultrafilter; §5.5(a) for countably incomplete filters |
| 7.2 | DefectOfValuedFields §§1.1, 2.1 and 2.5 | yes, on main | yes | §2.5 for `[K : K^p]` finite |
| 8.1 | AlgebraicModuliForArithmeticGeometry §1.3 | yes, on main | yes | comparison: "chart coordinates are signed maximal minors" |
| 8.1 | GroebnerGeometry §5.2 | yes, on main | yes | comparison |
| 8.2 | ResolutionInPositiveCharacteristicPartV §2.1 | yes, open head | yes | Cartier coefficients and (a) |
| 8.2 | PadicFunctionalAnalysis Layer 1 (the added section) | Layer 1 on main ends with §1.4; the unit of this package, id 1.5 | yes | (b) with `C = 1` over a spherically complete field (N01) |
| 8.3 | ResolutionInPositiveCharacteristicPartV §2.1 | yes, open head | yes | |

Citations in prose and in Checks were opened too: MetricUltraproductsOfNormedRings §§3.7 (the
diagonal of a locally compact field is onto; `∏_U ℚ ≅ ℝ`), 5.5 and 6.3(a); DefectOfValuedFields
§7.1 and the Checks of §2.5; the section on p-bases of local rings that
ResolutionInPositiveCharacteristicPartV adds to Layer 0 of DerivedDeRhamCohomology (it is in that
pull request, as the Scope says).

**The supplier addition.** PadicFunctionalAnalysis §1.5: Layer 1 on main ends with
`### 1.4 Finite Banach modules`, so 1.5 is the next id; the unit has the form of §§1.3 and 1.4 (a
`###` heading, "Target:", an inline `*Needs:*`); it carries no record line and no source line; it is
stated for every ultrametric seminormed space over a complete field, not for the windows of 8.2; it
is not stated in §1.3 (orthogonal bases over discretely valued fields) nor at the pin (the pin has
the approximate process with equal initial spans, the exact step `finCons` and best approximations;
the shear form is new). Its five `*Needs:*` declarations exist at the pin with hypotheses covering
the route: `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` is over any complete normed
field and seminormed spaces, for `t < 1`; `Submodule.exists_infDist_eq_dist_of_sphericallyComplete`
is for normed spaces, which is why the route passes to the separation quotient.

**Tools.** Direction of supply, at this head: `depcheck: 142 roadmaps, 701 edges, 0 problem(s)`; no
UPWARD, CYCLE or `moved:` line. Needs of the sections: `sections: 0 finding(s)`, with the citations
of MetricUltraproductsOfNormedRings and ResolutionInPositiveCharacteristicPartV read at the heads of
the open pull requests that add them. No `*Needs:*` line or Dependencies paragraph has a list after
a singular or bare section sign, and none has a shorthand for another roadmap.

**Ownership.** The consumers the README names without a roadmap text
(ResolutionInPositiveCharacteristicPartII, PartIII, PartVI, PartVII) are on the board;
DivisorClassesOnSurfacesOverFiniteFields is an open pull request and states the two end goals the
Summary names. Neither pin has distortion, potent arcs, diagonal data, defect fields, frame actions
or anisotropic presentations; Tau Ceti's residue bases of normed modules
(`TauCeti/Analysis/Normed/Module/Bases/ResidueBasis.lean`) concern orthonormal families over rings
with a pseudo-uniformiser, another statement than 3.2.

**Policy.** The pull request changes only the package folder. No pull-request number, process
word, machine path, gap or "must provide" line in the README, the Lean file or the unit; every
section has a locator and a `*Needs:*` line.

Filed text: 14 sections compared, with the preamble, "Owned elsewhere", the two additions written into the Needs of §3 and the end goal (board issue 40713); departures: none. Every status is as filed. Noted, as round 1 did: the filed addition on distortion (written for PadicDifferentialEquationsAndRigidCohomology §RD.0.48) is stated here as 3.1 and 3.3, said to belong with Layer 6 of MetricUltraproductsOfNormedRings, whose §6.5 owns the distortion of a p-basis; §14(c) is carried as the citation of its owner, ResolutionInPositiveCharacteristicPartIII; the filed "Cartier frames" of §13 are named "Cartier data" in 8.3, with the same clauses; §7(ii) stays as 4.2(b) beside the added 4.2(a).

Source independence: 11 passages compared with 1 source (the module texts and docstrings of OAI26lib in FR/NormedLift.lean, NA/ContractiveRadius.lean, NA/BoundedSeries/Perturbation.lean, NA/Saturation/Diagonal.lean, NA/NormedSpace/Basis.lean, AR/DefectField.lean, AR/CartierFrame.lean, AR/FrameAction.lean and AR/MonomialGrid.lean, beside 3.5, 3.6, 5.1, 6.3, 7.1, 8.2, 8.3, the contract entry and the unit for PadicFunctionalAnalysis §1.5, and the docstrings of `FrameAction`, `DiagonalDatum` and `DefectField`), none shared beyond a run of five words that the mathematics forces (the docstring of `FrameAction`); largest share OAI26lib, the only source, 33 of 33 locator blocks; contents compared with the folders of OAI26lib: independent (Layers 3 and 4 each draw on two folders, and the folder of arcs is divided among Layers 5, 7, 8 and 9).

Research link: 9.2 is the potent-arc statement from which the Lean development of the OpenAI Math Release (OpenAI, 2026) derives the Abhyankar property of log valuations behind its log resolution in positive characteristic; 7.2 ties its hypothesis to inseparable defect (DefectOfValuedFields §2.5, after Kuhlmann 2010 and Delon 1981). Rests on the README and the OAI26lib files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: every headline and central notion is a declaration of github.com/openai/math (unrefereed; 9 files opened this round). Field: mathematics, valued fields of characteristic `p`. Fit: the carriers are Tau Ceti's unitriangular group, bounded series and p-bases.

## Not verifiable

- The proofs behind the statements marked T2 (3.3, 3.5(c), 3.6, 4.3, 4.4(b), 5.3(a), 5.5, 5.6(b),
  6.4, 7.3, 8.1(b), 8.2): I compared statements with the source where I held its text and checked
  the outlined steps on instances; I followed no proof of the source line by line and ran no Lean.
- The files of OAI26lib behind Layers 1, 2 and 4, 5.3 to 5.6, 6.1, 6.2, 8.1 and Layer 9 were not
  among the texts I could open this round (the sources service does not serve the repository's raw
  files); for them I rely on the comparison of round 1, which read 39 files.
- The elaboration of `Suggested.lean` was not rerun; the types compared are those the worker
  recorded for the 30 declarations.
- Six Checks rest on facts read in the cited section and not recomputed: that `ℂ_p` is not
  spherically complete (6.2), the value group of the ultrapower in 6.4, the Checks quoting
  MetricUltraproductsOfNormedRings §§3.7, 5.5 and 6.5, and the Check quoting DefectOfValuedFields
  §2.5.
- The statuses of 9.1 and 9.2 ("in the import closure of RES/Graded/AffineResolution.lean"): the
  import graph was not opened.
- What ResolutionInPositiveCharacteristicPartII, PartIII and PartVII will state: they are filed
  targets on the board with no roadmap text, and PartVI is a design.

## Source issues

- none

## For the human reviewers

- **Licence.** `DiagonalDatum`, `DefectField`, `FrameAction`, `IsPotentArc` and `RetractSubgroup` in `Suggested.lean` keep field and binder names of github.com/openai/math (Apache-2.0), files Analysis/Nonarchimedean/Saturation/Diagonal.lean and AlgebraicGeometry/Resolution/Arcs/DefectField.lean among them.
- **Licence.** `sources.toml` records one raw file of that repository with `licence_class = "author-page"`; the other cited files are named in its `locator` only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c6d22a0523c2b5981121c429dffebd943fe53574", "job": "RT-ResolutionInPositiveCharacteristicPartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
