# Review of FiniteQuadraticModuleWittTheory (pull request #6418 at 8f5d515)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, which had no finding and whose four points were all repaired, and the pull request's title and description, read against this head, say nothing about this roadmap that the head contradicts. There is one small correction, to a label in the description, and no format note; one point is left for the human reviewers.

## C01 — Two paragraphs of the description are both headed "Latest review repair", and the one that covers this roadmap is not the latest

A reader of the description cannot tell which repair the head last made. The first paragraph (on BraidedFusionAndModularData §4.7) and the third (which ends with "FiniteQuadraticModuleWittTheory corrects its two Suggested.lean source locators, uses timeless carrier wording and restores the §0.1 dependency of §2.2") carry the same label, while this folder has not changed in the commits since that repair: the later commits touch only the other roadmap folders. The sentence itself is accurate. Heading the third paragraph "Earlier review repair" (or dropping the label there) would make the text right.

## Previous findings

- none: the previous report, of `871301d`, had no finding, small correction or format note; its bullets C01, C02, N01, N02 concerned the review before it and were all recorded as repaired. The passages stand unchanged at this head.

## Verified sound

The folder did not change, so no statement changed; the row is for a statement the description cites ("Native quadratic quotients and actual isometries give representative target signatures").

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `wittEquivalent_iff_isMetabolic` | A=B=(ℤ/2, x²/4); A=(ℤ/2, x²/4), B=(ℤ/2, −x²/4) | first: on A⊕(−A), q(1,1)=1/4−1/4=0, diagonal of order 2, 2²=4: metabolic; equivalent via trivial subgroups. Second: A⊕(−B)=A⊕A has q(1,0)=q(0,1)=1/4, q(1,1)=1/2: no isotropic vector, not metabolic; values {1/4} against {3/4}: not equivalent | true/true and false/false | none |

The rows for the untouched statements stand as in the previous review, of `871301d`.

No section changed, so no changed section cites another roadmap; the citation table of the previous review stands. The two citations were resolved again at this head: ConcreteFusionCategories §2.1 ("Abelian cocycles and quadratic forms", on main) and BraidedFusionWittAndCores §3.2 ("Pointed Witt classes and Ising examples", in this pull request, a consumer whose *Needs:* line cites §§1.1, 2.1–2.2 of this roadmap).

- Pull request text against the head, 7 statements about this roadmap: it is added, not revised (the folder is not on main: 304 lines added, 14 headings, 4 declarations); its contents list matches §§0.1–2.2; "Native quadratic quotients and actual isometries" matches `WittEquivalent`; the metric-group Witt group is built independently before the isomorphism (§2.2); the categorical comparison consumes it (BraidedFusionWittAndCores §3.2); the three repairs named are in the files; "No dependency pins change" holds (no change to the manifest, the toolchain or the lakefile against the base; the README's Tau Ceti pin `f98bd9c` is the manifest's).
- Title: "Add finite and fusion tensor-category roadmap extensions" covers the six added roadmaps and the extended ones; the description names this one as added.
- Source locators checked against the text: none new (no passage changed); the five of the previous review stand.
- Library declarations opened at the pin: none new.
- Cross-roadmap citations resolved: 2 (above); IntegralLattices is on main and names this roadmap as the owner of the Witt group.
- Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else. Automatic checks: all passed.
- Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- No change outside the pull request's own roadmap folders.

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
