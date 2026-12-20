# Review of ArithmeticTensorPrices (pull request #7134 at 4279a1f)
**Verdict:** needs changes

**Summary.** An incremental re-review of 1 changed line since `78f175a`: the branch merged main, which brought `core = true` into `TauCetiRoadmap/ArithmeticTensorPrices/metadata.toml`; the line is right for a number-theory roadmap and equals main's, so the folder's change against main is still the one sentence of the scope paragraph, which is sound. The one finding of the previous review remains, in text this pull request does not touch: the roadmap is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier. One small correction (the description does not mention the new fingerprint record file) and two format notes on untouched text, none blocking; the order of the two merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main and takes SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A roadmap on main may consume only the pinned libraries and roadmaps on main, so that every section it cites can be opened on main. A reader of main who follows the `*Needs:*` lines of Layers 3–9 and 11 (for instance "SpectralPointsOfPlacedTensors 1.2 (flattening ranks of labels)", line 293; lines 324, 332, 345, 366, 374 and others, 51 mentions in the README) finds no such folder. I ran the check of supplier direction at this head: it reports one problem, an upward edge from ArithmeticTensorPrices (on main) to SpectralPointsOfPlacedTensors at README lines 293, 324, 332, 345, 366 and 374. I confirmed it: `TauCetiRoadmap/SpectralPointsOfPlacedTensors/` exists neither on main (02b0655) nor at this head; the roadmap is still an open pull request, whose head has 1.2 "Labels and wires" and 6.1 "Wire systems, supplies and the upper price". The edge is not made by this change: the lines are the same at the merge base.

The smallest repair changes no text of this folder: the edge disappears when SpectralPointsOfPlacedTensors reaches main, and this pull request merges after it. Withdrawing the citations and stating the cited sections of that roadmap here would plan an open roadmap a second time and is not asked for.

## C01 — The description does not mention the record file the pull request now adds outside the roadmap folders.

Since the previous review the pull request adds `goals/fingerprint-changes/closed-roadmap-references.toml`, which classifies the changes to EllipticSystemsAndElasticity 4.4 and TimeHarmonicScattering 1.2 as editorial, as the repository's rule on changing a section requires. The description lists the ten roadmaps and the checks run but not this file, so a reader of the description does not learn that the pull request changes something outside the ten folders. A sentence under "Checks run" would do: "The two sections whose fingerprint changes (EllipticSystemsAndElasticity 4.4, TimeHarmonicScattering 1.2) are recorded as editorial in `goals/fingerprint-changes/closed-roadmap-references.toml`." Nothing in the file concerns ArithmeticTensorPrices: the fingerprint check, run at this head against main, reports two changed sections of two roadmaps, both recorded, and none of this roadmap.

## N01 — Untouched text: `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, the Check of 1.5 (line 121) and the Layer 1 Examples (line 126) write the mesh as (ℤ/17) × 3ℤ, which reads as the cyclic group of order 17. The subgroup (1/17)ℤ × 3ℤ of ℝ² is meant; its dual is the stated 17ℤ × (1/3)ℤ. For a separate pull request.

## N02 — Untouched text: `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, the Check "The term b is needed" of 6.2 (line 452) says "With b = 0 every row is dropped", but b = 0 is not admissible for three rows (6.2 asks |R| ≤ 2^b). "With the threshold a_i ≤ P in place of a_i ≤ P + b" would say what the example shows. For a separate pull request.

## Previous findings

- R01 — not repaired: line 293 still reads "SpectralPointsOfPlacedTensors 1.2 (flattening ranks of labels)"; the supplier's folder is absent on main (02b0655) and at this head. Written again as R01 above.

## Verified sound

The diff since `78f175a` changes no statement; the first row is for the statement the pull request's changed sentence cites.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Scope paragraph, line 916: softmax on vectors (StructuredBlockOperators) is another object than soft_w of 8.1, which is `TauCeti.softMaximum` at β = (ln 2)/w | c = (2, 0), w = 2; c = (0, 0), w = 1 | soft₂(2,0) = 2·log₂(2+1) = 3.170 and ln(e^(2β)+1)/β = 2·ln 3/ln 2 = 3.170 at β = (ln 2)/2; soft₁(0,0) = log₂ 2 = 1 = ln 2/ln 2; softmax(2,0) = (0.881, 0.119), a vector | holds | none |
| `metadata.toml`: `core = true` | topic math.NT; headline targets (transference, adelic covering, two-error ranks, tensor prices) | number theory is a core area; the line at this head equals main's (`topic = "math.NT"`, `core = true`), so the folder's diff against main has 0 lines in this file | correct | none |
| R01: supplier edge to SpectralPointsOfPlacedTensors | main at 02b0655; this head; the open head | folder absent on main and at this head; present at the open head with 1.2 and 6.1 | upward | R01 |

The rows of the previous review for untouched statements stand as in the previous review, of `78f175a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope paragraph (line 916) | GeometryOfNumbersAndQuadraticArithmetic 4.4 | yes, main | yes | unchanged since the previous review |
| Scope paragraph (line 916) | DiophantineApproximationAndTranscendence 0.4 | yes, main | yes | unchanged |
| Scope paragraph (line 916) | GlobalFields 3.3, 4.2 | yes, main | yes | unchanged |
| Scope paragraph (line 916) | SpectralPointsOfPlacedTensors 6.1 | open head only | yes | "Wire systems, supplies and the upper price"; not on main (R01) |
| Scope paragraph (line 916) | StructuredBlockOperators (no section) | open head only | yes | row normalisation and softmax on finite matrices; a remark on a neighbour, not a supplier |

- Change since `78f175a`: one line, `core = true` in `metadata.toml`, brought by the merge of main; README and `Suggested.lean` are byte-identical to the head the previous review read. No section, target or source is added.
- Source locators checked against the text: 0 new; the changed line cites no source. The fifteen sampled targets lie in untouched text.
- Library declarations opened at the pins: `TauCeti.softMaximum` (TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean), still present.
- Cross-roadmap citations resolved: 5 in the pull request's changed sentence (table above). ReinforcementLearningConvergence occurs nowhere in the folder.
- Record: 12 layers at the merge base (2c403a8), 12 at the head; no heading or Lean declaration removed, added or restated.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with ten `declaration uses 'sorry'` warnings and nothing else.
- Automatic checks: the section check reports 0 findings; the dependency check reports the one upward edge (R01); the fingerprint check reports 2 sections of 2 other roadmaps, both classified, 0 problems. The open pin-bump revision that also changes this roadmap merges cleanly with this head.
- Pull request text: the row for this roadmap quotes the old and the new sentence exactly; "none was a supplier, a *Needs:* entry or a Lean declaration" holds for this folder; C01 is the one omission.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation, GlobalFields; shared: soft maxima → Tau Ceti `TauCeti.softMaximum` with the extension to −∞ and w = 0 owned here (Part II cites 8.1); widths of sets → SpectralPointsOfPlacedTensors 6.1, width functions → 8.4 here; adelic Minkowski lemma → GlobalFields 3.3, 4.2; nothing owned twice.

depcheck output:

    UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#507) at README lines [293, 324, 332, 345, 366, 374]
    depcheck: 52 roadmaps, 177 edges, 1 problem(s)

section check output:

    sections: 0 finding(s) against 2c403a8d8899 (CYCLE, UNRESOLVED and HELD block)

Source independence: changed passages only: 0 passages compared, since the change since the previous review is one metadata line and the pull request's changed sentence cites no source; largest share ATG, as counted when the roadmap was added (10 of 19 locator sentences); contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings); Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). Rests on the README and on ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for ATG, ACT and OAI26lib (OpenAI mathematics collection, unrefereed, read in the cache). Field: number theory and tensor rank, mathematics. The pull request's author matches no cited author. This change adds no section, target or source.

## Not verifiable

- Ban93, Weil1974, Cassels1967: recorded as uncertified, not in the cache; the changed passages do not rest on them.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the new file under `goals/fingerprint-changes/`; that file is the record the repository's own rule requires of a pull request that changes a section's fingerprint, and it classifies sections of two of the pull request's other roadmaps.

## Source issues

- none

## For the human reviewers

- Merge order: main's ArithmeticTensorPrices cites SpectralPointsOfPlacedTensors (README lines 293–658 and others), which is still an open pull request. Whether this one-sentence cleanup may merge before that supplier is yours to decide; the change does not create the edge.
