# Review of CoalgebraFiltrationsAndChevalley (pull request #6418 at 79fab78)

**Verdict:** accepted

**Summary.** Accepted: the new section 1.0 (skew-primitive calculus and antipodes) and its three Lean statements are mathematically correct as computed on the Taft algebra, on `k[S₃]` and on the trivial elements `g−h`, both EGNO locators are right, and the corrected namespace of the enveloping-primitive theorem is the one the pinned Tau Ceti declares. There are no findings; four small corrections (an unstated invertibility hypothesis, two references to what the library already has or lacks, one statement that follows in three lines of `simp`) and one format note, none blocking. One point is left for the human reviewers, as before.

## C01 — The translation equivalence of 1.0 needs `a` and `b` invertible, which a bialgebra does not give

In 1.0 (line 55) the sentence beginning "For grouplike a,b prove axb is (agb,ahb)-skew primitive and construct the induced linear equivalence" follows a sentence that opens "For a bialgebra", and it names `a⁻¹`, `b⁻¹` without saying that they exist. In a bialgebra a group-like need not be a unit, and then the map is not injective: in the monoid algebra of `M = {1, e}`, `e² = e`, take `a = e`, `b = 1`, `g = 1`, `h = e`; the nonzero `(1,e)`-skew primitive `1 − e` goes to `e − e = 0`. The first half (that `axb` is `(agb,ahb)`-skew primitive) holds for all group-likes. The Lean statement `skewPrimitive_translate` already takes `a b : Hˣ`. Writing "for invertible group-likes a,b (all group-likes, in a Hopf algebra)" before "construct the induced linear equivalence" makes the sentence say what the Lean says.

## C02 — "the existing native commutator Lie algebra" of primitives does not exist at the pins

In 1.0 (line 65), "recover primitives, Sx = −x, and the existing native commutator Lie algebra" points a reader at a library object that is not there. Mathlib has the lemma `Bialgebra.IsPrimitiveElem.commutator` (`Mathlib/RingTheory/Bialgebra/Primitive.lean`), and the same file lists the Lie subalgebra of primitives as a TODO; Tau Ceti has no such subalgebra either, and this roadmap's own 4.1 asks to "give Prim(H) its commutator Lie algebra" while the module docstring of `Suggested.lean` says the primitive Lie-subalgebra carrier is not constructed. "the native commutator lemma `Bialgebra.IsPrimitiveElem.commutator` (the Lie algebra itself is the target of §4.1)" would be accurate. `Bialgebra.IsPrimitiveElem.antipode_eq_neg` is the pinned `Sx = −x` and could be named in the same place.

## C03 — The unit attached to a group-like of a Hopf algebra is already in Mathlib

In 1.0 (line 60), "For a Hopf algebra construct the unit associated with each grouplike, using Sg = g⁻¹" asks for what the pin has: `GroupLike.toUnits`, `IsGroupLikeElem.isUnit`, `IsGroupLikeElem.antipode_mul_cancel` and `IsGroupLikeElem.mul_antipode_cancel` in `Mathlib/RingTheory/HopfAlgebra/GroupLike.lean`. "Use Mathlib's `GroupLike.toUnits`" in place of "construct", with these names on the *Needs:* line instead of the bare "Hopf antipode, units", removes the duplicate. The three Lean statements could then take `IsGroupLikeElem k (g : H)` in place of the hand-written equation `comul g = g ⊗ g`; that is an offer, the present form is correct.

## C04 — `skewPrimitive_translate` follows from the definitions in three lines of `simp`

Of the three new statements, `skewPrimitive_translate` closes by `constructor` and two `simp` calls (with `hx.counit_eq_zero`, and with `hx.comul_eq_tmul_add_tmul`, the two group-like equations, `mul_add`, `add_mul`), so as an acceptance test it asks an implementer for nothing. `skewPrimitive_difference` does not close that way (the same attempt stops at `ε(g) − ε(h) = 0`, which needs that a group-like unit has counit 1), and neither does `skewPrimitive_antipode`. If `skewPrimitive_translate` is kept as a check that the index order `(agb, ahb)` is the intended one, say so in its docstring; the statement with content is the linear equivalence of `skewPrimitive k g h` with `skewPrimitive k (a*g*b) (a*h*b)` that 1.0 asks for.

## N01 — The three new theorems have no docstrings, and their section comment narrates

`skewPrimitive_antipode`, `skewPrimitive_translate` and `skewPrimitive_difference` carry no docstring (the other declarations do, with the README section and the EGNO locator). The comment above them says "The three new signatures … in addition to the original filtration/Chevalley goals", which describes the history of the file; "README 1.0; EGNO Exercise 5.5.7(i)" and "(ii)" on the theorems, and a comment without "new" and "original", would match the remainder of the file. The comment is headed "README 1.0" and not "Layer 1", unlike the README's layer title.

## Previous findings

The previous report (of `949015e`) had no finding, no small correction and no format note open; its N01 of the round before was repaired there and stays repaired (the word "prototype" does not occur in the folder).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.0 and `skewPrimitive_antipode`: `Sx = −g⁻¹xh⁻¹` | Taft, `Δx = 1⊗x + x⊗g`; `x = g−h`; `g = h = 1` | `S(1)x + S(x)g = x − xg⁻¹g = 0 = ε(x)`; `g⁻¹−h⁻¹` both sides; `−x`, Mathlib `antipode_eq_neg` | true; `−g⁻¹x = −q⁻¹xg⁻¹` differs for `q ≠ 1`, so the order is pinned | none |
| 1.0: `Sx` is `(h⁻¹,g⁻¹)`-skew primitive | general; Taft | `Δ(Sx) = (S⊗S)Δᵒᵖx = h⁻¹⊗Sx + Sx⊗g⁻¹`; `Δ(−xg⁻¹) = g⁻¹⊗(−xg⁻¹) + (−xg⁻¹)⊗1`, indices `(g⁻¹,1)` | true | none |
| 1.0 and `skewPrimitive_translate` | Sweedler `a = g`, `b = 1`; `k[S₃]`, `a = (12)`, `b = (123)`, `g = (13)`; monoid `{1,e}` | `Δ(gx) = g⊗gx + gx⊗1`, indices `(g,1)`; `agb = e`, `bga = (132)`; `e(1−e) = 0` | membership true for all group-likes; equivalence needs units | C01 |
| 1.0 and `skewPrimitive_difference` | general; `g = h` | `g⊗(g−h) + (g−h)⊗h = g⊗g − h⊗h`; `ε(g−h) = 1 − 1 = 0`; `0` | true; unit hypothesis gives `ε(g) = 1` | none |
| 1.0: counit-zero clause is a consequence | Mathlib `Coalgebra.isSkewPrimitiveElem_iff_comul_eq_tmul_add_tmul` | hypotheses `ε g = 1`, `ε h = 1`; conclusion the displayed equation `g ⊗ a + a ⊗ h` | as the README says; handedness equals the Conventions | none |
| Check of 1.0 (Taft indices) | EGNO Example 5.5.6 | source has `Δx = x⊗g + 1⊗x`; `= 1⊗x + x⊗g`, indices `(1,g)`, `Sx = −xg⁻¹` | true | none |
| 4.1 *Needs:* (namespace changed) | pinned Tau Ceti, `Algebra/Lie/UniversalEnveloping/Primitive.lean` | theorem is `_root_.UniversalEnvelopingAlgebra.isPrimitiveElem_iff_mem_range_ι`; `primitiveEquiv` is in `TauCeti.UniversalEnvelopingAlgebra` | both names as now written | none |

The rows for the untouched statements stand as in the previous review, of `949015e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.0 | no other roadmap (its own §0.2, Mathlib) | n/a | n/a | |
| 1.1 (*Needs:* line changed: adds §1.0) | NonsymmetricTannakaReconstruction §5.3 | yes, on main, "5.3 Invertible objects and group-like elements" | yes: one-dimensional comodules correspond to `GroupLike k H` | citation itself unchanged |
| 4.1 (*Needs:* line changed) | no other roadmap | n/a | n/a | library names only |

Dependency check output: `depcheck: 40 roadmaps, 146 edges, 0 problem(s)`.

Overlap check: read DiagonalNicholsAlgebrasAndPointedGeneration, ReducedYetterDrinfeldPrimeRibbonCategories, ArithmeticNicholsRigidity (open) and NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, GenericQuantumGroupTensorCategories (main) for the skew-primitive calculus of 1.0: none states the antipode formula, the translation or the trivial element `g−h`; nothing shared beyond what the earlier reviews record. No other open pull request changes this roadmap and none drops an id it cites. No declaration of another roadmap has the names `skewPrimitive_antipode`, `skewPrimitive_translate`, `skewPrimitive_difference`.

Source independence: changed passages only: 5 passages (the two paragraphs, the Checks and the source line of 1.0, the Lean section comment) compared with 1 source (EGNO Definition 1.9.10, Remark 1.9.11, Example 5.5.6, Exercise 5.5.7), none shared beyond the formulas; largest share EGNO, 15 of 19 source citations; contents not compared again (a section was added inside Layer 1, no layer added, removed or reordered; EGNO has the two cited items in chapters 1 and 5).

Research link: Layers 1–3 are the framework of the Andruskiewitsch–Schneider classification of pointed Hopf algebras (2002: diagram, bosonization, Nichols algebra, generation conjecture, EGNO Conjecture 5.11.7); Layer 4 is the Cartier–Gabriel–Kostant theorem. Rests on the README's references and on EGNO §§5.11, 8.25 and the Andruskiewitsch–Schneider text as read in the earlier reviews.

- Source locators checked against the text: 2 new, both correct (EGNO Definition 1.9.10: `Δx = g⊗x + x⊗h` for group-likes `g,h`, EGNO line 1126; Exercise 5.5.7: `ε(x) = 0`, `S(x) = −g⁻¹xh⁻¹`, and `axb` is `(agb,ahb)`-skew primitive, in a Hopf algebra, EGNO line 5225), plus Example 5.5.6 for the Check (EGNO line 5215). Of the seeded sections only 1.0, 1.1 and 4.1 have changed lines; the locators of 1.1 and 4.1 are untouched.
- Library declarations opened at the pins: `Coalgebra.IsSkewPrimitiveElem`, `Coalgebra.skewPrimitive`, `Coalgebra.isSkewPrimitiveElem_iff_comul_eq_tmul_add_tmul` (`Mathlib/RingTheory/Coalgebra/Primitive.lean`, whose TODO lists `g − h` as not yet proved); `Bialgebra.IsPrimitiveElem.commutator` and the Lie-subalgebra TODO (`Mathlib/RingTheory/Bialgebra/Primitive.lean`); `Bialgebra.IsPrimitiveElem.antipode_eq_neg`; `GroupLike.toUnits`, `IsGroupLikeElem.isUnit` (`Mathlib/RingTheory/HopfAlgebra/GroupLike.lean`); `UniversalEnvelopingAlgebra.isPrimitiveElem_iff_mem_range_ι`, `TauCeti.UniversalEnvelopingAlgebra.primitiveEquiv`; `Coalgebra.IsSkewPrimitiveElem.one_tmul` (Tau Ceti base change).
- Cross-roadmap citations resolved: 1 (NonsymmetricTannakaReconstruction §5.3, on main).
- Automatic checks: all passed, the targeted build included; dependency check clean; against the base the pull request changes nothing outside its own roadmap folders.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (7 theorems, 2 definitions with real bodies). `#check @name` on the three new theorems: each keeps `[Field k] [Ring H]` and its `HopfAlgebra` or `Bialgebra` instance and every hypothesis; they use no section variable. One-tactic probe on a scratch copy: `skewPrimitive_translate` closes (C04), the other two do not.
- Pull request text: the paragraph on this roadmap describes §1.0, the three admitted signatures on the Mathlib predicate, and the corrected `UniversalEnvelopingAlgebra.isPrimitiveElem_iff_mem_range_ι` with `TauCeti.UniversalEnvelopingAlgebra.primitiveEquiv` retained; all three hold at this head. Nothing contradicted, nothing unstated.

## Not verifiable

- Montgomery, *Hopf Algebras and Their Actions on Rings*, Theorems 5.3.1 and 5.4.1: the book was not read; EGNO attributes Proposition 1.13.8 and Corollary 1.13.6 to exactly these numbers.
- The published pagination of Andruskiewitsch–Schneider: the arXiv version was read in an earlier review; the README cites it by definition and proposition number only.
- The description's computational controls ("36 S₃ group-algebra antipode cases and 1296 translations, with 720 wrong-order witnesses" over `F₁₃`, and a Taft module): no file of the pull request contains them, so the counts were not reproduced; the identities they test were computed by hand above.

## Source issues

- **Gap** in EGNO at Proposition 4.12.6, p. 81: the source says the Loewy bound holds for all objects of a tensor category with the Chevalley property; it should be for nonzero objects, since for two zero objects it reads 0 ≤ −1; affects nothing.
- **Misprint** in EGNO at Theorem 8.25.3, p. 257: the source says the projection `p` is defined by a formula whose left side is written with `π`; it should be `p(a) = a₁S(π(a₂))`, as in the proof of Proposition 8.25.5; affects nothing.

## For the human reviewers

- Source checking: the description says its book locators "come from retained source records, not a newly reread book" and claims no human mathematical approval. The two new EGNO locators of 1.0 were read and are correct; EGNO was read in the authors' final version on an author's page.
