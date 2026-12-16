# Review of EllipticCohomology (pull request #6292 at fe986f2)

**Verdict:** accepted

**Summary.** An incremental re-review that reads the pull request's title and description against this head: the folder has not changed since `08ac3b5`, whose review accepted it with no remark. The description's one sentence about this roadmap, that ModularCurvesPartII Layer 18 takes the discriminant section from Layer 1 and that the Downstream consumers paragraph gains a sentence, is what the change against `main` shows (4 insertions and 1 deletion, all in that paragraph), and the title's count of seventeen roadmaps gaining sections rightly leaves this one out. The folder is accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- none: the review of `08ac3b5` had no finding, small correction or format note.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Description: "The discriminant section is taken from EllipticCohomology Layer 1, whose Downstream consumers paragraph gains a sentence." | diff of the folder against the merge base `c50442c`; diff since `08ac3b5` | 4 insertions, 1 deletion, one hunk in the Downstream consumers paragraph; 0 headings, layers or Lean declarations changed; 0 lines since `08ac3b5` | true at this head | none |
| Title and opening: "62 sections in seventeen roadmaps" | the description's table, row by row | 17 rows; 14+1+5+6+2+1+4+5+5+3+3+3+2+3+3+1+1 = 62; this roadmap gains no section and is in no row | consistent with this folder's change | none |
| Sentence of the Downstream consumers paragraph: the function of Δ in the frame dz is (2π)¹²·Δ(τ) | τ = i and 0.31+1.17i; g₂ = (4π⁴/3)E₄, g₃ = (8π⁶/27)E₆ by q-series, Δ(W) = −16(4a₄³+27a₆²) with a₄ = −g₂/4, a₆ = −g₃/4; η²⁴ by its product | i: 6759064.906012799 vs 6759064.906012779; 0.31+1.17i: −866855.23440836+2284402.93019902i on both sides to 12 digits | holds | none |
| Same sentence against ModularCurvesPartII §18.2 at this head (its README changed by one line since `08ac3b5`, outside Layer 18) | §18.2 item 2, its needs line, the Scope paragraph of Layer 18 | item 2 proves the value (2π)¹²Δ(τ) in the frame `dz^{⊗12}`; needs line names EllipticCohomology Layer 1; Scope: the section is "the Δ of EllipticCohomology Layer 1" | as the sentence says; one owner of Δ | none |
| E4.U seeded sample (untouched text): 4κ̄_ell = ν²κ, the τ²-division, the change κ̄_S ↦ 5κ̄_S | ℤ/8 with generator g; CDvN Propositions 5.4 and 5.9, Lemma 5.7, Notation 5.10, Corollary 5.11 read at their places | 4·5g = 20g = 4g; 4ȳ = 4g iff ȳ ∈ {g,3g,5g,7g}; source: vanishings at (21,1),(21,2),(20,2),(20,3), τ² isomorphism π_(20,4)→π_(20,2), reduction a generator of ℤ/8 | holds; locators as cited | none |
| Merge with the other open heads that change this README | three-way merges of this README with those at the present heads of the three pull requests | 0 conflicts each (their READMEs differ from the common base by 314, 245 and 0 lines); none touches the added sentence | the citations stay valid | none |

The rows for the untouched statements stand as in the previous review, of `08ac3b5`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (the sentence the pull request adds; unchanged since `08ac3b5`) | ModularCurvesPartII §18.2 | yes, at this head | yes: item 2 computes (2π)¹²Δ(τ) in the frame dz^⊗12 and the section builds the integral theta sections from Δ | a consumer, later in the merge order; not a need of this roadmap |

- Source locators read against the text: 5 for the seeded sample (`cdvn-dss` lines 1792, 1825, 1836–1859, 1860–1866, 1868–1871), each where the README says and supporting the use made.
- Cross-roadmap citations resolved: ModularCurvesPartII §18.2 (item 2, needs line, Layer 18 Scope and its contract subsection for this roadmap) at this head.
- Record: against the merge base, 0 layers, headings or items removed or retitled; `Suggested.lean` unchanged.
- Automatic checks: all passed (the only note concerns the bare Mathlib import, which is form). Elaboration of `TauCetiRoadmap/EllipticCohomology/Suggested.lean`: two `sorry` warnings (lines 52 and 63) and nothing else; the four elaborated signatures are those the previous review compared with the README.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Files changed outside the folder: only the other folders the pull request owns and the ShortGRH index; nothing outside `TauCetiRoadmap/`.
- Pull request text: the title and the full live description (41,486 characters, head `fe986f2`) were read; this roadmap is named in the ModularCurvesPartII Layer 18 note and in the generated list of shared folders only.

Overlap check: read BordismFormalGroups, StringOrientation, GeneralAlgebraicKTheoryPartII and, for the consumer edge, ModularCurvesPartII; as in the previous review, the elliptic realization, O^top with tmf/Tmf/TMF and the orientation are owned here and consumed by the first three, and Δ ∈ H⁰(ω¹²) is owned here (Layer 1) with its value in the frame dz and the theta sections owned by ModularCurvesPartII §18.2. Nothing has two owners.

Source independence: changed passages only: 0 passages changed since `08ac3b5`; the pull request's one added sentence, which cites no source, was compared again with ModularCurvesPartII §18.2 and with the `cdvn-dss` passages read for the sample (1 source), nothing shared; largest share Carrick–Davies–van Nigtevecht, 27 mentions in the README; contents not compared (no layer added, removed or reordered).

Research link: Layer 1 is the integral ring of modular forms ℤ[c₄,c₆,Δ]/(c₄³−c₆²−1728Δ); E2–E3 the Goerss–Hopkins–Miller sheaf (Goerss 2009; Lurie 2018); E4 the Carrick–Davies–van Nigtevecht descent computation (2024); E5 the Ando–Hopkins–Rezk orientation. Rests on the README's references and the Carrick–Davies–van Nigtevecht text read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
