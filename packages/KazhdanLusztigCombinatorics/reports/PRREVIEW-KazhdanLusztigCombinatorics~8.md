# Review of KazhdanLusztigCombinatorics (pull request #4814 at b48fb57)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one changed sentence of 1.2 now names `CoxeterSystem.heckeRightMatrix_eq_toMatrix_heckeRightMul` as the supplier of the rescaling between the finite-W right matrices and the normalized right operators; the declaration exists at the pinned Tau Ceti in the file the README names and states exactly that, under hypotheses the passage meets. No small correction and no format note; the book carrying most of the locators still could not be read, which is left to the human reviewers.

## Previous findings

The previous report had no finding (R) and no small correction; its one format note is accounted for here.

- N01 — repaired: the `*Needs:*` line of 1.2 reads "`CoxeterSystem.heckeRightMatrix_eq_toMatrix_heckeRightMul` supplies that its matrices are v times the normalized right operators at c=v−v⁻¹; homogeneity of the braid relation gives the operator form."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2: the named declaration supplies "matrices are v times the normalized right operators at c=v−v⁻¹" | pinned statement at `q := v`; ascent and descent columns | pinned: `heckeRightMatrix cs q i = toMatrix (q • heckeRightMul (q − q⁻¹) i)`; entries `v·1 = v` off-diagonal, `v·(v−v⁻¹) = v²−1` on a descent diagonal | README sentence is the pinned theorem at `q = v` | none |
| 1.2: hypotheses of the named declaration against the passage | `q : Rˣ`, `[Fintype W]`, `[DecidableEq W]`; `R = ℤ[v,v⁻¹]` | `v` is a unit of `ℤ[v,v⁻¹]` (inverse `v⁻¹`); README restricts this step to "For finite W" and treats arbitrary W separately | hypotheses met | none |
| 1.2: homogeneity gives the operator form (depends on the changed sentence) | braid words for `m = 2`, `m = 3` | both words have length `m`, each side carries `v^m`; `toMatrix` is injective and `v^m` a unit, so it cancels | true | none |

The rows of the untouched statements stand as in the previous review, of `9531ed5`.

- Source locators checked against the text: 0 in the changed passage (it adds none; the Björner–Brenti locators beside it could not be read).
- Library declarations opened at the pin: `heckeRightMatrix_eq_toMatrix_heckeRightMul` and `prod_map_heckeRightMatrix_braidWord`, both in `TauCeti/GroupTheory/Coxeter/Hecke/Matrix.lean`, namespace `CoxeterSystem`; the first is in the section with `[Fintype W] (q : Rˣ)`.
- Cross-roadmap citations resolved: none in the changed passage; the two suppliers (RootSystems §§1.1–1.2, SpringerResolutionAndCharacteristicCycles §11.3, both on main) are unchanged.
- Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: six `sorry` warnings, nothing else. The file is unchanged since `e6a7b8d`, so the one-tactic probe and the comparison of elaborated types stand.
- Pull request text: read against this head. It names this head, says the revision is README-only and names the declaration added to the `*Needs:*` line of 1.2, and says `Suggested.lean` and the metadata are unchanged; all three agree with the diff. Nothing is contradicted or left out. No file changed outside the folder.
- Overlap check: read RootSystems, SpringerResolutionAndCharacteristicCycles, EulerianPosetsAndCdIndex; positive roots and sign criterion: owner RootSystems §§1.1–1.2, cited; finite-Weyl Hecke algebra and Kazhdan–Lusztig basis: owner SpringerResolutionAndCharacteristicCycles §11.3, cited, comparison owned here; nothing else shared, and the change touches no ownership.

Source independence: changed passages only; 0 passages compared with sources (the changed sentence names a pinned declaration and carries no locator; the one source held, D93, is not cited in it); largest share Björner–Brenti 2005, 19 of 23 locators; its text and table of contents could not be read, so contents were not compared; the diff adds, removes and reorders no layer.

Research link: Layer 2 is Deodhar 1985 and Dyer 1993 (Corollary 3.4, read); Layer 3 is the lattice-path formula of Brenti 1998, as the README's references give them. SpringerResolutionAndCharacteristicCycles §11.3 on main uses `P_(x,y)(1)` as Verma multiplicities (its README).

## Not verifiable

- Every locator into Björner–Brenti, *Combinatorics of Coxeter Groups*, including Theorem 5.1.1 and Proposition 5.1.3 beside the changed passage: the text is not among the sources held for this roadmap and no legal copy was found. The description says the author read them in a copy of the book.
- Wording and arrangement against that book, for the same reason.
- Ownership against open pull requests was checked only for the open roadmaps whose heads were available to this review.

## Source issues

- none

## For the human reviewers

- **Not tested.** Björner–Brenti (2005) carries 19 of 23 locators and could not be read legally: wording and arrangement were not compared with it. The dependencies R → P and R̃ → paths → lattice formula force the layer order.
