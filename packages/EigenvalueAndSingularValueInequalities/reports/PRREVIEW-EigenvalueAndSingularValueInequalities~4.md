# Review of EigenvalueAndSingularValueInequalities (pull request #6303 at ca3a4ca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `c5d46a6`. The only change is the consumer note, which now says SubadditiveAndMultiplicativeErgodicTheorems also uses 5.2. That note is correct: §4.5 of that roadmap, added in this pull request, cites 5.2 for the submultiplicativity of `σ₀ ⋯ σ_{j−1}` over `ℂ`. That is Horn's product inequality as 5.2 states it, and it applies to complex matrices on Euclidean `ℂ^k` (checked in Lean). There is no finding. The two small corrections concern untouched text and are meant for a separate pull request: a deprecated Mathlib name in 5.4, and a Tau Ceti lemma that already proves the compression bound of 2.3. There are no format notes. As in earlier rounds, none of the five cited books could be read, which is left to the human reviewers.

## C01 — Untouched text: 5.4 and `Suggested.lean` cite Gelfand's formula under a deprecated Mathlib name

At the pin, `spectrum.pow_nnnorm_pow_one_div_tendsto_nhds_spectralRadius` is a deprecated alias of `spectrum.pow_nnNorm_pow_one_div_tendsto_nhds_spectralRadius` (Mathlib `Analysis/Normed/Algebra/GelfandFormula.lean`). As a result, `Suggested.lean` elaborates with one deprecation warning beside its `sorry` warnings (the `#check` at line 456). The route of 5.4 (README line 491) also sends a reader to a name that is due to be removed. Both would use the new name, `spectrum.pow_nnNorm_pow_one_div_tendsto_nhds_spectralRadius`. The file still elaborates without error. The text is the same on `main`, and this pull request does not change the pin.

## C02 — Untouched text: Tau Ceti already proves the compression bound of 2.3 in contraction form, and the item does not name it

Tau Ceti's `LinearMap.normDet_comp_comp_le_prod_singularValues` (`TauCeti/Analysis/InnerProductSpace/NormDet.lean`) proves `normDet (C ∘ A ∘ D) ≤ ∏_{i < finrank H} sᵢ(A)` whenever `C : F → G` and `D : H → E` do not increase norms. It cites Horn–Johnson, Lemma 3.3.1, which is also the locator of 2.3. Take `H = G = EuclideanSpace 𝕜 (Fin k)`, let `D eⱼ = wⱼ` (an isometry, because `w` is orthonormal) and let `C y = (⟪vᵢ, y⟫)ᵢ` (a contraction, by Bessel's inequality). Then `C ∘ A ∘ D` has matrix `(⟪vᵢ, A wⱼ⟫)`, and `LinearMap.normDet_eq_norm_det` gives `‖det‖`. So 2.3 follows in a few lines.

The item belongs to this roadmap, so it stays as written and would gain an `*In Tau Ceti:*` line naming the declaration. Its route, which is the same proof, could shrink to a sentence. It is the author's choice whether `norm_det_compression_le` stays in `Suggested.lean` as the form with explicit orthonormal families: the pin does not prove that form in one step.

## Verified sound

Previous findings: the last review of this folder (at 5325990) raised no finding, no small correction and no format note, so nothing was carried over. Its repaired passages still stand at this head; for instance, 2.3 still gives the determinant identity as Mathlib's and not as a target.

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 5.2 Horn's product inequality, cited by the changed note, over `ℂ` | `A = diag(2, i)`, `B = [[0,1],[1,0]]`; `A = diag(2,1)`, `B = diag(1,2)`; `k = 0`; `k > dim` | `s(AB) = (2,1)`: `2 ≤ 2`, `2 ≤ 2`; `s(AB) = (2,2)`: `2 ≤ 4`, `4 ≤ 4`, termwise `2 > 1·1` fails; `1 ≤ 1`; `0 ≤ 0` | true; prefix products are the right form | none |
| Changed note: Horn gives the partial exponents of §4.5 | `a_n = ∫ log(σ₀⋯σ_{j−1})(A_n)`, `A_{m+n}(x) = A_n(x+mα) A_m(x)`, `R_α`-invariance; constant `diag(2,1,1/3)`, `j = 2` | `a_{m+n} ≤ a_m + a_n`, Fekete gives limit `= inf`; `P₂(Bⁿ) = 2ⁿ`, `L² = log 2 = L₁ + L₂` | true; matches §4.5 Needs and contract | none |
| Lean probe of the same over `ℂ` | `M N : Matrix (Fin k) (Fin k) ℂ` via `Matrix.toEuclideanLin` | `toEuclideanLin (M*N) = toEuclideanLin M ∘ₗ toEuclideanLin N` by `simp`; then `prod_singularValues_comp_le` and `prod_mul_distrib` | elaborates, exit 0 | none |
| 2.4 exterior powers, cited by the changed note | `A = diag(3,2,1)`; `A = diag(2,1)`, `B = diag(1,2)` | `‖⋀²A‖ = 6 = 3·2`; `‖⋀¹AB‖ = 2 ≤ 4`, `‖⋀²AB‖ = 4 ≤ 2·2` | true; real only, so `ℂ` needs 5.2, as the note says | none |
| 2.3 compression bound (C02) | `ℂ²`, `A = diag(1,3)`; `k = 1`, `v = w = e₁`; `k = 2`, standard bases | `|⟪e₁,Ae₁⟫| = 1 ≤ 3`; `|det A| = 3 = 3·1`; contraction form gives the same with `C`, `D` coordinate maps | true; realized at the pin | name the declaration |
| 5.4 Gelfand formula name (C01) | `#check` at the pin | deprecated alias, `since 2026-10-31`, of `pow_nnNorm_…`, same statement | warning only | rename |

- Source locators checked against the text: 0; the changed passage cites no source, and the locators of 5.2 lie in books that could not be read.
- Library declarations opened at the pin: `LinearMap.normDet_comp_comp_le_prod_singularValues` (Tau Ceti `Analysis/InnerProductSpace/NormDet.lean`), `LinearMap.normDet_eq_norm_det`, `spectrum.pow_nnNorm_pow_one_div_tendsto_nhds_spectralRadius` and its alias (Mathlib), `Matrix.toEuclideanLin` (Mathlib `Analysis/InnerProductSpace/PiL2.lean`); all elaborated by `#check`.
- Cross-roadmap citations resolved: SubadditiveAndMultiplicativeErgodicTheorems at this head cites §2.4 (in 3.1, 3.2, 4.1, 4.2 and 5.2) and §5.2 (in the route and the Needs of 4.5, and in its supplier contract), and its contract for §5.2 has exactly the hypotheses of `prod_singularValues_comp_le`; nothing else of this roadmap is used there.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 34 `sorry` warnings, one deprecation warning (C01), no error, no `set_option`, no sorried data. The pin is unchanged since the merge base.
- Elaborated signatures: the two definitions flagged for dropped `[Fintype V] [DecidableEq V]` (`IsPartiallyPosDef`, `IsPatternCompletion`) need neither: a `Finset` subtype is finite, and the completion predicate is pointwise. Both theorems that use them keep the binders.
- Merge base against head: 7 layers, none removed or retitled, no heading or declaration removed. No change lies outside the folders this pull request owns. The two other open pull requests that touch this folder (a metadata change and a pin bump that renames one import) leave the README alone and merge cleanly with this one.
- Pull request text: its one sentence about this folder (the consumer note gains §5.2 for §4.5) agrees with the head.

Overlap check: I read Majorization, MeansMajorizationAndDiscreteInequalities, OperatorMonotoneFunctionsAndMatrixMeans, TraceInequalitiesAndQuantumEntropy and DenseEigenvalueAlgorithms (scope as at the previous review), and searched all roadmaps on main and at the open heads for Horn's product inequality. Its only owner is this roadmap (5.2), and SubadditiveAndMultiplicativeErgodicTheorems cites it. The τ-measurable product forms belong to NoncommutativeIntegration §1.4, as the README already says. Nothing else is shared.

Source independence: changed passages only. The 4 changed lines cite no source, so 0 passages were compared with 0 sources. The largest share is Bhatia 1997, with about 32 of 88 citations. Contents were not compared, because the change adds, removes or reorders no layer.

Research link: according to the README, 2.4 is the input to the Oseledets multiplicative ergodic theorem, and 5.2 gives the partial Lyapunov exponents of one-frequency (quasi-periodic) cocycles in SubadditiveAndMultiplicativeErgodicTheorems. 1.1 and 3.3 feed the trace inequalities of TraceInequalitiesAndQuantumEntropy, and Layer 7 is the Grone–Johnson–Sá–Wolkowicz completion theorem. This line rests on the README only.

## Not verifiable

- The locators of 5.2 (Horn–Johnson 1991, Thm 3.3.4 and 3.3.14; Marshall–Olkin–Arnold 9.H.1, 9.H.1.c, 9.F.4.b; Bhatia Thm III.4.5): Bhatia and Marshall–Olkin–Arnold are recorded as paywalled and cited by locator only, and Horn–Johnson (Cambridge University Press) has no open copy.
- The rest of the seeded sample (2.1–2.4, 3.2–3.4, 4.1, 5.4, 5.5, 6.1, 6.2, 7.1, 7.3) lies in untouched text that the change does not affect. Its books (Bhatia 1997, Marshall–Olkin–Arnold 2011, Horn–Johnson 1985 and 1991, Bakonyi–Woerdeman 2011) are paywalled or have no legal copy.

Automatic checks set aside as false positives: the section header "Library declarations consumed" in `Suggested.lean` has no declaration under it, because it introduces the `#check` lines that pin library names, which the form allows. Separately, the signature extraction read the phrase "theorem and perfect elimination orderings" in the module docstring as a declaration named `and`.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bhatia 1997 has the largest share of the citations (about 32 of 88) and could not be read, and neither could the other four books. Wording and arrangement were never compared with them. This change adds no sourced text.
