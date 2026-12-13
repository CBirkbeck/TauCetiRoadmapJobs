# Review of CountingBundlesAndHallAlgebrasOfCurves (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 41 changed lines since `6844336`. The change is the merge of `main` into the branch; in this folder it brings only the two generated progress files, and `README.md` and `Suggested.lean` are identical to the head reviewed before, as are the pinned libraries. The mathematics therefore stands as reviewed. No finding; two small corrections (the pinned Tau Ceti already proves the nilpotent matrix count that `Suggested.lean` still states with `sorry`, and one sentence of the description speaks of a merged pull request as open) and four format notes carried over, none blocking. Nothing is left for a human to decide.

## C01 — The pinned Tau Ceti proves the nilpotent matrix count of §1.4 and has the one-variable residues of §0.3, and the roadmap records neither

A reader of §1.4 and of `Suggested.lean` takes the Fine–Herstein count for open work: `Suggested.lean` states `nilpotent_matrix_count` with `sorry` (line 83) and §1.4 (line 199) calls it a headline. At the pin (`f98bd9c`), `TauCeti/LinearAlgebra/Matrix/Nilpotent/Card.lean` proves `TauCeti.nilpotent_matrix_count (K : Type*) [Field K] [Finite K] (n : ℕ)` with the same conclusion, `Nat.card {A : Matrix (Fin n) (Fin n) K // IsNilpotent A} = Nat.card K ^ (n * (n - 1))`, so the `sorry` closes by that one declaration. Likewise `TauCeti/FieldTheory/FunctionField/Place/RatFunc/NormalizedResidue.lean` defines `TauCeti.normalizedResidue` (the `h⁻¹` coefficient in `h = 1 − z/u`) and `TauCeti.differentialResidue` and proves `TauCeti.differentialResidue_eq_neg_normalizedResidue` at a pole of order at most one, which is the one-variable part of §0.3, with both of its Checks (`…_inv_one_sub_X_div_C`, `…_one_sub_X_div_C_zpow_neg_two`). The folder's status file, which this merge brings in, lists both as done.

The repair is the one the description already reports for §0.2: §1.4 keeps its statement and gains a line `*In Tau Ceti:* TauCeti.nilpotent_matrix_count`, `Suggested.lean` drops its `sorry` restatement (and the module docstring and the sentence "The headline `nilpotent_matrix_count` states …" of §1.4 follow), and §0.3 names the three residue declarations after its statement, the iterated block residue staying a target. `TauCeti.exists_natCard_isNilpotent_div_natCard_units_eq_prod` (the ratio of §1.5 for a finite ring, in `Nilpotent/Ratio.lean`) could be named in the route of §1.5 in the same way; the coherent statement of §1.5 is not yet proved.

## C02 — The description's sentence on #4811 treats a merged pull request as open

In the list of shared folders, the description says "CountingBundlesAndHallAlgebrasOfCurves, LevelOneAutomorphicFormsForClassicalGroups and PadicHodgeTheory are also edited by #4811, for other gaps. Whichever of the two merges second gets `main` merged in …", and two sentences later "#4811 has merged". #4811 merged on 2026-12-11 and this head contains `main` with it, so the first two sentences describe a state that is over. Text that would be right: "#4811, which edited CountingBundlesAndHallAlgebrasOfCurves, LevelOneAutomorphicFormsForClassicalGroups and PadicHodgeTheory for other gaps, is on `main` and merged into this branch; the sentences that count the remaining contracts were re-read against it." The rest of the description's account of this folder (the citation of EndoscopicTransferAndUnitaryTraceComparison §3.20, the two derived contracts, §§7.4 and 10.6 with their three new suppliers, the degree of §0.2 and the dropped `bundleDegree`) agrees with this head.

## N01 — Untouched text: locators by line numbers of a private text extraction

96 README lines still carry a locator of the form "S16 line 2408". The section, equation and printed page stand beside each one, so the "line N" parts can be dropped.

## N02 — The Layer 0 dependency list does not name the degree that §0.2 needs

The *Needs:* line of §0.2 names `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`; the Dependencies list that closes Layer 0 names only `FixedRank` and `FixedRank.pullback`.

## N03 — "The general coherent Ext–Hom contract" (line 1557) follows a derivation, not a contract

"The coherent Ext–Hom duality above" would match what precedes it, now that the roadmap declares no contract.

## N04 — The kernel of §10.6 is written so that the denominator can be read once or g times

In the definition of §10.6 (line 1299), `Ω^g=∑_λ T^{|λ|}∏_{i=1}^g N_λ(u_i)/N_λ(1)` can be read with `N_λ(1)` inside the product; M18, equation (1), and the second Check of §10.6 have it once. Writing `(∏_{i=1}^g N_λ(u_i))/N_λ(1)` removes the doubt.

## Previous findings

The review of `6844336` had no finding (no R-numbered point) and no small correction. Its format notes:

- N01 of that review — not repaired (untouched text): restated as N01.
- N02 of that review — not repaired: restated as N02.
- N03 of that review — not repaired: restated as N03.
- N04 of that review — not repaired: restated as N04.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §1.4 nilpotent matrix count (cited by the status file; C01) | n=0, 1, 2 over 𝔽₂; n=2 over 𝔽₃; ℕ-subtraction at n=0 | counts 1, 1, 4, 9; `Q^(n(n−1))` = 2⁰, 2⁰, 2², 3²; `0*(0−1)=0` in ℕ, exponent 0 | holds; equals pinned `TauCeti.nilpotent_matrix_count` verbatim; C01 |
| §0.3 residue sign (cited by the status file; C01) | `f=h⁻¹`, `f=h⁻²`, `h=1−z/u`, `dz/z=−dh/(1−h)` | `h⁻¹`: rRes 1, dRes `[h⁻¹](−h⁻¹(1+h+…))=−1`; `h⁻²`: rRes 0, dRes `[h⁻¹](−h⁻²(1+h+…))=−1` | both Checks hold and are the pinned `differentialResidue_inv_one_sub_X_div_C`, `…_zpow_neg_two`; C01 |
| §1.5 ratio against the pinned finite-ring form | `M₂(𝔽₂)`; `𝔽₂[t]/t²`; `𝔽₃` | 4/6=2/3 against `2²/#GL₂(𝔽₂)=4/6`; 2/2=1 against `2⁰/1`; 1/2 against `3⁰/2` | agree with the README Check; none |
| Description: "139", "README files (51) and seven Lean files" | recount at this head against `main` | 121 citations + 18 consumer statements = 139; 104 + 17 = 121; 51 `README.md` and 7 `Suggested.lean` in 51 folders, 58 files | agree; none |

The rows for untouched statements stand as in the previous review, of `6844336`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| status file, frontier (generated; §1.2 of the README) | SchemeAndStackFoundations §2.6 | yes, on `main` | yes | quasi-coherent cohomology; Hom-finiteness of Coh(X), as the *Needs:* line of §1.2 cites it |
| status file, frontier (generated; §0.2 of the README) | GlobalShtukasAndFunctionFieldLanglands §0.5 | yes, on `main` | yes | slopes and Harder–Narasimhan data, as §0.2 cites it |

No section of `README.md` changed, so no *Needs:* line changed.

- Changed passages: 41 lines since `6844336`, all in the folder's two generated progress files, brought by the merge of `main`; `git diff 6844336 a3c0f35` is empty for `README.md`, `Suggested.lean`, the manifest of pins and the toolchain.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.nilpotent_matrix_count` (`LinearAlgebra/Matrix/Nilpotent/Card.lean`), `TauCeti.exists_natCard_isNilpotent_div_natCard_units_eq_prod` (`LinearAlgebra/Matrix/Nilpotent/Ratio.lean`), `TauCeti.normalizedResidue`, `TauCeti.differentialResidue`, `TauCeti.differentialResidue_eq_neg_normalizedResidue` (`FieldTheory/FunctionField/Place/RatFunc/NormalizedResidue.lean`). The mass Fubini theorem the status file names is not at this pin (`CategoryTheory/Groupoid/Mass.lean` has the mass only), so C01 does not ask for it.
- Seeded sample: none of the 15 targets lies in a changed passage; no source locator was re-read.
- Record: against the merge base no heading is removed, 5 are added (§§7.4, 10.6 and three supplier-contract subsections), one Lean declaration (`bundleDegree`) is removed, as the description states.
- Title and description: read at this head in full, from the live text; C02 is the one sentence out of date for this folder.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 35 roadmaps, 165 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 83, 93). The one-tactic probe for C01 was decided by reading the pinned statement: the object file of `Card.lean` is not built on this machine.
- Changes outside the folder: the 58 files the pull request changes against `main` are a `README.md` or `Suggested.lean` of one of its own 51 roadmap folders; the other files changed since `6844336` come from `main`.

Overlap check: read TopologicalMirrorSymmetryForHitchinSystems, SymmetricFunctions and GlobalShtukasAndFunctionFieldLanglands as in the previous reviews; nothing shared. One other open pull request changes this folder (a marking of core roadmaps) and merges cleanly with this one. Two-adder note: the ids that this pull request and other open pull requests both add (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this roadmap; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; the diff changes no passage of the README or of `Suggested.lean`, so 0 passages were compared; largest share S16, as in the previous reviews; the diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: Layers 4–6 prove Schiffmann's theorem (S16, 2016) that counts of absolutely indecomposable bundles on curves over finite fields are specializations of universal elements; Layers 7–8 give the Mozgovoy–Schiffmann Higgs count (MS14, 2014), Layer 10 Mellit's integrality and degree independence (M18, 2018; M20, 2020). Rests on the README summary and S16 §§1, 6.

## Not verifiable

- KING94, MFK94, M20 (published pages), FH58, SPR66, HES81: cited by locator only, as in the previous review; no changed passage depends on their text.
- The description's counts for the other folders ("106 new units in 27 supplier roadmaps", "28 consumer roadmaps") were not recounted unit by unit; only the sums behind the title were checked.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- none
