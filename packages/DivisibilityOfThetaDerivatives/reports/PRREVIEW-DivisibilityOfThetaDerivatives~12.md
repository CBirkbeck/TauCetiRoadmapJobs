# Review of DivisibilityOfThetaDerivatives (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/DivisibilityOfThetaDerivatives/`
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The folder has not changed since the review of `11d52a8`, which accepted it; this round read the pull request's title and description against the folder's change and against this head, and they agree with the head for this roadmap. The one file changed since `11d52a8` belongs to CrystallineRepresentationsAndKisinModules, which this roadmap does not cite. One question to the author stays open (the locator in Katz 1981), and the human reviewers have the same two points as before.

## Questions for the author

- The *Origin:* line of 6.1 calls the divisibility of invariant derivatives on a formal group "the subject of Katz (1981)". At an inert prime, is the rate `γ_p = p/(p² − 1)` the height-two case of a rate stated in that paper, and if so at which statement and page? No legal copy of Katz (1981) could be found, so the attribution is unchecked.

## Previous findings

- none: the review of `11d52a8` had no finding, no small correction and no format note; its one question is written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.1 (b) with 2.1 (`γ_p = 1/(p − 1) − ρ_p`), cited by the description's "last layer" | `p = 3, 5, 11` inert; `p = d = 7` | `1/(p−1) − p/(p²−1) = 1/8, 1/24, 1/120 = 1/(p²−1)`; `1/6 − 1/12 = 1/12 = 1/(2(d−1))` | `ρ_p` is the height-two radius exponent in both cases | none |
| 6.1 (b), Legendre's bound in the method | `(p, n) = (3, 8), (3, 9), (2, 7), (5, 24)` | `v(n!) = 2, 4, 4, 4`; bound `n/(p−1) − ⌊log_p n⌋ − 1 = 2, 3/2, 4, 4` | holds, with equality at `n = p^k − 1` | none |
| 6.1 (b), lower against upper bound | `p = 3` inert, `n = 8, 9`; `p = 5`, `n = 24` | lower `1, 3/8, 3`; upper `n·γ_p = 3, 27/8, 5` | lower ≤ upper; gap at most `⌊log_p n⌋ + 1` | none |
| Title and description: "a last layer … in 22 roadmaps" | the pull request's file list; this folder against the base | 22 folders, 26 files; here Layer 6 with 6.1 added, 0 headings removed | agrees | none |
| Description: "no Lean declaration is added, removed or restated; four `Suggested.lean` files change"; "No `metadata.toml` is touched" | the file list | 4 `Suggested.lean` files, none here; 22 `README.md`; no other file | agrees | none |
| Description: "No numbered statement of the route is removed" | the 14 deleted lines of this folder | the display of `D_p(κ)` in 3.1 reset as a block, same terms; summary, convention, ownership and reference lines extended | agrees | none |
| Description: "No route section depends on a comparison section" | every `*Needs:*` line of the README | 6.1 appears on no `*Needs:*` line of Layers 1–5 | agrees | none |
| Description: the per-roadmap supplier list does not name this roadmap | roadmap names in the README at `30bd232` and at this head | same 4 names in the new text, each cited at the base (counts 3→4, 5→6, 14→39, 13→21); none new, none dropped | agrees: no supplier change to state | none |
| Description: "the definition now says what the name means here and what it means in the literature" ("sigma function") | Conventions of this README | added: in the literature the sigma function is `σ_W`, here it is `σ`; `𝒮(V)` is not the Schwartz–Bruhat space (4.1) | agrees | none |

The rows of the previous reviews for the untouched statements (4.2, 4.7, 6.1 (a), (c), 5.5, 3.1, the headlines) stand as in the previous review, of `11d52a8`.

- Folder since `11d52a8`: 0 changed lines. Changed outside it: the ownership list of CrystallineRepresentationsAndKisinModules (5 insertions, 2 deletions), a roadmap this README cites nowhere.
- Cross-roadmap citations resolved at this head: ThetaFunctionsAndUnitsOfCMLattices §§3.2, 4.3, 5.3, 6.1, 6.2, 6.4, 6.5, 6.6 and WeilRepresentationsOnBanachSpacesOfData §§10.1, 10.2, 10.4, 10.6, 10.7 exist under those numbers; both files are unchanged since `11d52a8`.
- Record: the five layers of the README at `30bd232` keep their ids and titles; Layer 6 is new; no item removed.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all pass. Elaboration of `Suggested.lean`: no messages; it has no declaration and no `sorry`, and its docstring names the three headlines as not statable at the pins, so there is nothing for the one-tactic probe and no signature to compare.
- Source locators: none in changed passages (the folder did not change); no library declaration needed opening.
- Changes outside the roadmap folders of this pull request: none.
- The pull request's text: the title, "What changes", "What does not change", the merge-order paragraph and the list of corrected sentences were read; none of the corrected sentences listed is in this folder, and this folder's deleted lines correct none. The quoted description is cut at "How it was ch…"; what follows was not read.

Overlap check: read ThetaFunctionsAndUnitsOfCMLattices (owns the formal group law of `y`, the ring `𝒪[[y]]` and the comparisons of `σ`, `θ`, complex multiplication and Chowla–Selberg; all cited here, none restated), WeilRepresentationsOnBanachSpacesOfData (owns the comparison with the Schrödinger model and the theta distribution; cited), DeterminantsOfThetaLiftChains (nothing shared), RiemannHypothesisForDirichletLFunctions, open revision, with ThetaChainsOnDefiniteUnitaryGroups (TaylorBoundsAndDepthsOnHeightTwoFormalGroups owns Legendre's bound, cited; nothing else shared).

Source independence: changed passages only; the folder has no changed passage since `11d52a8`, so 0 passages compared with 0 sources in this round; the earlier full review compared 6 passages and found no source wording. Katz 1981, Chowla–Selberg 1967 and Shimura 1971 could not be read. Largest share of locators: [ShortProof]; no layer was added, removed or reordered since the comparison that found the arrangement independent.

Research link: the change reads the route's objects on the classical theory of CM elliptic curves: Weierstrass's σ at a half-period, the formal group and the divisibility of its invariant derivatives (Katz 1981), Shimura's main theorem (1971), Chowla–Selberg (1967); the bounds sit beside Bannai–Kobayashi (2010). Rests on the README: overview, 5.2, 6.1, References.

## Not verifiable

- Katz (1981), *Divisibilities, congruences, and Cartier duality*: no legal copy found; the attribution in the *Origin:* line of 6.1 is unchecked.
- Chowla and Selberg (1967) and Shimura (1971), Theorem 5.4: not readable legally; the passages that cite them are unchanged.
- The end of the pull request's description, after the point where the quoted copy is cut: not read.

## Source issues

- none

## For the human reviewers

- Not tested: the three published texts that the revision cites (Katz 1981; Chowla–Selberg 1967; Shimura 1971, Theorem 5.4) could not be read legally, so their wording and locators were not compared with the text.
- Scope: every target "particular to this proof" takes [ShortProof] as its reference (README, References). It is a public Lean repository described as a formalisation of GRH, not a refereed publication. The revision adds no such target.
