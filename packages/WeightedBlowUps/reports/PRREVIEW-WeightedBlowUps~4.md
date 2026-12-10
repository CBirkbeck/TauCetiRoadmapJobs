# Review of WeightedBlowUps (pull request #4787 at 2a966d0)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 68 lines changed since `8206d6e`, and of the pull request's title and description, found no finding. The three small corrections of the previous review are repaired: the four Tau Ceti declarations for the Veronese invariance of `Proj` exist at the pin under the names and hypotheses now cited, EquivariantIntersectionTheory §0.1 is no longer given as a source, and the description now states the revision of SchemeAndStackFoundations accurately. There is one small correction (the module docstring of `Suggested.lean` says the pinned libraries have no quotient stacks and no gerbes, and the pinned Tau Ceti has both) and three format notes, none blocking. Two items go to the human reviewers.

## C01 — The module docstring says the pinned libraries have no quotient stacks and no gerbes; the pinned Tau Ceti has both

Under "Not statable at the pins" the docstring gives as the reason for the stack-level headlines of 1.3, 2.2 and 4.5 that "the pinned libraries have no algebraic stacks, quotient stacks `[W/𝔾_m]`, gerbes or coarse moduli spaces", and for the model of 6.1 that "it lacks quotient stacks and the Deligne–Mumford property" (lines 32–43). A reader concludes that nothing of these carriers exists yet. At the pin this head builds against, Tau Ceti has the quotient stack of an action on the big fppf site, `CategoryTheory.Over.actionQuotient` (`TauCeti/AlgebraicGeometry/Stack/ActionQuotient.lean`), with its functoriality in the group and the space (`TauCeti/CategoryTheory/Sites/Descent/Action/Quotient/Map.lean`), gerbes and relative gerbes on a site (`IsGerbe`, `StrongTrans.IsRelativeGerbe`, `TauCeti/CategoryTheory/Sites/Descent/IsGerbe.lean` and `RelativeGerbe.lean`) and the inertia of a stack in groupoids (`TauCeti/AlgebraicGeometry/Stack/Inertia.lean`). I found no algebraic stack (the atlas condition), no coarse moduli space and no Deligne–Mumford property there, so the headlines that need those remain not statable; only the stated reason is out of date.

The smallest change: let the two sentences name what is missing, for instance "the pinned libraries have stacks in groupoids, quotient stacks of actions and (relative) gerbes, but no algebraic stacks, coarse moduli spaces or Deligne–Mumford property". The README would do well to name the Tau Ceti declarations beside SchemeAndStackFoundations §1.21 (`actionQuotient`) and AlgebraicModuliForArithmeticGeometry §4.1 (the relative gerbe of 2.2), as it now does for the Veronese isomorphisms.

## N01 — Two code spans of 4.8 still run over a line break

Three of the five spans are now on one line. In the route of 4.8 the spans beginning `⊕` (lines 957–958, with `I_n(V₀)tⁿ` on the second line) and `V →` (lines 961–962) are still broken. Re-wrap them; no word changes.

## N02 — In the route of 0.1 the letter `A` changes meaning

After "replace `M` by the finitely generated subgroup `M′ = ⟨N⟩`" (line 134), "By the equivalence, `A` is then generated over `A₀`" (line 136) can only mean `A_{M′}`. Write `A_{M′}` there. (Unchanged since the previous two reviews.)

## N03 — "A Part II of this roadmap" and "a logarithmic Part of this roadmap" exist nowhere

Lines 1615 and 1619 hand destackification and weighted toroidal blow-ups to parts that are neither on main, nor an open pull request, nor a package. Say that they are outside this roadmap and planned; their inputs are already listed. (Unchanged.)

## Questions for the author

- With `CategoryTheory.Over.actionQuotient`, its `map` and `StrongTrans.IsRelativeGerbe` at the pin, is the clause of 2.2 that `𝒫_S(d w) → 𝒫_S(w)` is a relative gerbe statable in `Suggested.lean` (without the inertia clause, which needs more)? I did not try: it needs the weighted action of `𝔾_m` on punctured affine space as a module object of `Over S` and the `d`-th power map as an equivariant pair, and I did not check that the pinned punctured affine space and multiplicative group carry these instances.

## Previous findings

- none: the previous report (of `8206d6e`) had no finding. Its other remarks:
- C01 (description silent on SchemeAndStackFoundations) — repaired: the description now has "The pull request also revises SchemeAndStackFoundations, a roadmap on main, in its README only and by insertions alone", with §§1.26, 1.27, the consumers sentence and 4.8.
- C02 (Veronese invariance in Tau Ceti not cited) — repaired: 1.3, 2.2, 4.5 and "From Tau Ceti" name `AlgebraicGeometry.Proj.veroneseIso`, `veroneseIso_hom_toSpecCoeff`, `CategoryTheory.CommMon.relativeProjVeroneseIso`, `relativeProjVeroneseIso_hom_relativeProjToBase`.
- C03 (EquivariantIntersectionTheory §0.1 for unit degrees) — repaired: Dependencies of Layer 0 cites "EquivariantIntersectionTheory §1.4" only; the scope and the contract cite "§§0.3, 1.1, 1.4"; the scope lists the unit degrees under Tau Ceti.
- N01 — partly repaired: three spans re-wrapped, two remain (N01 above).
- N02 — not repaired (N02 above).
- N03 — not repaired (N03 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 2.2 Veronese route, now citing `Proj.veroneseIso` (`exists_iso_weightedProj_smul`) | `w = (1,2)`, `d = 2`; type of the library iso | grading by `(2,4)`: odd degrees `0`, degree `2k` = `w`-degree `k`; both `Proj` are `ℙ¹`. Library source is `Proj (veroneseGrading 𝒜 d)`, on the subalgebra `veronese 𝒜 d` | true; headline not closed by the library iso (regrading still needed) | none |
| 4.5 Veronese route, affine and global (`exists_proj_coeffSubalgebra_iso_proj_reesAlgebra`) | `I_n = (x^{⌈n/2⌉})` on `𝔸¹`, `d = 2`; hypotheses of `relativeProjVeroneseIso` | `I_{2r} = (x^r) = I_2^r`; `Proj A[I_2 t] = Bl_{(x)}𝔸¹ = 𝔸¹`. Library asks `[NeZero d]`, quasi-coherent pieces: ideals are | true; README's "`d ≠ 0`, quasi-coherent homogeneous pieces" equals the library's binders | none |
| 1.3 last item (coarse space of the Veronese algebra) | `R = k[x]`, `deg x = 1`, `d = 2` | `R^{(2)} = k[x²]`: `𝒫roj = Bμ₁ = pt`, coarse space `pt`; `Proj k[x] = pt` | true | none |
| 0.5 / scope: unit degrees from Tau Ceti for any additive group | `k[x^{±1}]`, `deg x = d`; group algebra graded through `f` | subgroup `dℤ`, index `d`; `TauCeti.homogeneousUnitDegrees_gradeBy` gives `f.range` for `[AddGroup ι]` | true; §0.1 of EquivariantIntersectionTheory (`ℤ` only) no longer cited | none |
| Docstring "not statable" reasons | pinned Tau Ceti searched by object | `Over.actionQuotient`, `IsGerbe`, `StrongTrans.IsRelativeGerbe`, `inertia` present; algebraic stacks, coarse moduli, Deligne–Mumford absent | conclusion stands, reason inaccurate | C01 |
| Pull request text | folders changed against the base; SchemeAndStackFoundations at the other open head | two folders: 1944 and 159 inserted lines, 0 deleted; that head has §§1.26, 1.27 with other subjects, as the description says | description agrees with the head | none |

The rows for the statements the change does not touch stand as in the previous review, of `8206d6e`.

- Source locators checked against the text: 1 (Abramovich–Quek, Remark 3.11, abramovich-quek2024 line 1197, beside the changed route of 4.5); the diff adds no source locator.
- Library declarations opened at the pin: `AlgebraicGeometry.Proj.veroneseIso`, `AlgebraicGeometry.Proj.veroneseIso_hom_toSpecCoeff` (TauCeti/AlgebraicGeometry/ProjectiveSpectrum/Veronese.lean), `CategoryTheory.CommMon.relativeProjVeroneseIso`, `relativeProjVeroneseIso_hom_relativeProjToBase` (TauCeti/AlgebraicGeometry/RelativeProj/Veronese.lean), `TauCeti.homogeneousUnitDegrees_gradeBy`, `veroneseGrading`, `CategoryTheory.Over.actionQuotient`, `StrongTrans.IsRelativeGerbe`; the pins are those of `8206d6e`.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§1.26, 1.27 and its consumers sentence (now with 4.8) at this head; EquivariantIntersectionTheory §§0.3, 1.1, 1.4 remain cited and §0.1 is cited nowhere; the other open head of SchemeAndStackFoundations read for its §§1.26, 1.27.
- Dependency check: `depcheck: 29 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside this folder and SchemeAndStackFoundations: none.
- Elaboration: `Suggested.lean` (unchanged) gives five `sorry` warnings and nothing else; the five elaborated types are those of the previous review.
- Automatic checks: all pass at this head; a bare `import Mathlib` is noted and not raised.
- Changed text of SchemeAndStackFoundations since `8206d6e` (20 lines: Tau Ceti names for stacks in groupoids in §1.27, 4.8 added to the consumers sentence) read; it changes nothing this roadmap takes from §§1.26, 1.27.

Overlap check: read WeightedResolutionCharacteristicZero, WeakFactorizationOfBirationalMaps, ToroidalEmbeddings, EquivariantIntersectionTheory and SchemeAndStackFoundations as in the previous review; the change moves no ownership: the Veronese invariance of `Proj` and the degrees of homogeneous units are Tau Ceti's (cited), coarse spaces of finite locally free quotients and graded algebras on stacks are SchemeAndStackFoundations §§1.26, 1.27 (cited). Nothing is owned twice.

Source independence: changed passages only: the 9 changed passages read, and the one with a source locator beside it (the route of 4.5) compared with 1 source (abramovich-quek2024, Remark 3.11), none shared; the additions are citations of library declarations and re-wrapped lines and carry no source prose; no layer added, removed or reordered, so the arrangement stands as compared in the previous review (largest share abramovich-temkin-wlodarczyk2024, 32 of about 126 locators: independent).

Research link: Layers 3–6 are the foundations that Abramovich–Temkin–Włodarczyk (2024, §§2–3) and Quek (2022, §§2.2, 4) use for weighted and logarithmic resolution; Layer 7 is Abramovich–Quek (2024, §§2–3); Layer 2 is Abramovich–Hassett (2011, §2). Rests on the README Summary and on the sources read.

## Not verifiable

- The description's sentence on review rounds ("1 independent review round and 2 red-team rounds") describes the board's history, which this review does not read.
- olsson2016, mumford-fogarty-kirwan1994, wlodarczyk2023: uncertified, as in the previous review; untouched by the change.
- The proofs of SchemeAndStackFoundations §§1.26 and 1.27 belong to that roadmap's own review.

Automatic checks set aside as false positives: the name resolver's three unresolved names (the geometric-fibre criterion for tame stacks, the equivalence of quasi-coherent modules on a space with those on its stack, and the category of graded quasi-coherent algebras on a stack) are names SchemeAndStackFoundations §§1.23, 1.22 and 1.27 give for its own targets.

## Source issues

- none

## For the human reviewers

- quek-rydh-weighted-blowups (Quek–Rydh, « Weighted blow-ups », 2022) is an unpublished manuscript read from a copy the operator holds; the README (References) cites it only for proof routes it writes out itself.
- This pull request also changes `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, a roadmap on main (159 added lines, §§1.26 and 1.27); the acceptance here is of the WeightedBlowUps folder and assumes those two sections as stated.
