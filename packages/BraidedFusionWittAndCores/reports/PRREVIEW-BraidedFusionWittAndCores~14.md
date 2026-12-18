# Review of BraidedFusionWittAndCores (pull request #6418 at 831061e)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `8f5d515`, and this round read the pull request's title and description against the head. What they say of this roadmap agrees with the head (it is added; §4.3 carries its four inputs with their locators and names its suppliers), with the one exception already reported: the description's general sentence on the Suggested modules does not hold for this roadmap's module, which declares nothing. No finding, one small correction (carried over) and no format note; nothing is left for a human to decide.

## C01 — The description says the Suggested modules contain native data and admitted theorem goals; this roadmap's module contains neither.

A reader of the description expects formal statements for the Witt group and the core and finds none. The description still says "Suggested modules contain real native data/equations and admitted theorem goals; they do not claim completed proofs or invent categorical Witt carriers." At this head `TauCetiRoadmap/BraidedFusionWittAndCores/Suggested.lean` has one import, a module docstring and an empty namespace: the docstring says that every headline (the centre decomposition, the anisotropic representative, the core, §4.3) lacks its carriers at the pins and that none is stated.

A sentence that would be right: "The Suggested modules of the other new roadmaps contain native data and admitted theorem goals; that of BraidedFusionWittAndCores states no theorem, because no headline is statable at the pins, and its docstring names the missing carriers."

## Previous findings

The previous report (of `8f5d515`) had no finding and no format note. Its one small correction:

- C01 — not repaired: the description keeps "Suggested modules contain real native data/equations and admitted theorem goals", while this roadmap's module declares nothing. Written again above as C01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2 `FPdim(Core_E(C)) = FPdim(E′)/|G| = FPdim(C)·FPdim(E∩C′)/|G|²` (the statement the description's sentence on G, Γ and the Rep(G)→Vec control cites) | C = E = Rep(S₃); C = Z(Vec_ℤ/2), E = ⟨boson⟩ ≅ Rep(ℤ/2) | first: E′ = C, 6/6 = 1; C′ = C, 6·6/36 = 1; core Vec. Second: E′ = E, 2/2 = 1; 4·1/4 = 1 | holds, both sides agree; matches the Rep(G) control | none |

The rows of the previous reviews for the statements stand as in the previous review, of `8f5d515`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FusionArithmeticAndLifting §§0.1–0.3 | yes (this pull request) | yes | its README changed since `8f5d515` only in a needs line of Layer 2 and in its supplier list (a Mathlib centre functor and BraidedFusionAndModularData sections named); §§0.1–0.3 untouched |
| 4.3 | BasedRingsAndFusionGradings §3.3 | yes (this pull request) | yes | unchanged since `8f5d515` |
| 3.2, 4.3 | PivotalSpherical §§6.3, 6.9 | yes (this pull request) | yes | its README changed since `8f5d515` only in the braided paragraph of §6.8, the Layer 6 Dependencies and the [EGNO] reference entry; §§6.3 and 6.9 untouched |

- Change since `8f5d515`: 0 lines in the folder; outside it, 24 insertions and 13 deletions in two READMEs of the pull request's own folders (FusionArithmeticAndLifting, PivotalSpherical), read in full: none lies in a section this roadmap cites.
- Cross-roadmap headings resolved again at this head: 6 (FusionArithmeticAndLifting 0.1–0.3; BasedRingsAndFusionGradings 3.3; PivotalSpherical 6.3, 6.9); the others stand as resolved in the previous review, their folders being unchanged.
- Seeded sample: no target of it lies in a changed passage; all eleven stand as verified in the earlier reviews. No source locator was read again this round.
- Dependency check: `depcheck: 45 roadmaps, 150 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message; it has no declaration, so there is no signature to compare and nothing to probe for padding.
- No file outside the pull request's own ten roadmap folders is changed.
- Title and description read against this head: the title covers a pull request that adds roadmaps and extends existing ones; the description says it adds this roadmap (241 lines added, nothing on main). Its sentences on Natale Theorem 3.1 and Corollary 3.2, Natale's Theorem 5.5, DGNO Appendix B, Example 6.9, Theorem 6.16 and Corollary 6.18, on the suppliers of §4.3 (FusionArithmeticAndLifting §§0.1–0.3, BasedRingsAndFusionGradings §3.3), on G and its image Γ with the Rep(G) control, and on FiniteQuadraticModuleWittTheory as arithmetic owner each agree with the README. The paragraph added since the previous review ("Additional arithmetic and braided-cover review repairs") describes changes to FusionArithmeticAndLifting and PivotalSpherical only, and its "Only these two README files changed" agrees with the diff since `8f5d515`; it says nothing of this roadmap, and nothing of this roadmap changed. The one sentence that does not hold is C01. The description has no generated summary block.

Overlap check: read WeaklyGroupTheoreticalBraidImages, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard (and FiniteQuadraticModuleWittTheory, FusionArithmeticAndLifting) as in the previous review, and WeaklyGroupTheoreticalCompositionSeries, new in the closest lists, whose scope section leaves the core classification to §4.3 here; arithmetic Witt quotient and metric-group dictionary: FiniteQuadraticModuleWittTheory; Ising fusion category: ConcreteFusionCategories, its braidings and central charge: here (§3.2); core classification and pointed core of a centre: here (§4.3); closure of weak group-theoreticalness: FusionArithmeticAndLifting §0.2.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share DMNO, as counted in the earlier reviews; no layer was added, removed or reordered, so the contents were not compared again.

Research link: Layers 0–3 are the Witt group of Davydov–Müger–Nikshych–Ostrik (2013) with the product classification of Davydov–Nikshych–Ostrik (2013); Layer 4 is the core of Drinfeld–Gelaki–Nikshych–Ostrik (2010), with Natale's (2017) classification of weakly group-theoretical cores, used by Green–Nikshych (2019) for braid group images. Rests on the README's References and those texts.

Scope: mainstream mathematics — fusion categories: Davydov–Müger–Nikshych–Ostrik, J. reine angew. Math. 2013; Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. 16 (2010); Davydov–Nikshych–Ostrik, Selecta Math. 19 (2013); Natale, Internat. J. Math. 29 (2018); Green–Nikshych, J. Algebra Appl. 20; venues read from Crossref and arXiv records. No cited author is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
