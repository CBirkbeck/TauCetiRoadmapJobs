# Review of BraidedFusionWittAndCores (pull request #6418 at c41f2cf)

**Verdict:** accepted

**Summary.** Accepted: the folder is byte-identical to the head the previous review accepted, and the pull request's title and description, read against this head, say nothing about this roadmap that the head contradicts. The one supplier section this roadmap cites that the new head changed, BraidedFusionAndModularData §4.1, still states what §3.2 here uses. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report (of `c6b93de`) had no finding, no small correction and no format note.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.2 Ising central charge is a primitive 16th root of unity (cites BraidedFusionAndModularData §4.1, whose text this head changed: one exponent N kills every simple twist, over any algebraically closed field of characteristic zero) | Ising twists 1, ζ₁₆^k (k odd), −1; semion ℤ/2 with twists 1, i | Ising: N = 16 gives 1, ζ₁₆^(16k) = 1, (−1)^16 = 1, and N = 8 fails (ζ₁₆^(8k) = −1); semion: N = 4, N = 2 fails (i² = −1). Gauss sum 1 + 2ζ₁₆^k − 1 = 2ζ₁₆^k, of modulus 2 | holds; the supplier's statement covers the use | none |
| 3.2 pointed ℤ/4 square of the Ising class has order 8 | ℤ/4 with q(x) = ζ₈^(x²) | 1 + ζ₈ − 1 + ζ₈ = 2ζ₈, so ξ = ζ₈ = (ζ₁₆)², order 8 | holds | none |

The rows of the previous reviews for the other statements stand as in the previous review, of `c6b93de`: the folder's diff is empty.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | BraidedFusionAndModularData §§3.1, 4.1 | yes (this pull request) | yes | §4.1 gained one sentence naming its acceptance target over a general field; the mathematical statement (finite order of all simple twists, no nondegeneracy) is unchanged |
| 1.1, 1.2, 4.1, 4.3 | BraidedFusionAndModularData §§0.1–0.2, 1.2, 2.3, 4.2 | yes (this pull request) | yes | text unchanged since `c6b93de`; the changed Conventions line (double left dual written `ᘁ(ᘁX)`) and §0.3 are not used here |

- Change since `c6b93de`: 0 lines in the folder. In the pull request, three files changed: the README and `Suggested.lean` of BraidedFusionAndModularData and the fingerprint record. Outside the pull request's own ten folders and its record file, nothing differs from main.
- Title and description read against this head. For this roadmap: the six `metadata.toml` files the pull request adds all carry `core = true`, as the description says, and they are all it adds; `Suggested.lean` here states no theorem and its docstring names the missing carriers, as described; §4.3 consumes FusionArithmeticAndLifting §§0.1–0.3 and BasedRingsAndFusionGradings §3.3, as described; the description states that the pull request adds this roadmap. For the new opening section: "only three files changed against `c6b93de`" holds; the BraidedFusionAndModularData text it describes (§0.3 Needs line, §4.1 acceptance target, the Conventions line, a general-field block of nine admitted statements) is what the head shows; §1.5 of the open revision of BraidedFusionAndModularData that it cites carries the quoted title at that revision's head; the pins it names (Lean v4.37.0-rc1, Tau Ceti `9843f4f`, Mathlib `9a422c5`) are the manifest's; its count of 45 classified fingerprint transitions (43 editorial, 2 strengthened) agrees with the fingerprint check at this head. The description has no generated summary block. The end of the description lies beyond the quoted part and was not read.
- Core key: `topic = "math.QA"`, `core = true`; correct for a roadmap that builds algebra.
- Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; no upward or cyclic edge. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message; it has no declaration, so there is no signature to compare and nothing to probe for padding.
- Seeded sample: no target of it lies in a changed passage; all eleven stand as verified in the earlier reviews. No source locator was read again this round.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: read WeaklyGroupTheoreticalBraidImages, WeaklyGroupTheoreticalCompositionSeries, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard (and FiniteQuadraticModuleWittTheory, FusionArithmeticAndLifting) as in the previous reviews; the lists name the same roadmaps and the folder's text is unchanged. Arithmetic Witt quotient and metric-group dictionary: FiniteQuadraticModuleWittTheory; Ising fusion category: ConcreteFusionCategories, its braidings and central charge: here (§3.2); core classification and pointed core of a centre: here (§4.3); closure of weak group-theoreticalness: FusionArithmeticAndLifting §0.2.

Source independence: changed passages only; the folder's diff is empty, so 0 passages compared; largest share DMNO, as counted in the earlier reviews; no layer was added, removed or reordered, so the contents were not compared again.

Research link: Layers 0–3 are the Witt group of Davydov–Müger–Nikshych–Ostrik (2013) with the product classification of Davydov–Nikshych–Ostrik (2013); Layer 4 is the core of Drinfeld–Gelaki–Nikshych–Ostrik (2010), with Natale's (2017) classification of weakly group-theoretical cores, used by Green–Nikshych (2019) for braid group images. Rests on the README's References and those texts.

Scope: mainstream mathematics — fusion categories: Davydov–Müger–Nikshych–Ostrik, J. reine angew. Math. 2013; Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. 16 (2010); Davydov–Nikshych–Ostrik, Selecta Math. 19 (2013); Natale, Internat. J. Math. 29 (2018); Green–Nikshych, J. Algebra Appl. 20; venues read from Crossref and arXiv records. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The part of the description after the quoted text's cut: not read against the head.

## Source issues

- none

## For the human reviewers

- none
