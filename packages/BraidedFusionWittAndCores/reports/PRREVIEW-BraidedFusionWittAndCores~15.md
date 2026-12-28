# Review of BraidedFusionWittAndCores (pull request #6418 at 158e1d9)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `831061e` (the head merges main and classifies fingerprint changes of other folders), and this round read the pull request's title and description against the head. The description's sentence on the Suggested modules now says that this roadmap's module states no theorem, which repairs the earlier small correction; every other sentence about this roadmap agrees with the head. No finding, one small correction (the `core` key of `metadata.toml`) and no format note; nothing is left for a human to decide.

## C01 — `metadata.toml` does not say that the roadmap is core.

Workers that choose a roadmap for themselves pass over one without the key, so this roadmap would get no work unless someone points a worker at it. `TauCetiRoadmap/BraidedFusionWittAndCores/metadata.toml` holds the single line `topic = "math.QA"`. What the roadmap builds is algebra (étale algebras and local modules in braided fusion categories, the Witt group, the core), and the roadmaps on main that it stands on in the same area, BraidedFusionAndModularData and ConcreteFusionCategories (both `math.QA`), TensorMoritaAndCentres, PivotalSpherical and FiniteTensorAndExactModuleCategories, each carry the key at this head.

Add the line `core = true` after the topic.

## Previous findings

The previous report (of `831061e`) had no finding and no format note. Its one small correction:

- C01 — repaired: the description now reads "The Suggested modules of the other new roadmaps contain native data and admitted theorem goals; that of BraidedFusionWittAndCores states no theorem, because no headline is statable at the pins".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2 `FPdim(Core_E(C)) = FPdim(E′)/|G| = FPdim(C)·FPdim(E∩C′)/|G|²` (the statement behind the description's sentence on G, Γ and the Rep(G)→Vec control) | C = Z(Rep(S₃)), E = Rep(S₃) Lagrangian; C = Ising, E = Vec (ψ is a fermion, so no larger Tannakian subcategory) | first: E′ = E, 6/6 = 1; C′ = Vec, 36·1/36 = 1; core Vec. Second: G = 1, E′ = C, 4/1 = 4; 4·1/1 = 4; core Ising | holds, the two expressions agree in both; matches the control of 4.1 and the Ising alternative of 4.3 | none |

The rows of the previous reviews for the statements stand as in the previous review, of `831061e`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FusionArithmeticAndLifting §§0.1–0.3 | yes (this pull request) | yes | folder unchanged since `831061e` |
| 4.3 | BasedRingsAndFusionGradings §3.3 | yes (this pull request) | yes | folder unchanged since `831061e` |
| 3.2, 4.3 | PivotalSpherical §§6.3, 6.9 | yes (this pull request, merged with main) | yes | the merge of main changed its README outside §§6.3 and 6.9 |
| 4.1 | TannakianCategories §4.4 | yes (main) | yes | main's additions since `831061e` lie after §4.4; its text is unchanged |
| 4.3 | TensorGroupActionsAndEquivariantization §§1.1–1.2 | yes (main) | yes | main reworded §1.1 since `831061e`; it still constructs the equivariantization category, and §1.2 the simple objects |

- Change since `831061e`: 0 lines in the folder. The head adds a merge of main, the fingerprint-change record of the pull request and the removal of trailing blank lines in BraidedFusionAndModularData; nothing outside the pull request's own ten folders and its record file differs from main.
- Cross-roadmap headings resolved again at this head: 36 section headings in ten supplier READMEs (every id on the eleven `*Needs:*` lines); all present, none renamed.
- Seeded sample: no target of it lies in a changed passage; all eleven stand as verified in the earlier reviews. No source locator was read again this round.
- Dependency check: `depcheck: 167 roadmaps, 1132 edges, 0 problem(s)`; no upward or cyclic edge. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message; it has no declaration, so there is no signature to compare and nothing to probe for padding.
- Fingerprints: no unit of this folder changes fingerprint; the pull request's record file has 42 entries, 2 of them `strengthened`, none for this folder.
- Title and description read against this head: the title covers a pull request that adds roadmaps and extends existing ones; the description says it adds this roadmap (241 lines added, nothing on main). The new opening section agrees with the head: main `ece7efb` is merged, the record classifies 42 changes (40 editorial, 2 strengthened), seven Suggested modules are added or changed, and the pins are Lean v4.37.0-rc1, Tau Ceti `f98bd9c`, Mathlib `9a422c5`. Its sentences on Natale Theorem 3.1 and Corollary 3.2, Natale's Theorem 5.5, DGNO Appendix B, Example 6.9, Theorem 6.16 and Corollary 6.18, on the suppliers of §4.3, on G and its image Γ with the Rep(G) control, on FiniteQuadraticModuleWittTheory as arithmetic owner and on this roadmap's empty Suggested module each agree with the README and the Lean file. The description has no generated summary block.
- Filed text: none found.

Overlap check: read WeaklyGroupTheoreticalBraidImages, WeaklyGroupTheoreticalCompositionSeries, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard (and FiniteQuadraticModuleWittTheory, FusionArithmeticAndLifting) as in the previous reviews; the lists name no new roadmap. Arithmetic Witt quotient and metric-group dictionary: FiniteQuadraticModuleWittTheory; Ising fusion category: ConcreteFusionCategories, its braidings and central charge: here (§3.2); core classification and pointed core of a centre: here (§4.3); closure of weak group-theoreticalness: FusionArithmeticAndLifting §0.2.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share DMNO, as counted in the earlier reviews; no layer was added, removed or reordered, so the contents were not compared again.

Research link: Layers 0–3 are the Witt group of Davydov–Müger–Nikshych–Ostrik (2013) with the product classification of Davydov–Nikshych–Ostrik (2013); Layer 4 is the core of Drinfeld–Gelaki–Nikshych–Ostrik (2010), with Natale's (2017) classification of weakly group-theoretical cores, used by Green–Nikshych (2019) for braid group images. Rests on the README's References and those texts.

Scope: mainstream mathematics — fusion categories: Davydov–Müger–Nikshych–Ostrik, J. reine angew. Math. 2013; Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. 16 (2010); Davydov–Nikshych–Ostrik, Selecta Math. 19 (2013); Natale, Internat. J. Math. 29 (2018); Green–Nikshych, J. Algebra Appl. 20; venues read from Crossref and arXiv records. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
