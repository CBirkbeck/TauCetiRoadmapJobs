# Review of ArithmeticKTheory (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `a918dfc`: accepted, with no finding. The one changed sentence, in the supplier contract for ArithmeticLocallySymmetricSpaces, now names ALS.2.11 instead of ALS.2.4 as the section that requires boundary-compatible triangulability; that is where the supplier states the triangulation, and the sentence is the same as on `main`, from which it arrived by a merge. One format note is carried over; nothing is left for a human to decide.

## N01 — The *Needs:* line of 9.1 names no carrier for the complex or its homology

Carried over, not repaired. The statement of 9.1 is about `H_k(C_•)`, but its *Needs:* line lists only determinants, linear independence, torsion, the index–determinant theorem and Hadamard's inequality. Naming the carrier (Mathlib `ChainComplex` with `HomologicalComplex.homology` in `ModuleCat ℤ`, or the kernel of one ℤ-linear map modulo the range of another) would tell an implementer which form the statement takes.

## Previous findings

The previous review had no finding (no R-numbered remark). Its one other remark:

- N01 — not repaired: written again above.

## Verified sound

| Statement | Instance | Values computed (left side / right side) | Result |
| --- | --- | --- | --- |
| ALS.2.11, smooth triangulation with the boundary a subcomplex (cited by the changed sentence) | closed disc, cone over a triangle's boundary | `4 − 6 + 3 = 1` / `χ(D²) = 1`; boundary `3 − 3 = 0` / `χ(S¹) = 0` | holds |
| same | annulus, prism over a triangle's boundary with diagonals | `6 − 12 + 6 = 0` / `χ(S¹ × [0,1]) = 0`; two disjoint boundary 3-cycles | holds |
| same, compactness | open interval `(0,1)` | a finite complex has compact realization / `(0,1)` is not compact | hypothesis present and necessary |
| changed sentence: triangulability "is not an input" to §3.2 | the *Needs:* line of §3.2 | cites ALS.2.2–ALS.2.3 and ALS.5a.1 only / neither ALS.2.4 nor ALS.2.11 | consistent; the finite model of §3.2 is the Morse exhaustion |

The rows of the previous reviews for untouched statements stand as in the previous review, of `a918dfc`.

Supplier citations of the changed passage (the contract paragraph for ArithmeticLocallySymmetricSpaces):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| supplier contracts (for §3.2) | ArithmeticLocallySymmetricSpaces ALS.2.11 | yes, "ALS.2.11 Finite boundary-compatible triangulations of the Borel–Serre quotient", on `main` and at this head (the two files are identical) | yes | The sentence only records that this section is not used. ALS.2.11 is the section that needs the smooth triangulation compatible with the boundary; ALS.2.4, named before, is the cohomological clause and itself refers to ALS.2.11 for the triangulation |

- Source locators checked against the text: none new; the changed sentence carries no source locator, and none of the fifteen seeded targets lies in it.
- Library declarations opened at the pins: none new; the changed sentence names none. `OrthonormalBasis.norm_det_le_prod_norm` is still listed in `TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean` at the pin.
- Cross-roadmap citations resolved: 1 (the row above). The other citations of ArithmeticLocallySymmetricSpaces in the README (ALS.0.4–ALS.0.5, ALS.0.8, ALS.2.2–ALS.2.3, ALS.5a.1, ALS.5b.1, ALS.F.5) are untouched; ALS.2.4 is no longer cited anywhere in the README.
- Dependency check: `depcheck: 37 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. ArithmeticLocallySymmetricSpaces is on `main` and earlier in the merge order.
- Automatic checks: all passed. The change to this folder since `a918dfc` is the one line, which is `main`'s text; against the merge base the folder's change is still Layer 9 alone (64 insertions, 3 deletions), and the layer record is kept: Layers 1–8 of the merge base, plus Layer 9.
- Elaboration of `TauCetiRoadmap/ArithmeticKTheory/Suggested.lean` (unchanged since the previous review): `declaration uses sorry` at lines 67, 73, 98, 115, nothing else.
- The pull request's text: the description says that ArithmeticKTheory gains Layer 9, Gabber's bound (Soulé 1999, Proposition 3), with Hadamard's inequality from Tau Ceti, and names ArithmeticKTheory §9.1 as a supplier. That is the folder's whole change against the merge base; the line changed since `a918dfc` is not part of it.
- Overlap check: read ArithmeticKTheoryPartII, KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger (the list of closest roadmaps by results is empty); nothing shared with the change. No open pull request conflicts in this folder, and no cited id is dropped by one.
- Source independence: changed passages only; 1 passage compared (the changed sentence of the supplier contract, which cites no source) with 0 sources, none shared; largest share the K-book, 81 of about 300 lines carrying a page locator, as in the previous review; the arrangement was not compared again, since the change adds, removes and reorders no layer.
- Research link: §9.1 is the lemma Soulé (1999) combines with Voronoi's complex of perfect forms to bound the torsion of `H_k(SL_N(ℤ))` and of `K_m(ℤ)`, toward the Vandiver conjecture on which Layer 7's conditional tables depend; rests on `soule-perfect-forms` §§2.2–2.3 and the README overview.

## Not verifiable

- The published version of Soulé's paper in the Journal für die reine und angewandte Mathematik was not read; the README cites the arXiv version 1 by its own numbering.

## Source issues

- **Misprint** in soule-perfect-forms at §2.2, the display before (15), p. 6: the source says the boundary of `c` is a sum over `c′` with coefficients indexed by σ, σ′; it should be the boundary of σ as a sum over σ′ in the basis of degree k; affects nothing.

## For the human reviewers

- none
