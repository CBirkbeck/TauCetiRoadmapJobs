# Review of TwoKacMoodyAlgebras (pull request #4043 at e658392)

**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the previous review, which had no findings, and the pull request's title and description, read here against this head for the first time, say nothing the head contradicts and leave no change unstated. Every hypothesis the description gives for nondegeneracy, for the categorification theorem, for the structure theorem and for the trace theorems is the one the README states. There are no small corrections and no format notes. One fact stays with the human reviewers: the comparison of differentials in 5.3 is declared to have no proof in the literature and is planned as the roadmap's own.

## Previous findings

- The previous report, also of `e658392`, had no finding (no R01), no small correction and no format note; the folder is unchanged since (0 lines).

## Verified sound

| Statement | Instances tried | Values computed, each side | Result |
|---|---|---|---|
| `drinfeld_presentation` (6.1), which the description names as the one statable headline | `sl₂`, `A = (2)`; empty index set; the 3-cycle (affine `A₂`) | `sl₂`: `[h tʳ, e tˢ] = 2e tʳ⁺ˢ` = (C3); `[e tʳ, f tˢ] = h tʳ⁺ˢ` = (C5); (C4) makes `[x_r, x_s]` depend on `r + s`, so `2[x_r, x_s] = 0`, zero in characteristic 0, as `[e tʳ, e tˢ] = 0`. Empty: both sides `k`. 3-cycle: `det = 0`, excluded by positive definiteness | sound; README and Lean agree |
| Description: "nondegeneracy requires homogeneous parameters, independent simple roots and invertible symmetrizers" | README 2.3, Theorem | 2.3: parameters homogeneous, `αᵢ` linearly independent in `X`, every `dᵢ` invertible in `k` | agrees |
| Description: "categorification uses finite Cartan data over fields with homogeneous parameters and nonzero symmetrizers" | README 2.4, standing hypotheses | 2.4: `I` finite, datum from a `CartanDatum`, `k` a field with every `dᵢ ≠ 0`, homogeneous parameters | agrees |
| Description: "Rouquier's structure theorem (for a finite index set)" | README Layer 4 preamble, 4.2 | Layer 4: `I` finite, `αᵢ` independent, `Λ` dominant throughout | agrees |
| Description: "trace descriptions by current algebras in simply laced finite type" | README 6.2 | `ρ` an isomorphism `Ċ_k𝔤 ≅ vTr^•(𝒰)` for type `ADE` over a field; surjective for all simply laced data | agrees |
| Description: the 2-cell dual is constructed by MatesDoubleCategories §M3.2, on main | that roadmap on main | §M3.2 defines the 2-cell dual with its bicategory instance; README 1.5 and the supplier contract cite it | resolves |
| Description: "`Suggested.lean` imports only Mathlib … one headline theorem statable at the pins" | the file at this head | one import, `Mathlib`; 8 declarations, one `sorry` (`drinfeld_presentation`); docstring lists the other headlines and the carrier each lacks | agrees |

The rows for untouched statements stand as in the previous review, of `e658392`.

- Source locators checked against the text this round: none; no passage of the folder changed, so no target of the seeded sample falls in a changed passage.
- Library declarations opened at the pins: none new; `Suggested.lean` is unchanged, and none of its 8 elaborated signatures lost a section binder.
- Cross-roadmap citations resolved: 5 (EquivariantGlNLinkHomology §§2.2 and 3.3 at its open head, whose scope still names this roadmap as consumer; MatesDoubleCategories §M3.2, QuantumGroupsAtRootsOfUnity §5.1 and CohomologyOfGroupSchemesAndCurrentAlgebras §4.1 on main).
- Elaboration: `lake env lean` on `Suggested.lean` gives the `sorry` warning of `drinfeld_presentation` only.
- Automatic checks: all passed. Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Pull request text: the title and the whole description (it is not cut, and it is the text now on the pull request, whose head is `e658392`) were read sentence by sentence against the README and the Lean file. The pull request adds the roadmap, as the title says; it removes or renumbers nothing; the one supplier still open, EquivariantGlNLinkHomology, is named in the description's dependency list.
- Overlap check: read EquivariantGlNLinkHomology (open) and MatesDoubleCategories (main) for the passages the description names; KLRAlgebras, KacMoodyPartII, Foams (main), TensorProductAlgebrasAndKnotHomology, AnnularKhovanovHomology (open) stand as in the previous review; nothing shared.
- Source independence: changed passages only; none changed, so 0 passages compared this round; largest share Brundan, about 32 of about 200 locators; no layer added, removed or reordered, so the contents were not compared again.
- Research link: Layers 1–4 are the categorified quantum groups of Rouquier (2008), Khovanov–Lauda (2010) and Brundan (2016) that Webster (2017) builds knot invariants on; Layers 5–6 are the skew Howe and trace theorems of Queffelec–Rose (2016) and Beliakova–Habiro–Lauda–Webster (2017) used by Queffelec–Rose–Sartori (2018) for annular link homology. Rests on the README and on these texts as read.

## Not verifiable

- "No source proves the comparison of differentials" (5.3): a claim about the literature; the previous review checked the three sources the paragraph names, and nothing was added this round.

## Source issues

- none

## For the human reviewers

- 5.3 (the paragraph "Differentials") states that no source proves the comparison of differentials for all labels over `Λ_N`, and plans the proof as the roadmap's own route; Rose–Wedrich Example 52 displays the complex without proof.
