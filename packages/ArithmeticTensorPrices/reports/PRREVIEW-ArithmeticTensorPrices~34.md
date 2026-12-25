# Review of ArithmeticTensorPrices (pull request #7719 at ad5954d)
**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has not changed since `f8019b2` (0 lines), so the two findings of the previous review stand as they were. Neither is about the mathematics of the added sections 8.6 and 8.7, which was recomputed last round and is correct: the roadmap is on main and names SpectralPointsOfPlacedTensors, which is still not on main, as a supplier (it closes when that roadmap merges, not by a change of text), and the sentence added to the Dependencies of Layer 8 still cites that roadmap's sections without a sign (two characters repair it). One small correction and two format notes, none blocking. The order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier; 8.6 adds a citation of it.

A roadmap on main may consume only the pinned libraries and roadmaps on main, and a reader of main who follows the needs of 8.6 cannot open the sections it cites. The needs line of 8.6 (line 621) reads "SpectralPointsOfPlacedTensors §§1.1 and 1.3". Main (at abace73) has no folder of that name; the roadmap exists only at the head of open pull request #6836 (now f09cf97), where §1.1 (grouping along maps, padding as the injective case) and §1.3 (placed tensors, one format, products, T_x padded to a finite S) state what 8.6 uses. The dependency check prints `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors` at README lines 293, 324, 332, 345, 366 and 374, all text main already has.

The smallest repair changes no text: this pull request merges after #6836, as the merge order in its description already says. Removing the citation from 8.6 alone would not remove the edge, since Layers 3–12 of main's README rest on that roadmap.

## R02 (P2) — The sentence added to the Dependencies of Layer 8 cites "SpectralPointsOfPlacedTensors 1.1 and 1.3", a list in which the ids carry no sign and are read as this roadmap's own 1.1 and 1.3.

This roadmap has sections 1.1 (dual groups) and 1.3 (the minimum and the smoothing parameter), and the tools that build the schedule from Dependencies paragraphs drop an id with no sign of its own, after a roadmap's name, whenever the citing README defines that id: the supplier edge of 8.6 is lost there, or a false edge from 8.6 to this roadmap's Layer 1 appears. The sentence is at line 651: "8.6 uses 8.1, 8.2, 8.4, SpectralPointsOfPlacedTensors 1.1 and 1.3, and Mathlib's absolute values." The needs line of 8.6 (line 621) has the unambiguous form, so the two lines disagree in form about the same citation.

The repair is the form of line 621: "SpectralPointsOfPlacedTensors §§1.1 and 1.3" in the added sentence. Nothing else in the paragraph is asked to change.

## C01 — ArithmeticTensorPrices §8.6 is added by this pull request and by #8262 (ArithmeticTensorProductFormulaPartIX).

The second to merge renumbers its addition and its citations. The description's order for the shared folder puts this pull request before #8262, so on that order nothing changes here.

## N01 — The reference entry for OAI26lib says "For 8.6 also its folder lean/OAI/NumberTheory/HeckeWeil", but 8.7 names files of that folder as context too.

"For 8.6 and 8.7 also its folder …" (line 1041) would cover both.

## N02 — Untouched text: the Conventions bullet "Sources" (README, line 28) does not list 8.7 among the sections that cite no published source.

8.7 says of itself, correctly, that no published source is cited. Line 28 is old text that a supplier addition leaves alone: its list can take 8.7 at the roadmap's next revision, not in this pull request.

## Previous findings

- R01 — not repaired: line 621 still reads "SpectralPointsOfPlacedTensors §§1.1 and 1.3" and the supplier is not on main (abace73). It is R01 above.
- R02 — not repaired: line 651 still reads "8.6 uses 8.1, 8.2, 8.4, SpectralPointsOfPlacedTensors 1.1 and 1.3, and Mathlib's absolute values." It is R02 above.
- C01 (two adders of 8.6), N01 and N02 of the previous review stand as C01, N01 and N02 above; none blocks.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Dependencies sentence for 8.6 (line 651) against its needs line (line 621) | item by item | both: 8.1, 8.2, 8.4, SpectralPointsOfPlacedTensors 1.1 and 1.3, Mathlib absolute values; line 621 has "§§", line 651 has none | content agrees, form differs | R02 |
| 8.6, Check "ℓ² size" (cited by the changed-text row above; recomputed) | (3, 4) = (3, 0) + (0, 4), λ = 1 | soft_(1/2)(log₂ 3, 2) = ½·log₂(9 + 16) = 2.321928; log₂ 5 = 2.321928 | holds | none |

The rows of the previous review for the untouched statements (8.6 against ACT Theorem A.1, its laws and Checks, 8.7(a) and (b), 8.1, the consumer sentence) stand as in the previous review, of `f8019b2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.6 | SpectralPointsOfPlacedTensors §1.1 | at its open head f09cf97; not on main | yes: grouping along a map, padding as the injective case, `pad` for S ⊆ S′ | R01 |
| 8.6 | SpectralPointsOfPlacedTensors §1.3 | at its open head f09cf97; not on main | yes: placed tensors, one format, products, T_x padded to a finite S ⊇ x(I) | R01 |

- Change read: none in the folder since `f8019b2` (0 insertions, 0 deletions); the one file changed since then is `TauCetiRoadmap/MeanWidthAndCauchyFormulas/README.md`, a folder of this pull request with a review of its own.
- Cross-roadmap citations resolved again: 2 (the rows above), at the new head of #6836; the consumer ArithmeticTensorProductFormula still cites §8.6 (its 2.5) and §8.7 (its 7.4) of this roadmap.
- Fingerprint record: Layer 8 `strengthened`, 8.1–8.5 `editorial` (their text unchanged; only the layer's Dependencies paragraph gains sentences); both kinds right, and the check reads each as recorded.
- Elaboration: `Suggested.lean` gives ten `sorry` warnings and nothing else.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#532) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 128 roadmaps, 598 edges, 1 problem(s)` (R01). Section check: `sections: 0 finding(s) against c3f1592440b9`, citations of SpectralPointsOfPlacedTensors read at the head of #6836 (f09cf97).
- Outside the pull request's own folders and its record: no change.
- Pull request text: the title and description describe this head; the supplier-additions paragraph names 8.6, 8.7, the five lists and the record, and the merge order names #6836 before this pull request.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and SpectralPointsOfPlacedTensors; nothing shared: 8.6 and 8.7 are owned here and cited by ArithmeticTensorProductFormula §§2.5 and 7.4. The id 8.6 is also added by #8262 (C01). The heads of #7833 and #8262 conflict with this one in this README, and the description states the order of the shared folder.

Source independence: changed passages only; no passage changed since `f8019b2`, so 0 passages compared with 0 sources at this head (the previous review compared 3 passages with ACT at Theorem A.1, none shared). Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings). Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026), and 8.6 is the archimedean case of ACT Theorem A.1 (2). Rests on the README and on ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math, unrefereed): the added 8.6 is its HeckeWeil/T/Defs.lean `Price` with the archimedean flag, and 8.7 is Gibbs.lean `Prob.expansion` and Ghz.lean `ghz_hasSum`. Field: mathematics. CBirkbeck matches no cited author.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; no changed passage depends on them.
- The files of OAI26lib under lean/OAI/NumberTheory/HeckeWeil are not among the cached texts; the README cites them as context only.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, still open as #6836, throughout Layers 3–12 of its README, and 8.6 adds one more citation (line 621). The description's merge order puts that supplier first; whether to hold this pull request for it is yours to decide.
