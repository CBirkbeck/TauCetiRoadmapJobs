# Review of BraidedFusionWittAndCores (pull request #6418 at c6b93de)

**Verdict:** accepted

**Summary.** Accepted: since the review of `158e1d9` the folder changed by one line, `core = true` in `metadata.toml`, which is the repair that review asked for and is correct for a roadmap that builds algebra. The merge of main changed three supplier READMEs; every section this roadmap cites is still present under its id and the cited statements are unchanged. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report (of `158e1d9`) had no finding and no format note. Its one small correction:

- C01 — repaired: `TauCetiRoadmap/BraidedFusionWittAndCores/metadata.toml` now reads `topic = "math.QA"` then `core = true`; the description lists this roadmap among the six that now set the key.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.2 Ising central charge is a primitive 16th root of unity; its square is a pointed ℤ/4 class of order 8 (cites PivotalSpherical §6.3 and BraidedFusionAndModularData §§3.1, 4.1, whose READMEs the merge changed) | Ising: d = 1, √2, 1, θ = 1, ζ₁₆^k (k odd), −1; ℤ/4 with q(x) = ζ₈^(x²) | Gauss sum 1 + 2ζ₁₆^k − 1 = 2ζ₁₆^k, modulus 2 = √4, ξ = ζ₁₆^k, order 16; ℤ/4: 1 + ζ₈ − 1 + ζ₈ = 2ζ₈, ξ = ζ₈ = (ζ₁₆)², order 8 | holds; both sides agree | none |
| 3.2 Check: the semion form q(1) = i on ℤ/2 has Witt order 8 and is not a centre | ℤ/2, q(1) = i | Gauss sum 1 + i = √2·ζ₈, ξ of order 8; a Lagrangian algebra would have FPdim √2, not an integer sum of dimensions 1 | holds | none |

The rows of the previous reviews for the other statements stand as in the previous review, of `158e1d9`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2, 4.3 | PivotalSpherical §§6.3, 6.9 | yes (this pull request, merged with main) | yes | the merge changed 6.1, 6.2, 6.8, Layer 11 and added Layer 12; the text of 6.3 and 6.9 is unchanged |
| 1.1, 1.2, 3.2, 4.1, 4.3 | BraidedFusionAndModularData §§0.1–0.2, 1.2, 2.3, 3.1, 4.1–4.2 | yes (this pull request, merged with main) | yes | main added §§1.3, 1.4 and 3.4; no cited section was renumbered or reworded |
| 4.3 | FusionArithmeticAndLifting §§0.1–0.3 | yes (this pull request) | yes | its one changed line is in the supplier contracts, outside §§0.1–0.3 |
| 4.3 | BasedRingsAndFusionGradings §3.3 | yes (this pull request) | yes | only its `metadata.toml` changed |
| 3.2 | FiniteQuadraticModuleWittTheory §§1.1, 2.1–2.2 | yes (this pull request) | yes | only its `metadata.toml` changed |
| 4.1 | TannakianCategories §4.4 | yes (main) | yes | README unchanged since `158e1d9` |
| 0.1–0.2, 4.1–4.3 | TensorGroupActionsAndEquivariantization §§0.3, 1.1–1.2, 2.1–2.2, 3.1–3.2 | yes (main) | yes | README unchanged since `158e1d9` |

- Change since `158e1d9`: 1 line in the folder (`core = true`); README.md and Suggested.lean are byte-identical. Outside the pull request's own ten folders and its record file, nothing differs from main.
- Core key: the roadmap builds algebra (étale algebras and local modules in braided fusion categories, the Witt group, the core); the other roadmaps of this pull request in the same area carry the key as well.
- Cross-roadmap headings resolved again at this head: 38 section headings in ten supplier READMEs (every id on the eleven `*Needs:*` lines); all present, each exactly once.
- Seeded sample: no target of it lies in a changed passage; all eleven stand as verified in the earlier reviews. No source locator was read again this round.
- Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; no upward or cyclic edge. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message; it has no declaration, so there is no signature to compare and nothing to probe for padding.
- Fingerprints: no unit of this folder changes fingerprint.
- Title and description read against this head: the new opening section says the six new algebra roadmaps, this one among them, now set `core = true`, which the head shows; it says the head merges main into `158e1d9`, and the folder's README and Lean file are indeed unchanged. The earlier sentences about this roadmap (its inputs and locators, the suppliers of §4.3, G and its image Γ, the empty Suggested module) agree with the head as before. The description has no generated summary block.
- Filed text: none found.

Overlap check: read WeaklyGroupTheoreticalBraidImages, WeaklyGroupTheoreticalCompositionSeries, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard (and FiniteQuadraticModuleWittTheory, FusionArithmeticAndLifting) as in the previous reviews; the lists name no roadmap with a higher score than before and the folder's text is unchanged. Arithmetic Witt quotient and metric-group dictionary: FiniteQuadraticModuleWittTheory; Ising fusion category: ConcreteFusionCategories, its braidings and central charge: here (§3.2); core classification and pointed core of a centre: here (§4.3); closure of weak group-theoreticalness: FusionArithmeticAndLifting §0.2.

Source independence: changed passages only; the one changed line is a metadata key, so 0 passages compared; largest share DMNO, as counted in the earlier reviews; no layer was added, removed or reordered, so the contents were not compared again.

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
