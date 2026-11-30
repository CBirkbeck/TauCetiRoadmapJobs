# Review of AuxiliaryAlgebraAndAnalysisForThetaLifts (pull request #3298 at 9e43b4f)
Folder: `TauCetiRoadmap/ShortGRH/AuxiliaryAlgebraAndAnalysisForThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `7660caf` (the module docstring of `Suggested.lean`) and of the pull request's title and description against this head. Both small corrections of the previous review are repaired: the docstring now says that the seven results are one for each section of Layers 1–3 and that the two sections of Layer 4 are not headline results, and the description now states the supplier this roadmap gains. Every sentence of the title and description that concerns this roadmap agrees with the head. Accepted; no small correction and one format note, not blocking. Left for the human reviewers: the cited texts of Layer 4 that could not be read legally, and the stated merge order.

## N01 — Tamagawa (1963) is cited in the Origin of 4.2 without a locator

The Origin line of 4.2 (line 503) gives Tits by section (3.3.3) but Tamagawa's article only by title and year, here, in 2.2 and in the reference list. A theorem or page number would let a reader find the commutativity statement meant. Carried from the previous review; the README is unchanged.

## Previous findings

- The previous review, of `7660caf`, had no finding (no R01); its other remarks are accounted for here.
- C01 — repaired: the docstring reads "seven results, one for each section of Layers 1–3 (the two sections of Layer 4 compare 1.2 and 2.2 with the standard theory and are not headline results)".
- C02 — repaired: the description reads "AuxiliaryAlgebraAndAnalysisForThetaLifts gains one supplier, on main: SmoothRepresentationsOfLocalGroups (§§SR.1.1, SR.1.2, SR.4.1), in its 2.2 and 4.2", and names §§1.1, 2.3 of ModularCharactersAndBlocks in 4.1.
- N01 — not repaired: the Origin of 4.2 still cites Tamagawa by title and year only (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Docstring: "seven results, one for each section of Layers 1–3" | sections and overview bullets counted at the head | Layers 1, 2, 3 have 3 + 2 + 2 = 7 sections; the overview has 7 bullets (1.1–3.2); Layer 4 has 2 sections | true |
| Docstring: parts stated per section | declarations counted against the bullets | 2 + 1 + 1 + 1 + 3 + 2 + 2 = 12; the file elaborates with 12 `sorry` warnings | agrees |
| Docstring: "Layer 4 compares 1.2 and 2.2" (4.1 (a) for 1.2) | `C₂`, `ℓ = 2`, trivial and regular module | trivial: `Σ g τ g⁻¹ = 2τ = 0 ≠ id`, not projective; regular: `τ` = coefficient of 1 gives `id`, projective | 4.1 is a comparison of 1.2, as said |
| Docstring: Layer 4 and 2.2 (4.2 (b)) | `F^×`, `χ(ϖ) = 2`, `f = 1_{ϖO^×}` | `T_f v = χ(ϖ)v = 2v`; operator of `1_{Uϖ⁻¹U}` in the right action also `2v` | 4.2 is a comparison of 2.2, as said |
| Description: one supplier gained | citations at the merge base and at the head | base: no SmoothRepresentationsOfLocalGroups citation, ModularCharactersAndBlocks §3.1 only, AutomorphicFormsOnReductiveGroups §3.5 present; head: §§SR.1.1, SR.1.2, SR.4.1 in 2.2 and 4.2, §§1.1, 2.3 in 4.1 | description right |
| Description: 2.2 remark restricted to characteristic 0 | lines 281–282 and 534 of the README | "for `A = ℂ` and `F` of characteristic `0`" before the citation of §3.5 | description right |
| Description: four `Suggested.lean` files change, docstrings only | diff of the `.lean` files against the base | 4 files, 22 insertions, 2 deletions; here lines 8–10, inside the module docstring; 0 declarations added, removed or restated | description right |

The rows for the untouched statements stand as in the previous review, of `7660caf`.

- Change since `7660caf`: 3 insertions and 2 deletions, all in the module docstring of `Suggested.lean`; the README is unchanged, so every statement, Check, locator and citation is as the previous review read it.
- Title and description: the title (a last comparison layer in 22 roadmaps) agrees with the head, where Layer 4 is the last layer and the pull request changes 22 folders of the family; the sentences on this roadmap (the supplier, the 2.2 correction, the docstring, "no Lean declaration is added, removed or restated", "no numbered statement of the route is removed") were each checked against the diff from the merge base (0 headings removed, 3 added; Layers 1–3 keep ids and titles).
- Changes outside the roadmap folders of the family: none (the diff outside `TauCetiRoadmap/ShortGRH/` is empty, and no file directly in the family's folder changes).
- Cross-roadmap citations of the changed passage: none; the docstring names only the README's own sections 1.2, 2.2 and Layer 4, which exist at the head.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings, no error, no other warning. No declaration changed, so the comparison of the elaborated types with the README stands. The automatic checks all passed.
- Overlap check: read ShortGRH (the family index), GaloisRepresentationsOfUnitaryEigenforms and CongruencesOfTwistedThetaLifts; nothing shared. No open pull request changes this roadmap or drops an id it cites.
- Seeded sample: none of its nine targets falls in the changed passage; their statements are untouched.

Source independence: changed passages only; 1 passage (the three changed docstring lines) compared with 0 sources, since it cites none and describes the README's own sections; nothing shared; largest share [ShortProof], 7 of 13 locators, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered since `7660caf`). Serre (1977), Tits (1979) and Tamagawa (1963) could not be read.

Research link: Layers 1–3 are auxiliary inputs of [ShortProof], the formal proof of the Riemann hypothesis for Dirichlet L-functions that the ShortGRH family follows; Layer 4 relates 1.2 to Brauer's theory of the Cartan matrix (Serre 1977, Thm 35) and 2.2 to the spherical Hecke algebra and Gelfand's trick (Tits 1979; Tamagawa 1963). Rests on the README.

## Not verifiable

- Serre, *Linear Representations of Finite Groups* (1977), Theorem 35, cited in 1.2 and 4.1: paywalled; no legal copy in the sources cache.
- Tits, *Reductive groups over local fields* (Corvallis 1979), 3.3.3, cited in 2.2 and 4.2: no legal copy in the sources cache.
- Tamagawa, *On the zeta functions of a division algebra* (Ann. Math. 1963), cited in 2.2 and 4.2: paywalled, and cited without a locator (N01).
- The description is quoted to this review only up to a cut in its closing list of roadmaps; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- **Not tested:** the cited sources of Layer 4 (Serre 1977, Thm 35; Tits 1979, 3.3.3; Tamagawa 1963) could not be read legally, so the wording of 4.1 and 4.2 was not compared with them.
- **Merge order:** the description makes this pull request depend on another one (the `exclude_layers` key of the umbrella generator) merging first; without it the comparison layers would enter the GRH umbrella's goal.
