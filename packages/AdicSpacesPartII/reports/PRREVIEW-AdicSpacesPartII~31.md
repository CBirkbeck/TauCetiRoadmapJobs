# Review of AdicSpacesPartII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains. The 96 changed lines since `5ec944d` are generated progress and status updates inherited from `main`; the roadmap's README and Lean signatures are unchanged. The checks and elaboration pass, with no small corrections and one carried, nonblocking format note. Nothing new requires a human decision.

## N01 — Two library references still add a namespace the declarations do not have

In `TauCetiRoadmap/AdicSpacesPartII/README.md`, R0.1a, lines 386–387, and `TauCetiRoadmap/AdicSpacesPartII/Suggested.lean`, lines 49–50, the prefixed names do not identify the cited declarations. At the pin, `TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean` opens the root namespace `IsAdic` at line 96 and declares `isTopologicallyNilpotent_iff_mem_radical` at line 170 and `continuous_of_map_le_radical` at line 269. Drop `TauCeti.` from these two references and from the comment describing their fully qualified names.

## Previous findings

- The previous review at `5ec944d` had no finding or small correction.
- N01 — not repaired: R0.1a and the Lean comment still write the two root `IsAdic` declarations with a `TauCeti.` prefix; carried as N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| R0.1a nilpotence criterion, cited by N01 | `ℤ₂`, ideal `(4)`, elements `2` and `3` | `2^(2n) ∈ (4)^n`; `3^n ∉ (4)`; `√(4) = (2)`. Both predicates give true for `2`, false for `3`. | criterion agrees | reference only |
| R0.1a continuity criterion, cited by N01 | identity from the `(4)`-adic to the `(2)`-adic topology on `ℤ₂` | `(4) ⊆ √(2) = (2)`; inverse image of `(2)^n` is `(2)^n`, containing `(4)^⌈n/2⌉`. | continuity holds | reference only |
| R0.11 properness equivalence, cited by the generated updates | open disc, closed disc, projective line over `ℚ₂` | `(proper, partially proper, qc)` respectively `(F,T,F)`, `(F,F,T)`, `(T,T,T)`; conjunctions are `F,F,T`. | agrees in all three cases | none |
| R0.23 Jacobson–Tate claim named in the description | `O = ℤ₂`, `A = 𝔽₂((t))`, `A₀ = 𝔽₂⟦t⟧` | `Max A = {0}`; `A/0 = A`, complete; the maximal-support rank-one locus is the single point of `Spa(A,A₀)`. | equal-characteristic example agrees | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed) | — | — | — | No specification section or supplier citation changed since `5ec944d`. |

- Change attribution: README and Suggested.lean are byte-for-byte identical to `5ec944d`; PROGRESS.md and STATUS.md are byte-for-byte identical to the merge base `47be388`. No change outside the folders and fingerprint record authorized for this pull request was found against that base.
- Library declarations opened: the two root `IsAdic` declarations at lines 170 and 269 of `TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean`; both retain the hypotheses described above.
- Seeded sample: all 15 targets are unchanged in the specification; no source locator was rechecked. The R0.11 boundary values were recomputed above. No Lean signature changed, so no new binder or one-tactic probe was needed.
- Pull-request text: the title and all entries about this folder agree with its base diff; recomputed 87 removed admitted examples, 5 removed declarations, 0 removed headings and 1 added heading. The overall file counts remain 91 READMEs and 15 Suggested.lean files.
- Overlaps: read the R0.23 of #9165 and the Suggested.lean of #10191; the description acknowledges both, gives the rebase rule, and records the R0.23 collision and D10.7 citation. DiamondsAndVStacksPartII D10.7 still cites this R0.23. No cited or retained id is reported dropped; #2772's conflict is outside this folder and #6810 merges cleanly.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Direct `lake env lean` elaboration exited 0 with 69 `sorry` warnings and no other output. The separately rerun dependency and section checks returned the output below.
- Filed text: none found.

```text
depcheck: 169 roadmaps, 1167 edges, 0 problem(s)
sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read AdicSpacesPartIII, AdicSpacesPartIV, AdicEtaleGeometry, PerfectoidSpaces and DiamondsAndVStacks; no new shared ownership in this change. Generic adic products, morphisms and tilde-limits remain AdicSpacesPartII's; formal/coherent geometry belongs to PartIII, site comparisons to PartIV and AdicEtaleGeometry, perfectoid theory to PerfectoidSpaces, and diamonds to DiamondsAndVStacks.

Source independence: changed passages only; 0 specification passages compared with 0 sources, since README.md and Suggested.lean are unchanged. Huber96 remains the previously identified largest source; its locator share was not recounted. No layer was added, removed or reordered, so the arrangement comparison was not repeated.

Research link: R0.23 states Lourenço's 2017 results on pseudoaffinoid algebras (the pseudorigid spaces of Johansson–Newton), used by DiamondsAndVStacksPartII D10.7; the roadmap otherwise builds Huber's foundations of adic spaces (1993, 1994, 1996). Rests on the README's overview and LOU17 §§3–4, read.

Scope: mainstream mathematics — arithmetic geometry; headline targets are Huber's: Math. Z. 217 (1994) 513–551 and Aspects of Mathematics E30, Vieweg 1996, venues as the README's references give them, not reopened. R0.23 rests on an arXiv preprint (Lourenço 2017, read) beside that literature. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Huber96's source-text certification remains as in the previous review: no legally readable book text was available there; its unchanged locators were not reopened in this incremental review.
- The fingerprint report could not be made; the kinds assigned by the pull request's fingerprint-change record were not checked and are not guessed.
- The description's aggregate layer and fingerprint counts, and its mathematical entries for other folders, were not reviewed here; those folders have separate reviews.

## Source issues

- none

## For the human reviewers

- none

