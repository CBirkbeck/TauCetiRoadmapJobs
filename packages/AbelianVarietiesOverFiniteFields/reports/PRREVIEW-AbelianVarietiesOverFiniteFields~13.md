# Review of AbelianVarietiesOverFiniteFields (pull request #5319 at f451ded)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 79 changed lines since `32c9f79`. The change adds one supplier unit, §8.8, plus two list lines (a downstream-consumer paragraph and a "From Tau Ceti" bullet). Checked: the mathematics of §8.8, with every Check recomputed; each library name it cites, opened at the pins; that it duplicates nothing in the libraries or in other roadmaps; its placement and id; the dependency direction; and the pull request's text. Accepted, with no finding: the product formula for the maximal order and the index-square formula for every order (product or not) are correct and fully routed through cited declarations, and every Check holds. There is one small correction (the consumer paragraph is ahead of its consumer), no format note, and nothing is left for a human to decide.

## C01 — The consumer paragraph says ComplexMultiplicationAndExplicitReciprocityPartII consumes 8.8, but at this head and on `main` that roadmap still cites a gap against GlobalNumberFields

A reader who follows the paragraph at README line 2017 ("ComplexMultiplicationAndExplicitReciprocityPartII consumes 8.8 in its 12.1 and 12.4") finds no citation of this roadmap there. The *Needs:* lines of 12.1 and 12.4 (that README, lines 768 and 803) read "GlobalNumberFields Layer 11 (gap:etale-order-discriminant)". Its supplier contracts (line 1042) still address the request to GlobalNumberFields. The description says the token is kept until another open pull request that edits that roadmap has merged, so the sentence describes a later state of the consumer. Nothing mathematical is affected: 12.1 uses exactly the formula §8.8 states (`D_x = J_x² ∏ D_Ki` for the centre order `R_x` in `∏ K_i`).

Two options. One is to repoint 12.1, 12.4 and that contract to §8.8 in this pull request. The other is to word the line so that it is true now as well as later, for example "ComplexMultiplicationAndExplicitReciprocityPartII uses the formula of 8.8 in its 12.1 and 12.4: …".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 8.8 `disc Λ := Algebra.discr ℤ b`, independent of `b` | `Λ = ℤ[2i]`, bases `1, 2i` and `1, 1+2i` | Gram `[[2,0],[0,−8]]` → −16; `[[2,2],[2,−6]]` → −16 | equal; Mathlib `Algebra.discr_eq_discr` covers it | none |
| 8.8 image in `ℚ` is the Gram determinant of `Algebra.trace ℚ E` | `ℤ[2i] ⊂ ℚ(i)`; hypotheses of `algebraMap_regularDiscr` | −16 both ways; needs free, finite, injective, `ℚ`-span `= ⊤`: a full lattice gives all four | holds | none |
| 8.8 `disc Λ ≠ 0` for étale `E` | `E = 0`; `E = ℚ[ε]/(ε²)` (negative control) | `E = 0`: det of empty matrix 1 ≠ 0; `ℚ[ε]/(ε²)`: `[[2,0],[0,0]]` → 0 | `[IsSemisimpleRing E]` hypothesis is needed and stated | none |
| 8.8 nested orders `disc Λ = [Λ':Λ]² disc Λ'` | `ℤ[2i] ⊆ ℤ[i]`; `ℤ[ε] ⊆ ℤ + ℤε/2` | −16 = 2²·(−4); 0 = 2²·0 | holds for any ring, as the Tau Ceti statement says | none |
| 8.8 `disc 𝓞_E = ∏ disc F_i` | `E = ℚ × ℚ(i)`, basis `(1,0),(0,1),(0,i)`; `E = 0` | block `diag(1; [[2,0],[0,−2]])` → −4 = 1·(−4); empty product 1 = 1 | holds; route via `trace_pi` and block diagonal Gram matrix is sound | none |
| 8.8 every order `disc Λ = index² ∏ disc F_i` | Check 1 order; Frobenius order `ℤ[π,V]`; `ℤ[3i]` | 4 = 2²·1·1; 784 = 4²·(−7)²; −36 = 3²·(−4) | holds; wrong models (product of projections 1, index¹ 2) excluded by Check 1 | none |
| 8.8 sign remark "positive though both field discriminants are negative" | Brill: sign `(−1)^{r₂}`, `r₂ = 2` | 784 > 0; `(−7)(−7) = 49` | true | none |
| 8.8 Check 2, `disc ℤ[π] = 3136` | basis `(1,1),(α,α),(2,0),(2α,0)`; powers `1, π, π², π³` | direct Gram dets 784 and 3136; `16·4·(9−16)² = 3136 = 2²·784 = 8²·49` | agrees with 8.1 and with the polynomial discriminant | none |
| 8.8 Check 3, `E = 0` | the zero subalgebra, empty basis, empty index | `1 = 1²·1` | true | none |
| 8.8 Check 4, non-étale control | `ℚ[ε]/(ε²)`: `tr ε = 0`, `tr 1 = 2`; integral closure | both Gram matrices `[[2,0],[0,0]]`; `ℤ + ℚε` integral, not finitely generated | true; shows étaleness is needed | none |
| 8.8 Comparison with `NumberFieldOrder` | Tau Ceti `Orders/Basic.lean`, `Orders/Discriminant.lean` | `toSubalgebra : Subalgebra ℤ K`, `finite`, `spans`; `discr := Algebra.discr ℤ (chooseBasis …)`; `discr = index²·NumberField.discr K` | matches 8.1's identification and 8.8's text | none |
| Consumer paragraph (README l.2017), touched by C01 | CMEPartII 12.1, 12.3 Check, 12.4 at this head | `R = ℤ+3ℤ[i]`: J=3, `D = 9·4 = 36`; 8.8 on `ℤ[3i]`: `|−36| = 36`; consumer cites a gap, not 8.8 | the mathematics matches; the pointer is premature (C01) | C01 |
| Seeded target 8.8 (source locators) | its text | no source line; derivation visible from §8.1 plus cited declarations | no locator to check | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.8 | AbelianVarietiesOverFiniteFields §8.1 (own) | yes | yes: `IsOrder`, `index := Nat.card (𝓞_E ⧸ Λ)`, `𝓞_E ≅ ∏ 𝓞_{F_i}` under `E ≅ ∏ F_i` | earlier unit, no cycle |
| 8.8 (consumer paragraph) | ComplexMultiplicationAndExplicitReciprocityPartII §12.1 | yes, at this head | uses the formula, cited as a gap against GlobalNumberFields | C01 |
| 8.8 (consumer paragraph) | ComplexMultiplicationAndExplicitReciprocityPartII §12.4 | yes, at this head | uses `D_x = J_x² P`, cited as the same gap | C01 |

§8.8 cites no other roadmap in its *Needs:*.

Downstream use: ComplexMultiplicationAndExplicitReciprocityPartII 12.1, `D_x = J_x² ∏ D_Ki`, 5 clauses: `E_x = ∏ K_i` finite étale over `ℚ` → 8.1 conventions; `R_x` a full order → 8.1 `IsOrder`; `O_x = ∏ O_Ki` → 8.1; `J_x = [O_x : R_x]` → 8.1 `index`; `D_x` via the trace form on `E_x` and the formula → 8.8 (image in `ℚ`, every-order milestone).

- Previous review (of another pull request's head) left no finding and no open correction, so there was nothing to check for repair.
- Record: the folder changed by 79 insertions and 0 deletions, all in `README.md`. No heading, layer, item or Lean declaration was removed, retitled or restated. The id 8.8 was unused at the merge base, and the unit is the last of Layer 8, before its Examples, in the `###` form of 8.7. The two list lines sit in "Downstream consumers" and "From Tau Ceti" and carry no gap wording.
- Library declarations opened at the pins (13, all present with the hypotheses used):
  - Tau Ceti `RingTheory/Discriminant/Regular.lean`: `Algebra.regularDiscr_eq_discr`, `Algebra.algebraMap_regularDiscr`, `Algebra.regularDiscr_ne_zero` (with `[CharZero K] [IsSemisimpleRing E]`), `Subring.regularDiscr_eq_relIndex_sq_mul`.
  - Tau Ceti `RingTheory/NormTrace/Pi.lean`: `TauCeti.Algebra.trace_pi` (free and finite factors).
  - Tau Ceti `…/Global/Orders/Discriminant.lean` and `Basic.lean`: `discr`, `discr_eq_discr`, `discr_eq_index_sq_mul`, the `NumberFieldOrder` fields.
  - Mathlib: `Algebra.discr_eq_discr` (`RingTheory/Discriminant.lean`), `Algebra.trace_eq_of_algEquiv` (`RingTheory/Trace/Basic.lean`), `IsArtinianRing.equivPi` (`RingTheory/Artinian/Module.lean`), `NumberField.discr_eq_discr` (`NumberTheory/NumberField/Discriminant/Defs.lean`).
- Duplication audit by object: the discriminant of a non-product order in a finite étale `ℚ`-algebra is stated nowhere else.
  - Mathlib and Tau Ceti: searched for discriminants of products and Pi types; neither has it.
  - Roadmaps: searched those on main and the 361 open heads, ClassicalArithmeticCompletion Layer 7 (orders and §7.49, no discriminant formula) and the archived GlobalNumberFields; none states it.
  - Ownership against open pull requests was checked with the open-heads search.
  - The nested-order formula is the library's, and §8.8 cites it rather than restating it as a target.
- Overlap check: read CurvesOverFiniteFields, QuaternionArithmetic and FaltingsFinitenessAndIsogenyTheorems. The one nearby object is discriminants of quaternion orders, owned by QuaternionArithmetic Layer 1, which is not shared. Discriminants of orders in finite étale `ℚ`-algebras: owner this roadmap §8.8; the number-field case is Tau Ceti `NumberFieldOrder.discr_eq_index_sq_mul`. No open pull request drops an id this README cites, and this one drops none. The open pull requests that share folders with this one conflict only in K3SurfacesAndSymplecticBoundedness, and the description states their order.
- Dependency check on this head: `depcheck: 28 roadmaps, 133 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. A scratch copy of ComplexMultiplicationAndExplicitReciprocityPartII that cites §8.8 in place of its gap gives `142 edges, 0 problem(s)` (141 without the citation), so the consumer citation the paragraph anticipates creates no cycle.
- Automatic checks and elaboration:
  - Every check passed, including the targeted build. The only note, a bare `import Mathlib`, is never a remark.
  - `lake env lean` on `Suggested.lean`: four `declaration uses sorry` warnings (lines 38, 89, 115, 148) and nothing else.
  - `Suggested.lean` is unchanged, and §8.8 adds no declaration (it is not a headline), so no one-tactic probe was run.
  - Of the elaborated types, `colon`, `multiplierRing`, `IsInvertible` and `WeakEquiv` lack `[Algebra ℚ E]`, which their bodies do not use; the theorems carry it.
- Pull request text: title and description read against this folder's diff.
  - The §8.8 row of the units table, the note that the statement lands in this roadmap because GlobalNumberFields is archived, the "Library declarations" note (nested orders cited; the maximal order of a product and the formula for every order kept as targets) and "README files only (10)" all agree with the head.
  - "Token kept … edited by #4811": the open-heads overlap tool confirms that #4811 changes that roadmap.
  - No sentence is contradicted and no change of this folder goes unstated.

Source independence: changed passages only. Compared 3 passages (the §8.8 body with its milestones, its four Checks, the consumer paragraph) with 0 sources, since none is cited, and the nilpotent Check with the Tau Ceti docstring of `RingTheory/Discriminant/Regular.lean`: no wording shared. Arrangement not compared, because no layer was added, removed or reordered. Largest share of the README's locators, by a rough count: the two Marseglia papers, about 11, then `hnr2009`, about 10.

Research link: The headlines are Waterhouse's elliptic trace list (Waterhouse 1969) and the classification of the isomorphism classes in an isogeny class by ideals of orders, through Deligne (1969), Centeleghe–Stix (2015) and Marseglia, the invariants of the LMFDB's `av.fq` pages; §8.8 also serves Tsimerman's CM Galois-orbit bound as used in ComplexMultiplicationAndExplicitReciprocityPartII 12.1. This rests on the README's Summary and References and on that consumer's 12.1.

## Not verifiable

- No source text was re-read. The changed text carries no source locator, and the other 14 seeded targets lie in untouched text that the change does not affect.
- The description's claims about the other nine folders of the pull request were not checked here; each has its own review.

## Source issues

- none

## For the human reviewers

- none
