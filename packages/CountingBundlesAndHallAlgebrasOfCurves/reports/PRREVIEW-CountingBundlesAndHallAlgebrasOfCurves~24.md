# Review of CountingBundlesAndHallAlgebrasOfCurves (pull request #4856 at a2703e5)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 25 changed lines since `a3c0f35`, together with the title and description as they stand now. Both small corrections of the previous review are repaired, and the repairs are correct: §§0.3 and 1.4 keep their statements and name the Tau Ceti declarations that realise them, each of which exists at the pin with the statement the README gives; `Suggested.lean` no longer restates the proved nilpotent matrix count; and the description states all of this and no longer speaks of a merged pull request as open. No finding and no small correction; four format notes carried over from untouched text, none blocking. Nothing is left for a human to decide.

## N01 — Untouched text: locators by line numbers of a private text extraction

96 README lines still carry a locator of the form "S16 line 2408" (three of them in the lines this change touches, §§1.4 and 1.5). The section, equation and printed page stand beside each one, so the "line N" parts can be dropped.

## N02 — The Layer 0 dependency list does not name the degree that §0.2 needs

The *Needs:* line of §0.2 names `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`; the Dependencies list that closes Layer 0 names only `FixedRank` and `FixedRank.pullback`.

## N03 — "The general coherent Ext–Hom contract" (line 1561) follows a derivation, not a contract

"The coherent Ext–Hom duality above" would match what precedes it, now that the roadmap declares no contract.

## N04 — The kernel of §10.6 is written so that the denominator can be read once or g times

In the definition of §10.6 (line 1303), `Ω^g=∑_λ T^{|λ|}∏_{i=1}^g N_λ(u_i)/N_λ(1)` can be read with `N_λ(1)` inside the product; M18, equation (1), and the second Check of §10.6 have it once. Writing `(∏_{i=1}^g N_λ(u_i))/N_λ(1)` removes the doubt.

## Previous findings

The review of `a3c0f35` had no finding (no R-numbered point). Its small corrections and format notes:

- C01 of that review — repaired: §1.4 has "*In Tau Ceti:* `TauCeti.nilpotent_matrix_count`", §0.3 names the nine residue declarations, the route of §1.5 names `RingHom.natCard_isNilpotent_div_natCard_units`, and `Suggested.lean` drops the `sorry` restatement.
- C02 of that review — repaired: the description now reads "#4811, on main, also edits … `main` is merged in, and the sentences above that count the remaining contracts count what remains after #4811's closures."
- N01 of that review — not repaired (untouched text): restated as N01.
- N02 of that review — not repaired: restated as N02.
- N03 of that review — not repaired: restated as N03.
- N04 of that review — not repaired: restated as N04.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §1.4 nilpotent matrix count and its *In Tau Ceti:* line | n=0, 1, 2 over 𝔽₂; n=2 over 𝔽₃; ℕ-subtraction at n=0 | counts 1, 1, 4, 9; `Q^(n(n−1))` = 2⁰, 2⁰, 2², 3²; `0*(0−1)=0` in ℕ | holds; pinned theorem has `[Field K] [Finite K] (n : ℕ)` and this conclusion, as the line says; none |
| §0.3 residues and its *In Tau Ceti:* line | `h⁻¹`, `h⁻²`, constant 1, with `h=1−z/u`, `dz/z=−dh/(1−h)` | `h⁻¹`: rRes 1, dRes −1; `h⁻²`: rRes 0, dRes `[h⁻¹](−h⁻²(1+h+…))=−1`; 1: both 0 | three Checks hold; each is one or two of the nine named declarations (hypothesis: pole order ≤1 as `filtration (-1)`); none |
| §1.5 ratio, route sentence on the pinned finite-ring form (sampled target) | `M₂(𝔽₂)`; `𝔽₂[t]/t²→𝔽₂`; `𝔽₃`; zero ring with empty index set | 4/6 against `2²/#GL₂(𝔽₂)=4/6`; 2/2 against `2⁰/1`; 1/2 against `3⁰/2`; 1/1 against empty product 1 | agree with the README Check and with S16 (2.2); pinned hypotheses (finite ring, surjection, nilpotent kernel) as the sentence states; none |
| `absIndecCount_eq_of_degree` (the one theorem `Suggested.lean` now states; untouched) | r=0; r=1 | r=0: skeleton empty for all d (zero sheaf not indecomposable), 0=0; r=1: `#Pic⁰_X(k)` for all d | holds in the cases tried; none |
| Description: "51 README files and eight Lean files"; "149" | recount of files at this head against `main`; the description's own sums | 51 `README.md` + 8 `Suggested.lean` = 59 files in 51 folders; 128 + 21 = 149, 107 + 21 = 128 | agree; none |

The rows for untouched statements stand as in the previous review, of `a3c0f35`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.4 | QSeriesPartitionsAndMockModularForms §2.4 | yes | yes | q-binomial and Euler identities, used by the route's partition summation; *Needs:* line unchanged |

§§0.3 and 1.5 cite only sections of this roadmap (§0.1; §§1.3, 1.4); the changed lines add no cross-roadmap citation.

- Changed passages: 25 lines since `a3c0f35` (README lines 19, 143, 201, 205, 219; `Suggested.lean` docstring and the removed Layer 1 theorem), each read against the pin.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): the nine residue declarations of §0.3 in `TauCeti/FieldTheory/FunctionField/Place/RatFunc/NormalizedResidue.lean` (namespace `TauCeti`), `TauCeti.nilpotent_matrix_count` in `TauCeti/LinearAlgebra/Matrix/Nilpotent/Card.lean`, `RingHom.natCard_isNilpotent_div_natCard_units` in `TauCeti/LinearAlgebra/Matrix/Nilpotent/Ratio.lean` (namespace `RingHom`, as the README writes it); Mathlib `Matrix.card_GL_field`. 12 names, all found with the statements claimed.
- Seeded sample: of the 15 targets, §1.5 lies in a changed passage. S16 Corollary 2.5, equation (2.2), on printed page 309 (S16 line 616, 639–640) is the ratio as §1.5 states it, with Lemma 2.4 giving the nilpotent ideal and the matrix quotient. The other 14 are untouched.
- Record: against the merge base no heading is removed and five are added; two Lean declarations are removed (`bundleDegree`, `nilpotent_matrix_count`), both named in the description, and both items stay in the README with their statements.
- Title and description: read at this head from the live text, including what lies beyond the cut of the quoted copy; the paragraph on this folder, the bullet on gap fixed-source-good-lines and the bullet on #4811 agree with the head.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, the `sorry` of `absIndecCount_eq_of_degree` (line 84). `#check` comparison: the worker's elaborated signatures show no lost binder; the removal changes neither remaining definition.
- Changes outside the folder: the 59 files changed against `main` are each a `README.md` or `Suggested.lean` of one of the pull request's own 51 roadmap folders.

Overlap check: read TopologicalMirrorSymmetryForHitchinSystems, SymmetricFunctions and GlobalShtukasAndFunctionFieldLanglands as in the previous reviews; nothing shared. One other open pull request changes this folder (a marking of core roadmaps) and merges cleanly with this one. Two-adder note: the ids that this pull request and other open pull requests both add (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 3 passages compared with 1 source (the route sentence of §1.5 and the statements of §§1.4 and 1.5 against S16, Lemma 2.4 and Corollary 2.5), none shared beyond the formula; largest share S16, as in the previous reviews; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 4–6 prove Schiffmann's theorem (S16, 2016) that counts of absolutely indecomposable bundles on curves over finite fields are specializations of universal elements; Layers 7–8 give the Mozgovoy–Schiffmann Higgs count (MS14, 2014), Layer 10 Mellit's integrality and degree independence (M18, 2018; M20, 2020). Rests on the README summary and S16 §§1, 6.

## Not verifiable

- KING94, MFK94, M20 (published pages), FH58, SPR66, HES81: cited by locator only, as in the previous review; the FH58 locator of §1.4 (Theorem 1, p.499) is unchanged and was not read.
- The description's counts for the other folders ("106 new units in 27 supplier roadmaps", "28 consumer roadmaps", the 128 and 21 behind the title) were not recounted unit by unit; only that the sums agree with the title, and the file counts, were checked.
- The object file of `TauCeti/LinearAlgebra/Matrix/Nilpotent/Card.lean` was not elaborated here; the statement of `TauCeti.nilpotent_matrix_count` was read in the source at the pin.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
