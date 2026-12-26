# Review of QuadraticFormInvariantsPartII (pull request #8690 at fc2506a)
**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines the folder gained since `83bf1ce`: a Downstream consumers entry for ValuationsOfOrderedFields and a References entry for Aschenbrenner, van den Dries and van der Hoeven. Both are the repair the previous review's C01 asked for, both are true as written (the consumer's §3.3 cites §§6.1 and 6.6 for exactly what the entry says; the locator was read in the text), and they change no statement. The pull request's description states the change to this folder correctly. Accepted, with two small corrections and no format note, none blocking; both corrections are about text the pull request did not write and are for a separate pull request. Nothing is left for a human to decide.

## C01 — Untouched text: README §3.3 keeps the inherited supplier gap `gap:rost-cycle-modules`

The *Needs* line of 3.3 (lines 943–944) and the sentence "What MotivesAndAlgebraicCycles must provide" under `### From TauCetiRoadmap.MotivesAndAlgebraicCycles` (line 2114) still ask that roadmap for Rost's cycle modules over a perfect field: the cycle complexes with coefficients, their Gersten resolution, homotopy invariance and contraction, and the unramified mod-two Milnor sheaf as a cycle-module sheaf. The repair is to state them in MotivesAndAlgebraicCycles as a new section at the end of its Layer 0, the layer of its §0.5b, and cite that section from 3.3; or to state them in this roadmap if they are special to it. This is for a separate pull request.

## C02 — Untouched text: `Suggested.lean` module docstring: Milnor K-theory of a field is at the pins

The docstring lists `Kₙᴹ(F)/2 ≅ Iⁿ/Iⁿ⁺¹` among the headlines that cannot be stated, on the ground that Milnor K-theory of a field is not at the pins (lines 46–48). The pinned Tau Ceti has `TauCeti.MilnorK` with its symbols and graded pieces (`TauCeti/RingTheory/MilnorK/Basic.lean`, `Grading.lean`) and the quotient by two (`TauCeti/RingTheory/MilnorK/ModTwo.lean`). So either state the isomorphism sending a symbol to its Pfister class, beside the cohomological form already stated, or correct the docstring's reason. This is for a separate pull request.

## Previous findings

- The previous report (of `83bf1ce`, accepted) has no finding. Of its small corrections: C01 (References and Downstream consumers did not record the addition) is repaired by the two entries read here; its C02 and C03, on text the pull request did not write, are not repaired and are C01 and C02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Consumer entry: "coefficient fields and their algebraic closedness in `K` (6.1)" | §6.1 as it stands; `ℚ(s)((t))`, `E = ℚ(s+t)`; `ℚ(√2)((t))`, `C = ℚ` | §6.1 proves every coefficient field relatively algebraically closed in `K`. `y` algebraic over `E` lies in `O`, `E[y]` injects into `κ = Ē`, so `y ∈ E`. `ℚ`: `√2` algebraic, image `ℚ ≠ κ` | true | none |
| Consumer entry: "characterisation as the maximal subfields (6.6) … in its §3.3" | ValuationsOfOrderedFields §3.3 route and *Needs* | §3.3 uses §6.6 for "maximal `C` is a coefficient field" and §6.1 for "`C` algebraically closed in `K`"; *Needs* lists §§6.1 and 6.6 | true | none |
| §6.6 (cited by both entries) | `ℚ[[t]]`; `ℚ(√2)[[t]]` with `C = ℚ` | only subfield `ℚ`, image `ℚ = κ`, maximal. `X² − 2` has root `√2 ∈ O`: `ℚ` not maximal, image `ℚ ≠ ℚ(√2)` | both sides agree | none |
| References entry against §6.6's inline locator | line 1636 against line 2197 | both: Proposition 3.3.8 and Lemma 3.3.9 on p. 117, proof of the proposition on p. 118, arXiv v7 pages | agree | none |

The rows for the untouched statements stand as in the previous review, of `83bf1ce`.

- Locators: 1 checked against the text. ADH (arXiv:1509.02588v7): Proposition 3.3.8, Lemma 3.3.9 and the lemma's proof stand on the page with running head "3.3. HENSELIAN VALUED FIELDS 117" (adh lines 6458, 6494–6506); the proof of the proposition opens the page headed 118 (adh lines 6508–6516). Series and publisher as the entry gives them (Annals of Mathematics Studies 195, Princeton University Press, 2017). The seeded sample does not fall in the changed passages.
- Cross-roadmap citations resolved: 1 (the new consumer entry names ValuationsOfOrderedFields §3.3, which exists at this head, lines 547–608 of its README, and cites this roadmap's §§6.1 and 6.6; its supplier contract lists both). A consumer entry is no supplier edge.
- Added list lines: each is true, names only which roadmap uses §§6.1 and 6.6 or the source §6.6 cites, and carries no statement, proof, instruction or gap.
- Automatic checks: all passed. Dependency check: `depcheck: 155 roadmaps, 810 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 15e52f010100 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged since `83bf1ce`): 20 warnings, all `declaration uses sorry`, no error.
- Record: against the merge base the folder gains 64 lines and loses none; no layer or item removed, retitled or renumbered; no fingerprint change; nothing changes outside the pull request's three folders.
- Pull request's text: the title is of ValuationsOfOrderedFields, the roadmap the pull request adds. The description's sentence on this folder ("the README's References also gain an entry for Aschenbrenner, van den Dries and van der Hoeven, the source §6.6 cites, and its Downstream consumers an entry for this roadmap, which uses §§6.1 and 6.6 in its §3.3; nothing else in that folder changes", after §6.6 and its Lean statement) agrees with the head: one heading and one declaration added, two list entries, nothing removed. No sentence is contradicted and no change to this folder is left unstated.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (new entry) | ValuationsOfOrderedFields §3.3 | yes, at this head | yes: fields of representatives of convex valuation rings, by §§6.1 and 6.6 | a consumer entry; no changed section has a *Needs* citation of another roadmap |

Overlap check: read LogicAndDefinabilityInNumberTheoryPartII, QuadraticFormInvariants, RealSurfacePeriodIndex; nothing shared (as in the previous review; the change adds no object). The two other open pull requests that change this folder merge cleanly with this head.

Source independence: changed passages only; 2 passages (the consumer entry, the reference entry) compared with 1 source, ADH pp. 117–118; none shared beyond the title and the numbering; largest share of the README's locators ekm, about half; contents not compared, since the change adds, removes and reorders no layer.

Research link: Layer 6 carries Dittmann and Pop's dimension theorem (Dittmann–Pop 2023, Proposition 3.2(3)) for their characterisation of finitely generated fields; §6.6 is Aschenbrenner–van den Dries–van der Hoeven 2017, Proposition 3.3.8, used by ValuationsOfOrderedFields for fields of representatives. Rests on the README's Summary and ADH pp. 117–118.

Scope: mainstream mathematics — the added §6.6 is ADH Proposition 3.3.8 (Ann. of Math. Studies 195, Princeton UP, 2017); the headlines rest on Dittmann–Pop (Ann. of Math. 198, 2023), Morel (Rend. Sem. Mat. Univ. Padova 114, 2005) and EKM (AMS, 2008); venues as the previous review verified them from the texts; no author matches CBirkbeck.

## Not verifiable

- The page numbers of the Princeton edition of ADH: not read. The README cites the arXiv v7 numbering and says so.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
