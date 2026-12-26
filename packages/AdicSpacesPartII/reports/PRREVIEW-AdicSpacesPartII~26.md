# Review of AdicSpacesPartII (pull request #4629 at a634f00)

**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines the folder changed since `ff00df2`. The previous review had no finding; two of its three format notes are repaired, correctly, and the repairs introduce nothing new. No finding; one small correction (another open pull request now adds a different section under the id R0.23, and the description does not say so) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — A second open pull request adds a different R0.23 to this roadmap, and the description does not name it

This pull request adds R0.23 "pseudoaffinoid algebras over a complete discrete valuation ring" at the end of Layer R0, and DiamondsAndVStacksPartII D10.7 cites it by that id. Pull request #9165 (ResolutionInPositiveCharacteristicPartVI) adds, at the same place of `TauCetiRoadmap/AdicSpacesPartII/README.md`, an R0.23 "the product seminorm over an arbitrary nonarchimedean field", and the two heads conflict in this README and in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`. A reader of either pull request cannot tell which section "AdicSpacesPartII R0.23" will name after both merge. The second to merge renumbers its addition and its citations.

The description says this for ReductiveGroups 3A.8 and for SchemeAndStackFoundations §§0.32–0.34, where it lists #7685, #7710, #7690 and #8268; it says nothing of R0.23 and does not list #9165 for §0.32. One sentence in the entry that introduces R0.23 would do: "#9165 adds a different AdicSpacesPartII R0.23 (the product seminorm) and a different SchemeAndStackFoundations §0.32; whichever merges second renumbers its own sections and their citations, here that of DiamondsAndVStacksPartII D10.7."

## N01 — Two Tau Ceti names carry a `TauCeti.` prefix the pin does not have (README R0.1a, lines 386–387; `Suggested.lean`, lines 49–50)

`TauCeti.IsAdic.isTopologicallyNilpotent_iff_mem_radical` and `TauCeti.IsAdic.continuous_of_map_le_radical` are, at the pin, in the root namespace `IsAdic` (`TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean`), as the *In Tau Ceti:* line of R0.1a writes their neighbours and as lines 348 and 362 of the README already write these two. The comment in `Suggested.lean` that calls the prefixed forms "their fully qualified names" is text this pull request does not change; dropping the prefix in the README's *Needs:* paragraph, and that sentence of the comment in a later change, would make a search for the names succeed.

## Previous findings

- The previous review (at `ff00df2`) had no finding and no small correction.
- N01 (previous) — repaired: the R0.16–R0.17 header of `Suggested.lean` ends "*finite-etale-algebra-comparison*) -/", and the R0.9 comment reads "the README's disc Checks of R0.16–R0.17 use this general inclusion".
- N02 (previous) — repaired: Scope and ownership now names "`Ideal.isNoetherianRing_of_isAdicComplete`, `TauCeti.IsAdicRing.adicCompletion` and `Ideal.isNoetherianRing_adicCompletion`", the three of R0.1b's *In Tau Ceti:* line.
- N03 (previous) — not repaired: written again as N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| R0.1b (ii), completion of a noetherian ring along any ideal is noetherian, as the changed Scope sentence cites it | `I = 0`; `I = ⊤`; `ℤ`, `I = (p)`; control `k[X₀, X₁, …]`, `I = 0` | pin: `Ideal.isNoetherianRing_adicCompletion [IsNoetherianRing R] : IsNoetherianRing (AdicCompletion I R)`; `I = 0`: `R`; `I = ⊤`: zero ring; `(p)`: `ℤ_p`; control not noetherian, hypothesis fails | true; the name added is the one that proves it | none |
| R0.1b (i) and the adic-ring half of (ii) in the same sentence | names opened at the pin | `Ideal.isNoetherianRing_of_isAdicComplete (I) (hI : I.FG) [IsAdicComplete I R] [IsNoetherianRing (R ⧸ I)]`; `TauCeti.IsAdicRing.adicCompletion (hI : I.FG)` gives `IsAdicRing (AdicCompletion I R)` for the extended ideal | namespaces as the sentence writes them | none |
| R0.9 `TateAlgebra.ofMvPolynomial_injective`, under the reworded comment | `n = 0`; `A` indiscrete (not Hausdorff) | `n = 0`: `A → Â`, injective iff `A` Hausdorff; indiscrete `A ≠ 0`: completion is zero, map not injective, `[T2Space A]` is in the signature | true; comment change alters no statement | none |
| R0.16–R0.17 section header | the labels listed against the declarations of the section | *etale-standing-class-control* has no declaration or `example` left in the file; the README marks it a README target; the nine other labels unchanged | header now matches the file | none |

The rows of the previous review for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, R0 bullet | AdicSpaces §5.1 | `Completed/AdicSpaces/README.md`, "5.1 Open and closed subspaces", on main | yes: closed immersions by quotient Huber pairs, which R0.8's ideal-sheaf description uses | prose, not a *Needs:* line; the citation itself is unchanged |
| Scope and ownership, R0 bullet | AdicEtaleGeometry Layer A0 | `TauCetiRoadmap/AdicEtaleGeometry/README.md`, "Layer A0", on main | named as a consumer, not a supplier | unchanged |
| `Suggested.lean` R0.9 comment | RigidAnalyticGeometry §1.1; RestrictedPowerSeries §6.2 | both headings on main ("1.1 Presentations and complete topology", "6.2 Normed and completed comparisons") | yes: affinoid algebras by presentation; the normed and completed comparison | unchanged; only the last clause of the comment was reworded |

- The diff adds no section, no target, no source and no *Needs:* item; no changed *Needs:* line cites another roadmap.
- Library declarations opened at the pin: 5 (`TauCeti/RingTheory/AdicCompletion/Noetherian.lean`, `TauCeti/RingTheory/AdicRing/Basic.lean`, `TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean`).
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 69 `sorry` warnings and no other message.
- Dependency check: `depcheck: 149 roadmaps, 762 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed on this head; none is set aside.
- Seeded sample: none of the fifteen targets lies in a changed passage or is cited by one; not reread.
- The record: against the merge base no layer or heading is removed or retitled; one heading is added (R0.23); unchanged since the previous review.
- Overlaps: no id cited here is dropped by an open pull request and none is dropped here; #2772 conflicts in another folder only, #6810 merges cleanly, #9165 conflicts in this README and adds its own R0.23 (C01); the other doubly added ids lie in ReductiveGroups and SchemeAndStackFoundations and are stated in the description except #9165's §0.32.
- Overlap check: read AdicSpacesPartIII, AdicSpacesPartIV, AdicEtaleGeometry, PerfectoidSpaces, DiamondsAndVStacks; nothing shared by the change. The R0.23 of #9165 (product seminorm over a nonarchimedean field) is another object than pseudoaffinoid algebras: an id collision, not a second owner.
- Filed text: none found.

Source independence: changed passages only; 3 changed passages (one README sentence, two Lean comments), which cite no source and share no wording with one; largest share of the README's locators Huber96, not reread; contents not compared, the change adding, removing and reordering no layer.

Research link: R0.23 states Lourenço's 2017 results on pseudoaffinoid algebras (the pseudorigid spaces of Johansson–Newton), used by DiamondsAndVStacksPartII D10.7; the roadmap otherwise builds Huber's foundations of adic spaces (1993, 1994, 1996). Rests on the README's overview and LOU17 §§3–4, read.

Scope: mainstream mathematics — arithmetic geometry; headline targets are Huber's: Math. Z. 217 (1994) 513–551 and Aspects of Mathematics E30, Vieweg 1996, venues as the README's references give them, not reopened. R0.23 rests on an arXiv preprint (Lourenço 2017, read) beside that literature. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Huber96 (a book, not readable legally here): the locators of the fifteen sampled statements were not reread; all lie in text the change does not touch or affect.
- The kinds the pull request's fingerprint-change record gives: the fingerprint report for this head could not be made, so they were not checked and are not guessed.
- The description's counts over all roadmaps ("Thirty-nine layers", "2468 sections in 86 roadmaps", "91 READMEs and 15 `Suggested.lean` files") were not recomputed; only its sentences on this folder were read against the head, and they hold ("drops 87 `example`s admitted with `sorry` and the restatements of R0.1a–R0.1b"; R0.23 added).

## Source issues

- none

## For the human reviewers

- none
