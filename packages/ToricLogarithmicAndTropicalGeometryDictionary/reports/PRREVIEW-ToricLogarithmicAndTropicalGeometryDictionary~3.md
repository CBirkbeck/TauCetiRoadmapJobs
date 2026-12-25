# Review of ToricLogarithmicAndTropicalGeometryDictionary (pull request #9040 at 11dfe34)
**Verdict:** accepted

**Summary.** Accepted: no findings. This is an incremental re-review of the 10 lines changed since `d2650db`: the Summary now names the seven results the dictionary is written for, and the list agrees item by item with Downstream consumers; no statement, section, source or Lean declaration changed. The description's sentence on the four groups is repaired. One small correction (a validation clause of the description that the supplier addition makes false) and two carried format notes remain, none blocking; one point about the errata register is left for a human.

## C01 — The description says the diff outside the folder has no path, but the pull request adds a section to ConeComplexesAndSubdivisions

The Validation paragraph ends by saying that the diff has no path outside the roadmap folder. The pull request's diff against main has four paths, one of them `TauCetiRoadmap/ConeComplexesAndSubdivisions/README.md`, which gains §2.5 (42 lines); the description's own "Supplier additions" paragraph says so. A reader who trusts the validation line would not look at that folder. A correct clause: "outside the roadmap folder the diff changes only `TauCetiRoadmap/ConeComplexesAndSubdivisions/README.md`, where it adds §2.5".

## N01 — The addition ConeComplexesAndSubdivisions §2.5 adds no References entry for Geraschenko–Satriano and no Downstream-consumers entry for this roadmap

That README keeps both lists. The unit cites the paper in full inline, so only the bookkeeping is missing: one line in each list.

## N02 — Layer 8's Dependencies paragraph ends with a negation

"8.3–8.4 use nothing from 7.1–8.2" (line 1882) stands inside the paragraph that is read for section ids. It would be better as a sentence after the paragraph, or dropped.

## Previous findings

- The previous report had no finding (R).
- C01 — repaired: the description now reads "The roadmap has four groups, independent except that the Artin cones of 5.2 are toric stacks of 1.1."
- C02 — repaired: the Summary's second sentence reads "This roadmap is a dictionary of it, written for results stated in it: resolutions of toric subvarieties by line bundles and virtual resolutions, the KSBA moduli of stable log Calabi–Yau surfaces, …".
- N01 — not repaired: ConeComplexesAndSubdivisions is unchanged since `d2650db`; N01 above.
- N02 — not repaired: "8.3–8.4 use nothing from 7.1–8.2" still closes Layer 8's Dependencies; N02 above.

## Verified sound

| statement | instances tried | values computed (README / check) | result |
|---|---|---|---|
| Summary, the seven results named (changed) | each against Downstream consumers and the source titles | 7 of 7 match: Hanlon–Hicks–Lazarev, Alexeev–Arguz–Bousseau, Chan–Leung–Ma, Gross–Siebert, Iribar López, Mihatsch, Yang Li; no roadmap named, none states them | true |
| 3.1 `exists_fanRing_projections` (cited by the changed Summary's fact list) | fan of `ℙ¹`: cones `ℝ≥0`, `ℝ≤0`, `{0}` | fan ring `R[x,y]/(xy)`; `a + x·f + y·g ↦ (a + x·f, a + y·g)` in `R[x] × R[y]`; zero image forces `a = 0`, `f = 0`, `g = 0` | injective, holds |
| Description, groups sentence | *Needs* line of 5.2 | lists 1.1; no other edge between the four groups | description true |

The rows for untouched statements stand as in the previous review, of `d2650db`.

- No section of the folder changed, so no supplier citation of a changed section exists and the citation table has no new row; the 75 rows of the previous review stand.
- Source locators checked against the text: none added by the diff; the seven titles named in the new sentence were compared with the manifest records.
- Automatic checks, run again at this head: the dependency check prints `depcheck: 134 roadmaps, 672 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s)`, with MinimalModelProgramDictionary and NormalizedLinksAndModelFunctions read at the heads of the open pull requests that add them. Elaboration with `lake env lean`: two `sorry` warnings (the two theorems) and nothing else. `Suggested.lean` and `metadata.toml` (`core = true`, `math.AG`) are unchanged since `d2650db`.
- Pull request's text: title and every prose sentence read against the head and the diff against main (4 paths, 2355 insertions, 0 deletions; new roadmap; 5 Lean declarations added); one sentence false (C01). The summary block names the seven results the README's Summary now names; the filed text gives no end goal and the block names none.
- Filed text: one changed paragraph (the Summary) compared; departures: none. The filed "Why it matters" names no end goal, and the new sentence adds none beyond the results the filed sources and Downstream consumers give.
- Overlap check: read ConeComplexesAndSubdivisions, ToroidalEmbeddings and NormalizedLinksAndModelFunctions; nothing shared beyond what the previous review recorded as cited (stacky fans in ConeComplexesAndSubdivisions §2.5, added here; toric log schemes in ToroidalEmbeddings; models and skeleta in NormalizedLinksAndModelFunctions). The overlap report at this head lists no shared id, no dropped id and no second copy.

Source independence: changed passages only; 1 passage compared with the titles of 7 sources, nothing shared beyond the standard names of the results; arrangement not compared again (no layer added, removed or reordered). Largest shares as before: acgs-punctured-log-maps, 40 of about 250 locators.

Research link: Layers 3–4 are the Gross–Siebert data (2011) with which Chan–Leung–Ma (2025) smooth maximally degenerate Calabi–Yau spaces; Layers 5–6 the punctured maps of Abramovich–Chen–Gross–Siebert behind intrinsic mirror symmetry (Gross–Siebert 2026); Layers 7–8 Mihatsch's δ-forms (2024) and Mustaţă–Nicaise weight functions. Rests on the README's Downstream consumers and the sources read.

Scope: mainstream mathematics — headline facts in Gross–Siebert, Ann. of Math. 174 (2011), and Chan–Leung–Ma, Forum Math. Pi 13 (2025), both verified (arXiv journal reference; publisher's page); other notions in Trans. AMS 367 (2015), JAMS 18 (2005), Duke 173 (2024), by manifest record. No cited author matches the pull request's author.

## Not verifiable

- Nothing new: the diff adds no locator. The items of the previous review stand (Olsson's text is recorded as paywalled; locators outside that review's sample were not opened).

## Source issues

- none

## For the human reviewers

- The first review's report lists two misprints (Gross–Siebert (1.5), Chan–Leung–Ma Definition 2.15: product for quotient). Both sources print a fraction; if those entries reached the errata register, they should be removed.
