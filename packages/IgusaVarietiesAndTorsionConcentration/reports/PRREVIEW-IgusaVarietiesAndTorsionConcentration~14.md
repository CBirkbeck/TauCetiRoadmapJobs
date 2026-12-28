# Review of IgusaVarietiesAndTorsionConcentration (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review of an unchanged folder. The title and description agree with this folder's changes against the base. There are no small corrections and one carried format note on untouched text; no question remains for human decision.

## N01 — Untouched text: README §3.0e and the GeometricSatakeAndFusion contract use names absent from that supplier

In `TauCetiRoadmap/IgusaVarietiesAndTorsionConcentration/README.md`, lines 1334 and 2361, names such as `satakeCategory`, `heckeConvolution` and `normalizedSatakeEquivalence` cannot be found in GeometricSatakeAndFusion. A separate pull request could cite that supplier's sections, as §3.0f already does with §4.25. These lines are unchanged from the merge base.

## Previous findings

- The review of `ff00df2` had no findings (no R01).
- N01 — not repaired: README lines 1334 and 2361 still use the same Satake names; the nonblocking format note is carried above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.0f, the Hecke formula named in the PR description | `G = 1`, empty legs, `Λ = 𝔽₃`, `V = Λ²`; `A = Λ` and `0` | `S_V = Λ²`, `D(S_V)^∨ = Λ²`; identity push-pull gives `Λ²` and `0`, respectively, for both solid and torsion formulas. | agrees | none |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

- Change verified: 0 lines since `ff00df2`; against the merge base, 22 README insertions and 22 deletions, no heading or Lean changes, all eight layers retained.
- PR text: its dual-kernel sentence agrees with §3.0f and the contract; the citation replacements are covered by its specific entry and general citation paragraph. No supplier is added or dropped.
- Sources reopened: FS §IX.2, printed pp.311–312, and Proposition VII.5.2, printed p.259. No seeded target lies in a changed passage.
- Library declarations opened: 0; `Suggested.lean` has 0 declarations, so signature and one-tactic probes have no targets. Independent `lake env lean` elaboration exited 0 without warnings.
- Cross-roadmap checks: GeometricSatakeAndFusion §4.25 states the dual-kernel extension; IntegralHeckeAndGaloisDeterminants Layer 3a exists at line 1191 and is what README line 2001 cites.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check. Independent dependency output: `depcheck: 168 roadmaps, 1177 edges, 0 problem(s)`.
- Independent section output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Filed text: none found.

Overlap check: read the scope and ownership of HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentrationPartII and EndoscopicTransferAndUnitaryTraceComparison. General local shtukas, compact-data concentration and rational trace theory remain theirs, respectively; this folder retains the PEL adapters and noncompact torsion concentration. No ownership changes since the previous review. The README retrieved from #6810 equals main's, so it introduces no competing edit to this file. No cited id is dropped. Other changed folders and the fingerprint record are assigned their own reviews; no additional outside change was found.

Source independence: changed passages only: 0 changed passages and 0 new source comparisons required. The unchanged formula cited by the description was checked at two FS locators. Largest share remains csnc, 81 of about 204 locators, as recorded previously. No layer was added, removed or reordered; the arrangement comparison stands.

Research link: Layer 7 states Koshikawa's generic vanishing (2021), which removes hypotheses of Caraiani–Scholze (2017, 2019). It is the input to Caraiani–Newton (2023) for modularity over imaginary quadratic fields and to automorphy lifting over CM fields (Allen et al., 2023). This rests on the README's summary and its sources kos21, cs17, cn23 and acc23.

Scope: mainstream mathematics — number theory. Caraiani–Scholze, Annals of Mathematics 186 (2017) and 199 (2024), both verified on the journal's pages, state the notions and the semiperversity theorem; the main theorem's source, Koshikawa (arXiv 2021), is an unpublished preprint and counts with them. No cited work is the pull request author's.

## Not verifiable

- Fingerprint classifications: the head conflicts with the branch it merges into, so no merged fingerprint report was available; the record's kinds were not checked.

## Source issues

- none

## For the human reviewers

- none

