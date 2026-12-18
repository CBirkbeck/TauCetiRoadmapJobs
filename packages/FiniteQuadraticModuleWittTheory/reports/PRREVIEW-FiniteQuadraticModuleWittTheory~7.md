# Review of FiniteQuadraticModuleWittTheory (pull request #6418 at 831061e)

**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the previous review, which had no finding, and the pull request's title and description, read against this head, say nothing about this roadmap that the head contradicts. One small correction is carried over, to a label in the description, and there is no format note; one point is left for the human reviewers.

## C01 — Two paragraphs of the description are headed "Latest review repair", and neither is the latest

A reader of the description cannot tell which repair the head last made. The first paragraph (on BraidedFusionAndModularData §4.7) and the third (which ends with "FiniteQuadraticModuleWittTheory corrects its two Suggested.lean source locators, uses timeless carrier wording and restores the §0.1 dependency of §2.2") carry the same label, and the description now closes with a later section, "Additional arithmetic and braided-cover review repairs", whose two README changes (FusionArithmeticAndLifting and PivotalSpherical) are the only ones the head makes after those repairs. The sentence about this roadmap is itself accurate: §2.2's needs line lists §0.1, and both locators are in the Lean docstrings. Heading the first and third paragraphs "Earlier review repair" (or dropping the label) would make the text right.

## Previous findings

- C01 — not repaired: both paragraphs still open "Latest review repair:", and a later section of repairs now follows them; written again above as C01. The previous report had no finding (R).

## Verified sound

The folder did not change, so no statement changed; the row is for a statement the description cites ("separately constructs isotropic/anisotropic reduction").

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `maximal_isotropic_quotients_isometric` | A = (ℤ/3)³, q(a,b,c) = (ab + c²)/3; H = ⟨(1,0,0)⟩, K = ⟨(1,2,1)⟩ | q(1,2,1) = 3/3 = 0. H^⊥ = {(a,0,c)}, q = c²/3, so H is maximal; H^⊥/H ≅ (ℤ/3, c²/3). K^⊥ = {(a,a+c,c)}, K^⊥/K represented by (a,a,0), q = a²/3 | both quotients (ℤ/3, x²/3): isometric | none |

The rows for the untouched statements stand as in the previous review, of `8f5d515`.

No section changed, so no changed section cites another roadmap and the citation table has no row. The two cross-roadmap citations were resolved again at this head: ConcreteFusionCategories §2.1 ("Abelian cocycles and quadratic forms", on main) and BraidedFusionWittAndCores §3.2 ("Pointed Witt classes and Ising examples", in this pull request, a consumer whose needs line cites §§1.1, 2.1–2.2 of this roadmap).

- Pull request text against the head, the statements about this roadmap: it is added, not revised (not on main; 304 lines, 14 headings, 4 declarations); the contents named match §§0.1–2.2; the Witt relation is on native quotients and isometries (`WittEquivalent`); the metric-group Witt group is built independently before the isomorphism (§2.2); the categorical comparison consumes it (BraidedFusionWittAndCores §3.2); the three repairs named are in the files; no dependency pin changes (the README's Tau Ceti pin `f98bd9c` is the manifest's).
- The description's closing section says that only two README files changed in the follow-up: the diff from `8f5d515` to this head touches exactly `TauCetiRoadmap/FusionArithmeticAndLifting/README.md` and `TauCetiRoadmap/PivotalSpherical/README.md`, both the pull request's own folders.
- Title: "Add finite and fusion tensor-category roadmap extensions" covers the six roadmaps added (none of the six is on main) and the four extended ones.
- Source locators checked against the text: none new (no passage changed); those of the earlier reviews stand.
- Library declarations opened at the pin: none new.
- Cross-roadmap citations resolved: 2 (above); IntegralLattices, on main, is cited for the carriers of milestones 1G–1H.
- Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else. Automatic checks: all passed.
- Dependency check: `depcheck: 46 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the pull request's own roadmap folders.

Overlap check: read IntegralLattices, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, BraidedFusionWittAndCores; the arithmetic Witt group is owned here, pre-metric groups and pointed braided categories by ConcreteFusionCategories §2.1, the categorical map by BraidedFusionWittAndCores §3.2; nothing shared.

Source independence: changed passages only: 0 passages changed, so none compared; largest share DGNO, as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The Witt group of metric groups of Drinfeld–Gelaki–Nikshych–Ostrik (2010, Appendix A.7), which Davydov–Müger–Nikshych–Ostrik (2013, Proposition 5.17) embed in the Witt group of nondegenerate braided fusion categories; on the lattice side, Nikulin's discriminant forms via IntegralLattices. Rests on the README's sources, both read.

Scope: mainstream mathematics — headline targets are in Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Mathematica 16 (2010), and Davydov–Müger–Nikshych–Ostrik, J. reine angew. Math. 677 (2013); both venues verified from the DOI registry records. No cited author matches the pull request's author. The lowest rung is the library's finite quadratic modules.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Licence.** The README's last line (line 245) gives a contributor's personal email address and credits two AI tools; whether an email address belongs in a published roadmap is yours to decide.
