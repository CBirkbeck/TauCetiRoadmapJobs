# Review of DiagrammaticCoherence (pull request #4393 at 0a5c53a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `242b2d9`. The change adds four paragraphs of commentary (a "Formalization warning") to §1.5 of the README and alters no statement, layer, supplier or Lean declaration; every mathematical sentence it adds that could be checked is true, and the one locator into a readable source (Lim, p.6) supports what is said of it. No finding; five small corrections and two format notes, none blocking. The main ones: the pull request's description speaks of a gap in a published proof while the text says the opposite, and the warning does not say which targets of this roadmap already own the completeness theorem it describes. Two questions are left for the human reviewers.

## C01 — The description says a published proof has a gap; the text it adds says the construction is not in question

A reader of the pull request expects the README to record a mathematical gap in Reshetikhin–Turaev's invariance proof. The head does not: the added paragraph opens "We do not question the correctness of Turaev's RT construction" and describes a formalization difficulty (steps the literature leaves brief). The description's sentence is "It seems that there is a gap in the proof of the invariance of the R-T evaluation map", under the title "Gap warning: Invariance of Reshetikhin-Turaev Evaluation".

The text that would be right: title "DiagrammaticCoherence: warn that the isotopy-to-moves completeness step is the hard part of formalizing RT invariance"; description "Adds four paragraphs of commentary to §1.5 of the README. No statement, layer, supplier or `Suggested.lean` declaration changes. The warning is about the detail a formal proof needs, not about the correctness of the published result."

## C02 — The warning does not say that the completeness theorem it describes is already a target of this roadmap

In §1.5 (lines 640–662) the warning says a proof "must prove that two colored, framed ribbon graphs … can be connected by a finite sequence of allowed diagram moves" and ends "Without a clear overall strategy …". Read cold, this suggests the plan lacks the theorem or a route to it. It has both: §1.4 names it ("Proving that these templates exhaust a generic geometric isotopy … is the geometric move theorem", line 573), §1.3 owns the generic one-parameter families, §1.5 itself says "Conversely, derive the finite move list from a generic isotopy. Merely listing moves that look valid proves no completeness", and §7.1's *Needs:* line says the Reshetikhin–Turaev lemmas "supply ribbon/coupon presentation inputs, not the whole relative smooth-family proof".

The smallest change is one sentence in the warning naming those owners, for example: "This completeness statement is the geometric move theorem of §§1.3–1.5, used in §7.1; the paragraphs below say why it is the long part." If the author thinks the route of §§1.1–1.4 is itself insufficient at some step, the warning should name the step and the section.

## C03 — The paragraph on tubes and spheres with holes describes a second construction that no section owns

The last added paragraph (lines 670–682) sets out an alternative model, strands as embedded tubes and coupons as spheres with holes, and concludes that its invariance and its relation to the ribbon-graph model "both remain to be proved". An implementer cannot tell whether this is a target, a rejected route, or work expected of some other roadmap; the scope section lists it nowhere, and no layer states it.

Since the paragraph argues against relying on that route, one clause settles it: say that this surface model is outside this roadmap and that no target here depends on it. The mathematical observation it makes (the decomposition into tubes and holed spheres is extra structure, so general surface isotopy theory does not apply directly) can stay as it is.

## C04 — Three works cited in the warning are missing from the References, and one has no locator

Kauffman's *Knots and Physics*, Burde–Zieschang's *Knots* and Lim's preprint are cited in §1.5 only; the `## References` list (line 1409 on) has none of them, so a reader looking up the sources of the roadmap does not find them. Burde–Zieschang is cited for "an argument relating PL ambient isotopy, finite sequences of triangle moves, and Reidemeister moves" with no edition, chapter or proposition number, while every other source in the README is cited to a numbered statement.

Add the three entries to the References, with the edition of Burde–Zieschang used and the numbers of the propositions meant. The Lim locator is correct as given (see the table).

## C05 — Untouched text: `README.md`, "Scope and ownership", QuantumGroups row — the Q8 examples are pivotal, not braided

The row says of QuantumGroups Q8 "Its braided representation examples are consumers of the general evaluation theorem." QuantumGroups on main, Layer 8, builds duals, a pivotal structure and traces for the signed modules of generic `U_q(sl₂)`; its README contains no braiding or R-matrix. This was raised in the previous review of this roadmap and stands; it is not part of this change and is for a separate pull request: write "pivotal/spherical representation examples".

## N01 — The warning speaks of "an LLM" and "an agent"

Lines 660 and 673 ("an LLM may keep expanding brief arguments into further unproved lemmas", "would require an agent to devise and complete proofs") describe who carries out the work rather than the mathematics, and will date. The same points can be made of any formalization: "a formalization can keep expanding brief arguments into further unproved lemmas", "this approach needs proofs that the literature does not supply".

## N02 — Untouched text: `README.md`, §2.1 line 764 — page numbers for the primary coherence citations

"Theorem 1.5 (also Selinger Theorem 3.1)" and the parallel citations in Layers 3–6 give theorem numbers without pages (the previous review read them at manuscript p.1.30 and preprint p.11). Not part of this change.

## Questions for the author

- The quotation marks around "easy to see" and "obvious" (line 642) read as words of the cited proofs. Are they Reshetikhin–Turaev's words at Lemmas 5.2–5.3, or a paraphrase? The article could not be read from a legal host here (Project Euclid served only its landing page), so this was not checked. If a paraphrase, drop the quotation marks or give the page.
- Does Kauffman, p.18, refer to Burde–Zieschang for the Reidemeister theorem as the text says? Neither book could be read legally here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.5 warning: "each move preserves the evaluation" is only half of invariance | Empty move list; identity strand vs. one cup–cap zigzag | Empty list: every move (none) preserves evaluation; zigzag and identity are isotopic but joined by 0 moves, need ≥1 | Soundness without completeness proves nothing; sentence true | None |
| §1.5 warning: framing must be tracked in the move theorem | Strand with one curl, presentations (writhe, correction) = (1,0), (1,−1), (0,0) | Total framings 1, 0, 0; evaluations θ, 1, 1. (1,0) is unframed-isotopic to (0,0) but must not be move-equivalent | Agrees with §7.1 Check (line 1120) | None |
| §1.5 target the warning cites: realization identifies exactly move-equivalent words | Coupons 2 and 3 exchanged; crossings σ₁σ₂ vs σ₂σ₁ in S₃ | 2·3 = 3·2 = 6; (12)(23) = (123), (23)(12) = (132), differ | Check of §1.5 true and discriminating; unchanged by the diff | None |
| Lim, p.6: uses RT ribbon invariants as input, bypasses a step of the bordism presentation, proves no ribbon-graph invariance | `lim2026 lines 260–268` (printed p.6); `lines 216–221` (p.5) | Source: well-definedness taken from that of the invariants of [RT90; RT91]; the step avoided is the Cerf-theoretic Theorem 5.4 (presentation of the bordism bicategory) | Supported; printed page 6 correct | None |
| Warning vs. the roadmap's own plan (C02) | Lines 573, 620–622, 1131–1133 against lines 640–662 | Plan: completeness is a named target of §§1.3–1.5 and §7.1. Warning: names no target | No contradiction; missing cross-reference | C02 |
| "Another possible approach" (C03) | Scope section lines 1314–1322; layer headings | Tubes/holed-sphere model: 0 targets, 0 scope lines, 0 suppliers | Unowned commentary, asserts nothing false | C03 |
| QuantumGroups row (C05) | QuantumGroups README on main, Layer 8 and whole-file search | Occurrences of a braiding or R-matrix construction: 0; pivot, duals and traces present | Row mislabels the examples; untouched | C05 |

- Source locators checked against the text: 1 of the 2 the change adds (Lim p.6, verified); Kauffman p.18 not readable. The seeded sample falls in the change only at §1.5, whose untouched locators (Reshetikhin–Turaev Lemmas 5.2–5.3, Roseman Proposition 8.1) the change does not alter.
- Library declarations opened: none; the change names no library declaration and `Suggested.lean` declares nothing (its docstring names the headlines as not statable; unchanged from the merge base).
- Cross-roadmap citations resolved: the change adds none. Untouched citations in §1.5 (KhovanovHomology G, GeometricTopology Layer 4) are on main; the citation resolver reports none missing.
- Record check: 9 layers at the merge base, 9 at the head, 0 removed, 0 retitled; 0 deletions in the folder; no file changed outside the folder.
- Previous review (of the roadmap's first pull request, accepted with three minor remarks): manifest in the folder — not a defect, no roadmap on main carries one, dropped; page locators — not repaired, untouched, N02; QuantumGroups Q8 wording — not repaired, untouched, C05.
- Automatic checks: all passed on this head. Elaboration of `TauCetiRoadmap/DiagrammaticCoherence/Suggested.lean` with `lake env lean`: exit 0, no warning (no declaration). Padding probe: nothing to probe.
- Dependency check output: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no `*Needs:*` line and no supplier.
- Other open pull requests touching this folder (eight tree-wide revisions): all merge cleanly with this head; none drops an id cited here and this head drops none.

Overlap check: read TanglesLongKnotsAndSatellites, AnnularKhovanovHomology, GlNLinkHomologyFunctoriality (open), KhovanovHomology, GeometricTopology, Foams (main); the change adds no object. The closed Reidemeister comparison the warning mentions is owned by KhovanovHomology G with GeometricTopology Layer 4, as the README already says; the three open roadmaps cite §§1.1, 1.4, 1.5 here as consumers.

Downstream use: not rerun (a review of a change; the diff alters no statement, and the headline statements and their providers are those of the text on main).

Source independence: changed passages only; 4 passages compared with 1 source (Lim), none shared (longest run of consecutive shared words: 1); Kauffman and Burde–Zieschang could not be read; of the 2 locators the change adds, 1 each to Kauffman and Lim; contents not compared, the diff adds, removes and reorders no layer.

Research link: The six coherence rows are the theorems of Joyal–Street (1991), Freyd–Yetter (1992) and Shum (1994), and the last layer is the ribbon-graph functor of Reshetikhin–Turaev (1990), the input to 3-dimensional TQFT constructions such as Lim (2026); rests on the README's summary and references, and on Lim p.6 as read.

## Not verifiable

- Kauffman, *Knots and Physics* (1991), p.18: no legal copy found (publisher page refused access); the claim that it refers to Burde–Zieschang is unchecked.
- Burde–Zieschang, *Knots*: no legal copy found; the description of its argument is unchecked and the README gives no locator.
- Reshetikhin–Turaev (1990): the publisher is paywalled and Project Euclid returned only a landing page; the phrases the warning puts in quotation marks were not checked. Its locators in untouched text were read by the previous review.

## Source issues

- none

## For the human reviewers

- **Scope of the text.** The change adds no mathematics target: it is four paragraphs of advice on formalization risk, addressed in part to "an LLM" and "an agent" (`TauCetiRoadmap/DiagrammaticCoherence/README.md` lines 640–682). Whether a roadmap README carries such a warning is yours to decide.
- **Claim in the description.** The pull request's description says the author wrote to V. Turaev about a suspected gap in the invariance proof; the README text makes no such claim. Lim's text is an unrefereed arXiv preprint of August 2026, cited only for what it does not prove.
- **Not tested.** Kauffman and Burde–Zieschang, two of the three works the change cites, could not be read; wording and locator were not compared with them.
