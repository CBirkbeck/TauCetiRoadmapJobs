# Review of InterpolationAtRetainedPlacesPartV (pull request #9376 at 71a381e)
**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval, with no finding, no small correction and no format note. This is an incremental re-review: the folder has not changed since the previous review of 71a381e, and this round read the pull request's title and description against the head; every sentence of them agrees with it, and the one earlier small correction (the description stated the performance for every soundstage) is repaired. The one earlier finding, that SimultaneousArithmeticRealization has no text to cite, is deferred on the board's record (D01) and still stands; the humans decide that sequencing and have one licence fact to read.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 — repaired: the description's summary now reads "for some real K0 ≥ 10^12, every soundstage with that K0 whose internal field contains √−1 stages a playhouse with a premiering showpiece and plates obeying the gauge law", which is Delivered as 5.27 states it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 5.27(c) performance and Delivered, as the description's summary states them | quantifier order; s.K0 = ★(10^12) + ε; K0 = 10^12; count of hypotheses | description: ∃ real K0 ≥ 10^12, ∀ s with that K0 and √−1, playhouse, premiering showpiece, gauge law; README 5.27: ∃K0 ∀s ∃z ∃b, same clauses; ★(10^12) + ε excluded by both; bound not strict in both; 2 class arguments + 6 hypotheses in both (library perform: Goal, Audience, Hospitality, ∃ K0 Uniform, Ready, Delivery) | agree | none |
| Description: "proves … Launch and Virtuosity" against 5.23(b), 5.27(a) | Virtuosity(P) of InterpolationAtRetainedPlacesPartIII §3.12(b) at P = ★Retail; the hall of 5.27(c) | 5.23(b): every run with OffBook has Launch; 5.27(a): a hall gives Virtuosity(★Retail); the hall is built in the route of 5.27(c) from 5.23(b) and cited theorems, with no further hypothesis | agree (the summary omits "for the programs with ★Retail", as the README's Downstream consumers does) | none |
| Description: "the sonar equivalence for every directed family of Mathlib filters" against 4.20(f) | ι empty; ι two incomparable points | 4.20(f) asks a nonempty preorder with common upper bounds; its Checks give True ⟺ False for ι empty and for the two-point antichain; the phrase is the README's own (Conventions, numbering) | agree with the README's wording | none |

The rows for all other statements stand as in the previous review, of 71a381e: no statement of the folder changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.27 | InterpolationAtRetainedPlacesPartIII §3.12 | open head | yes (read this round) | Virtuosity(P) in (b), the premiere theorem in (c), with the six hypotheses, Choreography(P) and Virtuosity(P) |
| 5.27 | SimultaneousArithmeticRealization 3.15, 4.16, 4.17 | no text: not on main, no open pull request, no merge-order line, no accepted design | no | deferred (D01) |

No section changed since the previous review; the rows of its table for the other citations stand as written there.

- Pull request text: the title and 5 paragraphs of prose with the summary block read against the head. Verified: the roadmap is new (3 files, 1064 insertions, nothing outside the folder); `Suggested.lean` declares nothing and its docstring names the four headlines and their missing carriers; the 17 roadmaps the README cites with a section sign are the 17 of the description's task list; HyperfiniteLengthCategories and its Parts II, III and V are in the merge order with no open pull request; SimultaneousArithmeticRealization has no pull request and no merge-order line; the roadmaps named without a *Needs:* citation are exactly the consumers, the three results, the provers of the six hypotheses (ObstructionToMixingPartIII aside, which is a supplier) and the homonym PressureLawsAndTaggedPacketsPartX.
- Source locators: OAI26lib Amb/Perform.lean (perform) reopened, OAI26lib line 19: class arguments PrismAPI and WAPI, six hypotheses, conclusion Delivered. No other locator bears on the text read this round.
- Cross-roadmap citations: InterpolationAtRetainedPlacesPartIII §3.12 read at its open head; the boundary roadmaps of the description (SamplingFromExpandingNetsPartII, SimultaneousArithmeticRealizationPartV, SimultaneousNearMinimizers, ArithmeticTensorProductFormulaPartX) have open pull requests, GlobalAndLocalRegistersPartV and RestrictionToSynchronizedIntervalsPartVIII are board packages.
- Automatic checks: every check passed at this head. Dependency check, run again: `depcheck: 168 roadmaps, 950 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check, run again: `sections: 0 finding(s)`, 17 roadmaps read at open heads.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing, so there is no signature to compare and no one-tactic probe to run. No `set_option`, no sorry'd data. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Fingerprints: the roadmap is new, so no unit changes fingerprint.
- Filed text: no passage of the folder changed, so no section was compared again; departures: none (27 sections compared in the previous review, board issue 41812).

Overlap check: read InterpolationAtRetainedPlacesPartIII (its §3.12 and Summary again), and, as in the previous review, InterpolationAtRetainedPlacesPartIV, InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII and RestrictionSpacesOfStationsPartVI (the list of open roadmaps; the two other lists are empty); nothing shared. No other open pull request changes this roadmap and none drops an id it cites.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared this round (the previous review compared 17 passages with 3 sources, none shared; largest share OAI26lib, all 27 Locators lines; contents compared with the library's folders and OAI26TSF Chapters 8 and 15: independent). The arrangement was not compared again: no layer was added, removed or reordered.

Research link: the performance 5.27(c) and the fair boat 5.23 are the library's form of "Interpolation at all retained places" (OAI26TSF Theorem 15.1, OpenAI 2026), which serves that collection's proofs of finiteness of Ш and of rank equal to analytic rank over ℚ. Rests on the README Summary and OAI26TSF p. 399.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and fit: openai/math at 25d68c0 carries all four headlines (Sounding, Deadweight, CastOff.fair/launch, perform); unrefereed. Field: number theory (math.NT). No cited author or owner matches CBirkbeck.

## Not verifiable

- SimultaneousArithmeticRealization §§2.7, 2.8, 2.9, 3.15(e), 4.16(a) and 4.17(a): no text on main, at an open head or as an accepted design (D01).
- The description's account of the review and red-team rounds before the port: a statement about the process, not about the head; the board has two package reviews and four red-team reports, which is consistent with it.
- The generated blocks of the description (the task list and the merge-order paragraph) are outside this check.

## Source issues

- none

## For the human reviewers

- Sequencing (D01): SimultaneousArithmeticRealization has a filed text and two design reviews on the job board, no accepted design, no pull request and no merge-order line; 11 Needs items rest on it, three of them hypotheses of the headline 5.27(c).
- HyperfiniteLengthCategories and its Parts II, III and V are board designs with no roadmap pull request; their 34 Needs items are unsigned (README Conventions, line 30), so no check holds this pull request until they reach main.
- Licence: openai/math is under Apache-2.0 with its copyright placeholder unfilled, and the cited Lean files carry no copyright line (filed text, licence field); the README uses the library's definition names, and `Suggested.lean` declares nothing.
