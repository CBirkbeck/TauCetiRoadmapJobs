# Review of ArithmeticKTheory (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 119 lines changed since `e47c8ec`: accepted, with no finding. All of the change arrived by the merge of `main`: the two supplier contracts of §3.5 that were declared as gaps (the signature map on Witt groups of S-integers and the homotopy-orbit spectral sequence for C₂) now cite GeometryOfNumbersAndQuadraticArithmetic §6.12 and StableHomotopyKTheory §7.35, and both sections exist and state what §3.5 uses. The pull request's own change to the folder is still Layer 9 alone. One format note is carried over; nothing is left for a human to decide.

## N01 — The *Needs:* line of 9.1 names no carrier for the complex or its homology

Carried over, not repaired. The statement of 9.1 is about `H_k(C_•)`, but its *Needs:* line (line 4546) lists only determinants, linear independence, torsion, the index–determinant theorem and Hadamard's inequality. Naming the carrier (Mathlib `ChainComplex` with `HomologicalComplex.homology` in `ModuleCat ℤ`, or the kernel of one ℤ-linear map modulo the range of another) would tell an implementer which form the statement takes.

## Previous findings

The previous review had no finding (no R-numbered remark). Its one other remark:

- N01 — not repaired: written again above.

## Verified sound

| Statement | Instance | Values computed (left side / right side) | Result |
| --- | --- | --- | --- |
| 3.5, finite generation of `W^s(O_(F,S))` (changed citation, §6.12) | `F = ℚ`, `S = ∅` | `W^s(ℤ) = ℤ` on `⟨1⟩`, signature an isomorphism: kernel 0, image rank 1 / `r₁ = 1` | holds; agrees with §6.12.1's first Check |
| same | `F = ℚ`, `S = {(2)}` | `⟨1⟩ − ⟨2⟩` has signature 0, is nonzero and 2-torsion: kernel finite, not zero / §3.5 claims only a finite kernel | holds; "finite", not "trivial", is the right claim |
| same | `F = ℚ(i)`, `r₁ = 0` | image in `ℤ⁰ = 0`, so `W^s` is the finite kernel / §3.5: finitely generated of rank 0 | holds |
| 3.5, finite generation of `π_n(E_hC₂)` (changed citation, §7.35) | `E = Hℤ`, trivial action | `π_n = H_n(C₂;ℤ) = ℤ, ℤ/2, 0, ℤ/2` for `n = 0..3`, single row `q = 0` / filtration `0 ≤ p ≤ n` has `n+1` f.g. pieces | holds |
| same, sign action | `E = Hℤ`, sign action | `π_n = ℤ/2, 0, ℤ/2, 0`; `π₀ = ℤ_(C₂) = ℤ/2` / coinvariant isomorphism `π₀(E)_(C₂) → π₀(E_hC₂)` | holds; the coefficients must be the actual `C₂`-modules, as the contract says |
| same, connectivity needed | `E = ⋁_(k≥0) Σ^(−k)Hℤ` | `π₀(E_hC₂)` has infinitely many nonzero graded pieces / §3.5 assumes `E` connective | hypothesis present and necessary |

The rows of the previous reviews for untouched statements stand as in the previous review, of `e47c8ec`.

Supplier citations of the changed passages (§3.5, the Dependencies of Layer 3, the scope paragraph and the two supplier-contract paragraphs):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.5 | GeometryOfNumbersAndQuadraticArithmetic §6.12 | yes, "6.12 Signatures on Witt groups of S-integers", on `main` and at this head | yes | 6.12.1: `sig_S` a homomorphism, zero on metabolic spaces, unit line ↦ `(1,…,1)`, compatible with `S ⊆ S′` and field isomorphisms, finite kernel, image of rank `r₁`; every clause of the README's contract paragraph |
| 3.5 | GeometryOfNumbersAndQuadraticArithmetic §6.9 | yes, "6.9 Localisation for Dedekind rings" | yes | 6.9.2 the torsion category and `R_S`, 6.9.3 the fibre sequence |
| 3.5 | GeometryOfNumbersAndQuadraticArithmetic §6.4.2 | yes | yes | `ExactW0`, metabolic quotient |
| 3.5 | GeometryOfNumbersAndQuadraticArithmetic §6.10a | yes, "6.10a Integral L-theory inputs" | yes | unchanged citation |
| 3.5 | GeometryOfNumbersAndQuadraticArithmetic §§6.1a, 6.8a | yes | yes | 6.1a: `C2Spectrum` and its homotopy orbits are the `C₂` case of BordismFormalGroups F6.5, as the contract paragraph says |
| 3.5 | StableHomotopyKTheory §7.35 | yes, "7.35 The homotopy-orbit spectral sequence of a finite-group action", on `main` and at this head | yes | any finite `G`, strong convergence, naturality; for `π_q E = 0`, `q < b`: pieces only for `0 ≤ p ≤ n − b` and the coinvariant edge isomorphism; `b = 0` is the connective case used |
| 3.5 | HermitianKTheoryOfPoincareCategories §§4.4, 7.1–7.5, 8.1–8.2 | yes (7.5 is a bold label, "The Dedekind case") | yes | unchanged citation in a changed line |
| supplier contracts | BordismFormalGroups F6.5 | yes, "6.5 Local group actions and completion comparisons (F6.5)" | yes | BG-diagrams and homotopy orbits of finite-group actions |

- Source locators checked against the text: none new. The changed passages keep one locator (Calmès et al., Corollary 2.3.16 and the proofs of 2.3.16 and 2.3.18, pp. 47–48), unchanged since the previous review; none of the fifteen seeded targets lies in the changed text.
- Library declarations opened at the pins: Tau Ceti `OrthonormalBasis.norm_det_le_prod_norm`, still public in `TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean` after the pin moved with the merge.
- Cross-roadmap citations resolved: the eight rows above. No `gap:` token and no "must provide" contract remains in the README.
- Dependency check: `depcheck: 28 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. StableHomotopyKTheory, GeometryOfNumbersAndQuadraticArithmetic and HermitianKTheoryOfPoincareCategories are earlier in the merge order and on `main`; BordismFormalGroups is on `main` and was already a supplier.
- Automatic checks: all passed. The files changed outside the folder since `e47c8ec` came with the merge of `main`; against the merge base the pull request changes only `TauCetiRoadmap/` folders it owns. `STATUS.md` and `PROGRESS.md` of this folder are byte-identical to `main`'s.
- Elaboration of `TauCetiRoadmap/ArithmeticKTheory/Suggested.lean` (unchanged since the previous review): `declaration uses sorry` at lines 67, 73, 98, 115, nothing else. Layer record kept: Layers 1–8 of the merge base, plus Layer 9.
- The pull request's text: the description says that ArithmeticKTheory gains Layer 9, Gabber's bound (Soulé 1999, Proposition 3), with Hadamard's inequality from Tau Ceti, and names ArithmeticKTheory §9.1 as supplier of BernoulliBoundsForClassGroupEigenspaces 9.1 and 9.2. That is the folder's whole change against the merge base (64 insertions, 3 deletions).
- Overlap check: read ArithmeticKTheoryPartII, KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger (the list of closest roadmaps by results is empty); nothing shared with the change. Of the open pull requests that also change files of this pull request, none conflicts in this folder; no cited id is dropped by an open pull request.
- Source independence: changed passages only; 4 passages compared (the two supplier-contract paragraphs, the two rewritten sentences of §3.5) with 1 source (`hermitian`), none shared; largest share the K-book, 81 of about 300 lines carrying a page locator, as in the previous review; the arrangement was not compared again, since the change adds, removes and reorders no layer.
- Research link: §9.1 is the lemma Soulé (1999) combines with Voronoi's complex of perfect forms to bound the torsion of `H_k(SL_N(ℤ))` and of `K_m(ℤ)`, toward the Vandiver conjecture on which Layer 7's conditional tables depend; rests on `soule-perfect-forms` §§2.2–2.3 and the README overview.

## Not verifiable

- The published version of Soulé's paper in the Journal für die reine und angewandte Mathematik was not read; the README cites the arXiv version 1 by its own numbering.
- The branch of the pull request has moved past the head reviewed here; the later commits do not change this folder, and nothing else of them was read.

## Source issues

- **Misprint** in soule-perfect-forms at §2.2, the display before (15), p. 6: the source says the boundary of `c` is a sum over `c′` with coefficients indexed by σ, σ′; it should be the boundary of σ as a sum over σ′ in the basis of degree k; affects nothing.

## For the human reviewers

- none
