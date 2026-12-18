# Review of FusionArithmeticAndLifting (pull request #6418 at 831061e)

**Verdict:** accepted

**Summary.** Accepted: the four changed lines repair both remarks of the previous review. The *Needs:* line of 2.5 now names Mathlib's `CategoryTheory.Center` and its forgetful functor, and the supplier contract for BraidedFusionAndModularData lists §§2.1–2.3 and 3.3 with the S-matrix orthogonality and the Gauss-sum product; both citations resolve and state what is used. There are no findings, no small corrections and one format note; one fact is left for the human reviewers.

## N01 — The Mathlib contract paragraph does not list the centre that 2.5 now names

The *Needs:* line of 2.5 (line 124) cites Mathlib `CategoryTheory.Center` and its forgetful functor, while the paragraph under "From Mathlib, Tau Ceti, NonsymmetricTannakaReconstruction and HopfologicalAlgebra" (line 197) lists only Witt vectors, discrete valuation rings, finite free modules and matrices. Adding "`CategoryTheory.Center` with `CategoryTheory.Center.forget` for 2.5" there would make the contracts agree with the layer.

## Previous findings

- C01 — repaired: line 185 now reads "BraidedFusionAndModularData §§0.1, 0.3, 1.1–1.2, 2.1–2.3, 3.3, 4.1–4.2 supplies centralizers, S-matrix orthogonality, the Gauss-sum product, finite-order twists and the projective-centralization-or-zero dichotomy".
- N01 — repaired: the *Needs:* line of 2.5 now includes "Mathlib `CategoryTheory.Center` and its forgetful functor"; the declaration and `CategoryTheory.Center.forget` exist at the pin. The repair leaves the Mathlib contract paragraph without it (N01 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| BraidedFusionAndModularData §2.1, `S² = dim(C) E`, cited by the changed contract line | semion category (rank 2, pointed, ℤ/2) | S=[[1,1],[1,−1]], S²=[[2,0],[0,2]]; dim=2, E=identity since both simples are self-dual | true | none |
| BraidedFusionAndModularData §3.3, `τ₊τ₋=dim(C)`, cited by the changed contract line and used by 2.5 | Fibonacci, d²=1+d=2.618, θ=e^{4πi/5} | (1+θd²)(1+θ⁻¹d²)=1+d⁴+d²·2cos(4π/5)=1+6.854−4.236=3.618; 1+d²=3.618 | true | none |
| 2.5, the centre comparison now tied to Mathlib `CategoryTheory.Center` | Vec over k (rank 1); Rep(ℤ/2) | Centre of Vec is Vec, forgetful functor an equivalence; centre of Vec_{ℤ/2} has rank 4=2², FP dimension 4=dim², forgetful functor to rank 2 not full | the carrier is the Drinfeld centre 2.5 means (objects with half-braidings, `Mathlib/CategoryTheory/Monoidal/Center.lean`) | none |

The rows for the untouched statements stand as in the previous review, of `8f5d515`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | PresentationsOfMonoidalCategories §§0.1, 1.1–1.3, 3.1–3.3, 5.1–5.3 | yes (main) | yes | unchanged citation; F-symbols, model, gauge group, rigidity criterion |
| 2.5 | ConcreteFusionCategories §§0.1–0.2 | yes (main) | yes | unchanged; pointed carriers for n=0 |
| 2.5 | PivotalSpherical §§6.7–6.9 | yes (this pull request) | yes | §6.8 was revised at this head (braided pivotalization made explicit, 10.1 for the twist); Radford isomorphism, pivotalization and nonvanishing are still stated under the same ids |
| 2.5 | BraidedFusionAndModularData §1.2 | yes (this pull request) | yes | transparent centre and factorizability |
| 2.5 | BraidedFusionAndModularData §2.3 | yes | yes | the centre of a fusion category is factorizable |
| 2.5 | BraidedFusionAndModularData §3.3 | yes | yes | Gauss-product identity over algebraically closed characteristic-zero fields, no positivity assumed |
| 2.5 | BraidedFusionAndModularData §4.1 | yes | yes | finite-order twists; it consumes the spherical braided cover of PivotalSpherical §6.8 |
| 2.5 | TannakianCategories §4.4 | yes (main) | yes | integrality in the symmetric case |
| contracts | BraidedFusionAndModularData §§2.1–2.2 | yes | yes | `S²=dim(C)E` with character orthogonality; Verlinde diagonalization, as 2.2 uses |

- Source locators checked against the text: none new; the diff adds no locator. The seeded sample falls in the changed passages only at 2.5, whose Ostrik locators were read in the previous review and are unchanged.
- Library declarations opened at the pin: `CategoryTheory.Center` and `CategoryTheory.Center.forget` with its monoidal instance (`Mathlib/CategoryTheory/Monoidal/Center.lean`).
- Cross-roadmap citations resolved: the 9 rows above, at this head or on main.
- Elaboration: `Suggested.lean` is unchanged and elaborates with two `sorry` warnings (lines 21 and 29) and nothing else.
- Dependency check: `depcheck: 44 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. The diff against main outside the pull request's ten roadmap folders is empty; the other file changed since the previous review is `TauCetiRoadmap/PivotalSpherical/README.md`, the pull request's own folder, read where 2.5 cites it.
- The pull request's text: the new paragraph "FusionArithmeticAndLifting now names the Mathlib centre/forgetful functor and the BraidedFusionAndModularData S-matrix orthogonality and Gauss-sum suppliers" describes this change; nothing contradicted.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorFibreFunctorsAndReconstruction and FiniteGroupDoubleSubcategories as in the previous review; the change adds no object, nothing shared.

Source independence: changed passages only; 2 passages (the two changed lines, which are lists of citations) compared with 2 sources (Ostrik §2; EGNO as recorded in the earlier reviews), nothing shared; largest share EGNO, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The targets are the main theorems of Etingof–Nikshych–Ostrik 2011 (weakly group-theoretical and solvable categories, Burnside), the lifting theory of Etingof–Nikshych–Ostrik 2005 §9 and Etingof 2018, Etingof–Gelaki 1998 on semisimple cosemisimple Hopf algebras, and Gelaki–Nikshych 2006 §5 on nilpotent fusion categories; README References and the texts read.

Scope: mainstream mathematics — fusion categories: Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (AMS Surveys 205, 2015); Etingof–Nikshych–Ostrik, Annals of Mathematics 162 (2005) and Advances in Mathematics 226 (2011); Etingof, Algebra & Number Theory 12 (2018); Gelaki–Nikshych, Advances in Mathematics 217 (2008). Venues verified on the Annals page, Crossref and arXiv journal references; no cited author is the pull request's author.

## Not verifiable

- Ostrik as published (Mathematical Research Letters 10 (2003), 177–183): the agreement of the published numbering with arXiv version 1 was not checked; the README cites version 1.
- Zhu (1994), Etingof–Gelaki (1998), and the published versions of Etingof 2018 and Gelaki–Nikshych 2008: not read in this round; they stand as in the earlier reviews.

## Source issues

- none

## For the human reviewers

- **Licence/sources.** The pull-request description says its checks are not "human semantic approval" and that the contribution was "aided by Muse Spark and Codex"; the README cites EGNO for most located statements.
