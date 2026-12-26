# Review of TwistedBundlesAndHermitianPencilsPartV (pull request #8268 at ee58df5)
**Verdict:** accepted

**Summary.** Accepted: no finding. The roadmap folder is unchanged since the previous review, which accepted it; the one small correction of that review, on the description's validation lines, is repaired, and the title and description now agree with this head. The only change since is to three of the six sections this pull request adds to SchemeAndStackFoundations (§§2.26, 3.10 and 4.26), and each still states what this roadmap uses; §3.10 now holds over separably closed fields, which covers the use in 10.1. There is no small correction and one format note; nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## N01 — The supplier contract describes SchemeAndStackFoundations §3.10 "over an algebraically closed field", and that section is now stated over a separably closed field

In the list under "From TauCetiRoadmap.SchemeAndStackFoundations" (line 1577) the entry for §3.10 gives the hypothesis as 10.1 uses it, which is true and covers the use. Would "over a separably closed field (10.1 uses it over an algebraically closed one)" be clearer, so that the entry reads as the section does?

## Previous findings

- The previous report, of `8aa181b`, had no finding (R).
- C01 — repaired: the description now reads "the targeted Lake build succeeds with no warning" and "the Lean file declares nothing, and its docstring says what each headline theorem lacks"; elaboration prints nothing.

## Verified sound

Adversarial pass (the folder changes no statement; the rows are for the supplier sections changed since `8aa181b` and the statements of this roadmap that cite them):

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| SSF §3.10 (now over separably closed k) | elliptic curve, L = O, δ = 0, rational P ≠ Q; deg L + δ = g − 2; a pointless conic over ℝ, δ = −1; a closed point of degree 2 | O(P − Q): h⁰ = h¹ = 0; χ = (g − 2) + 1 − g = −1, so H¹ ≠ 0; degrees on the conic are even, no A of degree −1; κ(P) of dimension 2 over k, evaluation need not be onto | holds; separable closedness and rational P needed; bound sharp | none |
| SSF §3.10, descent step | e > δ, deg(L_i ⊗ A) ≥ g, H¹ = 0 | h⁰ = deg + 1 − g ≥ 1; base locus finite, rational points dense hence infinite; H⁰ → κ(P) = k onto, so H¹(L_i ⊗ A(−P)) = 0, degree e − 1 | holds | none |
| 10.1 (cites SSF §§3.9 and 3.10) | k algebraically closed; r = 3, g = 1 | algebraically closed implies separably closed; A(−ry − z) of degree g − 1 has χ = 0 | use covered by the wider hypothesis | none |
| SSF §2.26 (wording only) | ℙ², A = O(1), sections x₀, x₁, x₂ | Z_(x_i) ∩ Z_(x_j) is the basic open of x_j/x_i in the affine Z_(x_i); two sections leave the point x₀ = x₁ = 0 uncovered | statement unchanged; δ + 1 needed | none |
| SSF §4.26 (needs line only) | k[τ]/(τ²), a = (3 5; 7 −3) | det(1 + τa) = (1 + 3τ)(1 − 3τ) − 35τ² = 1 − 44τ² = 1 | statement unchanged; `det` now cited | none |
| 9.1 (cites SSF §§2.26 and 4.26) | X of dimension 2 | δ + 1 = 3 unit loci cover X and trivialise every L_i; prescribed determinant ρ^*δ | use unchanged | none |

The rows for the untouched statements stand as in the previous review, of `8aa181b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.1 | SchemeAndStackFoundations §3.10 | yes, added here | yes: separably closed k covers the algebraically closed k of 10.1 | changed since `8aa181b` |
| 10.1 | SchemeAndStackFoundations §3.9 | yes, added here | yes | unchanged |
| 8.3 | SchemeAndStackFoundations §§2.26 and 2.27 | yes, added here | yes | §2.26: one clause of wording dropped |
| 9.1 | SchemeAndStackFoundations §§2.26 and 4.26 | yes, added here | yes | §4.26: needs line gains the determinant |

- The change since `8aa181b`: 0 lines in the folder; 22 insertions and 16 deletions in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, all inside §§2.26, 3.10 and 4.26, sections this pull request adds. Against main that file has 266 insertions and no deletion; nothing else outside the folder changes.
- Library declarations opened at the pin for the changed supplier text: `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections` (Tau Ceti, AlgebraicGeometry/Morphisms/Smooth/RationalPoint.lean; smooth over a separably closed field), `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.det` (AlgebraicGeometry/VectorBundle/Determinant/LocallyConstantRank.lean), `exists_groundField_twist_step` and `exists_groundField_nonspecial_twist` (AlgebraicGeometry/Curves/NonspecialTwist.lean, under `[IsSepClosed k]`, as the section now says).
- The pull request's text against this head: the title; the summary block (end goal and chain as the README's Summary gives them; the comparison with the manuscript as under Scope and ownership); the six supplier sections and the places that cite them (1.1, 4.1, 8.3, 9.1, 10.1, the Dependencies of Layers 1, 2 and 3, the scope, the contracts from Tau Ceti and from SchemeAndStackFoundations: each found); the other adders of §§0.32, 2.26, 2.27, 3.9 and 4.26, which agree with the overlap data; the fields of the three endpoint statements; the statement that the Lean file declares nothing. No sentence is contradicted and no change is left unstated.
- Automatic checks, rerun: every check passed; dependency check `depcheck: 142 roadmaps, 709 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 64174d6fef27`, reading the eight cited roadmaps that are not on main at the heads of their open pull requests; no supplier gap. `lake env lean` on `Suggested.lean`: no output, exit 0; no `set_option`, no sorry'd data, no declaration, so no one-tactic probe. `metadata.toml`: `topic = "math.AG"`, `core = true`. No fingerprint change.
- Seeded sample: no sampled target lies in a changed passage; nothing in the folder changed.
- Filed text: no section compared in this round (the folder is unchanged; the previous review compared 13 sections of board issue 40793); departures: none.
- Overlap check: read TwistedBundlesAndHermitianPencilsPartIV, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartIII and TwistedBundlesAndHermitianPencilsPartII (as in the previous review; no roadmap on main is close); nothing shared: the endpoint statements are named and left to this roadmap by Part IV, and every carrier is cited from its owner. The shared new ids of SchemeAndStackFoundations are D01.

Source independence: changed passages only: none in the folder, so nothing new to compare; the previous review's comparison stands (largest share OAI26lib, 26 of 36 locators; contents independent).

Research link: the endpoint statements and the exclusion statement are the last steps of the formal route to the Tate conjecture for divisors on surfaces over finite fields in OpenAI (2026), OAI26TCD §12 and OAI26lib Assembly/TateSurface.lean, and through DivisorClassesOnSurfacesOverFiniteFields to function-field BSD; this rests on the README's Summary and on the source files read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": the five headlines are closed declarations of the OpenAI collection (Assembly/TateSurface.lean), built on its rank-test (tensor) inputs; field: algebraic geometry; sources by OpenAI, not the pull request's author; neither source refereed.

## Not verifiable

- The description's count of earlier review and red-team rounds on the board, and the generated blocks (dependencies, merge order), were not checked.

## Source issues

- none

## For the human reviewers

- none
