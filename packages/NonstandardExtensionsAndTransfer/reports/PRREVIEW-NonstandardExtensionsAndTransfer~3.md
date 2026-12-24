# Review of NonstandardExtensionsAndTransfer (pull request #8484 at 5eb3800)
**Verdict:** accepted

**Summary.** Possibly out of scope: the null-set clause of the fourth headline (§5.11(f), two `Suggested.lean` theorems) has no refereed source and is absent from the cited formal library. Accepted: there are no findings. This is an incremental re-review of the four lines changed since b0aba09: the new attribution in 5.11 is true and its locator (DGL, Lemma 6.17, p. 34) agrees with the text, and the title and description agree with this head. Both small corrections of the previous review are repaired; its two format notes stand, none blocking, with its one question on §4.8(a). A maintainer decides the scope question.

## N01 — the last Check of 5.11 (line 417) uses §1.1(c), which the *Needs:* line of 5.11 (line 410) does not list

It reaches 5.11 only through §1.2. Listing §1.1 as used by the Check, or citing the Check of 1.2 that gives *A = d(A) for a principal U, would close it.

## N02 — the DGL entry of the References (line 528) gives only the arXiv version

The book appeared in Springer's Lecture Notes in Mathematics in 2019 (Crossref record of DOI 10.1007/978-3-030-17956-4). Naming it beside arXiv:1709.04076v2, whose numbering the README uses, would show a reader that the source of three headlines, and now of the counting-weight case of the fourth, is a published monograph.

## Questions for the author

- §4.8(a) reads as the internal-set case of Keisler's theorem that a countably incomplete κ⁺-good ultrafilter gives κ⁺-saturated ultraproducts, and the definition of goodness as the usual one. Line 320 calls "the form of goodness above" and "the route of (a)" this roadmap's. SaturationAndQuantifierElimination §0.4 cites Chang–Keisler, *Model Theory*, §6.1, for the ℵ₁ case, and DGL, Theorem 2.80, refers to the same section. Was that section compared, and if it states (a) and this definition, would you cite it there? I did not open it: it is not among the sources the roadmap records.

## Previous findings

The previous review, of b0aba09, had no finding (no R01); its other remarks are accounted for here.

- C01 — repaired: line 408 now reads "For the counting weight w = 1/|X|, (a)–(c) follow from DGL, Lemma 6.17, p. 34 … the forms of (a)–(c) for other weights, and (d)–(g), are this roadmap's", and the References list Lemma 6.17 (p. 34).
- C02 — repaired: the description now says "ValuationsOfOrderedFields, a planned roadmap, is named as the home of the facts on convex subrings of ordered fields that this roadmap states itself, in §0.13."
- N01 — not repaired: the *Needs:* line of 5.11 is unchanged; written again above as N01.
- N02 — not repaired: the DGL entry still names the arXiv version only; written again above as N02.

## Verified sound

| statement | instances tried | values computed (one side / other side) | result | change |
|---|---|---|---|---|
| 5.11 attribution: counting-weight (a)–(c) from DGL Lemma 6.17 | X = {1..N}, N infinite, w = 1/N, F(n) = n/N, G = 1; U principal | st E F = st (N+1)/(2N) = 1/2 = ∫₀¹ t dt; (c): (1/2)² = 1/4 ≤ 1/3 · 1; finite X: lemma is the finite average | holds | none |
| DGL Lemma 6.17 hypotheses against 5.11 | F internal with finite values (lemma) vs \|F\| ≤ C real (5.11) | real bound implies finite values; lemma's proof derives a bound m ∈ ℕ; (a) with finite a, b: st(aF + bG) = st a·st F + st b·st G pointwise | lemma covers (a)–(c) at w = 1/\|X\| | none |
| 5.11(d)–(g) "are this roadmap's" | DGL Chapter 6 around Lemma 6.17; OAI26lib REval.lean names of line 408 | no weighted, exchange, convex-subring or null-set form at the lemma; the six REval names unchanged from b0aba09 | attribution accurate | none |
| `stdPart_hsum_linear`, `_mono`, `_sq_le` (cited by the changed text) | elaboration at this head | unchanged declarations; 10 `sorry` warnings, no error | holds | none |

The rows for all other statements stand as in the previous review, of b0aba09: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.11 (the one changed section) | no other roadmap: §§0.13, 1.2, 2.3, 3.5, 3.6, 5.10 of this roadmap and four Mathlib names | — | — | *Needs:* line unchanged by the diff |

- Source locators read at the text: 1 (DGL, Lemma 6.17, printed page 34 under the running head of Chapter 6; DGL line 1667); the statement there is the one the README describes.
- Diff since b0aba09: 2 lines replaced in the README (the attribution paragraph of 5.11 and the DGL entry of the References); no heading, target, section, source or Lean declaration added or removed; nothing changed outside the folder.
- Pull request text against the head: title; the three paragraphs of the summary block against the README's Summary (end goal and chain named as the README gives them); the three end-goal roadmaps exist (TateShafarevichFiniteness on main, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing open); HyperfiniteLengthCategories, SimultaneousNearMinimizers, VerticalFluxReductionPartII and ValuationsOfOrderedFields are planned, neither on main nor open; the two suppliers named are the two the README cites; one review round and two red-team rounds are on record; no sentence contradicted.
- Automatic checks, run again: `depcheck: 117 roadmaps, 526 edges, 0 problem(s)`; `sections: 0 finding(s)`; no fingerprint change; elaboration of `Suggested.lean` gives 10 `sorry` warnings and nothing else.
- Overlaps: no open pull request changes this roadmap, drops an id it cites, or adds the same id to a supplier.
- Filed text: one paragraph compared (the Source line of filed §11, board issue text of the roadmap, "written here" with the formal library's analogues); departures: none. The head adds beyond it one sourced statement about the literature (the counting-weight case in DGL), which I opened.
- `metadata.toml`: unchanged, `topic = "math.LO"`, `core = true`.

Overlap check: read MetricUltraproductsOfNormedRings, MeasurableCardinalsAndUltrapowers, TransitiveModelsAndAbsoluteness, FineStructureOfL, ZeroSharpAndTheCoveringLemma, SaturationAndQuantifierElimination; nothing shared (as in the previous review; the diff adds no object).

Source independence: changed passages only: 1 passage compared with 1 source (the attribution sentence of 5.11 against DGL, Lemma 6.17 and the sentence before it), none shared beyond forced terms; largest share DGL, about 34 of about 96 locators; the arrangement was not compared again, since the diff adds, removes and reorders no layer.

Research link: Layers 1–5 are the ultrapower model, transfer, overspill, saturation and hyperfinite sums that Di Nasso, Goldbring and Lupini (2019) use for Ramsey theory and combinatorial number theory, §5.11 extending their Lemma 6.17, which the README now cites; the Summary names planned roadmaps toward conditional results on elliptic L-functions and Ш. Rests on DGL (read) and the README.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the null-set clause of the fourth headline (§5.11(f), `residue_hsum_le_of_null`, `exists_null_of_hsum_mem_nonunits`) is in no refereed source; the README calls (d)–(g) its own. Maintainers' decision 1 (OpenAI collection) was weighed: REval.lean carries the residue laws at a scale, but none of the ten cited files states null sets, so it does not cover the clause. Field: logic. Other headlines: DGL, Springer Lecture Notes in Mathematics 2019 (Crossref); ADH, Princeton 2017. No cited author is CBirkbeck. Lowest rung: Mathlib's germs and `stdPart`.

## Not verifiable

- Chang–Keisler, *Model Theory*, §6.1, which the question on §4.8(a) concerns: not among the roadmap's recorded sources, not opened.
- The Springer edition of DGL was not compared with arXiv v2, whose numbering and printed pages the README cites; whether Lemma 6.17 keeps its number there was not confirmed.

## Source issues

- none

## For the human reviewers

- Scope: README 5.11 (line 408) calls the weighted forms of (a)–(c) and all of (d)–(g) its own; (f), on null sets at a convex subring, is stated by two `Suggested.lean` theorems, and the cited openai/math files (REval.lean and nine others) carry the residue laws at a scale only.
- Research link: the end goals of the Summary are reached through HyperfiniteLengthCategories and SimultaneousNearMinimizers, which are packages on the board, not roadmaps of the repository.
