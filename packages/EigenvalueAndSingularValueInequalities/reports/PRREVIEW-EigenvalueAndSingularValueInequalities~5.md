# Review of EigenvalueAndSingularValueInequalities (pull request #6303 at 68d783c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `c5d46a6`. The only change is the consumer note, which now says SubadditiveAndMultiplicativeErgodicTheorems also uses 5.2; I checked it against §4.5 and the supplier contract of that roadmap at this head, recomputed Horn's product inequality on complex examples, and reran the dependency check and the elaboration. The note is correct and there is no finding. Two small corrections concern untouched text and are for a separate pull request: a deprecated Mathlib name in 5.4, and the fact that the pinned Tau Ceti already proves nineteen of the statements `Suggested.lean` carries with `sorry` while no item names them. There are no format notes. None of the five cited books could be read, which is left to the human reviewers.

## C01 — Untouched text: 5.4 and `Suggested.lean` cite Gelfand's formula under a deprecated Mathlib name

At the pin, `spectrum.pow_nnnorm_pow_one_div_tendsto_nhds_spectralRadius` is a deprecated alias of `spectrum.pow_nnNorm_pow_one_div_tendsto_nhds_spectralRadius` (Mathlib `Analysis/Normed/Algebra/GelfandFormula.lean`). So `Suggested.lean` elaborates with one deprecation warning beside its `sorry` warnings (the `#check` at line 456), and the route of 5.4 (README line 491) sends a reader to a name that is due to be removed. Both would use the new name. The file still elaborates without error; the text is the same on `main`.

## C02 — Untouched text: the pinned Tau Ceti already proves nineteen of the statements that `Suggested.lean` carries with `sorry`, and no item of the README names the declarations

An implementer who reads the file as the list of what is left would prove again what the library has, and the README, as the record of what the library contains, names none of it. At the pin (Tau Ceti `f98bd9c`, the same pin as on `main`) I put each sorried statement beside the library's declaration of the same name. Three agree word for word and the others up to notation or with the library more general:

- Layer 1: `TauCeti.IsWeaklyLogMajorizedBy` with `mul`, `prefixSum_comp_le` and `isWeaklyMajorizedBy` (`TauCeti/Analysis/Convex/LogMajorization.lean`).
- Layer 2: `LinearMap.eigenvalueModuli` and `eigenvalueModuli_eq_zero_of_isNilpotent` (`TauCeti/LinearAlgebra/Charpoly/EigenvalueModuli.lean`); `exists_invariant_finrank_eq_roots_charpoly_restrict`, over any field (`TauCeti/LinearAlgebra/Eigenspace/Triangularization.lean`); `LinearMap.norm_det_compression_le`, the statement of 2.3 exactly (`TauCeti/Analysis/InnerProductSpace/SingularValues/Compression.lean`); `norm_exteriorPower_map_eq_prod_singularValues` (`TauCeti/Analysis/InnerProductSpace/ExteriorPower/SingularValues.lean`).
- Layer 3: `exists_orthonormal_span_eq` and `wielandt_minimax` (`…/EigenvalueInequalities/Wielandt.lean`); `exists_perm_sum_sq_le_and_le` (`…/HoffmanWielandt/Normal.lean`).
- Layer 4: `eigenvalues_le_singularValues_of_two_smul_eq` and `exists_unitary_operatorAbs_add_le` (`…/EigenvalueInequalities/RealPart.lean`); `exists_unitary_le_conj_of_eigenvalues_le` (`…/CourantFischer.lean`); `re_eigenvalues_mem_convexHull`, over `𝕜` (`…/EigenvalueInequalities/HermitianPart.lean`).
- Layer 5: `prod_eigenvalueModuli_le_prod_singularValues` and `sum_comp_eigenvalueModuli_le` (`…/EigenvalueInequalities/WeylMajorant.lean`); `LinearMap.prod_singularValues_comp_le`, Horn's product inequality, word for word (`…/SingularValues/Compression.lean`); `sum_singularValues_le_of_two_smul_eq_comp`, with `A : F → E`, `B : E → F` (`…/SingularValues/HermitianPart.lean`).
- Layer 6: `det_mul_prod_diag_le_det_hadamard` (`TauCeti/Analysis/Matrix/PosSemidef/Oppenheim.lean`).

The comparison was of the statements as written, not by elaboration (the object files of these modules are not built here). The items are this roadmap's own, so each stays with its statement and would gain an `*In Tau Ceti:*` line naming its declaration; the restatements with `sorry` would leave `Suggested.lean`, and the two definitions it duplicates would be the library's. The earlier remark that the pin proves 2.3 only in contraction form was too weak: `LinearMap.norm_det_compression_le` is the form with orthonormal families.

## Verified sound

Previous review (at ca3a4ca): no finding. Its C01 is not repaired and stands as C01 above (untouched text). Its C02 is not repaired and is widened into C02 above. The folder is unchanged since that head.

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 5.2 Horn's product inequality, cited by the changed note, over `ℂ` | `A = diag(2, i)`, `B = [[0,1],[1,0]]`; `A = diag(2,1)`, `B = diag(1,2)`; `k = 0`; `k > dim` | `s(AB) = (2,1)`: `2 ≤ 2`, `2 ≤ 2`; `s(AB) = (2,2)`: `2 ≤ 4`, `4 ≤ 4`, termwise `2 > 1·1` fails; `1 ≤ 1`; `0 ≤ 0` | true; prefix products are the right form | none |
| Changed note: Horn gives the partial exponents of §4.5 | `a_n = ∫ log(σ₀⋯σ_{j−1})(A_n)`, `A_{m+n}(x) = A_n(x+mα) A_m(x)`; constant `diag(2,1,1/3)`, `j = 2` | `a_{m+n} ≤ a_m + a_n`; `∏₂ s(Bⁿ) = 2ⁿ`, limit `log 2 = L₁ + L₂` with `L₁ = log 2`, `L₂ = 0` | true; matches the route and Needs of §4.5 | none |
| 2.4 exterior powers, cited by the changed note | `A = diag(3,2,1)`; `A = diag(2,1)`, `B = diag(1,2)` | `‖⋀²A‖ = 6 = 3·2`; `‖⋀²(AB)‖ = 4 ≤ 2·2` | true; real spaces only, so `ℂ` needs 5.2, as the note says | none |
| 2.3 compression bound (C02) | `ℂ²`, `A = diag(1,3)`; `k = 1`, `v = w = e₁`; `k = 2`, standard bases | `|⟪e₁,Ae₁⟫| = 1 ≤ 3`; `|det A| = 3 = 3·1` | true; proved at the pin as `LinearMap.norm_det_compression_le` | name the declaration |
| 5.4 Gelfand formula name (C01) | Mathlib file at the pin | alias marked deprecated in favour of `pow_nnNorm_…`, same statement | warning only | rename |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (changed note) | SubadditiveAndMultiplicativeErgodicTheorems §4.5 as a user of 2.4 and 5.2 | yes, at this head: route and Needs of 4.5, supplier contract | yes: the contract restates 5.2 with its hypotheses, for `𝕜 = ℝ` or `ℂ` | a consumer line, not a supplier citation |

- Source locators checked against the text: 0; the changed passage cites no source, and the locators of 2.4 and 5.2 lie in books that could not be read.
- Library declarations opened at the pin: the nineteen theorems and two definitions of C02 (files above), `LinearMap.normDet_comp_comp_le_prod_singularValues` (Tau Ceti `Analysis/InnerProductSpace/NormDet.lean`), `spectrum.pow_nnNorm_pow_one_div_tendsto_nhds_spectralRadius` and its alias (Mathlib).
- Cross-roadmap citations resolved: SubadditiveAndMultiplicativeErgodicTheorems at this head cites §2.4 (3.1, 3.2, 4.1, 4.2, 5.2) and §5.2 (4.5 and its supplier contract); nothing else of this roadmap is used there.
- Dependency check: `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 34 `sorry` warnings, one deprecation warning (C01), no error, no `set_option`, no sorried data.
- Elaborated signatures: the two definitions reported as having lost `[Fintype V] [DecidableEq V]` (`IsPartiallyPosDef`, `IsPatternCompletion`) mention neither in their types and need neither; the theorems that use them keep the binders.
- Merge base against head: 7 layers, none removed or retitled, no heading or declaration removed; no change outside the folders this pull request owns. The two other open pull requests that touch this folder merge cleanly with this one.
- Pull request text: its one sentence about this folder (the consumer note gains §5.2 for §4.5) agrees with the head.

Overlap check: read Majorization, MeansMajorizationAndDiscreteInequalities, OperatorMonotoneFunctionsAndMatrixMeans (and, among the open ones, TraceInequalitiesAndQuantumEntropy and DenseEigenvalueAlgorithms, whose folders the two open pull requests leave as on main); Horn's product inequality is owned here (5.2) and cited by SubadditiveAndMultiplicativeErgodicTheorems; nothing else shared.

Source independence: changed passages only. The 4 added lines cite no source, so 0 passages were compared with 0 sources; largest share Bhatia 1997, 37 of 95 mentions of a source by name; contents not compared, because the change adds, removes or reorders no layer, and Bhatia's text could not be read.

Research link: by the README, 2.4 feeds the Oseledets multiplicative ergodic theorem and 5.2 the partial Lyapunov exponents of one-frequency cocycles in SubadditiveAndMultiplicativeErgodicTheorems; 1.1 and 3.3 feed TraceInequalitiesAndQuantumEntropy; Layer 7 is the Grone–Johnson–Sá–Wolkowicz completion theorem. Rests on the README only.

## Not verifiable

- The locators of 5.2 and 2.4 (Horn–Johnson 1991; Marshall–Olkin–Arnold; Bhatia): Bhatia and Marshall–Olkin–Arnold are recorded as paywalled and cited by locator only, and Horn–Johnson (Cambridge University Press) has no open copy.
- The rest of the seeded sample (2.1, 2.2, 3.1–3.5, 4.2, 5.1, 5.5, 6.2, 7.1, 7.3) lies in untouched text the change does not affect; its books (Bhatia 1997, Marshall–Olkin–Arnold 2011, Horn–Johnson 1985 and 1991, Bakonyi–Woerdeman 2011) are paywalled or have no legal copy.
- C02 compares statements as written; the library modules were not elaborated beside the file.

Automatic checks set aside as false positives: the section header "Library declarations consumed" in `Suggested.lean` has no declaration under it because it introduces the `#check` lines that pin library names, which the form allows; and the signature extraction read the words "theorem and perfect elimination orderings" of the module docstring as a declaration named `and`.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bhatia 1997 has the largest share of the citations (37 of 95 mentions) and could not be read, nor could the other four books; wording and arrangement were never compared with them. This change adds no sourced text.
