# Review of FiniteQuadraticModuleWittTheory (pull request #6418 at 158e1d9)

**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the previous review, which had no finding, and the pull request's title and description, as rewritten for this head, say nothing about this roadmap that the head contradicts; the earlier correction to the description's labels is repaired. One small correction, on the roadmap's `metadata.toml` (the core key is missing), and no format note; one point is left for the human reviewers.

## C01 — The roadmap is in a core area (algebra and number theory) and its `metadata.toml` does not say so

Workers that choose a roadmap for themselves pass over one without the key, so this roadmap would get no work unless someone points a worker at it. `TauCetiRoadmap/FiniteQuadraticModuleWittTheory/metadata.toml` is the single line `topic = "math.CT"`. What the roadmap builds is the Witt group of nondegenerate finite quadratic modules, its Gauss-sign homomorphism to ℤ/8 and its prime-primary classification: algebra and number theory, the area of its supplier IntegralLattices, whose `metadata.toml` on main has `topic = "math.NT"` and `core = true`. The repository's rule for a pull request that adds a roadmap in a core area is to set the key. Adding the line `core = true` after the topic would do it.

## Previous findings

- C01 — repaired: the two paragraphs now open "Earlier review repair:" and stand under the heading "## Earlier description", below a new opening section "## Current head: integration with main". The previous report had no finding (R).

## Verified sound

The folder did not change, so no statement changed; the row is for a statement the description cites ("the arithmetic Witt group", whose relation `wittEquivalent_iff_isMetabolic` characterises).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `wittEquivalent_iff_isMetabolic` | A = (ℤ/2, x²/4), b(1,1) = 1/2; B = A, then B = −A = (ℤ/2, 3x²/4) | B = A: A⊕(−A) has q(x,y) = (x²−y²)/4, q(1,1) = 0, diagonal of order 2 = √4: metabolic; H = K = 0 gives the identity isometry. B = −A: A⊕A has q(1,0) = q(0,1) = 1/4, q(1,1) = 1/2: no isotropic element, not metabolic; A, B anisotropic, 1/4 ≠ 3/4: no isometry | both sides true for B = A, both false for B = −A | none |

The rows for the untouched statements stand as in the previous review, of `831061e`.

No section changed, so no changed section cites another roadmap and the citation table has no row. The two cross-roadmap citations were resolved again at this head: ConcreteFusionCategories §2.1 ("Abelian cocycles and quadratic forms", on main) and BraidedFusionWittAndCores §3.2 (in this pull request, a consumer whose needs line cites §§1.1, 2.1–2.2 of this roadmap).

- Pull request text against the head, the statements about this roadmap: it is added, not revised (not on main; 304 lines, 14 headings, 4 declarations); six roadmaps are added and four on main are extended, as the title and the description say; the contents named match §§0.1–2.2; the Witt relation is on native quotients and actual isometries (`WittEquivalent`); the metric-group comparison is §2.2 and its needs line lists §0.1; both Lean source locators are in the docstrings; the categorical comparison consumes this roadmap (BraidedFusionWittAndCores §3.2).
- The new opening section against the head: the merge base with main is `ece7efb`; the pins are Lean v4.37.0-rc1 and Tau Ceti `f98bd9c` (the README's pin); the pull request adds or changes seven `Suggested.lean` files; the fingerprint record has 42 entries, 2 `strengthened`; no unit of this folder changes a fingerprint. The folder is unchanged since `831061e` (0 lines).
- Source locators checked against the text: none new (no passage changed); those of the earlier reviews stand.
- Library declarations opened at the pin: none new.
- Cross-roadmap citations resolved: 2 (above); IntegralLattices, on main, is cited for the carriers of milestones 1G–1H.
- Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else. Automatic checks: all passed.
- Dependency check: `depcheck: 165 roadmaps, 1122 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. No change outside the pull request's own roadmap folders and its fingerprint record.
- Filed text: none found.

Overlap check: read IntegralLattices, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, BraidedFusionWittAndCores; the arithmetic Witt group is owned here, pre-metric groups and pointed braided categories by ConcreteFusionCategories §2.1, the categorical map by BraidedFusionWittAndCores §3.2; nothing shared.

Source independence: changed passages only: 0 passages changed, so none compared; largest share DGNO, as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The Witt group of metric groups of Drinfeld–Gelaki–Nikshych–Ostrik (2010, Appendix A.7), which Davydov–Müger–Nikshych–Ostrik (2013, Proposition 5.17) embed in the Witt group of nondegenerate braided fusion categories; on the lattice side, Nikulin's discriminant forms via IntegralLattices. Rests on the README's sources, both read.

Scope: mainstream mathematics — headline targets are in Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Mathematica 16 (2010), and Davydov–Müger–Nikshych–Ostrik, J. reine angew. Math. 677 (2013); both venues verified from the DOI registry records. No cited author matches the pull request's author. The lowest rung is the library's finite quadratic modules.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Licence.** The README's last line (line 245) gives a contributor's personal email address and credits two AI tools; whether an email address belongs in a published roadmap is yours to decide.
