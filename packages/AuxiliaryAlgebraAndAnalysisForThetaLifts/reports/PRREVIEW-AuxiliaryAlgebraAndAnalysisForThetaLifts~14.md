# Review of AuxiliaryAlgebraAndAnalysisForThetaLifts (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/AuxiliaryAlgebraAndAnalysisForThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since the head the previous review read (`c985849`, 0 lines), so this round read the pull request's title and its description, as far as it was available, against the diff from the merge base and against this head. Every sentence that bears on this roadmap agrees with it, and the count the previous review corrected now reads 243, which is what the head has. The three names replaced since `c985849` do not occur in this roadmap, and it cites no section of the siblings that changed. Accepted; no finding, no small correction, one format note carried over, not blocking. Left for the human reviewers: the cited texts of Layer 4 that could not be read legally, and the stated merge order.

## N01 — Tamagawa (1963) is cited in the Origin of 4.2 without a locator

The Origin line of 4.2 (line 503) and the remark of 2.2 (line 245) give Tits by section (3.3.3) but Tamagawa's article only by title and year, as the reference list does (line 691). A theorem or page number would let a reader find the commutativity statement meant. Carried from the previous reviews; the README is unchanged.

## Previous findings

- The previous review, of `c985849`, had no finding (no R01); its small correction and its format note are accounted for here.
- C01 — repaired: the description now reads "its existing sections gain paragraphs "In standard terms" (243 in all)"; the head has 243 paragraphs beginning with the label (247 occurrences, four of them mentions).
- N01 — not repaired: the Origin of 4.2 still reads "Tamagawa, *On the zeta functions of a division algebra*, 1963", with no theorem or page (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.1 (a), which the description gives as "Higman's trace condition is projectivity" | `Δ = ℤ/2`, `ℓ = 2`: `P = 𝔽₂` trivial; `P = 𝔽₂[Δ]` with `τ` the coefficient at `e` | trivial `P`: `Σ gτg⁻¹ = 2τ = 0 ≠ id`, and `𝔽₂` is not projective; regular `P`: the sum sends `e ↦ e`, `g ↦ g`, the identity | agrees on both sides |
| 4.2 (b), `T_f v = v ∗ h_{f^ι}`; description: "identified, over a non-archimedean local field, with the spherical Hecke algebra (4.2)" | `n = 1`, `f = 1_{ϖK}` | `T_f v = π(ϖ)v`; right action: the term of `Kg` is `f(g⁻¹)π(g⁻¹)v`, non-zero only for `g⁻¹ ∈ ϖK`, value `π(ϖ)v`; without `ι` it would be `π(ϖ)⁻¹v` | agrees |
| Title and summary: "a last layer … in 22 roadmaps"; "122 sections in all"; "243 in all" | folders changed against the merge base; headings under each comparison layer; occurrences of the label | 22 folders changed, plus the family's index file; 22 comparison layers with 122 `###` sections (2 here); label 247 times, 243 beginning a paragraph (2 here, in 1.2 and 2.2) | all three right |
| Description: three names replaced ("even classes", "sigma function", "profinite"), "changes the content of no statement, no section number and no citation" (as it bears on this folder) | the three old names in this folder; this README's citations of the five siblings changed since `c985849` | "sigma function", "even class": 0 occurrences here; "profinite" 5 times, each of profinite or locally profinite groups (lines 89, 289, 577, 616, 686); the changed siblings are named only in the Summary, with no section number | nothing here made wrong |
| Description: the folder's change (Layer 4 with 4.1, 4.2; no Lean declaration added, removed or restated) | diff of the folder against the merge base | 280 insertions, 14 deletions; headings: 0 removed, 3 added (Layer 4, 4.1, 4.2); `Suggested.lean`: 5 lines, in the module docstring; 12 declarations at base and head | description right |

The rows for the untouched statements stand as in the previous review, of `c985849`.

- Change since `c985849`: none in the folder; 8 files changed outside it: 7 in 5 sibling folders, each with a review of its own, and the family's index, where one line (on ThetaFunctionsAndUnitsOfCMLattices) follows the renaming; its entry for this roadmap is unchanged.
- Title and description: read as quoted for this round (the quote is cut in the paragraph on CohomologyOfFunctorsOnTestRings; what follows the cut was not read this round). Sentences bearing on this roadmap checked: 5 (rows above).
- Cross-roadmap citations resolved on main (`2de8b25`): 7 (SmoothRepresentationsOfLocalGroups §SR.1.1, §SR.1.2, §SR.4.1; ModularCharactersAndBlocks §1.1, §2.3, §3.1; AutomorphicFormsOnReductiveGroups §3.5), each heading present; none is dropped by an open pull request.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings, no error, no other warning; a single `import Mathlib`, no `set_option`. No declaration changed, so the comparison of the elaborated types with the README stands. The automatic checks all passed.
- Overlap check: read ShortGRH (the family index), GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts; nothing shared. No open pull request changes this roadmap or drops an id it cites.
- Seeded sample: the folder is unchanged, so none of its nine targets falls in a changed passage; source locators checked against the text this round: 0. Library declarations opened this round: 0 (no statement changed).

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; largest share [ShortProof], 7 of 13 locators, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered since `c985849`). Serre (1977), Tits (1979) and Tamagawa (1963) could not be read.

Research link: Layers 1–3 are auxiliary inputs of [ShortProof], the formal proof of the Riemann hypothesis for Dirichlet L-functions that the ShortGRH family follows; Layer 4 relates 1.2 to Brauer's theory of the Cartan matrix (Serre 1977, Thm 35) and 2.2 to the spherical Hecke algebra and Gelfand's trick (Tits 1979; Tamagawa 1963). Rests on the README.

## Not verifiable

- Serre, *Linear Representations of Finite Groups* (1977), Theorem 35, cited in 1.2 and 4.1: paywalled; no legal copy in the sources cache.
- Tits, *Reductive groups over local fields* (Corvallis 1979), 3.3.3, cited in 2.2 and 4.2: no legal copy in the sources cache.
- Tamagawa, *On the zeta functions of a division algebra* (Ann. Math. 1963), cited in 2.2 and 4.2: paywalled, and cited without a locator (N01).
- The end of the description, after the paragraph on CohomologyOfFunctorsOnTestRings: not available to this round. The previous review read it at `c985849` and found its sentences on this roadmap (the supplier gained, the remark of 2.2, the docstring) right; the folder has not changed since.

## Source issues

- none

## For the human reviewers

- **Not tested:** the cited sources of Layer 4 (Serre 1977, Thm 35; Tits 1979, 3.3.3; Tamagawa 1963) could not be read legally, so the wording of 4.1 and 4.2 was not compared with them.
- **Merge order:** as the previous review read the description, this pull request depends on another one (the `exclude_layers` key of the umbrella generator, absent from main) merging first; without it the comparison layers would enter the GRH umbrella's goal.
