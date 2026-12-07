# Review of RemainingAndMainTermsOfSecondMoments (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/RemainingAndMainTermsOfSecondMoments/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 168 changed lines since `c5393aa`. The folder is the same as at the head the previous review read; what moved is its suppliers in this pull request, so the proof routes of 7.4, 8.2 (a) and 9.1 and the new paragraphs of 1.1, 1.2, 6.2 and 6.3 were derived again and their citations resolved again at this head, and the statement of 7.4 was read against the formal proof. Everything holds and nothing the README has on main is removed: accepted, with one small correction (the description still leaves out the new supplier of 7.4 and the new layer) and one format note (the *Needs:* line of 7.4), both carried over from the previous review, none blocking. Nothing is left for a human to decide beyond the note on the formal proof's licence.

## C01 — The description's account of this roadmap leaves out the new supplier of 7.4 and the new layer

The previous review's C01 is not repaired: the description is unchanged on this point. A reader learns only "8.2: ArithmeticStatisticsPartI; a new section 9.1" and "One section is new (RemainingAndMainTermsOfSecondMoments 9.1)". The head also gives 7.4 a proof route (README lines 1023–1073) from SiegelWeilAndRallisFormulasOnUnitaryGroups §3.3 (a), §3.4 (c), (d), §3.7 (a) and AdelicUnitaryGroupsAndAlgebraicModularForms §1.4, which makes SiegelWeilAndRallisFormulasOnUnitaryGroups a supplier of this roadmap for the first time (the README at the merge base does not name it), and it puts 9.1 in a new final layer, "Layer 9: Comparison with the standard theory", where main has eight layers.

A sentence added after "One section is new (RemainingAndMainTermsOfSecondMoments 9.1), and lettered statements are added." would do: "9.1 forms a new Layer 9, Comparison with the standard theory, of that roadmap; its 7.4 gains a proof route from SiegelWeilAndRallisFormulasOnUnitaryGroups §§3.3, 3.4, 3.7, a supplier it did not have, and from AdelicUnitaryGroupsAndAlgebraicModularForms §1.4."

## N01 — The *Needs:* line of 7.4 (lines 1087–1092) does not match the route above it

Not repaired since the previous review. The route uses the density `δ(Φ₀, β)` of SiegelWeilAndRallisFormulasOnUnitaryGroups §3.1 (c), the Gauss sum `G(η)` of its §3.4 (b) and the place data of its §3.6 (through §3.7 (a)); the line lists none of the three. It keeps HermitianFormsAndLattices §6.5, which the route reaches only through §3.3 (a) there. The line could list the sections the route names.

## Questions for the author

- Is Layer 9 meant to stay once the comparison layers of the family are dissolved into the sections that introduce the objects, as the description announces? 9.1 is one statement about the object of 1.1, and 1.1 already carries its **In standard terms** pointer; once Layer 9 is on main its id stays. The description does not say which way this roadmap goes, so this could not be settled from the text.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 9.1 (a), local factor | `N𝔭 = 3`, `r = 2`, `μ = 1` | `Σ_e ((3^(e+1) − 1)/2)·27^(−e) = 729/624 = (1 − 1/27)⁻¹(1 − 1/9)⁻¹`; bound factor `Σ_e 3^(−e) = 3/2` | holds | none |
| 9.1 (a), count input (HermitianFormsAndLattices §4.10 (a)) | `q = 3`, `j = 2`, `e = 1, 2` | Gaussian binomials `4, 13` against `q^(ej) = 9, 81` | holds | none |
| 9.1 (a), small `μ`, rank one, rank zero | `μ = 0, 1`; `r = 1`; `r = 0` | `ζ_Ô(μ) = ∞` for `μ ≤ 1`, bound trivial; `r = 1`: `s_𝔭(e) = 1`, equality; `r = 0`: sum `1`, `ζ⁰ = 1` | holds | none |
| 9.1 ⇒ 1.1 (c) | `r ≥ 1` | `ζ_Ô(μ) ≥ 1`, so `ζ ≤ ζ^r`; finite-index submodules of `Ô^r` contain `mÔ^r`, so the local decomposition applies | holds | none |
| 7.4, Siegel's formula applied | `n = k ≥ 3`, `α = β`, level `K_X` free | `Φ₀ ≥ 0` locally constant, compact support, `K_X`-invariant; stabilisers trivial, class sum of `1` is `n_X` | hypotheses of §3.3 (a) met | none |
| 7.4 constant | `f = 1`, `rd_E = √3`, `k = 3`, `N = 7`, `|t|² = 56` (`β = 1`) | left `3^(1/4)·(π³/2)·(2/√3)³ = 4·3^(−5/4)π³ = 1.0131π³`; right `c_S·7·7² = 4·3^(−5/4)π³` | equal (identity is algebraic in `rd_E`, `N`, `k`, `f`) | none |
| 7.4 `mod(π_T) = N^(−f)` | `E = ℚ(i)`, `N = 13`, `π = 3 + 2i` | modulus `13⁻¹` at `(3+2i)`, `1` at `(3−2i)`; `N^(−f) = 13⁻¹` | holds | none |
| 7.4 off `T` | §3.4 (d) at `n = 1, v = 2ϱ, u = ϱ`; §3.4 (c) at `μ = 3ϱ + 4`; `ϱ = 10⁵` | needs `[E:ℚ] ≤ 2^(2ϱ)` and `k ≥ 6ϱ + 10 = 600010`; data give `(ϱ+1)[E:ℚ] ≤ 2^(2ϱ)`, `k ≥ 1000(2ϱ+2)⁹ > 10⁵⁰` | holds | none |
| 7.4 off `T`, factor at `T` | `β` not integral at `T` | `∫_{O_T^κ} ψ_f(η_T(w*w − β)/2) dw = ψ_f(−η_Tβ/2)·1`, modulus `1`; so `|G(η)| = |G^T(η^T)|` as claimed | holds | none |
| 7.4 at `T`, characters and measures | `η_T = −b/ϖ`, `b`, `ϖ` skew, `a = x*x − β` | traces to `E⁺`: `η_Ta/2 ↦ η_Ta`, `τη_Ta ↦ (τ + τ̄)η_Ta = η_Ta`; `ψ_f(η_TO_T) = 1 ⟺ η_T ∈ ϖ⁻¹O_T ⟺ b ∈ O_T` | equal; volume `1` both sides | none |
| 7.4 split, non-integrable case | `B` not integrable | right side `0` by the convention; product not integrable unless `G^T = 0` a.e., so `δ = 0` | `0 ≤ 0` | none |
| 7.4 statement (sampled) | `[ShortProof]` `siegel_sum_le_lintegral_sphere` | hypotheses and factors agree: `(1 + b⁻⁶)`, number of classes, `c_S`, `(∏_v(…))^(k−1)`, inverse modulus of `π_T`, sphere integral | agrees | none |
| 8.2 (a) route, count | `q = 3`, `r = 2`, `M = 1` | not allowed, enumerated: `x², x²+x, x²+2x, (x+1)², (x+2)², x²−1` = 6; bounds `(2+M)q = 9 ≤ (1+M+r)q = 12` | holds | none |
| 8.2 (a) route, weight | `η = (1+M+r)/q`, `θ = r/q` | `(1−η)(1−θ) = 1 − η − θ + ηθ ≥ 1 − (1+M+2r)/q`; for `η > 1` the left side is negative, below `max(0, 1−η)(1−θ)` | holds | none |
| 6.2 **In standard terms** | `E = ℚ(i)`, `ν = 1/(1+i)` | `𝔡(ν) = (1+i)`, `N = 2`, `|ν|² = 1/2`; summand `2⁻³`; `H(ν) = 1²·2 = 2` | equal | none |
| 6.3 remark (sampled) | AdelicUnitaryGroupsAndAlgebraicModularForms §2.3 (b); 6.1, 6.4 | the supplier asks only integrable, `≥ 0`, lower semicontinuous at the points; AnalyticNumberTheoryPartII §5.3h is for Schwartz–Bruhat functions | consistent | none |
| 1.2 remark, 5.3 (sampled) | 1.2 (b), method of 5.3 | bound `(200fk·rd_E)^(f(k+1)s)` contains no `u`; 5.3 sums over subspaces by 1.2 (b) inside an average over classes | consistent | none |
| 7.4 *Needs:* line | route against line | route names §3.1 (c), §3.4 (b), §3.6 there; line lacks them | form | N01 |
| Description, this roadmap | head against text | head: new Layer 9, SiegelWeil a new supplier of 7.4 (0 mentions at the merge base); text: "8.2: …; a new section 9.1" | incomplete | C01 |
| Headlines 5.5, 8.1, 8.2 (c) | `Suggested.lean` | 0 changed lines; docstring names each as not statable with the carrier it lacks; no declarations | unchanged | none |

- Earlier remarks: the previous review had no findings; its C01 and N01 are not repaired and are carried above. Its question on Layer 9 stands.
- Source pointers: all 34 `[ShortProof]` pointers (122 declarations) resolve in the formal proof at the cited commit; one statement (7.4) read there in full. No published locator is added or altered by the change.
- Cross-roadmap citations resolved at this head and on main: 18 (SiegelWeil §3.1 (c), §3.3 (a), §3.4 (b)–(d), §3.6, §3.7 (a); PairsOfFrames §6.1 (a), (b); SecondMoments §4.1, §4.2; AdelicUnitary §1.4, §2.3 (b); ArithmeticStatisticsPartI §0.9; HermitianFormsAndLattices §4.10 (a), §6.5; AnalyticNumberTheoryPartII §5.3h; FiniteReductiveGroups §5.7). The supplier sections that changed since the previous head (AdelicUnitary, PairsOfFrames, the family index) do not touch the cited statements.
- Library declarations opened at the pin: `Height.mulHeight₁` (Mathlib/NumberTheory/Height/Basic.lean), `NumberField.mulHeight₁_eq` (Mathlib/NumberTheory/Height/NumberField.lean).
- Record: 8 layers at the merge base, 9 at the head; no heading, layer, lettered item or Lean declaration removed.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file has no declarations, so there was nothing to compare by `#check @`.
- Automatic checks: the worker's run passed every check.
- Downstream use: not rerun (a review of the change; the consumers' statements, SecondMomentsOfPoincareSeries §4.13 and §4.14, are untouched).
- Overlap check: read BesselPoincareSeriesAndGramBounds (open), SecondMomentsOfPoincareSeries, PairsOfFramesAtOnePlace and the ShortGRH index (main and this head); the one shared object of the change, the count of submodules of given colength over a discrete valuation ring, is owned by HermitianFormsAndLattices §4.10 and cited by 9.1.

Source independence: changed passages only; the 158 added lines (7 passages) compared with 124 files of `[ShortProof]` and its contents list, and with 5 supplier texts, longest shared run 11 words (a hypothesis on a matrix), none copied; largest share `[ShortProof]`, 34 of 43 source pointers; contents compared with `[ShortProof]`: the one added layer (Layer 9) has no counterpart there.

Research link: 7.4 is an upper-bound form of Siegel's main theorem for unitary groups (Siegel 1935; Shimura 1997), 1.2 a Siegel's lemma after Bombieri–Vaaler (1983), 8.2 rests on Green's characters of `GL_n(𝔽_q)` (Green 1955); they serve the spanning theorem of the `[ShortProof]` argument. Basis: the README's Summary, Origin lines and References.

## Not verifiable

- The published locators behind the Origin lines of the sampled sections (Siegel 1935, Shimura 1997, Bombieri–Vaaler 1983, Lidl–Niederreiter 1983, Green 1955) were not opened: the change adds or alters none of them and no text is recorded for this roadmap.
- The other sampled sections (2.1, 3.2, 3.3, 3.6, 4.4, 5.1, 5.2, 5.5, 6.1, 7.3, 7.5, 8.1) are untouched and unaffected by the change; only their pointers were resolved.

Automatic checks set aside as false positives: run by hand on this folder alone, the check for changes outside the folder lists the 34 files of the other ShortGRH roadmap folders and of the family index, all of which this pull request owns.

## Source issues

- none

## For the human reviewers

- Licence: `[ShortProof]` (`lsernau/grh-lean`, Apache 2.0 by its `LICENSE` file) carries 34 of the README's 43 source pointers. No wording of the changed passages is shared with it; `Suggested.lean` has no declarations to compare.
