# Review of GL2ModularityLifting (pull request #5277 at 5a55bde)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 46 changed lines since `3d2f4bb`, all of them in the generated `STATUS.md` and `PROGRESS.md`, which arrived with the merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, and no statement, locator or citation moved. There are no findings. One small correction (the pinned Tau Ceti already proves the one statement of `Suggested.lean`, and §0.1 does not name the declarations) and one format note carried from the previous review, neither blocking. Nothing is left for a human to decide beyond the two deferred findings already on record.

## C01 — The pinned Tau Ceti proves the odd-involution field descent of §0.1, so the one statement of `Suggested.lean` asks an implementer for nothing, and §0.1 does not name what realises it

The status text merged in this round says that the roadmap's headline target has a proof, and the pin bears it out: `TauCeti.exists_continuous_isSemisimpleRepresentation_character_eq_of_odd_involution` gives existence with continuous matrix entries and `Representation.nonempty_equiv_of_character_eq_of_odd_involution` gives uniqueness (both in `TauCeti/RepresentationTheory/Character/OddInvolution.lean`). A copy of `odd_involution_descent` (`TauCetiRoadmap/GL2ModularityLifting/Suggested.lean`, line 46) elaborates with those two declarations and two `simp` calls for `finrank K (Fin 2 → K) = 2`, with no `sorry`; the hypothesis `h_comm` is not used (it follows from `h_trace` at `k = 1`, which gives `2·T(gh) − 2·T(hg) = 0`, and `2 ≠ 0`). A reader of §0.1 (README line 49) cannot tell that this item is done, and the Lean file presents it as open.

The item stays in the README with its statement. The smallest change is a line after it, `*In Tau Ceti:*` followed by the two names; the restatement with `sorry` would then leave `Suggested.lean`, whose docstring would say that the §0.1 descent is in the library and that no other headline is statable at the pins.

## N01 — In the needs lines of §§7.1 and 7.2 the quoted title belongs to a section, not to the layer cited

Carried from the previous review; the lines are unchanged. The needs lines of §7.1 (line 1742) and §7.2 (line 1764) read "AlgebraicModularFormsAndSerreWeights Layer 7, “S-type and modularity predicates”". Layer 7 of that roadmap is titled "Residual modularity and the classical target"; "S-type and modularity predicates" is its §7.5, which is what the two propositions use. "AlgebraicModularFormsAndSerreWeights §7.5, “S-type and modularity predicates”" would match the heading.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- none: the previous report, of `3d2f4bb`, raised no finding and no small correction. Its format note N01 is not repaired (lines 1742 and 1764 still read "Layer 7, “S-type and modularity predicates”") and is written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.1 odd-involution field descent, `odd_involution_descent` (cited by the changed status text as proved) | `g = h = k = 1` with `T(1) = 2`; `k = 1`; `G = ℤ/2`, `T(c) = 0`; wrong models `T ≡ 1`, `T ≡ 3` | `2+2−4−4−4+8 = 0`; `k = 1`: `2T(gh) − 2T(hg) = 0`; `diag(1, −1)`: trace 0, identity at `g=h=k=c` gives `0+0−0−0−0+0 = 0`; `T ≡ 1` fails `T(1) = 2`; `T ≡ 3`: `3+3−27+27 = 6 ≠ 0` | true; closes from two pinned declarations with no `sorry` | C01 |
| §7.5 nonsolvable image gives irreducibility (cited by the changed status text) | upper-triangular `B₂(𝔽_p)`; `SL₂(𝔽₅)`; `S₃ ⊂ GL₂(𝔽₂)` | `B₂`: derived series `B ⊃ U ⊃ 1`, solvable, so an invariant line forces solvable image; `SL₂(𝔽₅)` nonsolvable, irreducible; `S₃` solvable yet irreducible, so no converse is claimed | agree | none |
| §§6.2, 7.10 oddness of a lift (cited by the changed status text) | `det ρ(c) = ±1` reduced mod an odd `p` and mod 2 | odd `p`: `−1 ≢ 1`, so the reduction detects the sign; `p = 2`: `−1 ≡ 1`, the determinant is uninformative, and §6.2 uses residual nontriviality of `c` instead | agree | none |

The rows for the untouched statements stand as in the previous review, of `3d2f4bb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§7.1, 7.2 | AlgebraicModularFormsAndSerreWeights Layer 7, “S-type and modularity predicates” | Layer 7 yes (“Residual modularity and the classical target”); the quoted title is that of its §7.5 | yes: §7.5 states the residual modularity predicate both propositions assume | untouched citation; N01. No section of the README changed this round |

- Changed passages: `STATUS.md` (39 lines) and `PROGRESS.md` (7 lines), both generated; they equal the files on `main`, so the pull request's own change to the folder against `main` is `README.md` alone (92 insertions, 11 deletions, as at the previous head). `README.md`, `Suggested.lean` and the library pins are unchanged since `3d2f4bb`.
- Library declarations opened at the pin: 2, `TauCeti.exists_continuous_isSemisimpleRepresentation_character_eq_of_odd_involution` and `Representation.nonempty_equiv_of_character_eq_of_odd_involution` (`TauCeti/RepresentationTheory/Character/OddInvolution.lean`); a probe copy of the headline closes from them.
- Cross-roadmap citations resolved: 1 row above (AlgebraicModularFormsAndSerreWeights: `## Layer 7: Residual modularity and the classical target`, `### 7.5 S-type and modularity predicates`, and its Scope sentence keeping R15.1–R15.6).
- Seeded sample: none of the fifteen targets falls in a changed passage; no source locator was added or changed, so none was read again.
- Pull request text: the title and the sentences on this folder (the citation of §5.19 that replaces `gap:totally-real-weight-two-lifting`, the table row for §§5.19–5.22, the shared-folder line) describe the head; the change touches nothing they describe.
- Dependency check: `depcheck: 29 roadmaps, 139 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The worker's automatic checks all pass on this head. `lake env lean` on `Suggested.lean`: one `sorry` warning (line 46) and nothing else.
- Overlaps: the one other open pull request that changes this folder merges cleanly; no cited id is dropped by an open pull request and this one drops none.

Overlap check: read ClassicalSerreModularity, SerreModularityByCompatibleSystems, CompletedCohomologyAndLocalGlobalCompatibility, PotentialModularityAndCompatibleSystems and PotentialAutomorphyInfrastructurePartII as in the previous review; nothing shared, the change being generated status text only.

Source independence: changed passages only: 2 generated passages (the status and progress texts), which cite no source and share no wording with one; no layer is added, removed or reordered, so the contents were not compared; the largest share of the locators is kw2, as in the earlier reviews.

Research link: Layers 1–6 are the lifting theorems of Khare–Wintenberger (2009) and Kisin (2009) behind Serre's conjecture. §§5.19–5.22 are Breuil–Diamond's (2014) weight-two theorem with Gee–Kisin's (2014) prescribed-component lifts, which Freitas–Le Hung–Siksek (2015) use for elliptic curves over real quadratic fields. Rests on the README and on the texts read.

## Not verifiable

- Kisin's *Moduli of finite flat group schemes, and modularity* ((3.1.1)–(3.4.11), cited by §5.20) is an author DVI file that the sources service cannot read; nothing read this round rests on it.
- The status text describes Tau Ceti at a later commit than the pin (`7b8485a`); its claims about declarations absent from the pin (the generalized-matrix-algebra data, the absolute-irreducibility and `IsOddAt` forms) were not checked. It is generated text, outside the two files reviewed.

## Source issues

- none

## For the human reviewers

- none
