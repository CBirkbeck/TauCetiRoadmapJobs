# Review of AbelianVarietiesOverFiniteFields (pull request #5319 at 35182ab)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `7352636`: the head now has `main` merged in, the folder is line for line as the previous review accepted it, and this round reads the pull request's title and description against it. Every sentence of the description that concerns this folder agrees with the head: the change against `main` is the 79 added lines of §8.8 with its two list entries, §8.8 stands at the end of Layer 8 under an id the README did not use, the library declarations it cites exist at the pins, and ComplexMultiplicationAndExplicitReciprocityPartII keeps its token. Accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- none: the previous report (of `7352636`) had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 8.8, every order: `disc Λ = (index Λ)² · ∏ disc F_i` (the statement the description's table row and "Library declarations" note cite) | `E = ℚ × ℚ`, `Λ = {a ≡ b mod 2}`, basis `(1,1)`, `(0,2)` | traces of `(1,1)`, `(0,2)`, `(0,4)` are 2, 2, 4; Gram det `2·4 − 2·2 = 4`; right side `2² · 1 · 1 = 4` | agree; a formula read off the projections gives 1 | none |
| 8.8, second Check (Frobenius order, `E ≅ ℚ(√−7)²`) | index 4 in `ℤ[α]²`; `[ℤ[π,V] : ℤ[π]] = 2`; `T⁴ + 3T² + 4` | `4² · (−7)² = 784`; `2² · 784 = 3136`; `16 · 4 · (9 − 16)² = 64 · 49 = 3136 = 8² · 49` | agree | none |
| 8.8, degenerate and negative controls | `E = 0`; `E = ℚ[ε]/(ε²)`, bases `1, ε` and `1, ε/2` | empty determinant `1 = 1² · 1`; both Gram matrices `[[2,0],[0,0]]`, det 0, `0 = 2² · 0` | agree; nonvanishing needs étaleness, as stated | none |

The rows of the previous reviews stand for every untouched statement, as in the previous review, of `7352636`.

No citation table: no section changed since `7352636`, and the *Needs:* line of 8.8 cites §8.1 and library declarations only, no other roadmap.

- Change since `7352636`: none in the folder (the head differs by a merge of `main`; the pins of `lake-manifest.json` are the same). The folder's diff against `main` is 79 insertions and 0 deletions in `README.md`: the heading 8.8 at the end of Layer 8 (after 8.7, before the layer's Examples), one paragraph under Downstream consumers, one entry under From Tau Ceti. No layer or item removed or retitled; `Suggested.lean` unchanged; no gap token in the folder.
- Pull request text against this head, sentence by sentence for this folder: the title's count (6 citations and 3 statements by the consumer are 9 closed of 13, plus the six of QWittVectors, is 15) is consistent with the description; "6 new units in 6 supplier roadmaps, each at the end of its layer", "No existing statement of a supplier is moved or renumbered" and "entries added to their own lists" hold here; the table row "§8.8 | ComplexMultiplicationAndExplicitReciprocityPartII (token kept)" holds (`gap:etale-order-discriminant` is at lines 768, 803, 821 and 1042 of that README, at this head and on `main`); GlobalNumberFields is under `Completed/` and the pull request does not touch it; "keeps as targets only the discriminant of the maximal order of a product and the formula for every order" matches the milestones of 8.8, whose Comparison milestone is cited to Tau Ceti; "Ten README files" and the four `Suggested.lean` files named match the 14 files of the diff against `main`; #4811 and #5313, which the description calls merged, are commits of `main`. The description has no summary block.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`), 9: Tau Ceti `Algebra.regularDiscr_eq_discr`, `Algebra.algebraMap_regularDiscr`, `Algebra.regularDiscr_ne_zero`, `Subring.regularDiscr_eq_relIndex_sq_mul` (`TauCeti/RingTheory/Discriminant/Regular.lean`), `TauCeti.Algebra.trace_pi` (`TauCeti/RingTheory/NormTrace/Pi.lean`), `TauCeti.GlobalNumberFields.NumberFieldOrder.discr`, `.discr_eq_discr`, `.discr_eq_index_sq_mul` (`TauCeti/NumberTheory/NumberField/Global/Orders/Discriminant.lean`); Mathlib `NumberField.discr_eq_discr` (`Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean`).
- Cross-roadmap citations resolved: ComplexMultiplicationAndExplicitReciprocityPartII 12.1 and 12.4 (the consumer the Downstream paragraph names) both exist at this head and on `main`.
- Changes outside the ten folders the pull request owns: none (the diff against the merge base with `main` has 14 files, all in those folders).
- Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks, run again at this head: every text scanner, the dependency check and the gap check at 0. `lake env lean` on `Suggested.lean`: four `declaration uses sorry` warnings, nothing else. No statement of `Suggested.lean` changed, so no one-tactic probe was run. Trial merge of this head with the present `main`: clean.
- Overlap check: read CurvesOverFiniteFields, QuaternionArithmetic, FaltingsFinitenessAndIsogenyTheorems; nothing shared (QuaternionArithmetic owns discriminants of quaternion orders and cites 8.4 here for the commutative case). No id dropped, none defined only by an open revision, none doubly added; the open pull requests that conflict with this one do so in other folders.

Source independence: changed passages only; 0 passages compared with 0 sources, since nothing in the folder changed; arrangement not compared (no layer added, removed or reordered).

Research link: The headlines are Waterhouse's elliptic trace list (Waterhouse 1969) and the classification of isomorphism classes in an isogeny class by ideals of orders (Deligne 1969, Centeleghe–Stix 2015, Marseglia 2018); §8.8 feeds the CM discriminant comparison of ComplexMultiplicationAndExplicitReciprocityPartII 12.1. Rests on the README's Summary and References and on that section.

## Not verifiable

- No source text was read: nothing in the folder changed, and the 15 seeded targets are untouched text that the earlier reviews read.
- The description's statements about the other nine folders were not checked here; each has its own review.
- The description as read is cut inside its generated merge-order block; what follows the cut was not read.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap's folder reports the files of the nine other roadmap folders this pull request changes as its own work (thirteen files); each of those folders has a review of its own, and no file outside the ten folders changes.

## Source issues

- none

## For the human reviewers

- none
