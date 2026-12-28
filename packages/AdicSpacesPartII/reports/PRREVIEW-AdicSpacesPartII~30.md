# Review of AdicSpacesPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a634f00` (0 changed lines), so this round read the pull request's title and description against the head and against the folder's change from the merge base. Every sentence about this folder agrees with the head, and the description now names the second R0.23 that pull request #9165 adds, which repairs the previous small correction. No finding, no small correction, and one format note carried over, not blocking. Nothing is left for a human to decide.

## N01 — Two Tau Ceti names carry a `TauCeti.` prefix the pin does not have (README R0.1a, lines 386–387; `Suggested.lean`, lines 49–50)

`TauCeti.IsAdic.isTopologicallyNilpotent_iff_mem_radical` and `TauCeti.IsAdic.continuous_of_map_le_radical` are, at the pin, in the root namespace `IsAdic` (`TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean`, where `namespace IsAdic` is opened under no other namespace), as the *In Tau Ceti:* line of R0.1a writes their neighbours. A search for the prefixed names finds nothing. Dropping the prefix in the *Needs:* paragraph of R0.1a, and the sentence of the `Suggested.lean` comment that calls the prefixed forms "their fully qualified names", would make the search succeed.

## Previous findings

- The previous review (at `a634f00`) had no finding.
- C01 (previous) — repaired: the description now reads "#9165 also adds a different AdicSpacesPartII R0.23 (the product seminorm over an arbitrary nonarchimedean field)", lists #9165 for §0.32, and names D10.7 as the citation that follows a renumbering.
- N01 (previous) — not repaired: written again as N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| R0.23 (ii)–(iii), as the description cites it ("pseudoaffinoid algebras are Jacobson–Tate") | `A = O⟦t⟧⟨u⟩/(tu − π)[1/t]`; `A = ℚ_p⟨T⟩`; `A = 0` | mod `π`: `tu = 0`, `t` a unit, so `u = 0` and `A/πA = k((t))`, a complete field, `πA` maximal; `ℚ_p⟨T⟩`: classical affinoid case; `A = 0`: `Max A = ∅ = Spa` | true on each; heading and description agree | none |
| Description: "`Suggested.lean` drops 87 `example`s admitted with `sorry` and the restatements of R0.1a–R0.1b" | the diff from the merge base | 87 removed `example` lines; 5 declarations removed (`IsAdicRing`, `ideal`, `ideal_spec`, `adicCompletion`, `isNoetherianRing_of_isAdicComplete`), all of R0.1a–R0.1b; *In Tau Ceti:* lines name the pinned declarations | sentence holds | none |
| Description: "DiamondsAndVStacksPartII, which uses R0.23 in D10.7" | that README at this head | the *Needs:* line of D10.7 lists "AdicSpacesPartII R0.23 *pseudoaffinoid-jacobson*"; its contract paragraph names what R0.23 supplies | sentence holds | none |
| Description: "#9165 also adds a different AdicSpacesPartII R0.23 (the product seminorm …)" | head of #9165 | its README has "R0.23 the product seminorm over an arbitrary nonarchimedean field" after R0.22; this head has "R0.23 pseudoaffinoid algebras over a complete discrete valuation ring" | sentence holds | none |

The rows of the previous review for untouched statements stand as in the previous review, of `a634f00`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none) | — | — | — | the change since `a634f00` touches no section of this folder, so no changed *Needs:* line cites another roadmap |

- The pull request's text: 4 sentences about this folder read against the head (table above), and the counts "91 READMEs and 15 `Suggested.lean` files" recomputed from the diff against main (91 and 15); the title describes the pull request as a whole and the folder's own part (R0.23, the dropped examples and restatements) is stated in the entries. No sections of this folder are removed or renumbered; one heading is added (R0.23).
- Library declarations opened at the pin: 3 (`IsAdic.isTopologicallyNilpotent_iff_mem_radical`, `IsAdic.continuous_of_map_le_radical`, `TauCeti.Excellence`'s `IsExcellentRing` in `TauCeti/RingTheory/RegularLocalRing/Excellent.lean`).
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 69 `sorry` warnings and no other message.
- Dependency check: `depcheck: 170 roadmaps, 1021 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed on this head; none is set aside.
- Seeded sample: none of the fifteen targets lies in a changed passage (there is none); not reread.
- Overlaps: no id cited here is dropped by an open pull request and none is dropped here; #9165 conflicts in this README and adds its own R0.23, which the description now states; #2772 conflicts in another folder only; #6810 merges cleanly.
- Overlap check: read AdicSpacesPartIII, AdicSpacesPartIV, AdicEtaleGeometry, PerfectoidSpaces, DiamondsAndVStacks; nothing shared by the change. The R0.23 of #9165 is another object than pseudoaffinoid algebras: an id collision, not a second owner.
- Filed text: none found.

Source independence: changed passages only; there are no changed passages since `a634f00`, so nothing was compared; largest share of the README's locators Huber96, not reread; contents not compared, the change adding, removing and reordering no layer.

Research link: R0.23 states Lourenço's 2017 results on pseudoaffinoid algebras (the pseudorigid spaces of Johansson–Newton), used by DiamondsAndVStacksPartII D10.7; the roadmap otherwise builds Huber's foundations of adic spaces (1993, 1994, 1996). Rests on the README's overview and LOU17 §§3–4, read.

Scope: mainstream mathematics — arithmetic geometry; headline targets are Huber's: Math. Z. 217 (1994) 513–551 and Aspects of Mathematics E30, Vieweg 1996, venues as the README's references give them, not reopened. R0.23 rests on an arXiv preprint (Lourenço 2017, read) beside that literature. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Huber96 (a book, not readable legally here): the locators of the fifteen sampled statements were not reread; all lie in text unchanged since the previous review.
- The kinds the pull request's fingerprint-change record gives: the fingerprint report for this head could not be made, so they were not checked and are not guessed.
- The description's counts over all roadmaps other than the two recomputed ("Thirty-nine layers", "2468 sections in 86 roadmaps", "2420 editorial and 48 strengthened") and its entries for the other folders were not checked here; each of those folders has a review of its own.

## Source issues

- none

## For the human reviewers

- none
