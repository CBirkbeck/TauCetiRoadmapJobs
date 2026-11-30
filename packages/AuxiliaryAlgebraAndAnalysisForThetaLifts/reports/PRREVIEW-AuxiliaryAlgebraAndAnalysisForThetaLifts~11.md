# Review of AuxiliaryAlgebraAndAnalysisForThetaLifts (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/AuxiliaryAlgebraAndAnalysisForThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since the head the previous review read (`9b3fcb6`, 0 lines), so this round read the pull request's title and description against the diff from the merge base and against this head. Every sentence that concerns this roadmap agrees with it: Layer 4 as the last, comparison layer; the one supplier gained; the two further sections of ModularCharactersAndBlocks cited in 4.1; the remark of 2.2 restricted to characteristic 0; and the docstring-only change of `Suggested.lean`. Accepted; no finding, no small correction, and one format note carried over, not blocking. Left for the human reviewers: the cited texts of Layer 4 that could not be read legally, and the stated merge order.

## N01 — Tamagawa (1963) is cited in the Origin of 4.2 without a locator

The Origin line of 4.2 (line 503) gives Tits by section (3.3.3) but Tamagawa's article only by title and year, as the reference list does. A theorem or page number would let a reader find the commutativity statement meant. Carried from the previous review; the README is unchanged.

## Previous findings

- The previous review, of `9b3fcb6`, had no finding (no R01) and no small correction; its one format note is accounted for here.
- N01 — not repaired: the Origin of 4.2 still reads "Tamagawa, *On the zeta functions of a division algebra*, 1963", with no theorem or page (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.2 (b), `T_f` is the right action of `h_{f^ι}` (the *In standard terms* paragraph of 2.2, which the description names) | `n = 1`, `G = F^×`, `K = O^×`, `f = 1_{ϖK}` | `T_f v = π(ϖ)v`; `v ∗ [Kϖ⁻¹K]`: only `g ∈ ϖ⁻¹K` contributes, `π(ϖ⁻¹)⁻¹v = π(ϖ)v`; `v ∗ [KϖK] = π(ϖ)⁻¹v` | agrees; the inversion is needed |
| 4.2 (d), the coefficient of `1_{KhK}` in `1_{KgK} ∗ 1_{Kg′K}` is `#{yK ⊆ KgK : y⁻¹h ∈ Kg′K}` | `n = 1`, `g = g′ = ϖ`, `h = ϖ²`, then `h = ϖ` | `(f ∗ f′)(ϖ²) = f(ϖ)f′(ϖ) = 1`, count `1` (`y = ϖ`); at `h = ϖ`: `f′(1) = 0`, count `0` | agrees |
| 4.2, closing example: `K·diag(t, 1)·K` over `ℂ[[t]]` is not a finite union of cosets | `n = 2`, `O = ℂ[[t]]` | cosets `gK` ↔ lattices `L` with `tO² ⊂ L ⊂ O²`, `O²/L ≅ ℂ`: the lines of `ℂ²`, `ℙ¹(ℂ)`, infinite; over `𝔽_q[[t]]`: `q + 1` | true |
| Description: the remark of 2.2 on AutomorphicFormsOnReductiveGroups §3.5 "is restricted to local fields of characteristic 0" | `F = 𝔽_q((t))` against `F` finite over `ℚ_p` | §3.5 on main is at finite places of a number field; the deleted base line read "Over a non-archimedean local field and with `A = ℂ`"; head lines 281–282 and 292–294 say characteristic `0` | description right |
| Description: "gains one supplier, on main: SmoothRepresentationsOfLocalGroups (§§SR.1.1, SR.1.2, SR.4.1), in its 2.2 and 4.2" | citations at the merge base and at the head | base: 0 lines name it; head: 12 lines, sections SR.1.1 ×4, SR.1.2 ×8, SR.4.1 ×4, in 2.2, 4.2 and the list of results taken; no other roadmap is newly cited | description right |
| Description: 4.1 "also cites two more sections of RepresentationTheory/ModularCharactersAndBlocks (§§1.1, 2.3), beside §3.1, which its 1.2 cites" | same | base: §3.1 once, in 1.2; head: §1.1 at lines 425, 491, 615, §2.3 at 429, 491, 615, §3.1 at 163, 174, 426, 615 | description right |
| Title: "a last layer … in 22 roadmaps" | folders changed against the merge base | 22 folders of the family changed, nothing outside them; here Layer 4, "Comparison with the standard theory", follows Layer 3 and is the last | title right |
| Description: "no Lean declaration is added, removed or restated; four `Suggested.lean` files change, in their module docstrings only"; that of this roadmap "says that the two sections of its Layer 4 are not among its headline results" | diff of `.lean` and `metadata.toml` files against the merge base | 0 `metadata.toml`, 4 `Suggested.lean`; here 3 lines added, 2 removed, all in the module docstring (lines 8–10) | description right |
| Description: "No numbered statement of the route is removed"; "No route section depends on a comparison section" (this folder) | headings at base and head; the deleted lines | 0 headings removed, 3 added (Layer 4, 4.1, 4.2); the 14 deleted README lines are rewordings in the summary, the remark on Higman's criterion in 1.2 and two closing remarks; 4.1 and 4.2 need 1.2 and 2.2, not the reverse | description right |

The rows for the untouched statements stand as in the previous review, of `9b3fcb6`.

- Change since `9b3fcb6`: none in the folder, none outside it.
- Title and description: 8 sentences or clauses bearing on this roadmap checked against the diff from the merge base (rows above); the general bullets (a last layer with proof routes; the *In standard terms* paragraphs, here in 1.2 and 2.2; the rewritten summary) agree with the head.
- Changes outside the roadmap folders of the family: none; no file directly in the family's folder changes.
- Cross-roadmap citations resolved on main: 7 (SmoothRepresentationsOfLocalGroups §SR.1.1, §SR.1.2, §SR.4.1; RepresentationTheory/ModularCharactersAndBlocks §1.1, §2.3, §3.1; AutomorphicFormsOnReductiveGroups §3.5), each heading read with the title the *Needs:* lines give it; §SR.1.2 on main states the same inversion (`1_{KaK}` acts as the right action of `[Ka⁻¹K]`).
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 12 `sorry` warnings, no error, no other warning; a single `import Mathlib`, no `set_option`. No declaration changed, so the comparison of the elaborated types with the README stands. The automatic checks all passed.
- Overlap check: read ShortGRH (the family index), GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts; nothing shared. No open pull request changes this roadmap or drops an id it cites.
- Seeded sample: the folder is unchanged, so none of its nine targets falls in a changed passage; source locators checked against the text this round: 0.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; largest share [ShortProof], 7 of 13 locators, as in the previous review; the arrangement was not compared again (no layer added, removed or reordered since `9b3fcb6`). Serre (1977), Tits (1979) and Tamagawa (1963) could not be read.

Research link: Layers 1–3 are auxiliary inputs of [ShortProof], the formal proof of the Riemann hypothesis for Dirichlet L-functions that the ShortGRH family follows; Layer 4 relates 1.2 to Brauer's theory of the Cartan matrix (Serre 1977, Thm 35) and 2.2 to the spherical Hecke algebra and Gelfand's trick (Tits 1979; Tamagawa 1963). Rests on the README.

## Not verifiable

- Serre, *Linear Representations of Finite Groups* (1977), Theorem 35, cited in 1.2 and 4.1: paywalled; no legal copy in the sources cache.
- Tits, *Reductive groups over local fields* (Corvallis 1979), 3.3.3, cited in 2.2 and 4.2: no legal copy in the sources cache.
- Tamagawa, *On the zeta functions of a division algebra* (Ann. Math. 1963), cited in 2.2 and 4.2: paywalled, and cited without a locator (N01).
- The description was available to this review only up to a cut inside its section on how it was checked; what follows the cut was not read.
- The description's sentence on the umbrella's counts with the `exclude_layers` key (131 areas, 181 roadmaps, 3,799 items) concerns a generator that is not on main; it was not recomputed.

## Source issues

- none

## For the human reviewers

- **Not tested:** the cited sources of Layer 4 (Serre 1977, Thm 35; Tits 1979, 3.3.3; Tamagawa 1963) could not be read legally, so the wording of 4.1 and 4.2 was not compared with them.
- **Merge order:** the description makes this pull request depend on another one (the `exclude_layers` key of the umbrella generator, absent from main) merging first; without it the comparison layers would enter the GRH umbrella's goal.
