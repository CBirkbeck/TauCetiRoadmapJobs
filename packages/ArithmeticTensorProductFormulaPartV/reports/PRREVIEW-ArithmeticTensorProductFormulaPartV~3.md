# Review of ArithmeticTensorProductFormulaPartV (pull request #8409 at 9254d53)
**Verdict:** accepted

**Summary.** Accepted: no findings. This is an incremental re-review of the two lines changed since 4cd753f: the worked example on the return rail now carries the hypotheses of 9.3 and is true as written. The pull request's title and description were read against this head; they are accurate except that they do not mention the fingerprint-change record the pull request now adds. There are two small corrections and no format notes, none blocking; the licence question of the previous review stays with the human reviewers.

## C01 — The description does not mention the fingerprint-change record, and its validation line counts no path outside the folder

The pull request now adds `goals/fingerprint-changes/CATZeroSpaces-10cec29d.toml`, which classifies as editorial the changes that the added Dependencies lines make to CATZeroSpaces §§1.1–1.3, 5.1, 5.2 and Layers 1 and 5. The description does not name this file, and its validation paragraph still reports that no path outside the roadmap's folder changes, while the head changes three files outside `TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/` (the CATZeroSpaces README and `Suggested.lean`, and the record). A sentence after the paragraph on the supplier additions would make it right: "The added Dependencies lines change the fingerprints of CATZeroSpaces §§1.1–1.3, 5.1, 5.2 and Layers 1 and 5; `goals/fingerprint-changes/CATZeroSpaces-10cec29d.toml` records each as editorial", with the validation line reading "nothing outside the folder changes other than the CATZeroSpaces additions and their fingerprint-change record".

## C02 — The fingerprint-change record leaves one changed unit of CATZeroSpaces unclassified

The record has seven entries, but the pull request changes eight fingerprints of CATZeroSpaces against its merge base: the roadmap-level unit `CATZeroSpaces.0` (the text outside the layers, where the two Mathlib entries `Finset.expect` and `ProperSpace`, `IsCompact.exists_isMinOn` were added under the supplier contracts, lines 878–879 of `TauCetiRoadmap/CATZeroSpaces/README.md`) goes from `1f54d1009557` to `941ca68b81d8` and has no entry. Running the repository's fingerprint check against the merge base prints "7 editorial, 0 strengthened, 1 unclassified". The record needs an entry for that unit, with the kind the author reads from the change. This concerns the CATZeroSpaces side of the pull request and no statement of this roadmap.

## Deferred findings

- D01 — stands

## Previous findings

The previous report has no finding (R); its two small corrections are accounted for.

- C01 — not repaired: deferred (D01). CATZeroSpaces §5.3 is still added both here and by the pull request adding ArithmeticTensorProductFormulaPartX; the description's shared-folder order puts this one first.
- C02 — repaired: "given an exact price H on ℝ^k over ℚ, a family φ … and a thermal family for (H, φ, t) with 0 < t ≤ 1 … for every m ∈ ℕ and every precision z ∈ ℕ with 3(4k + 2) ≤ t·(z − k·n)" (line 995).

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| Worked example, return rail (line 995), against 9.3 | k = 1, n = 100, t = 1, m = 0; z = 110, 118; t = 1/2; k = 0; a at the bound | bound 200 − 18 − 100 = 82; z needs 18 ≤ z − 100, so z ≥ 118; z = 110 now excluded; t = 1/2: bound 132, z ≥ 136; k = 0: bound −6 − t·m, 6 ≤ t·z | holds; every hypothesis of 9.3 present (H, φ, D, t, m, z, Near_z, abs(f) ≤ 2^m, rail view) |
| same sentence, "any cost below" | a = 82 in the first instance | 9.3 forbids a ≤ 82 (82 + 100 ≤ 182); the sentence claims a < 82 only | true, weaker than 9.3 at the endpoint |
| 9.1 as cited by the sentence | paid at 2k·n; c_C = 0 | 9.1(iii): P(ι∘ret) = 2k·n·ln 2; Check of 9.1: ret paid at 2k·n | holds |

The rows for the untouched statements stand as in the previous review, of 4cd753f.

- The changed passage cites no other roadmap, so no row of the supplier-citation table changes; the citations of CATZeroSpaces §§1.4 and 5.3 resolve at this head (sections at lines 204 and 623 of its README, *Needs:* lines at 230 and 680).
- The four list lines added to CATZeroSpaces since 4cd753f were read against those *Needs:* lines: "1.4 needs 1.3 and Mathlib `Finset.expect`" and "5.3 needs 1.3 and 2.1" agree with them; the two Mathlib entries name only what §§1.4 and 5.3 use; no statement, proof, instruction or gap in them. No old line of that README changed.
- The description against the head: adds a roadmap (true, the folder is not on main); two additions, §§1.4 and 5.3, three declarations appended to the CATZeroSpaces Lean file (3 added theorems counted), one line in each of the two Dependencies and two Mathlib entries (true at this head); the summary block names the three end goals and the chain through ArithmeticTensorProductFormulaPartIX as the README's Summary does. One omission (C01).
- Automatic checks: all passed at this head. Dependency check, run again: `depcheck: 120 roadmaps, 550 edges, 0 problem(s)`. Section check, run again: `sections: 0 finding(s) against 2d69cd00049e`. No change outside the folder other than the CATZeroSpaces additions and the record file. No unit of this folder changes fingerprint. `metadata.toml`: `math.MG`, `core = true`.
- Elaboration: `Suggested.lean` (unchanged since 4cd753f) elaborates with five `sorry` warnings only.
- Seeded sample: none of the fifteen sampled targets falls in the changed passage; their checks stand as in the previous review.
- Filed text: one paragraph compared (the changed worked example, which the filed text of board issue 40863 does not contain; it restates 9.3 as filed); departures: none.

Overlap check: the diff adds no section, layer or object; as in the previous review, read ArithmeticTensorProductFormulaPartIX, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorProductFormulaPartVIII, ArithmeticTensorProductFormulaPartII and ArithmeticTensorProductFormulaPartIV (open), ArithmeticTensorPrices and CATZeroSpaces (main); nothing shared without a single owner. The CATZeroSpaces id §5.3 is shared with the pull request adding ArithmeticTensorProductFormulaPartX (D01).

Source independence: changed passages only: 1 passage compared with 1 source (OAI26lib, HeckeWeil/Flats/Barrier/Obstruction.lean), none shared; the sentence restates the roadmap's own 9.3. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are the metric and barrier steps of the OpenAI collection's induction giving flats over ℚ in every dimension (OAI26 §§4.4 and 11; ATG §§5–9; OpenAI 2026, unrefereed), which serve conditional statements on elliptic L-functions and Tate–Shafarevich groups; OAI26's port graphs are Poincaré inequalities for graphs into CAT(0)-type spaces. Rests on the README and OAI26.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests: openai/math, HeckeWeil/Flats, carries every headline for 𝒞_ℚ (exclusion, gain, MeshAPI, FrameAPI, no_trip) and the class notion (WireGeometry Family); the class forms follow the same routes. Field: mathematics (metric geometry). Sources by OpenAI; pull request author CBirkbeck: no match.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: `Frame` in `TauCetiRoadmap/ArithmeticTensorProductFormulaPartV/Suggested.lean` (lines 215–259) shares its name, most field names (M, L, h, m, Site, diode, mark, cap, splice, cap_pos, splice_pos) and its statement with openai/math `lean/OAI/NumberTheory/HeckeWeil/Flats/Euc/Frame.lean` (Apache-2.0); `Frame.IsValid` matches that file's `Valid`.
