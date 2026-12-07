# Review of DiagrammaticCoherence (pull request #4393 at 0a5c53a)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `0a5c53a`: the folder is unchanged, and this round read the pull request's title and description, which were rewritten since the last review. They now agree with the head: one warning added to §1.5, no target or Lean declaration changed, no doubt cast on the published result, and the completeness theorem already owned by the roadmap. No finding. Four small corrections and two format notes of the previous review still stand in the unchanged README, none blocking; two points are left for the human reviewers.

## C01 — The warning does not say that the completeness theorem it describes is already a target of this roadmap

In §1.5 (lines 640–662) the warning says a proof "must prove that two colored, framed ribbon graphs … can be connected by a finite sequence of allowed diagram moves" and ends "Without a clear overall strategy …". Read cold, this suggests the plan lacks the theorem or a route to it. It has both: §1.4 names it ("is the geometric move theorem", line 574), §1.5 says "Conversely, derive the finite move list from a generic isotopy" (lines 620–621), and the *Needs:* line of §7.1 says the Reshetikhin–Turaev lemmas "supply ribbon/coupon presentation inputs, not the whole relative smooth-family proof". The description of the pull request now says this ("The roadmap already owns this target"); the README does not.

The smallest change is one sentence in the warning, for example: "This completeness statement is the geometric move theorem of §§1.3–1.5, used in §7.1; the paragraphs below say why it is the long part."

## C02 — The paragraph on tubes and spheres with holes describes a second construction that no section owns

The last paragraph of the warning (lines 670–682) sets out an alternative model, strands as embedded tubes and coupons as spheres with holes, and concludes that its invariance and its relation to the ribbon-graph model "both remain to be proved". An implementer cannot tell whether this is a target, a rejected route, or work for another roadmap: no layer states it and the scope section does not list it. One clause settles it: say that this surface model is outside this roadmap and that no target here depends on it.

## C03 — Three works cited in the warning are missing from the References, and one has no locator

Kauffman's *Knots and Physics*, Burde–Zieschang's *Knots* and Lim's preprint are cited in §1.5 only; the `## References` list has none of them. Burde–Zieschang is cited for "an argument relating PL ambient isotopy, finite sequences of triangle moves, and Reidemeister moves" with no edition, chapter or proposition number. Add the three entries, with the edition of Burde–Zieschang used and the numbers of the propositions meant.

## C04 — Untouched text: "Scope and ownership", QuantumGroups row — the Q8 examples are pivotal, not braided

The row (line 1334) says of QuantumGroups Q8 "Its braided representation examples are consumers of the general evaluation theorem." QuantumGroups on main builds duals, a pivotal structure and traces for the signed modules of generic `U_q(sl₂)`; a search of its README for a braiding or an R-matrix finds none. Not part of this change; for a separate pull request: write "pivotal/spherical representation examples".

## N01 — The warning speaks of "an LLM" and "an agent"

Lines 660 and 673 describe who carries out the work rather than the mathematics, and will date. The same points hold of any formalization: "a formalization can keep expanding brief arguments into further unproved lemmas", "this approach needs proofs that the literature does not supply".

## N02 — Untouched text: §2.1 — page numbers for the primary coherence citations

"Theorem 1.5 (also Selinger Theorem 3.1)" and the parallel citations in Layers 3–6 give theorem numbers without pages. Not part of this change.

## Questions for the author

- The quotation marks around "easy to see" and "obvious" (line 642) read as words of the cited proofs. Are they Reshetikhin–Turaev's words at Lemmas 5.2–5.3, or a paraphrase? The article could not be read from a legal host, so this was not checked. If a paraphrase, drop the quotation marks or give the page.
- Does Kauffman, p.18, refer to Burde–Zieschang for the Reidemeister theorem as the text says? Neither book could be read legally.

## Previous findings

The previous report (of this same head) had no finding (no R-numbered remark). Its small corrections and format notes, for the record:

- C01 (description claimed a gap in a published proof) — repaired: the title is now "clarify the formalization burden of ribbon-graph isotopy invariance" and the description says "We do not question the correctness of the Reshetikhin–Turaev construction or Turaev's proof."
- C02 (warning names no owning target) — not repaired in the README (the description now says it): C01 above.
- C03 (tubes and holed spheres unowned) — not repaired: C02 above.
- C04 (three works not in the References) — not repaired: C03 above.
- C05 (QuantumGroups Q8 wording, untouched text) — not repaired: C04 above.
- N01, N02 — not repaired: N01, N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Description: "Adds a formalization warning to DiagrammaticCoherence §1.5"; "No theorem target or Lean declaration is changed" | Diff of the folder against the merge base | 44 insertions, 0 deletions, all in one hunk after line 637, inside §1.5; headings added/removed 0/0; Lean declarations added/removed/restated 0/0/0 | Description true of the head | None |
| Description: "We do not question the correctness of the Reshetikhin–Turaev construction or Turaev's proof" | README line 640 | README: "We do not question the correctness of Turaev's RT construction" | Agree | None |
| Description: "The roadmap already owns this target" | README lines 573–574 (§1.4), 620–621 (§1.5), 1131–1134 (§7.1 *Needs:*) | §1.4 names the geometric move theorem; §1.5 asks to derive the move list from a generic isotopy; §7.1 marks RT lemmas as inputs only | True of the roadmap; the warning itself has no cross-reference | C01 |
| §1.5 target the warning cites: realization identifies exactly move-equivalent words (Check, lines 690–695) | Coupons 2, 3 exchanged; crossings σ₁σ₂ vs σ₂σ₁ in S₃ | 2·3 = 3·2 = 6; (12)(23): 1→2, 2→3, 3→1 = (123); (23)(12): 1→3, 3→2, 2→1 = (132); differ | Check true and discriminating | None |
| §1.5 warning: preserving evaluation under each move is half of invariance | Empty move list; straight strand vs one cup–cap zigzag | Empty list: all 0 moves preserve evaluation; the two diagrams are isotopic yet joined by 0 moves, 1 needed | Sentence true | None |
| §1.5 warning: framing must be tracked; against §7.1 Check (lines 1119–1121) | (writhe, correction) = (0,0), (1,−1), (1,0) | Total framings 0, 0, 1; evaluations 1, 1, θ | Consistent with §7.1 | None |

Rows for the untouched statements stand as in the previous review, of `0a5c53a`.

- Source locators checked against the text: none new this round (the folder did not change); the previous review read Lim p.6 and found it supported.
- Library declarations opened: none; `Suggested.lean` declares nothing (its docstring names the headlines as not statable), so there is no signature to compare and nothing to probe for padding.
- Cross-roadmap citations resolved: QuantumGroups Q8 reread on main (C04); the citation resolver reports none missing; no id cited here is dropped by an open pull request and this head drops none.
- Record check: 9 layers at the merge base, 9 at the head, 0 removed, 0 retitled; 0 deletions; no file changed outside the folder.
- Automatic checks: all passed on this head when rerun. Elaboration of `TauCetiRoadmap/DiagrammaticCoherence/Suggested.lean` with `lake env lean`: exit 0, no warning.
- Dependency check output: `depcheck: 48 roadmaps, 213 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Other open pull requests touching this folder (eight tree-wide revisions): all merge cleanly with this head.

Overlap check: read TanglesLongKnotsAndSatellites, AnnularKhovanovHomology, GlNLinkHomologyFunctoriality (open), KhovanovHomology, GeometricTopology, Foams (main), as in the previous review; the change adds no object, so nothing shared. The closed Reidemeister comparison the warning mentions is owned by KhovanovHomology G with GeometricTopology Layer 4, as §1.5 already says.

Source independence: changed passages only; none changed since `0a5c53a`. As the previous review recorded: 4 passages compared with 1 source (Lim), none shared; Kauffman and Burde–Zieschang could not be read; contents not compared, the diff adds, removes and reorders no layer.

Research link: The six coherence rows are the theorems of Joyal–Street (1991), Freyd–Yetter (1992) and Shum (1994), and the last layer is the ribbon-graph functor of Reshetikhin–Turaev (1990), the input to 3-dimensional TQFT constructions such as Lim (2026); rests on the README's summary and references, and on Lim p.6 as read.

## Not verifiable

- Kauffman, *Knots and Physics* (1991), p.18: no legal copy found; the claim that it refers to Burde–Zieschang is unchecked.
- Burde–Zieschang, *Knots*: no legal copy found; the description of its argument is unchecked and the README gives no locator.
- Reshetikhin–Turaev (1990): paywalled; the phrases the warning puts in quotation marks were not checked.

## Source issues

- none

## For the human reviewers

- **Scope of the text.** The change adds no mathematics target: it is four paragraphs of advice on formalization risk, addressed in part to "an LLM" and "an agent" (`TauCetiRoadmap/DiagrammaticCoherence/README.md` lines 640–682). Whether a roadmap README carries such a warning is yours to decide.
- **Not tested.** Kauffman and Burde–Zieschang, two of the three works the change cites, could not be read; wording and locators were not compared with them. Lim's text is an unrefereed arXiv preprint of August 2026, cited only for what it does not prove.
