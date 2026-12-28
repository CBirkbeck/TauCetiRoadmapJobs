# Review of HeckeStacksAndLocalShtukas (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is identical to the one the previous review accepted at `ff00df2` (0 changed lines), so this round read the pull request's title and description against this head and ran the checks again. The description's sentences that bear on this folder hold: only citations change in it (50 lines, each replacing an `AG2.6` layer citation by a section among §§AG2.6.11–AG2.6.14), and its counts of changed files and of classified fingerprint changes agree with the head. Accepted, with no finding, no small correction and no format note; one question about untouched text is carried over, and nothing is left for a human to decide.

## Questions for the author

- Untouched text (README, HS4.2, the last-but-one Check, line 2345, of which this pull request alters only the cited ids). The Check says the raw composite `annihilate′_V∘(γ,1)∘create_V` of `V ↦ T_V` acts on `χ` by `2`; the Check of AutomorphicGaloisRepresentationsPartII §AG2.6.13 on the same instance (`ℚ₁₁`, `ℓ=5`, `χ(11)=2`) gives `2⁻¹=3` for the raw action and `2` only for the normalized one. The README states the disagreement openly and both texts are on `main`. Which value is right? I could not decide it: the proof of FS Theorem IX.7.2 (p. 336) supports this README's direction `d ↦ d+1` for `G_m`, while the labelling of the target of `T_μ` by `B(G,μ)` in FS §IX.3 (p. 324) is what the supplier reads the other way. One of the two Checks should be corrected in a separate pull request.

## Previous findings

- none: the review of `ff00df2` had no finding, no small correction and no format note; its two earlier small corrections were already repaired there (lines 2570 and 182, 236, 597, 1223, 2313, 2345, 2367, 2429 read as it recorded).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| HS1.2 (l.584, 597): `T_V` restricted to `D_lis` is §AG2.6.12's `HeckeFunctor` | `G_m`, `V=χ_1`; shift for minuscule `μ` | README: degree `d↦d+1`, `d_μ=⟨2ρ,μ⟩`; supplier §AG2.6.12 at this head: `T_1` sends degree `d` to `d+1`, `d_μ=⟨2ρ,μ⟩` | agree | none |
| Headings §§AG2.6.11–AG2.6.14 cited on the 50 changed lines | supplier README at this head | four headings present with the titles the *Needs:* lines quote; supplier folder unchanged since `ff00df2` | agree | none |
| Description: “changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file” | diff against `main` at this head | 91 READMEs, 15 `Suggested.lean`, 1 record file; 107 files | agree | none |
| Description: “2469 sections in 86 roadmaps … 2421 editorial and 48 strengthened” | the record file, counted | 48 section entries, all strengthened; roadmap entries sum to 2421 sections; 86 distinct roadmaps | agree | none |
| Description: “In the other changed READMEs only citations change” (this folder) | folder diff against `b25317f` | 50 insertions, 50 deletions, README only; 0 headings and 0 Lean declarations added or removed | agree | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `ff00df2`.

Downstream use: not run (an incremental re-review; no statement changed).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| HS0.1 | AutomorphicGaloisRepresentationsPartII §§AG2.6.11, AG2.6.12 | yes | yes | curve and divisors; `HeckeModification` |
| HS0.2 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | bounded pieces |
| HS0 Dependencies | AutomorphicGaloisRepresentationsPartII §§AG2.6.11, AG2.6.12 | yes | yes | as HS0.1 |
| HS1.2 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | `HeckeFunctor`; recomputed above |
| HS1.3 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | fusion, monoidality |
| HS1.4 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | lisse values after pullback |
| HS1.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | adjunctions |
| HS1.7 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | duality |
| HS1.9 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | Weil actions |
| HS1 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | |
| HS2.9 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | `localShimuraTower` |
| HS2.10 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | tower, actions, period map |
| HS2 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | |
| HS3.4 | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.14 | yes | yes | functor; Hecke realization |
| HS3.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | compactness at pro-`p` level |
| HS3.8 | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | adjoint formula |
| HS3 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.6.14 | yes | yes | |
| HS4.1 | AutomorphicGaloisRepresentationsPartII §AG2.6.12 | yes | yes | finite-set family |
| HS4.2, HS4.3, HS4.5 | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | excursion operator; spectral action |
| HS4.7 | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.13 | yes | yes | functor; finite wild level |
| HS4 Dependencies | AutomorphicGaloisRepresentationsPartII §§AG2.6.12, AG2.6.13 | yes | yes | |
| the same sections | their other supplier items (RelativeFarguesFontaine, GeometricSatakeAndFusion, BunGAndNewtonStrata, VStackSheavesAndLisseCategories, DiamondsAndVStacks, VectorBundlesAndIsocrystals, DiamondSixOperations, EnhancedDerivedSheaves, SmoothRepresentationsOfLocalGroups, ReductiveGroups, ClassFieldTheory, LanglandsParameterStacks, EndoscopicTransferAndUnitaryTraceComparison, AdicEtaleGeometry, AdicSpacesPartII) | yes | yes | items not changed by this pull request; those supplier folders are unchanged since `ff00df2` except one sentence naming a library declaration in AdicSpacesPartII Layer R0, which this README's use does not touch; rows as in the review of `ff00df2` |

- Change since `ff00df2`: 0 lines in the folder; the head's README (2842 lines), `Suggested.lean` (38 lines, no declaration) and `metadata.toml` (`core = true`) are as that review read them.
- Cross-roadmap citations resolved at this head: the four AG2.6 section headings read in the supplier; the section check reports none unresolved.
- Seeded sample: BunGAndNewtonStrata, VStackSheavesAndLisseCategories and AutomorphicGaloisRepresentationsPartII citations fall in unchanged text whose supplier folders are unchanged since `ff00df2`; the integral tensor generator (HS1.0) and solid-dual Demazure generation (HS1.1) are untouched; all stand as verified there. No locator of the README is flagged as unverified.
- Library declarations opened: none; `Suggested.lean` declares nothing, so no signature comparison or one-tactic probe applies.
- Dependency check: `depcheck: 167 roadmaps, 1149 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: exit 0, no output. The worker's automatic checks all passed at this head. Changes outside the listed roadmap folders: the fingerprint-change record only.
- Duplication and overlaps: no layer or item removed or retitled against the merge base (5 layers on both sides). One other open pull request changes this roadmap and merges cleanly with this one; no id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids. The ids two pull requests add to other roadmaps (AdicSpacesPartII §R0.23, ReductiveGroups §3A.8, SchemeAndStackFoundations §§0.32–0.34) are not cited by this README.
- Filed text: none found.

Overlap check: read IgusaVarietiesAndTorsionConcentration, BunGAndNewtonStrata, GeometricSatakeAndFusion; `B(G,μ)` and the strata of `Bun_G` are BunGAndNewtonStrata's, local Hecke stacks and Satake are GeometricSatakeAndFusion's, the global Hecke functor is AutomorphicGaloisRepresentationsPartII's; all are cited here, nothing shared.

Source independence: changed passages only; no passage changed since `ff00df2`, so 0 passages were compared with 0 sources; largest share FS, 54 of 134 bracketed citations; arrangement not compared, since no layer is added, removed or reordered.

Research link: per the README's Summary and sources, the roadmap states the Hecke action of Fargues–Scholze (Geometrization of the local Langlands correspondence, Chapter IX) on sheaves on `Bun_G`, and the towers and cohomology of local Shimura varieties of Scholze–Weinstein (Berkeley Lectures, 2020) and Pappas–Rapoport (2024, 2026); AdmissiblePairsAndPadicHodgeStructures and ShimuraVarietiesPartII consume it.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Fargues–Scholze, Astérisque (Société Mathématique de France, 2026; Crossref record 10.24033/ast.1270); Scholze–Weinstein, Berkeley Lectures on p-adic Geometry (Princeton University Press, 2020; Crossref record). No cited manuscript is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the worker's fingerprint report could not be made at this head (the head conflicts with the branch it merges into), so the entry for this roadmap was not checked; only its counts were compared with the description.
- Which of the two values of the raw excursion on the `ℚ₁₁` instance is right (the question above): the two passages of FS point opposite ways.

## Source issues

- none

## For the human reviewers

- none
