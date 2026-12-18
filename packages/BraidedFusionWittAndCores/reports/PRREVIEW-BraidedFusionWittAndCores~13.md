# Review of BraidedFusionWittAndCores (pull request #6418 at 8f5d515)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `bbe3114`, and this round read the pull request's title and description against the head. What they say of this roadmap agrees with the head (it is added, with the four inputs of §4.3 and their locators, and the suppliers named), with one exception: the description's general sentence on the Suggested modules does not hold for this roadmap's module, which declares nothing. No finding, one small correction and no format note; nothing is left for a human to decide.

## C01 — The description says the Suggested modules contain native data and admitted theorem goals; this roadmap's module contains neither.

A reader of the description expects formal statements for the Witt group and the core and finds none. The description says "Suggested modules contain real native data/equations and admitted theorem goals; they do not claim completed proofs or invent categorical Witt carriers." At this head `TauCetiRoadmap/BraidedFusionWittAndCores/Suggested.lean` has one import, a module docstring and an empty namespace: its docstring says that every headline (the centre decomposition, the anisotropic representative, the core, §4.3) lacks its carriers at the pins and that none is stated.

A sentence that would be right: "The Suggested modules of the other new roadmaps contain native data and admitted theorem goals; that of BraidedFusionWittAndCores states no theorem, because no headline is statable at the pins, and its docstring names the missing carriers."

## Previous findings

The previous report (of `bbe3114`) had no finding, no small correction and no format note.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2 `FPdim(Core_E(C)) = FPdim(E′)/|G| = FPdim(C)·FPdim(E∩C′)/|G|²`, with the Check of 4.1 | C = E = Rep(G), G ≠ 1; C = Z(Vec_ℤ/3), E = {(0,χ)} | first: E′ = C, |G|/|G| = 1; C′ = C, |G|·|G|/|G|² = 1; core Vec. Second: E′ = E, 3/3 = 1; 9·1/9 = 1 | holds, both sides agree | none |
| 1.2 Check, `FPdim(C_A^loc) = FPdim(C)/FPdim(A)²` | C = Z(Vec_G), FPdim(A) = |G|; semion category, A = 𝟙 | |G|²/|G|² = 1; 2/1 = 2, and a Lagrangian algebra would need FPdim √2, not an integer | holds; agrees with the Check of 3.2 | none |

The rows of the previous reviews for the statements stand as in the previous review, of `bbe3114`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FusionArithmeticAndLifting §§0.1–0.3 | yes (this pull request) | yes | its README changed since `bbe3114` in §§2.2, 2.5 and the References only |
| 4.3 | BasedRingsAndFusionGradings §3.3 | yes (this pull request) | yes | its README changed since `bbe3114` in the Summary and References only |
| 0.2, 1.1, 3.1 | FiniteTensorAndExactModuleCategories §§0.4–0.5 | yes (this pull request) | yes | since `bbe3114` §0.5 changed in one source locator of its projective-action formula (now [EO] Proposition 2.2); the FP-dimension statements used here are untouched; the Conventions gained full declaration names |

- Change since `bbe3114`: 0 lines in the folder; outside it, 17 insertions and 14 deletions in three READMEs of the pull request's own folders, read in full: one lies in a cited section (FiniteTensorAndExactModuleCategories §0.5, a source locator for the projective-action formula, which this roadmap does not use); the others lie in sections it does not cite.
- Cross-roadmap headings resolved again at this head: 19 (FusionArithmeticAndLifting 0.1–0.3; BasedRingsAndFusionGradings 3.3; FiniteTensorAndExactModuleCategories 0.4–0.5; FiniteQuadraticModuleWittTheory 1.1, 2.1–2.2; BraidedFusionAndModularData 0.1–0.2, 1.2, 2.3, 3.1, 4.1–4.2; PivotalSpherical 6.3, 6.9).
- Seeded sample: no target of it lies in a changed passage; all eleven stand as verified in the earlier reviews. No source locator was read again this round.
- Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message; it has no declaration, so there is no signature to compare and nothing to probe for padding.
- No file outside the pull request's own ten roadmap folders is changed; the head merges with main without conflict.
- Title and description read against this head: the description says the pull request adds this roadmap (so: 241 lines added, nothing on main); its sentences on Natale Theorem 3.1 and Corollary 3.2, Natale 2013 Theorem 5.5, DGNO Appendix B, Example 6.9, Theorem 6.16 and Corollary 6.18, on the suppliers of §4.3, on G and its image Γ with the Rep(G) control, and on FiniteQuadraticModuleWittTheory as arithmetic owner each agree with the README. The one that does not is C01. The description has no generated summary block.

Overlap check: read WeaklyGroupTheoreticalBraidImages, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard (and FiniteQuadraticModuleWittTheory, FusionArithmeticAndLifting) as in the previous review, the change adding no object; arithmetic Witt quotient and metric-group dictionary: FiniteQuadraticModuleWittTheory; Ising fusion category: ConcreteFusionCategories, its braidings and central charge: here (§3.2); core classification and pointed core of a centre: here (§4.3); closure of weak group-theoreticalness: FusionArithmeticAndLifting §0.2.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share DMNO, as counted in the earlier reviews; no layer was added, removed or reordered, so the contents were not compared again.

Research link: Layers 0–3 are the Witt group of Davydov–Müger–Nikshych–Ostrik (2013) with the product classification of Davydov–Nikshych–Ostrik (2013); Layer 4 is the core of Drinfeld–Gelaki–Nikshych–Ostrik (2010), with Natale's (2017) classification of weakly group-theoretical cores, used by Green–Nikshych (2019) for braid group images. Rests on the README's References and those texts.

Scope: mainstream mathematics — fusion categories: Davydov–Müger–Nikshych–Ostrik, J. reine angew. Math. 2013; Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. 16 (2010); Davydov–Nikshych–Ostrik, Selecta Math. 19 (2013); Natale, Internat. J. Math. 29 (2018); Green–Nikshych, J. Algebra Appl. 20; venues read from Crossref and arXiv records. No cited author is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
