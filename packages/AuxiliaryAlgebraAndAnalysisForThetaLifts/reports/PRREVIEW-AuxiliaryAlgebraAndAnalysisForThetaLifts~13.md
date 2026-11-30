# Review of AuxiliaryAlgebraAndAnalysisForThetaLifts (pull request #3298 at c985849)
Folder: `TauCetiRoadmap/ShortGRH/AuxiliaryAlgebraAndAnalysisForThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since the head the previous review read (`9b3fcb6`, 0 lines), so this round read the pull request's title and the whole of its description against the diff from the merge base and against this head. Every sentence that concerns this roadmap agrees with it: Layer 4 as the last, comparison layer; the one supplier gained; the two further sections of ModularCharactersAndBlocks cited in 4.1; the remark of 2.2 restricted to characteristic 0; the docstring-only change of `Suggested.lean`, now one of five. Accepted; no finding, one small correction (a count in the description) and one format note carried over, neither blocking. Left for the human reviewers: the cited texts of Layer 4 that could not be read legally, and the stated merge order.

## C01 — The description counts 247 paragraphs "In standard terms"; the head has 243

The second paragraph of the description says that the existing sections "gain paragraphs "In standard terms" (247 in all)". At this head the bold label `**In standard terms.**` occurs 247 times in the 22 READMEs, but four of those are sentences of a Conventions or scope section that mention the label ("A paragraph beginning **In standard terms.**, after the statement of a section …": this roadmap's line 56, and one each in WeilRepresentationsOnBanachSpacesOfData, ZeroFreeRegionsAndPrimesInShortWindows and CongruencesOfTwistedThetaLifts). The paragraphs that begin with the label number 243 (in this roadmap two, in 1.2 and 2.2). The other count of that sentence is right: the comparison layers have 122 sections. The description would read "(243 in all)".

## N01 — Tamagawa (1963) is cited in the Origin of 4.2 without a locator

The Origin line of 4.2 (lines 502–503) gives Tits by section (3.3.3) but Tamagawa's article only by title and year, as the reference list does. A theorem or page number would let a reader find the commutativity statement meant. Carried from the previous reviews; the README is unchanged.

## Previous findings

- The previous review, of `9b3fcb6`, had no finding (no R01) and no small correction; its one format note is accounted for here.
- N01 — not repaired: the Origin of 4.2 still reads "Tamagawa, *On the zeta functions of a division algebra*, 1963", with no theorem or page (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.1 (a), which the description gives as "Higman's trace condition is projectivity" | `Δ = 1`; `Δ = ℤ/ℓ` with `P = 𝔽_ℓ` trivial and `P = 𝔽_ℓ[Δ]` | `Δ = 1`: `τ = id`, all modules free. Trivial `P`: `Σ gτg⁻¹ = ℓτ = 0 ≠ id`, not projective. Regular `P`, `τ` = coefficient at `e`: sum sends `h ↦ h` | agrees in all three |
| 4.1 (c), (d), "1.2 follows from the non-singularity of Cartan matrices" | `ℓ = 2`, `Δ = ℤ/2`, `z` the generator; then `z = 1` | `C_k = (2)`, `det = 2 ≠ 0`; `z − 1` nilpotent on every module, so `𝒞 = {0}`, `Irr_z` empty, 1.2 holds emptily; same for `z = 1` (README's own closing case) | consistent |
| 4.2 (b), `T_f v = v ∗ h_{f^ι}`; description: "identified, over a non-archimedean local field, with the spherical Hecke algebra" | `n = 1`, `f = 1_{ϖK}` | `T_f v = π(ϖ)v`; right action of `[Kϖ⁻¹K]`: only `g ∈ ϖ⁻¹K`, `π(ϖ⁻¹)⁻¹v = π(ϖ)v`; `[KϖK]` would give `π(ϖ)⁻¹v` | agrees; (b) is stated for a local field only, as the description says |
| Description: "gains one supplier, on main: SmoothRepresentationsOfLocalGroups (§§SR.1.1, SR.1.2, SR.4.1), in its 2.2 and 4.2" | roadmap citations at the merge base and at the head | base: 13 cited sections of 11 roadmaps, none of SmoothRepresentationsOfLocalGroups; head: the same 13 plus SR.1.1, SR.1.2, SR.4.1 and ModularCharactersAndBlocks §1.1, §2.3; no section added by a sibling in this pull request is cited | description right and complete |
| Description: 2.2 remark "restricted to local fields of characteristic 0" | deleted base line against head lines 282, 292, 534 | base: "Over a non-archimedean local field and with `A = ℂ`"; head: "of characteristic `0`" at all three places | description right |
| Description: "no Lean declaration is added, removed or restated; five `Suggested.lean` files change, in their module docstrings only"; this one "says that the two sections of its Layer 4 are not among its headline results" | diff of every `.lean` and `metadata.toml` against the merge base | 0 `metadata.toml`; 5 `Suggested.lean`, every hunk above the closing line of the module docstring (here lines 8–10 of a docstring ending at line 29) | description right |
| Title and summary: "a last layer … in 22 roadmaps"; "122 sections in all"; "247 in all" | folders changed; headings under each comparison layer; occurrences of the label | 22 folders, nothing outside them; 122 `###` headings under the 22 comparison layers (2 here); label 247 times, 243 beginning a paragraph | title and 122 right; 247 is C01 |
| Description: "No numbered statement of the route is removed"; "No route section depends on a comparison section" (this folder) | headings at base and head; *Needs:* lines | 0 headings removed, 3 added (Layer 4, 4.1, 4.2); 4.1 needs 1.2, 4.2 needs 2.2; Layers 1–3 name 4.1 only in remarks and *In standard terms* paragraphs | description right |

The rows for the untouched statements stand as in the previous review, of `9b3fcb6`.

- Change since `9b3fcb6`: none in the folder; 8 files of 7 sibling folders changed, each with a review of its own; no file outside the 22 folders and none directly in the family's folder.
- Title and description: read in full as they stand on the pull request (head `c985849`); 9 sentences or clauses bearing on this roadmap checked (rows above).
- Cross-roadmap citations: the 7 that the change adds (SmoothRepresentationsOfLocalGroups §SR.1.1, §SR.1.2, §SR.4.1; ModularCharactersAndBlocks §1.1, §2.3, §3.1; AutomorphicFormsOnReductiveGroups §3.5) are unchanged since the previous review resolved them on main; none is dropped by an open pull request.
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
- The description's sentence on the umbrella's counts with the `exclude_layers` key (102 areas, 149 roadmaps and 2,705 items against 131, 181 and 3,799) concerns a generator that is not on main; it was not recomputed.

## Source issues

- none

## For the human reviewers

- **Not tested:** the cited sources of Layer 4 (Serre 1977, Thm 35; Tits 1979, 3.3.3; Tamagawa 1963) could not be read legally, so the wording of 4.1 and 4.2 was not compared with them.
- **Merge order:** the description makes this pull request depend on another one (the `exclude_layers` key of the umbrella generator, absent from main) merging first; without it the comparison layers would enter the GRH umbrella's goal.
