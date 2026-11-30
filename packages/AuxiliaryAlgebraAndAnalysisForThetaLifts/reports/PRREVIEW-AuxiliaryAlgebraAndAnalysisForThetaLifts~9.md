# Review of AuxiliaryAlgebraAndAnalysisForThetaLifts (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/AuxiliaryAlgebraAndAnalysisForThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `9e43b4f` (0 lines), so this round read the pull request's title and description against this head. Every sentence that concerns this roadmap agrees with the head: the last comparison layer, the one supplier gained, the two further sections of ModularCharactersAndBlocks cited in 4.1, the restriction of the remark of 2.2 to characteristic 0, and the docstring-only change of `Suggested.lean`. Accepted; no small correction and one format note, carried over and not blocking. Left for the human reviewers: the cited texts of Layer 4 that could not be read legally, and the stated merge order.

## N01 — Tamagawa (1963) is cited in the Origin of 4.2 without a locator

The Origin line of 4.2 (line 503) gives Tits by section (3.3.3) but Tamagawa's article only by title and year, here, in 2.2 (line 245) and in the reference list. A theorem or page number would let a reader find the commutativity statement meant. Carried from the previous review; the README is unchanged.

## Previous findings

- The previous review, of `9e43b4f`, had no finding (no R01) and no small correction; its one format note is accounted for here.
- N01 — not repaired: the Origin of 4.2 still reads "Tamagawa, *On the zeta functions of a division algebra*, 1963", with no theorem or page (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.2 (a), `T_{f∗f′} = T_f∘T_{f′}`, which the description's sentence on 2.2 and 4.2 rests on | `n = 1`, `G = F^×`, `K = O^×`, `f = 1_{ϖK}`, `f′ = 1_{ϖ²K}` | `(f∗f′)(x) = f′(ϖ⁻¹x)`, so `f∗f′ = 1_{ϖ³K}`; `T_f T_{f′} v = π(ϖ)π(ϖ²)v = π(ϖ³)v = T_{f∗f′}v` | agrees |
| 4.2 (a), order of the convolution | general `G`, term of `(gK, hK)` | `T_f T_{f′}v` has term `f(g)f′(h)π(gh)v`; with `x = gh`, `f(g)f′(g⁻¹x)` is the term of `(f∗f′)(x)` | agrees, no reversal |
| Description: the remark of 2.2 on AutomorphicFormsOnReductiveGroups §3.5 "is restricted to local fields of characteristic 0" | `F = 𝔽_q((t))` against `F` finite over `ℚ_p` | §3.5 on main is at finite places of a number field; `𝔽_q((t))` is no such completion, every finite extension of `ℚ_p` is; lines 281–282, 293, 534 say characteristic `0` | description right |
| Description: "gains one supplier, on main: SmoothRepresentationsOfLocalGroups (§§SR.1.1, SR.1.2, SR.4.1), in its 2.2 and 4.2" | citations at the merge base and at the head | base: 0 citations; head: 12, at lines 275–289 (2.2), 519–580 (4.2) and 618 (list of results taken); the three headings exist on main | description right |
| Description: 4.1 "also cites two more sections of RepresentationTheory/ModularCharactersAndBlocks (§§1.1, 2.3), beside §3.1, which its 1.2 cites" | same | base: §3.1 only (1 line); head: §1.1 at 425, 491, 615, §2.3 at 429, §3.1 at 163, 174, 426; headings 1.1, 2.3, 3.1 exist on main | description right |
| Title: "a last layer … in 22 roadmaps" | folders changed against the base; last layer of each README of the family | 22 folders changed; 22 READMEs end their layers with "Comparison with the standard theory"; here Layer 4 is last | title right |
| Description: "No `metadata.toml` is touched, and no Lean declaration is added, removed or restated; four `Suggested.lean` files change, in their module docstrings only" | diff of `.lean` and `.toml` files against the base | 0 `metadata.toml`; 4 `.lean` files, 22 insertions, 2 deletions; here 3 insertions, 2 deletions inside the module docstring, 0 declarations touched | description right |
| Description: "No numbered statement of the route is removed" (this folder) | headings at the merge base and at the head | 0 removed, 3 added (Layer 4, 4.1, 4.2); Layers 1–3 and sections 1.1–3.2 keep ids and titles | description right |

The rows for the untouched statements stand as in the previous review, of `9e43b4f`.

- Change since `9e43b4f`: none in the folder. Outside it, two READMEs of the same pull request changed (CompositeThetaLiftsAndShortForms, 4 lines; CrystallineRepresentationsAndKisinModules, 7 lines); neither changed passage names this roadmap.
- Title and description: 8 sentences or clauses bearing on this roadmap checked against the diff from the merge base (rows above); the general bullets (*In standard terms* paragraphs, here in 1.2 and 2.2; the rewritten summary, here lines 14–45) agree with the head.
- Changes outside the roadmap folders of the family: none (the diff outside `TauCetiRoadmap/ShortGRH/` is empty, and no file directly in the family's folder changes).
- Cross-roadmap citations resolved on main: 7 (SmoothRepresentationsOfLocalGroups §SR.1.1, §SR.1.2, §SR.4.1; RepresentationTheory/ModularCharactersAndBlocks §1.1, §2.3, §3.1; AutomorphicFormsOnReductiveGroups §3.5).
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings, no error, no other warning. No declaration changed, so the comparison of the elaborated types with the README stands. The automatic checks all passed.
- Overlap check: read ShortGRH (the family index), GaloisRepresentationsOfUnitaryEigenforms and CongruencesOfTwistedThetaLifts; nothing shared. No open pull request changes this roadmap or drops an id it cites.
- Seeded sample: the folder is unchanged, so none of its nine targets falls in a changed passage; source locators checked against the text this round: 0.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; largest share [ShortProof], 7 of 13 locators, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered since `9e43b4f`). Serre (1977), Tits (1979) and Tamagawa (1963) could not be read.

Research link: Layers 1–3 are auxiliary inputs of [ShortProof], the formal proof of the Riemann hypothesis for Dirichlet L-functions that the ShortGRH family follows; Layer 4 relates 1.2 to Brauer's theory of the Cartan matrix (Serre 1977, Thm 35) and 2.2 to the spherical Hecke algebra and Gelfand's trick (Tits 1979; Tamagawa 1963). Rests on the README.

## Not verifiable

- Serre, *Linear Representations of Finite Groups* (1977), Theorem 35, cited in 1.2 and 4.1: paywalled; no legal copy in the sources cache.
- Tits, *Reductive groups over local fields* (Corvallis 1979), 3.3.3, cited in 2.2 and 4.2: no legal copy in the sources cache.
- Tamagawa, *On the zeta functions of a division algebra* (Ann. Math. 1963), cited in 2.2 and 4.2: paywalled, and cited without a locator (N01).
- The description is quoted to this review only up to a cut in its closing list of roadmaps; what follows the cut was not read.
- The description's sentence on the umbrella's counts with the `exclude_layers` key (131 areas, 181 roadmaps, 3,799 items) concerns a generator that is not on main; it was not recomputed.

## Source issues

- none

## For the human reviewers

- **Not tested:** the cited sources of Layer 4 (Serre 1977, Thm 35; Tits 1979, 3.3.3; Tamagawa 1963) could not be read legally, so the wording of 4.1 and 4.2 was not compared with them.
- **Merge order:** the description makes this pull request depend on another one (the `exclude_layers` key of the umbrella generator, absent from main) merging first; without it the comparison layers would enter the GRH umbrella's goal.
