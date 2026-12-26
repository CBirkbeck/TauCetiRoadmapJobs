# Review of RestrictionSpacesOfStationsPartVI (pull request #9166 at befb4d3)
**Verdict:** accepted

**Summary.** Accepted, with no finding. The folder is unchanged since the previous review, so this round read the new title and description against the head: both of the previous corrections to the description are repaired. One small correction remains, on a sentence about the merge order that leaves out RestrictionSpacesOfStationsPartV, and the previous format note stands; neither blocks. The two points for the human reviewers are unchanged.

## C01 — The description says the open suppliers' pull requests are in the merge order, but the one for RestrictionSpacesOfStationsPartV is not there

A maintainer who follows the merge order to decide when this pull request can land would merge it before one of its suppliers. The Dependencies paragraph says that five suppliers have open pull requests, RestrictionSpacesOfStationsPartV among them, and then: "The open pull requests that must merge first are in the merge order below." The merge-order paragraph lists the pull requests for RestrictionSpacesOfStations, its Parts III and IV and PressureLawsAndTaggedPacketsPartIII, and none for RestrictionSpacesOfStationsPartV, which is open as #9182 and which nearly every *Needs:* line of the README cites (from 1.1 on). The generated task list above it still reads "RestrictionSpacesOfStationsPartV (no pull request yet)".

Text that would be right: "Four of them are in the merge order below; the fifth, RestrictionSpacesOfStationsPartV (#9182), is not listed there and must also merge first." Regenerating the two blocks would then bring them into line with it.

## N01 — RestrictionSpacesOfStationsPartV has an open pull request, so its ids can carry the section sign

Carried from the previous review; the folder has not changed. The Conventions (Numbering, the paragraph after the suppliers' table) write five roadmaps without the sign on the *Needs:* lines, RestrictionSpacesOfStationsPartV among them (`RestrictionSpacesOfStationsPartV 1.6`), a form chosen for roadmaps with no pull request. That roadmap is now open as #9182, so its ids could be signed as those of RestrictionSpacesOfStations are, and the Conventions sentence would then name four roadmaps. Nothing is wrong as written.

## Previous findings

- The previous report (of `befb4d3`) had no finding (no R01); it had two small corrections and one format note, accounted for here.
- C01 (previous) — repaired: the description now reads "The other four suppliers, RestrictionSpacesOfStationsPartII and HyperfiniteLengthCategories with its Parts II and III, have no pull request yet. They must land before this roadmap".
- C02 (previous) — repaired: "the targeted Lake build succeeds with no warning" and "`Suggested.lean` declares nothing: none of the four headlines is statable at the pins".
- N01 (previous) — not repaired (the folder is unchanged): carried as N01 above.

## Verified sound

The diff changes no statement. Rows for statements the description cites:

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.12(f), cited by the description as "two linear facts … stated for modules, matching Tau Ceti's fibre product" | R = ℤ, X = Y = Z = V = ℤ, f = g = id, a = b = 2; control X = Y = 0, Z = V = K, a = b = 0 | first: range ⟨id, id⟩ = diagonal = ker((y, z) ↦ 2y − 2z); control: ker b = K ≰ g(ker f) = 0, range 0 ≠ kernel 0 × K | true; hypothesis needed; `LinearMap.map_prodComm_ker_coprod_neg` is in TauCeti/LinearAlgebra/Prod/FiberProduct.lean at the pin | none |
| Convention "eventually", cited as "Colours count eventually along the germ, so hot zones respect meets of lands" | ℕ cofinite; n ↦ 2 (n even), 3 (n odd); lands 2ℤ, 3ℤ, 6ℤ | frequently in 2ℤ and in 3ℤ, never in 6ℤ: with "frequently" the meet law reads false = true ∧ true; with "eventually" false = false ∧ false | true as the README states it | none |
| 1.4(b), 5.31(b), cited as "The same holds under the weaker hypothesis Fair⁰" | Fair = Fair⁰ + PlusPage (1.2(d)) | Fair(z) ⇒ Fair⁰(z) by dropping one conjunct, so Regatta⁰ ⇒ Regatta; the description gives the direction correctly (Fair⁰ weaker) | true | none |

The rows for the untouched statements stand as in the previous review, of `befb4d3`.

- Description against the head, sentence by sentence: 3 files added (README, `Suggested.lean`, `metadata.toml`), 0 outside the folder; nine `### From TauCetiRoadmap.…` suppliers, none on main; four headlines in the Summary and in the module docstring; "seven pages … not inherit" matches the opening of Layer 5; the three end goals and InterpolationAtRetainedPlaces match the Summary and Downstream consumers. One sentence fails (C01).
- Every roadmap name in the README (21 distinct) is a supplier (9), a consumer or end goal (6: InterpolationAtRetainedPlaces, its Parts III and V, RankAndOrderOfVanishing, ZerosOfEllipticLFunctions, TateShafarevichFiniteness) or stands under "Words with other meanings" (the remaining ones), as the description says. The README names InterpolationAtRetainedPlaces Parts II and IV in words only.
- Summary block: "Why Tau Ceti wants it" opens with the end goals and the chain through InterpolationAtRetainedPlaces, as the README's Summary gives them.
- Automatic checks rerun at this head: all pass; dependency check `152 roadmaps, 788 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line; section check `0 finding(s)`, with the four open suppliers read at their heads; supplier-gap check 0; nothing outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file declares nothing.
- Supplier citations: no section changed, so no row is owed; the 96 rows of the previous review stand.
- Fingerprints: the roadmap is new, no unit changes fingerprint. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Filed text: 0 sections changed since the previous review, which compared 31 sections; departures: none.

Overlap check: read RestrictionSpacesOfStationsPartV (#9182), RestrictionSpacesOfStationsPartIII (#9112), RestrictionSpacesOfStations (#9131), RestrictionSpacesOfStationsPartIV (#9137) and GlobalAndLocalRegisters (#9167) (the open list; the lists on main and by results are empty); nothing shared, as in the previous review: no head changed what it owns in a way that bears on this folder, and no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared this round; the previous review's line stands (largest share OAI26lib, 31 of 31 locator lines; contents independent). The arrangement was not compared again: no layer added, removed or reordered.
Research link: Regatta is the step that the machine-written manuscripts OAI26TSF (2026; Theorem 15.1, interpolation at all retained places) and OAI26BSD (2026), and their Lean library, take toward the finiteness of Ш and the rank identity. This rests on the README (Summary, Downstream consumers) and on OAI26TSF pp. 399 and 439–442, which the previous review read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics, importance and fit: Regatta, boats, Fair and the sampled sections are declarations of openai/math lean/OAI at 25d68c0 (28 files read). Field: mathematics (length categories, lattices over number fields). Authors: OpenAI, no match with the pull request's author.

## Not verifiable

- Four suppliers (RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and its Parts II and III) have no roadmap on main or in an open pull request; the citations of them were not read again this round.
- The description's sentence on the rounds of review before the port ("1 independent review round and 2 red-team rounds") describes the board's history, not the folder; it was not checked against the head.
- None of the four headlines can be probed in Lean: their carriers are in no pinned library.

## Source issues

- none

## For the human reviewers

- Four suppliers (RestrictionSpacesOfStationsPartII, HyperfiniteLengthCategories and its Parts II, III) have no pull request. Merging before them leaves their citations unchecked against any landed text; the merge order places them first.
- All three sources are machine-written and unrefereed (OpenAI collection); scope rests on the maintainers' decision 1, and "proved" means a closed term in that library, which nobody built here.
