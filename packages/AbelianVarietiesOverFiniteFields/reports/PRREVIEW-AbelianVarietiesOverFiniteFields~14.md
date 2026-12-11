# Review of AbelianVarietiesOverFiniteFields (pull request #5319 at 9998ec0)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 79 changed lines since `32c9f79`. The change is one supplier unit, §8.8 (discriminants of orders in a finite étale `ℚ`-algebra), with a downstream-consumer paragraph and a "From Tau Ceti" bullet; this folder is unchanged since the head the previous review read. Checked again at this head: the three milestones and four Checks of §8.8 recomputed, every library name it cites opened at the pins, duplication against the libraries and the other roadmaps, placement and id, the dependency direction, the elaboration, and the pull request's text. Accepted with no finding; one small correction (the consumer paragraph describes a citation its consumer does not make yet), no format note, nothing for a human to decide.

## C01 — The consumer paragraph says ComplexMultiplicationAndExplicitReciprocityPartII consumes 8.8, but that roadmap still cites a gap against GlobalNumberFields

The previous review raised this and the passage is unchanged: "ComplexMultiplicationAndExplicitReciprocityPartII consumes 8.8 in its 12.1 and 12.4" (README line 2017). Not repaired. A reader who follows it finds no citation of this roadmap there: at this head and on `main`, the *Needs:* lines of its 12.1 and 12.4 (that README, lines 768 and 803) read "GlobalNumberFields Layer 11 (gap:etale-order-discriminant)", and its contract at line 1042 still asks GlobalNumberFields for the formula. The same holds at the head of #4811, the open pull request the description names as the reason the token is kept. So the sentence describes a later state of the consumer. The mathematics matches: 12.1 uses `D_x = J_x² ∏ D_Ki` for a full order in `∏ K_i` that may couple the factors, which is the "every order" milestone of §8.8.

Either wording the line so that it is true before and after the consumer is repointed ("… uses the formula of 8.8 in its 12.1 and 12.4: …") or repointing 12.1, 12.4 and that contract to §8.8 in this pull request would settle it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 8.8 `disc Λ := Algebra.discr ℤ b`, basis independent | `ℤ[2i]`, bases `1, 2i` and `1, 1+2i` | `det [[2,0],[0,−8]] = −16`; `det [[2,2],[2,−6]] = −16` | equal; Mathlib `Algebra.discr_eq_discr` (two bases on one index type) | none |
| 8.8 `disc Λ ≠ 0` | `E = 0`; `ℚ[ε]/(ε²)` | empty determinant 1; `det [[2,0],[0,0]] = 0` | needs `[IsSemisimpleRing E]`, which `regularDiscr_ne_zero` carries and the text states | none |
| 8.8 nested orders | `ℤ[2i] ⊆ ℤ[i]`; `ℤ[ε] ⊆ ℤ + ℤε/2` | `−16 = 2²·(−4)`; `0 = 2²·0` | matches `Subring.regularDiscr_eq_relIndex_sq_mul` (any ring `D`, bases on one `ι`) | none |
| 8.8 maximal order of a product | `ℚ × ℚ(i)`, basis `(1,0),(0,1),(0,i)`; `E = 0` | block Gram `diag(1, 2, −2)` → `−4 = 1·(−4)`; `1 = 1` (empty product) | holds; `trace_pi` makes the Gram matrix block diagonal | none |
| 8.8 every order `disc Λ = index² ∏ disc F_i` | Check 1 order; `ℤ[π,V]` of 8.1; `ℤ[3i]` | `4 = 2²·1·1`; `784 = 4²·49`; `−36 = 3²·(−4)` | holds; projections-only model gives 1, index to the first power gives 2 | none |
| 8.8 Check 1 | basis `(1,1),(0,2)` of `{a ≡ b mod 2} ⊂ ℤ²` | traces 2, 2, 4: `det [[2,2],[2,4]] = 4`; index 2 | true | none |
| 8.8 Check 2 | `ℤ[π,V] ∋ (1,1),(α,α),(2,0),(2α,0)`; `T⁴+3T²+4` | index `#ℤ[α]/2 = 4`; `16·49 = 784`; `2²·784 = 3136 = 8²·49 = 16·4·(9−16)²` | true; agrees with 8.1 (`disc ℤ[π] = 3136`, `[ℤ[π,V]:ℤ[π]] = 2`) and 8.3 | none |
| 8.8 Check 3 (`E = 0`) | zero order, empty basis | `1 = 1²·1` | true; consistent with the `E = 0` Check of 8.1 | none |
| 8.8 Check 4 (non-étale control) | `tr 1 = 2`, `tr ε = 0`, `ε² = 0` | both Gram matrices `[[2,0],[0,0]]`; index 2; `ℚε` integral | true | none |
| 8.8 Comparison with `NumberFieldOrder` | Tau Ceti `Orders/Discriminant.lean` | `discr := Algebra.discr ℤ (chooseBasis … O.toSubalgebra)`; `discr_eq_index_sq_mul : O.discr = O.index ^ 2 * NumberField.discr K` | matches the text | none |
| Consumer paragraph, line 2017 (C01) | consumer 12.1 and its Check | conductor `f`: `D_x = f² D_E`; 8.8 on `ℤ[3i]`: `36 = 3²·4`; consumer cites a gap, not 8.8 | mathematics matches; pointer ahead of the consumer | C01 |
| "From Tau Ceti" bullet, lines 2389–2392 | the five names and two modules | all five found in `RingTheory/Discriminant/Regular.lean` and `RingTheory/NormTrace/Pi.lean` under the namespaces written | true; names only what 8.8 cites | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.8 | AbelianVarietiesOverFiniteFields §8.1 (own) | yes | yes: order as full lattice, `𝓞_E`, `index`, `𝓞_E ≅ ∏ 𝓞_{F_i}`, `IsArtinianRing.equivPi` | earlier unit of the same layer |
| 8.8 (consumer paragraph) | ComplexMultiplicationAndExplicitReciprocityPartII §12.1 | yes | uses the formula; cites it as a gap against GlobalNumberFields | C01 |
| 8.8 (consumer paragraph) | ComplexMultiplicationAndExplicitReciprocityPartII §12.4 | yes | same | C01 |

The *Needs:* line of §8.8 cites no other roadmap.

Downstream use: ComplexMultiplicationAndExplicitReciprocityPartII 12.1, `D_x = J_x² ∏ D_Ki`, 5 clauses: `E_x = ∏ K_i` finite étale → 8.1; `R_x` a full order → 8.1; `O_x = ∏ O_Ki` → 8.1; `J_x = [O_x : R_x]` → 8.1 `index`; `D_x` by the trace form and the formula → 8.8 (image in `ℚ`; every-order milestone).

- Previous review: one small correction (C01), not repaired; no finding to check. The folder's text is identical at the two heads.
- Record: 79 insertions, 0 deletions, all in `README.md`; no heading, layer, item or Lean declaration removed or retitled. The id 8.8 occurs nowhere in the README at the merge base; the unit follows 8.7 and precedes the layer's Examples, in the `###` form of 8.7; no record line, no gap wording, no hidden text (no HTML, link or zero-width character in the added lines).
- Library declarations opened at the pins (12): Tau Ceti `Algebra.regularDiscr_eq_discr`, `Algebra.algebraMap_regularDiscr`, `Algebra.regularDiscr_ne_zero`, `Subring.regularDiscr_eq_relIndex_sq_mul` (`RingTheory/Discriminant/Regular.lean`), `TauCeti.Algebra.trace_pi` (`RingTheory/NormTrace/Pi.lean`), `NumberFieldOrder.discr`, `discr_eq_discr`, `discr_eq_index_sq_mul` (`NumberTheory/NumberField/Global/Orders/Discriminant.lean`); Mathlib `Algebra.discr_eq_discr`, `Algebra.trace_eq_of_algEquiv`, `IsArtinianRing.equivPi`, `NumberField.discr_eq_discr`.
- Duplication by object: no discriminant of a product algebra or of a non-product order in Mathlib or Tau Ceti (the only `discriminant_pi` is of integral lattices); on `main` the formula appears only as the consumer's gap contract; ClassicalArithmeticCompletion Layer 7 has no order-discriminant formula. Open heads were searched with the open-roadmaps search; no other owner.
- Overlap check: read CurvesOverFiniteFields, QuaternionArithmetic, FaltingsFinitenessAndIsogenyTheorems; nothing shared (QuaternionArithmetic owns discriminants of quaternion orders; the other two only compute or bound field discriminants). No id dropped or doubly added. The other open pull requests that change this folder conflict with this one only in K3SurfacesAndSymplecticBoundedness, and the description states the order.
- Dependency check: `depcheck: 28 roadmaps, 133 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. This README names the consumer only under Downstream consumers.
- Automatic checks: all passed, including the targeted build. `lake env lean` on `Suggested.lean`: four `declaration uses sorry` warnings, nothing else. `Suggested.lean` is unchanged and §8.8 is not a headline, so no one-tactic probe was run.
- Pull request text: the §8.8 table row ("token kept"), the note that the statement lands here because GlobalNumberFields is archived, the "Library declarations" note and "README files only (10)" agree with the head; nothing outside the ten named folders changes.

Source independence: changed passages only; 3 passages compared (the §8.8 body, its Checks, the consumer paragraph) with 0 sources, since the unit cites none, and with the docstrings of the Tau Ceti discriminant file: none shared; arrangement not compared (no layer added, removed or reordered).

Research link: The headlines are Waterhouse's elliptic trace list (Waterhouse 1969) and the classification of isomorphism classes in an isogeny class by ideals of orders (Deligne 1969, Centeleghe–Stix 2015, Marseglia 2018); §8.8 feeds the CM discriminant comparison of ComplexMultiplicationAndExplicitReciprocityPartII 12.1. Rests on the README's Summary and References and on that section.

## Not verifiable

- No source text was read: the changed passages carry no source locator, and the 15 seeded targets lie in untouched text the change does not affect (8.1 was read as context for 8.8, not against its sources).
- The description's statements about the other nine folders were not checked here; each has its own review.

## Source issues

- none

## For the human reviewers

- none
