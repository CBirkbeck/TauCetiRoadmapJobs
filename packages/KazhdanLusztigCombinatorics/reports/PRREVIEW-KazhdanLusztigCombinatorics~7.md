# Review of KazhdanLusztigCombinatorics (pull request #4814 at 9531ed5)

**Verdict:** accepted

**Summary.** Accepted: no finding. The five changed lines of 1.2 say that the finite-W matrix braid relation is stated for matrices equal to `v` times the normalized right operators at `c = v − v⁻¹`; this was recomputed entry by entry and is exactly a theorem of the pinned Tau Ceti, so the passage is true. One format note, not blocking; the book carrying most of the locators still could not be read, which is left to the human reviewers.

## N01 — The rescaling stated in 1.2 is itself a pinned declaration, which the `*Needs:*` line could name

In the `*Needs:*` line of 1.2 (lines 74–76), the sentence "Its matrices are v times the normalized right operators at c=v−v⁻¹" is `CoxeterSystem.heckeRightMatrix_eq_toMatrix_heckeRightMul` in `TauCeti/GroupTheory/Coxeter/Hecke/Matrix.lean` (for a unit `q` and finite `W`, the matrix at `q` is the matrix of `q • heckeRightMul (q − q⁻¹)`). Naming it there would tell an implementer that the step is supplied and not to be proved again.

## Previous findings

The previous report had no finding (R) and no small correction; its one format note is accounted for here.

- N01 — repaired: 1.2 reads "in Coxeter/Hecke/Matrix, the matrix form in the rescaled normalization q=v². Its matrices are v times the normalized right operators at c=v−v⁻¹; homogeneity of the braid relation gives the operator form."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2: `heckeRightMatrix` at `v` = `v` × right operator at `c = v − v⁻¹` | entries of the pinned definition; ascent column, descent column | matrix: `v` at `(w·s, w)`, `v²−1` at `(w, w)` for a right descent; `v·heckeRightMul`: `v·1` and `v·(v−v⁻¹) = v²−1` | equal; also the pinned `heckeRightMatrix_eq_toMatrix_heckeRightMul` | N01 |
| 1.2: "rescaled normalization q=v²" | pinned `heckeRightMatrix_mul_self`; rank one | `M² = (v²−1)M + v²`, i.e. `(M−q)(M+1)=0` at `q=v²`; with `M = vH`: `H² = (v−v⁻¹)H + 1` | consistent with `T_x = v^ℓ(x)H_x` of the same section | none |
| 1.2: homogeneity gives the operator form | braid words of `(i,j)` and `(j,i)`; `m = 2` (commuting), `m = 3` | both words have length `m`; each side carries `v^m`; `v` is a unit of `ℤ[v,v⁻¹]`, so `v^m` cancels | true | none |
| 1.2: finite-W restriction | signature of `prod_map_heckeRightMatrix_braidWord` | holds in the section with `[Fintype W]`; README says "For finite W" and extends to arbitrary W separately | agrees | none |

The rows of the untouched statements stand as in the previous review, of `be84295`.

- Source locators checked against the text: 0 in the changed passage (it adds none; the Björner–Brenti locators beside it could not be read).
- Library declarations opened at the pin: `heckeRightMul` (`TauCeti/GroupTheory/Coxeter/Hecke/Operator.lean`); `heckeRightMatrix`, `heckeRightMatrix_apply`, `heckeRightMatrix_eq_toMatrix_heckeRightMul`, `heckeRightMatrix_mul_self`, `prod_map_heckeRightMatrix_braidWord` (`TauCeti/GroupTheory/Coxeter/Hecke/Matrix.lean`).
- Cross-roadmap citations resolved: none in the changed passage; the two suppliers (RootSystems §§1.1–1.2, SpringerResolutionAndCharacteristicCycles §11.3, both on main) are unchanged.
- Dependency check: `depcheck: 37 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: six `sorry` warnings, nothing else. The file is unchanged since `e6a7b8d`, so the one-tactic probe and the comparison of elaborated types stand.
- Pull request text: read against this head. It names this head, the three files, both suppliers and the six theorem targets; its last paragraph states this change (the matrix-to-operator rescaling, README only). Nothing is contradicted or left out. No file changed outside the folder.
- Overlap check: read RootSystems, SpringerResolutionAndCharacteristicCycles, EulerianPosetsAndCdIndex; positive roots and sign criterion: owner RootSystems §§1.1–1.2, cited; finite-Weyl Hecke algebra and Kazhdan–Lusztig basis: owner SpringerResolutionAndCharacteristicCycles §11.3, cited, comparison owned here; nothing else shared, and the change touches no ownership.

Source independence: changed passages only; 0 passages compared with sources (the changed sentences are about pinned declarations and a normalisation and carry no locator; the one source held, D93, is not cited in them); largest share Björner–Brenti 2005, 19 of 23 locators; its text and table of contents could not be read, so contents were not compared; the diff adds, removes and reorders no layer.

Research link: Layer 2 is Deodhar 1985 and Dyer 1993 (Corollary 3.4, read); Layer 3 is the lattice-path formula of Brenti 1998, as the README's references give them. SpringerResolutionAndCharacteristicCycles §11.3 on main uses `P_(x,y)(1)` as Verma multiplicities (its README).

## Not verifiable

- Every locator into Björner–Brenti, *Combinatorics of Coxeter Groups*, including Theorem 5.1.1 and Proposition 5.1.3 beside the changed passage: the text is not among the sources held for this roadmap and no legal copy was found. The description says the author read them in a copy of the book.
- Wording and arrangement against that book, for the same reason.
- Ownership against open pull requests was checked only for the open roadmaps whose heads were available to this review.

## Source issues

- none

## For the human reviewers

- **Not tested.** Björner–Brenti (2005) carries 19 of 23 locators and could not be read legally: wording and arrangement were not compared with it. The dependencies R → P and R̃ → paths → lattice formula force the layer order.
