# Review of IgusaVarietiesAndTorsionConcentration (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of 17 changed lines since `279a23c`: 16 README lines that replace the ids `VB−1` and `VB1`–`VB4` by the sections and layers of VectorBundlesAndIsocrystals, and the line `core = true` of `metadata.toml`, which the merge of main brought in. The previous review had no finding; its small correction is repaired, and every new citation resolves to a section or layer that states what is used. No finding arises. One format note is carried, on untouched text and not blocking; nothing is left for a human to decide.

## N01 — Untouched text: README, 3.0e (line 1334) and the GeometricSatakeAndFusion contract bullet (line 2361) attribute names to that roadmap which it does not use

`satakeCategory`, `heckeConvolution`, `fusionProduct`, `drinfeldFibreRealization` and `normalizedSatakeEquivalence` occur in no other roadmap, and `chevalleyInvolution` is a Tau Ceti Lie-algebra declaration, a different object, so a reader who searches for them finds nothing. Citing the sections of GeometricSatakeAndFusion instead, as 3.0f does with §4.25, would fix it in a separate pull request.

## Previous findings

- The previous report, of `279a23c`, had no finding (no R01). Its C01 (the `VB` ids) is repaired: lines 1269, 1273, 1277, 1812, 2303, 2358, 2359 and 2364 now cite VectorBundlesAndIsocrystals §§0.4, 2.1, 3.1, 4.2 and Layers 0, 2–6; no `VB` id remains. Its N01 is on lines this head leaves as they were and is carried above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.0a, the slope convention of its first Check, against VectorBundlesAndIsocrystals §2.1 as now cited | `ℚ_p/ℤ_p` and `μ_{p^∞}`; supplier Conventions: `D(s,r)` has slope `s/r`, `O(d/h)` is the image of `D(−d,h)` | étale: covariant slope 0, `D(0,1) ↦ O`; multiplicative: slope −1, `D(−1,1) ↦ O(1)`, rank 1, degree 1; SW13: `H⁰ = (M ⊗ B⁺_cris)^{φ=p}` for `μ_{p^∞}`, sections of `O(1)` | agrees: the functor reverses slopes | none |
| 3.0a, full faithfulness and essential image (seeded sample), against SW13 Theorem 5.1.4 | part (ii) at its locator (sw13 line 1881); `G₀ = μ_{p^∞}`, `ℚ_p/ℤ_p` | source: fully faithful on `p`-divisible groups over `O_C/p` up to isogeny, image the bundles with slopes in `[0, 1]`; `O` and `O(1)` have slopes 0 and 1, the two ends | supports the statement as written | none |
| Contract bullet for VectorBundlesAndIsocrystals (line 2364): "`π^m` gives `O(−m)`" | `m = 1`, `m = −1` | `π` is `D(1,1)`, slope 1, image `O(−1)`; `π⁻¹` is `D(−1,1)`, image `O(1)`: the same rule as 0.1 and as the row above | agrees | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.0a | VectorBundlesAndIsocrystals §0.4 | yes, l.91 (Relative period domain and analytic quotient) | yes: constructs `X_S = Y_S/φ^ℤ`, with the `E = ℚ_p` comparison | new citation |
| 3.0a | VectorBundlesAndIsocrystals §2.1 | yes, l.339; its units at l.468 and l.476 | yes: `v`-descent of bundles and the exact tensor isocrystal-to-bundle functor | new citation |
| 3.0a | VectorBundlesAndIsocrystals §4.2 | yes, l.956; unit at l.974 | yes: geometric classification of vector bundles | new citation |
| 3.0a | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.2.20, R07.2.28 | yes, l.3615 and l.4242 | yes: covariant Dieudonné module; Dieudonné theory over `f`-semiperfect rings | unchanged |
| 3.0a | RelativeFarguesFontaine §2.1 | yes, l.1004 | yes: the relative curve | unchanged |
| 3.0a | VStackSheavesAndLisseCategories VS4.0 | yes, l.1058 | yes: bundle stacks and Newton strata, `b ↦ E_b` | unchanged |
| 3.0a | PELModuli M0 | yes, layer at l.166 | layer citation | unchanged |
| Layer 3 Dependencies (l.1812) | VectorBundlesAndIsocrystals Layers 0 and 2–6 | yes, l.45, 337, 716, 926, 1030, 1668 | layer citation; Layer 1 (finite isocrystals) is rightly left out | new citation |
| contract bullets (l.2358, 2359, 2364) | VectorBundlesAndIsocrystals §§2.1, 3.1, 4.2, Layers 0, 2, 5, 6 | yes; §3.1 at l.718 with positive twists, global Proj map and GAGA (l.722–754) | yes: each parenthesis names the layer or section that holds the listed units | new citation |

- **Change since `279a23c`.** 16 README lines in eight places, all citations of one supplier, and one line of `metadata.toml` (`core = true`, identical to main's; the roadmap is number theory, so the key is right). No heading, statement, locator or Lean line changed. Against the merge base the folder's change is 44 README lines (0 headings removed, added or retitled; all 8 layers kept).
- **How the new citations are read.** The content repository's reader of *Needs:* lines, run on this head, gives 3.0a edges to VectorBundlesAndIsocrystals l.91, l.339 and l.956 (§§0.4, 2.1, 4.2) and to no section 0.4, 2.1 or 4.2 of this roadmap: no supplier edge is lost.
- **Source locators checked against the text: 1.** SW13 Theorem 5.1.4, printed p. 49 of the arXiv v2 edition the README cites (the sampled target 3.0a; the other sampled targets lie outside the changed passages).
- **Cross-roadmap citations resolved:** the 9 rows above, at this head.
- **Library declarations opened:** none; the change names none, and `Suggested.lean` declares nothing (its docstring says no headline is statable at the pins), so there is no `#check` comparison and no one-tactic probe.
- **Dependency check:** `depcheck: 118 roadmaps, 556 edges, 0 problem(s)`, no UPWARD or CYCLE line. **Section check:** `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- **Automatic checks:** all passed. **Elaboration:** `lake env lean` on `Suggested.lean` gives no output and exit 0. A citation lead that "IntegralHeckeAndGaloisDeterminants Layer 3" (line 2001) resolves nowhere is no defect: the line reads "Layer 3a", which exists on main.
- **The pull request's text.** The description's entry for this roadmap (the dual kernel in 3.0f and the contract; "Citations of the ids `VB−1` and `VB1`–`VB4` … name its sections and layers") agrees with the head.

Filed text: none found.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentrationPartII and EndoscopicTransferAndUnitaryTraceComparison as in the earlier reviews; the change touches no object of this roadmap, so nothing new is shared. The curve, bundle and classification theory cited stays VectorBundlesAndIsocrystals'. No other open pull request changes this folder, and no cited id is dropped.

Source independence: changed passages only. 1 passage compared with 1 source (3.0a's statement with sw13 line 1881): nothing shared beyond the dozen words the mathematics forces; the 16 changed lines themselves alter citations only. Largest share csnc, as in the earlier reviews (81 of about 204 locators). No layer is added, removed or reordered, so the contents were not compared again.

Research link: Layer 7 states Koshikawa's generic vanishing (2021), which removes hypotheses of Caraiani–Scholze (2017, 2019). It is the input to Caraiani–Newton (2023) for modularity over imaginary quadratic fields and to automorphy lifting over CM fields (Allen et al., 2023). This rests on the README's summary and its sources kos21, cs17, cn23 and acc23.

Scope: mainstream mathematics — number theory. Caraiani–Scholze, Annals of Mathematics 186 (2017) and 199 (2024), both verified on the journal's pages, state the notions and the semiperversity theorem; the main theorem's source, Koshikawa (arXiv 2021), is an unpublished preprint and counts with them. No cited work is the pull request author's.

## Not verifiable

- The kinds that the pull request's fingerprint-change record gives for this folder's sections: no fingerprint report was available for this head, so they were not checked.

## Source issues

- none

## For the human reviewers

- none
