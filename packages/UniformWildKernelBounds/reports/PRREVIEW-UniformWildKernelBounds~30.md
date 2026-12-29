# Review of UniformWildKernelBounds (pull request #4629 at 5ec944d)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/UniformWildKernelBounds/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `84083f4`, with the title and description read against this head. The change repairs the previous small correction: the five citations that named one section of AutomorphicGaloisRepresentationsPartII by its layer now name §AG2.2.3, §AG2.5.3 and §AG2.5.12, and each of these sections exists on main under the title quoted and states what the passage takes from it. The description agrees with the head for this folder. Accepted, with no finding, one small correction and no format note: the route of 4.8(0) applies a comparison stated for conjugate self-dual representations to a polarized one without naming the twist. Nothing is left for a human to decide.

## C01 — The route of 4.8(0) applies §AG2.5.3, stated for conjugate self-dual representations, to a polarized `π` without naming the twist

An implementer who opens the cited section finds a hypothesis that the `π` of 4.8(0) does not satisfy as stated, and the needs line of 4.8 does not lead to the section that bridges the two. In 4.8(0) (line 3403) `π` is "a regular algebraic polarized cuspidal `π` of `GL_n(𝔸_F)` (conjugate self-dual up to a twist …)", and in 4.8(c) the representation is polarized with multiplier `θ`. The route (line 3442) takes the Weil–Deligne parameter of `π_w`, with its monodromy, from AutomorphicGaloisRepresentationsPartII §AG2.5.3, whose statement is for "regular algebraic CSD cuspidal `π`" over a CM field. The passage from one to the other is the twist of §AG2.2.3 (`π ⊗ ψ⁻¹∘det` is conjugate self-dual and `r = r₀ ⊗ r(ψ)`; both sides of the comparison at `w` are multiplied by the same character). The route of 4.4 names this step for the same purpose (line 3113); the route of 4.8(0) does not, and the needs line of 4.8 lists AG2.0, AG2.5 and AG2.6 but not AG2.2. No statement changes.

The smallest change would be a clause in the route of 4.8(0), "after the twist of AutomorphicGaloisRepresentationsPartII §AG2.2.3", and that section on the needs line of 4.8.

## Previous findings

- The previous review raised no finding. Its small correction C01 (five single-section citations left as layer citations) is repaired: lines 3113, 3115, 3442, 4037 and 4114 now read §AG2.2.3, §AG2.5.12, §AG2.5.3, §AG2.5.3 and §AG2.2.3.

## Verified sound

| Statement (changed citation) | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 4.4 route, §AG2.2.3 | `n = 4`, `L` CM, `π` polarized with multiplier `χ` | supplier: `ψψ^c = χ∘N`, `π ⊗ ψ⁻¹∘det` conjugate self-dual; eigenvalues at `s` all scaled by `ψ⁻¹(s)`, ratios unchanged | covers the use; free ratios survive the twist |
| 4.4 route, §AG2.5.12 | `n = 4`, `v ∣ ℓ`, twisted form | supplier: conjugate self-dual cuspidal over CM, every finite place, Corollary 5.9 for `n ≥ 2`; `4 ≥ 2`, "above `ℓ`" ⊂ "all finite" | covers the use |
| 4.8(0) route, §AG2.5.3 | `n = 3` (4.8(a), (b)), `n = 4` (4.8(c)), `w ∤ ℓ` | supplier: CM, conjugate self-dual, `v ∤ ℓ`, with `N`; README: polarized; `r(I_w)` finite gives `N = 0` on both sides | holds after the twist of §AG2.2.3 (C01) |
| Scope, §AG2.5.3 | — | same title and section as the route of 4.8(0); scope says "away from `ℓ`", supplier says `v ∤ ℓ` | consistent |
| Contract, §AG2.2.3 | — | title in the contract equals the heading of §AG2.2.3 on main, word for word | holds |

The rows for the statements the change does not touch stand as in the previous review, of `84083f4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 route | AutomorphicGaloisRepresentationsPartII §AG2.2.3 | yes, on main and at this head | yes | *Twisting an essentially self-dual form into unitary type*; CM, polarized pair |
| 4.4 route | AutomorphicGaloisRepresentationsPartII §AG2.5.12 | yes | yes | *Temperedness of regular unitary-type cuspidal forms*; all finite places |
| 4.4 needs | BernoulliBoundsForClassGroupEigenspaces §6.17; ArithmeticGaloisDuality R02.5.1; LocalGaloisDeformationRings §§1.7, 1.9 | yes | yes | headings found on main: twisted Sha groups; Greenberg–Wiles formula; ordinary representations, ordinary flag scheme |
| 4.4 needs | AutomorphicGaloisRepresentationsPartII AG2.2, AG2.5, AG2.6; ModularityAndLanglandsExtensions §2.43 | yes | yes | the three layers hold the sections the route names; §2.43 is Theorem 5.5.2 |
| 4.8(0) route | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes | yes, for conjugate self-dual `π` | *Caraiani's full away-prime compatibility*; the polarized case needs §AG2.2.3 (C01) |
| 4.8 needs | AutomorphicGaloisRepresentationsPartII AG2.0, AG2.5, AG2.6; ModularityAndLanglandsExtensions §2.43 | yes | yes | AG2.2 is not listed (C01) |
| 4.8 needs | SmoothRepresentationsOfLocalGroups SR.1.4, SR.2.1–SR.2.3, SR.5.2; GL2AutomorphicRepresentationsAndTransfer R17.6.4 | yes | yes | ids found on main; content as opened in the review of `84083f4`, both unchanged by this pull request |
| Scope | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes | yes | as for 4.8(0) |
| Contracts | AutomorphicGaloisRepresentationsPartII §AG2.2.3 | yes | yes | as for 4.4 |

- Cited sections opened on main: AutomorphicGaloisRepresentationsPartII §§AG2.2.3, AG2.5.3, AG2.5.12 (statement, standing hypotheses and needs of each), and §AG2.5.17 for the polarized comparison away from `ℓ`. The three headings stand at the same lines at this head; the pull request does not change that README.
- Cross-roadmap citations resolved: the 5 changed citations and the 17 ids of the needs lines of 4.4 and 4.8, across 8 roadmaps; all found.
- Seeded sample: of the fifteen targets only 4.8 contains a changed line; that line cites a supplier section and no source locator. The other fourteen lie in text the change does not affect.
- Source locators checked against a text: 0 (no changed passage carries one). Library declarations opened: 0 (the change names none).
- Title and description read against the head: the pull request changes 91 READMEs, 15 `Suggested.lean` files and one classification file against main, as the description says; in this folder 30 lines change, all citations, no heading and no declaration, as "only citations change" says; the remaining citations by title that name a layer (the entries AG2.0, AG2.3, AG2.5 and AG2.6 of the supplier contract) are of the kind the description says still name the layer.
- Automatic checks: all passed for the worker. Dependency check: `depcheck: 169 roadmaps, 1195 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, no messages. The file is unchanged and declares nothing, so there is nothing to `#check` or probe.
- Files outside the folder: 90 other READMEs and 15 `Suggested.lean` files, each in a roadmap folder that is this pull request's own, and its fingerprint-change record; nothing else.
- Filed text: none found.

Overlap check: read HeckeIdealsAndTaylorWilesRelations, ReducibilityIdealsAndUltrafilterPatching, BernoulliBoundsForClassGroupEigenspaces; nothing shared. The change adds no object, and no cited id is dropped or defined only by an open revision. Of the two other open pull requests that change this folder, one merges cleanly with this head and the other conflicts with this pull request only in other folders.

Source independence: changed passages only; 5 passages compared with 0 sources, since each holds only a roadmap section id beside an unchanged title; none shared. Largest share of the locators: [FormalProof], file-and-declaration locators throughout. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the window theorem (7.4–7.6) bounds étale wild kernels of abelian fields uniformly, and CongruenceModulesOfThetaLifts consumes it in the family's route to the Riemann hypothesis for Dirichlet L-functions ([FormalProof]). Its tools extend Skinner–Wiles (1999), with Ferrero–Washington (1979) and Soulé. Rests on the README's Summary, Downstream consumers and References.

Scope: mainstream mathematics — the pull request revises a roadmap on main and adds no section, target or source here (citation ids only), so the check passes on what it adds. Field: algebraic number theory. The headline bounds rest on [FormalProof], an unrefereed Lean formalisation; no venue was verified this round.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report could be made for this head, because it conflicts with the branch it merges into and there is no merge to check; the kinds in `goals/fingerprint-changes/section-remaining-layers.toml` were not checked.
- [FormalProof] and the other sources of the sampled targets were not opened: no changed line cites them.

## Source issues

- none

## For the human reviewers

- none
