# Review of AbelianVarietiesOverFiniteFields (pull request #5319 at adeab3b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `9998ec0`: the consumer paragraph under Downstream consumers now says that ComplexMultiplicationAndExplicitReciprocityPartII "uses the formula of 8.8", which is true of that roadmap as it stands and repairs the one small correction of the previous review. The title and description were read against this head and agree with it for this folder. Accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- C01 (small correction; the previous report had no finding) — repaired: "ComplexMultiplicationAndExplicitReciprocityPartII uses the formula of 8.8 in its 12.1 and 12.4: the discriminant of the centre of the endomorphism ring of a CM point …" (README line 2017). No new problem introduced.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Consumer paragraph, line 2017: the consumer's 12.1 and 12.4 use `|disc Λ| = index² · ∏ |disc K_i|` | consumer 12.1 Checks: `ℤ + 3ℤ[i]`, `ℤ + 2ℤ[i]`; 12.4 route `D_x = J_x² P` | 8.8 gives `3²·4 = 36` and `2²·4 = 16`; the consumer states `D_x = 36` and `D_x = 16` | agree; the sentence no longer claims a citation the consumer lacks | none |
| 8.8 every order (the statement the paragraph cites), coupled case "need not be a product of orders" | `{(a,b) ∈ ℤ² : a ≡ b mod 2}`, basis `(1,1),(0,2)` | Gram `[[2,2],[2,4]]`, det `4`; index 2, `2²·1·1 = 4`; projections-only model gives 1 | holds | none |

The rows of the previous review, of `9998ec0`, stand for every untouched statement (8.8 and its four Checks, the "From Tau Ceti" bullet).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (paragraph on 8.8) | ComplexMultiplicationAndExplicitReciprocityPartII §12.1 | yes | yes: "D_x=J_x²∏D_Ki, including an order that couples the product factors" | a consumer, named only under Downstream consumers; its own *Needs:* still carries the gap token against GlobalNumberFields, as the description says |
| Downstream consumers (paragraph on 8.8) | ComplexMultiplicationAndExplicitReciprocityPartII §12.4 | yes | yes: its route combines `D_x = J_x² P` | same |

- Change since `9998ec0`: 1 insertion, 1 deletion, both on README line 2017; `Suggested.lean` unchanged. Against the merge base: 79 insertions, 0 deletions, one heading added (8.8), no layer or item removed or retitled.
- Cross-roadmap citations resolved (2): the consumer's 12.1 (README line 746) and 12.4 (line 795) at this head; its *Needs:* lines 768 and 803 and contract line 1042 still read `gap:etale-order-discriminant` against GlobalNumberFields, which is under `Completed/`.
- Library declarations reopened at the pin (4): `Algebra.regularDiscr_eq_discr`, `Algebra.algebraMap_regularDiscr`, `Algebra.regularDiscr_ne_zero`, `Subring.regularDiscr_eq_relIndex_sq_mul` in Tau Ceti `RingTheory/Discriminant/Regular.lean`.
- Dependency check: `depcheck: 28 roadmaps, 133 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed, including the targeted build. `lake env lean` on `Suggested.lean`: four `declaration uses sorry` warnings, nothing else. No statement of `Suggested.lean` changed, so no one-tactic probe was run.
- Pull request text against this head: the title; "7 new units in 6 supplier roadmaps" (2+1+1+1+1+1); "Ten README files, and the `Suggested.lean` of SporadicOrders" (the diff against `main` touches exactly those 11 files, nothing outside the ten named folders); the table row "AbelianVarietiesOverFiniteFields | §8.8 | … (token kept)"; the note that the request was declared against GlobalNumberFields, archived, and is answered in §8.8; and the "Library declarations" note (8.8 keeps as milestones only the maximal order of a product and the formula for every order, citing the nested-order formula from Tau Ceti) all agree with the head. 5 closed + 4 kept + 1 not closed = the 10 requests stated.
- Overlap check: read CurvesOverFiniteFields, QuaternionArithmetic, FaltingsFinitenessAndIsogenyTheorems; nothing shared. No id dropped, none defined only by an open revision, none doubly added; the other open pull requests conflict with this one only in K3SurfacesAndSymplecticBoundedness, and the description states the order.

Source independence: changed passages only; 1 passage compared (the changed sentence of the consumer paragraph) with 0 sources, since it cites none, and with the consumer's 12.1: none shared; arrangement not compared (no layer added, removed or reordered).

Research link: The headlines are Waterhouse's elliptic trace list (Waterhouse 1969) and the classification of isomorphism classes in an isogeny class by ideals of orders (Deligne 1969, Centeleghe–Stix 2015, Marseglia 2018); §8.8 feeds the CM discriminant comparison of ComplexMultiplicationAndExplicitReciprocityPartII 12.1. Rests on the README's Summary and References and on that section.

## Not verifiable

- No source text was read: the changed sentence carries no source locator, and none of the 15 seeded targets falls in or depends on it.
- The description's statements about the other nine folders were not checked here; each has its own review.

## Source issues

- none

## For the human reviewers

- none
