# Review of PartitionProductsAndShapes (pull request #6060 at 2b09c67)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired. The boundary-word Check now states a true negative control, and §4.1 takes the rank function, the cover description and the count of covers from DifferentialPosets §4.2, which is on main, with one direction of supply. There is one small correction (non-blocking) and no format note. The two questions for the human reviewers from the previous round (the EC2 locator and the provenance of the Lean file) stand.

## C01 — §4.1 says the cover description is not restated as a target, and also lists it under "Prove" with a `sorry`

In `TauCetiRoadmap/PartitionProductsAndShapes/README.md`, the paragraph after the list of §4.1 (lines 369–376) says of the rank function, the count of covers and the cover description: "This section takes those facts from there and does not restate them as targets", and in the next sentence adds "the cover description as the named lemma `covBy_iff`". The second bullet under "Prove:" (line 354) and `covBy_iff`, `natCard_covBy` in `Suggested.lean` (lines 343–353, both `sorry`) are that cover description. An implementer cannot tell whether `covBy_iff` is work of this section: DifferentialPosets §4.2 declares only `isDifferential_youngDiagram`, from which `μ ⋖ ν ↔ ν = μ.addCell c` cannot be extracted, since the cover description is a step inside its proof and not a statement it exposes.

Say which it is. For instance: "The rank function and `#(covers above μ) = #(covers below μ) + 1` are taken from there. The cover description is the *Covers* step of its proof; DifferentialPosets does not state it separately, so it is a target here, `covBy_iff`, proved by that argument." Nothing in the list or in the Lean file needs to change.

## Previous findings

- R01 — repaired: "Placing the 1s at `i + μ.rowLen i` instead can merge their positions: `(1)` in the 2 × 2 rectangle gives `0 1 0 0`, with only one 1 and two inversions." Recomputed below; true.
- R02 — repaired: "DifferentialPosets §4.2 owns the order theory of Young's lattice as a whole … This section takes those facts from there"; `*Needs:* §1.1; DifferentialPosets §4.2`; a `### From DifferentialPosets` contract; DifferentialPosets is on main. The wording left over is C01.
- C01 — repaired: "EC1 Proposition 1.8.6(c), p. 72, proof p. 73".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.1 alternative-placement Check (changed) | (1) in 2×2; ∅ in 1×1 | rows 0,1 give positions 0+1=1, 1+0=1: word 0100, one 1, 2 inversions; ∅: position 0, word 10, 1 inversion vs 0 for the true word 01 | true as written | none |
| §4.1 cover description, `covBy_iff` (docstring changed) | ∅; (1); (2,1) | ∅: only cover (1), addable (0,0); (1): covers (2),(1,1), addables (0,1),(1,0); (2,1): covers (3,1),(2,2),(2,1,1), addables (0,2),(1,1),(2,0) | agree | C01 wording |
| §4.1 `natCard_covBy` (docstring changed) | ∅; (2,1); (2,2) | 1=1; 3=3; covers (3,2),(2,2,1): 2 = addables (0,2),(2,0) | equal | none |
| DifferentialPosets §4.2 (D2) as cited, against `card_addables`, `card_corners` | ∅; (2,1); (2,2) | covers above/below: 1=0+1; 3=2+1; 2=1+1; distinct row lengths 0,2,1 give addables 1,3,2 and corners 0,2,1 | consistent | none |
| §4.1 grading instance against the supplier's (D1) | ∅→(1)→(2) | card 0,1,2; `grade ⊥ = 0`; rises by one along each cover, as `IsDifferential.graded` asks | consistent | none |

The rows for the untouched statements stand as in the previous review, of `b831d87`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | DifferentialPosets §4.2 | main, `TauCetiRoadmap/DifferentialPosets/README.md` §4.2 and `Suggested.lean` `isDifferential_youngDiagram` | yes for the rank function and (D2), as fields `graded`, `encard_upperCovers` of `IsDifferential`; the cover description only as the *Covers* step of the proof | C01 |
| 3.1 | PeckOrdersAndGaussianUnimodality §4.1 | main, `TauCetiRoadmap/PeckOrdersAndGaussianUnimodality/README.md` §4.1 with its Conventions, and `Suggested.lean` `YoungBox` | yes: `L(m, n)` is the antitone maps `Fin m → Fin (n + 1)` with the pointwise order and grade `Σ_r λ_r`, which is the carrier `BoxPartition k j` of the bridge `boxPartitionOrderIso` | untouched `*Needs:*` line; the section's Check changed |
| 3.1 prose | PeckOrdersAndGaussianUnimodality §4.2 | main, same README, §4.2 | yes: the number of λ in `L(m, n)` of size j is the coefficient of `t^j` in `[m+n m]`, by the recursion on the last part that §3.1 describes | cited, not restated; not on the `*Needs:*` line |
| 4.1 prose | TableauAlgorithms §2.2 | this pull request | yes: it cites PartitionProductsAndShapes §4.1 for the covers on its `*Needs:*` line | consumer |

- Changed passages read: §2.2 Source line, §3.1 Check, §4.1 paragraph and `*Needs:*`, Scope and ownership (two passages), the new `### From DifferentialPosets`, the module docstring and two docstrings of `Suggested.lean`.
- Supplier text opened: DifferentialPosets on main, README §4.2 (statement, *Covers*, (D1), (D2)) and `Suggested.lean` (`IsDifferential`, its five fields; `isDifferential_youngDiagram : IsDifferential YoungDiagram 1`). The contract's description of them is accurate; neither file declares a `GradeMinOrder` instance, as the README says. DifferentialPosets does not cite this roadmap, so there is no cycle.
- Pinned libraries: no `GradeMinOrder`/`GradeOrder` instance on `YoungDiagram` in Mathlib or Tau Ceti at the pins, and no `IsDifferential` in Tau Ceti; the kept instance and `covBy_iff` duplicate nothing there.
- Automatic checks, rerun at this head: the dependency check reports `depcheck: 79 roadmaps, 282 edges, 0 problem(s)`; the section check reports `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; no supplier gap; the targeted build passed.
- Elaboration: `lake env lean` on `Suggested.lean` succeeds with 35 `sorry` warnings and nothing else; the diff changes docstrings only, no signature.
- Outside the folder: the three-dot diff against main shows only the pull request's own folders and its fingerprint record; the other paths listed as changed since `b831d87` come from the merge of main. No unit of this folder changes a base fingerprint. `metadata.toml` has `topic = "math.CO"`, `core = true`.
- Pull request text: the title and description agree with this head; the paragraph "Outside this pull request" states that DifferentialPosets, now merged, supplies §4.1 from its §4.2, and what §4.1 keeps.
- Source locators: none re-opened in this round; the page in §2.2 now reads as the previous review found it in the text. Filed text: none found.

Overlap check: read DifferentialPosets, PartitionFunctionAsymptotics, PeckOrdersAndGaussianUnimodality (all on main). The rank function, cover description and cover counts of Young's lattice: owner DifferentialPosets §4.2, cited here; Durfee size: PartitionFunctionAsymptotics §2.1; boxed rank numbers: PeckOrdersAndGaussianUnimodality. Nothing has two owners.

Source independence: changed passages only; 4 passages compared with 1 source text held in the previous round (EC1) and with DifferentialPosets §4.2, none shared; largest share EC1, in all 10 sections' Source paragraphs, as in the previous review; arrangement not compared again (no layer added, removed or reordered).

Research link: partition-product and Durfee identities enter the partition-bijection theory surveyed by Pak (2006); Young-lattice covers support differential-poset and tableau theory (EC1 §3.21 and TableauAlgorithms §2.2). Stanley's 1989 survey, Introduction and direct-combinatorial-methods section, connects unimodality to algebra and geometry.

Scope: mainstream mathematics — enumerative combinatorics: Stanley’s Enumerative Combinatorics, Cambridge University Press, volumes 1 (2012) and 2 (2023), carry the headlines; publisher pages verified, EC1 read. No cited authors or owners match chrisromanmiller. Native partitions and diagrams supply the lowest rung; partition bijections and tableau theory supply the research connection.

## Filed text

Filed text: none found.

## Not verifiable

- As in the previous review, and untouched by this change: EC2 supplementary problems 1–2 (pp. 575, 626), Andrews, Aigner, Macdonald, Stanley's *Differential posets* §1, Fomin (1994), Auluck (1951) and Wright (1968) could not be read legally; the Axiom Math repository at 21382f1 was not compared.

Automatic checks set aside as false positives: the warning about TeX subscripts at README lines 251–252 flags notation inside an inline code span that continues across a line break.

## Source issues

- none

## For the human reviewers

- The exact cover-pair locator in EC2 could not be read. EC1, the source used most, was read with its contents in the previous round.
- The README credits Axiom Math's Lean formalization and supplies a file map. Exact code reuse and licence compatibility at commit 21382f1 remain unverified; inspect that provenance before final approval.
