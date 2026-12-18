# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at e8feaff)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `05a3627`: the folder is unchanged, and this round read the pull request's title and description against the head. What they say of this roadmap agrees with the head (the ALS.0.1 paragraph, the three new units, KTheoryLowDegrees as a roadmap cited for the first time, 51 README files and fifteen Lean files). Accepted with no finding; one small correction (the description's prose does not state the conflict with #7144 in this README, nor what it does to ALS.4.14) and two format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — The description does not say that #7144 conflicts with this head in this README, or that it replaces the descent ALS.4.14's proof cites

The description names #7144 once, in the generated list of shared folders ("Also changed by #7144"), while its prose sets out every other conflict of an open pull request with this head, folder by folder. A reader of the description therefore does not learn that the two heads conflict in this roadmap, and that the second to merge has a sentence of mathematics to rewrite, not only lines to keep.

Merging the two heads from their common base gives four conflicting hunks in `TauCetiRoadmap/ArithmeticLocallySymmetricSpaces/README.md`: the Layer ALS.4 Dependencies (line 3768), the sentence of Scope and ownership that lists Kostant's theorem (line 4731), the paragraph there on RepresentationTheory/LieHighestWeight (line 4761) and that roadmap's entry in the supplier contracts (line 4984). #7144 replaces the proof of ALS.4.5 (Kostant over `ℂ` plus descent) by a derivation from CohomologyOfGroupSchemesAndCurrentAlgebras §4.4, and the new ALS.4.14 says "The proof is ALS.4.5's descent, which uses only the split group" (line 3685).

A sentence in the description's list of shared pull requests would settle it, for example: "#7144 also edits ArithmeticLocallySymmetricSpaces (ALS.4.5 derived from CohomologyOfGroupSchemesAndCurrentAlgebras §4.4) and conflicts with this head in the Layer ALS.4 dependencies, two paragraphs of Scope and ownership and the LieHighestWeight supplier contract; the second to merge is rebased on the first, and if #7144 merges first, ALS.4.14 cites ALS.4.5's derivation from §4.4 in place of its descent."

## N01 — The KTheoryLowDegrees entry under *Exact supplier contracts* still says "to a finite field"

The contract entry (lines 5040–5041) reads "homomorphisms from arithmetic subgroups of `Res_{F/ℚ} PGL_n` to a finite field of characteristic `p`", while the scope paragraph (line 4823) and KTheoryLowDegrees §11.6 say the additive group of a finite field. Write "to the additive group of a finite field" there as well.

## N02 — The three Tau Ceti declarations the layers cite are not listed under *From Tau Ceti*

`TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible`, `TauCeti.exists_isCompl_of_isKilling` and `TauCeti.casimirElement` are named in Needs lines, Dependencies lists, the scope paragraph and the LieHighestWeight entry of the supplier contracts (line 4984), but the *From Tau Ceti* subsection does not name them. A line there naming the three would complete it.

## Previous findings

The previous report (of `05a3627`) had no finding and no small correction.

- N01 — not repaired: the contract entry still reads "to a finite field of characteristic `p`" (lines 5040–5041). Repeated above as N01.
- N02 — not repaired: the *From Tau Ceti* subsection still does not name the three declarations. Repeated above as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| ALS.4.14 (Kostant for split reductive groups), which C01 touches: Check `GL₂`, `λ = (k, 0)` | `ρ = (½, −½)`, `s` the transposition | `s·λ = s(k + ½, −½) − ρ = (−½, k + ½) − (½, −½) = (−1, k + 1)`; README: `H¹ = E(−1, k + 1)`, `H⁰ = E(k, 0)` | agree |
| ALS.4.14 Check `SL₂`, `P = B`, `λ = 0` | `W^B = {1, s}`, `ρ = α/2` | `s·0 = −ρ − ρ = −α`; `H¹(𝔫, E) = 𝔫^*` has weight `−α`; dimensions 1 and 1 on both sides | agree |
| ALS.4.14, `P = H` | `N = 1`, `𝔫 = 0` | left: `H⁰ = V_λ`, `H^q = 0` for `q > 0`; right: `W^P = {1}`, only `ℓ = 0`, `V^M_λ = V_λ` | agree |
| Description: `Suggested.lean` "states existence and conjugacy of Cartan involutions … on Tau Ceti's predicate" | the two declarations as elaborated at this head | both take `H : TauCeti.FiniteTypeCommHopfAlgCat ℝ` and `reductiveCommHopfAlgProperty ℝ H`; conclusions on `TauCeti.IsCartanInvolution`; the file defines no predicate | sentence true |

The diff changes no statement of the README or of `Suggested.lean`; the rows for the untouched statements stand as in the previous review, of `05a3627`. No section changed, so there is no table of supplier citations of changed sections.

- Changed since `05a3627`: nothing in the folder. The description changed: it now counts fifteen Lean files (twelve at the previous review).
- Title and description, read in full from the live text at this head (65,928 characters; the quoted copy is cut before the paragraph on this roadmap). The ALS.0.1 paragraph agrees with the *In Tau Ceti:* line of ALS.0.1 (line 832) and with the Lean file (no predicate defined, two theorems on Tau Ceti's predicate, an import of its Cartan-involution module). The line "ArithmeticLocallySymmetricSpaces: §ALS.4.14, §ALS.4.15, §ALS.6.5" matches the three headings the change adds (lines 3669, 3704, 4632). KTheoryLowDegrees is cited for the first time by this roadmap (§11.6, on `main`, "Characters of arithmetic lattices"). "51 README files and fifteen Lean files" recounted against `main`: 51 and 15, 66 files in all, none outside the pull request's roadmap folders. The description has no summary block. No layer or item of the README at the merge base (`5cf9e1b`) is removed or retitled.
- Conflict with #7144 (head `b92ddeb`): a three-way merge of the two READMEs over the common base `5cf9e1b` gives four conflicting hunks (C01); `Suggested.lean` merges cleanly. #5417 merges cleanly.
- Elaboration of `Suggested.lean`: exit 0, two warnings, both `declaration uses sorry` (lines 46 and 53).
- Dependency check: `depcheck: 42 roadmaps, 142 edges, 0 problem(s)`. The automatic checks all passed; the note on `import Mathlib` is not a remark.
- Overlap check: read PotentialAutomorphyInfrastructure, AutomorphicFormsOnReductiveGroups, AdelicAlgebraicGroups; nothing shared. No id of this roadmap is dropped by this or another open pull request. The ids this pull request adds to other roadmaps that another open pull request adds too (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7; IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11) are not cited by this roadmap (0 occurrences); the second to merge renumbers its addition and its citations, as the description says. After #7144, CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 would own Kostant's theorem and ALS.4.5 and ALS.4.14 would be its algebraic-group forms; at this head and on `main` ALS.4.5 is the only owner.
- Seeded sample: no target falls in a changed passage (nothing in the folder changed); no source locator was read this round.

Source independence: changed passages only; 0 passages of the README or of `Suggested.lean` changed, so 0 compared; largest share ACC+23, 71 of 253 locators as counted at an earlier head; no layer added, removed or reordered since `05a3627`, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961), used for boundary cohomology by Harder–Raghuram. Rests on the README's sources and on CG18, read.

Scope: mainstream mathematics — the revision adds three units, each stated in refereed literature: ALS.4.14 is Kostant's theorem (Ann. of Math. 74, 1961); ALS.4.15 and ALS.6.5 are from Calegari–Geraghty (Invent. Math. 211, 2018). Both venues verified from the publishers' DOI records. No cited manuscript or repository is the pull request author's.

## Not verifiable

- [Kos61]: no text was read; ALS.4.5 and ALS.4.14 cite it without a locator.
- The description's counts over the whole pull request (183 declarations, 106 units in 27 suppliers, 136 citations, 47 closed by the consumer): not recounted; they concern the other folders.

Automatic checks set aside as false positives: the citation search reports "IntegralHeckeAndGaloisDeterminants Layer 3" as found nowhere; the README writes "Layer 3a", which that roadmap has.

## Source issues

- none

## For the human reviewers

- none
