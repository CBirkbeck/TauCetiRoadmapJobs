# Review of CoalgebraFiltrationsAndChevalley (pull request #6418 at 94765a5)

**Verdict:** accepted

**Summary.** Accepted: the 34 changed lines repair all four small corrections and the format note of the previous review, and introduce no mathematical error. Section 1.0 now asks for the translation equivalence only for invertible group-likes, uses the Mathlib declarations for the unit of a group-like and for `Sx = −x`, and leaves the primitive Lie algebra to §4.1; every library name it adds exists at the pin. There are no findings; one small correction (the two parts of EGNO Exercise 5.5.7 are exchanged in the new docstrings) and one format note, neither blocking. One point is left for the human reviewers, as before.

## C01 — The new docstrings exchange parts (i) and (ii) of EGNO Exercise 5.5.7

In `Suggested.lean`, the docstring of `skewPrimitive_antipode` (line 81) cites "EGNO Exercise 5.5.7(ii)" and that of `skewPrimitive_translate` (line 91) cites "EGNO Exercise 5.5.7(i)", so a reader who opens the book at the part named finds the other statement. In the exercise, part (i) is `ε(x) = 0` and `S(x) = −g⁻¹xh⁻¹`, and part (ii) is that `axb` is `(agb, ahb)`-skew primitive for group-likes `a, b` (EGNO line 5227 and line 5228). Exchanging the two labels makes both locators right; the README cites the exercise without parts and is correct.

## N01 — `skewPrimitive_translate` asks for units where 1.0 now asks for all group-likes

The README now separates the membership statement ("For grouplike a,b prove axb is (agb,ahb)-skew primitive", line 55) from the equivalence for invertible group-likes; the Lean statement of the membership still takes `a b : Hˣ`. It is true as written and only narrower; `a b : H` with `IsGroupLikeElem k a`, `IsGroupLikeElem k b` would match the sentence it stands for.

## Previous findings

The previous report (of `79fab78`) had no finding. Its small corrections and format note:

- C01 — repaired: "For invertible grouplikes a,b (in particular, all grouplikes in a Hopf algebra), construct the induced linear equivalence"; membership stays for all group-likes.
- C02 — repaired: "use … `Bialgebra.IsPrimitiveElem.commutator` for the native commutator lemma; the primitive Lie algebra itself remains the target of §4.1".
- C03 — repaired: "For a Hopf algebra use Mathlib's `GroupLike.toUnits` for the unit associated with each grouplike"; the four names are on the *Needs:* line.
- C04 — repaired: the docstring of `skewPrimitive_translate` says it "fixes the intended index order `(agb, ahb)`" and that the equivalence is asked for separately.
- N01 — repaired: the three theorems have docstrings and the section comment no longer narrates; the repair exchanged the two part labels (C01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.0: translation equivalence for invertible group-likes `a,b` | monoid algebra of `{1,e}`, `e²=e`; unit `a` in a bialgebra | `a=e`: `e(1−e)=0`, now excluded; `Δ(a⁻¹)=Δ(a)⁻¹=a⁻¹⊗a⁻¹`, so `y ↦ a⁻¹yb⁻¹` maps `(agb,ahb)` back to `(g,h)` | true | none |
| 1.0: membership of `axb` for all group-likes, `skewPrimitive_translate` | `k[S₃]`, `a=(12)`, `b=(123)`, `g=(13)`; `ε` | `agb=e`, `bga=(132)`; `ε(axb)=ε(a)·0·ε(b)=0` | true; order pinned | N01 |
| 1.0: `Sx = −g⁻¹xh⁻¹`, `skewPrimitive_antipode` | Taft `Δx=1⊗x+x⊗g`; `g=h=1` | `x + S(x)g = 0`, `Sx=−xg⁻¹`; `−x`, equal to `Bialgebra.IsPrimitiveElem.antipode_eq_neg` | true | docstring part label, C01 |
| 1.0: `g = h = 1` uses the commutator lemma, Lie algebra left to §4.1 | Mathlib `Bialgebra/Primitive.lean` | lemma `IsPrimitiveElem.commutator` proves `ab−ba` primitive; the Lie subalgebra is a listed TODO | as the README now says | none |
| `skewPrimitive_difference` (docstring added) | general; `g=h`; counit | `g⊗(g−h)+(g−h)⊗h = g⊗g−h⊗h`; `0`; `ε(g)g=g` with `g` a unit gives `ε(g)=1`, so `ε(g−h)=0` | true | none |

The rows for the untouched statements stand as in the previous review, of `79fab78`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.0 (changed) | no other roadmap (its own §0.2, §4.1, Mathlib) | n/a | n/a | library names only |

Dependency check output: `depcheck: 40 roadmaps, 132 edges, 0 problem(s)`.

Overlap check: read DiagonalNicholsAlgebrasAndPointedGeneration, ReducedYetterDrinfeldPrimeRibbonCategories, ArithmeticNicholsRigidity (open) and NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, GenericQuantumGroupTensorCategories (main) as in the previous review; the change adds no object, so nothing shared beyond what the earlier reviews record.

Source independence: changed passages only: 5 passages (the three changed README sentences of 1.0, its *Needs:* line, the three new docstrings with the section comment) compared with 1 source (EGNO Definition 1.9.10, Exercise 5.5.7), none shared beyond the formulas; largest share EGNO, 15 of 19 source citations (as before); contents not compared again (no layer added, removed or reordered).

Research link: Layers 1–3 are the framework of the Andruskiewitsch–Schneider classification of pointed Hopf algebras (2002: diagram, bosonization, Nichols algebra, generation conjecture, EGNO Conjecture 5.11.7); Layer 4 is the Cartier–Gabriel–Kostant theorem. Rests on the README's references and on EGNO §§5.11, 8.25 and the Andruskiewitsch–Schneider text as read in the earlier reviews.

Scope: mainstream mathematics — Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205, 2015 (read from the book's title and copyright pages) carries every headline; Andruskiewitsch–Schneider, New Directions in Hopf Algebras, Cambridge University Press 2002 (arXiv journal reference); Montgomery, CBMS 82, 1993 (from EGNO's bibliography only).

Scope tests (made in full, no earlier report has the line). Field: algebra (coalgebras, Hopf algebras, tensor categories). Published mathematics: the headlines are EGNO Propositions 1.13.8 and 4.12.6, Theorems 4.12.1 and 5.10.2, Corollary 5.10.4. Personal mathematics: the cited authors are Etingof, Gelaki, Nikshych, Ostrik, Montgomery, Andruskiewitsch, Schneider; none matches the pull request's author, and the roadmap cites no manuscript or repository. Importance and fit: the classification of pointed Hopf algebras by the lifting method; the lowest rung stands on `Coalgebra.IsSkewPrimitiveElem` and `GroupLike.toUnits` of Mathlib and `TauCeti.Subcoalgebra`, all at the pins.

- Source locators checked against the text: EGNO Definition 1.9.10 (EGNO line 1126) and Exercise 5.5.7 with its two parts (EGNO lines 5225–5229); the README's source line is right, the docstrings' part labels are exchanged (C01). Of the seeded sections only 1.0 has changed lines.
- Library declarations opened at the pin: `GroupLike.toUnits`, `IsGroupLikeElem.isUnit`, `IsGroupLikeElem.antipode_mul_cancel`, `IsGroupLikeElem.mul_antipode_cancel` (`Mathlib/RingTheory/HopfAlgebra/GroupLike.lean`); `Bialgebra.IsPrimitiveElem.antipode_eq_neg` (`Mathlib/RingTheory/HopfAlgebra/Primitive.lean`); `Bialgebra.IsPrimitiveElem.commutator` and the Lie-subalgebra TODO (`Mathlib/RingTheory/Bialgebra/Primitive.lean`). All six names added to the README exist as written.
- Cross-roadmap citations in the changed passages: none.
- Automatic checks: all passed, the targeted build included; dependency check clean; the pull request changes nothing outside its own roadmap folders.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (7 theorems). The diff changes no signature, only docstrings and a comment, so the elaborated types are those of the previous review.
- Pull request text: the paragraph on this roadmap (§1.0, three admitted signatures on the Mathlib predicate, the enveloping-primitive names) holds at this head; the change removes or renumbers nothing and adds no supplier, so nothing is left unstated.

## Not verifiable

- Montgomery, *Hopf Algebras and Their Actions on Rings*, Theorems 5.3.1 and 5.4.1: the book was not read and its publisher's page refused the request; EGNO attributes Proposition 1.13.8 and Corollary 1.13.6 to these numbers and lists the book as CBMS Regional Conference Series 82 (1993).
- The published pagination of Andruskiewitsch–Schneider: the README cites it by definition and proposition number only.
- The description's computational controls over `F₁₃` and the Taft module: no file of the pull request contains them, so the counts were not reproduced.

## Source issues

- **Gap** in EGNO at Proposition 4.12.6, p. 81: the source says the Loewy bound holds for all objects of a tensor category with the Chevalley property; it should be for nonzero objects, since for two zero objects it reads 0 ≤ −1; affects nothing.
- **Misprint** in EGNO at Theorem 8.25.3, p. 257: the source says the projection `p` is defined by a formula whose left side is written with `π`; it should be `p(a) = a₁S(π(a₂))`, as in the proof of Proposition 8.25.5; affects nothing.

## For the human reviewers

- Source checking: the description says its book locators "come from retained source records, not a newly reread book" and claims no human mathematical approval. The EGNO locators of 1.0 were read and are correct in the README; EGNO was read in the authors' final version on an author's page.
