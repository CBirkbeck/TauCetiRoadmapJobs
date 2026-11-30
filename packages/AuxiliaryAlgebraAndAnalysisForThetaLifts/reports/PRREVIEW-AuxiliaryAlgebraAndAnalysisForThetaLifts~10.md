# Review of AuxiliaryAlgebraAndAnalysisForThetaLifts (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/AuxiliaryAlgebraAndAnalysisForThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review read (`9b3fcb6`, 0 lines), so this round read the pull request's title and description against this head. Every sentence that concerns this roadmap agrees with it: the last comparison layer (Layer 4), the one supplier gained, the two further sections of ModularCharactersAndBlocks cited in 4.1, the restriction of the remark of 2.2 to characteristic 0, and the docstring-only change of `Suggested.lean`. Accepted; no finding, no small correction, and one format note carried over, not blocking. Left for the human reviewers: the cited texts of Layer 4 that could not be read legally, and the stated merge order.

## N01 — Tamagawa (1963) is cited in the Origin of 4.2 without a locator

The Origin line of 4.2 (line 503) gives Tits by section (3.3.3) but Tamagawa's article only by title and year, as do 2.2 (line 245) and the reference list. A theorem or page number would let a reader find the commutativity statement meant. Carried from the previous review; the README is unchanged.

## Previous findings

- The previous review, of `9b3fcb6`, had no finding (no R01) and no small correction; its one format note is accounted for here.
- N01 — not repaired: the Origin of 4.2 still reads "Tamagawa, *On the zeta functions of a division algebra*, 1963", with no theorem or page (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.2 (b), `T_f v = v ∗ h_{f^ι}`: the operator of the indicator of `KgK` is the right action of `[Kg⁻¹K]` (cited by the *In standard terms* paragraph of 2.2, which the description names) | `n = 1`, `G = F^×`, `K = O^×`, `f = 1_{ϖK}` | `T_f v = π(ϖ)v`. `v ∗ [Kϖ⁻¹K] = Σ_{Kg} h(K, gK)π(g)⁻¹v`, nonzero only for `g ∈ ϖ⁻¹K`: `π(ϖ⁻¹)⁻¹v = π(ϖ)v`. With `[KϖK]`: `π(ϖ)⁻¹v` | agrees; the inversion is needed |
| Description: the remark of 2.2 on AutomorphicFormsOnReductiveGroups §3.5 "is restricted to local fields of characteristic 0" | `F = 𝔽_q((t))` against `F` finite over `ℚ_p` | §3.5 on main is at a finite place `v` of a number field; `𝔽_q((t))` is no such completion; base line 237 had no restriction, head lines 281–282, 292–294, 534 say characteristic `0` | description right |
| Description: "gains one supplier, on main: SmoothRepresentationsOfLocalGroups (§§SR.1.1, SR.1.2, SR.4.1), in its 2.2 and 4.2" | citations at the merge base and at the head | base: 0 citations; head: SR.1.1 ×4, SR.1.2 ×6, SR.4.1 ×2, in 2.2, 4.2 and the list of results taken; every other roadmap cited at the head is cited at the base | description right |
| Description: 4.1 "also cites two more sections of RepresentationTheory/ModularCharactersAndBlocks (§§1.1, 2.3), beside §3.1, which its 1.2 cites" | same | base: §3.1 once, in 1.2; head: §1.1 ×3, §2.3 ×1, §3.1 ×3; headings 1.1, 2.3, 3.1 exist on main | description right |
| Title: "a last layer … in 22 roadmaps" | folders changed against the base | 22 folders of the family changed; here Layer 4, "Comparison with the standard theory", is the last layer | title right |
| Description: "No `metadata.toml` is touched, and no Lean declaration is added, removed or restated; four `Suggested.lean` files change, in their module docstrings only"; "That of AuxiliaryAlgebraAndAnalysisForThetaLifts says that the two sections of its Layer 4 are not among its headline results" | diff of `.lean` and `.toml` files against the base | 0 `metadata.toml`; 4 `Suggested.lean`; here 3 insertions and 2 deletions, all inside the module docstring (lines 8–10), 0 declarations touched | description right |
| Description: "No numbered statement of the route is removed"; "No route section depends on a comparison section" (this folder) | headings at base and head; *Needs:* lines of 1.1–3.2 | 0 headings removed, 3 added (Layer 4, 4.1, 4.2); the 14 deleted README lines are rewordings of the summary, of the remark on Higman's criterion and of the two closing remarks; no *Needs:* line of Layers 1–3 names 4.1 or 4.2 | description right |

The rows for the untouched statements stand as in the previous review, of `9b3fcb6`.

- Change since `9b3fcb6`: none in the folder, none outside it.
- Title and description: 8 sentences or clauses bearing on this roadmap checked against the diff from the merge base (rows above); the general bullets (the last layer with proof routes; the *In standard terms* paragraphs, here in 1.2 and 2.2; the notes on names, here "Higman's criterion" in 1.2 and "block" in 4.1; the rewritten summary) agree with the head.
- Changes outside the roadmap folders of the family: none (the diff outside `TauCetiRoadmap/ShortGRH/` is empty, and no file directly in the family's folder changes).
- Cross-roadmap citations resolved on main: 7 (SmoothRepresentationsOfLocalGroups §SR.1.1, §SR.1.2, §SR.4.1; RepresentationTheory/ModularCharactersAndBlocks §1.1, §2.3, §3.1; AutomorphicFormsOnReductiveGroups §3.5); the formula of the right action in §SR.1.2 was read on main and agrees with the one 4.2 quotes.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings, no error, no other warning. No declaration changed, so the comparison of the elaborated types with the README stands. The automatic checks all passed.
- Overlap check: read ShortGRH (the family index), GaloisRepresentationsOfUnitaryEigenforms and CongruencesOfTwistedThetaLifts; nothing shared. No open pull request changes this roadmap or drops an id it cites.
- Seeded sample: the folder is unchanged, so none of its nine targets falls in a changed passage; source locators checked against the text this round: 0.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; largest share [ShortProof], 7 of 13 locators, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered since `9b3fcb6`). Serre (1977), Tits (1979) and Tamagawa (1963) could not be read.

Research link: Layers 1–3 are auxiliary inputs of [ShortProof], the formal proof of the Riemann hypothesis for Dirichlet L-functions that the ShortGRH family follows; Layer 4 relates 1.2 to Brauer's theory of the Cartan matrix (Serre 1977, Thm 35) and 2.2 to the spherical Hecke algebra and Gelfand's trick (Tits 1979; Tamagawa 1963). Rests on the README.

## Not verifiable

- Serre, *Linear Representations of Finite Groups* (1977), Theorem 35, cited in 1.2 and 4.1: paywalled; no legal copy in the sources cache.
- Tits, *Reductive groups over local fields* (Corvallis 1979), 3.3.3, cited in 2.2 and 4.2: no legal copy in the sources cache.
- Tamagawa, *On the zeta functions of a division algebra* (Ann. Math. 1963), cited in 2.2 and 4.2: paywalled, and cited without a locator (N01).
- The description is quoted to this review only up to a cut in its section on how it was checked; what follows the cut was not read.
- The description's sentence on the umbrella's counts with the `exclude_layers` key (131 areas, 181 roadmaps, 3,799 items) concerns a generator that is not on main; it was not recomputed.

## Source issues

- none

## For the human reviewers

- **Not tested:** the cited sources of Layer 4 (Serre 1977, Thm 35; Tits 1979, 3.3.3; Tamagawa 1963) could not be read legally, so the wording of 4.1 and 4.2 was not compared with them.
- **Merge order:** the description makes this pull request depend on another one (the `exclude_layers` key of the umbrella generator, absent from main) merging first; without it the comparison layers would enter the GRH umbrella's goal.
