# Review of EigenvalueAndSingularValueInequalities (pull request #6303 at 642a7b0)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `68d783c`, and this round read the pull request's title and description against the head. The one sentence of the description about this folder (the consumer note gains 5.2, which SubadditiveAndMultiplicativeErgodicTheorems §4.5 needs) agrees with the folder's change and with §4.5 and the supplier contract of that roadmap at this head; the title and the counts that touch this folder are right. There is no finding. Two small corrections on untouched text are carried from the previous review and do not block; there are no format notes. None of the five cited books could be read, which is left to the human reviewers.

## C01 — Untouched text: 5.4 and `Suggested.lean` cite Gelfand's formula under a deprecated Mathlib name

At the pin, `spectrum.pow_nnnorm_pow_one_div_tendsto_nhds_spectralRadius` is a deprecated alias of `spectrum.pow_nnNorm_pow_one_div_tendsto_nhds_spectralRadius` (Mathlib `Analysis/Normed/Algebra/GelfandFormula.lean`). `Suggested.lean` therefore elaborates with one deprecation warning beside its `sorry` warnings (the `#check` at line 456), and the route of 5.4 (README line 491) names a declaration that is due to be removed. Both would use the new name. The text is the same on `main`.

## C02 — Untouched text: the pinned Tau Ceti already proves nineteen of the statements that `Suggested.lean` carries with `sorry`, and no item of the README names the declarations

An implementer who reads the file as the list of what is left would prove again what the library has. The previous review lists the nineteen declarations with their files (for example `LinearMap.prod_singularValues_comp_le`, Horn's product inequality of 5.2, in Tau Ceti `Analysis/InnerProductSpace/SingularValues/Compression.lean`). The items are this roadmap's own: each stays with its statement and would gain an `*In Tau Ceti:*` line naming its declaration, and the restatements with `sorry` would leave `Suggested.lean`. Nothing in this pull request changes it; it is for a separate change.

## Previous findings

The previous review (of `68d783c`) had no finding. Its two small corrections:

- C01 — not repaired: README line 491 and `Suggested.lean` line 456 still read `spectrum.pow_nnnorm_pow_one_div_tendsto_nhds_spectralRadius`; carried as C01 (untouched text).
- C02 — not repaired: the README has no `*In Tau Ceti:*` line on the nineteen items and `Suggested.lean` still states them with `sorry`; carried as C02 (untouched text).

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 5.2 Horn's product inequality over `ℂ`, cited by the consumer note and by the description | `A = diag(2, i)`, `B = [[0,1],[1,0]]`; `A = diag(2,1)`, `B = diag(1,2)`; `k = 0` | `AB = [[0,2],[i,0]]`, `s = (2,1)`: `2 ≤ 2·1`, `2 ≤ 2·1`; `s(AB) = (2,2)`: `2 ≤ 4`, `4 ≤ 4`, termwise `2 ≤ 1·1` fails at `i = 1`; `1 ≤ 1` | true; prefix products are the right form | none |
| Description: "§5.2 (Horn's inequality over ℂ), which SubadditiveAndMultiplicativeErgodicTheorems §4.5 needs" | §4.5 route and `*Needs:*` at this head; constant cocycle `diag(2,1,1/3)`, `j = 2` | route cites §5.2 for submultiplicativity of `σ₀⋯σ_{j−1}`; Needs lists §5.2; `∏₂ s(Bⁿ) = 2ⁿ`, limit `log 2 = L₁ + L₂` | agrees with the head | none |

The rows of the previous review for untouched statements stand as in the previous review, of `68d783c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (the note this pull request changes) | SubadditiveAndMultiplicativeErgodicTheorems §4.5 as a user of 2.4 and 5.2 | yes, at this head: route and `*Needs:*` of 4.5, and its contract "From EigenvalueAndSingularValueInequalities" | yes: the contract restates 5.2 for `𝕜 = ℝ` or `ℂ`, as 5.2 states it | a consumer line, not a supplier citation |

- Pull request text, read in full from the live description: the title ("61 sections in eight roadmaps") does not concern this folder; the sentence under "Citations in other roadmaps" matches the 7-line diff of the folder against the merge base (4 insertions, 3 deletions, the consumer note only); "the 12 changed READMEs" and "the four other READMEs" count this folder correctly (12 READMEs changed at this head); the merge-order block names the two other open pull requests that change this folder, and both merge cleanly with this one. No heading, layer, declaration or supplier of this roadmap is added, removed or renumbered, so the text leaves no change of this folder unstated.
- Source locators checked against the text: 0; no passage changed, and the cited books cannot be read.
- Library declarations opened at the pin: the Gelfand formula alias of C01 (deprecation confirmed by the elaboration).
- Cross-roadmap citations resolved: SubadditiveAndMultiplicativeErgodicTheorems at this head cites §2.4 (3.1, 3.2, 4.1, 4.2, 5.2) and §5.2 (4.5, its contract); nothing else of this roadmap is used there.
- Dependency check: `depcheck: 29 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 34 `sorry` warnings, one deprecation warning (C01), no error.
- Changes outside the folders the pull request owns: none.
- Merge base against head: 7 layers, none removed or retitled; no heading or declaration removed.

Overlap check: read Majorization, MeansMajorizationAndDiscreteInequalities, OperatorMonotoneFunctionsAndMatrixMeans (as in the previous review; the folder and the lists are unchanged); Horn's product inequality is owned here (5.2) and cited by SubadditiveAndMultiplicativeErgodicTheorems; nothing else shared.

Source independence: changed passages only. No passage of the folder changed since `68d783c`, and the 4 lines the pull request adds cite no source, so 0 passages were compared with 0 sources; largest share Bhatia 1997, 37 of 95 mentions of a source by name; contents not compared, because no layer is added, removed or reordered, and Bhatia's text could not be read.

Research link: by the README, 2.4 feeds the Oseledets multiplicative ergodic theorem and 5.2 the partial Lyapunov exponents of one-frequency cocycles in SubadditiveAndMultiplicativeErgodicTheorems; 1.1 and 3.3 feed TraceInequalitiesAndQuantumEntropy; Layer 7 is the Grone–Johnson–Sá–Wolkowicz completion theorem. Rests on the README only.

## Not verifiable

- The seeded sample (2.1, 2.3, 3.1, 3.4, 3.5, 4.1, 4.2, 5.1, 5.2, 5.4, 5.5, 6.2, 7.1, 7.2, 7.3) lies in untouched text; its books (Bhatia 1997 and Marshall–Olkin–Arnold 2011, recorded as paywalled and cited by locator only; Horn–Johnson 1985 and 1991; Bakonyi–Woerdeman 2011) have no legal copy to read.
- C02 compares statements as written, as in the previous review; the library modules were not elaborated beside the file.

Automatic checks set aside as false positives: the section header "Library declarations consumed" in `Suggested.lean` has no declaration under it because it introduces the `#check` lines that pin library names, which the form allows. (The deprecation warning of the build is real and is C01.)

## Source issues

- none

## For the human reviewers

- **Not tested.** Bhatia 1997 has the largest share of the citations (37 of 95 mentions) and could not be read, nor could the other four books; wording and arrangement were never compared with them. This change adds no sourced text.
