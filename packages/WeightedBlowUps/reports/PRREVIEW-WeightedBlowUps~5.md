# Review of WeightedBlowUps (pull request #4787 at 03c711f)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 23 lines changed since `2a966d0`, and of the pull request's title and description as they now stand, found no finding. The one small correction of the previous review is repaired: the module docstring of `Suggested.lean` now says what the pinned Tau Ceti has (stacks in groupoids, the fppf quotient stack of an action, relative gerbes) and what is missing (algebraic stacks, coarse moduli spaces, relative inertia, the Deligne–Mumford property), and the README names the two declarations where it uses them; both exist at the pin under the names and with the meaning given. The description agrees with this head. Three format notes remain from earlier rounds, none blocking, and two items go to the human reviewers.

## N01 — Two code spans of 4.8 still run over a line break

In the route of 4.8 the span beginning `⊕` (lines 959–960, with `I_n(V₀)tⁿ` on the second line) and the span beginning `V →` (lines 963–964) are broken across lines. Re-wrap them; no word changes. (Unchanged since the previous review.)

## N02 — In the route of 0.1 the letter `A` changes meaning

After "replace `M` by the finitely generated subgroup `M′ = ⟨N⟩`" (line 135), "By the equivalence, `A` is then generated over `A₀`" (line 137) can only mean `A_{M′}`. Write `A_{M′}` there. (Unchanged.)

## N03 — "A Part II of this roadmap" and "a logarithmic Part of this roadmap" exist nowhere

Lines 1617 and 1621 hand destackification and weighted toroidal blow-ups to parts that are neither on main, nor an open pull request, nor a package. Say that they are outside this roadmap and planned; their inputs are already listed. (Unchanged.)

## Questions for the author

- The docstring now keeps the 2.2 clause on `𝒫(d w) → 𝒫(w)` as one unit, "a relative gerbe with relative inertia `μ_d`", and that is not statable for want of relative inertia. Would the gerbe half alone be statable with `CategoryTheory.Over.actionQuotient` and `StrongTrans.IsRelativeGerbe`? I did not try: it needs the weighted action of `𝔾_m` on punctured affine space as a module object of `Over S` and the `d`-th power map as an equivariant pair, and I did not check that the pin carries those instances.

## Previous findings

- none: the previous report (of `2a966d0`) had no finding. Its other remarks:
- C01 (docstring said the pinned libraries have no quotient stacks or gerbes) — repaired: "the pinned Tau Ceti has stacks in groupoids, the fppf quotient stack of an action (`CategoryTheory.Over.actionQuotient`) and relative gerbes (…`IsRelativeGerbe`), but the pinned libraries have no algebraic stacks, coarse moduli spaces or relative inertia"; 6.1 bullet: "lacks algebraic stacks, smooth morphisms of them and the Deligne–Mumford property". The README cites both names in the Conventions, 2.2 and "From Tau Ceti". No new problem.
- N01 — not repaired (N01 above).
- N02 — not repaired (N02 above).
- N03 — not repaired (N03 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Docstring, stack-level bullet: Tau Ceti has stacks in groupoids, fppf action quotient, relative gerbes; lacks algebraic stacks, coarse moduli, relative inertia | each object searched at the pin | present: `StackInGroupoids`, `Over.actionQuotient`, `StrongTrans.IsRelativeGerbe`; `StackInGroupoids.inertia` is absolute only; no algebraic-stack, coarse-moduli or Deligne–Mumford declaration found | true | none |
| README Conventions / "From Tau Ceti": `CategoryTheory.Over.actionQuotient` is `[X/G]` on the big fppf site of `S` for a monoid object `G` of `Over S` | signature at the pin | `{S : Scheme} (G X : Over S) [MonObj G] [ModObj G X]`, body `ModObj.actionQuotient G X (Scheme.fppfTopology.over S)`; docstring: Stacks 044Q for a group scheme | README's description equals the binders | none |
| README 2.2: relative gerbe `𝒫_S(d w) → 𝒫_S(w)`, now also citing `StrongTrans.IsRelativeGerbe` | `S = Spec k`, `w = (1)`, `d = 2`; the class's fields | `𝒫(2) = Bμ₂ → 𝒫(1) = pt`: locally essentially surjective, isomorphisms lift locally (a gerbe, inertia `μ₂`). Class = `IsLocallyEssSurj` + local lifting of isomorphisms, as AlgebraicModuliForArithmeticGeometry §4.1 defines | true; the library class is the cited notion | none |
| Pull request text | folders changed against the base; consumers sentence and §1.18 of SchemeAndStackFoundations at this head; §§1.26, 1.27 at the head of QuasicoherentSheavesOnPrestacks | two folders, 1953 and 162 inserted lines, 0 deleted; consumers sentence lists 0.3 → 1.3, 2.2, 2.3, 4.5, 6.3 and 1.5, 3.5 → 4.7, 4.8, 6.5; eight names on the §1.18 line; other head: "Effective descent…" and "Twists…" | description agrees with the head | none |

The rows for the statements the change does not touch stand as in the previous review, of `2a966d0`.

- Source locators checked against the text: 0; the diff adds or changes no source locator (the seeded sample does not fall in the changed passages).
- Library declarations opened at the pin: `CategoryTheory.Over.actionQuotient` (TauCeti/AlgebraicGeometry/Stack/ActionQuotient.lean), `CategoryTheory.Pseudofunctor.StrongTrans.IsRelativeGerbe` (TauCeti/CategoryTheory/Sites/Descent/RelativeGerbe.lean), `TauCeti.AlgebraicGeometry.StackInGroupoids` with `Hom`, `Hom.IsFiberwiseEquiv`, `ofSheaf`, `ofScheme`, `yonedaEquiv`, `isFiberedInGroupoids`, `limit`, and `StackInGroupoids.inertia` (TauCeti/AlgebraicGeometry/Stack/).
- Cross-roadmap citations resolved: SchemeAndStackFoundations §1.21 (`actionQuotient`) and §§1.18–1.23 at this head; AlgebraicModuliForArithmeticGeometry §4.1 (`relativeGerbe`) on main; StackPointsAndResidualGerbes §§0.3, 0.4 as cited in 4.8.
- Dependency check: `depcheck: 27 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside this folder and SchemeAndStackFoundations: none.
- Elaboration: `Suggested.lean` gives five `sorry` warnings and nothing else; only its module docstring changed, so the five elaborated types are those of the previous review.
- Automatic checks: all pass at this head; a bare `import Mathlib` is noted and not raised.
- Changed text of SchemeAndStackFoundations since `2a966d0` (3 lines: an *In Tau Ceti:* line in §1.18) read; its eight names exist at the pin; it changes nothing this roadmap takes from that roadmap.
- Downstream use: not redone (incremental re-review; no statement changed).

Overlap check: read WeightedResolutionCharacteristicZero, WeakFactorizationOfBirationalMaps, ToroidalEmbeddings, EquivariantIntersectionTheory and SchemeAndStackFoundations as in the previous review; the change moves no ownership: quotient stacks stay SchemeAndStackFoundations §1.21's and relative gerbes AlgebraicModuliForArithmeticGeometry §4.1's, with the Tau Ceti declarations that realise them named beside the citations. Nothing is owned twice.

Source independence: changed passages only: the 5 changed passages read; they are citations of library declarations and a reworded docstring reason, carry no source locator and no source prose, so none was compared with a source and none is shared; no layer added, removed or reordered, so the arrangement stands as compared earlier (largest share abramovich-temkin-wlodarczyk2024, 32 of about 126 locators: independent).

Research link: Layers 3–6 are the foundations that Abramovich–Temkin–Włodarczyk (2024, §§2–3) and Quek (2022, §§2.2, 4) use for weighted and logarithmic resolution; Layer 7 is Abramovich–Quek (2024, §§2–3); Layer 2 is Abramovich–Hassett (2011, §2). Rests on the README Summary and on the sources read.

## Not verifiable

- The description's sentence on review rounds ("1 independent review round and 2 red-team rounds") describes the board's history, which this review does not read.
- olsson2016, mumford-fogarty-kirwan1994, wlodarczyk2023: uncertified, as in the previous reviews; untouched by the change.
- The proofs of SchemeAndStackFoundations §§1.26 and 1.27 belong to that roadmap's own review.

Automatic checks set aside as false positives: the name resolver's three unresolved names (the geometric-fibre criterion for tame stacks, the equivalence of quasi-coherent modules on a space with those on its stack, and the category of graded quasi-coherent algebras on a stack) are names SchemeAndStackFoundations §§1.23, 1.22 and 1.27 give for its own targets.

## Source issues

- none

## For the human reviewers

- quek-rydh-weighted-blowups (Quek–Rydh, « Weighted blow-ups », 2022) is an unpublished manuscript read from a copy the operator holds; the README (References) cites it only for proof routes it writes out itself.
- This pull request also changes `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, a roadmap on main (162 added lines: §§1.26, 1.27, a consumers sentence, an *In Tau Ceti:* line in §1.18); the acceptance here is of the WeightedBlowUps folder and assumes those sections as stated.
